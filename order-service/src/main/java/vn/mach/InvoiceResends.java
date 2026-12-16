package vn.mach;

import static org.springframework.http.HttpStatus.*;

import java.util.*;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.oauth2.jwt.Jwt;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;

@RestController
@RequestMapping("/api/admin/orders/{id}/invoice")
class InvoiceResends {

  private final JdbcTemplate db;
  private final OrderMailWorker worker;

  InvoiceResends(JdbcTemplate db, OrderMailWorker worker) {
    this.db = db;
    this.worker = worker;
  }

  private Map<String, Object> find(long id, boolean lock) {
    return db
      .queryForList(
        "select customer_id,status from orders where id=?" +
          (lock ? " for update" : ""),
        id
      )
      .stream()
      .findFirst()
      .orElseThrow(() ->
        new ResponseStatusException(NOT_FOUND, "Không tìm thấy đơn hàng")
      );
  }

  @GetMapping("/recipient")
  OrderMailWorker.Target recipient(@PathVariable long id) {
    var order = find(id, false);
    try {
      return Objects.requireNonNull(
        worker.target(((Number) order.get("customer_id")).longValue())
      );
    } catch (RuntimeException e) {
      throw new ResponseStatusException(
        SERVICE_UNAVAILABLE,
        "Chưa kiểm tra được email khách hàng. Vui lòng thử lại."
      );
    }
  }

  record Request(String fingerprint) {}

  @PostMapping("/resend")
  @ResponseStatus(ACCEPTED)
  @Transactional
  Object resend(
    @PathVariable long id,
    @AuthenticationPrincipal Jwt jwt,
    @RequestHeader("Idempotency-Key") UUID key,
    @RequestBody Request request
  ) {
    TraceLink.capture(db);
    var order = find(id, true);
    if ("PLACED".equals(order.get("status"))) throw new ResponseStatusException(
      CONFLICT,
      "Hãy xác nhận đơn hàng trước khi gửi lại."
    );
    if (
      db.queryForObject(
        "select exists(select 1 from order_mail where order_id=? and resend_key=?)",
        Boolean.class,
        id,
        key
      )
    ) return status(id, key);
    if (
      request.fingerprint() == null ||
      !request.fingerprint().matches("[0-9a-f]{64}")
    ) throw new ResponseStatusException(
      BAD_REQUEST,
      "Vui lòng kiểm tra lại người nhận."
    );
    if (
      db.queryForObject(
        """
        select exists(select 1 from order_mail where order_id=? and stage='CONFIRMED'
        and (result is null or (resend_key is not null and requested_at>now()-interval '60 seconds')))
        """,
        Boolean.class,
        id
      )
    ) throw new ResponseStatusException(
      TOO_MANY_REQUESTS,
      "Thư đang được xử lý hoặc vừa được gửi lại. Vui lòng thử lại sau một phút."
    );
    db.update(
      """
      insert into order_mail(order_id,stage,resend_key,requested_by,recipient_hash)
      values(?,'CONFIRMED',?,?,?)
      """,
      id,
      key,
      Long.parseLong(jwt.getSubject()),
      request.fingerprint()
    );
    return status(id, key);
  }

  @GetMapping("/resend/{key}")
  Map<String, Object> status(@PathVariable long id, @PathVariable UUID key) {
    return db
      .queryForList(
        """
        select resend_key as key,coalesce(result,'PENDING') as result,attempts,finished_at
        from order_mail where order_id=? and resend_key=?
        """,
        id,
        key
      )
      .stream()
      .findFirst()
      .orElseThrow(() ->
        new ResponseStatusException(
          NOT_FOUND,
          "Không tìm thấy yêu cầu gửi lại."
        )
      );
  }
}
