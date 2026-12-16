package vn.mach;

import com.nimbusds.jose.jwk.source.ImmutableSecret;
import java.time.Instant;
import java.util.*;
import javax.crypto.spec.SecretKeySpec;
import org.springframework.cloud.client.discovery.DiscoveryClient;
import org.springframework.http.client.SimpleClientHttpRequestFactory;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.scheduling.annotation.EnableScheduling;
import org.springframework.amqp.rabbit.annotation.RabbitListener;
import org.springframework.security.oauth2.jose.jws.MacAlgorithm;
import org.springframework.security.oauth2.jwt.*;
import org.springframework.stereotype.Component;
import org.springframework.web.client.RestClient;

@Component
@EnableScheduling
class OrderMailWorker {

  private final JdbcTemplate db;
  private final DiscoveryClient discovery;
  private final JwtEncoder encoder;
  private final RestClient http;
  private final Invoices invoices;
  private final DependencyGuard mail = new DependencyGuard("identity-mail", java.time.Duration.ofSeconds(20));
  private static final int MAX_ATTEMPTS = 7;

  OrderMailWorker(
    JdbcTemplate db,
    DiscoveryClient discovery,
    Invoices invoices,
    SecretKeySpec key
  ) {
    this.db = db;
    this.invoices = invoices;
    this.discovery = discovery;
    encoder = new NimbusJwtEncoder(new ImmutableSecret<>(key));
    var factory = new SimpleClientHttpRequestFactory();
    factory.setConnectTimeout(2000);
    factory.setReadTimeout(30000);
    http = RestClient.builder().requestFactory(factory).build();
  }

  String token() {
    Instant now = Instant.now();
    var claims = JwtClaimsSet.builder()
      .subject("order-service")
      .audience(List.of("order-mail"))
      .issuedAt(now)
      .expiresAt(now.plusSeconds(60))
      .build();
    return encoder
      .encode(
        JwtEncoderParameters.from(
          JwsHeader.with(MacAlgorithm.HS256).build(),
          claims
        )
      )
      .getTokenValue();
  }

  record Target(String email, String fingerprint, boolean allowed) {}

  Target target(long customer) {
    var host = discovery.getInstances("identity-service").getFirst().getUri();
    return http
      .get()
      .uri(host + "/internal/order-mail/recipient/" + customer)
      .headers(h -> h.setBearerAuth(token()))
      .retrieve()
      .body(Target.class);
  }

  record Job(
    long id,
    long orderId,
    String stage,
    int attempt,
    UUID resendKey,
    String recipientHash
  ) {}

  // Lease a committed event without holding stock or order locks during SMTP.
  @RabbitListener(queues="ak.mail")
  public void deliver(String ticket) {
    var jobs = db.query(
      """
      update order_mail set attempts=attempts+1,available_at=now()+interval '90 seconds'
      where id=(
        select m.id from order_mail m where m.id=? and m.result is null and m.available_at<=now()
        and not exists(select 1 from order_mail earlier where earlier.order_id=m.order_id
          and earlier.id<m.id and earlier.result is null)
        order by m.id limit 1 for update skip locked
      ) returning id,order_id,stage,attempts,resend_key,recipient_hash
      """,
      (rs, n) ->
        new Job(
          rs.getLong(1),
          rs.getLong(2),
          rs.getString(3),
          rs.getInt(4),
          rs.getObject(5, UUID.class),
          rs.getString(6)
        ), Long.parseLong(ticket)
    );
    if (jobs.isEmpty()) return;
    Job job = jobs.getFirst();
    try {
      var order = db.queryForMap(
        "select id,customer_id,recipient,phone,address,total,created_at from orders where id=?",
        job.orderId
      );
      order.put("stage", job.stage);
      order.put("resend_key", job.resendKey);
      order.put("recipient_hash", job.recipientHash);
      order.put(
        "items",
        db.queryForList(
          "select name,sku,price,quantity from lines where order_id=? order by product_id",
          job.orderId
        )
      );
      if ("CONFIRMED".equals(job.stage)) {
        order.put(
          "invoice",
          invoices.invoice(
            job.orderId,
            ((Number) order.get("customer_id")).longValue()
          )
        );
      }
      String result = mail.call(() -> {
        var host = discovery.getInstances("identity-service").getFirst().getUri();
        String response = http.post()
          .uri(host + "/internal/order-mail")
          .headers(h -> h.setBearerAuth(token()))
          .body(order).retrieve().body(String.class);
        if (!"SENT".equals(response) && !"SKIPPED".equals(response))
          throw new IllegalStateException("Unexpected delivery status");
        return response;
      });
      finish(job, result);
    } catch (RuntimeException ex) {
      if (ex instanceof io.github.resilience4j.circuitbreaker.CallNotPermittedException ||
          ex.getCause() instanceof io.github.resilience4j.circuitbreaker.CallNotPermittedException) {
        // Retain the job without spending a delivery attempt on an open circuit.
        db.update("""
          update order_mail set attempts=attempts-1,dispatch_at=now(),
            available_at=now()+interval '10 seconds'
          where id=? and attempts=? and result is null
          """, job.id, job.attempt);
        return;
      }
      System.getLogger("OrderMail").log(
        System.Logger.Level.WARNING,
        "Order mail event " +
          job.id +
          ", attempt " +
          job.attempt +
          ": " +
          ex.getClass().getSimpleName()
      );
      if (job.attempt >= MAX_ATTEMPTS) finish(job, "FAILED");
      else db.update(
        "update order_mail set dispatch_at=now(),available_at=now()+? * interval '1 second' where id=? and attempts=?",
        10 * (1 << (job.attempt - 1)),
        job.id,
        job.attempt
      );
    }
  }

  void finish(Job job, String result) {
    db.update(
      "update order_mail set result=?,finished_at=now() where id=? and attempts=?",
      result,
      job.id,
      job.attempt
    );
  }
}
