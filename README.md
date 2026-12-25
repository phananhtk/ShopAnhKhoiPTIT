# Anh Khôi — Website bán thiết bị điện tử

**Đồ án học phần Kiến trúc và Thiết kế phần mềm**<br>
Học viện Công nghệ Bưu chính Viễn thông (PTIT)<br>
Lớp **D24TXCN05** · Giảng viên hướng dẫn **Lâm Duy Quý**

Anh Khôi là cửa hàng điện tử xây dựng theo kiến trúc **microservices**. Khách hàng có thể tìm sản phẩm, chọn địa chỉ giao hàng, đặt hàng và tải hóa đơn. Nhân viên dùng trang quản trị riêng để cập nhật tồn kho, xác nhận đơn và tra cứu nhật ký.

Đồ án tập trung vào hai tình huống dễ gây sai lệch dữ liệu. Nếu khách bấm đặt hàng hai lần, hệ thống cần nhận ra yêu cầu lặp. Nếu hai khách cùng mua chiếc cuối cùng, hệ thống chỉ được bán cho một người.

[**Tải tài liệu**](#tai-lieu) · [Kiến trúc](#kien-truc) · [Cài đặt](#cai-dat) · [Demo 5 phút](#demo) · [Kiểm thử](#kiem-thu) · [Tra cứu API](#api)

<a id="tai-lieu"></a>

## Tài liệu nộp và bảo vệ

| Tài liệu | Nội dung | Tải trực tiếp |
|---|---|---|
| [Báo cáo Word v3](output/doc/Bao-cao-PTIT-Anh-Khoi-v3.docx) | Bản chỉnh sửa, gồm phân công, đặc tả, kiến trúc, UML, mẫu thiết kế và kiểm thử | [Tải DOCX](https://raw.githubusercontent.com/phananhtk/ShopAnhKhoiPTIT/main/output/doc/Bao-cao-PTIT-Anh-Khoi-v3.docx) |
| [Báo cáo PDF v3](output/pdf/Bao-cao-PTIT-Anh-Khoi-v3.pdf) | 28 trang, có mục lục, danh mục hình, bảng, từ viết tắt, tài liệu tham khảo và phụ lục | [Tải PDF](https://raw.githubusercontent.com/phananhtk/ShopAnhKhoiPTIT/main/output/pdf/Bao-cao-PTIT-Anh-Khoi-v3.pdf) |
| [PowerPoint bảo vệ v3](output/slides/Anh-Khoi-PTIT-v3.pptx) | 10 slide trình bày trong 5 phút, gồm kiến trúc tổng thể, mô hình triển khai và công nghệ sử dụng. 6 slide với 12 câu hỏi phản biện và câu trả lời | [Tải PPTX](https://raw.githubusercontent.com/phananhtk/ShopAnhKhoiPTIT/main/output/slides/Anh-Khoi-PTIT-v3.pptx) |

Mở **Ghi chú** trong PowerPoint để xem lời dẫn và thời lượng của từng thành viên. Nếu trình duyệt mở PDF trong tab mới, chọn biểu tượng tải xuống để lưu tệp.

## Thành viên và phân công

| Sinh viên | Mã sinh viên | Phần việc chính |
|---|---|---|
| **Phan Phương Anh** | `K24DTCN168` | Thiết kế và triển khai dịch vụ, quản lý dữ liệu, cấu hình hạ tầng |
| **Nguyễn Hoàng Khôi** | `K24DTCN203` | Xây dựng giao diện khách hàng và quản trị, phát triển tài khoản và xác thực |

Cả hai thành viên cùng kiểm thử hệ thống, phân tích kết quả và viết báo cáo.

## Chức năng và giao diện

| Cửa hàng | Quản trị nội bộ |
|---|---|
| ![Chi tiết điện thoại Xiaomi với ảnh, giá và nút mua hàng](docs/screenshots/models-desktop.jpg) | ![Danh sách đơn hàng và thao tác xem, tải, gửi lại hóa đơn](docs/screenshots/admin-invoices.jpg) |
| Đăng ký và khôi phục mật khẩu bằng OTP email. Quản lý hồ sơ, mật khẩu và sổ địa chỉ. | Đăng nhập bằng mật khẩu và mã Authenticator. Tra cứu lịch sử hoạt động theo tài khoản và kết quả. |
| Duyệt danh mục hai cấp, tìm gần đúng, lọc theo giá, thương hiệu và thông số. Xem ảnh và đánh giá. | Quản lý sản phẩm, danh mục, thương hiệu, ưu đãi, tồn kho và lịch sử biến động. |
| Đặt hàng COD, theo dõi trạng thái, nhận thư xác nhận và tải hóa đơn PDF. | Xác nhận và hoàn tất đơn. Xem trước, tải hoặc gửi lại hóa đơn cho khách. |

**Phạm vi** gồm một kho và thanh toán khi nhận hàng (COD). Giá và tồn kho là dữ liệu mẫu. Hệ thống chưa tích hợp cổng thanh toán trực tuyến, đối soát vận chuyển hoặc hóa đơn điện tử có chữ ký số.

[Xem danh mục](docs/screenshots/models-list.jpg) · [Thanh toán](docs/screenshots/checkout-1440.jpg) · [Mẫu email](docs/screenshots/mail-confirmed-720.png) · [Nhật ký quản trị](docs/screenshots/staff-audit.jpg) · [Giao diện di động](docs/screenshots/models-mobile.jpg)

<a id="kien-truc"></a>

## Kiến trúc hệ thống

Hai giao diện React có bản dựng Nginx riêng. Public Gateway phục vụ cửa hàng. Internal Gateway chỉ nhận yêu cầu quản trị qua mạng nội bộ Docker. Hai cổng dùng chung mã nguồn với cấu hình tuyến khác nhau.

```mermaid
flowchart TB
  Shop["Cửa hàng · 5173"] --> Public["Public Gateway · 8090"]
  Admin["Quản trị · 5174"] --> Internal["Internal Gateway"]
  Public --> Identity["Identity"]
  Public --> Catalog["Catalog"]
  Public --> Orders["Order"]
  Internal --> Identity
  Internal --> Catalog
  Internal --> Orders
  Public -.-> Limits[("Redis hạn mức")]
  Internal -.-> Limits
  Identity --> IDB[("identity_db")]
  Identity --> Mail["Mailpit hoặc Gmail"]
  Catalog --> CDB[("catalog_db")]
  Catalog --> Cache[("Redis cache")]
  Catalog --> Search["Search Service"] --> Index[("OpenSearch")]
  Orders -->|Kiểm tra giá| Catalog
  Orders --> ODB[("order_db")]
  Orders --> PDF["Invoice Renderer"]
  Orders -->|Phát mã sự kiện| MQ["RabbitMQ"]
  MQ --> Worker["Tác vụ nền của Order"]
  Worker -->|Gửi thư| Identity
```

Sơ đồ trên thể hiện các luồng nghiệp vụ chính. [Sơ đồ triển khai đầy đủ](docs/architecture.md) bổ sung Eureka, Config Server, các mạng Docker và quan hệ giữa dịch vụ với dữ liệu.

| Thành phần | Trách nhiệm và công nghệ |
|---|---|
| [Frontend](frontend/) | React, TypeScript, Vite, React Router, Tailwind CSS và Nginx |
| [API Gateway](api-gateway/) | Spring Cloud Gateway kiểm tra hạn mức Redis, xác thực phiên và định tuyến |
| [Identity](identity-service/) | Tài khoản, địa chỉ, JWT, OTP, MFA, nhật ký quản trị và email |
| [Catalog](catalog-service/) | Sản phẩm, giá hiện hành, khuyến mãi, đánh giá, Redis Cache-Aside và tìm kiếm dự phòng qua PostgreSQL |
| [Search](search-service/) | Lập chỉ mục và tra cứu ID sản phẩm trong OpenSearch. Catalog lọc theo giá và trạng thái đang bán |
| [Order](order-service/) | Giao dịch đơn hàng và tồn kho, lịch sử, hóa đơn và tác vụ bất đồng bộ qua RabbitMQ |
| [Invoice Renderer](invoice-renderer/) | Dựng PDF tiếng Việt bằng Python và ReportLab. Order lưu bản đã tạo |
| [Eureka](discovery-server/) và [Config Server](config-server/) | Phát hiện dịch vụ và đọc cấu hình từ bảng `services_config` trong `config_db`. [Spring Cloud Bus](docs/config-bus.md) cập nhật cấu hình cho mọi instance khi đang chạy |
| [Giám sát](deploy/monitoring/) | OpenTelemetry, Prometheus, Grafana, Tempo, Loki, Alloy và Alertmanager |

Backend dùng **Java 21, Spring Boot 4.1.3 và Spring Cloud 2025.1.5** trong [dự án Maven đa mô-đun](pom.xml). Một tiến trình PostgreSQL 17 chứa bốn cơ sở dữ liệu riêng cho Identity, Catalog, Order và Config. Mỗi ứng dụng dùng tài khoản riêng. Flyway quản lý thay đổi lược đồ. PostgreSQL vẫn là điểm lỗi chung trên máy demo.

### Luồng đặt hàng và xử lý lỗi

```mermaid
sequenceDiagram
  participant K as Khách hàng
  participant G as Public Gateway
  participant O as Order
  participant C as Catalog
  participant D as order_db
  K->>G: POST /api/orders, JWT và Idempotency-Key
  G->>O: Chuyển yêu cầu đã kiểm tra phiên
  O->>D: Kiểm tra khóa theo khách hàng trong giao dịch
  alt Khóa đã tồn tại
    O-->>K: Trả đơn cũ hoặc 409 nếu nội dung thay đổi
  else Yêu cầu mới
    O->>C: Lấy giá hiện hành, bỏ qua cache
    C-->>O: Giá theo từng mã sản phẩm
    O->>D: Trừ kho có điều kiện
    alt Đủ hàng
      O->>D: Ghi dòng hàng, tổng tiền và tác vụ chờ rồi commit
      O-->>K: Trả mã đơn PLACED qua Gateway
    else Thiếu hàng
      O->>D: Hoàn tác toàn bộ giao dịch
      O-->>K: HTTP 409 qua Gateway
    end
  end
```

- **Chống trùng đơn.** Cặp `customer_id` và `request_key` là duy nhất. Khi mất phản hồi, trình duyệt phải gửi lại đúng khóa và nội dung ban đầu.
- **Chống bán vượt kho.** [Order](order-service/src/main/java/vn/mach/Orders.java) trừ kho theo thứ tự mã sản phẩm trong giao dịch tạo đơn. Nếu không xác minh được giá, Order hoàn tác và trả `503`.
- **Xử lý sau giao dịch.** Transactional Outbox lưu công việc chờ cùng dữ liệu nghiệp vụ. Sau commit, RabbitMQ chuyển ID tới các hàng đợi `ak.order`, `ak.stock`, `ak.mail`. Tác vụ kho chỉ ghi lịch sử, không trừ kho lần hai.
- **Vòng đời đơn.** Khách đặt đơn ở trạng thái `PLACED`. Khi Admin xác nhận, đơn chuyển sang `CONFIRMED` và thư xác nhận có PDF. Admin hoàn tất đơn ở trạng thái `COMPLETED`.

<a id="cai-dat"></a>

## Cài đặt và chạy cục bộ

### 1. Chuẩn bị

- Cài Git và Docker có Compose v2, Buildx. Nên dành cho Docker ít nhất 4 CPU, 7 GB RAM và 20 GB đĩa trống khi chạy cả OpenSearch và bộ giám sát.
- Lần dựng đầu cần kết nối Internet để tải image và thư viện. Docker đã cung cấp Java, Maven và Node.js cho quá trình build.
- Dùng Bash, Zsh hoặc WSL cho các lệnh bên dưới. Cần Python 3 và curl để chạy các kịch bản kiểm tra và demo Config Server.

### 2. Lấy mã nguồn và khởi động

```sh
git clone https://github.com/phananhtk/ShopAnhKhoiPTIT.git
cd ShopAnhKhoiPTIT
test -f .env || cp .env.example .env
docker compose config -q
docker compose up -d --build
docker compose ps
```

Nếu đã có mã nguồn, mở thư mục chứa [docker-compose.yml](docker-compose.yml) và bắt đầu từ bước tạo `.env`. Trên PowerShell, lệnh tương ứng là `if (!(Test-Path .env)) { Copy-Item .env.example .env }`.

> [!IMPORTANT]
> [Cấu hình mẫu](.env.example) dùng Mailpit để giữ thư trên máy. Chỉ dùng các khóa và mật khẩu mẫu cho demo cục bộ. Không commit `.env`, mật khẩu ứng dụng Gmail hay khóa MFA. Khi triển khai nội bộ, tạo khóa và mật khẩu riêng trước lần khởi tạo dữ liệu đầu tiên.

### 3. Kiểm tra dịch vụ

Chờ các ứng dụng đăng ký với Eureka và đồng bộ chỉ mục. Gọi API qua Gateway để kiểm tra trước khi mở giao diện.

```sh
curl -fsS 'http://127.0.0.1:8090/api/products' | python3 -c 'import json,sys; d=json.load(sys.stdin); print(d["size"], len(d["items"]), d["total"])'
```

Với dữ liệu mẫu chưa thay đổi, kết quả là `12 12 232`, lần lượt là kích thước trang, số sản phẩm trên trang đầu và tổng số sản phẩm đang bán.

| Địa chỉ trên máy chạy Docker | Mục đích |
|---|---|
| [Cửa hàng](http://127.0.0.1:5173) | Duyệt sản phẩm, đặt hàng và theo dõi đơn |
| [Quản trị](http://127.0.0.1:5174) | Quản lý cửa hàng và xem [nhật ký](http://127.0.0.1:5174/nhat-ky) |
| [Public Gateway](http://127.0.0.1:8090/api/products?q=xiaomi) | Kiểm tra JSON và trường `engine` khi tìm kiếm |
| [Mailpit](http://127.0.0.1:8025) | Đọc thư OTP, trạng thái đơn và hóa đơn thử nghiệm |
| [Eureka](http://127.0.0.1:8761) | Xem các dịch vụ đã đăng ký |
| [Grafana](http://127.0.0.1:3000/d/anh-khoi) | Đăng nhập bằng `admin` và giá trị `GRAFANA_PASSWORD` trong `.env` |

Các cổng trên mặc định chỉ lắng nghe trên loopback. Internal Gateway, Config Server và PostgreSQL không công bố cổng ra máy chủ.

### 4. Đăng nhập trên bản cài mới

| Vai trò | Email mẫu | Mật khẩu mẫu | Xác thực |
|---|---|---|---|
| Khách hàng | `customer@mach.vn` | `Demo1234!` | Đăng nhập tại cửa hàng |
| Quản trị viên | `admin@mach.vn` | `Demo1234!` | Đăng nhập tại trang quản trị và nhập mã TOTP |

Lần đầu đăng nhập quản trị, quét ngay mã QR bằng Google Authenticator hoặc Microsoft Authenticator rồi nhập 6 chữ số. Những lần sau chỉ cần mật khẩu và mã hiện tại từ ứng dụng. Không cần mã kích hoạt của máy chủ. Hoàn tất thiết lập trước buổi bảo vệ và giữ kín mã QR.

<details>
<summary>Cấu hình email thật, khôi phục MFA và xử lý lỗi khởi động</summary>

- **Email.** Chạy `python3 scripts/gmail.py` để cấu hình SMTP bằng mật khẩu ứng dụng. Lệnh cập nhật `.env` và có thể làm thay đổi nơi gửi cảnh báo. Chạy `python3 scripts/gmail.py --mailpit` khi muốn chuyển lại hộp thư thử. Hai địa chỉ mẫu `@mach.vn` chỉ nhận thông báo đơn hàng qua Mailpit.
- **Mất thiết bị MFA.** Xem [quy trình xác minh và khôi phục](docs/admin-security.md). Không đặt lại thiết bị chỉ để xử lý lỗi đồng hồ hoặc mã vừa sử dụng.
- **API trả 503 khi vừa chạy.** Kiểm tra `docker compose ps` và `docker compose logs --tail 80 discovery-server config-server catalog-service order-service`. Chờ Eureka cập nhật trước khi gọi lại.
- **Tìm kiếm trả `postgresql`.** Kiểm tra `docker compose logs --tail 80 search-service opensearch`. Khi chỉ mục chưa sẵn sàng, Catalog tạm dùng PostgreSQL.
- **Đổi mật khẩu trong tệp cấu hình.** Các volume đã tạo có thể vẫn dùng mật khẩu cũ. Không xóa volume nếu cần giữ dữ liệu.

</details>

Dùng `docker compose stop` để tạm dừng và `docker compose start` để chạy lại. Lệnh `docker compose down` gỡ container và mạng nhưng giữ volume. **Thêm `-v` sẽ xóa dữ liệu trong các volume của dự án.**

<a id="demo"></a>

## Kịch bản bảo vệ trong 5 phút

Chuẩn bị hai tab khách hàng và quản trị, Mailpit, Grafana và một terminal ở thư mục dự án. Dùng dữ liệu thử, kiểm tra sản phẩm còn hàng và đăng nhập MFA trước khi chia sẻ màn hình.

| Thời gian | Slide | Người trình bày | Thao tác và điểm cần chứng minh |
|---|---:|---|---|
| 0:00–0:15 | 1 | Phương Anh | Đặt câu hỏi về hai khách cùng mua sản phẩm cuối. |
| 0:15–0:40 | 2 | Phương Anh | Chỉ hai Gateway và bốn dịch vụ. Giải thích vì sao Order quản lý cả tồn kho. |
| 0:40–1:00 | 3 | Phương Anh | Trình bày mô hình triển khai với 25 container, các mạng Docker và những cổng được công bố. |
| 1:00–1:15 | 4 | Hoàng Khôi | Giới thiệu nhanh công nghệ theo từng lớp. |
| 1:15–1:50 | 5 | Hoàng Khôi | Tìm Xiaomi, lọc sản phẩm, mở thông số và chọn địa chỉ giao hàng. |
| 1:50–2:45 | 6 | Cả hai | Đặt COD, ghi lại mã đơn và tổng tiền. Giải thích khóa chống trùng và điều kiện trừ kho. |
| 2:45–3:25 | 7 | Hoàng Khôi | Xác nhận đúng mã đơn trên Admin. Mở Mailpit, so sánh tổng tiền và mã đơn với PDF đính kèm. |
| 3:25–4:20 | 8 | Phương Anh | Chạy demo Config Server bên dưới. Chỉ ra mọi instance đổi cấu hình mà không khởi động lại, rồi mở Grafana. |
| 4:20–4:55 | 9 | Phương Anh | Theo dõi một truy vấn qua Gateway, Catalog và Search. Trình bày p95, giới hạn phép đo và hướng kiểm thử tải ghi. |
| 4:55–5:00 | 10 | Phương Anh | Cảm ơn và nhận câu hỏi. Bấm vào chủ đề trên slide để mở trang trả lời. |

### Demo Config Server

Trên môi trường thử có kích thước trang mặc định là 12, chạy lệnh sau.

```sh
sh tests/config.sh
```

Script sửa `catalog.pagination.default-page-size` và `order.checkout.max-items-per-order` trong bảng `services_config`, gọi `busrefresh` một lần tại Config Server rồi kiểm tra từng instance Catalog và Order. Spring Cloud Bus chuyển sự kiện qua RabbitMQ nên **không cần khởi động lại dịch vụ nào**.

| Kết quả kỳ vọng | Ý nghĩa |
|---|---|
| `PASS 12` | Mọi instance đang dùng cấu hình gốc |
| `PASS 8` | Mọi instance đã nhận cấu hình mới khi đang chạy |
| `PASS 12` | Script đã khôi phục và kiểm tra lại giá trị ban đầu |
| `PASS không container nào khởi động lại` | Thời điểm khởi động của các container không đổi |

Xem [hướng dẫn demo từng bước với nhiều instance](docs/config-bus.md), gồm cách quan sát hàng đợi của Bus và câu trả lời khi được hỏi thêm.

<a id="kiem-thu"></a>

## Kiểm thử và kết quả thực nghiệm

Chạy các bài kiểm tra sau khi hệ thống sẵn sàng. Ba kịch bản Python đầu tiên chỉ đọc dữ liệu của cửa hàng. Kịch bản k6 sử dụng Docker trên mạng mặc định của dự án.

```sh
python3 tests/cache.py
python3 tests/search.py
python3 tests/observability.py
sh tests/k6/run.sh smoke
```

| Bài thử bổ sung | Cách chạy và phạm vi |
|---|---|
| Hạn mức Redis | `python3 tests/rate_limit.py` dựng Gateway, Redis và dịch vụ giả lập riêng. Với hạn mức thử 6, hai bản sao cho qua 6 trong 24 yêu cầu đồng thời và trả 429 cho 18 yêu cầu còn lại. |
| Tải đọc hỗn hợp | `sh tests/k6/run.sh load` mô phỏng tối đa 10 người dùng ảo trong khoảng 55 giây. |
| Tìm kiếm | `sh tests/k6/run.sh search` kiểm tra truy vấn Xiaomi với 4 người dùng ảo. |
| Giao dịch, MFA, email | [Kiểm tra giao dịch](tests/acceptance.py), [MFA](tests/staff_security.py) và [email](tests/order_mail.py) cần môi trường riêng với [Mailpit và dữ liệu thử](tests/order-mail.compose.yml). Các bài này thay đổi dữ liệu. |

### Kết quả k6 ngày 16/12/2026

Máy đo dùng Docker Colima với 3 CPU, 5 GiB RAM và 232 sản phẩm đang bán. Số liệu gồm lượt làm nóng và các yêu cầu HTTP đọc qua Gateway, chưa tính thời gian trình duyệt tải ảnh và dựng trang.

| Lượt đo | Yêu cầu HTTP | p95 (ms) | p99 (ms) | Lỗi HTTP |
|---|---:|---:|---:|---:|
| [Trước khi tích hợp Circuit Breaker](docs/performance/before.json) | 1.673 | 27,18 | 79,95 | 0 |
| [Sau khi tích hợp](docs/performance/after.json) | 1.657 | 26,70 | 224,07 | 0 |
| [Đo lại](docs/performance/repeat.json) | 1.694 | 21,37 | 48,63 | 0 |

Trong từng lượt đo, khoảng 95% yêu cầu hoàn thành trong dưới 28 ms. p99 còn dao động lớn. Các phép đo này chưa xác định số đơn hàng có thể xử lý mỗi giây. Xem [phương pháp đo và thử gián đoạn](docs/performance/README.md) hoặc mở [báo cáo tương tác](docs/performance/index.html) bằng trình duyệt sau khi tải mã nguồn.

<a id="api"></a>

## Tra cứu API và mã nguồn

<details>
<summary>Phát triển với JDK 21 và Node.js 22.12 trở lên</summary>

Chạy các lệnh sau từ thư mục gốc để biên dịch và cài thư viện kiểm thử trình duyệt. Các bài Playwright dùng Google Chrome trên máy.

```sh
./mvnw clean package
(cd frontend && npm ci && npm run build)
(cd tests && npm ci)
```

Khi Compose đang chạy, mở hai terminal riêng để phát triển giao diện. Vite chuyển tiếp `/api` của cửa hàng tới cổng 8090 và của Admin tới cổng 5174.

```sh
(cd frontend && npm run dev -- --port 5175)
(cd frontend && npm run dev -- --mode admin --port 5176)
```

</details>

<details>
<summary>API khách hàng và quản trị</summary>

Cửa hàng dùng `http://127.0.0.1:5173/api`. Các tuyến `/staff/` và `/admin/` dùng `http://127.0.0.1:5174/api`. Yêu cầu có xác thực gửi `Authorization: Bearer <token>`.

| Phương thức và đường dẫn | Công dụng |
|---|---|
| POST /staff/login | Kiểm tra mật khẩu Admin và tạo phiên xác thực tạm |
| POST /staff/verify | Xác minh TOTP và cấp phiên quản trị |
| GET /admin/audit | Tra cứu nhật ký quản trị |
| POST /auth/register/request | Nhận email để gửi mã đăng ký |
| POST /auth/register | Nhận name, email, password và otp dạng chuỗi 6 chữ số. Trả token và user khi thành công |
| POST /auth/login và GET /me | Đăng nhập, đọc hồ sơ |
| POST /auth/recovery/request | Nhận email, phản hồi giống nhau cho địa chỉ có và chưa có tài khoản |
| POST /auth/recovery/verify | Kiểm tra email và otp dạng chuỗi 6 chữ số, trả ticket dùng một lần |
| POST /auth/recovery/reset | Nhận email, ticket và newPassword, cập nhật mật khẩu và thu hồi phiên cũ |
| PUT /me | Cập nhật name, email, phone. Cần currentPassword khi đổi email |
| PUT /me/password | Đổi mật khẩu bằng currentPassword và newPassword |
| GET, POST /me/addresses | Xem, thêm địa chỉ với recipient, phone, address, ward, city, is_default |
| PUT, DELETE /me/addresses/{id} | Sửa hoặc xóa địa chỉ của chính mình |
| PUT /me/addresses/{id}/default | Chọn địa chỉ mặc định |
| GET /products?deals=true | Sản phẩm đang có ưu đãi |
| GET /products/facets?category=201 | Thương hiệu, mức giá tối đa và số lượng theo thuộc tính. Truyền lặp tham số spec vào GET /products để kết hợp nhiều giá trị. |
| PUT /ratings/{id} | Đánh giá sản phẩm, cần JWT, ví dụ `{"stars":5,"comment":"Hoạt động tốt"}`. Bỏ qua comment để giữ nhận xét trước đó. |
| PUT /admin/products/{id}/offer | Mức giảm 0–90% và thời hạn 1–365 ngày, ví dụ `{"percent":15,"days":7}` |
| GET /categories, /brands | Dữ liệu bộ lọc |
| GET /products?q=xiaomi&category=210&brand=211&min=0&max=30000000&sort=asc&page=0&size=12 | Trang từ 0, sort nhận featured, new, asc, desc |
| GET /products/{id}, /stock/{id} | Chi tiết và số lượng còn lại |
| POST /orders và GET /orders, /orders/{id} | Tạo, liệt kê và xem đơn của người đang đăng nhập |
| POST /admin/categories, /admin/brands và PUT hoặc DELETE cùng đường dẫn thêm /{id} | Quản lý danh mục và thương hiệu. Nhãn đang sử dụng không thể xóa |
| GET hoặc POST /admin/products và PUT /admin/products/{id} | Liệt kê, tạo, sửa hoặc ẩn sản phẩm bằng active=false. Ảnh nhận số 1–48 hoặc URL. Thông số theo mẫu `RAM: 8 GB;Pin: 12 giờ` |
| GET /admin/stock và PUT /admin/stock/{id} | Xem và đặt quantity tuyệt đối. Nhập tồn sau khi tạo sản phẩm |
| GET /orders/{id}/invoice | Tải hóa đơn application/pdf cho chủ đơn. Trả 404 khi đơn không tồn tại hoặc không thuộc tài khoản |
| GET /admin/orders/{id}/invoice | Admin tải PDF. Thêm ?inline=true để xem trước |
| GET /admin/orders/{id}/invoice/recipient | Email, dấu vân tay của địa chỉ và quyền gửi |
| POST /admin/orders/{id}/invoice/resend | Gửi fingerprint cùng header Idempotency-Key dạng UUID. Trả 202 khi tiếp nhận |
| GET /admin/orders/{id}/invoice/resend/{key} | Trạng thái yêu cầu gửi lại |
| GET /admin/orders và PUT /admin/orders/{id} | Xem đơn, gửi status theo luồng PLACED → CONFIRMED → COMPLETED |

Đặt hàng cần tiêu đề `Idempotency-Key`. Mỗi đơn mới dùng khóa riêng. Cấu hình ban đầu giới hạn tổng số lượng ở 20 đơn vị. Xem ví dụ JSON trong Phụ lục A của [báo cáo](output/pdf/Bao-cao-PTIT-Anh-Khoi-v3.pdf).

</details>

| Chủ đề | Tài liệu trong kho mã nguồn |
|---|---|
| Kiến trúc và triển khai | [Kiến trúc chi tiết](docs/architecture.md), [Docker Compose](docker-compose.yml), [Khởi tạo dữ liệu](db/init.sh) |
| Bảo mật | [MFA và Audit Log](docs/admin-security.md), [Admin trong mạng riêng](docs/admin-search.md), [Giới hạn truy cập](docs/rate-limiting.md) |
| Hiệu năng và độ tin cậy | [Tìm kiếm và Outbox](docs/search.md), [Redis và RabbitMQ](docs/cache-events.md), [Spring Cloud Bus](docs/config-bus.md), [Resilience4j và k6](docs/performance/README.md) |
| Vận hành | [Grafana và truy vết](docs/monitoring.md), [Loki, Alloy và cảnh báo](docs/logging-alerts.md) |
| Dữ liệu sản phẩm | [Nguồn ảnh và thông số](docs/product-sources.md), [Minh họa tính năng](docs/feature-sources.md), [Đối chiếu với hãng](docs/manufacturer-audit.md) |

Giao diện tham khảo cách tổ chức danh mục của [WoodMart Electronics 3](https://woodmart.xtemos.com/electronics-3/). Dự án sử dụng phông Be Vietnam Pro và biểu tượng Lucide.
