# Kiến trúc Anh Khôi

[Xác thực MFA, quản lý phiên và Audit Log](admin-security.md) dùng Identity DB. Internal Gateway kiểm tra phiên và ghi các yêu cầu nghiệp vụ quản trị qua API nội bộ của Identity.

## Giới hạn lỗi giữa dịch vụ

[Resilience4j và k6](performance/README.md) bảo vệ các lời gọi Redis, Search, Catalog, dựng PDF và gửi email. Truy vấn tìm kiếm và đồng bộ chỉ mục có hai mạch riêng. Khi dịch vụ giá không phản hồi, giao dịch tạo đơn bị hủy. Hai chỉ số OpenTelemetry cho biết trạng thái từng mạch và tổng số lần từ chối.

## Giám sát

[Tám tiến trình Java gửi số liệu và trace qua OpenTelemetry Collector](monitoring.md). Prometheus thu thập số liệu, Tempo lưu trace và Alloy chuyển nhật ký sang Loki. Grafana truy vấn cả ba nguồn. [Alertmanager gửi cảnh báo qua email](logging-alerts.md). Bản ghi outbox giữ W3C traceparent để liên kết yêu cầu đặt đơn với các tác vụ nền sau commit.

## Ranh giới triển khai

```mermaid
flowchart TB
  UI[React trên trình duyệt] -->|localhost 5173| N[Nginx]
  N -->|/api| G[Public API Gateway]
  V[Vite dev proxy] -->|localhost 8090| G
  A[React Admin] -->|localhost 5174| N2[Nginx Admin]
  N2 -->|admin-edge| IG[Internal API Gateway]
  G -->|limits| RL[(Redis hạn mức)]
  IG -->|limits| RL
  subgraph compose[Mạng Compose]
    IG --> I
    IG --> C
    IG --> O
    IG -. tra cứu .-> E
    G -->|lb://identity-service| I[Identity]
    G -->|lb://catalog-service| C[Catalog]
    G -->|lb://order-service| O[Order]
    O -->|HTTP GET sản phẩm| C
    O -->|POST /render| PDF[Invoice Renderer 8000]
    O -->|JWT nội bộ và sự kiện đơn hàng| I
    G -. tra cứu .-> E[Eureka 8761]
    I -. đăng ký .-> E
    C -. đăng ký .-> E
    O -. đăng ký và tra cứu .-> E
    C -->|khi khởi động và khi làm mới| F[Config Server 8888]
    O -->|khi khởi động và khi làm mới| F
    F -. sự kiện làm mới .-> Q
    Q -. springCloudBus .-> C
    Q -. springCloudBus .-> O
    subgraph pg[PostgreSQL 17]
      ID[(identity_db)]
      CD[(catalog_db)]
      OD[(order_db)]
      FD[(config_db)]
    end
    I -->|SMTP demo 1025| M[Mailpit]
    I -. STARTTLS 587 khi bật Gmail .-> GM[Gmail SMTP]
    I --> ID
    C -->|cache nội bộ| R[(Redis)]
    O -->|phát ID sau commit| Q[RabbitMQ]
    Q -->|ak.order, ak.stock, ak.mail| O
    C -->|products và search_outbox| CD
    C -->|search-api, truy vấn và đồng bộ| S[Search Service]
    S -->|search-data| OS[(OpenSearch)]
    O --> OD
    F -->|SELECT| FD
  end
```

[Search Service](search.md) chỉ nhận kết nối từ Catalog qua DNS Docker. Khi đang đồng bộ hoặc gặp lỗi, Catalog tìm theo tên và SKU ngay trong catalog_db.

[Giới hạn tần suất](rate-limiting.md) dùng Redis riêng trên mạng limits. Gateway trả 429 trước khi kiểm tra phiên nên các yêu cầu bị chặn ở đây được đếm trên Grafana và không ghi vào Audit Log của Identity.

Hai tiến trình Gateway dùng chung mã Java và tra cứu Eureka. Public dùng application.properties. Profile internal thay danh sách tuyến bằng application-internal.properties. Hai site có bản dựng riêng, mỗi Nginx nằm trên một mạng Docker riêng với Gateway tương ứng. Hai Gateway cùng tham gia mạng dịch vụ phía sau. Xem [phạm vi và cấu hình LAN](admin-search.md). Mỗi ứng dụng nghiệp vụ dùng thư viện security-common để kiểm tra chữ ký HS256, thời hạn JWT và vai trò ADMIN. Identity ký token khách hai giờ và token quản trị 30 phút, dùng ID tài khoản làm sub. Order lọc theo customer_id lấy từ sub. Truy vấn đơn không thuộc người gọi trả 404. Config dùng DNS Docker trực tiếp để khởi động độc lập với thời điểm đăng ký Eureka.

