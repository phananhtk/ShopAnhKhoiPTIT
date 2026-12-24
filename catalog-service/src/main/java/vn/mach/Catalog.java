package vn.mach;

import static org.springframework.http.HttpStatus.*;

import jakarta.validation.Valid;
import jakarta.validation.constraints.*;
import java.time.*;
import java.util.*;
import org.springframework.boot.context.properties.*;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.oauth2.jwt.*;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;

/** Rebound in place by Spring Cloud after a Bus refresh, so it cannot be a record. */
@ConfigurationProperties("catalog.pagination")
@Validated
class Paging {

  @Min(1)
  @Max(100)
  private volatile int defaultPageSize;

  public int getDefaultPageSize() {
    return defaultPageSize;
  }

  /** Rejects bad values before assignment, so a running instance keeps its last good one. */
  public void setDefaultPageSize(int value) {
    if (value < 1 || value > 100) throw new IllegalArgumentException(
      "default-page-size must be between 1 and 100"
    );
    defaultPageSize = value;
  }
}

@RestController
@EnableConfigurationProperties(Paging.class)
@RequestMapping("/api")
class Catalog {

  final JdbcTemplate db;
  final Paging config;

  final SearchSync search;
  final CatalogCache cache;

  Catalog(JdbcTemplate db, Paging config, SearchSync search, CatalogCache cache) {
    this.cache = cache;
    this.search = search;
    this.db = db;
    this.config = config;
  }

  static final String SELECT =
    "select p.*,c.parent_id,c.name category,b.name brand from storefront p join categories c on c.id=p.category_id join brands b on b.id=p.brand_id ";

  @GetMapping("/products")
  Object products(
    @RequestParam(defaultValue = "") String q,
    @RequestParam(required = false) Long category,
    @RequestParam(defaultValue = "false") boolean deals,
    @RequestParam(defaultValue = "false") boolean models,
    @RequestParam(required = false) Long brand,
    @RequestParam org.springframework.util.MultiValueMap<String,String> filters,
    @RequestParam(defaultValue = "0") long min,
    @RequestParam(defaultValue = "999999999999") long max,
    @RequestParam(defaultValue = "0") int page,
    @RequestParam(required = false) Integer size,
    @RequestParam(defaultValue = "featured") String sort
  ) {
    int limit = size == null ? config.getDefaultPageSize() : size;
    if (
      limit < 1 || limit > 100 || page < 0 || min < 0 || max < min
    ) throw new ResponseStatusException(
      BAD_REQUEST,
      "Khoảng giá hoặc phân trang không hợp lệ"
    );
    if (q.length() > 160 || q.indexOf(0) >= 0)
      throw new ResponseStatusException(BAD_REQUEST, "Từ khóa không hợp lệ");
    if (q.isBlank()) {
      return cache.read("list", 60,
        () -> listing(q,category,deals,models,brand,filters,min,max,page,limit,sort),
        category,deals,models,brand,filters.get("spec"),min,max,page,limit,sort);
    }
    return listing(q,category,deals,models,brand,filters,min,max,page,limit,sort);
  }

