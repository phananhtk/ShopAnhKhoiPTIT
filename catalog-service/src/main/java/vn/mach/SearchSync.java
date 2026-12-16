package vn.mach;

import java.util.*;
import java.time.Duration;
import io.github.resilience4j.circuitbreaker.CallNotPermittedException;
import org.slf4j.*;
import org.springframework.http.client.SimpleClientHttpRequestFactory;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.scheduling.annotation.*;
import org.springframework.stereotype.Component;
import org.springframework.transaction.support.TransactionTemplate;
import org.springframework.web.client.RestClient;

@Component
@EnableScheduling
class SearchSync {
  private static final Logger log = LoggerFactory.getLogger(SearchSync.class);
  private final JdbcTemplate db;
  private final TransactionTemplate tx;
  private final DependencyGuard queries = new DependencyGuard("search-read", Duration.ofMillis(600));
  private final DependencyGuard indexing = new DependencyGuard("search-index", Duration.ofSeconds(4));
  private long nextCheck;
  private final RestClient reader = client(750);
  private final RestClient writer = client(6000);

  SearchSync(JdbcTemplate db, TransactionTemplate tx) {
    this.db = db;
    this.tx = tx;
  }

  private RestClient client(int timeout) {
    var factory = new SimpleClientHttpRequestFactory();
    factory.setConnectTimeout(350);
    factory.setReadTimeout(timeout);
    return RestClient.builder().baseUrl("http://search-service:8080")
      .requestFactory(factory).build();
  }

  // An empty array means zero matches. Null delegates the entire query to PostgreSQL.
  Long[] candidates(List<String> terms) {
    if (terms.stream().anyMatch(t -> t.codePointCount(0,t.length()) < 3)) return null;
    String uuid = db.queryForObject("""
      select case when not exists(select 1 from search_outbox) then index_uuid end
      from search_state
      """, String.class);
    if (uuid == null || uuid.isBlank()) return null;
    try {
      return queries.call(() -> reader.post().uri("/search").body(Map.of("uuid", uuid, "terms", terms))
        .retrieve().body(Long[].class));
    } catch (CallNotPermittedException open) {
      return null;
    } catch (RuntimeException failure) {
      log.warn("Search fallback: {}", failure.getClass().getSimpleName());
      return null;
    }
  }

  record State(String uuid) {}
  record Document(long id, long revision, boolean active, String title) {}

  private void checkIndex() {
    var state = indexing.call(() -> Objects.requireNonNull(
      writer.put().uri("/index").retrieve().body(State.class)));
    tx.executeWithoutResult(status -> {
      String previous = db.queryForObject("select index_uuid from search_state for update", String.class);
      if (!state.uuid().equals(previous)) {
        db.update("insert into search_outbox(product_id) select id from products on conflict do nothing");
        db.update("update search_state set index_uuid=?", state.uuid());
        log.info("Scheduled full search index synchronization");
      }
    });
    nextCheck = System.currentTimeMillis()+15000;
  }

  @Scheduled(fixedDelay = 1000)
  void sync() {
    var batch = db.query("""
      select o.product_id,o.revision,coalesce(p.active,false),
             search_fold(p.name || ' ' || p.sku)
      from search_outbox o left join products p on p.id=o.product_id
      where retry_at <= now() order by retry_at,product_id limit 200
      """, (rs,i) -> new Document(rs.getLong(1),rs.getLong(2),rs.getBoolean(3),rs.getString(4)));
    try {
      if (System.currentTimeMillis() >= nextCheck) checkIndex();
      if (batch.isEmpty()) return;
      indexing.call(() -> writer.post().uri("/publish").body(batch).retrieve().toBodilessEntity());
    } catch (CallNotPermittedException open) {
      // No request was sent. Leave the outbox untouched until the next probe.
      return;
    } catch (RuntimeException failure) {
      String reason = failure.getClass().getSimpleName();
      log.warn("Search sync delayed: {}", reason);
      nextCheck = 0;
      finish(batch, reason);
      return;
    }
    finish(batch, null);
  }

  // Never hold a PostgreSQL lock across HTTP. A concurrent edit owns a newer revision.
  private void finish(List<Document> batch, String error) {
    if (batch.isEmpty()) return;
    String sql = error == null
      ? "delete from search_outbox where product_id=? and revision=?"
      : """
        update search_outbox set attempts=attempts+1,
          retry_at=now()+interval '5 seconds' * (1 << least(attempts,4)),last_error=?
        where product_id=? and revision=?
        """;
    tx.executeWithoutResult(status -> db.batchUpdate(sql, batch.stream().map(d ->
      error == null ? new Object[]{d.id(),d.revision()} :
        new Object[]{error,d.id(),d.revision()}).toList()));
  }
}
