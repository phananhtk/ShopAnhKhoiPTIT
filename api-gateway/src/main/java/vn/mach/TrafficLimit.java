package vn.mach;

import static org.springframework.cloud.gateway.support.ServerWebExchangeUtils.GATEWAY_ROUTE_ATTR;

import io.opentelemetry.api.GlobalOpenTelemetry;
import io.opentelemetry.api.common.*;
import io.opentelemetry.api.metrics.LongCounter;
import java.nio.charset.StandardCharsets;
import java.security.*;
import java.time.Duration;
import java.util.*;
import java.util.stream.Collectors;
import org.springframework.cloud.gateway.filter.*;
import org.springframework.cloud.gateway.route.Route;
import org.springframework.core.Ordered;
import org.springframework.core.env.Environment;
import org.springframework.core.io.ClassPathResource;
import org.springframework.data.redis.core.ReactiveStringRedisTemplate;
import org.springframework.data.redis.core.script.DefaultRedisScript;
import org.springframework.http.*;
import org.springframework.http.server.PathContainer;
import org.springframework.stereotype.Component;
import org.springframework.web.server.ServerWebExchange;
import reactor.core.publisher.Mono;

@Component
final class TrafficLimit implements GlobalFilter, Ordered {
  enum Group { BROWSE, SEARCH, LOGIN, OTP, ACCOUNT, CHECKOUT, STAFF, ADMIN, RESEND }
  record Bucket(int capacity, int interval) {
    static Bucket parse(String value) {
      String[] parts = value.split(",",-1);
      if (parts.length != 2) throw new IllegalArgumentException("Expected capacity,intervalMs");
      int size = Integer.parseInt(parts[0].trim());
      int ms = Integer.parseInt(parts[1].trim());
      if (size < 1 || ms < 1 || (long)size * ms > 86400000)
        throw new IllegalArgumentException("Invalid rate limit or refill longer than one day");
      return new Bucket(size,ms);
    }
  }

  private static final Long UNAVAILABLE = Long.MIN_VALUE;
  private final ReactiveStringRedisTemplate redis;
  private final ClientAddress addresses;
  private final boolean internal;
  private final Map<Group,Bucket> buckets = new EnumMap<>(Group.class);
  private final DefaultRedisScript<Long> script = new DefaultRedisScript<>();
  private final LongCounter requests = GlobalOpenTelemetry.getMeter("vn.mach.limits")
      .counterBuilder("shop.gateway.limit").build();

  TrafficLimit(ReactiveStringRedisTemplate redis, ClientAddress addresses, Environment env) {
    this.redis = redis;
    this.addresses = addresses;
    internal = env.matchesProfiles("internal");
    for (Group group : Group.values()) {
      String key = "shop.limits." + group.name().toLowerCase(Locale.ROOT);
      buckets.put(group,Bucket.parse(env.getRequiredProperty(key)));
    }
    script.setLocation(new ClassPathResource("bucket.lua"));
    script.setResultType(Long.class);
    script.getSha1(); // load the classpath resource before serving requests
  }

  public int getOrder() { return -100; } // before SessionCheck and its Identity calls

  static Group group(boolean internal, String route, String path, boolean read, boolean search) {
    if (internal) {
      if (route.equals("staff-login") || path.equals("/api/me/password")) return Group.STAFF;
      if (!read && path.endsWith("/invoice/resend")) return Group.RESEND;
      return Group.ADMIN;
    }
    if (path.startsWith("/api/auth/") && path.endsWith("/request")) return Group.OTP;
    if (path.startsWith("/api/auth/") || path.equals("/api/me/password")) return Group.LOGIN;
    if (!read && path.equals("/api/orders")) return Group.CHECKOUT;
    if (read && path.equals("/api/products") && search) return Group.SEARCH;
    if (read && (route.equals("catalog") || path.startsWith("/api/stock/"))) return Group.BROWSE;
    return Group.ACCOUNT;
  }

  private static String hash(String address) {
    try {
      return HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256")
        .digest(address.getBytes(StandardCharsets.UTF_8)));
    } catch (NoSuchAlgorithmException impossible) {
      throw new IllegalStateException(impossible);
    }
  }

  public Mono<Void> filter(ServerWebExchange exchange, GatewayFilterChain chain) {
    Route route = exchange.getRequiredAttribute(GATEWAY_ROUTE_ATTR);
    var req = exchange.getRequest();
    String path = req.getPath().pathWithinApplication().elements().stream()
      .filter(PathContainer.PathSegment.class::isInstance)
      .map(PathContainer.PathSegment.class::cast)
      .map(PathContainer.PathSegment::valueToMatch)
      .collect(Collectors.joining("/", "/", ""));
    boolean read = req.getMethod()==HttpMethod.GET || req.getMethod()==HttpMethod.HEAD;
    Group group = group(internal,route.getId(),path,read,req.getQueryParams().containsKey("q"));
    var bucket = buckets.get(group);
    String key = "ak:rl:v1:" + (internal ? "internal:" : "public:") + group + ":" + hash(addresses.of(req));
    var args = List.of(String.valueOf(bucket.capacity()),String.valueOf(bucket.interval()));
    // Keep the Redis error boundary upstream of chain.filter: never replay a request.
    return redis.execute(script,List.of(key),args).single()
      .timeout(Duration.ofMillis(500))
      .onErrorReturn(UNAVAILABLE)
      .flatMap(left -> {
        var headers = exchange.getResponse().getHeaders();
        headers.set("X-RateLimit-Policy", group.name().toLowerCase(Locale.ROOT));
        if (left.equals(UNAVAILABLE)) {
          boolean bypass = group==Group.BROWSE || group==Group.SEARCH;
          count(group, bypass ? "bypass" : "unavailable");
          if (bypass) {
            headers.set("X-RateLimit-Status", "bypass");
            return chain.filter(exchange);
          }
          return error(exchange, HttpStatus.SERVICE_UNAVAILABLE, 3);
        }
        headers.set("X-RateLimit-Limit", String.valueOf(bucket.capacity()));
        headers.set("X-RateLimit-Remaining", String.valueOf(Math.max(0,left)));
        if (left < 0) {
          count(group,"blocked");
          return error(exchange, HttpStatus.TOO_MANY_REQUESTS, (-left+999)/1000);
        }
        count(group,"allowed");
        return chain.filter(exchange);
      });
  }

  private void count(Group group, String result) {
    requests.add(1, Attributes.of(AttributeKey.stringKey("policy"),group.name(),
      AttributeKey.stringKey("decision"),result));
  }

  private Mono<Void> error(ServerWebExchange exchange, HttpStatus status, long seconds) {
    var response = exchange.getResponse();
    response.setStatusCode(status);
    response.getHeaders().setContentType(MediaType.APPLICATION_JSON);
    response.getHeaders().setCacheControl("no-store");
    response.getHeaders().set(HttpHeaders.RETRY_AFTER, String.valueOf(seconds));
    String message = (status == HttpStatus.TOO_MANY_REQUESTS
      ? "Bạn thao tác quá nhanh." : "Dịch vụ tạm thời chưa sẵn sàng.")
      + " Vui lòng thử lại sau " + seconds + " giây.";
    String body = "{\"status\":" + status.value() + ",\"message\":\"" + message + "\"}";
    return response.writeWith(Mono.just(response.bufferFactory().wrap(body.getBytes(StandardCharsets.UTF_8))));
  }
}
