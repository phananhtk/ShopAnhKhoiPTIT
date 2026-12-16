package vn.mach;

import static org.springframework.http.HttpStatus.*;

import java.sql.Timestamp;
import org.springframework.http.*;
import org.springframework.http.client.SimpleClientHttpRequestFactory;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.oauth2.jwt.Jwt;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.client.*;
import org.springframework.web.server.ResponseStatusException;
import tools.jackson.databind.ObjectMapper;

@RestController
class Invoices {

  private final JdbcTemplate db;
  private final ObjectMapper json;
  private final RestClient renderer;
  private final DependencyGuard pdf = new DependencyGuard("invoice-pdf", java.time.Duration.ofSeconds(8));

  Invoices(JdbcTemplate db, ObjectMapper json) {
    this.db = db;
    this.json = json;
    var factory = new SimpleClientHttpRequestFactory();
    factory.setConnectTimeout(2000);
    factory.setReadTimeout(12000);
    renderer = RestClient.builder().requestFactory(factory).build();
  }

  @GetMapping("/api/orders/{id}/invoice")
  ResponseEntity<byte[]> download(
    @AuthenticationPrincipal Jwt jwt,
    @PathVariable long id
  ) {
    return response(id, invoice(id, Long.parseLong(jwt.getSubject())), false);
  }

  @GetMapping("/api/admin/orders/{id}/invoice")
  ResponseEntity<byte[]> adminDownload(
    @PathVariable long id,
    @RequestParam(defaultValue = "false") boolean inline
  ) {
    long owner = db
      .queryForList("select customer_id from orders where id=?", Long.class, id)
      .stream()
      .findFirst()
      .orElseThrow(() ->
        new ResponseStatusException(NOT_FOUND, "Không tìm thấy đơn hàng")
      );
    return response(id, invoice(id, owner), inline);
  }

  private ResponseEntity<byte[]> response(long id, byte[] pdf, boolean inline) {
    return ResponseEntity.ok()
      .contentType(MediaType.APPLICATION_PDF)
      .cacheControl(CacheControl.noStore())
      .header(
        HttpHeaders.CONTENT_DISPOSITION,
        (inline ? "inline" : "attachment") +
          "; filename=\"Anh-Khoi-" +
          id +
          ".pdf\""
      )
      .body(pdf);
  }

  byte[] invoice(long id, long owner) {
    var order = db
      .queryForList(
        """
        select o.id,o.recipient,o.phone,o.address,o.total,o.created_at,i.pdf
        from orders o left join order_invoices i on i.order_id=o.id
        where o.id=? and o.customer_id=?
        """,
        id,
        owner
      )
      .stream()
      .findFirst()
      .orElseThrow(() ->
        new ResponseStatusException(NOT_FOUND, "Không tìm thấy đơn hàng")
      );
    byte[] cached = (byte[]) order.remove("pdf");
    if (cached != null) return cached;
    order.put(
      "created_at",
      ((Timestamp) order.get("created_at")).toInstant().toString()
    );
    order.put(
      "items",
      db.queryForList(
        "select name,sku,price,quantity from lines where order_id=? order by product_id",
        id
      )
    );
    byte[] generated;
    try {
      generated = pdf.call(() -> {
        byte[] bytes = renderer.post()
          .uri("http://invoice-renderer:8000/render")
          .contentType(MediaType.APPLICATION_JSON)
          .body(json.writeValueAsBytes(order))
          .retrieve()
          .body(byte[].class);
        if (bytes == null || bytes.length < 5 ||
            !new String(bytes, 0, 5, java.nio.charset.StandardCharsets.US_ASCII).equals("%PDF-"))
          throw new RestClientException("Invalid PDF");
        return bytes;
      });
    } catch (RuntimeException e) {
      throw new ResponseStatusException(SERVICE_UNAVAILABLE,
        "Chưa thể tạo hóa đơn. Vui lòng thử lại.", e);
    }
    // A simultaneous download and the email worker must return the same stored file.
    if (
      db.update(
        "insert into order_invoices(order_id,pdf) values(?,?) on conflict do nothing",
        id,
        generated
      ) == 1
    ) return generated;
    return db.queryForObject(
      "select pdf from order_invoices where order_id=?",
      byte[].class,
      id
    );
  }
}
