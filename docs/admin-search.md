# Triển khai quản trị nội bộ và đánh giá tìm kiếm

## Hai site đã triển khai

| Kênh | Site | Gateway | Tuyến |
|---|---|---|---|
| Khách hàng | localhost:5173 | api-gateway, localhost:8090 | Đăng ký, đăng nhập, khôi phục tài khoản khách, tài khoản, danh mục, sản phẩm, đánh giá, đơn của khách và tồn kho |
| Quản trị | localhost:5174 | internal-api-gateway, chỉ trong Docker | staff/login, staff/verify, staff/logout, staff/session, admin/audit, me/password, danh mục và thương hiệu, admin/products, admin/orders, admin/stock, admin/categories và admin/brands |

Hai bản dựng React dùng chung mã thành phần. Cổng 5173 dùng main.tsx, còn 5174 dùng staff.tsx. Nginx cửa hàng từ chối /admin, /api/admin và /api/staff. Public Gateway không khai báo tuyến quản trị. Internal Gateway chỉ cho đăng nhập nhân viên và yêu cầu xác thực ở các tuyến còn lại. Identity xác minh JWT, vai trò ADMIN, portal admin, phiên bản mật khẩu và vai trò hiện tại trong DB. Catalog và Order tiếp tục kiểm tra chữ ký và quyền. Xem [sơ đồ](architecture.md).

Token nội bộ nằm trong sessionStorage theo origin và tab, hết hạn sau 30 phút. Đăng xuất thu hồi phiên tại Identity và xóa token trên trình duyệt. Đổi mật khẩu làm mất hiệu lực các phiên cũ. Khi triển khai thật, cần bỏ tài khoản seed, thay khóa và mật khẩu demo, chuẩn bị quy trình khôi phục tài khoản nội bộ. Xem [xác thực MFA và nhật ký hoạt động](admin-security.md).

### Kiểm tra nhanh

Sau khi chạy Docker Compose và cài gói trong tests, chạy `node tests/gateways.mjs` trên máy demo. Bài kiểm tra dùng tài khoản mẫu, không tạo đơn hoặc gửi email.

| Kiểm tra đọc đơn quản trị | HTTP mong đợi |
|---|---|
| Qua 5173 hoặc 8090, kể cả có token quản trị | 404 |
| Qua 5174, thiếu token | 401 |
| Qua 5174, token khách | 403 |
| Qua 5174, token quản trị hợp lệ | 200 |

### Tùy chọn triển khai LAN hoặc VPN

Mặc định Compose chỉ bind cổng 5174 vào 127.0.0.1. Để dùng từ máy nhân viên, có thể thêm proxy HTTPS yêu cầu chứng chỉ máy khách. Chỉ sử dụng IP riêng của card mạng nội bộ hoặc VPN. Giới hạn cổng 8443 theo subnet tại tường lửa, không chuyển tiếp từ Internet. Xem [Docker về công bố cổng](https://docs.docker.com/engine/network/port-publishing/) và [OWASP về các tuyến quản trị](https://cheatsheetseries.owasp.org/cheatsheets/REST_Security_Cheat_Sheet.html#management-endpoints).

1. Tạo thư mục bí mật ngoài mã nguồn, trên đường dẫn Docker đọc được. Đặt vào đó server.crt gồm chuỗi chứng chỉ khớp tên miền nội bộ, server.key và staff-ca.crt là CA tin cậy dành riêng cho chứng chỉ nhân viên. Không đặt khóa riêng của CA hoặc của máy khách trong thư mục này.
2. Cấp riêng chứng chỉ và khóa máy khách cho từng thiết bị được phép. Thiết bị cần tin cậy CA máy chủ. Thay IP và đường dẫn minh họa dưới đây bằng thông tin của hạ tầng đã cấp.

```sh
export ADMIN_PRIVATE_IP=192.168.20.10
export ADMIN_TLS_DIR="$HOME/.anh-khoi-tls"
docker compose -f docker-compose.yml -f deploy/admin-lan.compose.yml up -d --build admin-lan
```

3. Truy cập bằng tên miền khớp chứng chỉ trên cổng 8443. Nginx xác minh chứng chỉ trước khi chuyển đến site nội bộ. Người dùng vẫn cần đăng nhập bằng tài khoản quản trị. Để ngừng riêng cổng LAN, chạy `docker compose -f docker-compose.yml -f deploy/admin-lan.compose.yml stop admin-lan`.

Bản thử nghiệm dùng chứng chỉ tạm trong môi trường cách ly qua loopback. Thiếu chứng chỉ trả 400, có chứng chỉ hợp lệ mở được trang đăng nhập và API quản trị vẫn trả 401 khi chưa có JWT. Chưa kiểm tra qua card mạng LAN của đơn vị.

## Tìm kiếm

[Phiên bản hiện tại](search.md) dùng GIN Trigram, Search Service với OpenSearch và Transactional Outbox. Bảng bên dưới ghi lại phép đo ban đầu trên tên với ILIKE, trước khi thêm chuẩn hóa tiếng Việt và SKU.

### Kết quả thực nghiệm

Chạy ở thư mục gốc với Docker Compose đang hoạt động và đúng Docker context.

```sh
docker compose exec -T postgres psql -U postgres -d catalog_db < scripts/search-benchmark.sql
```

Kịch bản tạo bảng tạm 100.000 tên bằng cách lặp 232 tên thật và ghép số, làm nóng một lượt rồi đo 30 lượt tuần tự mỗi từ khóa. Thời gian tính bằng ms cho câu đếm, gồm lập kế hoạch SQL động. GIN tốn 6.224 KiB trong lần đo. Cuối giao dịch có ROLLBACK. Cần quyền tạo extension pg_trgm nếu chưa cài.

| Từ khóa | Kết quả | p50 gốc | p50 GIN | p95 gốc | p95 GIN |
|---|---:|---:|---:|---:|---:|
| 5600X | 863 | 46,05 | 0,72 | 59,06 | 0,87 |
| Xiaomi | 12.068 | 43,77 | 6,73 | 50,66 | 7,40 |
| Pro | 14.655 | 44,31 | 7,49 | 46,35 | 9,95 |
| iP | 4.741 | 43,64 | 43,65 | 46,83 | 48,74 |

Hai ký tự chưa tạo được cụm ba ký tự cho mẫu chứa ký tự đại diện ở cả hai đầu. Nên đo riêng tìm kiếm tiền tố, SKU và gợi ý ngắn. Xem [PostgreSQL pg_trgm](https://www.postgresql.org/docs/current/pgtrgm.html). Phép đo này chưa tính mạng, bảng giá, bộ lọc, truy vấn lấy trang, ghi đồng thời hay xếp hạng. Chưa đo OpenSearch. Không dùng các số trên làm cam kết độ trễ API.

