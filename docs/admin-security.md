# Xác thực hai bước và nhật ký quản trị

## Ghép điện thoại lần đầu

1. Mở [Admin](http://localhost:5174), nhập email và mật khẩu. Nếu tài khoản chưa bật MFA, trang xác thực hiển thị ngay mã QR.
2. Dùng Google Authenticator hoặc Microsoft Authenticator quét mã QR tại trang quản trị. Có thể mở **Nhập khóa thủ công** nếu camera gặp khó khăn. Mã QR được tạo trong trình duyệt. Giữ kín mã QR và khóa.
3. Nhập mã 6 chữ số hiện trên điện thoại. Hệ thống chỉ kích hoạt thiết bị và cấp phiên sau khi xác minh thành công. Đổi mật khẩu demo trước khi sử dụng với dữ liệu thật.

Từ lần sau chỉ cần mật khẩu và mã mới từ điện thoại. Nếu mã vừa được dùng, chờ mã kế tiếp. Bật đồng bộ giờ tự động trên điện thoại và máy chủ. Nếu bỏ dở bước ghép sau khi xem QR, hãy đăng nhập lại và quét QR mới. Người biết mật khẩu có thể thiết lập MFA lần đầu. Hãy hoàn tất bước này và đổi mật khẩu mẫu trước khi mở truy cập nội bộ.

### Vận hành

- Phiên xác thực trung gian có hiệu lực 5 phút. Bắt đầu đăng nhập lại sẽ thay phiên đang chờ. Sau 5 lần nhập sai liên tiếp, tài khoản bị khóa đăng nhập 5 phút. Phiên quản trị đã xác minh có hạn 30 phút.
- Khi mất điện thoại, người có quyền Docker phải xác minh chủ tài khoản trước khi chạy `python3 scripts/admin_mfa.py --reset admin@mach.vn`. Nhập lại email để xác nhận. Lệnh hủy các phiên, xóa liên kết cũ và cho phép thiết lập lại ở lần đăng nhập kế tiếp. Không chia sẻ quyền Docker với người chỉ cần quản trị bán hàng.
- Identity lưu khóa TOTP đã mã hóa AES-256-GCM, gắn với ID tài khoản. Khóa mã hóa MFA_KEY là 32 byte ngẫu nhiên mã hóa Base64. Giữ bản sao an toàn với phương án khôi phục cơ sở dữ liệu. Thay khóa khi đã ghép thiết bị sẽ khiến khóa TOTP cũ không đọc được. Khi cài mới, tạo riêng bằng `openssl rand -base64 32` và đặt vào .env trước khi khởi động. Khóa mẫu chỉ dùng cho demo.
- Đăng xuất gọi máy chủ thu hồi phiên và xóa token trên tab. Nếu mất kết nối khi đăng xuất, phiên phía máy chủ có thể còn hiệu lực đến hạn. Phiên thiếu xác nhận MFA của bản cũ sẽ bị từ chối. Chỉ truy cập qua HTTPS nếu triển khai từ xa.

## Luồng xác thực

```mermaid
sequenceDiagram
  participant A as Admin
  participant G as Internal Gateway
  participant I as Identity
  participant D as identity_db
  A->>G: POST /api/staff/login
  G->>I: Xác minh mật khẩu
  I->>D: Lưu băm phiên chờ
  I-->>A: Challenge và khóa tạo QR chỉ khi chưa bật MFA
  A->>G: POST /api/staff/verify
  G->>I: Challenge và TOTP
  I->>D: Ghi bước thời gian đã dùng và phiên mới
  I-->>A: JWT có portal admin, mfa totp và jti
```

TOTP theo [RFC 6238](https://www.rfc-editor.org/rfc/rfc6238.html), chu kỳ 30 giây, chấp nhận sai lệch một bước mỗi phía. Mỗi bước đã xác nhận chỉ dùng được một lần. Đọc thêm [hướng dẫn MFA của OWASP](https://cheatsheetseries.owasp.org/cheatsheets/Multifactor_Authentication_Cheat_Sheet.html).

## Nhật ký hoạt động

Mở [Nhật ký](http://localhost:5174/nhat-ky) từ thanh bên. Tìm theo email, số đơn, mã sản phẩm hoặc tên tài nguyên như orders, products, stock. Lọc theo thao tác và kết quả, 20 dòng mỗi trang. Bấm **Cập nhật** để tải lại. Mốc thời gian theo trình duyệt.

- Identity ghi các bước kiểm tra mật khẩu, ghép, kích hoạt, MFA, đăng xuất và lệnh đặt lại từ máy chủ. Đăng nhập với email không xác định được ghi ẩn danh.
- Internal Gateway yêu cầu Identity xác minh phiên và tạo sự kiện trước khi chuyển các yêu cầu quản trị sản phẩm, kho, danh mục, thương hiệu, đơn hàng, hóa đơn và đổi mật khẩu. Nếu không thể ghi, Gateway không chuyển yêu cầu. Khi phản hồi, Gateway bổ sung mã HTTP. Nếu bước này thất bại, bản ghi giữ trạng thái chưa có kết quả.
- Mã 202 cho yêu cầu gửi lại hóa đơn biểu thị đã tiếp nhận. Kiểm tra trạng thái giao thư trên trang đơn hàng. Nhật ký ghi thao tác API, không lưu bản chụp trước và sau của từng trường, nội dung yêu cầu, mật khẩu, mã, token hoặc tệp PDF. Không ghi mỗi lần xem nhật ký, kiểm tra phiên hay tự động hỏi lại tiến độ gửi thư. Các yêu cầu bị từ chối tại lớp mạng trước xác thực không có trong bảng này.
- PostgreSQL chặn sửa bản ghi đã hoàn tất hoặc xóa dòng thông qua trigger. Người có quyền sở hữu DB vẫn có thể can thiệp. Khi triển khai thật cần chính sách lưu trữ, tách quyền DB và xuất bản sao ra nơi lưu nhật ký riêng. Xem [hướng dẫn ghi log OWASP](https://cheatsheetseries.owasp.org/cheatsheets/Logging_Cheat_Sheet.html).

## Kiểm thử tách riêng

Sau khi dựng image từ thư mục dự án, dùng stack thử với Mailpit. Bài thử đặt lại MFA của **tài khoản mẫu trên ak10test**, tạo đơn và kiểm tra gửi email mô phỏng. Không dùng dự án này để giữ dữ liệu thật.

```sh
npm ci --prefix tests
mfa_demo() {
  docker compose -p ak10test --env-file .env.example -f docker-compose.yml -f tests/order-mail.compose.yml "$@"
}
mfa_demo up --no-build -d --wait
REGRESSION=1 python3 tests/staff_security.py
mfa_demo down
```

Bài thử thực hiện ghép QR, nhập sai, thử dùng lại mã, kiểm tra khóa, thu hồi phiên, bộ lọc và hiển thị. Các bài kiểm thử khác dùng tài khoản admin mẫu sẽ hỏi mã Authenticator mới sau khi đã ghép thiết bị cho đúng môi trường.
