package vn.mach;

import static java.nio.charset.StandardCharsets.UTF_8;
import static org.springframework.http.HttpStatus.BAD_REQUEST;

import jakarta.validation.Valid;
import jakarta.validation.constraints.*;
import java.security.*;
import java.util.*;
import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;
import org.springframework.context.ApplicationEventPublisher;
import org.springframework.http.ResponseEntity;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;

@RestController
@RequestMapping("/api/auth/recovery")
class Recovery {

  private final JdbcTemplate db;
  private final ApplicationEventPublisher events;
  private final SecretKeySpec key;
  private final SecureRandom random = new SecureRandom();
  private final BCryptPasswordEncoder bcrypt = new BCryptPasswordEncoder();

  Recovery(
    JdbcTemplate db,
    ApplicationEventPublisher events,
    SecretKeySpec key
  ) {
    this.db = db;
    this.events = events;
    this.key = key;
  }

  record Request(@NotBlank @Email @Size(max = 150) String email) {}

  record Verify(
    @NotBlank @Email @Size(max = 150) String email,
    @NotNull @Pattern(regexp = "[0-9]{6}") String otp
  ) {}

  record Reset(
    @NotBlank @Email @Size(max = 150) String email,
    @NotNull @Pattern(regexp = "[A-Za-z0-9_-]{43}") String ticket,
    @NotBlank @Size(min = 8, max = 72) String newPassword
  ) {}

  private byte[] digest(long id, String purpose, String value) {
    try {
      Mac mac = Mac.getInstance("HmacSHA256");
      mac.init(key);
      return mac.doFinal(
        ("anh-khoi:recovery:" + purpose + ":" + id + ":" + value).getBytes(
          UTF_8
        )
      );
    } catch (GeneralSecurityException ex) {
      throw new IllegalStateException(ex);
    }
  }

  private Long lock(String email) {
    return db.query(
      "select id from accounts where email=? and role='CUSTOMER' for update",
      rs -> rs.next() ? rs.getLong("id") : null,
      email.toLowerCase(Locale.ROOT)
    );
  }

  @PostMapping("/request")
  @Transactional
  void request(@Valid @RequestBody Request form) {
    Long id = lock(form.email);
    if (id == null) return;
    String code = String.format(Locale.ROOT, "%06d", random.nextInt(1000000));
    int changed = db.update(
      """
      insert into password_reset as r(account_id,otp_hash,expires_at)
      values(?,?,now()+interval '5 minutes')
      on conflict(account_id) do update set
        otp_hash=excluded.otp_hash, ticket_hash=null, attempts=0,
        sent_at=now(), expires_at=excluded.expires_at,
        sends=case when r.window_start<=now()-interval '1 hour' then 1 else r.sends+1 end,
        window_start=case when r.window_start<=now()-interval '1 hour' then now() else r.window_start end
      where r.sent_at<=now()-interval '60 seconds'
        and (r.sends<5 or r.window_start<=now()-interval '1 hour')
      """,
      id,
      digest(id, "otp", code)
    );
    if (changed == 1) events.publishEvent(
      new RecoveryMail.Message(form.email.toLowerCase(Locale.ROOT), code)
    );
  }

  @PostMapping("/verify")
  @Transactional
  ResponseEntity<?> verify(@Valid @RequestBody Verify form) {
    Long id = lock(form.email);
    var invalid = ResponseEntity.badRequest().body(
      Map.of(
        "message",
        "Mã không đúng hoặc đã hết hạn. Hãy kiểm tra thư mới nhất hoặc yêu cầu mã mới."
      )
    );
    if (id == null) return invalid;
    List<byte[]> codes = db.query(
      """
      select otp_hash from password_reset where account_id=? and otp_hash is not null
      and attempts<5 and expires_at>now()
      """,
      (rs, n) -> rs.getBytes(1),
      id
    );
    if (codes.isEmpty()) return invalid;
    if (!MessageDigest.isEqual(codes.getFirst(), digest(id, "otp", form.otp))) {
      db.update(
        "update password_reset set attempts=attempts+1 where account_id=?",
        id
      );
      // Return normally so unsuccessful attempts are committed.
      return invalid;
    }
    byte[] bytes = new byte[32];
    random.nextBytes(bytes);
    String ticket = Base64.getUrlEncoder()
      .withoutPadding()
      .encodeToString(bytes);
    db.update(
      """
      update password_reset set otp_hash=null,ticket_hash=?,expires_at=now()+interval '5 minutes'
      where account_id=?
      """,
      digest(id, "ticket", ticket),
      id
    );
    return ResponseEntity.ok(Map.of("ticket", ticket));
  }

  @PostMapping("/reset")
  @Transactional
  void reset(@Valid @RequestBody Reset form) {
    Accounts.checkLength(form.newPassword);
    Long id = lock(form.email);
    if (
      id == null ||
      db.update(
        """
        delete from password_reset where account_id=? and ticket_hash=? and expires_at>now()
        """,
        id,
        digest(id, "ticket", form.ticket)
      ) != 1
    ) throw new ResponseStatusException(
      BAD_REQUEST,
      "Phiên xác thực đã hết hạn. Vui lòng yêu cầu mã mới."
    );
    if (
      bcrypt.matches(
        form.newPassword,
        db.queryForObject(
          "select password from accounts where id=?",
          String.class,
          id
        )
      )
    ) throw new ResponseStatusException(
      BAD_REQUEST,
      "Hãy chọn mật khẩu khác mật khẩu hiện tại."
    );
    db.update(
      "update accounts set password=?,password_version=password_version+1 where id=?",
      bcrypt.encode(form.newPassword),
      id
    );
    events.publishEvent(
      new RecoveryMail.Message(form.email.toLowerCase(Locale.ROOT), null)
    );
  }
}