Identity V2 lưu địa chỉ theo ID người dùng từ JWT. Các thao tác ghi khóa dòng tài khoản trong giao dịch để tuần tự hóa thay đổi địa chỉ mặc định. Chỉ mục duy nhất có điều kiện giới hạn một địa chỉ mặc định mỗi tài khoản. Order nhận bản sao dữ liệu giao hàng lúc đặt đơn.

Khi đổi mật khẩu, Identity tăng password_version và từ chối JWT cũ trên /api/me và các đường dẫn con. Public Gateway kiểm tra phiên qua HEAD /api/me. Internal Gateway yêu cầu JWT ngoài hai bước đăng nhập và xác minh TOTP. Identity xác thực qua HEAD /api/staff/session hoặc khi tạo sự kiện kiểm toán, kiểm tra vai trò, phiên còn hiệu lực, claim portal, mfa và phiên bản mật khẩu. Phiên cũ bị từ chối với HTTP 401. Nếu Identity không sẵn sàng hoặc quá 3 giây, Gateway trả 503. Các yêu cầu công khai không có Authorization đi thẳng tới dịch vụ đích. Catalog và Order vẫn tự kiểm tra chữ ký JWT và quyền. Các dịch vụ nội bộ này không mở cổng trực tiếp ra máy chủ, cần duy trì truy cập qua Gateway để áp dụng việc thu hồi phiên.

### Bộ nhớ đệm và hàng đợi

[Redis và RabbitMQ](cache-events.md) chạy trên hai mạng nội bộ riêng. Catalog lấy phiên bản danh mục và mốc hết ưu đãi kế tiếp từ PostgreSQL để tạo khóa Redis. Order luôn yêu cầu giá trực tiếp khi chốt đơn. Cập nhật trạng thái và kho tạo dòng event_outbox ngay trong giao dịch. Sau commit, worker chuyển ID qua RabbitMQ để ghi lịch sử đơn, biến động kho và xử lý thư.

### Gửi email giao dịch

Order ghi một dòng order_mail cho mỗi cặp mã đơn và trạng thái trong cùng giao dịch tạo hoặc chuyển trạng thái đơn. Yêu cầu lặp cùng khóa không thêm sự kiện. Khi giao dịch bị hủy, sự kiện cũng bị hủy. Không tạo lại sự kiện cho trạng thái cũ khi nâng cấp.

Consumer ak.mail nhận ID từ RabbitMQ, lấy sự kiện bằng FOR UPDATE SKIP LOCKED, giữ quyền xử lý 90 giây và không khóa tồn kho khi gửi thư. Các sự kiện sau của cùng đơn chờ sự kiện trước kết thúc. Nếu gặp lỗi, tác vụ thử lại sau 10, 20, 40, 80, 160 và 320 giây, tối đa 7 lần tính cả lần đầu.

Order tìm Identity qua Eureka và gọi POST /internal/order-mail bằng JWT nội bộ có hạn 60 giây. Identity kiểm tra chủ thể và đối tượng nhận token. Gateway không định tuyến endpoint này. Identity tra email theo ID tài khoản, dựng HTML và văn bản thuần từ dữ liệu đơn, sau đó gửi qua SMTP. Bảng order_mail_receipts chống lặp khi phản hồi bị mất sau khi giao dịch gửi đã commit. SMTP và PostgreSQL không có giao dịch chung nên vẫn có thể trùng thư nếu SMTP đã nhận nhưng Identity dừng trước khi lưu kết quả.

### Đăng ký tài khoản

Identity V4 nhận email tại `POST /api/auth/register/request`. Hệ thống lưu HMAC của địa chỉ email và mã OTP trong bảng signup_otp, tách khỏi dữ liệu khôi phục. Mailpit nhận thư khi chạy demo. Khi kích hoạt SMTP Gmail, thư được chuyển tới hộp thư thật qua STARTTLS. Trình duyệt chỉ giữ thông tin đăng ký đang chờ trong bộ nhớ trang.

Khi nhận `POST /api/auth/register`, Identity khóa dòng mã, kiểm tra thời hạn và số lần nhập sai. Việc tạo tài khoản và xóa mã diễn ra trong cùng giao dịch. Các yêu cầu cũ quá một ngày được dọn khi có yêu cầu gửi mã mới.

### Khôi phục tài khoản

Identity V3 lưu một dòng khôi phục cho mỗi tài khoản yêu cầu mã. Các bước khóa dòng tài khoản trong giao dịch. Mã OTP và quyền đặt lại mật khẩu được lưu dưới dạng HMAC-SHA256, phân biệt theo mục đích và mã tài khoản. Mailpit nhận thư thử qua SMTP sau khi giao dịch hoàn tất. Việc gửi thư chạy bất đồng bộ nên phản hồi HTTP của bước yêu cầu không xác nhận thư đã đến.

