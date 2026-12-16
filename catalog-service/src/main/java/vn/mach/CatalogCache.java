package vn.mach;

import jakarta.servlet.http.HttpServletRequest;
import java.nio.charset.StandardCharsets;
import java.security.*;
import java.time.Duration;
import java.util.HexFormat;
import java.util.function.Supplier;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.http.*;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Component;
import tools.jackson.databind.ObjectMapper;

@Component
class CatalogCache {
  private final StringRedisTemplate redis;
  private final JdbcTemplate db;
  private final ObjectMapper json;
  private final HttpServletRequest request;
  private final DependencyGuard cache = new DependencyGuard("redis", Duration.ofMillis(200));

  CatalogCache(StringRedisTemplate redis, JdbcTemplate db, ObjectMapper json, HttpServletRequest request) {
    this.request = request;
    this.redis = redis;
    this.db = db;
    this.json = json;
  }

  private String digest(Object[] args) {
    try {
      return HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256")
        .digest(json.writeValueAsBytes(args)));
    } catch (NoSuchAlgorithmException e) {
      throw new IllegalStateException(e);
    }
  }

  private ResponseEntity<byte[]> response(String body, String status) {
    return ResponseEntity.ok().contentType(MediaType.APPLICATION_JSON)
      .header("X-Catalog-Cache", status).body(body.getBytes(StandardCharsets.UTF_8));
  }

  Object read(String group, int seconds, Supplier<Object> load, Object... args) {
    String control = request.getHeader("Cache-Control");
    if (control != null && control.contains("no-cache"))
      return load.get();
    // The nearest live expiry changes the namespace even without an UPDATE.
    String generation = db.queryForObject("""
      select version::text || ':' || coalesce(
        (select extract(epoch from min(ends_at))::text from offers where ends_at>now()), '-')
      from catalog_generation
      """, String.class);
    String key = "ak:v1:" + group + ":" + generation + ":" + digest(args);
    try {
      String hit = cache.call(() -> redis.opsForValue().get(key));
      if (hit != null) return response(hit, "HIT");
    } catch (RuntimeException e) {
      return load.get();
    }
    String body = json.writeValueAsString(load.get());
    try {
      cache.call(() -> {
        redis.opsForValue().set(key, body, Duration.ofSeconds(seconds));
        return null;
      });
    } catch (RuntimeException e) {
      return response(body, "BYPASS");
    }
    return response(body, "MISS");
  }
}
