package vn.mach;

import static org.springframework.http.HttpStatus.*;

import jakarta.validation.Valid;
import jakarta.validation.constraints.*;
import java.time.*;
import java.util.*;
import org.springframework.boot.context.properties.*;
import org.springframework.cloud.client.discovery.DiscoveryClient;
import org.springframework.http.client.SimpleClientHttpRequestFactory;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.oauth2.jwt.*;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.client.*;
import org.springframework.web.server.ResponseStatusException;
import tools.jackson.databind.ObjectMapper;

/** Rebound in place by Spring Cloud after a Bus refresh, so it cannot be a record. */
@ConfigurationProperties("order.checkout")
@Validated
class Checkout {

  @Min(1)
  @Max(1000)
  private volatile int maxItemsPerOrder;

  public int getMaxItemsPerOrder() {
    return maxItemsPerOrder;
  }

  /** Rejects bad values before assignment, so a running instance keeps its last good one. */
  public void setMaxItemsPerOrder(int value) {
    if (value < 1 || value > 1000) throw new IllegalArgumentException(
      "max-items-per-order must be between 1 and 1000"
    );
    maxItemsPerOrder = value;
  }
}

@RestController
@EnableConfigurationProperties(Checkout.class)
@RequestMapping("/api")
class Orders {

  final JdbcTemplate db;
  private final DependencyGuard prices = new DependencyGuard("catalog-price", Duration.ofSeconds(2));
  final Checkout config;
  final DiscoveryClient discovery;
  final RestClient http;
  final ObjectMapper json;

  Orders(
    JdbcTemplate db,
    Checkout config,
    DiscoveryClient discovery,
    ObjectMapper json
  ) {
    this.db = db;
    this.config = config;
    this.discovery = discovery;
    this.json = json;
    var factory = new SimpleClientHttpRequestFactory();
    factory.setConnectTimeout(1500);
    factory.setReadTimeout(3000);
    http = RestClient.builder().requestFactory(factory).build();
  }

  record Product(long id, String name, String sku, long price) {}

  Product product(long id) {
    try {
      return prices.call(() -> {
        var instances = discovery.getInstances("catalog-service");
        if (instances.isEmpty()) throw new RestClientException("Catalog unavailable");
        var item = http.get()
          .uri(instances.getFirst().getUri() + "/api/products/" + id)
          .header("Cache-Control", "no-cache")
          .retrieve().body(Product.class);
        if (item == null || item.id != id || item.price <= 0)
          throw new RestClientException("Invalid catalog response");
        return item;
      });
    } catch (HttpClientErrorException.NotFound missing) {
      throw new ResponseStatusException(NOT_FOUND, "Sản phẩm không còn bán");
    } catch (RuntimeException failure) {
      // A stale or missing price must never be used to commit an order.
      throw new ResponseStatusException(SERVICE_UNAVAILABLE,
        "Catalog tạm thời chưa sẵn sàng", failure);
    }
  }

  record Item(@Positive long productId, @Min(1) @Max(1000) int quantity) {}

  record Request(
    @NotBlank @Size(max = 100) String recipient,
    @NotBlank @Pattern(regexp = "[0-9+ ]{9,16}") String phone,
    @NotBlank @Size(max = 300) String address,
    @NotEmpty @Size(max = 1000) List<@NotNull @Valid Item> items
  ) {}

  static final String FIELDS =
    "id,customer_id,recipient,phone,address,total,status,created_at";

  long uid(Jwt jwt) {
    return Long.parseLong(jwt.getSubject());
  }

