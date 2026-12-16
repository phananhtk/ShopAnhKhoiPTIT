package vn.mach;

import static org.springframework.http.HttpStatus.*;
import jakarta.validation.Valid;
import jakarta.validation.constraints.*;
import java.time.Instant;
import java.util.*;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.oauth2.jwt.Jwt;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;

@RestController
@RequestMapping("/api/staff")
class Staff {
  private final JdbcTemplate db;
  private final Accounts accounts;
  private final Totp totp;
  private final Audit audit;

  Staff(JdbcTemplate db, Accounts accounts, Totp totp, Audit audit) {
    this.db=db;
    this.accounts=accounts;
    this.totp=totp;
    this.audit=audit;
  }

  private void failed(long id, String action) {
    db.update("""
      update staff_mfa set failures=failures+1,
        locked_until=case when failures>=4 then now()+interval '5 minutes' end,
        challenge_hash=case when failures>=4 then null else challenge_hash end
      where account_id=?
      """,id);
    audit.record(id,action,"ADMIN",401);
    throw new ResponseStatusException(UNAUTHORIZED,"Thông tin không đúng hoặc mã đã dùng. Sau 5 lần sai, hãy chờ 5 phút.");
  }

  @PostMapping("/login")
  @Transactional(noRollbackFor=ResponseStatusException.class)
  Object login(@Valid @RequestBody Accounts.Form f) {
    Accounts.checkLength(f.password());
    var users=db.queryForList("select id,email,password,password_version from accounts where email=? and role='ADMIN' for update",f.email().toLowerCase(Locale.ROOT));
    if (users.isEmpty()) {
      audit.record(null,"PASSWORD","ADMIN",401);
      throw new ResponseStatusException(UNAUTHORIZED,"Sai email hoặc mật khẩu");
    }
    var user=users.getFirst();
    long id=(long)user.get("id");
    db.update("insert into staff_mfa(account_id) values(?) on conflict do nothing",id);
    db.update("update staff_mfa set failures=0,locked_until=null where account_id=? and locked_until<=now()",id);
    var state=db.queryForMap("select active,locked_until from staff_mfa where account_id=? for update",id);
    if (state.get("locked_until")!=null) {
      audit.record(id,"PASSWORD","ADMIN",429);
      throw new ResponseStatusException(TOO_MANY_REQUESTS,"Tạm khóa đăng nhập. Vui lòng chờ 5 phút.");
    }
    if (!accounts.matches(f.password(),(String)user.get("password"))) failed(id,"PASSWORD");
    String challenge=HexFormat.of().formatHex(totp.random(32));
    boolean setup=!(boolean)state.get("active");
    byte[] secret=setup ? totp.random(20) : null;
    db.update("""
      update staff_mfa set challenge_hash=?,challenge_until=now()+interval '5 minutes',
        version=?,secret=case when active then secret else ? end,
        activation_hash=null,activation_until=null where account_id=?
      """,Totp.hash(challenge),user.get("password_version"),setup ? totp.crypt(id,secret,true) : null,id);
    audit.record(id,"PASSWORD","ADMIN",200);
    if (!setup) return Map.of("challenge",challenge,"enroll",false);
    audit.record(id,"ENROLL","ADMIN",200);
    return Map.of("challenge",challenge,"enroll",true,"secret",Totp.base32(secret),"email",user.get("email"));
  }

  record Proof(@NotBlank @Size(max=64) String challenge,@NotBlank @Size(max=64) String code) {}

  private Map<String,Object> pending(String challenge) {
    var rows=db.queryForList("""
      select m.*,a.password_version,a.email from staff_mfa m join accounts a on a.id=m.account_id
      where m.challenge_hash=? and m.challenge_until>now() and m.version=a.password_version
        and m.locked_until is null and a.role='ADMIN' for update of a,m
      """,Totp.hash(challenge));
    if (rows.isEmpty()) {
      audit.record(null,"CHALLENGE","ADMIN",401);
      throw new ResponseStatusException(UNAUTHORIZED,"Phiên xác thực không hợp lệ. Hãy đăng nhập lại.");
    }
    return rows.getFirst();
  }

  @PostMapping("/verify")
  @Transactional(noRollbackFor=ResponseStatusException.class)
  Object verify(@Valid @RequestBody Proof f) {
    var row=pending(f.challenge());
    long id=(long)row.get("account_id");
    if (row.get("secret")==null) failed(id,"MFA");
    var key=totp.crypt(id,(byte[])row.get("secret"),false);
    long current=Instant.now().getEpochSecond()/30;
    long accepted=-1;
    for (long step=current-1;step<=current+1;step++) {
      if (Totp.matches(key,step,f.code()) && step>(long)row.get("last_step")) accepted=step;
    }
    if (accepted<0) failed(id,"MFA");
    db.update("""
      update staff_mfa set active=true,last_step=?,failures=0,challenge_hash=null,challenge_until=null
      where account_id=?
      """,accepted,id);
    if (!(boolean)row.get("active")) audit.record(id,"ACTIVATE","ADMIN",200);
    db.update("delete from staff_sessions where expires_at<=now()");
    UUID sid=UUID.randomUUID();
    db.update("insert into staff_sessions values(?,?,now()+interval '30 minutes')",sid,id);
    var user=accounts.profile(id);
    user.put("password_version",row.get("password_version"));
    audit.record(id,"MFA","ADMIN",200);
    return accounts.issue(user,sid);
  }

  @GetMapping("/session")
  Object session(@AuthenticationPrincipal Jwt jwt) {
    return audit.user(jwt);
  }

  @Transactional
  @PostMapping("/logout")
  void logout(@AuthenticationPrincipal Jwt jwt) {
    long id=Long.parseLong(jwt.getSubject());
    db.update("delete from staff_sessions where id=? and account_id=?",UUID.fromString(jwt.getId()),id);
    audit.record(id,"LOGOUT","ADMIN",200);
  }
}
