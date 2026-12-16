package vn.mach;

import static java.util.Map.of;

import java.util.*;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.http.*;
import org.springframework.http.client.SimpleClientHttpRequestFactory;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.client.*;
import org.springframework.web.server.ResponseStatusException;
import tools.jackson.databind.*;

@SpringBootApplication
@RestController
public class SearchApplication {
  public static void main(String[] args) {
    SpringApplication.run(SearchApplication.class, args);
  }

  private static final String INDEX = "anh-khoi-v1";
  private static final int LIMIT = 2000;
  private final RestClient os;
  private final ObjectMapper json;

  SearchApplication(ObjectMapper json) {
    this.json = json;
    var factory = new SimpleClientHttpRequestFactory();
    factory.setConnectTimeout(500);
    factory.setReadTimeout(4000);
    os = RestClient.builder().baseUrl("http://opensearch:9200")
      .requestFactory(factory).build();
  }

  private String uuid() {
    return os.get().uri("/" + INDEX + "/_settings").retrieve().body(JsonNode.class)
      .path(INDEX).path("settings").path("index").path("uuid").asString();
  }

  @PutMapping("/index")
  synchronized Map<String,String> ensureIndex() {
    try {
      return of("uuid", uuid());
    } catch (HttpClientErrorException.NotFound missing) {
      os.put().uri("/" + INDEX).contentType(MediaType.APPLICATION_JSON).body("""
        {
          "aliases": {"anh-khoi-write": {}},
          "settings": {
            "number_of_shards": 1, "number_of_replicas": 0,
            "analysis": {
              "tokenizer": {"tri":{"type":"ngram","min_gram":3,"max_gram":3}},
              "analyzer": {"grams":{"type":"custom","tokenizer":"tri"}}
            }
          },
          "mappings": {"dynamic":"strict","properties":{
            "active":{"type":"boolean"},
            "title":{"type":"text","analyzer":"grams","fields":{"words":{"type":"text"}}}
          }}
        }
        """).retrieve().toBodilessEntity();
      return of("uuid", uuid());
    }
  }

  record Snapshot(long id, long revision, boolean active, String title) {}

  @PostMapping("/publish")
  void publish(@RequestBody List<Snapshot> documents) {
    var bulk = new StringBuilder();
    for (var doc : documents) {
      bulk.append(json.writeValueAsString(of("index", of("_id", Long.toString(doc.id()),
        "version", doc.revision(), "version_type", "external_gte")))).append('\n');
      bulk.append(json.writeValueAsString(of("active", doc.active(),
        "title", doc.active() ? doc.title() : ""))).append('\n');
    }
    var result = os.post().uri("/anh-khoi-write/_bulk?refresh=true&require_alias=true")
      .contentType(MediaType.parseMediaType("application/x-ndjson"))
      .body(bulk.toString()).retrieve().body(JsonNode.class);
    if (result.path("items").size() != documents.size()) throw unavailable();
    for (var item : result.path("items")) {
      var write = item.path("index");
      int status = write.path("status").asInt();
      if (status == 409 && "version_conflict_engine_exception".equals(
          write.path("error").path("type").asString())) continue;
      if (status != 200 && status != 201) throw unavailable();
    }
  }

  private ResponseStatusException unavailable() {
    return new ResponseStatusException(HttpStatus.SERVICE_UNAVAILABLE);
  }

  record Query(String uuid, List<String> terms) {}

  // A broad query needs SQL pagination. It should not trip the outage backoff.
  @ResponseStatus(HttpStatus.NO_CONTENT)
  private static class TooManyCandidates extends RuntimeException {}

  @ExceptionHandler(RestClientException.class)
  @ResponseStatus(HttpStatus.SERVICE_UNAVAILABLE)
  void clusterUnavailable(RestClientException failure) {
    org.slf4j.LoggerFactory.getLogger(SearchApplication.class)
      .warn("OpenSearch request failed: {}", failure.getClass().getSimpleName());
  }

  @PostMapping("/search")
  List<Long> search(@RequestBody Query query) {
    if (!uuid().equals(query.uuid())) throw unavailable();
    var ids = find(query.terms(), false);
    if (ids.isEmpty() && query.terms().stream().anyMatch(this::canCorrect))
      return find(query.terms(), true);
    return ids;
  }

  private boolean canCorrect(String term) {
    return term.matches("[a-z]{5,}");
  }

  private List<Long> find(List<String> terms, boolean correct) {
    List<Object> filters = new ArrayList<>();
    filters.add(of("term", of("active", true)));
    for (String term : terms) {
      if (correct && canCorrect(term))
        filters.add(of("match", of("title.words", of("query",term,"fuzziness",1,"prefix_length",1))));
      else filters.add(of("match_phrase", of("title", term)));
    }
    var result = os.post().uri("/" + INDEX + "/_search?allow_partial_search_results=false")
      .body(of("_source", false, "size", LIMIT+1, "track_total_hits", false,
        "query", of("bool", of("filter", filters))))
      .retrieve().body(JsonNode.class);
    var hits = result.path("hits").path("hits");
    if (!hits.isArray() || result.path("timed_out").asBoolean())
      throw unavailable();
    if (hits.size() > LIMIT) throw new TooManyCandidates();
    var ids = new ArrayList<Long>();
    for (var hit : hits) ids.add(Long.valueOf(hit.path("_id").asString()));
    return ids;
  }
}
