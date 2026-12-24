# Cập nhật cấu hình không cần khởi động lại

Spring Cloud Bus dùng RabbitMQ để báo cho mọi instance Catalog và Order đọc lại cấu hình từ Config Server. Chỉ cần gọi một lần, dù mỗi dịch vụ đang chạy bao nhiêu instance.

## Luồng xử lý

```mermaid
sequenceDiagram
  participant A as Người vận hành
  participant P as config_db
  participant S as Config Server
  participant Q as RabbitMQ
  participant C as Mọi instance Catalog và Order
  A->>P: UPDATE services_config
  Note over C: Vẫn dùng giá trị cũ
  A->>S: POST /actuator/busrefresh
  S->>Q: Sự kiện làm mới vào exchange springCloudBus
  Q-->>C: Mỗi instance nhận một bản sao qua hàng đợi riêng
  C->>S: Đọc lại cấu hình theo tên ứng dụng và profile
  S->>P: SELECT property_key, property_value
  C->>C: Gán giá trị mới vào ConfigurationProperties
```

| Thành phần | Vai trò |
|---|---|
| Config Server | Đọc `services_config` và phát sự kiện làm mới. Sự kiện không chứa giá trị cấu hình |
| RabbitMQ | Chuyển sự kiện tới mọi instance. Exchange `springCloudBus` thuộc loại topic, tách khỏi `ak.order`, `ak.stock` và `ak.mail` |
| Catalog, Order | Nhận sự kiện, đọc lại Config Server và cập nhật `Paging`, `Checkout` ngay trong bộ nhớ |

Hai khóa đang hỗ trợ cập nhật nóng:

| Tên trong script | Khóa trong `services_config` | Dịch vụ | Giới hạn |
|---|---|---|---:|
| `page-size` | `catalog.pagination.default-page-size` | Catalog | 1 đến 100 |
| `max-items` | `order.checkout.max-items-per-order` | Order | 1 đến 1000 |

## Chuẩn bị trước buổi bảo vệ

Build lại ba dịch vụ có Bus và chạy hai instance cho mỗi dịch vụ nghiệp vụ. Mỗi container Java dùng thêm vài trăm MB RAM.

```sh
docker compose up -d --build --wait --scale catalog-service=2 --scale order-service=2 config-server catalog-service order-service api-gateway identity-service rabbitmq redis
```

Xem giá trị trên từng instance.

```sh
python3 scripts/config_bus.py show
```

Script đăng nhập bằng tài khoản khách mẫu để đọc giới hạn của Order. Nếu đã đổi mật khẩu, đặt biến môi trường `DEMO_EMAIL` và `DEMO_PASSWORD`. Phép thử gửi 2.000 sản phẩm, luôn vượt giới hạn, nên Order từ chối và không tạo đơn.

## Demo từng bước

1. Ghi lại thời điểm khởi động của các container.

   ```sh
   docker compose ps catalog-service order-service
   ```

2. Đổi kích thước trang từ 12 thành 8 trong cơ sở dữ liệu.

   ```sh
   python3 scripts/config_bus.py set page-size 8
   ```

3. Chạy `show`. `config_db` đã là 8 nhưng cả hai Catalog vẫn trả 12, vì chưa có sự kiện làm mới.

   ```sh
   python3 scripts/config_bus.py show
   ```

4. Phát sự kiện một lần.

   ```sh
   python3 scripts/config_bus.py refresh
   ```

5. Chạy lại `show`. Cả hai Catalog trả 8. Tải lại trang danh sách sản phẩm không truyền `size` cũng thấy 8 phần tử.

   ```sh
   curl -s http://127.0.0.1:8090/api/products | python3 -c "import json,sys; d=json.load(sys.stdin); print(d['size'], len(d['items']))"
   ```

6. Chạy lại `docker compose ps`. Thời gian chạy tiếp tục tăng, không container nào khởi động lại.

7. Khôi phục giá trị ban đầu.

   ```sh
   python3 scripts/config_bus.py set page-size 12
   ```

   ```sh
   python3 scripts/config_bus.py refresh
   ```

Muốn chạy trọn quy trình bằng một lệnh, dùng `sh tests/config.sh`. Script đổi cả hai khóa, kiểm tra từng instance, khôi phục giá trị rồi so sánh thời điểm khởi động của các container.

## Xem Bus trong RabbitMQ

```sh
docker compose exec -T rabbitmq rabbitmqctl -q list_queues name consumers messages
```

Ngoài ba hàng đợi nghiệp vụ, mỗi instance Config Server, Catalog và Order có một hàng đợi `springCloudBus.anonymous.*`. Hàng đợi này tự xóa khi instance dừng.

## Khi thầy hỏi

**Vì sao không gọi `/actuator/refresh` trên từng dịch vụ?** Cách đó phải biết địa chỉ từng instance và gọi nhiều lần. Bus chỉ cần một lần gọi, RabbitMQ chuyển tới tất cả.

**Vì sao sửa SQL xong chưa đổi ngay?** Config Server không theo dõi bảng dữ liệu. Người vận hành chủ động phát sự kiện, nhờ vậy có thể sửa nhiều khóa rồi áp dụng cùng lúc.

**Sửa giá trị sai thì sao?** Setter từ chối giá trị ngoài giới hạn trước khi gán, nên instance đang chạy giữ giá trị cũ. Instance khởi động mới với giá trị sai sẽ không chạy được, vì vậy cần sửa lại dữ liệu ngay.

**RabbitMQ ngừng thì sao?** Catalog vẫn phục vụ với cấu hình hiện có. Lệnh `refresh` báo HTTP 500 sau vài giây và không instance nào đổi giá trị. Khi RabbitMQ chạy lại, các instance tự nối lại Bus, sau đó cần gọi `refresh` lần nữa. Instance khởi động mới luôn đọc giá trị mới nhất từ Config Server.

**Khách hàng có bị gián đoạn không?** Khi thử với hai Catalog và hai Order, 927 yêu cầu qua Gateway trong lúc làm mới 10 lần đều trả 200. Catalog và Order đặt `eureka.client.refresh.enable=false`. Nếu không, mỗi lần làm mới sẽ khiến mọi instance hủy đăng ký Eureka trong vài giây.

**Cấu hình nào vẫn cần khởi động lại?** Địa chỉ Eureka và các giá trị chỉ đọc lúc khởi động như chuỗi kết nối cơ sở dữ liệu, cổng và biến môi trường của Docker.

## Bảo mật

Endpoint `busrefresh` không yêu cầu đăng nhập. Vì vậy nó chỉ lắng nghe tại `127.0.0.1:8889` bên trong container Config Server, và chỉ người có quyền `docker compose exec` gọi được. Các container khác, Gateway và máy chủ không truy cập được cổng này. Catalog và Order không mở endpoint Actuator qua HTTP. Endpoint `busenv` đã tắt.

Khi triển khai thật, cần thêm xác thực, TLS và tài khoản RabbitMQ riêng cho Bus.
