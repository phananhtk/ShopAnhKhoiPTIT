# Giám sát và truy vết Anh Khôi

[Dashboard](http://127.0.0.1:3000/d/anh-khoi) · [Explore](http://127.0.0.1:3000/explore) · [Quy tắc cảnh báo](../deploy/monitoring/alerts.yml)

![Grafana hiển thị các dịch vụ Anh Khôi](screenshots/monitoring.png)

## Khởi động

Dùng Docker context của dự án. Trên máy triển khai dùng `export DOCKER_CONTEXT=colima-mach`. Tại thư mục gốc, giữ nguyên tệp .env và volume nếu đã có dữ liệu. Khi nâng cấp, phải build lại các image Java để có agent. Lệnh sau chỉ thêm mật khẩu Grafana nếu còn thiếu.

```sh
test -f .env || cp .env.example .env
grep -q '^GRAFANA_PASSWORD=' .env || printf '\nGRAFANA_PASSWORD=%s\n' "$(openssl rand -hex 18)" >> .env
docker compose up -d --build
docker compose ps
```

Đăng nhập bằng `admin` và giá trị GRAFANA_PASSWORD trong .env. Grafana chỉ lấy mật khẩu khởi tạo khi chưa có tài khoản trên volume. Không dùng mật khẩu mẫu cho dữ liệu thật. Grafana mở cổng 3000 trên loopback. Prometheus, Tempo và các cổng thu thập nằm trong Docker. Các tệp cấu hình được đóng gói trong image để chạy được với Colima không chia sẻ thư mục dự án. Chạy lại lệnh build khi sửa cấu hình.

## Luồng dữ liệu

```mermaid
flowchart LR
  J[8 JVM có Java agent] -->|OTLP HTTP 4318| C[OpenTelemetry Collector]
  C -->|OTLP gRPC 4317| T[(Tempo)]
  P[(Prometheus)] -->|scrape 8889| C
  P -->|15692| R[RabbitMQ]
  P -->|9121| E[Redis exporter]
  E --> D[Redis]
  P -->|tự giám sát| T
  G[Grafana 3000] -->|PromQL| P
  G -->|TraceQL| T
  C -->|OTLP| A[Alloy]
  A --> L[(Loki)]
  G -->|LogQL| L
  P --> AM[Alertmanager]
  AM -->|STARTTLS| M[Gmail]
```

- Agent gắn vào Public Gateway, Internal Gateway, Identity, Catalog, Order, Search, Config Server và Discovery Server. Có thể xem HTTP, CPU và heap của từng JVM. Redis và RabbitMQ cung cấp số liệu riêng. Chưa có số liệu CPU và RAM toàn máy, agent riêng trong dịch vụ PDF hoặc số liệu nội bộ PostgreSQL và OpenSearch.
- Prometheus lấy số liệu mỗi 10 giây. Dashboard có 22 ô và tự cập nhật sau 10 giây. Lưu tối đa 3 ngày hoặc theo ngưỡng 384 MB của các khối dữ liệu. Tempo lưu trace cục bộ khoảng 24 giờ. File WAL, chỉ mục và dữ liệu đang ghi cũng cần dung lượng đĩa.
- Chỉ số JVM báo cáo phản ánh số dịch vụ còn phát số liệu trong khoảng 90 giây. HTTP bao gồm cả yêu cầu kiểm tra sức khỏe. Tỷ lệ Redis tính trên số lần đọc khóa trong 5 phút. Độ trễ p95 là ước lượng từ histogram trong 2 phút. RabbitMQ hiển thị số liệu tổng của broker, gồm cả hàng đợi của Spring Cloud Bus. Cảnh báo thiếu consumer chỉ xét ba hàng đợi ak.order, ak.stock và ak.mail.
- Mười quy tắc theo dõi mất kết nối nguồn, Redis lỗi, hàng đợi hơn 50 thông điệp, thiếu số liệu JVM, thiếu consumer, tỷ lệ 5xx vượt 5%, Alloy bỏ log, lỗi gửi email, Circuit Breaker liên tục chặn lời gọi và lỗi [kiểm tra hạn mức](rate-limiting.md) kéo dài. Prometheus đánh giá mỗi 15 giây. Xem [nhật ký và thông báo qua Gmail](logging-alerts.md).
- Collector lọc thuộc tính, bỏ sự kiện ngoại lệ, câu SQL, tham số URL và thông báo lỗi trước khi lưu trace. Nhật ký ứng dụng đi qua đường OTLP riêng, có bước lọc dữ liệu nhạy cảm trước khi chuyển sang Alloy. Bản demo mặc định lấy mẫu 100% trace gốc và tôn trọng quyết định lấy mẫu của trace cha. Đặt TRACE_RATIO=0.1 trong .env rồi tạo lại các container Java để lấy mẫu 10% trace gốc. Kiểm soát nguồn traceparent ở biên nếu mở Internet. Các backend giám sát dùng một nút và giao tiếp nội bộ không TLS.

## Demo trong một phút

1. Mở dashboard, chỉ vào số JVM và biểu đồ p95. Truy cập [tìm kiếm Xiaomi](http://127.0.0.1:5173/shop?q=xiaomi) rồi mở trang sản phẩm. Chờ khoảng 10–20 giây cho đợt thu thập tiếp theo.
2. Bấm **Trace · Tìm kiếm**, chọn một dòng GET catalog mới nhất. Mở rộng từng span để xem Gateway chuyển đến Catalog, truy vấn PostgreSQL và gọi Search. Một trace ID nhóm tất cả công việc thuộc cùng yêu cầu.
3. Để xem luồng đơn hàng trong môi trường thử dùng Mailpit, đặt đơn rồi bấm **Trace · Đơn hàng**. Có thể thay truy vấn Explore bằng `{ resource.service.name = "order-service" && name = "POST /api/orders" }`. Tìm các span `ak.order process`, `ak.stock process`, `ak.mail process` và `POST /internal/order-mail`. Nếu không có đơn thử, dùng số liệu đã ghi dưới đây.

## Dấu vết đơn đã kiểm chứng

Trong lần thử bằng cơ sở dữ liệu tạm và Mailpit, các bước dưới đây dùng chung trace ID. Các mốc tính từ lúc Gateway nhận yêu cầu. Đây là một lần chạy đơn lẻ, không đại diện cho hiệu năng khi tải cao.

| Bước | Bắt đầu (ms) | Thời lượng (ms) |
|---|---:|---:|
| Gateway nhận đơn | 0 | 405,6 |
| Order xử lý POST /api/orders | 97,6 | 305,8 |
| Catalog trả thông tin sản phẩm | 365,6 | 14,3 |
| PostgreSQL cập nhật tồn | 392,7 | 1,2 |
| Consumer ghi lịch sử đơn | 464,2 | 14,8 |
| Consumer ghi biến động kho | 468,4 | 9,9 |
| Consumer xử lý email | 468,5 | 186,1 |
| Identity nhận yêu cầu gửi thư | 498,3 | 154,7 |

Phản hồi đặt hàng kết thúc trước khi consumer xử lý email. Order V10 lưu trường traceparent trong event_outbox và order_mail. TraceLink đặt giá trị cục bộ trong giao dịch PostgreSQL để trigger có thể ghi cùng thay đổi nghiệp vụ. Publisher khôi phục ngữ cảnh cho từng lần phát, kể cả khi thử lại. Java agent truyền ngữ cảnh qua RabbitMQ và HTTP. Việc xử lý vẫn dựa trên ID sự kiện, không lấy trace ID làm khóa chống trùng. Trace của đơn thử đã được dọn cùng project tạm.

## Kiểm tra nhanh

Sau khi khởi động, chờ các dịch vụ đăng ký xong và có ít nhất hai lần scrape. Các lệnh sau chỉ đọc dữ liệu, không tạo đơn.

```sh
docker compose exec -T prometheus promtool check config /etc/prometheus/prometheus.yml
python3 tests/observability.py
python3 tests/cache.py
python3 tests/search.py
```

Bộ kiểm thử dùng tài khoản Grafana trong .env hoặc biến môi trường GRAFANA_PASSWORD. Chương trình kiểm tra các truy vấn của dashboard, mười nguồn, tám JVM, sau đó gửi truy vấn tìm kiếm có traceparent mới và xác nhận trace xuất hiện trong Tempo qua proxy của Grafana. Nếu OpenSearch đang khởi động, Catalog có thể trả kết quả từ PostgreSQL và trace tạm thời thiếu Search.