  @Transactional
  @PostMapping("/orders")
  public Object create(
    @AuthenticationPrincipal Jwt jwt,
    @RequestHeader("Idempotency-Key") String key,
    @Valid @RequestBody Request r
  ) {
    if (key.isBlank() || key.length() > 128) throw new ResponseStatusException(
      BAD_REQUEST,
      "Idempotency-Key không hợp lệ"
    );
    TraceLink.capture(db);
    long user = uid(jwt);
    String payload = json.writeValueAsString(r);
    // PostgreSQL waits for the transaction owning the unique key to commit or roll back.
    var ids = db.queryForList(
      "insert into orders(customer_id,request_key,payload,recipient,phone,address) values(?,?,?,?,?,?) on conflict(customer_id,request_key) do nothing returning id",
      Long.class,
      user,
      key,
      payload,
      r.recipient,
      r.phone,
      r.address
    );
    if (ids.isEmpty()) {
      var old = db.queryForMap(
        "select id,payload from orders where customer_id=? and request_key=?",
        user,
        key
      );
      if (
        !payload.equals(old.get("payload"))
      ) throw new ResponseStatusException(
        CONFLICT,
        "Mã yêu cầu đã dùng cho nội dung khác"
      );
      return detail(jwt, (Long) old.get("id"));
    }
    long id = ids.getFirst();
    // Read once: a refresh may change the limit while this request is running.
    int limit = config.getMaxItemsPerOrder();
    if (
      r.items.stream().mapToInt(Item::quantity).sum() > limit
    ) throw new ResponseStatusException(
      BAD_REQUEST,
      "Tối đa " + limit + " sản phẩm mỗi đơn"
    );
    var quantities = new TreeMap<Long, Integer>();
    for (var item : r.items)
      quantities.merge(item.productId, item.quantity, Integer::sum);
    var products = quantities.keySet().stream().map(this::product).toList();
    long total = 0;
    // Lock stock rows in ascending product order.
    for (var p : products) {
      int qty = quantities.get(p.id);
      if (
        db.update(
          "update stock set quantity=quantity-? where product_id=? and quantity>=?",
          qty,
          p.id,
          qty
        ) == 0
      ) throw new ResponseStatusException(
        CONFLICT,
        "Không đủ tồn kho: " + p.name
      );
      db.update(
        "insert into lines values(?,?,?,?,?,?)",
        id,
        p.id,
        p.sku,
        p.name,
        p.price,
        qty
      );
      total = Math.addExact(total, Math.multiplyExact(p.price, qty));
    }
    db.update("update orders set total=? where id=?", total, id);
    enqueue(id, "PLACED");
    return detail(jwt, id);
  }

  @GetMapping("/orders")
  Object mine(@AuthenticationPrincipal Jwt jwt) {
    return db.queryForList(
      "select " + FIELDS + " from orders where customer_id=? order by id desc",
      uid(jwt)
    );
  }

  @GetMapping("/orders/{id}")
  Object detail(@AuthenticationPrincipal Jwt jwt, @PathVariable long id) {
    var row = db
      .queryForList(
        "select " + FIELDS + " from orders where id=? and customer_id=?",
        id,
        uid(jwt)
      )
      .stream()
      .findFirst()
      .orElseThrow(() ->
        new ResponseStatusException(NOT_FOUND, "Không tìm thấy đơn")
      );
    return withLines(row);
  }

  Object withLines(Map<String, Object> row) {
    row.put(
      "items",
      db.queryForList("select * from lines where order_id=?", row.get("id"))
    );
    return row;
  }

  @GetMapping("/admin/orders")
  Object all() {
    return db
      .queryForList(
        "select " +
          FIELDS +
          """
          ,(select string_agg(h.stage,',' order by h.occurred_at,h.event_id)
             from order_history h where h.order_id=orders.id) as history
          ,(select m.resend_key from order_mail m where m.order_id=orders.id and m.resend_key is not null order by m.id desc limit 1) as resend_key
          from orders order by id desc
          """
      )
      .stream()
      .map(this::withLines)
      .toList();
  }

  record State(@NotNull String status) {}

  void enqueue(long id, String stage) {
    db.update("insert into order_mail(order_id,stage) values(?,?)", id, stage);
  }

  @Transactional
  @PutMapping("/admin/orders/{id}")
  void advance(@PathVariable long id, @Valid @RequestBody State state) {
    TraceLink.capture(db);
    String from = switch (state.status) {
      case "COMPLETED" -> "CONFIRMED";
      case "CONFIRMED" -> "PLACED";
      default -> throw new ResponseStatusException(
        BAD_REQUEST,
        "Trạng thái không hợp lệ"
      );
    };
    if (
      db.update(
        "update orders set status=? where id=? and status=?",
        state.status,
        id,
        from
      ) == 0
    ) throw new ResponseStatusException(
      CONFLICT,
      "Không thể chuyển trạng thái"
    );
    enqueue(id, state.status);
  }

  @GetMapping("/stock/{id}")
  Object stock(@PathVariable long id) {
    return db.queryForMap(
      "select coalesce((select quantity from stock where product_id=?),0) quantity",
      id
    );
  }

  @GetMapping("/admin/stock")
  Object stocks() {
    return db.queryForList("""
      select s.*, m.after_qty-m.before_qty as last_change,m.occurred_at as changed_at,
        coalesce(m.after_qty=s.quantity and m.after_qty<=5,false) as low_stock
      from stock s left join lateral (
        select * from stock_movements where product_id=s.product_id
        order by event_id desc limit 1
      ) m on true
      """);
  }

  record Stock(@NotNull @Min(0) Integer quantity) {}

  @Transactional
  @PutMapping("/admin/stock/{id}")
  void change(@PathVariable long id, @Valid @RequestBody Stock stock) {
    TraceLink.capture(db);
    db.update(
      "insert into stock values(?,?) on conflict(product_id) do update set quantity=excluded.quantity",
      id,
      stock.quantity
    );
  }
}
