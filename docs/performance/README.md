# Kiểm thử tải và khả năng phục hồi của Anh Khôi

[Báo cáo tương tác](index.html) · [Mã k6](../../tests/k6/store.js) · [Grafana](http://127.0.0.1:3000/d/anh-khoi) · [Cấu hình Resilience4j](../../security-common/src/main/java/vn/mach/DependencyGuard.java)

## Chạy lại trên bản demo

Từ thư mục gốc, dùng Docker context của đồ án. Trên máy triển khai đặt `export DOCKER_CONTEXT=colima-mach`. Sau khi cập nhật mã chạy `docker compose up -d --build`. Chờ Gateway hoạt động và `python3 tests/search.py` báo OpenSearch sẵn sàng.

```sh
mkdir -p /tmp/anh-khoi-k6
sh tests/k6/run.sh smoke
sh tests/k6/run.sh load > /tmp/anh-khoi-k6/after.json
sh tests/k6/run.sh search > /tmp/anh-khoi-k6/search.json
```

k6 1.4.2 chạy bằng Docker, giới hạn 1 CPU và 128 MB bộ nhớ. Script truyền mã qua stdin và gọi Public Gateway trong mạng mach-shop_public-edge. Các phép đo qua Gateway không tính thời gian dựng giao diện, tải ảnh, Internet hoặc TLS bên ngoài. Kịch bản dùng dữ liệu mẫu, gồm sản phẩm 317 và danh mục 201. Chỉ gọi GET, không dùng tài khoản, không gửi email và không thay đổi kho.

| Kịch bản | Cách chạy |
|---|---|
| smoke | 1 người dùng ảo, 14 lượt, mỗi đường dẫn kiểm tra 2 lần |
| load | Tăng đến 4 người trong 8 giây, giữ 12 giây, tăng đến 10 người trong 8 giây, giữ 20 giây, giảm về 0 trong 7 giây |
| search | 4 người dùng ảo trong 15 giây, tìm Xiaomi và kiểm tra engine cùng kết quả |

Mỗi người dùng nghỉ 200 ms sau một yêu cầu. Đây là tải theo số người dùng đồng thời. Khi API chậm, số lượt gửi giảm. Kịch bản hỗn hợp lần lượt đọc danh sách 100 sản phẩm, danh mục, bộ lọc, chi tiết, tồn kho, tìm kiếm và bộ lọc bỏ qua Redis bằng Cache-Control no-cache. Mỗi lượt chạy có thêm 5 HTTP làm nóng. Các chỉ số toàn bộ HTTP bao gồm lượt làm nóng. Số kiểm tra nội dung và độ trễ riêng từng API không bao gồm chúng.

Ngưỡng thử nghiệm do nhóm đặt cho máy demo gồm dưới 1% lỗi HTTP, trên 99% kiểm tra nội dung đạt, p95 dưới 500 ms và p99 dưới 1.000 ms. Tỷ lệ Redis HIT cần trên 80% đối với đường dẫn dùng cache. Kịch bản bình thường kỳ vọng trên 95% lượt tìm kiếm đi qua OpenSearch và kiểm tra engine từng lượt. K6 trả mã thoát khác 0 khi vi phạm ngưỡng. Đây không phải cam kết SLA.

## Kết quả ngày 16/12/2026

Máy Docker Colima có 3 CPU, 5 GiB RAM và đang chạy cả hệ thống giám sát. Bộ dữ liệu có 232 sản phẩm đang bán. Hai yêu cầu bộ lọc dùng cùng danh mục để so sánh việc truy cập Redis và truy vấn trực tiếp.

| Lượt | HTTP | HTTP/s | p50 (ms) | p95 (ms) | p99 (ms) | HTTP lỗi |
|---|---:|---:|---:|---:|---:|---:|
| [Trước tích hợp](before.json) | 1.673 | 30,96 | 6,22 | 27,18 | 79,95 | 0 |
| [Sau tích hợp](after.json) | 1.657 | 30,49 | 6,54 | 26,70 | 224,07 | 0 |
| [Đo lại sau khi sửa bộ đếm](repeat.json) | 1.694 | 31,34 | 6,10 | 21,37 | 48,63 | 0 |

Lần đầu sau tích hợp, 945/946 lượt có thể dùng cache đã trúng Redis. Bộ lọc có trung vị 5,45 ms khi dùng cache và 8,20 ms nếu bỏ qua. p95 của hai lượt đầu gần tương đương, còn p99 tăng. Lượt thứ ba dùng bản đếm lượt chặn tích lũy qua các lần chuyển trạng thái, có p99 thấp hơn cả hai lượt trước. Biểu đồ cột trong báo cáo trực quan đối chiếu hai lượt đầu, bảng tổng hợp giữ đủ ba lượt. Không đủ bằng chứng để kết luận nguyên nhân thay đổi hoặc giới hạn tải cực đại. Cần nhiều lượt hơn trên máy ổn định, khởi động nóng tương đương và lưu lượng đa dạng trước khi so sánh hiệu năng triển khai thật.

## Thử gián đoạn và phục hồi

Lệnh dưới đây **tạm dừng Search Service của bản demo cục bộ**. Trong lúc thử, tìm kiếm chuỗi chính xác vẫn hoạt động, còn sửa lỗi gõ có thể gián đoạn. Script kiểm tra dịch vụ đang chạy trước khi thử và khởi động lại trong finally. Nếu máy bị tắt giữa chừng, chạy `docker compose start search-service`.

```sh
python3 tests/k6/recovery.py --stop-local-search /tmp/anh-khoi-k6
python3 tests/search.py
docker compose logs --since 5m catalog-service | grep 'Circuit '
```

| Truy vấn Xiaomi | Lượt kiểm tra | p50 (ms) | p95 (ms) | p99 (ms) |
|---|---:|---:|---:|---:|
| [Search Service hoạt động](opensearch.json) | 276 | 15,92 | 27,58 | 44,10 |
| [PostgreSQL dự phòng](postgresql.json) | 268 | 7,17 | 55,16 | 394,77 |

Không ghi nhận lỗi HTTP trong hai lượt. Trong 12 lần đọc đối chiếu khi dịch vụ tắt, danh sách 5 ID và tổng kết quả khớp với mẫu ban đầu. k6 kiểm tra nội dung và engine riêng cho các lượt có tải. Phép đo dự phòng tính cả thời gian chờ kết nối thất bại khi mạch thử lại. Không thể dùng nó để kết luận về tốc độ riêng của PostgreSQL so với OpenSearch.

[Nhật ký chuyển trạng thái đã ghi](transitions.json) cho thấy CLOSED → OPEN → HALF_OPEN → OPEN → HALF_OPEN → CLOSED. Lần thăm dò đầu diễn ra khi dịch vụ còn tắt. Sau khi bật lại, hai lượt thử thành công đưa mạch về CLOSED.

## Sáu mạch độc lập

| Dịch vụ | Mạch | Ngưỡng gọi chậm | Xử lý khi mạch mở |
|---|---|---:|---|
| Catalog | redis | 200 ms | Đọc PostgreSQL hoặc trả nội dung đã tính nếu không ghi được cache |
| Catalog | search-read | 600 ms | Tìm kiếm chính xác bằng GIN Trigram |
| Catalog | search-index | 4 giây | Giữ bản ghi outbox, không ghi nhận thêm lần thất bại khi lời gọi bị chặn |
| Order | catalog-price | 2 giây | Trả 503 và rollback, không chốt giá từ cache |
| Order | invoice-pdf | 8 giây | Tệp đã lưu vẫn tải được, yêu cầu dựng mới trả 503 nếu bị chặn |
| Order | identity-mail | 20 giây | Hoãn xử lý 10 giây khi bị chặn, giữ số lần thử còn lại |

Resilience4j 2.3.0 dùng cửa sổ 10 lời gọi gần nhất, cần ít nhất 5 mẫu. Mạch mở khi tỷ lệ lỗi từ 50% hoặc tỷ lệ gọi chậm từ 80%. Lỗi HTTP 4xx ngoại trừ 408, 429 không tính vào tỷ lệ hỏng dịch vụ. Khi đã mở 10 giây, lời gọi tiếp theo được thăm dò. HALF_OPEN cho phép 2 lượt và có thời hạn tối đa 75 giây. Các timeout HTTP vẫn độc lập. Không tự động phát lại thao tác ghi hoặc đặt đơn. Trạng thái nằm trong từng tiến trình, không chia sẻ giữa các replica.

Xem hai ô cuối Grafana. shop_circuit_state nhận 0 khi đóng, 1 khi thăm dò, 2 khi mở. shop_circuit_rejected_total đếm lượt bị chặn từ khi tiến trình khởi động. Khoảng lấy mẫu 10 giây có thể bỏ lỡ trạng thái ngắn, nên xem thêm log DependencyGuard trong Loki. Prometheus theo dõi lượt chặn tăng liên tục trong 2 phút để cảnh báo qua Alertmanager.

## Tái tạo báo cáo

`python3 tests/k6/report.py` tạo lại index.html từ dữ liệu đã lưu. Để tạo báo cáo khác, truyền đường dẫn thư mục có before.json, after.json, opensearch.json và postgresql.json. Có thể thêm repeat.json để hiển thị lượt chạy lại. Chỉ dùng before.json từ bản chưa tích hợp Resilience4j nếu muốn đối chiếu trước và sau. Tránh ghi đè dữ liệu mẫu khi thử lại.