Mỗi OTP có hiệu lực 5 phút, tối đa 5 lần nhập sai. Gửi lại sau ít nhất 60 giây sẽ thay mã cũ. Giới hạn 5 thư trong cửa sổ một giờ tính từ lần gửi đầu. Khi xác minh đúng, Identity thay OTP bằng quyền đặt lại mật khẩu dùng một lần trong 5 phút. Trình duyệt chỉ giữ quyền này trong bộ nhớ trang. Đổi email hoặc mật khẩu xóa yêu cầu khôi phục đang chờ. Khi đặt lại thành công, Identity tăng phiên bản mật khẩu, gửi thư thông báo và yêu cầu đăng nhập lại.

### Hóa đơn PDF

Order kiểm tra chủ đơn từ JWT trước khi đọc bản PDF đã lưu. Nếu chưa có bản PDF, Order lấy thông tin của orders và lines theo mã đơn rồi gọi invoice-renderer qua DNS nội bộ Docker. Dịch vụ Python dùng ReportLab với phông Be Vietnam Pro nhúng trong PDF, không công bố cổng ra máy chủ và không lưu dữ liệu đơn. Phông chữ được phân phối cùng giấy phép trong invoice-renderer/fonts/OFL.txt.

Order lưu PDF lần đầu trong order_invoices với khóa chính order_id. Nếu tải và gửi thư đồng thời, tiến trình ghi sau đọc lại bản đã lưu. Không phụ thuộc giá hiện tại của Catalog. Tác vụ gửi thư chỉ chuyển PDF đến Identity khi xử lý CONFIRMED. Nếu chưa kết xuất được, tác vụ tự thử lại theo lịch của order_mail. PDF đã lưu vẫn tải được khi invoice-renderer tạm ngừng. Endpoint tải yêu cầu đăng nhập và trả Cache-Control no-store.

### Quản trị và gửi lại hóa đơn

Spring Security giới hạn các đường dẫn /api/admin/orders cho vai trò ADMIN. Order tra chủ đơn và dùng lại bản PDF lưu trong order_invoices. Trình duyệt tải PDF qua yêu cầu có JWT và dùng PDF.js để xem trực tiếp. Không có liên kết công khai chứa token.

Yêu cầu gửi lại cho đơn CONFIRMED hoặc COMPLETED ghi mã quản trị viên, thời điểm, UUID và SHA-256 của địa chỉ email vào order_mail. Địa chỉ được tra qua Identity, không nhận địa chỉ đích tùy ý từ trình duyệt. Identity so sánh dấu vân tay với email hiện tại trước khi gửi. Nếu khác, kết quả là SKIPPED. Khóa dòng đơn và chỉ mục duy nhất ngăn tạo nhiều sự kiện khi gửi lặp. Identity lưu delivery_key riêng cho từng UUID, trong khi thư tự động dùng khóa auto. Trạng thái SENT xác nhận SMTP đã nhận thư, không xác nhận khách đã mở thư.

## Quyền sở hữu dữ liệu

| Ứng dụng | Database và tài khoản | Bảng | Trách nhiệm |
|---|---|---|---|
| Identity | identity_db / identity_app | accounts, shipping_addresses, password_reset, signup_otp, order_mail_receipts | Tên, email duy nhất, điện thoại, mật khẩu băm BCrypt, vai trò, sổ địa chỉ |
| Catalog | catalog_db / catalog_app | categories, brands, products, offers, ratings, catalog_generation, search_outbox, search_state | SKU, tên, ảnh, thông số, giá hiện hành và cờ đang bán |
| Order | order_db / order_app | stock, orders, lines, order_mail, order_invoices, event_outbox, order_history, stock_movements | Tồn theo product_id, giao hàng COD, khóa yêu cầu, trạng thái, bản chụp từng dòng |
| Config | config_db / config_app | services_config | Chỉ đọc giá trị không nhạy cảm theo ứng dụng, profile, label và khóa |
| Discovery và Gateway | Redis dành cho hạn mức Gateway | Khóa tạm theo IP và nhóm API | Danh bạ dịch vụ trong bộ nhớ và định tuyến HTTP |

Postgres khởi tạo các role và thu hồi CONNECT của PUBLIC trên các DB ứng dụng. Ba service nghiệp vụ chạy Flyway bằng chủ sở hữu DB tương ứng. Script db/init.sh chạy khi volume mới, tạo và seed bảng cấu hình bằng postgres. Không có khóa ngoại xuyên DB. Giỏ tạm lưu trên trình duyệt. V1 tạo sản phẩm 1–16. V2 bổ sung các mã 101–116 ở Catalog và tồn ban đầu tương ứng ở Order. View storefront tính giá từ mức giảm còn thời hạn và tổng hợp điểm đánh giá. Giá niêm yết do admin quản lý trên bảng products. Client lưu danh sách yêu thích và so sánh trong localStorage. Sản phẩm tạo thêm có tồn mặc định bằng 0 cho tới khi admin nhập kho.

