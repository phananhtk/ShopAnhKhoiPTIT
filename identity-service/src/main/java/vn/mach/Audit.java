package vn.mach;

import static org.springframework.http.HttpStatus.*;
import java.util.*;
import org.springframework.http.ResponseEntity;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.oauth2.jwt.Jwt;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;

@RestController
class Audit {
  private final JdbcTemplate db;
  private final Accounts accounts;

  Audit(JdbcTemplate db,Accounts accounts) {
    this.db=db;
    this.accounts=accounts;
  }

  Map<String,Object> user(Jwt jwt) {
    if (!"ADMIN".equals(jwt.getClaimAsString("role")) ||
        !"admin".equals(jwt.getClaimAsString("portal")) ||
        !"totp".equals(jwt.getClaimAsString("mfa")) || jwt.getId()==null)
      throw new ResponseStatusException(FORBIDDEN);
    long id=Accounts.owner(db,jwt,false);
    if (!db.queryForObject("select exists(select 1 from staff_sessions where id=? and account_id=? and expires_at>now())",
        Boolean.class,UUID.fromString(jwt.getId()),id)) throw new ResponseStatusException(UNAUTHORIZED);
    var user=accounts.profile(id);
    if (!"ADMIN".equals(user.get("role"))) throw new ResponseStatusException(FORBIDDEN);
    return user;
  }

  long record(Long id,String action,String target,Integer status) {
    return db.queryForObject("""
      insert into staff_audit(actor_id,actor,action,target,status)
      values(?,coalesce((select email from accounts where id=?),'—'),?,?,?) returning id
      """,Long.class,id,id,action,target,status);
  }

  // Private service calls. Neither gateway publishes these endpoints.
  @PostMapping("/internal/staff-events")
  ResponseEntity<Void> start(@AuthenticationPrincipal Jwt jwt,
      @RequestHeader("X-Audit-Action") String action,@RequestHeader("X-Audit-Target") String target) {
    var actor=user(jwt);
    if (!action.matches("GET|POST|PUT|DELETE|PATCH|HEAD") ||
        !target.matches("(products|stock|categories|brands|orders|password|audit)(/[0-9]+)?(/offer|/invoice(/recipient|/resend)?)?"))
      throw new ResponseStatusException(BAD_REQUEST);
    long event=record((Long)actor.get("id"),action,target,null);
    return ResponseEntity.ok().header("X-Audit-Id",Long.toString(event)).build();
  }

  @PostMapping("/internal/staff-events/{event}/{status}")
  void finish(@AuthenticationPrincipal Jwt jwt,@PathVariable long event,@PathVariable int status) {
    if (!"totp".equals(jwt.getClaimAsString("mfa"))) throw new ResponseStatusException(FORBIDDEN);
    db.update("update staff_audit set status=? where id=? and actor_id=? and status is null",
      status,event,Long.parseLong(jwt.getSubject()));
  }

  @GetMapping("/api/admin/audit")
  Object list(@AuthenticationPrincipal Jwt jwt,@RequestParam(defaultValue="") String q,
      @RequestParam(defaultValue="") String result,@RequestParam(defaultValue="") String action,
      @RequestParam(defaultValue="0") int page) {
    user(jwt);
    if (page<0 || page>1000000 || q.length()>120) throw new ResponseStatusException(BAD_REQUEST);
    String where=" where strpos(lower(actor||' '||target||' '||action),lower(?))>0 and (?='' or action=?)";
    where+=switch(result) {
      case "ok" -> " and status between 200 and 299";
      case "failed" -> " and status>=400";
      case "pending" -> " and status is null";
      default -> "";
    };
    return Map.of("total",db.queryForObject("select count(*) from staff_audit"+where,Long.class,q,action,action),
      "items",db.queryForList("select id,created_at,actor,action,target,status from staff_audit"+where+
      " order by id desc limit 20 offset ?",q,action,action,page*20));
  }
}
