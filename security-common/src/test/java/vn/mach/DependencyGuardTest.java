package vn.mach;

import static org.junit.jupiter.api.Assertions.*;
import static io.github.resilience4j.circuitbreaker.CircuitBreaker.State.*;
import io.github.resilience4j.circuitbreaker.CallNotPermittedException;
import java.time.Duration;
import org.junit.jupiter.api.Test;
import org.springframework.http.*;
import org.springframework.web.client.HttpClientErrorException;

class DependencyGuardTest {
  @Test void rejectsUntilTwoSuccessfulProbes() throws Exception {
    var guard = new DependencyGuard("recovery", Duration.ofSeconds(2), Duration.ofMillis(200));
    for (int i=0; i<5; i++) assertThrows(IllegalStateException.class,
      () -> guard.call(() -> { throw new IllegalStateException(); }));
    assertEquals(OPEN, guard.state());
    assertThrows(CallNotPermittedException.class, () -> guard.call(() -> fail("called while open")));
    Thread.sleep(250);
    assertEquals("ok", guard.call(() -> "ok"));
    assertEquals(HALF_OPEN, guard.state());
    guard.call(() -> "ok");
    assertEquals(CLOSED, guard.state());
    assertEquals(1, guard.rejectedCount());
  }

  @Test void missingProductsDoNotOpenTheCircuit() {
    var guard = new DependencyGuard("missing", Duration.ofSeconds(1));
    for (int i=0; i<12; i++) assertThrows(HttpClientErrorException.class,
      () -> guard.call(() -> { throw new HttpClientErrorException(HttpStatus.NOT_FOUND); }));
    assertEquals(CLOSED, guard.state());
  }

  @Test void repeatedSlowSuccessesOpenTheCircuit() {
    var guard = new DependencyGuard("slow", Duration.ofNanos(1));
    for (int i=0; i<5; i++) guard.call(() -> "slow");
    assertEquals(OPEN, guard.state());
  }
}
