# Giới hạn tần suất truy cập tại Gateway

Mỗi yêu cầu khớp tuyến API đi qua bộ lọc `TrafficLimit` trước khi kiểm tra phiên. Mỗi IP có một hạn mức riêng cho từng nhóm trên từng cổng. Các bản sao của cùng một Gateway dùng chung hạn mức. Yêu cầu được cho qua vẫn tiêu thụ một lượt nếu dịch vụ đích trả lỗi hoặc phiên không hợp lệ.

## Hạn mức mặc định khi chạy Docker Compose

| Cổng | Nhóm | Phạm vi | Lượt khi đầy | Thời gian nạp một lượt |
|---|---|---|---:|---:|
| Public | browse | Đọc danh mục, sản phẩm, đánh giá và tồn kho | 120 | 16 ms |
| Public | search | Đọc /api/products có tham số q, kể cả khi đổi từ khóa | 30 | 50 ms |
| Public | otp | Yêu cầu mã đăng ký và khôi phục mật khẩu dùng chung | 4 | 30 giây |
| Public | login | Các API auth khác và đổi mật khẩu | 10 | 6 giây |
| Public | checkout | Tạo đơn hàng | 12 | 5 giây |
| Public | account | Các API còn lại, gồm hồ sơ, địa chỉ, lịch sử đơn, ghi đánh giá | 30 | 1 giây |
| Internal | staff | Đăng nhập, xác minh MFA và đổi mật khẩu | 10 | 6 giây |
| Internal | resend | Gửi lại email có hóa đơn | 4 | 30 giây |
| Internal | admin | Các API nội bộ còn lại | 60 | 100 ms |

Đây là cấu hình ban đầu cho bản demo. Ví dụ, sau 4 yêu cầu OTP liên tiếp khi đầy, cần chờ 30 giây để có thêm một lượt. Sau 120 giây không sử dụng, nhóm này đầy trở lại. Cơ chế khóa tài khoản và xác thực OTP của Identity vẫn hoạt động độc lập.

## Kiểm tra

Từ thư mục dự án, dựng image và chạy bài thử riêng. Docker cần có hoặc tải được redis:7.4-alpine và nginx:alpine. Bài thử tạo mạng, Redis, hai bản sao Public Gateway, một Internal Gateway và máy chủ giả lập rồi dọn các tài nguyên này. Không gửi thư hay ghi đơn hàng thật.

```sh
docker compose build api-gateway internal-api-gateway
python3 tests/rate_limit.py
```

Khi cửa hàng đang chạy, có thể xem header bằng một yêu cầu đọc.

```sh
curl -i 'http://127.0.0.1:5173/api/products?q=xiaomi&size=1'
```

`X-RateLimit-Policy` cho biết nhóm áp dụng. Khi Redis hoạt động, `X-RateLimit-Limit` cho biết dung lượng tối đa và `X-RateLimit-Remaining` là số lượt nguyên còn lại. Khi hết lượt, Gateway trả HTTP 429 với `Retry-After` tính bằng giây, làm tròn lên. Ví dụ khi còn phải chờ 3 giây,

```json
{"status":429,"message":"Bạn thao tác quá nhanh. Vui lòng thử lại sau 3 giây."}
```

## Vận hành

- Redis thực thi `bucket.lua` nguyên tử, dùng đồng hồ Redis để tính phần lượt đã nạp và trừ một lượt. Khóa gồm phiên bản, cổng, nhóm và SHA-256 của IP. Khóa tự hết hạn sau thời gian nạp đầy tính từ lần cho qua gần nhất. Từ chối không kéo dài thời gian chờ.
- Gateway mặc định dùng IP kết nối. Chỉ khi kết nối đến từ Nginx tương ứng mới đọc địa chỉ mà Nginx thêm ở bên phải X-Forwarded-For. Cổng quản trị có thể nhận thêm một bước qua admin-lan. Khi chưa phân giải được tên proxy, Gateway dùng IP kết nối. Người dùng sau NAT có thể dùng chung hạn mức. Giới hạn theo IP không thay thế kiểm soát theo tài khoản.
- `rate-redis` chỉ nằm trên mạng nội bộ limits, không mở cổng máy chủ, giới hạn 32 MB và dùng noeviction. Khởi động lại Redis sẽ xóa hạn mức. Redis cache sản phẩm độc lập. Khi khởi động bằng Compose, Gateway đợi Redis sẵn sàng.
- Khi đang chạy mà Redis lỗi hoặc kiểm tra quá 500 ms, browse và search tiếp tục với `X-RateLimit-Status: bypass`. Các nhóm khác nhận HTTP 503 và `Retry-After: 3`. Gateway không tự gửi lại yêu cầu. Tình trạng này có thể xảy ra khi Redis hết bộ nhớ.
- Hai ô cuối trên [Grafana](http://127.0.0.1:3000/d/anh-khoi) dùng `shop_gateway_limit_total`. Quyết định allowed chỉ cho biết đã qua bộ lọc, blocked là 429, bypass là bỏ qua khi Redis lỗi và unavailable là 503 do bộ lọc. Quy tắc RateLimiterUnavailable cảnh báo khi cửa sổ một phút liên tục có lỗi bypass hoặc unavailable trong hai phút. Yêu cầu bị chặn trước Identity không tạo Audit Log.

## Điều chỉnh

Giá trị gồm dung lượng và số mili giây để nạp một lượt, ngăn bằng dấu phẩy. Cả hai phải là số nguyên dương và thời gian nạp đầy tối đa một ngày. Compose dùng `SHOP_LIMITS_SEARCH=30,50` để phù hợp bài k6 tìm kiếm. Nếu chạy Java độc lập, mặc định là `30,100`. Để sửa riêng tìm kiếm, đặt biến trên trong .env rồi chạy `docker compose up -d api-gateway`.

Với nhóm khác, thêm biến tương ứng vào environment của đúng Gateway trong compose.override.yaml. Ví dụ giảm số lượt OTP ban đầu xuống 3 rồi chạy `docker compose up -d api-gateway`. Áp dụng đồng nhất cho mọi bản sao. Khi đổi thời gian nạp, khóa cũ có thể ảnh hưởng kết quả cho đến khi hết hạn.

```yaml
services:
  api-gateway:
    environment:
      SHOP_LIMITS_OTP: "3,30000"
```
