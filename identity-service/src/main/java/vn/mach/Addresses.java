package vn.mach;

import static org.springframework.http.HttpStatus.NOT_FOUND;

import jakarta.validation.Valid;
import jakarta.validation.constraints.*;
import java.util.Objects;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.oauth2.jwt.Jwt;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;

@RestController
@RequestMapping("/api/me/addresses")
class Addresses {

  final JdbcTemplate db;

  Addresses(JdbcTemplate db) {
    this.db = db;
  }

  record Address(
    @NotBlank @Size(max = 100) String recipient,
    @NotBlank @Pattern(regexp = "(0|[+]84)[0-9]{9,10}") String phone,
    @NotBlank @Size(max = 176) String address,
    @Size(max = 60) String ward,
    @Size(max = 60) String city,
    boolean is_default
  ) {}

  @GetMapping
  Object list(@AuthenticationPrincipal Jwt jwt) {
    return db.queryForList(
      """
      select id,recipient,phone,address,ward,city,is_default from shipping_addresses
      where account_id=? order by is_default desc,id desc
      """,
      Accounts.owner(db, jwt, false)
    );
  }

  // Serialize all address mutations per account, including the first insert.
  void choose(long owner, long id) {
    db.update(
      "update shipping_addresses set is_default=false where account_id=? and is_default",
      owner
    );
    check(
      db.update(
        "update shipping_addresses set is_default=true where account_id=? and id=?",
        owner,
        id
      )
    );
  }

  void check(int count) {
    if (count != 1) throw new ResponseStatusException(
      NOT_FOUND,
      "Không tìm thấy địa chỉ"
    );
  }

  void ensureDefault(long owner) {
    db.update(
      """
      update shipping_addresses set is_default=true
      where id=(select min(id) from shipping_addresses where account_id=?)
      and not exists (select 1 from shipping_addresses where account_id=? and is_default)
      """,
      owner,
      owner
    );
  }

  @PostMapping
  @Transactional
  Object add(@AuthenticationPrincipal Jwt jwt, @Valid @RequestBody Address a) {
    long owner = Accounts.owner(db, jwt, true);
    long id = db.queryForObject(
      """
      insert into shipping_addresses(account_id,recipient,phone,address,ward,city)
      values(?,?,?,?,?,?) returning id
      """,
      Long.class,
      owner,
      a.recipient.strip(),
      a.phone,
      a.address.strip(),
      Objects.toString(a.ward, "").strip(),
      Objects.toString(a.city, "").strip()
    );
    if (a.is_default) choose(owner, id);
    else ensureDefault(owner);
    return list(jwt);
  }

  @PutMapping("/{id}")
  @Transactional
  Object edit(
    @AuthenticationPrincipal Jwt jwt,
    @PathVariable long id,
    @Valid @RequestBody Address a
  ) {
    long owner = Accounts.owner(db, jwt, true);
    check(
      db.update(
        """
        update shipping_addresses set recipient=?,phone=?,address=?,ward=?,city=?
        where account_id=? and id=?
        """,
        a.recipient.strip(),
        a.phone,
        a.address.strip(),
        Objects.toString(a.ward, "").strip(),
        Objects.toString(a.city, "").strip(),
        owner,
        id
      )
    );
    if (a.is_default) choose(owner, id);
    return list(jwt);
  }

  @PutMapping("/{id}/default")
  @Transactional
  Object makeDefault(@AuthenticationPrincipal Jwt jwt, @PathVariable long id) {
    choose(Accounts.owner(db, jwt, true), id);
    return list(jwt);
  }

  @DeleteMapping("/{id}")
  @Transactional
  Object remove(@AuthenticationPrincipal Jwt jwt, @PathVariable long id) {
    long owner = Accounts.owner(db, jwt, true);
    check(
      db.update(
        "delete from shipping_addresses where account_id=? and id=?",
        owner,
        id
      )
    );
    ensureDefault(owner);
    return list(jwt);
  }
}
