package vn.mach;

import io.opentelemetry.api.trace.Span;
import io.opentelemetry.api.trace.propagation.W3CTraceContextPropagator;
import io.opentelemetry.context.Context;
import io.opentelemetry.context.Scope;
import io.opentelemetry.context.propagation.TextMapGetter;
import java.util.List;
import org.springframework.jdbc.core.JdbcTemplate;

/** Carry only W3C traceparent over a committed outbox boundary. */
final class TraceLink {
  private static final TextMapGetter<String> HEADER = new TextMapGetter<>() {
    public Iterable<String> keys(String value) { return List.of("traceparent"); }
    public String get(String value, String name) {
      return "traceparent".equals(name) ? value : null;
    }
  };

  static void capture(JdbcTemplate db) {
    var span = Span.current().getSpanContext();
    if (!span.isValid()) return;
    String parent = "00-" + span.getTraceId() + "-" + span.getSpanId() + "-" + span.getTraceFlags().asHex();
    db.queryForObject("select set_config('anhkhoi.traceparent', ?, true)", String.class, parent);
  }

  static Scope restore(String parent) {
    var root = Context.root();
    return (parent == null ? root : W3CTraceContextPropagator.getInstance()
        .extract(root, parent, HEADER)).makeCurrent();
  }
}
