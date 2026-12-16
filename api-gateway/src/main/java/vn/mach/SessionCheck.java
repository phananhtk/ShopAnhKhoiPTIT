package vn.mach;

import static org.springframework.cloud.gateway.support.ServerWebExchangeUtils.GATEWAY_ROUTE_ATTR;
import static org.springframework.http.HttpStatus.SERVICE_UNAVAILABLE;
import static org.springframework.http.HttpStatus.UNAUTHORIZED;

import java.time.Duration;
import org.slf4j.LoggerFactory;
import org.springframework.web.server.ServerWebExchange;
import org.springframework.core.env.Environment;
import org.springframework.http.HttpStatus;
import org.springframework.cloud.client.loadbalancer.LoadBalanced;
import org.springframework.cloud.gateway.filter.GlobalFilter;
import org.springframework.cloud.gateway.route.Route;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.http.HttpHeaders;
import org.springframework.web.reactive.function.client.WebClient;
import reactor.core.publisher.Mono;

@Configuration
class SessionCheck {

  @Bean
  @LoadBalanced
  WebClient.Builder identityClient() {
    return WebClient.builder();
  }

  // A password change must also revoke existing tokens at the shop boundary.
  // Catalog and Order still verify JWT signatures and permissions themselves.
  @Bean
  @org.springframework.core.annotation.Order(-2)
  GlobalFilter checkSession(@LoadBalanced WebClient.Builder builder, Environment environment) {
    boolean internal = environment.matchesProfiles("internal");
    var client = builder.build();
    return (exchange, chain) -> {
      Route route = exchange.getAttribute(GATEWAY_ROUTE_ATTR);
      String auth = exchange
        .getRequest()
        .getHeaders()
        .getFirst(HttpHeaders.AUTHORIZATION);
      if (route == null || "staff-login".equals(route.getId())) {
        return chain.filter(exchange);
      }
      if (auth == null) {
        if (internal) {
          exchange.getResponse().setStatusCode(UNAUTHORIZED);
          return exchange.getResponse().setComplete();
        }
        return chain.filter(exchange);
      }
      String path=exchange.getRequest().getPath().value();
      String method=exchange.getRequest().getMethod().name();
      boolean logged=internal && (path.startsWith("/api/admin/") || path.equals("/api/me/password"));
      if (path.equals("/api/admin/audit") || path.matches("/api/admin/orders/[0-9]+/invoice/resend/.*")) logged=false;
      WebClient.RequestHeadersSpec<?> request;
      if (logged) {
        String target=path.replaceFirst("^/api/(admin|me)/","").replaceFirst("/$","");
        request=client.post().uri("http://identity-service/internal/staff-events")
          .header("X-Audit-Action",method).header("X-Audit-Target",target);
      } else {
        request=client.head().uri(internal ? "http://identity-service/api/staff/session" : "http://identity-service/api/me");
      }
      return request.header(HttpHeaders.AUTHORIZATION,auth)
        .retrieve().toBodilessEntity()
        .timeout(Duration.ofSeconds(3))
        .onErrorResume(error -> {
          var status=SERVICE_UNAVAILABLE;
          if (error instanceof org.springframework.web.reactive.function.client.WebClientResponseException e) {
            status=switch(e.getStatusCode().value()) {
              case 401 -> UNAUTHORIZED;
              case 403 -> HttpStatus.FORBIDDEN;
              case 400 -> HttpStatus.BAD_REQUEST;
              default -> SERVICE_UNAVAILABLE;
            };
          }
          exchange.getResponse().setStatusCode(status);
          return exchange.getResponse().setComplete().then(Mono.empty());
        })
        .flatMap(checked -> {
          String id=checked.getHeaders().getFirst("X-Audit-Id");
          if (id!=null) completeEvent(exchange,client,auth,id);
          return chain.filter(exchange);
        });
    };
  }

  private void completeEvent(ServerWebExchange exchange,WebClient client,String auth,String id) {
    var response=exchange.getResponse();
    response.beforeCommit(() -> {
      int code=response.getStatusCode()==null ? 200 : response.getStatusCode().value();
      return client.post().uri("http://identity-service/internal/staff-events/{id}/{code}",id,code)
        .header(HttpHeaders.AUTHORIZATION,auth).retrieve().toBodilessEntity().then()
        .timeout(Duration.ofSeconds(3)).onErrorResume(error -> {
          LoggerFactory.getLogger(SessionCheck.class).warn("Pending staff audit event {}",id);
          return Mono.empty();
        });
    });
  }
}
