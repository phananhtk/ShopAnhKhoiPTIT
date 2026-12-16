package vn.mach;

import io.github.resilience4j.circuitbreaker.*;
import io.opentelemetry.api.GlobalOpenTelemetry;
import io.opentelemetry.api.common.Attributes;
import io.opentelemetry.api.common.AttributeKey;
import java.time.Duration;
import java.util.function.Supplier;
import org.springframework.web.client.HttpClientErrorException;

/** One local circuit per downstream operation. No automatic retry of writes. */
final class DependencyGuard {
  private final CircuitBreaker breaker;
  // Resilience4j's metrics belong to a state, while Prometheus expects a monotonic counter.
  private final java.util.concurrent.atomic.AtomicLong rejected = new java.util.concurrent.atomic.AtomicLong();

  DependencyGuard(String operation, Duration slow) {
    this(operation, slow, Duration.ofSeconds(10));
  }

  DependencyGuard(String operation, Duration slow, Duration wait) {
    var config = CircuitBreakerConfig.custom()
      .slidingWindowType(CircuitBreakerConfig.SlidingWindowType.COUNT_BASED)
      .slidingWindowSize(10)
      .minimumNumberOfCalls(5)
      .failureRateThreshold(50)
      .slowCallDurationThreshold(slow)
      .slowCallRateThreshold(80)
      .waitDurationInOpenState(wait)
      .permittedNumberOfCallsInHalfOpenState(2)
      .maxWaitDurationInHalfOpenState(Duration.ofSeconds(75))
      .ignoreException(e -> e instanceof HttpClientErrorException client
        && client.getStatusCode().value() != 429 && client.getStatusCode().value() != 408)
      .build();
    breaker = CircuitBreaker.of(operation, config);
    breaker.getEventPublisher().onStateTransition(e ->
      System.getLogger("DependencyGuard").log(System.Logger.Level.WARNING,
        "Circuit " + operation + " " + e.getStateTransition()));
    breaker.getEventPublisher().onCallNotPermitted(e -> rejected.incrementAndGet());
    var meter = GlobalOpenTelemetry.getMeter("vn.mach.resilience");
    var attrs = Attributes.of(AttributeKey.stringKey("operation"), operation);
    meter.gaugeBuilder("shop.circuit.state").ofLongs()
      .setDescription("0 closed, 1 half-open, 2 open")
      .buildWithCallback(obs -> obs.record(switch (breaker.getState()) {
        case CLOSED -> 0;
        case HALF_OPEN -> 1;
        default -> 2;
      }, attrs));
    meter.counterBuilder("shop.circuit.rejected")
      .buildWithCallback(obs -> obs.record(rejected.get(), attrs));
  }

  <T> T call(Supplier<T> operation) {
    return breaker.executeSupplier(operation);
  }

  long rejectedCount() {
    return rejected.get();
  }

  CircuitBreaker.State state() {
    return breaker.getState();
  }
}
