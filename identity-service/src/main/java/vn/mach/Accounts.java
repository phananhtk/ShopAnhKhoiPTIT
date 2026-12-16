package vn.mach;

import static java.nio.charset.StandardCharsets.UTF_8;
import static org.springframework.http.HttpStatus.*;

import com.nimbusds.jose.jwk.source.ImmutableSecret;
import jakarta.validation.Valid;
import jakarta.validation.constraints.*;
import java.time.*;
import java.util.*;
import javax.crypto.spec.SecretKeySpec;
import org.springframework.boot.context.properties.*;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.oauth2.jose.jws.MacAlgorithm;
import org.springframework.security.oauth2.jwt.*;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;

@RestController
@RequestMapping("/api")
class Accounts implements org.springframework.boot.CommandLineRunner {

  final JdbcTemplate db;
  final JwtEncoder encoder;
  final BCryptPasswordEncoder bcrypt = new BCryptPasswordEncoder();

  Accounts(JdbcTemplate db, SecretKeySpec key) {
    this.db = db;
    encoder = new NimbusJwtEncoder(new ImmutableSecret<>(key));
  }

  public void run(String... args) {
    for (String role : List.of("CUSTOMER", "ADMIN"))
      db.update(
        "insert into accounts(email,name,password,role) values(?,?,?,?) on conflict do nothing",
        role.toLowerCase() + "@mach.vn",
        role.equals("ADMIN") ? "Quản trị" : "Minh Anh",
        bcrypt.encode("Demo1234!"),
        role
      );
  }

  record Form(
    @NotBlank @Email @Size(max = 150) String email,
    @NotEmpty @Size(min = 8, max = 72) String password,
    String name
  ) {}

  @PostMapping("/auth/login")
  Object login(@Valid @RequestBody Form f) {
    checkLength(f.password);
    var rows = db.queryForList(
      "select * from accounts where email=?",
      f.email.toLowerCase(Locale.ROOT)
    );
    if (
      rows.isEmpty() ||
      !bcrypt.matches(f.password, (String) rows.getFirst().get("password")) ||
      !"CUSTOMER".equals(rows.getFirst().get("role"))
    ) throw new ResponseStatusException(
      UNAUTHORIZED,
      "Sai email hoặc mật khẩu"
    );
    var user = rows.getFirst();
    user.remove("password");
    return issue(user, null);
  }

  Object issue(Map<String,Object> user, UUID session) {
    boolean staff = session != null;
    var now = Instant.now();
    var builder = JwtClaimsSet.builder();
    if (staff) builder.id(session.toString()).claim("mfa","totp");
    var claims = builder
      .subject(user.get("id").toString())
      .claim("role", user.get("role"))
      .claim("portal", staff ? "admin" : "shop")
      .claim("pv", user.remove("password_version"))
      .issuedAt(now)
      .expiresAt(now.plusSeconds(staff ? 1800 : 7200))
      .build();
    return Map.of(
      "user",
      user,
      "token",
      encoder
        .encode(
          JwtEncoderParameters.from(
            JwsHeader.with(MacAlgorithm.HS256).build(),
            claims
          )
        )
        .getTokenValue()
    );
  }

  boolean matches(String password, String hash) {
    return bcrypt.matches(password,hash);
  }

  static void checkLength(String password) {
    if (password.getBytes(UTF_8).length > 72) throw new ResponseStatusException(
      BAD_REQUEST,
      "Mật khẩu vượt quá 72 byte"
    );
  }

  static long owner(JdbcTemplate db, Jwt jwt, boolean lock) {
    long id = Long.parseLong(jwt.getSubject());
    long version = db.queryForObject(
      "select password_version from accounts where id=?" +
        (lock ? " for update" : ""),
      Long.class,
      id
    );
    Number claim = jwt.getClaim("pv");
    if (
      version != (claim == null ? 0 : claim.longValue())
    ) throw new ResponseStatusException(
      UNAUTHORIZED,
      "Mật khẩu đã thay đổi. Vui lòng đăng nhập lại."
    );
    return id;
  }

  Map<String, Object> profile(long id) {
    return db.queryForMap(
      "select id,email,name,phone,role from accounts where id=?",
      id
    );
  }

  @GetMapping("/me")
  Object me(@AuthenticationPrincipal Jwt jwt) {
    if (!"CUSTOMER".equals(jwt.getClaimAsString("role")))
      throw new ResponseStatusException(FORBIDDEN);
    return profile(owner(db, jwt, false));
  }

  record Profile(
    @NotBlank @Size(max = 80) String name,
    @NotBlank @Email @Size(max = 150) String email,
    @Pattern(regexp = "(|(0|[+]84)[0-9]{9,10})") String phone,
    @Size(max = 72) String currentPassword
  ) {}

  void verify(long id, String password) {
    if (
      password == null ||
      password.getBytes(UTF_8).length > 72 ||
      !bcrypt.matches(
        password,
        db.queryForObject(
          "select password from accounts where id=?",
          String.class,
          id
        )
      )
    ) throw new ResponseStatusException(
      BAD_REQUEST,
      "Mật khẩu hiện tại không đúng"
    );
  }

  @Transactional
  @PutMapping("/me")
  Object edit(@AuthenticationPrincipal Jwt jwt, @Valid @RequestBody Profile p) {
    long id = owner(db, jwt, true);
    String email = p.email.toLowerCase(Locale.ROOT);
    if (
      !email.equals(
        db.queryForObject(
          "select email from accounts where id=?",
          String.class,
          id
        )
      )
    ) verify(id, p.currentPassword);
    db.update(
      "update accounts set name=?,email=?,phone=? where id=?",
      p.name.strip(),
      email,
      Objects.requireNonNullElse(p.phone, ""),
      id
    );
    return profile(id);
  }

  record PasswordChange(
    @NotEmpty @Size(max = 72) String currentPassword,
    @NotBlank @Size(min = 8, max = 72) String newPassword
  ) {}

  @Transactional
  @PutMapping("/me/password")
  void changePassword(
    @AuthenticationPrincipal Jwt jwt,
    @Valid @RequestBody PasswordChange p
  ) {
    long id = owner(db, jwt, true);
    verify(id, p.currentPassword);
    checkLength(p.newPassword);
    if (
      p.currentPassword.equals(p.newPassword)
    ) throw new ResponseStatusException(
      BAD_REQUEST,
      "Mật khẩu mới phải khác mật khẩu hiện tại"
    );
    db.update(
      "update accounts set password=?,password_version=password_version+1 where id=?",
      bcrypt.encode(p.newPassword),
      id
    );
  }
}
