# Redis và RabbitMQ trong cửa hàng Anh Khôi

## Cập nhật bản cũ

Giữ lại các volume dữ liệu. Nếu tệp .env chưa có RABBIT_PASSWORD, chạy lệnh dưới đây từ thư mục dự án. Tài khoản RabbitMQ được khởi tạo ở lần đầu dùng volume rabbit-data. Việc sửa .env về sau không tự đổi mật khẩu của tài khoản đã tạo.

```sh
test -f .env || cp .env.example .env
grep -q '^RABBIT_PASSWORD=' .env || printf '\nRABBIT_PASSWORD=%s\n' "$(openssl rand -hex 24)" >> .env
docker compose up -d --build
```

Catalog dùng Redis trên mạng cache. Hai Gateway dùng [Redis riêng cho hạn mức](rate-limiting.md) trên mạng limits. RabbitMQ nằm trên mạng events, dùng cho sự kiện đơn hàng của Order và [Spring Cloud Bus](config-bus.md) giữa Config Server, Catalog và Order. Cả hai đều không công bố cổng ra máy chủ. Bản demo chỉ dùng một nút cho mỗi dịch vụ. Khi đưa lên môi trường thật, cần tài khoản và mật khẩu riêng, TLS, giám sát bộ nhớ và dung lượng đĩa, chính sách lưu lịch sử cùng phương án chịu lỗi.

## Đọc dữ liệu cửa hàng

Catalog kiểm tra phiên bản trong catalog_db và thời điểm khuyến mãi đang chạy kết thúc gần nhất. Hai giá trị này cùng tham số truy vấn đã băm tạo thành khóa Redis. Khi trúng cache, Catalog trả JSON đã kết xuất. Khi trượt cache, Catalog đọc dữ liệu và lưu kết quả thành công. Phản hồi có header X-Catalog-Cache với giá trị HIT hoặc MISS. Dùng Cache-Control no-cache để bỏ qua Redis.

| Dữ liệu | TTL |
|---|---:|
| Trang chủ và danh sách không có từ khóa, bao gồm lọc và phân trang | 60 giây |
| Chi tiết, thư viện ảnh và đánh giá công khai | 90 giây |
| Bộ lọc theo danh mục | 120 giây |
| Danh mục và thương hiệu | 300 giây |

Flyway Catalog V10 cài trigger đổi phiên bản trong cùng giao dịch khi sửa sản phẩm, danh mục, thương hiệu, khuyến mãi hoặc đánh giá. Khóa cũ tự hết hạn. Khi ưu đãi kết thúc, mốc thời gian trong khóa thay đổi ngay cả khi không có thao tác ghi. Phiên bản chung đơn giản hóa đồng bộ giữa nhiều instance, nhưng làm giảm tỷ lệ trúng cache khi danh mục liên tục thay đổi. Mỗi lượt HIT vẫn cần một truy vấn PostgreSQL nhỏ.

Redis giới hạn 96 MB, loại khóa ít được truy cập theo allkeys-lru và không lưu dữ liệu xuống đĩa. Nếu Redis lỗi, Catalog đọc từ PostgreSQL và dùng [Circuit Breaker](performance/README.md) để tạm ngừng gọi Redis trong 10 giây khi vượt ngưỡng. Từ khóa tìm kiếm vẫn dùng Search Service. Tồn kho, tài khoản, đơn hàng và API quản trị không được đưa vào bộ đệm này. Order yêu cầu giá trực tiếp khi chốt đơn.

### Kết quả đo tại máy đồ án

```sh
python3 tests/cache.py
python3 scripts/cache-benchmark.py
```

Mỗi API chạy 3 cặp làm nóng, sau đó đo 30 cặp tuần tự qua Public Gateway. Mỗi cặp gồm một lượt bỏ qua Redis và một lượt HIT. Script kiểm tra nội dung JSON hai lượt bằng nhau. Đơn vị là mili giây.

| API | p50 trực tiếp | p50 HIT | p95 trực tiếp | p95 HIT |
|---|---:|---:|---:|---:|
| products?size=100 | 7,23 | 5,66 | 11,72 | 8,96 |
| categories | 4,32 | 3,87 | 6,00 | 6,29 |
| products/facets?category=201 | 6,17 | 4,00 | 15,04 | 7,09 |
| products/317 | 3,34 | 3,35 | 4,50 | 4,45 |

Danh sách và bộ lọc cải thiện rõ nhất trong lần thử này. Với dữ liệu nhỏ, chi phí gọi Redis và kiểm tra phiên bản gần bằng chi phí truy vấn chi tiết trực tiếp. p95 danh mục tăng nhẹ. Bảng đo API trong điều kiện cục bộ, chưa đo thời gian trình duyệt tải ảnh hoặc tải đồng thời.

## Ghi đơn và giao sự kiện