  private Object listing(String q, Long category, boolean deals, boolean models,
      Long brand, org.springframework.util.MultiValueMap<String,String> filters,
      long min, long max, int page, int limit, String sort) {
    String where = " where p.active and p.price between ? and ? ";
    List<Object> params = new ArrayList<>(List.of(min, max));
    String engine = "postgresql";
    if (!q.isBlank()) {
      String folded = db.queryForObject("select search_fold(?)", String.class, q.strip());
      var terms = Arrays.stream(folded.strip().split("\\s+")).distinct().toList();
      if (terms.size() > 20) throw new ResponseStatusException(BAD_REQUEST, "Quá nhiều từ khóa");
      Long[] ids = search.candidates(terms);
      if (ids != null) {
        engine = "opensearch";
        where += " and p.id = any (?::bigint[]) ";
        params.add(ids);
      } else {
        for (String term : terms) {
          where += " and search_fold(p.name || ' ' || p.sku) like ? escape '!' ";
          params.add("%" + term.replace("!", "!!").replace("%", "!%").replace("_", "!_") + "%");
        }
      }
    }
    if (models) where += " and p.id in (select id from products where source_url is not null) ";
    if (deals) where += " and p.percent is not null ";
    if (category != null) {
      where += " and (p.category_id=? or p.category_id in (select id from categories where parent_id=?))";
      params.add(category);
      params.add(category);
    }
    if (brand != null) {
      where += " and p.brand_id=?";
      params.add(brand);
    }
    var groups = new LinkedHashMap<String, List<String>>();
    for (String value : filters.getOrDefault("spec", List.of())) {
      groups.computeIfAbsent(value.split(":", 2)[0].trim(), k -> new ArrayList<>()).add(value);
    }
    for (var choices : groups.values()) {
      String slots = String.join(",", Collections.nCopies(choices.size(), "?"));
      where += " and regexp_split_to_array(trim(p.specs),'[[:space:]]*;[[:space:]]*') && ARRAY[" + slots + "]::text[] ";
      params.addAll(choices);
    }
    var total = db.queryForObject(
      "select count(*) from storefront p" + where,
      Long.class,
      params.toArray()
    );
    var by = switch (sort) {
      case "asc" -> "price,id";
      case "desc" -> "price desc,id";
      case "rating" -> "rating desc nulls last,id";
      case "new" -> "id desc";
      default -> category == null ? "id" : "id desc";
    };
    params.add(limit);
    params.add((long) page * limit);
    return Map.of(
      "engine", engine,
      "items",
      db.queryForList(
        SELECT + where + " order by p." + by + " limit ? offset ?",
        params.toArray()
      ),
      "size",
      limit,
      "page",
      page,
      "total",
      total
    );
  }

  @GetMapping("/products/facets")
  Object facets(@RequestParam(defaultValue="0") long category, @RequestParam(defaultValue="false") boolean models) {
    return cache.read("facets", 120, () -> db.queryForList("""
      with scope as (
        select p.* from storefront p join categories c on c.id=p.category_id
        where p.active and (?=0 or c.id=? or c.parent_id=?)
        and (not ? or p.id in (select id from products where source_url is not null))
      )
      select 'brand' kind, brand_id::text value, count(*) total from scope group by brand_id
      union all select 'max',max(price)::text,count(*) from scope
      union all select 'spec',value,count(distinct id) from scope,
        lateral regexp_split_to_table(trim(specs),'[[:space:]]*;[[:space:]]*') value
        where value like '%:%' group by value order by total desc,value
      """, category, category, category, models), category, models);
  }

  @GetMapping("/products/{id}")
  Object one(@PathVariable long id) {
    return cache.read("detail", 90, () -> detail(id), id);
  }

  private Object detail(long id) {
    var item = db
      .queryForList(SELECT + "where p.active and p.id=?", id)
      .stream()
      .findFirst()
      .orElseThrow(() ->
        new ResponseStatusException(NOT_FOUND, "Sản phẩm không còn bán")
      );
    item.putAll(db.queryForMap("select description,gallery,source_url from products where id=?", id));
    item.put("votes", db.queryForList("select stars,count(*) votes from ratings where product_id=? group by stars",id));
    item.put("reviews", db.queryForList("select stars,comment,updated_at from ratings where product_id=? and comment<>'' order by updated_at desc limit 20",id));
    return item;
  }

  @GetMapping("/admin/products")
  Object all() {
    return db.queryForList(
      "select p.*,o.percent,o.ends_at from products p left join offers o on p.id=o.product_id and o.ends_at>now() where not p.archived order by p.id"
    );
  }

  record Product(
    @NotBlank String name,
    @NotBlank String sku,
    @Positive long category_id,
    @Positive long brand_id,
    @Positive @Max(999999999999L) long price,
    @NotBlank String image,
    @NotBlank String specs,
    @Size(max=5000) String description,
    @Size(max=4096) String gallery,
    boolean active
  ) {}

