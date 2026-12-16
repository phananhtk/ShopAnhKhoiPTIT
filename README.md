# Anh Khôi — Cửa hàng thiết bị điện tử

Đồ án microservices bán thiết bị điện tử bằng tiếng Việt, thanh toán khi nhận hàng. Xem [sơ đồ triển khai, giao dịch và quyền sở hữu dữ liệu](docs/architecture.md).

## Giới hạn truy cập bằng Redis

Hai Gateway áp dụng [hạn mức theo IP và nhóm API](docs/rate-limiting.md) trước khi kiểm tra phiên. Khi hết lượt, ứng dụng nhận HTTP 429 và thời gian chờ trong `Retry-After`. Chạy `python3 tests/rate_limit.py` để thử trên các container cách ly.

## Kiểm thử tải và khả năng phục hồi

Xem [báo cáo k6 tương tác](docs/performance/index.html) và [hướng dẫn Circuit Breaker](docs/performance/README.md). Chạy `tests/k6/run.sh smoke` để kiểm tra nhanh và `tests/k6/run.sh load` cho tải hỗn hợp. Cả hai chỉ gọi GET trên Gateway cục bộ. Hai ô Circuit Breaker của [Grafana](http://127.0.0.1:3000/d/anh-khoi) theo dõi trạng thái sáu mạch Resilience4j và lượt chặn.

## Giám sát và truy vết

Mở [Grafana Anh Khôi](http://127.0.0.1:3000/d/anh-khoi) với tài khoản `admin` và mật khẩu `GRAFANA_PASSWORD` trong .env. Nếu nâng cấp từ bản cũ, bổ sung biến này trước khi chạy Compose. Tạo giá trị riêng bằng `openssl rand -hex 18`. Mật khẩu mẫu chỉ dùng cho máy thử. Sau khi khởi tạo volume, đổi mật khẩu trong Grafana và cập nhật lại .env cho script kiểm thử.

[Ảnh dashboard](docs/screenshots/monitoring.png) · [Hướng dẫn Prometheus, Grafana, OpenTelemetry, Tempo và demo truy vết đơn hàng](docs/monitoring.md)

Mở **Nhật ký** trên dashboard, mở rộng một log có Trace ID và chọn **Xem trong Tempo**. [Hướng dẫn Loki, Alloy và Alertmanager](docs/logging-alerts.md) có truy vấn mẫu và quy trình kiểm thử bằng Mailpit. Khi SMTP dùng Gmail, cảnh báo sự cố và thông báo khôi phục mặc định gửi về chính tài khoản SMTP. Có thể đặt một địa chỉ riêng qua `ALERT_TO` trong .env.

## Redis và RabbitMQ

Trang chủ, danh mục, bộ lọc và chi tiết dùng Redis. Khi chốt đơn, Order lấy giá trực tiếp và trừ tồn trong cùng giao dịch ghi đơn. RabbitMQ phân phối sự kiện sau khi giao dịch thành công. Trong Admin, mở chi tiết đơn để xem lịch sử hoặc chọn Tồn kho để xem biến động mới nhất và cảnh báo sau khi kho thay đổi.

Nếu cập nhật từ bản cũ, thêm `RABBIT_PASSWORD` vào `.env` trước khi chạy Compose. Có thể tạo giá trị ngẫu nhiên bằng `openssl rand -hex 24`. Giữ nguyên mật khẩu khi dùng lại volume RabbitMQ. Xem [hướng dẫn chạy, đo tốc độ và kiểm thử khôi phục](docs/cache-events.md).

## Tìm kiếm sản phẩm

Ô tìm kiếm và trang kết quả dùng chung Catalog. Thử [mã AK-317](http://localhost:5173/shop?q=AK-317), [tên không dấu](http://localhost:5173/shop?q=trang) hoặc [gõ nhầm xiaomii](http://localhost:5173/shop?q=xiaomii). Search Service tìm trên OpenSearch. PostgreSQL có chỉ mục GIN Trigram để tiếp tục phục vụ khi cần. Xem [cách đồng bộ bằng Transactional Outbox, đo hiệu năng và demo khi mất kết nối](docs/search.md).

## Cửa hàng Anh Khôi

[Ảnh desktop](docs/screenshots/desktop.jpg) và [ảnh mobile](docs/screenshots/mobile.jpg). Cửa hàng có 232 sản phẩm đang bán, 10 danh mục cha, 29 danh mục con và 52 thương hiệu. Flyway tự cập nhật khi khởi động. Giữ nguyên volume và các tài khoản demo cũ khi nâng cấp.

- Trên desktop, nhập tên để tìm nhanh, bấm biểu tượng mắt để xem sản phẩm và thêm vào giỏ bên phải. Trên điện thoại, tìm kiếm nằm trong Menu. Banner tự chuyển sau 8,5 giây và hỗ trợ vuốt.
- Biểu tượng trái tim lưu sản phẩm yêu thích. Biểu tượng cân đưa tối đa bốn sản phẩm vào bảng so sánh. Cả hai danh sách lưu trong trình duyệt, dùng chung giữa các tài khoản trên cùng trình duyệt.
- Mở chi tiết sản phẩm và đăng nhập để chấm từ 1 đến 5 sao. Mỗi tài khoản có một phiếu cho mỗi sản phẩm, có thể thay đổi. Các điểm ban đầu là dữ liệu mô phỏng.
- Quản trị viên chọn **Quản trị > Khuyến mãi**, nhập phần trăm và số ngày rồi lưu. Đặt 0% để dừng. Giá trong mục Sản phẩm là giá niêm yết. Catalog tính giá sau giảm vào thời điểm lấy dữ liệu, Order lưu giá lúc mua. Các ưu đãi mẫu có hiệu lực 17 ngày kể từ khi chạy migration tương ứng (V2, V3 và V5). Sau đó có thể mở lại từ trang quản trị.
- Chạy thử giao diện bằng `node tests/storefront.mjs` sau khi cài các phụ thuộc kiểm thử. Chrome kiểm tra tìm kiếm, chuyển banner, so sánh, danh sách yêu thích, xem nhanh và giỏ hàng ở 320, 390, 768, 1024 và 1440 px.

### Bộ sưu tập công nghệ

[232 mẫu sản phẩm](http://localhost:5173/shop?models=true) thuộc 29 danh mục con, mỗi nhóm 8 mẫu với 5 ảnh, 3 mục tính năng và 10–31 thông số cho từng sản phẩm. [Xem bảng nguồn thông số và ảnh](docs/product-sources.md). Giá và số lượng khởi tạo là dữ liệu mô phỏng. Hình ảnh có thể minh họa nhiều lựa chọn màu sắc. Ảnh dùng cho đồ án, cần kiểm tra bản quyền trước khi sử dụng thương mại.

- [Xiaomi 14T Pro](http://localhost:5173/p/317), [Sony ZV-E10](http://localhost:5173/p/340), [MSI RTX 5060 Ti](http://localhost:5173/p/304) và [Xiaomi Watch S4](http://localhost:5173/p/356) có thư viện ảnh, mô tả tiếng Việt, thông số và liên kết tham khảo. Bấm ảnh để phóng to, chuyển ảnh bằng nút hoặc phím mũi tên.
- [Ảnh trang danh mục](docs/screenshots/models-list.jpg) · [Chi tiết trên máy tính](docs/screenshots/models-desktop.jpg) · [Chi tiết trên điện thoại](docs/screenshots/models-mobile.jpg).
- Mở **Quản trị → Sản phẩm → Sửa** để thay ảnh chính và nhập các đường dẫn ảnh bổ sung cách nhau bằng dấu phẩy. 1.160 ảnh WebP đang hiển thị được đóng gói trong `frontend/public/catalog`, không cần mở trang nguồn để xem ảnh.
- Catalog V8 có 696 hình SVG riêng trong `frontend/public/features`, sử dụng biểu tượng Lucide theo giấy phép kèm trong thư mục. Phần mô tả và thư viện 5 ảnh có chế độ phóng to độc lập. V8 giữ lại mô tả hoặc thông số đã chỉnh sửa nếu trường tương ứng khác dữ liệu gốc.
- Khi sửa mô tả, giữ mã `## [F1] Tiêu đề`, F2 hoặc F3 để gọi hình theo mẫu. Đổi hình bằng cách thay tệp `<id>-<số>.svg` rồi dựng lại frontend. Với sản phẩm mới, có thể dùng văn bản thường hoặc `## [2] Tiêu đề` để chọn ảnh thứ 2 trong thư viện. Viết nội dung ở dòng sau và cách các mục một dòng trống.
- [Đối chiếu từng mẫu với tài liệu hãng](docs/manufacturer-audit.md) · [Đánh giá tách Admin và đo tìm kiếm 100.000 dòng](docs/admin-search.md).
- Trang chi tiết có 5 ảnh thu nhỏ, hỗ trợ vuốt, phóng to và chuyển bằng phím mũi tên. Trong [phần mô tả](docs/screenshots/models-story.jpg), nhấn vào một trong 3 ảnh minh họa để mở thư viện. Bảng thông số được nhóm theo từng loại thiết bị. [Giao diện điện thoại](docs/screenshots/models-story-mobile.jpg).
- Tùy mẫu, bộ ảnh có thể gồm góc chụp, cận cảnh, ảnh sử dụng, hộp hoặc đồ họa minh họa tính năng. Một số mẫu có nhiều màu. Tham khảo trang nguồn để xác nhận biến thể và phụ kiện đi kèm.
- Catalog V5 lưu trữ 46 sản phẩm giả lập, thay ảnh cho hai CPU 201–202 và thêm 172 mẫu (ID 401–572) bên cạnh 58 mẫu của V4 (ID 301–358). Order V8 tạo tồn kho ban đầu 12 chiếc cho mỗi mẫu mới, giữ nguyên dữ liệu đơn hàng cũ. Nếu cơ sở dữ liệu tùy chỉnh đã dùng các dải ID này, cần điều chỉnh đồng thời cả hai migration trước khi nâng cấp. Không xóa volume.
- API `GET /api/products?models=true` lọc các sản phẩm có nguồn, hỗ trợ kết hợp với category, brand, spec, giá và phân trang. Chạy `node tests/real-models.mjs` trên dữ liệu mẫu để kiểm tra số lượng, thông số, ảnh, tồn kho và giỏ hàng.

### Danh mục hai cấp và chi tiết sản phẩm

- Mở [menu danh mục](docs/screenshots/catalog-home-1440.jpg) bằng cách rê chuột trên trang chủ hoặc dùng nút mở rộng [trên điện thoại](docs/screenshots/catalog-home-390.jpg). Vào [Linh kiện PC](http://localhost:5173/shop?category=201) để xem tám nhóm con. Chọn Bộ vi xử lý hoặc lọc theo socket AM4. Nhiều lựa chọn cùng thuộc tính được gộp, các thuộc tính khác nhau phải cùng thỏa mãn. Số lượng bên cạnh mỗi thuộc tính tính theo toàn bộ danh mục hiện tại.
- [AMD Ryzen 5 5600X](http://localhost:5173/p/201) có ảnh minh họa, thông số, đề xuất mua kèm và đánh giá. Mỗi tài khoản đăng nhập có thể gửi hoặc sửa nhận xét của mình. Trang hiển thị tối đa 20 nhận xét mới nhất, không công khai thông tin tài khoản. Số sao tổng hợp tính trên tất cả phiếu.
- Trong Quản trị, chọn Danh mục để thêm nhóm gốc hoặc chọn nhóm cha khi tạo nhóm con. Chọn Sản phẩm để sửa mô tả, chọn danh mục và nhập các thông số. Bộ lọc lấy trực tiếp từ các cặp tên và giá trị trong trường thông số.
- Giá, chương trình giảm giá và tồn kho là dữ liệu minh họa. Các thông số CPU tham khảo [Ryzen 5 5600X](https://www.amd.com/en/products/processors/desktops/ryzen/5000-series/amd-ryzen-5-5600x.html) và [Ryzen 7 5800X](https://www.amd.com/en/products/processors/desktops/ryzen/5000-series/amd-ryzen-7-5800x.html).
- Chạy `node tests/catalog.mjs` trên dữ liệu mẫu để kiểm tra menu, bộ lọc, đổi ảnh và mua kèm ở năm kích thước màn hình.

### Bốn trang mua hàng

| Trang | Chức năng | Desktop | Điện thoại |
|---|---|---|---|
| [Cửa hàng](http://localhost:5173/shop) | Lọc theo danh mục, giá, thương hiệu và khuyến mãi. Sắp xếp, đổi số cột trên desktop. | [Ảnh](docs/screenshots/catalog-cat-1440.jpg) | [Ảnh](docs/screenshots/catalog-cat-390.jpg) |
| [Chi tiết](http://localhost:5173/p/201) | Phóng to ảnh, xem thông số, đánh giá và tồn kho. Mua ngay thêm sản phẩm vào giỏ hiện tại rồi chuyển sang thanh toán. | [Ảnh](docs/screenshots/catalog-item-1440.jpg) | [Ảnh](docs/screenshots/catalog-item-390.jpg) |
| [Giỏ hàng](http://localhost:5173/gio) | Đổi số lượng, xóa sản phẩm, kiểm tra giảm giá và tổng tiền. | [Ảnh](docs/screenshots/basket-1440.jpg) | [Ảnh](docs/screenshots/basket-390.jpg) |
| [Thanh toán](http://localhost:5173/thanh-toan) | Đăng nhập, nhập địa chỉ, kiểm tra đơn và xác nhận COD mô phỏng. | [Ảnh](docs/screenshots/pay-1440.jpg) | [Ảnh](docs/screenshots/pay-390.jpg) |

Giỏ hàng lưu trong trình duyệt. Hãy thêm ít nhất một sản phẩm để xem biểu mẫu thanh toán. Bài kiểm thử `tests/shopping.mjs` kiểm tra luồng khách chưa đăng nhập, đổi số lượng, tải lại và xóa sản phẩm ở 390 và 1440 px.

### Tài khoản và quản trị

| Trang | Desktop | Điện thoại |
|---|---|---|
| [Đăng nhập](http://localhost:5173/tai-khoan) | [Ảnh](docs/screenshots/login-1440.jpg) | [Ảnh](docs/screenshots/login-390.jpg) |
| [Đăng ký](http://localhost:5173/dang-ky) | [Ảnh](docs/screenshots/join-1440.jpg) | [Ảnh](docs/screenshots/join-390.jpg) |
| [Hồ sơ cá nhân](http://localhost:5173/tai-khoan) | [Ảnh](docs/screenshots/profile-1440.jpg) | [Ảnh](docs/screenshots/profile-390.jpg) |
| [Lịch sử đơn](http://localhost:5173/don-hang) | [Ảnh](docs/screenshots/orders-1440.jpg) | [Ảnh](docs/screenshots/orders-390.jpg) |
| [Quản trị](http://localhost:5174/) | [Ảnh](docs/screenshots/admin-1440.jpg) | [Ảnh](docs/screenshots/admin-390.jpg) |

Khách hàng xem thông tin hồ sơ, ba đơn gần nhất và lịch sử mua hàng. Tìm đơn theo mã, người nhận hoặc số điện thoại, lọc theo trạng thái rồi chọn một đơn để xem sản phẩm. Chọn **Chỉnh sửa hồ sơ** để thay đổi họ tên, điện thoại và email đăng nhập. Khi đổi email, nhập mật khẩu hiện tại. Chọn **Đổi mật khẩu** để đặt mật khẩu mới rồi đăng nhập lại.

Trong **Sổ địa chỉ**, thêm, sửa, xóa địa chỉ và đặt mặc định. Địa chỉ đầu tiên tự trở thành mặc định. Nếu xóa địa chỉ này, hệ thống chọn địa chỉ cũ nhất còn lại. Khi thanh toán, chọn một địa chỉ đã lưu hoặc **Nhập địa chỉ khác**. Thay đổi trong biểu mẫu thanh toán chỉ áp dụng cho đơn hiện tại. Đơn đã đặt giữ nguyên thông tin nhận hàng.

| Chức năng | Desktop | Điện thoại |
|---|---|---|
| [Sửa hồ sơ](http://localhost:5173/tai-khoan?section=edit) | [Ảnh](docs/screenshots/edit-1440.jpg) | [Ảnh](docs/screenshots/edit-390.jpg) |
| [Đổi mật khẩu](http://localhost:5173/tai-khoan?section=password) | [Ảnh](docs/screenshots/password-1440.jpg) | [Ảnh](docs/screenshots/password-390.jpg) |
| [Sổ địa chỉ](http://localhost:5173/tai-khoan?section=addresses) | [Ảnh](docs/screenshots/addresses-1440.jpg) | [Ảnh](docs/screenshots/addresses-390.jpg) |
| [Chọn địa chỉ](http://localhost:5173/thanh-toan) | [Ảnh](docs/screenshots/checkout-1440.jpg) | [Ảnh](docs/screenshots/checkout-390.jpg) |

Quản trị viên có thể tìm thêm theo sản phẩm và SKU trong đơn, mở từng dòng để xem địa chỉ và các mặt hàng. Trên điện thoại, vuốt ngang thanh điều hướng để chuyển giữa sáu mục quản lý. Bài kiểm thử `tests/account.mjs` kiểm tra hai vai trò trên năm kích thước màn hình.

### Đăng ký và xác minh email

Mở [Đăng ký](http://localhost:5173/dang-ky), nhập thông tin và chọn **Gửi mã OTP**. Nhập mã 6 chữ số trong email **Xác nhận đăng ký tài khoản** rồi chọn **Xác nhận đăng ký**. Chỉ sau khi xác thực thành công hệ thống mới tạo tài khoản CUSTOMER và đăng nhập. Mã hết hạn sau 5 phút hoặc sau 5 lần nhập sai. Mỗi email được gửi tối đa 5 mã trong một giờ, cách nhau ít nhất 60 giây. Không dùng mã khôi phục mật khẩu để đăng ký. Các tài khoản đã có vẫn đăng nhập bình thường.

[Xem giao diện desktop](docs/screenshots/signup-1440.jpg) và [điện thoại](docs/screenshots/signup-390.jpg).

### Hóa đơn PDF

Đăng nhập, mở [Lịch sử đơn hàng](http://localhost:5173/don-hang) và chọn **Tải hóa đơn PDF** ngay trên dòng đơn hoặc trong trang chi tiết. Đơn cũ cũng tải được. Đơn mới có thể tải từ lúc đặt. PDF ghi số hóa đơn, mã đơn, giờ Việt Nam, thông tin nhận hàng, tên sản phẩm, SKU, số lượng, giá lúc đặt, phí giao hàng và tổng tiền COD. Đây là chứng từ mô phỏng, không thay thế hóa đơn GTGT hay biên nhận thanh toán.

Khi quản trị viên chuyển trạng thái sang **Đã xác nhận**, hệ thống tự đính kèm PDF vào email. Hai thư tiếp nhận đơn và hoàn tất không gửi lại tệp. Không gửi hồi tố cho các đơn đã xác nhận trước khi nâng cấp.

[Hóa đơn mẫu](output/pdf/Hoa-don-Anh-Khoi.pdf) · [Lịch sử đơn trên desktop](docs/screenshots/invoice-1440.jpg) · [Điện thoại](docs/screenshots/invoice-390.jpg)

### Quản trị hóa đơn

Trong [Quản trị](http://localhost:5174/), chọn **Đơn hàng** rồi tìm mã đơn. Chọn **Xem hóa đơn** để mở PDF, chuyển trang, phóng to hoặc thu nhỏ. Nút **Tải PDF** có ở cả danh sách và cửa sổ xem trước.

Với đơn đã xác nhận hoặc hoàn tất, chọn **Gửi lại email**, kiểm tra người nhận, số tiền và tên tệp rồi chọn **Xác nhận gửi**. Thư có tiêu đề “Bản sao xác nhận đơn hàng” và đính kèm PDF đã lưu. Thao tác này không thay đổi trạng thái đơn, giá hoặc tồn kho. Hệ thống khóa gửi lặp trong một phút và khi thư xác nhận còn chờ xử lý. Nếu địa chỉ khách đã đổi trước khi gửi, hệ thống bỏ qua yêu cầu. Trạng thái lần gửi lại gần nhất hiện ở từng dòng và được lưu sau khi tải lại trang.

[Danh sách đơn](docs/screenshots/admin-invoices.jpg) · [Xem trước PDF](docs/screenshots/admin-pdf.jpg) · [Hộp thoại gửi lại](docs/screenshots/admin-resend.jpg)

### Thông báo đơn hàng qua email

Hệ thống gửi thư khi đã nhận đơn, khi quản trị viên xác nhận và khi hoàn tất. Thư gửi đến email hiện tại của tài khoản mua hàng. Để thử trên Gmail, dùng tài khoản khách đăng ký bằng email thật. Với SMTP bên ngoài, Identity bỏ qua hai địa chỉ mẫu customer@mach.vn và admin@mach.vn. Mailpit vẫn nhận được thư thử cho các địa chỉ này.

| Thời điểm | Máy tính | Điện thoại |
|---|---|---|
| Đã nhận đơn | [Ảnh](docs/screenshots/mail-placed-720.png) | [Ảnh](docs/screenshots/mail-placed-390.png) |
| Đã xác nhận | [Ảnh](docs/screenshots/mail-confirmed-720.png) | [Ảnh](docs/screenshots/mail-confirmed-390.png) |
| Hoàn tất | [Ảnh](docs/screenshots/mail-completed-720.png) | [Ảnh](docs/screenshots/mail-completed-390.png) |

Nút xem đơn trỏ tới `SHOP_URL/don/{id}`. Mặc định là `http://localhost:5173`, chỉ dùng trên máy chạy dự án. Khi triển khai, đặt `SHOP_URL` trong `.env` thành địa chỉ HTTPS khách có thể truy cập, rồi tạo lại container Identity. Người xem cần đăng nhập đúng tài khoản mua hàng.

Việc gửi chạy nền. Lỗi SMTP không hủy giao dịch mua. Kiểm tra kết quả trong cơ sở dữ liệu đơn hàng bằng lệnh sau.

```sh
docker compose exec -T postgres psql -U postgres -d order_db -c "select order_id,stage,attempts,result,finished_at from order_mail order by id desc limit 20"
```

`SENT` nghĩa là SMTP đã chấp nhận thư. `SKIPPED` là địa chỉ demo bị bỏ qua. `FAILED` là hết số lần thử. Kết quả trống nghĩa là đang chờ xử lý.

### Chuyển sang Gmail SMTP

1. Khởi động Docker theo hướng dẫn bên dưới. Trên tài khoản gửi, bật xác minh hai bước và tạo [mật khẩu ứng dụng Google](https://myaccount.google.com/apppasswords). Một số tài khoản có thể bị giới hạn theo [hướng dẫn của Google](https://support.google.com/accounts/answer/185833?hl=vi).
2. Mở `Gmail-OTP.command` trên macOS hoặc chạy `python3 scripts/gmail.py` từ thư mục dự án. Nhập địa chỉ Gmail và mật khẩu ứng dụng 16 ký tự vào Terminal. Ký tự mật khẩu không hiển thị. Không dùng mật khẩu đăng nhập Google.
3. Công cụ kiểm tra đăng nhập vào [smtp.gmail.com qua STARTTLS cổng 587](https://developers.google.com/workspace/gmail/imap/imap-smtp), cập nhật tệp cục bộ `.env` với quyền 600 và tạo lại container identity-service. Mật khẩu được lưu trong tệp này và biến môi trường container. Không chia sẻ tệp hoặc đầu ra docker compose config.
4. Đợi Identity đăng ký lại với Eureka. Mở trang đăng ký bằng một email chưa sử dụng mà bạn có thể truy cập, kiểm tra hộp thư đến và thư rác. Cấu hình áp dụng cho cả đăng ký lẫn đặt lại mật khẩu.
5. Dùng `python3 scripts/gmail.py --mailpit` để quay về hộp thư thử nghiệm. Thao tác này xóa thông tin SMTP Gmail trong .env. Các kiểm thử tự động có đăng ký chỉ chạy với Mailpit.

### Quên mật khẩu và xác thực email

1. Dùng tài khoản khách thử riêng để tránh thay đổi mật khẩu demo chung. Vào [Đăng nhập](http://localhost:5173/tai-khoan), bấm [Quên mật khẩu?](http://localhost:5173/quen-mat-khau) và nhập email đã đăng ký.
2. Nếu đã bật Gmail, mở hộp thư của người nhận. Nếu dùng cấu hình mặc định, mở [hộp thư Mailpit](http://localhost:8025) trên cùng máy. Chọn thư mới nhất đúng người nhận. Cấu hình mặc định chỉ chuyển thư vào Mailpit, không gửi ra Internet. Mọi người có quyền truy cập hộp thư cục bộ đều có thể đọc thư demo.
3. Nhập 6 chữ số trong 5 phút. Chờ 60 giây trước khi gửi lại. Mỗi tài khoản được gửi tối đa 5 lần trong một giờ. Sau 5 lần nhập sai cần yêu cầu mã mới.
4. Nhập mật khẩu mới và xác nhận trong 5 phút sau khi xác thực. Dùng ít nhất 8 ký tự và tối đa 72 byte UTF-8. Nếu tải lại trang, hãy yêu cầu mã mới. Đăng nhập lại sau khi nhận thông báo thành công.

| Giao diện | Desktop | Điện thoại |
|---|---|---|
| Yêu cầu mã | [Ảnh](docs/screenshots/recovery-request-1440.jpg) | [Ảnh](docs/screenshots/recovery-request-390.jpg) |
| Xác thực OTP | [Ảnh](docs/screenshots/recovery-otp-1440.jpg) | [Ảnh](docs/screenshots/recovery-otp-390.jpg) |
| Mật khẩu mới | [Ảnh](docs/screenshots/recovery-reset-1440.jpg) | [Ảnh](docs/screenshots/recovery-reset-390.jpg) |
| Hoàn tất | [Ảnh](docs/screenshots/recovery-done-1440.jpg) | [Ảnh](docs/screenshots/recovery-done-390.jpg) |

Để gửi ra ngoài, cấu hình máy chủ hỗ trợ STARTTLS trong tệp `.env` từ các biến mẫu ở `.env.example`. Đặt `SMTP_HOST`, `SMTP_PORT=587`, `SMTP_AUTH=true`, `SMTP_STARTTLS=true`, `SMTP_USERNAME`, `SMTP_PASSWORD` và địa chỉ gửi đã xác minh `SMTP_FROM`. Chạy `docker compose up -d --no-deps --force-recreate identity-service`. Khi gửi bất đồng bộ gặp lỗi, xem `docker compose logs identity-service`. Không đưa thông tin đăng nhập vào Git. Chỉ dùng Mailpit cho môi trường thử nghiệm.

## Chạy trong Docker

Dùng Docker Engine với Compose v2 trở lên và Buildx, gợi ý 4 CPU, 7 GB RAM và 20 GB đĩa trống. Cần mạng ở lần build đầu. Java 21, Maven, Node 22, PostgreSQL 17, Redis 7.4, RabbitMQ 4.1, OpenSearch 2.19.3 và Nginx đã có trong các image.

Trên Mac dùng để triển khai đồ án, Docker mặc định đã đầy nên dùng profile Colima riêng. Chạy hai lệnh này khi cần khởi động lại profile, bỏ qua dòng đầu nếu profile đang chạy. Trên máy khác dùng Docker bình thường, bỏ qua cả hai dòng.

```sh
colima start mach --activate=false
export DOCKER_CONTEXT=colima-mach
```

Trong thư mục có docker-compose.yml, chạy bằng shell POSIX. Chỉ tạo .env nếu chưa có. PowerShell có thể dùng Copy-Item .env.example .env khi giải nén lần đầu.

```sh
test -f .env || cp .env.example .env
docker compose up --build
```

Để chạy nền, thêm `-d` sau up. Chờ frontend khởi động sau khi Gateway tra cứu được ba service. Mở [cửa hàng](http://localhost:5173), [quản trị nội bộ](http://localhost:5174), [Eureka](http://localhost:8761) hoặc [API qua Gateway](http://localhost:8090/api/products). Cổng 8025 dành cho hộp thư Mailpit. Các cổng chỉ lắng nghe trên loopback. PostgreSQL và Config Server chỉ có trong mạng Compose.

### MFA và Audit Log

Lần đầu, đăng nhập [Admin](http://localhost:5174), quét QR bằng Authenticator và nhập mã 6 chữ số. Những lần sau chỉ cần đăng nhập và nhập mã từ ứng dụng. Hãy hoàn tất thiết lập và đổi mật khẩu mẫu trước khi mở truy cập nội bộ.

[Xem hướng dẫn ghép và khôi phục thiết bị](docs/admin-security.md) · [Nhật ký quản trị](http://localhost:5174/nhat-ky) · [Giao diện nhật ký](docs/screenshots/staff-audit.jpg)

### Hai site và hai Gateway

- [Cửa hàng](http://localhost:5173) chỉ nhận CUSTOMER. Tuyến cũ /admin và các API quản trị trả 404 trên cửa hàng và Public API Gateway.
- [Đăng nhập Admin](http://localhost:5174) dùng tài khoản ADMIN, phiên riêng theo tab trong 30 phút. Nếu đang dùng phiên cũ, hãy tải lại trang và đăng nhập ở site mới. Chức năng đổi mật khẩu nằm ở thanh bên. Luồng quên mật khẩu của khách không áp dụng cho admin.
- [Hướng dẫn mạng nội bộ và HTTPS](docs/admin-search.md) · [Đăng nhập](docs/screenshots/staff-login.jpg) · [Sơ đồ](docs/architecture.md). Mặc định chỉ máy chủ mở được site qua loopback. Không công bố cổng Internal API Gateway.
- Các dòng API bắt đầu bằng `/admin/` ở bảng dưới dùng tiền tố `http://localhost:5174/api`. Lấy challenge qua `POST /api/staff/login`, xác thực qua `POST /api/staff/verify` và kiểm tra phiên qua `GET /api/staff/session`.

| Vai trò | Email | Mật khẩu demo |
|---|---|---|
| CUSTOMER | customer@mach.vn | Demo1234! |
| ADMIN | admin@mach.vn | Demo1234! |

Chỉ dùng cục bộ. Các tài khoản demo được tạo khi Identity khởi động. Tệp .env.example chứa giá trị minh họa. Giữ bí mật .env, dùng JWT_SECRET ngẫu nhiên tối thiểu 32 byte. Đổi mật khẩu trong .env sau khi volume đã tạo sẽ không tự đổi mật khẩu PostgreSQL. JWT lưu ở localStorage, hết hạn sau 2 giờ. Khi hết hạn, đăng xuất và đăng nhập lại. Dùng hai cửa sổ thường và riêng tư để demo hai người dùng độc lập.

```sh
docker compose ps
docker compose logs --tail 80 config-server catalog-service order-service
docker compose down
```

Lệnh down giữ dữ liệu. Chỉ dùng `docker compose down -v` nếu chủ động muốn **xóa toàn bộ dữ liệu đồ án** để seed lại. Xóa giỏ và đăng nhập lại trên trình duyệt sau khi reset.

## Kịch bản bảo vệ 5 phút

| Thời gian | Thao tác và điểm trình bày |
|---|---|
| 0:00–0:45 | Mở Eureka và sơ đồ. Chỉ ra hai Gateway trên sơ đồ, ba service nghiệp vụ, DNS nội bộ cho Config và bốn database riêng. |
| 0:45–1:40 | Đăng nhập khách. Chọn Điện thoại, chọn Xiaomi, bấm Lọc. Mở Xiaomi 14T Pro, xem thông số và tồn. Thêm vào giỏ, tăng số lượng. |
| 1:40–2:30 | Bấm **Tiến hành thanh toán**. Nhập số 0909123456 và địa chỉ Hà Nội. Đặt COD, ghi mã đơn, mở lại từ lịch sử. Giải thích JWT, đặt lại cùng khóa và cách lấy giá từ Catalog. |
| 2:30–3:20 | Mở [site nội bộ](http://localhost:5174) và đăng nhập Admin bằng mật khẩu và TOTP. Kiểm tra tồn, chọn Đơn hàng và xác nhận đúng mã. Khách bấm Cập nhật. Admin bấm Hoàn tất và mở Nhật ký theo mã đơn. |
| 3:20–4:25 | Chạy thử nghiệm 12 → 8 bên dưới. Chỉ ra SQL, label main, profile local và việc chỉ khởi động lại Catalog. |
| 4:25–5:00 | Khôi phục 12. Trình bày kết quả hai khách tranh sản phẩm cuối cùng và rollback bằng tests/acceptance.py đã chạy trước buổi demo. |

## Demo Config Server

Mở terminal thứ hai ở cùng thư mục và cùng Docker context. Có thể chạy trọn kịch bản bằng `sh tests/config.sh` với curl và Python 3. Nếu trình bày từng bước, gọi API không truyền size. Hai số in ra là kích thước trang và số sản phẩm thực tế. Dùng dữ liệu seed có sẵn 32 sản phẩm đang bán.

```sh
kiem_tra_trang() {
  curl -fsS http://localhost:5173/api/products | python3 -c "import json,sys; d=json.load(sys.stdin); print(d['size'],len(d['items']))"
}
kiem_tra_trang
docker compose exec -T postgres psql -U postgres -d config_db -c "UPDATE services_config SET property_value='8' WHERE application='catalog-service' AND profile='local' AND label='main' AND property_key='catalog.pagination.default-page-size';"
docker compose restart catalog-service
until kiem_tra_trang; do sleep 2; done
```

Kết quả chuyển từ 12 12 sang 8 8. Có thể gặp lỗi tạm thời trong lúc Eureka cập nhật. Dùng postgres để thay đổi vì config_app chỉ được SELECT. Khôi phục sau demo.

```sh
docker compose exec -T postgres psql -U postgres -d config_db -c "UPDATE services_config SET property_value='12' WHERE application='catalog-service' AND profile='local' AND label='main' AND property_key='catalog.pagination.default-page-size';"
docker compose restart catalog-service
until kiem_tra_trang; do sleep 2; done
```

## API chính

Đường dẫn dưới đây có tiền tố `/api`. Với API cần xác thực, gửi `Authorization: Bearer <token>`. JSON đăng nhập gồm email và password. Đăng ký thêm name và otp từ email. Kết quả gồm token và user.

| Phương thức và đường dẫn | Công dụng |
|---|---|
| POST /auth/register/request | Nhận email để gửi mã đăng ký |
| POST /auth/register | Nhận name, email, password và otp dạng chuỗi 6 chữ số. Trả token và user khi thành công |
| POST /auth/login · GET /me | Đăng nhập, đọc hồ sơ |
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
| GET /products?q=aster&category=1&brand=1&min=0&max=30000000&sort=asc&page=0&size=12 | Trang từ 0, sort nhận featured, new, asc, desc |
| GET /products/{id}, /stock/{id} | Chi tiết và số lượng còn lại |
| POST /orders · GET /orders, /orders/{id} | Tạo, liệt kê và xem đơn của người đang đăng nhập |
| POST /admin/categories, /admin/brands · PUT hoặc DELETE cùng đường dẫn thêm /{id} | Quản lý danh mục và thương hiệu. Nhãn đang sử dụng không thể xóa |
| GET hoặc POST /admin/products · PUT /admin/products/{id} | Liệt kê, tạo, sửa hoặc ẩn sản phẩm bằng active=false. Ảnh nhận số 1–48 hoặc URL. Thông số theo mẫu RAM: 8 GB;Pin: 12 giờ |
| GET /admin/stock · PUT /admin/stock/{id} | Xem và đặt quantity tuyệt đối. Nhập tồn sau khi tạo sản phẩm |
| GET /orders/{id}/invoice | Tải hóa đơn application/pdf cho chủ đơn. Trả 404 khi đơn không tồn tại hoặc không thuộc tài khoản |
| GET /admin/orders/{id}/invoice | Admin tải PDF. Thêm ?inline=true để xem trước |
| GET /admin/orders/{id}/invoice/recipient | Email, dấu vân tay của địa chỉ và quyền gửi |
| POST /admin/orders/{id}/invoice/resend | Gửi fingerprint cùng header Idempotency-Key dạng UUID. Trả 202 khi tiếp nhận |
| GET /admin/orders/{id}/invoice/resend/{key} | Trạng thái yêu cầu gửi lại |
| GET /admin/orders · PUT /admin/orders/{id} | Xem đơn, gửi status theo luồng PLACED → CONFIRMED → COMPLETED |

Ví dụ gửi đơn. Đặt TOKEN bằng JWT của khách. Gửi lại cùng khóa và nguyên nội dung để xem đơn cũ. Đơn mới cần khóa mới. Giới hạn mặc định 20 tính theo tổng số lượng.

```sh
curl -i http://localhost:5173/api/orders -H "Authorization: Bearer $TOKEN" \
  -H 'Content-Type: application/json' -H 'Idempotency-Key: demo-lan-1' \
  -d '{"recipient":"Minh Anh","phone":"0909123456","address":"Hà Nội","items":[{"productId":1,"quantity":1}]}'
```

## Kiểm thử riêng email đơn hàng

Sau khi đã build các image của dự án, dùng Docker Compose hỗ trợ !override và !reset để mở môi trường tách riêng. Môi trường này dùng Mailpit, Gateway cổng 18090 và hộp thư cổng 18025. Dữ liệu thử nằm trong volume của dự án ak-mailcheck.

```sh
mailcheck() {
  docker compose -p ak-mailcheck --env-file .env.example -f docker-compose.yml -f tests/order-mail.compose.yml "$@"
}
mailcheck up --no-build --wait
# Lần đầu, đăng nhập tại http://127.0.0.1:15174 và quét QR riêng của stack thử.
python3 tests/order_mail.py
python3 tests/invoice.py
npm ci --prefix tests
node tests/invoice.mjs
node tests/admin-invoice.mjs
python3 tests/resend.py
mailcheck down
```

## Phát triển và kiểm thử

Spring Boot 4.1.3, Spring Cloud BOM 2025.1.5 theo [bảng tương thích Spring](https://spring.io/projects/spring-cloud/) và [thông báo hỗ trợ 4.1 từ Cloud 2025.1.2](https://spring.io/blog/2026/06/11/spring-cloud-2025-1-2-aka-oakwood-has-been-released/). Module security-common là thư viện dùng chung. Dockerfile gốc dùng đối số APP để đóng gói riêng sáu ứng dụng.

```sh
# Build ngoài Docker nếu có JDK 21 và Node 22.12+
./mvnw clean package
(cd frontend && npm ci && npm run build)
# Chạy Vite trên cổng khác khi Docker đang phục vụ 5173
(cd frontend && npm run dev -- --port 5175)
(cd frontend && npm run dev -- --mode admin --port 5176)
```

Vite proxy /api sang localhost:8090. Các bài kiểm thử dưới đây chạy sau khi Compose sẵn sàng, trên dữ liệu demo chưa tùy chỉnh. Chạy tuần tự, tránh thao tác đồng thời bằng tay. Kiểm thử API tạo khách và đơn, tạm chỉnh rồi phục hồi tồn sản phẩm 317 và 318. Kiểm thử Chrome cần Google Chrome cài sẵn và tạo một đơn thực trong DB demo.

```sh
# Dùng cấu hình Mailpit cho toàn bộ nhóm kiểm thử này.
python3 tests/acceptance.py
npm ci --prefix tests
node tests/gateways.mjs
node tests/ui.mjs
node tests/shopping.mjs
node tests/account.mjs
node tests/signup.mjs
node tests/settings.mjs
# Chỉ chạy với SMTP mặc định của Mailpit. Tạo hai khách thử riêng.
node tests/recovery.mjs
node tests/storefront.mjs
sh tests/config.sh
```

Bài settings.mjs tạo một khách thử mới, kiểm tra hồ sơ, sổ địa chỉ, quyền sở hữu, thay đổi mật khẩu và chặn yêu cầu đặt hàng trong trình duyệt để đối chiếu thông tin giao hàng.

Bài API kiểm tra lọc, vai trò, giới hạn, thiếu tồn ở dòng thứ hai, khóa lặp đồng thời, xung đột, quyền sở hữu, chuyển trạng thái và cạnh tranh món cuối. Chrome chạy luồng mua ở 1440 px và quản trị ở 390 px. Script cấu hình kiểm tra 12 → 8 → 12.

Giao diện do dự án tự xây dựng, tham khảo cách tổ chức [WoodMart Electronics 3](https://woodmart.xtemos.com/electronics-3/). Các ảnh trong frontend/public được tạo riêng bằng ImageGen. products.png và extra.png là hai lưới 4×4 cắt hiển thị bằng CSS. Tên thương hiệu, thông số và giá đều là dữ liệu minh họa. Phông Be Vietnam Pro dùng qua Fontsource, biểu tượng từ Lucide.

## Kết quả nghiệm thu local ngày 15/12/2026

- Build Maven Java 21 trong Docker và build TypeScript/Vite thành công. Khởi động từ volume trống có 8 container, 16 sản phẩm ở bản V1. Maven Wrapper tải được Maven 3.9.11. JDK mặc định của máy là 8 nên phần biên dịch Java thực hiện trong Docker.
- API qua Nginx đạt các kiểm tra trong tests/acceptance.py. Hai yêu cầu giành món cuối trả 200 và 409, tồn còn 0. Hai yêu cầu cùng khóa cùng nội dung trả cùng ID. Khác nội dung trả 409, xem đơn khách khác trả 404, khách gọi quản trị trả 403.
- Chrome headless hoàn tất luồng mua, xác nhận, hoàn tất và kiểm tra lại từ tài khoản khách. Kiểm tra giao diện hẹp bằng viewport, chưa thử trên điện thoại vật lý.
- Đổi cấu hình thành công 12 → 8 → 12. Khi tạm dừng Catalog, đặt đơn trả 503 có thông báo tiếng Việt, tồn và số đơn không đổi. Đã mở lại Catalog.
- Kiểm tra bổ sung qua API cho tạo và đổi tên danh mục, tạo và ẩn sản phẩm, cập nhật tồn. Kiểm tra quyền CONNECT của bốn tài khoản và quyền UPDATE của config_app trong PostgreSQL.

- Bản V2 đã kiểm tra nâng cấp trên volume V1 và đặt COD loa Sonic Beat. Giá niêm yết 1.490.000 ₫, giảm 25%, giá lưu trong đơn 1.117.500 ₫. Tài khoản khách gọi API chỉnh ưu đãi nhận 403.