```mermaid
flowchart TD
  A[Đặt đơn hoặc cập nhật trạng thái] --> O[Order Service]
  O -->|Cùng giao dịch| D[(order_db)]
  D -->|event_outbox và order_mail đã commit| P[Publisher]
  P -->|ID sự kiện| R[RabbitMQ]
  R -->|ak.order| H[Lịch sử trạng thái]
  R -->|ak.stock| S[Nhật ký kho]
  R -->|ak.mail| M[Consumer email]
  H --> D
  S --> D
  M --> I[Identity và SMTP]
```

- **Trừ kho** diễn ra đồng bộ với việc tạo đơn. UPDATE có điều kiện số lượng, khóa theo thứ tự ID và Idempotency-Key bảo vệ trường hợp hai khách mua món cuối hoặc một khách bấm hai lần. Không trừ lại khi nhận thông điệp.
- **ak.order** ghi các trạng thái vào order_history. Mở đơn trong Admin để xem lịch sử đã xử lý. Dữ liệu cũ chỉ có lịch sử nếu đã từng ghi order_mail tự động.
- **ak.stock** lưu số lượng trước và sau khi bán hoặc khi Admin sửa kho. Mục Tồn kho hiển thị biến động gần nhất và cảnh báo khi lần cập nhật đã xử lý khớp lượng tồn hiện tại và còn tối đa 5 sản phẩm. Sau khi dịch vụ phục hồi có thể cần tải lại trang để thấy lịch sử.
- **ak.mail** xử lý thông báo nhận đơn, xác nhận kèm PDF, hoàn tất và gửi lại theo yêu cầu Admin. Chỉ sự kiện email đầu tiên chưa kết thúc của mỗi đơn đủ điều kiện phát. Các luồng OTP vẫn do Identity xử lý riêng.

Order V9 dùng trigger để ghi event_outbox. Email dùng bảng order_mail hiện có. Publisher lấy tối đa 100 sự kiện đơn hoặc kho và 25 email mỗi lượt, dùng SKIP LOCKED và thời hạn 30 giây. RabbitMQ lưu thông điệp bền vững vào ba hàng đợi qua default exchange. Nội dung chỉ có ID, không có thông tin người mua hoặc PDF. Publisher kiểm tra phản hồi xác nhận và thông điệp bị trả về. Nếu chưa xử lý xong khi hết hạn, bản ghi đủ điều kiện gửi lại.

Consumer đơn và kho xóa bản ghi chờ cùng giao dịch ghi lịch sử. Khi ID được giao lần hai, không còn dòng để ghi. Consumer email nhận quyền xử lý 90 giây, thử tối đa 7 lần khi gửi lỗi và dùng biên nhận tại Identity. SMTP vẫn có khả năng gửi trùng nếu máy chủ thư đã nhận nhưng ứng dụng dừng trước khi lưu biên nhận. Cần theo dõi sự kiện lỗi kéo dài vì đơn và kho tiếp tục được phát lại đến khi xử lý thành công.

### Quan sát khi demo

```sh
docker compose exec -T redis redis-cli info stats | grep keyspace
docker compose exec -T rabbitmq rabbitmqctl -q list_queues name consumers messages
docker compose exec -T postgres psql -U order_app -d order_db -c "SELECT kind,count(*),min(occurred_at),max(attempts) FROM event_outbox GROUP BY kind"
docker compose exec -T postgres psql -U order_app -d order_db -c "SELECT order_id,stage,result,attempts FROM order_mail ORDER BY id DESC LIMIT 10"
```

### Kiểm thử cách ly

Dùng riêng project ak12test mới, sau khi đã build các image. Bộ thử ghép lại MFA của tài khoản mẫu trong project này, đặt đơn, kiểm tra PDF, dừng và khởi động lại RabbitMQ của project thử. Mailpit nhận thư. Không chạy song song với các bộ thử khác sử dụng cùng cổng. Trên máy ít RAM nên dừng môi trường chính trước khi mở thêm bộ thử và khởi động lại sau khi xong.

```sh
eventcheck() {
  docker compose -p ak12test --env-file .env.example -f docker-compose.yml -f tests/order-mail.compose.yml "$@"
}
eventcheck up -d --no-build --wait admin-frontend api-gateway catalog-service redis rabbitmq mailpit order-service identity-service
CACHE_API=http://127.0.0.1:18090/api/ python3 tests/cache.py
python3 tests/events.py
eventcheck down
```

Lần kiểm thử trên máy đồ án đã xác nhận thứ tự ba thư, PDF giống bản tải xuống, số tồn từ 6 còn 5 khi gửi hai lần cùng khóa trong lúc RabbitMQ dừng, và hàng chờ được xử lý hết sau khi kết nối lại. Kiểm thử Redis riêng trong môi trường này đã kiểm tra khi khuyến mãi hết hạn và khi thay đổi giá trong thời gian Redis ngừng hoạt động.