## Đặt hàng

```mermaid
sequenceDiagram
  actor U as Khách
  participant G as Nginx và Gateway
  participant O as Order
  participant D as order_db
  participant E as Eureka client
  participant C as Catalog
  U->>G: POST /api/orders, JWT, Idempotency-Key
  G->>O: Người nhận và danh sách ID, số lượng
  O->>O: Xác minh JWT và dữ liệu
  O->>D: BEGIN, INSERT orders ON CONFLICT DO NOTHING
  alt Khóa đã tồn tại cho khách này
    O->>D: Đọc payload và đơn đã commit
    O-->>G: Cùng nội dung trả đơn, khác nội dung trả 409
  else Đơn mới
    O->>O: Kiểm tra tổng số lượng, gộp và sắp ID
    O->>E: Tra cứu catalog-service
    loop Mỗi ID khác nhau
      O->>C: GET /api/products/{id} với Cache-Control no-cache
      C-->>O: ID, SKU, tên, đơn giá
    end
    loop Theo ID tăng dần
      O->>D: UPDATE stock có điều kiện số lượng
      O->>D: INSERT lines nếu đủ hàng
    end
    alt Mọi dòng thành công
      O->>D: UPDATE total, ghi order_mail và COMMIT cùng các sự kiện
      O-->>G: Đơn đã tạo
    else Lỗi ở bất kỳ bước nào
      O->>D: ROLLBACK
      O-->>G: 409 thiếu tồn hoặc 503 khi Catalog gián đoạn
    end
  end
  G-->>U: Kết quả
```

**Vì sao Order giữ tồn kho?** Đặt hàng phải ghi đơn, dòng hàng và phần tồn bị trừ cùng lúc. Đặt cả ba bảng trong order_db cho phép dùng một transaction PostgreSQL. Catalog chỉ cung cấp giá và mô tả. Khi giá thay đổi, lịch sử vẫn dùng tên, SKU và đơn giá đã lưu trong lines.

**Cạnh tranh.** Câu lệnh UPDATE chỉ trừ khi quantity đủ. PostgreSQL khóa dòng và kiểm tra lại điều kiện sau khi giao dịch trước kết thúc. Nếu còn một chiếc, chỉ một người có thể cập nhật một dòng. Kết quả 0 dòng gây ngoại lệ và hoàn tác toàn bộ. Các yêu cầu khóa theo ID tăng dần để giảm nguy cơ deadlock. Order lấy đủ thông tin trước khi khóa các dòng tồn, với timeout kết nối 1,5 giây và đọc 3 giây cho từng lần gọi.

**Chống lặp.** UNIQUE(customer_id, request_key) buộc yêu cầu trùng chờ kết quả của yêu cầu đầu. Sau commit, truy vấn kế tiếp ở READ COMMITTED đọc được đơn cũ. Nếu giao dịch đầu rollback, yêu cầu đang chờ có thể tạo đơn. Nội dung so sánh là DTO đã tuần tự hóa, gồm thứ tự dòng hàng. Khi retry, giữ nguyên nội dung và khóa. Mỗi lần chuyển trạng thái cũng kiểm tra trạng thái trước trong WHERE.

## Đọc cấu hình

```mermaid
sequenceDiagram
  participant P as PostgreSQL
  participant D as Compose
  participant S as Config Server
  participant A as Catalog hoặc Order
  P->>P: init.sh tạo services_config và seed local/main
  D->>P: Kiểm tra truy cập bằng config_app
  D->>S: Khởi động profile jdbc
  D->>S: GET /catalog-service/local/main
  S->>P: SELECT property_key, property_value
  S-->>D: Có default-page-size
  D->>A: Khởi động docker,local
  A->>S: Import configserver theo tên ứng dụng và main
  S->>P: Đọc default và các profile được kích hoạt
  P-->>S: Các cặp khóa và giá trị
  S-->>A: Property sources
  A->>A: Bind ConfigurationProperties và validate
```

Truy vấn JDBC theo profile nhận application, profile, label. Truy vấn không có profile nhận application, label và cố định profile = 'default'. Import bắt buộc và fail-fast giúp phát hiện lỗi kết nối khi khởi động. Giá trị mặc định của trang phải từ 1 đến 100, giới hạn số lượng từ 1 đến 1000. Sửa SQL chưa làm instance đang chạy thay đổi. Gọi busrefresh tại Config Server để [Spring Cloud Bus](config-bus.md) báo cho mọi instance đọc lại cấu hình qua RabbitMQ, không cần khởi động lại.