  @PostMapping("/admin/products")
  Object create(@Valid @RequestBody Product p) {
    return db.queryForMap(
      "insert into products(name,sku,category_id,brand_id,price,image,specs,description,gallery,active) values(?,?,?,?,?,?,?,?,?,?) returning *",
      p.name,
      p.sku,
      p.category_id,
      p.brand_id,
      p.price,
      p.image,
      p.specs,
      Objects.toString(p.description, ""),
      Objects.toString(p.gallery, ""),
      p.active
    );
  }

  @PutMapping("/admin/products/{id}")
  void update(@PathVariable long id, @Valid @RequestBody Product p) {
    db.update(
      "update products set name=?,sku=?,category_id=?,brand_id=?,price=?,image=?,specs=?,description=coalesce(?,description),gallery=coalesce(?,gallery),active=? where id=? and not archived",
      p.name,
      p.sku,
      p.category_id,
      p.brand_id,
      p.price,
      p.image,
      p.specs,
      p.description,
      p.gallery,
      p.active,
      id
    );
  }

  record Offer(
    @NotNull @Min(0) @Max(90) Integer percent,
    @Min(1) @Max(365) int days
  ) {}

  @PutMapping("/admin/products/{id}/offer")
  void offer(@PathVariable long id, @Valid @RequestBody Offer offer) {
    if (offer.percent == 0) {
      db.update("delete from offers where product_id=?", id);
      return;
    }
    db.update(
      "insert into offers(product_id,percent,ends_at) values(?,?,now()+make_interval(days => ?)) on conflict(product_id) do update set percent=excluded.percent,ends_at=excluded.ends_at",
      id,
      offer.percent,
      offer.days
    );
  }

  record Vote(@Min(1) @Max(5) int stars, @Size(max=1200) String comment) {}

  @PutMapping("/ratings/{id}")
  void rate(
    @PathVariable long id,
    @AuthenticationPrincipal Jwt jwt,
    @Valid @RequestBody Vote vote
  ) {
    db.update(
      "insert into ratings(product_id,customer_id,stars,comment) values(?,?,?,coalesce(?,'')) on conflict(product_id,customer_id) do update set stars=excluded.stars,comment=coalesce(?,ratings.comment),updated_at=now()",
      id,
      Long.parseLong(jwt.getSubject()),
      vote.stars, vote.comment, vote.comment
    );
  }

  record Label(@NotBlank String name, Long parent_id) {}

  @GetMapping("/{table:categories|brands}")
  Object labels(@PathVariable String table) {
    return cache.read(table, 300, () -> labelsFromDb(table));
  }

  private Object labelsFromDb(String table) {
    if (table.equals("categories")) {
      return db.queryForList("""
        select c.*, count(p.id) total,count(p.source_url) model_total,(array_agg(p.image order by p.id desc nulls last))[1] image
        from categories c left join categories leaf on leaf.id=c.id or leaf.parent_id=c.id
        left join products p on p.category_id=leaf.id and p.active
        group by c.id order by c.id
        """);
    }
    return db.queryForList("""
      select b.* from brands b
      where b.id not in (1,2,3,4,5,101,102,103)
         or exists (select 1 from products p where p.brand_id=b.id and not p.archived)
      order by b.id
      """);
  }

  @PostMapping("/admin/{table:categories|brands}")
  void add(@PathVariable String table, @Valid @RequestBody Label label) {
    if (table.equals("categories") && label.parent_id != null) {
      if (db.update("insert into categories(name,parent_id) select ?,id from categories where id=? and parent_id is null",label.name,label.parent_id)==0)
        throw new ResponseStatusException(BAD_REQUEST,"Danh mục cha không hợp lệ");
      return;
    }
    db.update("insert into " + table + "(name) values(?)", label.name);
  }

  @PutMapping("/admin/{table:categories|brands}/{id}")
  void rename(
    @PathVariable String table,
    @PathVariable long id,
    @Valid @RequestBody Label label
  ) {
    db.update("update " + table + " set name=? where id=?", label.name, id);
  }

  @DeleteMapping("/admin/{table:categories|brands}/{id}")
  void delete(@PathVariable String table, @PathVariable long id) {
    db.update("delete from " + table + " where id=?", id);
  }
}
