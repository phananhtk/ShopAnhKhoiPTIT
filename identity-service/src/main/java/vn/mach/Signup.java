package vn.mach;

import static java.nio.charset.StandardCharsets.UTF_8;
import static org.springframework.http.HttpStatus.*;

import jakarta.validation.Valid;
import jakarta.validation.constraints.*;
import java.security.*;
import java.util.*;
import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;
import org.springframework.context.ApplicationEventPublisher;
import org.springframework.http.ResponseEntity;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;

@RestController
@RequestMapping("/api/auth/register")
class Signup {

  private final BCryptPasswordEncoder bcrypt = new BCryptPasswordEncoder();
  private final Accounts accounts;
  private final JdbcTemplate db;
  private final ApplicationEventPublisher events;
  private final SecretKeySpec key;
  private final SecureRandom random = new SecureRandom();

  Signup(
    Accounts accounts,
    JdbcTemplate db,
    ApplicationEventPublisher events,
    SecretKeySpec key
  ) {
    this.accounts = accounts;
    this.db = db;
    this.events = events;
    this.key = key;
  }

  record Request(@NotBlank @Email @Size(max = 150) String email) {}

  record Form(
    @NotBlank @Email @Size(max = 150) String email,
    @NotBlank @Size(max = 80) String name,
    @NotBlank @Size(min = 8, max = 72) String password,
    @NotNull @Pattern(regexp = "[0-9]{6}") String otp
  ) {}

  private byte[] digest(String email, String value) {
    try {
      Mac mac = Mac.getInstance("HmacSHA256");
      mac.init(key);
      return mac.doFinal(
        ("anh-khoi:signup:" + email + ":" + value).getBytes(UTF_8)
      );
    } catch (GeneralSecurityException ex) {
      throw new IllegalStateException(ex);
    }
  }

  @PostMapping("/request")
  @Transactional
  void request(@Valid @RequestBody Request form) {
    String email = form.email.toLowerCase(Locale.ROOT);
    if (
      db.queryForObject(
        "select exists(select 1 from accounts where email=?)",
        Boolean.class,
        email
      )
    ) throw new ResponseStatusException(
      CONFLICT,
      "Email đã được đăng ký. Hãy đăng nhập hoặc chọn Quên mật khẩu."
    );
    db.update("delete from signup_otp where sent_at<now()-interval '1 day'");
    String otp = String.format(Locale.ROOT, "%06d", random.nextInt(1000000));
    int count = db.update(
      """
      insert into signup_otp as s(email_key,otp_hash,expires_at)
      values(?,?,now()+interval '5 minutes')
      on conflict(email_key) do update set
        otp_hash=excluded.otp_hash, expires_at=excluded.expires_at, sent_at=now(), attempts=0,
        sends=case when s.window_start<=now()-interval '1 hour' then 1 else s.sends+1 end,
        window_start=case when s.window_start<=now()-interval '1 hour' then now() else s.window_start end
      where s.sent_at<=now()-interval '60 seconds'
        and (s.sends<5 or s.window_start<=now()-interval '1 hour')
      """,
      digest(email, "key"),
      digest(email, otp)
    );
    if (count == 1) events.publishEvent(
      new RecoveryMail.Message(email, otp, true)
    );
    else if (
      db.queryForObject(
        "select exists(select 1 from signup_otp where email_key=? and sends>=5 and window_start>now()-interval '1 hour' and sent_at<=now()-interval '60 seconds')",
        Boolean.class,
        digest(email, "key")
      )
    ) throw new ResponseStatusException(
      TOO_MANY_REQUESTS,
      "Đã đạt giới hạn 5 mã trong một giờ. Vui lòng thử lại sau."
    );
  }

  @PostMapping
  @Transactional
  ResponseEntity<?> register(@Valid @RequestBody Form form) {
    Accounts.checkLength(form.password);
    String email = form.email.toLowerCase(Locale.ROOT);
    byte[] emailKey = digest(email, "key");
    var codes = db.query(
      """
      select otp_hash from signup_otp where email_key=? and attempts<5
        and expires_at>now() for update
      """,
      (rs, n) -> rs.getBytes(1),
      emailKey
    );
    if (
      codes.isEmpty() ||
      !MessageDigest.isEqual(codes.getFirst(), digest(email, form.otp))
    ) {
      if (!codes.isEmpty()) db.update(
        "update signup_otp set attempts=attempts+1 where email_key=?",
        emailKey
      );
      return ResponseEntity.badRequest().body(
        Map.of(
          "message",
          "Mã không đúng, đã hết hạn hoặc đã nhập sai 5 lần. Hãy kiểm tra thư mới nhất."
        )
      );
    }
    db.update(
      "insert into accounts(email,name,password,role) values(?,?,?,'CUSTOMER')",
      email,
      form.name.strip(),
      bcrypt.encode(form.password)
    );
    db.update("delete from signup_otp where email_key=?", emailKey);
    return ResponseEntity.ok(
      accounts.login(new Accounts.Form(email, form.password, form.name))
    );
  }
}
