# Nhật ký tập trung và cảnh báo sự cố Anh Khôi

Mở [Grafana](http://127.0.0.1:3000/d/anh-khoi) bằng tài khoản admin và mật khẩu GRAFANA_PASSWORD trong .env. Grafana có 22 ô giám sát, bao gồm lượng log, số log bị bỏ và số lượt gửi email của Alertmanager.

![Grafana Explore truy vấn nhật ký Loki](screenshots/loki.png)

## Cài đặt và cập nhật

Dùng Docker context của dự án. Trên máy đồ án chạy `export DOCKER_CONTEXT=colima-mach`. Tại thư mục gốc, giữ nguyên .env nếu đã cấu hình. Với bản mới giải nén, dùng .env.example làm mẫu và đổi mật khẩu. Dùng Mailpit trước khi bật Gmail nếu chỉ muốn thử nghiệm.

```sh
test -f .env || cp .env.example .env
docker compose up -d --build
docker compose ps
```

Collector nhận log từ Java agent qua OTLP. Collector bỏ thuộc tính phụ và ẩn nội dung có dấu hiệu chứa thông tin đăng nhập, địa chỉ email, OTP hoặc chuỗi giống dữ liệu nhạy cảm. Quy tắc này có thể che cả thông tin kỹ thuật và không bảo đảm phát hiện mọi dữ liệu cá nhân. Không ghi mật khẩu, nội dung đơn hàng hay token ở mã ứng dụng. Trong Docker, thông tin SMTP được cấp qua biến môi trường. Người có quyền quản trị Docker có thể đọc biến này. Tệp mật khẩu SMTP của Alertmanager được tạo khi khởi động trong tmpfs và không được đưa vào image.

Alloy nhận log ứng dụng đã lọc và tạo thêm nhật ký cho từng HTTP server span và consumer span được lấy mẫu. Không cần gắn Docker socket. Loki lưu log trên volume cục bộ, đặt thời gian lưu 72 giờ và dọn theo chu kỳ. Trace trong Tempo giữ khoảng 24 giờ nên log cũ hơn có thể không còn trace tương ứng. Không thu toàn bộ stdout của các container hạ tầng. Trace ID nằm trong nội dung hoặc metadata, không dùng làm nhãn chỉ mục cho từng yêu cầu. Chỉ giao diện Grafana được mở trên loopback. Loki, Alloy và Alertmanager dùng mạng Docker và không công bố cổng máy chủ.

## Demo từ log sang trace

1. Mở [tìm kiếm Xiaomi](http://127.0.0.1:5173/shop?q=xiaomi), chờ vài giây. Trong Grafana, bấm **Nhật ký**. Để xem riêng yêu cầu của Catalog, dùng truy vấn đầu tiên bên dưới.
2. Mở rộng một dòng có tid hoặc trace_id. Chọn **Xem trong Tempo** ở trường TraceID. Đối chiếu các span Gateway, Catalog và Search. Trong Tempo chọn biểu tượng nhật ký của span để truy vấn Loki theo service.name và Trace ID, có khoảng đệm 5 giây ở hai đầu. Nhật ký khởi động và tác vụ ngoài trace có thể không có ID.
3. Để xem tất cả log của một yêu cầu, thay chuỗi trong truy vấn thứ hai bằng ID thật. Truy vấn thứ ba lọc cảnh báo và lỗi ứng dụng.

```logql
{service_name="catalog-service", source="request"} |= "/api/products"
{service_name=~".+"} |= "THAY_BANG_TRACE_ID"
{service_name=~".+"} | severity_text=~"WARN|ERROR"
```

## Nhận cảnh báo

Prometheus gửi cảnh báo từ [các quy tắc](../deploy/monitoring/alerts.yml) đến Alertmanager. Các cảnh báo được gom theo tên và job. Alertmanager chờ 30 giây trước đợt gửi đầu, cập nhật nhóm sau 5 phút và nhắc lại sau 4 giờ nếu sự cố vẫn tiếp diễn. Khi khôi phục, hệ thống gửi email có thời điểm bắt đầu và kết thúc. Có thể xem trạng thái trong [Grafana Alerting](http://127.0.0.1:3000/alerting/list). Nếu SMTP không gửi được, cần kiểm tra trực tiếp Grafana và log Alertmanager vì email cảnh báo cũng phụ thuộc kênh này.

- **Gmail** dùng SMTP_HOST=smtp.gmail.com, STARTTLS cổng 587, SMTP_USERNAME và SMTP_PASSWORD của tài khoản gửi hiện tại. Mặc định gửi về chính tài khoản đó. Đặt ALERT_TO thành một địa chỉ khác nếu cần. Sau khi sửa .env, chạy `docker compose up -d --no-deps --force-recreate alertmanager`. Công cụ `python3 scripts/gmail.py` cập nhật cả Identity và Alertmanager.
- **Mailpit** dùng SMTP_HOST=mailpit. Alertmanager gửi nội bộ tới operations@anhkhoi.test trên cổng 1025, không dùng thông tin Gmail. Mở [hộp thư thử](http://127.0.0.1:8025). Lệnh `python3 scripts/gmail.py --mailpit` chuyển cả hai dịch vụ về Mailpit và thay thông tin SMTP cũ trong .env.
- **Giới hạn** cấu hình một nút chưa có dự phòng. Alertmanager không thể tự báo khi chính nó hoặc Prometheus bị tắt. Trước khi triển khai thực tế cần thêm kênh giám sát độc lập và bảo vệ mạng, dữ liệu lưu trữ cùng thông tin xác thực.

## Kiểm thử

Đợi tối thiểu hai lượt scrape sau khi dịch vụ sẵn sàng. Bộ thử thứ nhất đọc dashboard, phát sinh truy vấn tìm kiếm và đối chiếu ID qua hai nguồn dữ liệu. Bộ thứ hai tạo mạng Docker nội bộ tạm và dùng quy tắc thử riêng, rút ngắn thời gian chờ, kiểm tra cả thư cảnh báo và khôi phục rồi dọn container thử. Không dùng Gmail và không tắt dịch vụ cửa hàng.

```sh
python3 tests/observability.py
python3 tests/alertmanager.py
docker compose exec -T prometheus promtool check config /etc/prometheus/prometheus.yml
docker compose exec -T alertmanager amtool check-config /tmp/alerts.yml
docker compose logs --tail=20 alloy loki alertmanager
```
