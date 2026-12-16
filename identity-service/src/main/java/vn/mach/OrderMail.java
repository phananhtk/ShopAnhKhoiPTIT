package vn.mach;

import jakarta.mail.MessagingException;
import java.time.Instant;
import java.util.*;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpStatus;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.mail.MailException;
import org.springframework.mail.javamail.*;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.oauth2.jwt.Jwt;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;

@RestController
class OrderMail {

  record Item(String name, String sku, long price, int quantity) {}

  record Notice(
    long id,
    long customer_id,
    String stage,
    String recipient,
    String phone,
    String address,
    long total,
    Instant created_at,
    UUID resend_key,
    String recipient_hash,
    byte[] invoice,
    List<Item> items
  ) {}

  private final JdbcTemplate db;
  private final JavaMailSender sender;
  private final String from, shopUrl, host;

  OrderMail(
    JdbcTemplate db,
    JavaMailSender sender,
    @Value("${SMTP_FROM:no-reply@anhkhoi.test}") String from,
    @Value("${SHOP_URL:http://localhost:5173}") String shopUrl,
    @Value("${spring.mail.host}") String host
  ) {
    this.db = db;
    this.sender = sender;
    this.from = from;
    this.shopUrl = shopUrl.replaceAll("/+$", "");
    this.host = host;
  }

  private void checkCaller(Jwt jwt) {
    if (
      !"order-service".equals(jwt.getSubject()) ||
      jwt.getAudience() == null ||
      !jwt.getAudience().contains("order-mail")
    ) throw new ResponseStatusException(HttpStatus.FORBIDDEN);
  }

  record Target(String email, String fingerprint, boolean allowed) {}

  @GetMapping("/internal/order-mail/recipient/{customerId}")
  Target target(
    @AuthenticationPrincipal Jwt jwt,
    @PathVariable long customerId
  ) {
    checkCaller(jwt);
    String email = db.queryForObject(
      "select email from accounts where id=?",
      String.class,
      customerId
    );
    boolean allowed =
      host.equals("mailpit") ||
      !Set.of("customer@mach.vn", "admin@mach.vn").contains(email);
    try {
      String fingerprint = HexFormat.of().formatHex(
        java.security.MessageDigest.getInstance("SHA-256").digest(
          email.getBytes(java.nio.charset.StandardCharsets.UTF_8)
        )
      );
      return new Target(email, fingerprint, allowed);
    } catch (java.security.NoSuchAlgorithmException e) {
      throw new IllegalStateException(e);
    }
  }

  @PostMapping("/internal/order-mail")
  @Transactional
  public String send(
    @AuthenticationPrincipal Jwt jwt,
    @RequestBody Notice notice
  ) {
    Target recipient = target(jwt, notice.customer_id);
    if (
      !recipient.allowed() ||
      (notice.resend_key != null &&
        !recipient.fingerprint().equals(notice.recipient_hash))
    ) return "SKIPPED";
    String email = recipient.email();
    var content = OrderTemplate.render(notice, shopUrl);
    if (
      db.update(
        "insert into order_mail_receipts(order_id,stage,delivery_key) values(?,?,?) on conflict do nothing",
        notice.id,
        notice.stage,
        notice.resend_key == null ? "auto" : notice.resend_key.toString()
      ) == 0
    ) return "SENT";
    try {
      var mime = sender.createMimeMessage();
      var message = new MimeMessageHelper(mime, true, "UTF-8");
      message.setFrom(from, "Anh Khôi");
      message.setTo(email);
      message.setSubject(content.subject());
      message.setText(content.text(), content.html());
      if ("CONFIRMED".equals(notice.stage)) {
        if (
          notice.invoice == null || notice.invoice.length == 0
        ) throw new ResponseStatusException(
          HttpStatus.BAD_REQUEST,
          "Thiếu hóa đơn PDF"
        );
        message.addAttachment(
          "Anh-Khoi-" + notice.id + ".pdf",
          new org.springframework.core.io.ByteArrayResource(notice.invoice),
          "application/pdf"
        );
      }
      sender.send(mime);
    } catch (
      MessagingException
      | MailException
      | java.io.UnsupportedEncodingException e
    ) {
      throw new ResponseStatusException(
        HttpStatus.SERVICE_UNAVAILABLE,
        "Không gửi được email đơn hàng"
      );
    }
    return "SENT";
  }
}
