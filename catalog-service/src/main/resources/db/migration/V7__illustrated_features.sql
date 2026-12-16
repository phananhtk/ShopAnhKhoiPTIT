-- Only update original seed fields. Leave merchant edits and custom galleries intact.
UPDATE products SET
  description = CASE WHEN description = ('Ryzen 5 5600X sử dụng kiến trúc Zen 3 với 6 nhân và 12 luồng. Bộ nhớ đệm L3 32 MB giúp các nhân truy cập nhanh dữ liệu thường dùng khi chơi game hoặc xử lý ảnh.

Nếu nâng cấp máy AM4, hãy kiểm tra phiên bản BIOS của bo mạch chủ trước khi lắp. Bạn cần card đồ họa rời để xuất hình và bộ nhớ DDR4.

Khi nâng cấp máy cũ, hãy tra danh sách CPU được hỗ trợ theo đúng phiên bản bo mạch và BIOS. Bộ nhớ đệm L3 giữ dữ liệu thường dùng gần các nhân xử lý, còn TDP là thông số cần đối chiếu khi chọn tản nhiệt.') AND image='/catalog/201-1.webp' AND gallery='/catalog/201-2.webp,/catalog/201-3.webp,/catalog/views/201-4.webp,/catalog/views/201-5.webp'
  THEN '## [2] Nâng cấp PC chơi game AM4
Sáu nhân của 5600X xử lý logic trò chơi trong khi card rời dựng hình. Bạn có thể giữ lại bộ DDR4 đang dùng nếu bo mạch đã có BIOS hỗ trợ Zen 3.

## [3] 6 nhân Zen 3, 12 luồng
Ở mức cơ bản 3,7 GHz, bộ xử lý có thể chia việc cho nhiều luồng khi giải nén hoặc xuất tệp. Xung boost đạt tới 4,6 GHz tùy tải và nhiệt độ.

## [1] 32 MB bộ đệm L3
Với 3 MB L2 và 32 MB L3, CPU có vùng lưu tạm ngay trên chip cho dữ liệu thường dùng. Bộ điều khiển hỗ trợ hai kênh DDR4-3200 trên socket AM4.' ELSE description END,
  specs = CASE WHEN specs = 'Socket: AM4;Kiến trúc: Zen 3;Số nhân: 6;Số luồng: 12;Xung cơ bản: 3,7 GHz;Boost tối đa: 4,6 GHz;Cache L3: 32 MB;TDP: 65 W;Bộ nhớ: DDR4-3200;Đồ họa: Cần card rời;Màu: Bạc;Tiến trình: 7 nm;Cache L2: 3 MB;Kênh bộ nhớ: 2;PCI Express: 4.0;Tốc độ RAM tiêu chuẩn: DDR4-3200'
  THEN 'Socket: AM4;Kiến trúc: Zen 3;Số nhân: 6;Số luồng: 12;Xung cơ bản: 3,7 GHz;Boost tối đa: 4,6 GHz;Cache L3: 32 MB;TDP: 65 W;Bộ nhớ: DDR4-3200;Đồ họa: Cần card rời;Màu: Bạc;Tiến trình: 7 nm;Cache L2: 3 MB;Kênh bộ nhớ: 2;PCI Express: 4.0;Tốc độ RAM tiêu chuẩn: DDR4-3200;Tập lệnh: x86-64;Nhiệt độ tối đa: 95 °C;Tản nhiệt bản hộp: Wraith Stealth' ELSE specs END
WHERE id = 201 AND sku = 'R5-5600X' AND name = 'AMD Ryzen 5 5600X';

UPDATE products SET
  description = CASE WHEN description = ('8 nhân và 16 luồng phù hợp với tác vụ dựng video và chạy nhiều ứng dụng. Chuẩn bị tản nhiệt tương thích AM4 và card đồ họa rời khi lắp máy.

Khi nâng cấp máy cũ, hãy tra danh sách CPU được hỗ trợ theo đúng phiên bản bo mạch và BIOS. Bộ nhớ đệm L3 giữ dữ liệu thường dùng gần các nhân xử lý, còn TDP là thông số cần đối chiếu khi chọn tản nhiệt.') AND image='/catalog/202-1.webp' AND gallery='/catalog/202-2.webp,/catalog/202-3.webp,/catalog/views/202-4.webp,/catalog/views/202-5.webp'
  THEN '## [5] Thêm luồng cho khâu xuất phim
Khi phần mềm mã hóa video bằng CPU, 5800X có thể chia công việc cho 16 luồng. Tản nhiệt cần đủ khả năng tản công suất của dòng 105 W khi xuất liên tục.

## [3] 8 nhân Zen 3, 16 luồng
Ở mức cơ bản 3,8 GHz, bộ xử lý có thể chia việc cho nhiều luồng khi giải nén hoặc xuất tệp. Xung boost đạt tới 4,7 GHz tùy tải và nhiệt độ.

## [4] 32 MB bộ đệm L3
Với 4 MB L2 và 32 MB L3, CPU có vùng lưu tạm ngay trên chip cho dữ liệu thường dùng. Bộ điều khiển hỗ trợ hai kênh DDR4-3200 trên socket AM4.' ELSE description END,
  specs = CASE WHEN specs = 'Socket: AM4;Kiến trúc: Zen 3;Số nhân: 8;Số luồng: 16;Xung cơ bản: 3,8 GHz;Boost tối đa: 4,7 GHz;Cache L3: 32 MB;TDP: 105 W;Bộ nhớ: DDR4-3200;Đồ họa: Cần card rời;Màu: Bạc;Tiến trình: 7 nm;Cache L2: 4 MB;Kênh bộ nhớ: 2;PCI Express: 4.0;Tốc độ RAM tiêu chuẩn: DDR4-3200'
  THEN 'Socket: AM4;Kiến trúc: Zen 3;Số nhân: 8;Số luồng: 16;Xung cơ bản: 3,8 GHz;Boost tối đa: 4,7 GHz;Cache L3: 32 MB;TDP: 105 W;Bộ nhớ: DDR4-3200;Đồ họa: Cần card rời;Màu: Bạc;Tiến trình: 7 nm;Cache L2: 4 MB;Kênh bộ nhớ: 2;PCI Express: 4.0;Tốc độ RAM tiêu chuẩn: DDR4-3200;Tập lệnh: x86-64;Nhiệt độ tối đa: 90 °C;Tản nhiệt bản hộp: Không kèm' ELSE specs END
WHERE id = 202 AND sku = 'R7-5800X' AND name = 'AMD Ryzen 7 5800X';

UPDATE products SET
  description = CASE WHEN description = ('Đồ họa Radeon tích hợp giúp bạn dựng một bộ máy làm việc mà chưa cần mua card rời. Sáu nhân xử lý có thể chạy song song trình duyệt, cuộc họp video và bảng tính.

Chọn bo mạch AM4 có cổng xuất hình và BIOS hỗ trợ 5600GT. Hai thanh DDR4 chạy kênh đôi sẽ giúp đồ họa tích hợp có thêm băng thông.

Khi nâng cấp máy cũ, hãy tra danh sách CPU được hỗ trợ theo đúng phiên bản bo mạch và BIOS. Bộ nhớ đệm L3 giữ dữ liệu thường dùng gần các nhân xử lý, còn TDP là thông số cần đối chiếu khi chọn tản nhiệt.') AND image='/catalog/301-1.webp' AND gallery='/catalog/301-2.webp,/catalog/views/301-3.webp,/catalog/views/301-4.webp,/catalog/views/301-5.webp'
  THEN '## [4] Xuất hình ngay từ bo mạch
Đồ họa Radeon trong 5600GT giúp giảm một linh kiện cho máy học tập. Cắm màn hình vào cổng xuất hình của bo mạch và dùng RAM hai kênh để cấp băng thông cho GPU.

## [1] 6 nhân Zen 3, 12 luồng
Ở mức cơ bản 3,6 GHz, bộ xử lý có thể chia việc cho nhiều luồng khi giải nén hoặc xuất tệp. Xung boost đạt tới 4,6 GHz tùy tải và nhiệt độ.

## [5] 16 MB bộ đệm L3
Với 3 MB L2 và 16 MB L3, CPU có vùng lưu tạm ngay trên chip cho dữ liệu thường dùng. Bộ điều khiển hỗ trợ hai kênh DDR4-3200 trên socket AM4.' ELSE description END,
  specs = CASE WHEN specs = 'Socket: AM4;Kiến trúc: Zen 3;Số nhân: 6;Số luồng: 12;Xung cơ bản: 3,6 GHz;Boost tối đa: 4,6 GHz;Cache L3: 16 MB;Bộ nhớ: DDR4;TDP: 65 W;Đồ họa: Radeon tích hợp;Tiến trình: 7 nm;Cache L2: 3 MB;Kênh bộ nhớ: 2;PCI Express: 3.0;Tốc độ RAM tiêu chuẩn: DDR4-3200'
  THEN 'Socket: AM4;Kiến trúc: Zen 3;Số nhân: 6;Số luồng: 12;Xung cơ bản: 3,6 GHz;Boost tối đa: 4,6 GHz;Cache L3: 16 MB;Bộ nhớ: DDR4;TDP: 65 W;Đồ họa: Radeon tích hợp;Tiến trình: 7 nm;Cache L2: 3 MB;Kênh bộ nhớ: 2;PCI Express: 3.0;Tốc độ RAM tiêu chuẩn: DDR4-3200;Tập lệnh: x86-64;Nhân đồ họa: 7;Xung đồ họa: 1900 MHz' ELSE specs END
WHERE id = 301 AND sku = 'AK-301' AND name = 'AMD Ryzen 5 5600GT';

UPDATE products SET
  description = CASE WHEN description = ('Bộ nhớ đệm L3 96 MB giúp CPU giữ lại nhiều dữ liệu của trò chơi, giảm số lần phải truy cập RAM. Đây là lựa chọn nâng cấp đáng cân nhắc cho máy AM4 đang có sẵn card đồ họa.

Kiểm tra danh sách CPU được bo mạch hỗ trợ và chuẩn bị tản nhiệt phù hợp với mức TDP 105 W.

Khi nâng cấp máy cũ, hãy tra danh sách CPU được hỗ trợ theo đúng phiên bản bo mạch và BIOS. Bộ nhớ đệm L3 giữ dữ liệu thường dùng gần các nhân xử lý, còn TDP là thông số cần đối chiếu khi chọn tản nhiệt.') AND image='/catalog/302-1.webp' AND gallery='/catalog/views/302-2.webp,/catalog/views/302-3.webp,/catalog/views/302-4.webp,/catalog/views/302-5.webp'
  THEN '## [2] Bộ nhớ đệm cho thế giới mở
5700X3D dành 96 MB L3 cho những dữ liệu được truy cập lại khi nhân vật di chuyển. Mức cải thiện rõ nhất ở các trò chơi đang bị giới hạn bởi CPU.

## [3] 8 nhân Zen 3, 16 luồng
Ở mức cơ bản 3 GHz, bộ xử lý có thể chia việc cho nhiều luồng khi giải nén hoặc xuất tệp. Xung boost đạt tới 4,1 GHz tùy tải và nhiệt độ.

## [4] 96 MB bộ đệm L3
Với 4 MB L2 và 96 MB L3, CPU có vùng lưu tạm ngay trên chip cho dữ liệu thường dùng. Bộ điều khiển hỗ trợ hai kênh DDR4-3200 trên socket AM4.' ELSE description END,
  specs = CASE WHEN specs = 'Socket: AM4;Kiến trúc: Zen 3;Số nhân: 8;Số luồng: 16;Xung cơ bản: 3 GHz;Boost tối đa: 4,1 GHz;Cache L3: 96 MB;Bộ nhớ: DDR4;TDP: 105 W;Đồ họa: Cần card rời;Tiến trình: 7 nm;Cache L2: 4 MB;Kênh bộ nhớ: 2;PCI Express: 4.0;Tốc độ RAM tiêu chuẩn: DDR4-3200'
  THEN 'Socket: AM4;Kiến trúc: Zen 3;Số nhân: 8;Số luồng: 16;Xung cơ bản: 3 GHz;Boost tối đa: 4,1 GHz;Cache L3: 96 MB;Bộ nhớ: DDR4;TDP: 105 W;Đồ họa: Cần card rời;Tiến trình: 7 nm;Cache L2: 4 MB;Kênh bộ nhớ: 2;PCI Express: 4.0;Tốc độ RAM tiêu chuẩn: DDR4-3200;Tập lệnh: x86-64;Công nghệ bộ đệm: AMD 3D V-Cache;Nhiệt độ tối đa: 90 °C' ELSE specs END
WHERE id = 302 AND sku = 'AK-302' AND name = 'AMD Ryzen 7 5700X3D';

UPDATE products SET
  description = CASE WHEN description = ('AMD Ryzen 5 5500GT mang đến 6 nhân và 12 luồng cho máy tính dùng socket AM4. Xung cơ bản 3,6 GHz có thể tăng lên tới 4,4 GHz khi điều kiện nhiệt độ cho phép. Đồ họa tích hợp cho phép xuất hình qua cổng trên bo mạch chủ.

Khi nâng cấp máy cũ, hãy tra danh sách CPU được hỗ trợ theo đúng phiên bản bo mạch và BIOS. Bộ nhớ đệm L3 giữ dữ liệu thường dùng gần các nhân xử lý, còn TDP là thông số cần đối chiếu khi chọn tản nhiệt.') AND image='/catalog/401-1.webp' AND gallery='/catalog/401-2.webp,/catalog/401-3.webp,/catalog/views/401-4.webp,/catalog/views/401-5.webp'
  THEN '## [3] Một bộ máy gọn cho bàn học
Với 5500GT, bạn có thể chạy trình chiếu, họp trực tuyến và phát video ngay cả khi thùng máy chưa có card đồ họa. RAM hệ thống cũng cấp bộ nhớ cho Radeon.

## [4] 6 nhân Zen 3, 12 luồng
Ở mức cơ bản 3,6 GHz, bộ xử lý có thể chia việc cho nhiều luồng khi giải nén hoặc xuất tệp. Xung boost đạt tới 4,4 GHz tùy tải và nhiệt độ.

## [5] 16 MB L3 và bộ nhớ chia sẻ
5500GT có vùng L3 riêng cho CPU. Phần đồ họa tích hợp lấy một phần dung lượng từ RAM máy, nên dung lượng Windows hiển thị có thể thấp hơn tổng dung lượng đã lắp.' ELSE description END,
  specs = CASE WHEN specs = 'Số nhân: 6;Số luồng: 12;Xung cơ bản: 3,6 GHz;Boost tối đa: 4,4 GHz;Cache L3: 16 MB;TDP: 65 W;Đồ họa: Radeon tích hợp;Socket: AM4;Bộ nhớ: DDR4;Kiến trúc: Zen 3;Tiến trình: 7 nm;Cache L2: 3 MB;Kênh bộ nhớ: 2;PCI Express: 3.0;Tốc độ RAM tiêu chuẩn: DDR4-3200'
  THEN 'Số nhân: 6;Số luồng: 12;Xung cơ bản: 3,6 GHz;Boost tối đa: 4,4 GHz;Cache L3: 16 MB;TDP: 65 W;Đồ họa: Radeon tích hợp;Socket: AM4;Bộ nhớ: DDR4;Kiến trúc: Zen 3;Tiến trình: 7 nm;Cache L2: 3 MB;Kênh bộ nhớ: 2;PCI Express: 3.0;Tốc độ RAM tiêu chuẩn: DDR4-3200;Tập lệnh: x86-64;Nhân đồ họa: 7;Xung đồ họa: 1900 MHz' ELSE specs END
WHERE id = 401 AND sku = 'AK-401' AND name = 'AMD Ryzen 5 5500GT';

UPDATE products SET
  description = CASE WHEN description = ('AMD Ryzen 7 5700 mang đến 8 nhân và 16 luồng cho máy tính dùng socket AM4. Xung cơ bản 3,7 GHz có thể tăng lên tới 4,6 GHz khi điều kiện nhiệt độ cho phép. Bạn cần thêm card đồ họa rời để xuất hình ra màn hình.

Khi nâng cấp máy cũ, hãy tra danh sách CPU được hỗ trợ theo đúng phiên bản bo mạch và BIOS. Bộ nhớ đệm L3 giữ dữ liệu thường dùng gần các nhân xử lý, còn TDP là thông số cần đối chiếu khi chọn tản nhiệt.') AND image='/catalog/402-1.webp' AND gallery='/catalog/402-2.webp,/catalog/402-3.webp,/catalog/views/402-4.webp,/catalog/views/402-5.webp'
  THEN '## [4] Tám nhân trong mức TDP 65 W
Ryzen 7 5700 phù hợp khi cần biên dịch nhiều tệp song song trên bộ máy AM4 đang có sẵn card rời. Hãy nối màn hình trực tiếp vào card để nhận tín hiệu.

## [3] Xung 3,7–4,6 GHz
Tám nhân của bản 5700 chạy ở mức cơ bản 3,7 GHz. Khi mở ứng dụng chủ yếu dùng một luồng, xung của nhân hoạt động có thể tăng tới 4,6 GHz.

## [5] 16 MB bộ đệm L3
Với 4 MB L2 và 16 MB L3, CPU có vùng lưu tạm ngay trên chip cho dữ liệu thường dùng. Bộ điều khiển hỗ trợ hai kênh DDR4-3200 trên socket AM4.' ELSE description END,
  specs = CASE WHEN specs = 'Số nhân: 8;Số luồng: 16;Xung cơ bản: 3,7 GHz;Boost tối đa: 4,6 GHz;Cache L3: 16 MB;TDP: 65 W;Đồ họa: Cần card rời;Socket: AM4;Bộ nhớ: DDR4;Kiến trúc: Zen 3;Tiến trình: 7 nm;Cache L2: 4 MB;Kênh bộ nhớ: 2;PCI Express: 3.0;Tốc độ RAM tiêu chuẩn: DDR4-3200'
  THEN 'Số nhân: 8;Số luồng: 16;Xung cơ bản: 3,7 GHz;Boost tối đa: 4,6 GHz;Cache L3: 16 MB;TDP: 65 W;Đồ họa: Cần card rời;Socket: AM4;Bộ nhớ: DDR4;Kiến trúc: Zen 3;Tiến trình: 7 nm;Cache L2: 4 MB;Kênh bộ nhớ: 2;PCI Express: 3.0;Tốc độ RAM tiêu chuẩn: DDR4-3200;Tập lệnh: x86-64' ELSE specs END
WHERE id = 402 AND sku = 'AK-402' AND name = 'AMD Ryzen 7 5700';

UPDATE products SET
  description = CASE WHEN description = ('AMD Ryzen 5 5600X3D mang đến 6 nhân và 12 luồng cho máy tính dùng socket AM4. Xung cơ bản 3,3 GHz có thể tăng lên tới 4,4 GHz khi điều kiện nhiệt độ cho phép. Bạn cần thêm card đồ họa rời để xuất hình ra màn hình.

Khi nâng cấp máy cũ, hãy tra danh sách CPU được hỗ trợ theo đúng phiên bản bo mạch và BIOS. Bộ nhớ đệm L3 giữ dữ liệu thường dùng gần các nhân xử lý, còn TDP là thông số cần đối chiếu khi chọn tản nhiệt.') AND image='/catalog/403-1.webp' AND gallery='/catalog/403-2.webp,/catalog/403-3.webp,/catalog/views/403-4.webp,/catalog/views/403-5.webp'
  THEN '## [4] Sáu nhân với 3D V-Cache
5600X3D ưu tiên bộ nhớ đệm lớn cho các lượt truy xuất ngắn, lặp lại trong game. Cấu hình sáu nhân này đặc biệt đáng cân nhắc khi bạn muốn tận dụng lại RAM DDR4.

## [5] 6 nhân Zen 3, 12 luồng
Ở mức cơ bản 3,3 GHz, bộ xử lý có thể chia việc cho nhiều luồng khi giải nén hoặc xuất tệp. Xung boost đạt tới 4,4 GHz tùy tải và nhiệt độ.

## [2] 96 MB bộ đệm L3
Với 3 MB L2 và 96 MB L3, CPU có vùng lưu tạm ngay trên chip cho dữ liệu thường dùng. Bộ điều khiển hỗ trợ hai kênh DDR4-3200 trên socket AM4.' ELSE description END,
  specs = CASE WHEN specs = 'Số nhân: 6;Số luồng: 12;Xung cơ bản: 3,3 GHz;Boost tối đa: 4,4 GHz;Cache L3: 96 MB;TDP: 105 W;Đồ họa: Cần card rời;Socket: AM4;Bộ nhớ: DDR4;Kiến trúc: Zen 3;Tiến trình: 7 nm;Cache L2: 3 MB;Kênh bộ nhớ: 2;PCI Express: 4.0;Tốc độ RAM tiêu chuẩn: DDR4-3200'
  THEN 'Số nhân: 6;Số luồng: 12;Xung cơ bản: 3,3 GHz;Boost tối đa: 4,4 GHz;Cache L3: 96 MB;TDP: 105 W;Đồ họa: Cần card rời;Socket: AM4;Bộ nhớ: DDR4;Kiến trúc: Zen 3;Tiến trình: 7 nm;Cache L2: 3 MB;Kênh bộ nhớ: 2;PCI Express: 4.0;Tốc độ RAM tiêu chuẩn: DDR4-3200;Tập lệnh: x86-64;Công nghệ bộ đệm: AMD 3D V-Cache' ELSE specs END
WHERE id = 403 AND sku = 'AK-403' AND name = 'AMD Ryzen 5 5600X3D';

UPDATE products SET
  description = CASE WHEN description = ('AMD Ryzen 5 5500X3D mang đến 6 nhân và 12 luồng cho máy tính dùng socket AM4. Xung cơ bản 3 GHz có thể tăng lên tới 4 GHz khi điều kiện nhiệt độ cho phép. Bạn cần thêm card đồ họa rời để xuất hình ra màn hình.

Khi nâng cấp máy cũ, hãy tra danh sách CPU được hỗ trợ theo đúng phiên bản bo mạch và BIOS. Bộ nhớ đệm L3 giữ dữ liệu thường dùng gần các nhân xử lý, còn TDP là thông số cần đối chiếu khi chọn tản nhiệt.') AND image='/catalog/404-1.webp' AND gallery='/catalog/404-2.webp,/catalog/404-3.webp,/catalog/views/404-4.webp,/catalog/views/404-5.webp'
  THEN '## [1] Duy trì nền tảng DDR4
5500X3D đưa 96 MB L3 lên máy AM4 có sẵn. Trước khi đổi CPU, hãy đối chiếu chính xác tên 5500X3D trong danh sách hỗ trợ BIOS vì tên gần giống 5500GT.

## [5] 6 nhân Zen 3, 12 luồng
Ở mức cơ bản 3 GHz, bộ xử lý có thể chia việc cho nhiều luồng khi giải nén hoặc xuất tệp. Xung boost đạt tới 4 GHz tùy tải và nhiệt độ.

## [4] 96 MB L3 trên sáu nhân
Công nghệ 3D V-Cache tăng dung lượng đệm bằng cách xếp chồng lớp nhớ. Khi dữ liệu trò chơi còn trong L3, CPU có thể giảm số lần phải truy cập DDR4.' ELSE description END,
  specs = CASE WHEN specs = 'Số nhân: 6;Số luồng: 12;Xung cơ bản: 3 GHz;Boost tối đa: 4 GHz;Cache L3: 96 MB;TDP: 105 W;Đồ họa: Cần card rời;Socket: AM4;Bộ nhớ: DDR4;Kiến trúc: Zen 3;Tiến trình: 7 nm;Cache L2: 3 MB;Kênh bộ nhớ: 2;PCI Express: 4.0;Tốc độ RAM tiêu chuẩn: DDR4-3200'
  THEN 'Số nhân: 6;Số luồng: 12;Xung cơ bản: 3 GHz;Boost tối đa: 4 GHz;Cache L3: 96 MB;TDP: 105 W;Đồ họa: Cần card rời;Socket: AM4;Bộ nhớ: DDR4;Kiến trúc: Zen 3;Tiến trình: 7 nm;Cache L2: 3 MB;Kênh bộ nhớ: 2;PCI Express: 4.0;Tốc độ RAM tiêu chuẩn: DDR4-3200;Tập lệnh: x86-64;Công nghệ bộ đệm: AMD 3D V-Cache' ELSE specs END
WHERE id = 404 AND sku = 'AK-404' AND name = 'AMD Ryzen 5 5500X3D';

UPDATE products SET
  description = CASE WHEN description = ('Bộ nhớ GDDR7 16 GB dành không gian cho bộ vân bề mặt độ phân giải cao và cảnh 3D phức tạp. Ba quạt trải dọc thân card để đẩy khí qua cụm lá tản nhiệt.

Đo khoảng trống từ khe PCIe đến quạt mặt trước, đặc biệt khi thùng máy đã lắp két nước.

Kết cấu có độ chi tiết cao chiếm nhiều VRAM. Nếu trò chơi bị khựng khi chuyển cảnh, hãy thử giảm chất lượng kết cấu trước khi giảm độ phân giải. Khi lắp card, cần chừa khoảng trống cho dây cấp nguồn và quạt hút gió.') AND image='/catalog/303-1.webp' AND gallery='/catalog/303-2.webp,/catalog/303-3.webp,/catalog/views/303-4.webp,/catalog/views/303-5.webp'
  THEN '## [2] Ba quạt cho những phiên dựng dài
Cụm ba quạt trải dọc ASUS Prime đưa gió qua nhiều phần của khối tản. Với cảnh 3D có nhiều vật liệu, 16 GB VRAM dành chỗ cho cả kết cấu lẫn khung hình xem trước.

## [5] 16 GB GDDR7
GPU RTX 5060 Ti truy cập bộ nhớ qua bus 128 bit. Kết cấu, dữ liệu hình học và khung hình cùng chia sẻ dung lượng này khi bạn tăng chất lượng đồ họa.

## [4] PCIe 5.0
ASUS Prime GeForce RTX 5060 Ti 16GB OC hỗ trợ DirectX 12 Ultimate. Để lắp vào máy hiện có, hãy đối chiếu vị trí khe PCIe, số khe mặt sau và chỗ trống cho luồng gió trước quạt.' ELSE description END,
  specs = CASE WHEN specs = 'GPU: RTX 5060 Ti;Bộ nhớ: 16 GB;Loại RAM: GDDR7;Bus bộ nhớ: 128 bit;Nhân CUDA: 4608;Kết nối: PCIe 5.0;Quạt: 3;Màu: Đen;API đồ họa: DirectX 12 Ultimate;Xung nhịp GPU Boost: 2535 Mhz;Tốc độ bộ nhớ: 28 Gbps'
  THEN 'GPU: RTX 5060 Ti;Bộ nhớ: 16 GB;Loại RAM: GDDR7;Bus bộ nhớ: 128 bit;Nhân CUDA: 4608;Kết nối: PCIe 5.0;Quạt: 3;Màu: Đen;API đồ họa: DirectX 12 Ultimate;Xung nhịp GPU Boost: 2535 Mhz;Tốc độ bộ nhớ: 28 Gbps;PSU kiến nghị: 550w;Độ phân giải: Độ phân giải tối đa 7680 x 4320;Kích thước: 304 x 120 x 50mm' ELSE specs END
WHERE id = 303 AND sku = 'AK-303' AND name = 'ASUS Prime GeForce RTX 5060 Ti 16GB OC';

UPDATE products SET
  description = CASE WHEN description = ('Thiết kế hai quạt dành cho người cần card gọn mà vẫn muốn giữ dung lượng bộ nhớ 16 GB. Mặt sau có tấm che bảo vệ bảng mạch.

Khi chọn nguồn, hãy cộng cả mức tiêu thụ của CPU và các linh kiện khác vào công suất của card.

Kết cấu có độ chi tiết cao chiếm nhiều VRAM. Nếu trò chơi bị khựng khi chuyển cảnh, hãy thử giảm chất lượng kết cấu trước khi giảm độ phân giải. Khi lắp card, cần chừa khoảng trống cho dây cấp nguồn và quạt hút gió.') AND image='/catalog/304-1.webp' AND gallery='/catalog/304-2.webp,/catalog/views/304-3.webp,/catalog/views/304-4.webp,/catalog/views/304-5.webp'
  THEN '## [1] Hai quạt trên bản Ventus 2X
Bố cục hai quạt của MSI phù hợp khi cần cân đối chiều dài card với vị trí két nước trước thùng. Phiên bản OC Plus này vẫn có đủ 16 GB cho các lớp hiệu ứng video.

## [5] 16 GB cho các lớp hiệu ứng
Dữ liệu khung hình, lớp màu và kết cấu cùng nằm trong bộ nhớ GDDR7. Bản Ventus này có bus 128 bit và 4608 nhân CUDA để xử lý song song.

## [4] PCIe 5.0
MSI GeForce RTX 5060 Ti Ventus 2X OC Plus 16GB hỗ trợ DirectX 12 Ultimate. Để lắp vào máy hiện có, hãy đối chiếu vị trí khe PCIe, số khe mặt sau và chỗ trống cho luồng gió trước quạt.' ELSE description END,
  specs = CASE WHEN specs = 'GPU: RTX 5060 Ti;Bộ nhớ: 16 GB;Loại RAM: GDDR7;Bus bộ nhớ: 128 bit;Nhân CUDA: 4608;Quạt: 2;Công suất: 180 W;Màu: Đen;API đồ họa: DirectX 12 Ultimate;Xung nhịp GPU Boost: 2602 Mhz'
  THEN 'GPU: RTX 5060 Ti;Bộ nhớ: 16 GB;Loại RAM: GDDR7;Bus bộ nhớ: 128 bit;Nhân CUDA: 4608;Quạt: 2;Công suất: 180 W;Màu: Đen;API đồ họa: DirectX 12 Ultimate;Xung nhịp GPU Boost: 2602 Mhz;Kết nối: PCIe 5.0' ELSE specs END
WHERE id = 304 AND sku = 'AK-304' AND name = 'MSI GeForce RTX 5060 Ti Ventus 2X OC Plus 16GB';

UPDATE products SET
  description = CASE WHEN description = ('ASUS TUF Gaming GeForce RTX 5090 OC 32GB dùng GPU RTX 5090 với 32 GB bộ nhớ GDDR7 trên bus 512 bit. Dung lượng bộ nhớ này được dùng để lưu kết cấu và khung hình trong lúc chơi game hoặc dựng cảnh 3D.

Kết cấu có độ chi tiết cao chiếm nhiều VRAM. Nếu trò chơi bị khựng khi chuyển cảnh, hãy thử giảm chất lượng kết cấu trước khi giảm độ phân giải. Khi lắp card, cần chừa khoảng trống cho dây cấp nguồn và quạt hút gió.') AND image='/catalog/405-1.webp' AND gallery='/catalog/405-2.webp,/catalog/views/405-3.webp,/catalog/views/405-4.webp,/catalog/views/405-5.webp'
  THEN '## [3] Không gian cho cảnh 3D lớn
RTX 5090 bản TUF có thể giữ nhiều dữ liệu hình học và kết cấu trong 32 GB bộ nhớ cục bộ. Hãy chừa khoảng trống cho cả cụm quạt và dây cấp nguồn ở cạnh card.

## [4] 32 GB GDDR7
GPU RTX 5090 truy cập bộ nhớ qua bus 512 bit. Kết cấu, dữ liệu hình học và khung hình cùng chia sẻ dung lượng này khi bạn tăng chất lượng đồ họa.

## [5] PCIe 5.0
ASUS TUF Gaming GeForce RTX 5090 OC 32GB hỗ trợ DirectX 12 Ultimate. Để lắp vào máy hiện có, hãy đối chiếu vị trí khe PCIe, số khe mặt sau và chỗ trống cho luồng gió trước quạt.' ELSE description END,
  specs = CASE WHEN specs = 'GPU: RTX 5090;Bộ nhớ: 32 GB;Loại RAM: GDDR7;Bus bộ nhớ: 512 bit;Nhân CUDA hoặc bộ xử lý luồng: 21760 CUDA;Kết nối: PCIe 5.0;Dòng sản phẩm: TUF Gaming OC;API đồ họa: DirectX 12 Ultimate;Tốc độ bộ nhớ: 28 Gbps;OpenGL: OpenGL 4.6'
  THEN 'GPU: RTX 5090;Bộ nhớ: 32 GB;Loại RAM: GDDR7;Bus bộ nhớ: 512 bit;Nhân CUDA hoặc bộ xử lý luồng: 21760 CUDA;Kết nối: PCIe 5.0;Dòng sản phẩm: TUF Gaming OC;API đồ họa: DirectX 12 Ultimate;Tốc độ bộ nhớ: 28 Gbps;OpenGL: OpenGL 4.6;PSU kiến nghị: 1000W;Độ phân giải: Độ phân giải tối đa 7680 x 4320;Kích thước: 348 x 146 x 72 mm 13.7 x 5.7 x 2.8 inch' ELSE specs END
WHERE id = 405 AND sku = 'AK-405' AND name = 'ASUS TUF Gaming GeForce RTX 5090 OC 32GB';

UPDATE products SET
  description = CASE WHEN description = ('Gigabyte Radeon RX 9060 XT Gaming OC 8GB dùng GPU RX 9060 XT với 8 GB bộ nhớ GDDR6 trên bus 128 bit. Dung lượng bộ nhớ này được dùng để lưu kết cấu và khung hình trong lúc chơi game hoặc dựng cảnh 3D.

Kết cấu có độ chi tiết cao chiếm nhiều VRAM. Nếu trò chơi bị khựng khi chuyển cảnh, hãy thử giảm chất lượng kết cấu trước khi giảm độ phân giải. Khi lắp card, cần chừa khoảng trống cho dây cấp nguồn và quạt hút gió.') AND image='/catalog/406-1.webp' AND gallery='/catalog/406-2.webp,/catalog/406-3.webp,/catalog/views/406-4.webp,/catalog/views/406-5.webp'
  THEN '## [5] Radeon cho màn hình Full HD
Bản Gaming OC 8 GB phù hợp để tinh chỉnh từng trò chơi ở 1080p. Khi bật gói kết cấu độ phân giải cao, đồng hồ VRAM trong game giúp nhận biết lúc cần hạ một mức.

## [1] 8 GB GDDR6
GPU RX 9060 XT truy cập bộ nhớ qua bus 128 bit. Kết cấu, dữ liệu hình học và khung hình cùng chia sẻ dung lượng này khi bạn tăng chất lượng đồ họa.

## [4] PCIe 5.0
Gigabyte Radeon RX 9060 XT Gaming OC 8GB hỗ trợ DirectX 12 Ultimate. Để lắp vào máy hiện có, hãy đối chiếu vị trí khe PCIe, số khe mặt sau và chỗ trống cho luồng gió trước quạt.' ELSE description END,
  specs = CASE WHEN specs = 'GPU: RX 9060 XT;Bộ nhớ: 8 GB;Loại RAM: GDDR6;Bus bộ nhớ: 128 bit;Nhân CUDA hoặc bộ xử lý luồng: 2048 bộ xử lý luồng;Kết nối: PCIe 5.0;Dòng sản phẩm: Gaming OC;API đồ họa: DirectX 12 Ultimate;Xung nhịp GPU Boost: 3320 Mhz;OpenGL: OpenGL 4.6'
  THEN 'GPU: RX 9060 XT;Bộ nhớ: 8 GB;Loại RAM: GDDR6;Bus bộ nhớ: 128 bit;Nhân CUDA hoặc bộ xử lý luồng: 2048 bộ xử lý luồng;Kết nối: PCIe 5.0;Dòng sản phẩm: Gaming OC;API đồ họa: DirectX 12 Ultimate;Xung nhịp GPU Boost: 3320 Mhz;OpenGL: OpenGL 4.6' ELSE specs END
WHERE id = 406 AND sku = 'AK-406' AND name = 'Gigabyte Radeon RX 9060 XT Gaming OC 8GB';

UPDATE products SET
  description = CASE WHEN description = ('Gigabyte GeForce RTX 3050 Windforce OC 6GB dùng GPU RTX 3050 với 6 GB bộ nhớ GDDR6 trên bus 96 bit. Dung lượng bộ nhớ này được dùng để lưu kết cấu và khung hình trong lúc chơi game hoặc dựng cảnh 3D.

Kết cấu có độ chi tiết cao chiếm nhiều VRAM. Nếu trò chơi bị khựng khi chuyển cảnh, hãy thử giảm chất lượng kết cấu trước khi giảm độ phân giải. Khi lắp card, cần chừa khoảng trống cho dây cấp nguồn và quạt hút gió.') AND image='/catalog/407-1.webp' AND gallery='/catalog/407-2.webp,/catalog/407-3.webp,/catalog/views/407-4.webp,/catalog/views/407-5.webp'
  THEN '## [2] Nâng cấp đồ họa cho máy phổ thông
RTX 3050 Windforce 6 GB bổ sung bộ nhớ đồ họa riêng cho máy trước đây chỉ dùng GPU tích hợp. Ở trò chơi nhẹ, có thể ưu tiên tốc độ khung hình thay vì đẩy chất lượng bóng đổ lên cao.

## [3] 6 GB GDDR6
GPU RTX 3050 truy cập bộ nhớ qua bus 96 bit. Kết cấu, dữ liệu hình học và khung hình cùng chia sẻ dung lượng này khi bạn tăng chất lượng đồ họa.

## [5] PCIe 4.0
Gigabyte GeForce RTX 3050 Windforce OC 6GB hỗ trợ DirectX 12 Ultimate. Để lắp vào máy hiện có, hãy đối chiếu vị trí khe PCIe, số khe mặt sau và chỗ trống cho luồng gió trước quạt.' ELSE description END,
  specs = CASE WHEN specs = 'GPU: RTX 3050;Bộ nhớ: 6 GB;Loại RAM: GDDR6;Bus bộ nhớ: 96 bit;Nhân CUDA hoặc bộ xử lý luồng: 2304 CUDA;Kết nối: PCIe 4.0;Dòng sản phẩm: Windforce OC;API đồ họa: DirectX 12 Ultimate;Xung nhịp GPU Boost: 1477 Mhz;OpenGL: 4.6'
  THEN 'GPU: RTX 3050;Bộ nhớ: 6 GB;Loại RAM: GDDR6;Bus bộ nhớ: 96 bit;Nhân CUDA hoặc bộ xử lý luồng: 2304 CUDA;Kết nối: PCIe 4.0;Dòng sản phẩm: Windforce OC;API đồ họa: DirectX 12 Ultimate;Xung nhịp GPU Boost: 1477 Mhz;OpenGL: 4.6' ELSE specs END
WHERE id = 407 AND sku = 'AK-407' AND name = 'Gigabyte GeForce RTX 3050 Windforce OC 6GB';

UPDATE products SET
  description = CASE WHEN description = ('ASUS Prime GeForce RTX 4060 Ti OC 8GB dùng GPU RTX 4060 Ti với 8 GB bộ nhớ GDDR6 trên bus 128 bit. Dung lượng bộ nhớ này được dùng để lưu kết cấu và khung hình trong lúc chơi game hoặc dựng cảnh 3D.

Kết cấu có độ chi tiết cao chiếm nhiều VRAM. Nếu trò chơi bị khựng khi chuyển cảnh, hãy thử giảm chất lượng kết cấu trước khi giảm độ phân giải. Khi lắp card, cần chừa khoảng trống cho dây cấp nguồn và quạt hút gió.') AND image='/catalog/408-1.webp' AND gallery='/catalog/408-2.webp,/catalog/408-3.webp,/catalog/views/408-4.webp,/catalog/views/408-5.webp'
  THEN '## [4] Xem trước hiệu ứng trên dòng Prime
Với phần mềm hỗ trợ CUDA, RTX 4060 Ti có thể nhận phần xử lý hiệu ứng từ CPU. Khi dựng nhiều lớp video, giảm độ phân giải xem trước giúp tiết kiệm vùng nhớ trên bản 8 GB.

## [5] 8 GB GDDR6
GPU RTX 4060 Ti truy cập bộ nhớ qua bus 128 bit. Kết cấu, dữ liệu hình học và khung hình cùng chia sẻ dung lượng này khi bạn tăng chất lượng đồ họa.

## [3] PCIe 4.0
ASUS Prime GeForce RTX 4060 Ti OC 8GB hỗ trợ DirectX 12 Ultimate. Để lắp vào máy hiện có, hãy đối chiếu vị trí khe PCIe, số khe mặt sau và chỗ trống cho luồng gió trước quạt.' ELSE description END,
  specs = CASE WHEN specs = 'GPU: RTX 4060 Ti;Bộ nhớ: 8 GB;Loại RAM: GDDR6;Bus bộ nhớ: 128 bit;Nhân CUDA hoặc bộ xử lý luồng: 4352 CUDA;Kết nối: PCIe 4.0;Dòng sản phẩm: Prime OC;API đồ họa: DirectX 12 Ultimate;Xung nhịp GPU Boost: 2535 Mhz;Tốc độ bộ nhớ: 18 Gbps;OpenGL: OpenGL®4.6'
  THEN 'GPU: RTX 4060 Ti;Bộ nhớ: 8 GB;Loại RAM: GDDR6;Bus bộ nhớ: 128 bit;Nhân CUDA hoặc bộ xử lý luồng: 4352 CUDA;Kết nối: PCIe 4.0;Dòng sản phẩm: Prime OC;API đồ họa: DirectX 12 Ultimate;Xung nhịp GPU Boost: 2535 Mhz;Tốc độ bộ nhớ: 18 Gbps;OpenGL: OpenGL®4.6;PSU kiến nghị: 650W;Độ phân giải: Độ phân giải tối đa 7680 x 4320;Kích thước: 269 x 120 x 50 mm 10.59 x 4.72 x 1.97 inch' ELSE specs END
WHERE id = 408 AND sku = 'AK-408' AND name = 'ASUS Prime GeForce RTX 4060 Ti OC 8GB';

UPDATE products SET
  description = CASE WHEN description = ('Gigabyte GeForce RTX 3060 Windforce OC V2 12GB dùng GPU RTX 3060 với 12 GB bộ nhớ GDDR6 trên bus 192 bit. Dung lượng bộ nhớ này được dùng để lưu kết cấu và khung hình trong lúc chơi game hoặc dựng cảnh 3D.

Kết cấu có độ chi tiết cao chiếm nhiều VRAM. Nếu trò chơi bị khựng khi chuyển cảnh, hãy thử giảm chất lượng kết cấu trước khi giảm độ phân giải. Khi lắp card, cần chừa khoảng trống cho dây cấp nguồn và quạt hút gió.') AND image='/catalog/409-1.webp' AND gallery='/catalog/409-2.webp,/catalog/409-3.webp,/catalog/views/409-4.webp,/catalog/views/409-5.webp'
  THEN '## [2] Giữ nhiều vật liệu trong VRAM
12 GB trên RTX 3060 Windforce V2 hữu ích khi chuyển giữa các góc nhìn của cùng một mô hình. Tệp kết cấu có thể nằm sẵn trong bộ nhớ card thay vì phải tải lại liên tục.

## [3] 12 GB GDDR6
GPU RTX 3060 truy cập bộ nhớ qua bus 192 bit. Kết cấu, dữ liệu hình học và khung hình cùng chia sẻ dung lượng này khi bạn tăng chất lượng đồ họa.

## [5] PCIe 4.0
Gigabyte GeForce RTX 3060 Windforce OC V2 12GB hỗ trợ DirectX 12 Ultimate. Để lắp vào máy hiện có, hãy đối chiếu vị trí khe PCIe, số khe mặt sau và chỗ trống cho luồng gió trước quạt.' ELSE description END,
  specs = CASE WHEN specs = 'GPU: RTX 3060;Bộ nhớ: 12 GB;Loại RAM: GDDR6;Bus bộ nhớ: 192 bit;Nhân CUDA hoặc bộ xử lý luồng: 3584 CUDA;Kết nối: PCIe 4.0;Dòng sản phẩm: Windforce OC V2;API đồ họa: DirectX 12 Ultimate;Xung nhịp GPU Boost: 1792 Mhz;OpenGL: 4‎.6'
  THEN 'GPU: RTX 3060;Bộ nhớ: 12 GB;Loại RAM: GDDR6;Bus bộ nhớ: 192 bit;Nhân CUDA hoặc bộ xử lý luồng: 3584 CUDA;Kết nối: PCIe 4.0;Dòng sản phẩm: Windforce OC V2;API đồ họa: DirectX 12 Ultimate;Xung nhịp GPU Boost: 1792 Mhz;OpenGL: 4‎.6;Kích thước: L=198 W=121 H=39 mm' ELSE specs END
WHERE id = 409 AND sku = 'AK-409' AND name = 'Gigabyte GeForce RTX 3060 Windforce OC V2 12GB';

UPDATE products SET
  description = CASE WHEN description = ('MSI GeForce RTX 5050 Gaming OC 8GB dùng GPU RTX 5050 với 8 GB bộ nhớ GDDR6 trên bus 128 bit. Dung lượng bộ nhớ này được dùng để lưu kết cấu và khung hình trong lúc chơi game hoặc dựng cảnh 3D.

Kết cấu có độ chi tiết cao chiếm nhiều VRAM. Nếu trò chơi bị khựng khi chuyển cảnh, hãy thử giảm chất lượng kết cấu trước khi giảm độ phân giải. Khi lắp card, cần chừa khoảng trống cho dây cấp nguồn và quạt hút gió.') AND image='/catalog/410-1.webp' AND gallery='/catalog/410-2.webp,/catalog/410-3.webp,/catalog/views/410-4.webp,/catalog/views/410-5.webp'
  THEN '## [2] Dàn máy chơi game dùng GDDR6
RTX 5050 Gaming OC kết hợp hai quạt với bộ nhớ riêng 8 GB. Khi phát trực tiếp, bạn có thể chọn bộ mã hóa phần cứng trong phần mềm ghi hình để giảm phần việc cho CPU.

## [4] 8 GB GDDR6
GPU RTX 5050 truy cập bộ nhớ qua bus 128 bit. Kết cấu, dữ liệu hình học và khung hình cùng chia sẻ dung lượng này khi bạn tăng chất lượng đồ họa.

## [5] PCIe 5.0
MSI GeForce RTX 5050 Gaming OC 8GB hỗ trợ DirectX 12 Ultimate. Để lắp vào máy hiện có, hãy đối chiếu vị trí khe PCIe, số khe mặt sau và chỗ trống cho luồng gió trước quạt.' ELSE description END,
  specs = CASE WHEN specs = 'GPU: RTX 5050;Bộ nhớ: 8 GB;Loại RAM: GDDR6;Bus bộ nhớ: 128 bit;Nhân CUDA hoặc bộ xử lý luồng: 2560 CUDA;Kết nối: PCIe 5.0;Dòng sản phẩm: Gaming OC;API đồ họa: DirectX 12 Ultimate;Công nghệ: NVIDIA Blackwell'
  THEN 'GPU: RTX 5050;Bộ nhớ: 8 GB;Loại RAM: GDDR6;Bus bộ nhớ: 128 bit;Nhân CUDA hoặc bộ xử lý luồng: 2560 CUDA;Kết nối: PCIe 5.0;Dòng sản phẩm: Gaming OC;API đồ họa: DirectX 12 Ultimate;Công nghệ: NVIDIA Blackwell;Công suất card: 130 W;Nguồn đề nghị: 550 W;Khối lượng: 497 g' ELSE specs END
WHERE id = 410 AND sku = 'AK-410' AND name = 'MSI GeForce RTX 5050 Gaming OC 8GB';

UPDATE products SET
  description = CASE WHEN description = ('Bo mạch Micro ATX có Wi-Fi tích hợp, thuận tiện khi góc làm việc xa bộ phát mạng. Hai khe M.2 cho phép tách ổ hệ điều hành và ổ dữ liệu.

Bạn có thể bắt đầu với hai thanh DDR4 và dành hai khe còn lại để mở rộng sau này.

Socket quyết định dòng CPU có thể lắp, còn chuẩn bộ nhớ quyết định loại thanh RAM. Nếu dự định bổ sung ổ SSD, hãy kiểm tra số khe M.2 còn trống sau khi lắp card đồ họa và tản nhiệt.') AND image='/catalog/305-1.webp' AND gallery='/catalog/305-2.webp,/catalog/views/305-3.webp,/catalog/views/305-4.webp,/catalog/views/305-5.webp'
  THEN '## [3] Kết nối mạng ở góc bàn nhỏ
B550M PRO-VDH WIFI tích hợp kết nối không dây nên bạn vẫn có thể dành khe mở rộng cho thiết bị khác. Bốn khe RAM giúp bố trí một cặp thanh trước và bổ sung sau.

## [2] Chipset B550 và socket AM4
Bo mạch dùng RAM DDR4 với 4 khe DIMM. Đây là hai thông số cần đối chiếu nếu muốn chuyển CPU và bộ nhớ từ hệ thống cũ sang.

## [5] 2 khe M.2
Trên bo Micro ATX, ổ M.2 nằm song song với bề mặt bo mạch. Cách lắp này giúp giảm dây nguồn và cáp dữ liệu khi bố trí thêm ổ bên cạnh card đồ họa.' ELSE description END,
  specs = CASE WHEN specs = 'Socket: AM4;Chipset: B550;Kích thước: Micro ATX;Bộ nhớ: DDR4;Khe RAM: 4;Khe M.2: 2;Mạng không dây: Wi-Fi;Màu: Đen;Kiểu bộ nhớ: DIMM máy bàn;Số khe M.2: 2 khe;Khe RAM tối đa: 4 khe'
  THEN 'Socket: AM4;Chipset: B550;Kích thước: Micro ATX;Bộ nhớ: DDR4;Khe RAM: 4;Khe M.2: 2;Mạng không dây: Wi-Fi;Màu: Đen;Kiểu bộ nhớ: DIMM máy bàn;Kênh bộ nhớ: Kênh đôi;Nguồn chính: ATX 24 chân;Khe mở rộng đồ họa: PCIe x16' ELSE specs END
WHERE id = 305 AND sku = 'AK-305' AND name = 'MSI B550M PRO-VDH WIFI';

UPDATE products SET
  description = CASE WHEN description = ('Bốn khe RAM và hai vị trí gắn SSD M.2 nằm trên một bo mạch nhỏ gọn. Cấu hình này phù hợp cho máy bàn Ryzen vừa dùng học tập vừa xử lý ảnh.

Đối chiếu đời Ryzen với phiên bản BIOS. Để dùng cổng hình trên bo mạch, CPU phải có đồ họa tích hợp.

Socket quyết định dòng CPU có thể lắp, còn chuẩn bộ nhớ quyết định loại thanh RAM. Nếu dự định bổ sung ổ SSD, hãy kiểm tra số khe M.2 còn trống sau khi lắp card đồ họa và tản nhiệt.') AND image='/catalog/306-1.webp' AND gallery='/catalog/306-2.webp,/catalog/306-3.webp,/catalog/views/306-4.webp,/catalog/views/306-5.webp'
  THEN '## [4] Dựng máy mATX với hai ổ M.2
Prime B550M-A cho phép tách hệ điều hành và thư viện dự án lên hai ổ. Lắp ổ chính trước card đồ họa để việc tiếp cận vít cố định dễ dàng hơn.

## [3] Bốn khe cho DDR4
Một bộ hai thanh 8 GB sẽ dùng hai trong bốn khe trên Prime B550M-A. Hai khe còn lại có thể dùng khi nhu cầu bộ nhớ tăng, tùy khả năng ghép bộ của CPU.

## [5] Tách ổ khởi động và ổ dự án
Hai khe M.2 giúp đặt tệp tạm của phần mềm biên tập trên một ổ khác với hệ điều hành. Tốc độ từng khe còn phụ thuộc đường PCIe nối tới CPU hoặc chipset.' ELSE description END,
  specs = CASE WHEN specs = 'Socket: AM4;Chipset: B550;Kích thước: Micro ATX;Bộ nhớ: DDR4;Khe RAM: 4;Khe M.2: 2;Dòng CPU: AMD Ryzen;Màu: Đen;Kiểu bộ nhớ: DIMM máy bàn;Số khe M.2: 2 khe;Khe RAM tối đa: 4 khe'
  THEN 'Socket: AM4;Chipset: B550;Kích thước: Micro ATX;Bộ nhớ: DDR4;Khe RAM: 4;Khe M.2: 2;Dòng CPU: AMD Ryzen;Màu: Đen;Kiểu bộ nhớ: DIMM máy bàn;Kênh bộ nhớ: Kênh đôi;Nguồn chính: ATX 24 chân;Khe mở rộng đồ họa: PCIe x16' ELSE specs END
WHERE id = 306 AND sku = 'AK-306' AND name = 'ASUS Prime B550M-A';

UPDATE products SET
  description = CASE WHEN description = ('Gigabyte B550M Aorus Elite AX kết hợp chipset B550 với socket AM4 và khe RAM DDR4. Khi lắp máy, hãy chọn thùng hỗ trợ chuẩn Micro ATX và kiểm tra phiên bản BIOS cần cho CPU dự định dùng.

Socket quyết định dòng CPU có thể lắp, còn chuẩn bộ nhớ quyết định loại thanh RAM. Nếu dự định bổ sung ổ SSD, hãy kiểm tra số khe M.2 còn trống sau khi lắp card đồ họa và tản nhiệt.') AND image='/catalog/411-1.webp' AND gallery='/catalog/411-2.webp,/catalog/411-3.webp,/catalog/views/411-4.webp,/catalog/views/411-5.webp'
  THEN '## [3] Bố trí gọn cả mạng lẫn lưu trữ
B550M Aorus Elite AX phù hợp cho máy Ryzen đặt xa ổ mạng. Tận dụng khe M.2 trên bo để giảm số dây SATA chạy qua khoảng trống trước quạt hút.

## [4] Ghép Ryzen trên socket AM4
B550M Aorus Elite AX dùng bốn khe DIMM DDR4. Nếu chuyển RAM từ máy cũ sang, hãy kiểm tra đó là thanh máy bàn và xem tốc độ bộ nhớ mà CPU hỗ trợ.

## [5] Hai vị trí gắn SSD
Trên bo Micro ATX của Gigabyte, bạn có thể dùng một khe cho ổ chính rồi bổ sung ổ dữ liệu vào khe thứ hai mà không cần thêm khay 2,5 inch.' ELSE description END,
  specs = CASE WHEN specs = 'Socket: AM4;Chipset: B550;Bộ nhớ: DDR4;Kích thước: Micro ATX;Khe RAM: 4;Khe M.2: 2;Nền tảng: AMD Ryzen;Kiểu bộ nhớ: DIMM máy bàn;Số khe M.2: 2 khe;Khe RAM tối đa: 4 khe'
  THEN 'Socket: AM4;Chipset: B550;Bộ nhớ: DDR4;Kích thước: Micro ATX;Khe RAM: 4;Khe M.2: 2;Nền tảng: AMD Ryzen;Kiểu bộ nhớ: DIMM máy bàn;Kênh bộ nhớ: Kênh đôi;Nguồn chính: ATX 24 chân;Khe mở rộng đồ họa: PCIe x16' ELSE specs END
WHERE id = 411 AND sku = 'AK-411' AND name = 'Gigabyte B550M Aorus Elite AX';

UPDATE products SET
  description = CASE WHEN description = ('MSI A520M-A PRO kết hợp chipset A520 với socket AM4 và khe RAM DDR4. Khi lắp máy, hãy chọn thùng hỗ trợ chuẩn Micro ATX và kiểm tra phiên bản BIOS cần cho CPU dự định dùng.

Socket quyết định dòng CPU có thể lắp, còn chuẩn bộ nhớ quyết định loại thanh RAM. Nếu dự định bổ sung ổ SSD, hãy kiểm tra số khe M.2 còn trống sau khi lắp card đồ họa và tản nhiệt.') AND image='/catalog/412-1.webp' AND gallery='/catalog/412-2.webp,/catalog/412-3.webp,/catalog/views/412-4.webp,/catalog/views/412-5.webp'
  THEN '## [2] Hai khe nhớ cho máy văn phòng
A520M-A PRO có hai khe DIMM. Nếu dự kiến dùng 16 GB lâu dài, một cặp 8 GB giúp chạy hai kênh ngay từ đầu mà không cần chờ lần nâng cấp tiếp theo.

## [5] Chipset A520 và socket AM4
Bo mạch dùng RAM DDR4 với 2 khe DIMM. Đây là hai thông số cần đối chiếu nếu muốn chuyển CPU và bộ nhớ từ hệ thống cũ sang.

## [4] Một khe M.2 duy nhất
Nếu cần lưu nhiều ứng dụng, nên cân nhắc dung lượng ổ chính ngay từ đầu. Nâng cấp khe M.2 này về sau sẽ cần di chuyển dữ liệu khỏi ổ cũ.' ELSE description END,
  specs = CASE WHEN specs = 'Socket: AM4;Chipset: A520;Bộ nhớ: DDR4;Kích thước: Micro ATX;Khe RAM: 2;Khe M.2: 1;Nền tảng: AMD Ryzen;Kiểu bộ nhớ: DIMM máy bàn;Số khe M.2: 1 khe;Khe RAM tối đa: 2 khe'
  THEN 'Socket: AM4;Chipset: A520;Bộ nhớ: DDR4;Kích thước: Micro ATX;Khe RAM: 2;Khe M.2: 1;Nền tảng: AMD Ryzen;Kiểu bộ nhớ: DIMM máy bàn;Kênh bộ nhớ: Kênh đôi;Nguồn chính: ATX 24 chân;Khe mở rộng đồ họa: PCIe x16' ELSE specs END
WHERE id = 412 AND sku = 'AK-412' AND name = 'MSI A520M-A PRO';

UPDATE products SET
  description = CASE WHEN description = ('MSI MPG B550 Gaming Plus kết hợp chipset B550 với socket AM4 và khe RAM DDR4. Khi lắp máy, hãy chọn thùng hỗ trợ chuẩn ATX và kiểm tra phiên bản BIOS cần cho CPU dự định dùng.

Socket quyết định dòng CPU có thể lắp, còn chuẩn bộ nhớ quyết định loại thanh RAM. Nếu dự định bổ sung ổ SSD, hãy kiểm tra số khe M.2 còn trống sau khi lắp card đồ họa và tản nhiệt.') AND image='/catalog/413-1.webp' AND gallery='/catalog/413-2.webp,/catalog/413-3.webp,/catalog/views/413-4.webp,/catalog/views/413-5.webp'
  THEN '## [3] Khoảng trống cho card mở rộng
MPG B550 Gaming Plus có bố cục ATX cho thùng máy lớn. Khi gắn thêm card thu hình, hãy tính cả số vị trí phía dưới bị bộ tản của GPU che khuất.

## [2] B550 trên khung ATX
Khoảng cách từ cụm chân cắm dưới cùng tới CPU dài hơn trên bo mATX. Hãy chọn thùng có đủ chân đỡ ATX để tránh bỏ trống vùng mép bo gần khe RAM.

## [4] 2 khe M.2
Trên bo ATX, ổ M.2 nằm song song với bề mặt bo mạch. Cách lắp này giúp giảm dây nguồn và cáp dữ liệu khi bố trí thêm ổ bên cạnh card đồ họa.' ELSE description END,
  specs = CASE WHEN specs = 'Socket: AM4;Chipset: B550;Bộ nhớ: DDR4;Kích thước: ATX;Khe RAM: 4;Khe M.2: 2;Nền tảng: AMD Ryzen;Kiểu bộ nhớ: DIMM máy bàn;Số khe M.2: 2 khe;Khe RAM tối đa: 4 khe'
  THEN 'Socket: AM4;Chipset: B550;Bộ nhớ: DDR4;Kích thước: ATX;Khe RAM: 4;Khe M.2: 2;Nền tảng: AMD Ryzen;Kiểu bộ nhớ: DIMM máy bàn;Kênh bộ nhớ: Kênh đôi;Nguồn chính: ATX 24 chân;Khe mở rộng đồ họa: PCIe x16' ELSE specs END
WHERE id = 413 AND sku = 'AK-413' AND name = 'MSI MPG B550 Gaming Plus';

UPDATE products SET
  description = CASE WHEN description = ('MSI B550M PRO-VDH kết hợp chipset B550 với socket AM4 và khe RAM DDR4. Khi lắp máy, hãy chọn thùng hỗ trợ chuẩn Micro ATX và kiểm tra phiên bản BIOS cần cho CPU dự định dùng.

Socket quyết định dòng CPU có thể lắp, còn chuẩn bộ nhớ quyết định loại thanh RAM. Nếu dự định bổ sung ổ SSD, hãy kiểm tra số khe M.2 còn trống sau khi lắp card đồ họa và tản nhiệt.') AND image='/catalog/414-1.webp' AND gallery='/catalog/414-2.webp,/catalog/414-3.webp,/catalog/views/414-4.webp,/catalog/views/414-5.webp'
  THEN '## [3] Ghép máy AM4 với kết nối có dây
B550M PRO-VDH dành cho góc máy có sẵn đường mạng Ethernet. Bản này khác bản WIFI cùng tên, một điểm quan trọng khi chọn linh kiện cho phòng làm việc.

## [5] Kết hợp Ryzen và DDR4
B550M PRO-VDH có bốn khe bộ nhớ bên cạnh socket AM4. Khi lắp tản khí bản rộng, nên kiểm tra khoảng cách từ quạt tới thanh RAM gần nhất.

## [4] Bổ sung ổ thứ hai
Có thể giữ nguyên ổ đang chạy Windows và đặt thư viện trò chơi trên ổ M.2 còn lại. Kiểm tra vị trí khe trước khi cố định card màn hình.' ELSE description END,
  specs = CASE WHEN specs = 'Socket: AM4;Chipset: B550;Bộ nhớ: DDR4;Kích thước: Micro ATX;Khe RAM: 4;Khe M.2: 2;Nền tảng: AMD Ryzen;Kiểu bộ nhớ: DIMM máy bàn;Số khe M.2: 2 khe;Khe RAM tối đa: 4 khe'
  THEN 'Socket: AM4;Chipset: B550;Bộ nhớ: DDR4;Kích thước: Micro ATX;Khe RAM: 4;Khe M.2: 2;Nền tảng: AMD Ryzen;Kiểu bộ nhớ: DIMM máy bàn;Kênh bộ nhớ: Kênh đôi;Nguồn chính: ATX 24 chân;Khe mở rộng đồ họa: PCIe x16' ELSE specs END
WHERE id = 414 AND sku = 'AK-414' AND name = 'MSI B550M PRO-VDH';

UPDATE products SET
  description = CASE WHEN description = ('MSI B650M Gaming WiFi kết hợp chipset B650 với socket AM5 và khe RAM DDR5. Khi lắp máy, hãy chọn thùng hỗ trợ chuẩn Micro ATX và kiểm tra phiên bản BIOS cần cho CPU dự định dùng.

Socket quyết định dòng CPU có thể lắp, còn chuẩn bộ nhớ quyết định loại thanh RAM. Nếu dự định bổ sung ổ SSD, hãy kiểm tra số khe M.2 còn trống sau khi lắp card đồ họa và tản nhiệt.') AND image='/catalog/415-1.webp' AND gallery='/catalog/415-2.webp,/catalog/415-3.webp,/catalog/views/415-4.webp,/catalog/views/415-5.webp'
  THEN '## [2] Bắt đầu với AM5 và một cặp DDR5
B650M Gaming WiFi có hai khe RAM. Chọn sẵn dung lượng cho cả cặp sẽ tránh phải thay cả hai thanh khi bạn chuyển sang làm việc với dự án lớn.

## [4] Chipset B650 và socket AM5
Bo mạch dùng RAM DDR5 với 2 khe DIMM. Đây là hai thông số cần đối chiếu nếu muốn chuyển CPU và bộ nhớ từ hệ thống cũ sang.

## [5] Giảm số dây trong case nhỏ
Hai vị trí M.2 trên B650M giúp lắp cả ổ hệ thống lẫn ổ sao lưu cục bộ ngay trên bo. Không gian phía trước thùng có thể dành cho quạt hoặc két nước.' ELSE description END,
  specs = CASE WHEN specs = 'Socket: AM5;Chipset: B650;Bộ nhớ: DDR5;Kích thước: Micro ATX;Khe RAM: 2;Khe M.2: 2;Nền tảng: AMD Ryzen;Kiểu bộ nhớ: DIMM máy bàn;Chuẩn RAM: DIMM DDR5'
  THEN 'Socket: AM5;Chipset: B650;Bộ nhớ: DDR5;Kích thước: Micro ATX;Khe RAM: 2;Khe M.2: 2;Nền tảng: AMD Ryzen;Kiểu bộ nhớ: DIMM máy bàn;Hệ điều hành: Windows 11 64-bit, Windows 10 64-bit;Kênh bộ nhớ: Kênh đôi;Nguồn chính: ATX 24 chân;Khe mở rộng đồ họa: PCIe x16' ELSE specs END
WHERE id = 415 AND sku = 'AK-415' AND name = 'MSI B650M Gaming WiFi';

UPDATE products SET
  description = CASE WHEN description = ('ASUS TUF Gaming B650M-E WiFi kết hợp chipset B650 với socket AM5 và khe RAM DDR5. Khi lắp máy, hãy chọn thùng hỗ trợ chuẩn Micro ATX và kiểm tra phiên bản BIOS cần cho CPU dự định dùng.

Socket quyết định dòng CPU có thể lắp, còn chuẩn bộ nhớ quyết định loại thanh RAM. Nếu dự định bổ sung ổ SSD, hãy kiểm tra số khe M.2 còn trống sau khi lắp card đồ họa và tản nhiệt.') AND image='/catalog/416-1.webp' AND gallery='/catalog/416-2.webp,/catalog/416-3.webp,/catalog/views/416-4.webp,/catalog/views/416-5.webp'
  THEN '## [3] AM5 trong thùng máy nhỏ
TUF Gaming B650M-E WiFi kết hợp bốn khe DDR5 và ăng-ten mạng ngoài. Bạn có thể đặt ăng-ten trên mặt bàn để giảm che chắn từ khung kim loại của thùng máy.

## [5] Chipset B650 và socket AM5
Bo mạch dùng RAM DDR5 với 4 khe DIMM. Đây là hai thông số cần đối chiếu nếu muốn chuyển CPU và bộ nhớ từ hệ thống cũ sang.

## [2] Kho lưu trữ sát mặt bo
Hai ổ M.2 có thể nằm gọn trên B650M-E WiFi ngay cả khi khay ổ đĩa của thùng đã đầy. Nên kiểm tra khoảng hở tản SSD ở gần vị trí gắn GPU.' ELSE description END,
  specs = CASE WHEN specs = 'Socket: AM5;Chipset: B650;Bộ nhớ: DDR5;Kích thước: Micro ATX;Khe RAM: 4;Khe M.2: 2;Nền tảng: AMD Ryzen;Kiểu bộ nhớ: DIMM máy bàn;Số khe M.2: 2 khe;Khe RAM tối đa: 4 khe'
  THEN 'Socket: AM5;Chipset: B650;Bộ nhớ: DDR5;Kích thước: Micro ATX;Khe RAM: 4;Khe M.2: 2;Nền tảng: AMD Ryzen;Kiểu bộ nhớ: DIMM máy bàn;Ethernet: 1 x Realtek 2.5Gb Ethernet TUF LANGuard;Hệ điều hành: Windows® 11, Windows 10 64-bit;Kênh bộ nhớ: Kênh đôi;Nguồn chính: ATX 24 chân;Khe mở rộng đồ họa: PCIe x16' ELSE specs END
WHERE id = 416 AND sku = 'AK-416' AND name = 'ASUS TUF Gaming B650M-E WiFi';

UPDATE products SET
  description = CASE WHEN description = ('Thanh RAM có tản nhiệt thấp, thuận tiện khi lắp cạnh bộ tản CPU lớn. Dung lượng 16 GB trên một khe giúp giữ lại vị trí trống để nâng cấp.

Để đạt tốc độ công bố, kiểm tra khả năng hỗ trợ cấu hình XMP của CPU và bo mạch.

Với hai thanh RAM, hãy ưu tiên cặp khe được chỉ định trong sách hướng dẫn bo mạch để chạy hai kênh. Nếu lắp thêm RAM vào máy cũ, nên đối chiếu cả độ trễ và điện áp của hai bộ.') AND image='/catalog/307-1.webp' AND gallery='/catalog/307-2.webp,/catalog/307-3.webp,/catalog/views/307-4.webp,/catalog/views/307-5.webp'
  THEN '## [3] Thanh LPX dưới tản khí
Thiết kế thấp của Vengeance LPX thuận tiện khi quạt tản CPU nằm sát khe nhớ. Bản một thanh 16 GB để trống khe còn lại trên bo mạch hai khe.

## [4] 1 × 16 GB
Bộ nhớ đạt tổng dung lượng 16 GB khi lắp đủ cấu hình 1 × 16 GB. Dạng DIMM 288 chân dùng cho bo máy bàn hỗ trợ DDR4.

## [2] 3200 MT/s và CL16
Ở đúng tốc độ công bố, thời gian chờ CAS lý thuyết khoảng 10,0 ns. Con số này chỉ tính thời gian chờ đọc cột, chưa gồm độ trễ của toàn hệ thống.' ELSE description END,
  specs = CASE WHEN specs = 'Dung lượng: 16 GB;Bộ nhớ: DDR4;Tốc độ: 3200 MT/s;Cấu hình: 1 × 16 GB;Độ trễ: CL16;Điện áp XMP: 1,35 V;Mã linh kiện: CMK16GX4M1E3200C16;Màu: Đen;Số chân: 288;Thiết bị: Máy tính để bàn;Số lượng thanh: 1 thanh'
  THEN 'Dung lượng: 16 GB;Bộ nhớ: DDR4;Tốc độ: 3200 MT/s;Cấu hình: 1 × 16 GB;Độ trễ: CL16;Điện áp XMP: 1,35 V;Mã linh kiện: CMK16GX4M1E3200C16;Màu: Đen;Số chân: 288;Thiết bị: Máy tính để bàn;Số lượng thanh: 1 thanh;Điện áp: 1.35 V;Định dạng bộ nhớ: UDIMM' ELSE specs END
WHERE id = 307 AND sku = 'AK-307' AND name = 'Corsair Vengeance LPX DDR4 16GB';

UPDATE products SET
  description = CASE WHEN description = ('Hai thanh RAM màu trắng có dải sáng RGB trên cạnh trên. Bộ nhớ 32 GB phù hợp cho dự án chỉnh ảnh nhiều lớp và chạy máy ảo.

Bộ này chỉ lắp được trên bo mạch DDR5. Dùng cặp khe được chỉ định trong hướng dẫn bo mạch để chạy hai kênh.

Với hai thanh RAM, hãy ưu tiên cặp khe được chỉ định trong sách hướng dẫn bo mạch để chạy hai kênh. Nếu lắp thêm RAM vào máy cũ, nên đối chiếu cả độ trễ và điện áp của hai bộ.') AND image='/catalog/308-1.webp' AND gallery='/catalog/308-2.webp,/catalog/308-3.webp,/catalog/views/308-4.webp,/catalog/views/308-5.webp'
  THEN '## [1] Cặp RAM trắng cho dàn máy sáng màu
Hai thanh Ripjaws M5 RGB trắng tạo dải sáng hai bên khu vực khe nhớ. Bộ 5200 MT/s này cần được phân biệt với bản màu đen 6000 MT/s khi ghép thêm RAM.

## [5] 2 × 16 GB
Bộ nhớ đạt tổng dung lượng 32 GB khi lắp đủ cấu hình 2 × 16 GB. Dạng DIMM 288 chân dùng cho bo máy bàn hỗ trợ DDR5.

## [4] 5200 MT/s và CL40
Ở đúng tốc độ công bố, thời gian chờ CAS lý thuyết khoảng 15,38 ns. Con số này chỉ tính thời gian chờ đọc cột, chưa gồm độ trễ của toàn hệ thống.' ELSE description END,
  specs = CASE WHEN specs = 'Dung lượng: 32 GB;Bộ nhớ: DDR5;Tốc độ: 5200 MT/s;Cấu hình: 2 × 16 GB;Độ trễ: CL40;Đèn: RGB;Màu: Trắng;Mã linh kiện: F5-5200J4040A16GX2-RM5RW;Số chân: 288;Thiết bị: Máy tính để bàn'
  THEN 'Dung lượng: 32 GB;Bộ nhớ: DDR5;Tốc độ: 5200 MT/s;Cấu hình: 2 × 16 GB;Độ trễ: CL40;Đèn: RGB;Màu: Trắng;Mã linh kiện: F5-5200J4040A16GX2-RM5RW;Số chân: 288;Thiết bị: Máy tính để bàn;Điện áp: 1.1 V;Định dạng bộ nhớ: UDIMM' ELSE specs END
WHERE id = 308 AND sku = 'AK-308' AND name = 'G.Skill Ripjaws M5 RGB DDR5 32GB';

UPDATE products SET
  description = CASE WHEN description = ('G.Skill Ripjaws M5 RGB 32GB DDR5-6000 cung cấp 32 GB bộ nhớ DDR5 theo cấu hình 2 × 16 GB. Để đạt tốc độ 6000 MT/s, bộ điều khiển nhớ của CPU và bo mạch chủ cần hỗ trợ mức này.

Với hai thanh RAM, hãy ưu tiên cặp khe được chỉ định trong sách hướng dẫn bo mạch để chạy hai kênh. Nếu lắp thêm RAM vào máy cũ, nên đối chiếu cả độ trễ và điện áp của hai bộ.') AND image='/catalog/417-1.webp' AND gallery='/catalog/417-2.webp,/catalog/417-3.webp,/catalog/views/417-4.webp,/catalog/views/417-5.webp'
  THEN '## [3] Dải sáng trên bộ DDR5 đen
Bộ Ripjaws M5 6000 MT/s phối thanh tản đen với đèn RGB trên cạnh. Hai thanh 16 GB cho phép dùng hai kênh ngay sau khi lắp đúng cặp khe.

## [2] Hai thanh, mỗi thanh 16 GB
Mỗi mô-đun Ripjaws M5 dùng khe DDR5 cho máy bàn. Trên bo có bốn khe, lắp một thanh vào mỗi kênh theo sơ đồ trên bo để khai thác băng thông hai kênh.

## [5] 6000 MT/s và CL36
Ở đúng tốc độ công bố, thời gian chờ CAS lý thuyết khoảng 12,0 ns. Con số này chỉ tính thời gian chờ đọc cột, chưa gồm độ trễ của toàn hệ thống.' ELSE description END,
  specs = CASE WHEN specs = 'Dung lượng: 32 GB;Bộ nhớ: DDR5;Tốc độ: 6000 MT/s;Cấu hình: 2 × 16 GB;Độ trễ: CL36;Loại khe: DIMM;Dòng sản phẩm: Ripjaws M5;Số chân: 288;Thiết bị: Máy tính để bàn;Số lượng thanh: 2 thanh'
  THEN 'Dung lượng: 32 GB;Bộ nhớ: DDR5;Tốc độ: 6000 MT/s;Cấu hình: 2 × 16 GB;Độ trễ: CL36;Loại khe: DIMM;Dòng sản phẩm: Ripjaws M5;Số chân: 288;Thiết bị: Máy tính để bàn;Số lượng thanh: 2 thanh;Điện áp: 1.35 V;Định dạng bộ nhớ: UDIMM' ELSE specs END
WHERE id = 417 AND sku = 'AK-417' AND name = 'G.Skill Ripjaws M5 RGB 32GB DDR5-6000';

UPDATE products SET
  description = CASE WHEN description = ('Corsair Dominator Titanium RGB 64GB DDR5-6600 cung cấp 64 GB bộ nhớ DDR5 theo cấu hình 2 × 32 GB. Để đạt tốc độ 6600 MT/s, bộ điều khiển nhớ của CPU và bo mạch chủ cần hỗ trợ mức này.

Với hai thanh RAM, hãy ưu tiên cặp khe được chỉ định trong sách hướng dẫn bo mạch để chạy hai kênh. Nếu lắp thêm RAM vào máy cũ, nên đối chiếu cả độ trễ và điện áp của hai bộ.') AND image='/catalog/418-1.webp' AND gallery='/catalog/418-2.webp,/catalog/418-3.webp,/catalog/views/418-4.webp,/catalog/views/418-5.webp'
  THEN '## [1] 64 GB cho nhiều máy ảo
Dominator Titanium dùng hai thanh 32 GB nên có thể chia RAM cho nhiều hệ điều hành khách. Khi chạy ở 6600 MT/s, cần đối chiếu cả CPU và danh sách kit đã thử nghiệm của bo mạch.

## [4] 2 × 32 GB
Bộ nhớ đạt tổng dung lượng 64 GB khi lắp đủ cấu hình 2 × 32 GB. Dạng DIMM 288 chân dùng cho bo máy bàn hỗ trợ DDR5.

## [5] 6600 MT/s và CL32
Ở đúng tốc độ công bố, thời gian chờ CAS lý thuyết khoảng 9,7 ns. Con số này chỉ tính thời gian chờ đọc cột, chưa gồm độ trễ của toàn hệ thống.' ELSE description END,
  specs = CASE WHEN specs = 'Dung lượng: 64 GB;Bộ nhớ: DDR5;Tốc độ: 6600 MT/s;Cấu hình: 2 × 32 GB;Độ trễ: CL32;Loại khe: DIMM;Dòng sản phẩm: Dominator Titanium;Số chân: 288;Thiết bị: Máy tính để bàn;Số lượng thanh: 2 thanh'
  THEN 'Dung lượng: 64 GB;Bộ nhớ: DDR5;Tốc độ: 6600 MT/s;Cấu hình: 2 × 32 GB;Độ trễ: CL32;Loại khe: DIMM;Dòng sản phẩm: Dominator Titanium;Số chân: 288;Thiết bị: Máy tính để bàn;Số lượng thanh: 2 thanh;Chất liệu: Nhôm;Điện áp: 1.4 V;Định dạng bộ nhớ: UDIMM' ELSE specs END
WHERE id = 418 AND sku = 'AK-418' AND name = 'Corsair Dominator Titanium RGB 64GB DDR5-6600';

UPDATE products SET
  description = CASE WHEN description = ('SSTC U3200A 8GB DDR4-3200 cung cấp 8 GB bộ nhớ DDR4 theo cấu hình 1 × 8 GB. Để đạt tốc độ 3200 MT/s, bộ điều khiển nhớ của CPU và bo mạch chủ cần hỗ trợ mức này.

Với hai thanh RAM, hãy ưu tiên cặp khe được chỉ định trong sách hướng dẫn bo mạch để chạy hai kênh. Nếu lắp thêm RAM vào máy cũ, nên đối chiếu cả độ trễ và điện áp của hai bộ.') AND image='/catalog/419-1.webp' AND gallery='/catalog/419-2.webp,/catalog/419-3.webp,/catalog/views/419-4.webp,/catalog/views/419-5.webp'
  THEN '## [2] Bổ sung 8 GB cho máy bàn
SSTC U3200A là thanh DIMM dài cho PC. Khi ghép với thanh DDR4 cũ, đối chiếu mức CL22 và tốc độ chung giúp dự đoán cấu hình mà bo mạch có thể áp dụng.

## [3] 1 × 8 GB
Bộ nhớ đạt tổng dung lượng 8 GB khi lắp đủ cấu hình 1 × 8 GB. Dạng DIMM 288 chân dùng cho bo máy bàn hỗ trợ DDR4.

## [5] 3200 MT/s và CL22
Ở đúng tốc độ công bố, thời gian chờ CAS lý thuyết khoảng 13,75 ns. Con số này chỉ tính thời gian chờ đọc cột, chưa gồm độ trễ của toàn hệ thống.' ELSE description END,
  specs = CASE WHEN specs = 'Dung lượng: 8 GB;Bộ nhớ: DDR4;Tốc độ: 3200 MT/s;Cấu hình: 1 × 8 GB;Độ trễ: CL22;Loại khe: DIMM;Dòng sản phẩm: U3200A;Số chân: 288;Thiết bị: Máy tính để bàn;Số lượng thanh: 1 thanh'
  THEN 'Dung lượng: 8 GB;Bộ nhớ: DDR4;Tốc độ: 3200 MT/s;Cấu hình: 1 × 8 GB;Độ trễ: CL22;Loại khe: DIMM;Dòng sản phẩm: U3200A;Số chân: 288;Thiết bị: Máy tính để bàn;Số lượng thanh: 1 thanh;Điện áp: 1.2 V;Định dạng bộ nhớ: UDIMM' ELSE specs END
WHERE id = 419 AND sku = 'AK-419' AND name = 'SSTC U3200A 8GB DDR4-3200';

UPDATE products SET
  description = CASE WHEN description = ('Corsair Vengeance 96GB DDR5-6000 cung cấp 96 GB bộ nhớ DDR5 theo cấu hình 2 × 48 GB. Để đạt tốc độ 6000 MT/s, bộ điều khiển nhớ của CPU và bo mạch chủ cần hỗ trợ mức này.

Với hai thanh RAM, hãy ưu tiên cặp khe được chỉ định trong sách hướng dẫn bo mạch để chạy hai kênh. Nếu lắp thêm RAM vào máy cũ, nên đối chiếu cả độ trễ và điện áp của hai bộ.') AND image='/catalog/420-1.webp' AND gallery='/catalog/420-2.webp,/catalog/420-3.webp,/catalog/views/420-4.webp,/catalog/views/420-5.webp'
  THEN '## [1] 96 GB chỉ với hai khe
Hai thanh 48 GB của Vengeance phù hợp cho máy dựng phim cần giữ nhiều khung hình trong bộ nhớ. Hãy xác nhận BIOS nhận được mô-đun dung lượng 48 GB trước khi lắp.

## [4] 2 × 48 GB
Bộ nhớ đạt tổng dung lượng 96 GB khi lắp đủ cấu hình 2 × 48 GB. Dạng DIMM 288 chân dùng cho bo máy bàn hỗ trợ DDR5.

## [3] 6000 MT/s với mô-đun 48 GB
CL36 ở 6000 MT/s tương ứng thời gian chờ CAS lý thuyết 12 ns. Hãy tra đúng cấu hình 2 × 48 GB khi kiểm tra khả năng chạy ở mức này.' ELSE description END,
  specs = CASE WHEN specs = 'Dung lượng: 96 GB;Bộ nhớ: DDR5;Tốc độ: 6000 MT/s;Cấu hình: 2 × 48 GB;Độ trễ: CL36;Loại khe: DIMM;Dòng sản phẩm: Vengeance;Số chân: 288;Thiết bị: Máy tính để bàn;Số lượng thanh: 2 thanh'
  THEN 'Dung lượng: 96 GB;Bộ nhớ: DDR5;Tốc độ: 6000 MT/s;Cấu hình: 2 × 48 GB;Độ trễ: CL36;Loại khe: DIMM;Dòng sản phẩm: Vengeance;Số chân: 288;Thiết bị: Máy tính để bàn;Số lượng thanh: 2 thanh;Điện áp: 1.35 V;Định dạng bộ nhớ: UDIMM' ELSE specs END
WHERE id = 420 AND sku = 'AK-420' AND name = 'Corsair Vengeance 96GB DDR5-6000';

UPDATE products SET
  description = CASE WHEN description = ('Kingston Fury Beast RGB 16GB DDR5-6000 cung cấp 16 GB bộ nhớ DDR5 theo cấu hình 1 × 16 GB. Để đạt tốc độ 6000 MT/s, bộ điều khiển nhớ của CPU và bo mạch chủ cần hỗ trợ mức này.

Với hai thanh RAM, hãy ưu tiên cặp khe được chỉ định trong sách hướng dẫn bo mạch để chạy hai kênh. Nếu lắp thêm RAM vào máy cũ, nên đối chiếu cả độ trễ và điện áp của hai bộ.') AND image='/catalog/421-1.webp' AND gallery='/catalog/421-2.webp,/catalog/421-3.webp,/catalog/views/421-4.webp,/catalog/views/421-5.webp'
  THEN '## [4] Bắt đầu với một thanh RGB
Fury Beast 16 GB cho phép để dành một khe cho lần mở rộng sau. Khi bổ sung thanh thứ hai, đối chiếu mã linh kiện và độ trễ để hai thanh có thể dùng chung cấu hình.

## [5] 1 × 16 GB
Bộ nhớ đạt tổng dung lượng 16 GB khi lắp đủ cấu hình 1 × 16 GB. Dạng DIMM 288 chân dùng cho bo máy bàn hỗ trợ DDR5.

## [1] Thông số CL36
Fury Beast cần 36 chu kỳ để trả dữ liệu sau lệnh đọc cột. Ở mức 6000 MT/s, khoảng chờ đó tương đương 12 ns, chưa tính đường truyền tới CPU.' ELSE description END,
  specs = CASE WHEN specs = 'Dung lượng: 16 GB;Bộ nhớ: DDR5;Tốc độ: 6000 MT/s;Cấu hình: 1 × 16 GB;Độ trễ: CL36;Loại khe: DIMM;Dòng sản phẩm: Fury Beast;Số chân: 288;Thiết bị: Máy tính để bàn;Số lượng thanh: 1 thanh'
  THEN 'Dung lượng: 16 GB;Bộ nhớ: DDR5;Tốc độ: 6000 MT/s;Cấu hình: 1 × 16 GB;Độ trễ: CL36;Loại khe: DIMM;Dòng sản phẩm: Fury Beast;Số chân: 288;Thiết bị: Máy tính để bàn;Số lượng thanh: 1 thanh;Điện áp: 1.35 V;Định dạng bộ nhớ: UDIMM' ELSE specs END
WHERE id = 421 AND sku = 'AK-421' AND name = 'Kingston Fury Beast RGB 16GB DDR5-6000';

UPDATE products SET
  description = CASE WHEN description = ('G.Skill Trident Z 32GB DDR4-3200 cung cấp 32 GB bộ nhớ DDR4 theo cấu hình 2 × 16 GB. Để đạt tốc độ 3200 MT/s, bộ điều khiển nhớ của CPU và bo mạch chủ cần hỗ trợ mức này.

Với hai thanh RAM, hãy ưu tiên cặp khe được chỉ định trong sách hướng dẫn bo mạch để chạy hai kênh. Nếu lắp thêm RAM vào máy cũ, nên đối chiếu cả độ trễ và điện áp của hai bộ.') AND image='/catalog/422-1.webp' AND gallery='/catalog/422-2.webp,/catalog/422-3.webp,/catalog/views/422-4.webp,/catalog/views/422-5.webp'
  THEN '## [1] 32 GB cho nền tảng DDR4
Trident Z chia dung lượng thành hai phần bằng nhau để tận dụng hai kênh nhớ. Bộ 3200 MT/s CL16 phù hợp khi nâng cấp máy DDR4 mà vẫn muốn giữ bo mạch cũ.

## [3] 2 × 16 GB
Bộ nhớ đạt tổng dung lượng 32 GB khi lắp đủ cấu hình 2 × 16 GB. Dạng DIMM 288 chân dùng cho bo máy bàn hỗ trợ DDR4.

## [4] Độ trễ CAS 10 ns
Ở 3200 MT/s, xung bộ nhớ thực là 1600 MHz. Với CL16, thời gian từ lệnh đọc cột tới dữ liệu đầu tiên theo lý thuyết là 10 ns.' ELSE description END,
  specs = CASE WHEN specs = 'Dung lượng: 32 GB;Bộ nhớ: DDR4;Tốc độ: 3200 MT/s;Cấu hình: 2 × 16 GB;Độ trễ: CL16;Loại khe: DIMM;Dòng sản phẩm: Trident Z;Số chân: 288;Thiết bị: Máy tính để bàn;Số lượng thanh: 2 thanh'
  THEN 'Dung lượng: 32 GB;Bộ nhớ: DDR4;Tốc độ: 3200 MT/s;Cấu hình: 2 × 16 GB;Độ trễ: CL16;Loại khe: DIMM;Dòng sản phẩm: Trident Z;Số chân: 288;Thiết bị: Máy tính để bàn;Số lượng thanh: 2 thanh;Điện áp: 1.35 V;Định dạng bộ nhớ: UDIMM' ELSE specs END
WHERE id = 422 AND sku = 'AK-422' AND name = 'G.Skill Trident Z 32GB DDR4-3200';

UPDATE products SET
  description = CASE WHEN description = ('Ổ SSD 2 TB có thể chứa cả thư viện trò chơi lẫn các dự án video. Tốc độ đọc tuần tự cao hữu ích khi di chuyển các tệp nguồn lớn.

Khe M.2 cần hỗ trợ PCIe Gen 4 x4 để khai thác tốc độ tối đa. Hiệu năng thực tế thay đổi theo nhiệt độ và dung lượng trống.

Tốc độ tuần tự có ý nghĩa rõ nhất khi sao chép tệp lớn như video. Tốc độ mở phần mềm còn tùy vào khả năng đọc nhiều tệp nhỏ. Nên giữ lại một phần dung lượng trống cho bộ nhớ đệm và các bản cập nhật.') AND image='/catalog/309-1.webp' AND gallery='/catalog/309-2.webp,/catalog/309-3.webp,/catalog/views/309-4.webp,/catalog/views/309-5.webp'
  THEN '## [1] Ổ làm việc cho video độ phân giải cao
990 PRO 2 TB có thể giữ cả cảnh quay gốc lẫn tệp xem trước trên cùng ổ. Mức đọc 7450 MB/s hữu ích nhất khi chuyển các đoạn phim dung lượng lớn.

## [4] Đọc tới 7450 MB/s
Ổ NVMe dùng giao tiếp PCIe 4.0 x4 trong kích thước M.2 2280. Tốc độ đọc tuần tự thể hiện rõ nhất khi mở tệp lớn liên tục.

## [5] Ghi tới 6900 MB/s
Với 2 TB, ổ có thể dành khoảng 1800 GB cho hệ thống và dữ liệu nếu dự trù 10% dung lượng danh định làm vùng trống.' ELSE description END,
  specs = CASE WHEN specs = 'Dung lượng: 2 TB;Kết nối: PCIe 4.0 x4;Giao thức: NVMe;Kích thước: M.2 2280;Đọc tuần tự: 7450 MB/s;Ghi tuần tự: 6900 MB/s;NAND: TLC;Mã linh kiện: MZ-V9P2T0BW;Loại ổ: SSD;Loại chip nhớ: TLC (Triple-Level Cell)'
  THEN 'Dung lượng: 2 TB;Kết nối: PCIe 4.0 x4;Giao thức: NVMe;Kích thước: M.2 2280;Đọc tuần tự: 7450 MB/s;Ghi tuần tự: 6900 MB/s;NAND: TLC;Mã linh kiện: MZ-V9P2T0BW;Loại ổ: SSD;Loại chip nhớ: TLC (Triple-Level Cell);TBW: 1200 TB;Kích thước bo mạch: 22 × 80 mm' ELSE specs END
WHERE id = 309 AND sku = 'AK-309' AND name = 'Samsung 990 PRO NVMe 2TB';

UPDATE products SET
  description = CASE WHEN description = ('NV3 gắn trực tiếp vào khe M.2 mà không cần dây nguồn hay dây dữ liệu. Dung lượng 1 TB phù hợp cho hệ điều hành, ứng dụng và thư mục làm việc.

Kiểm tra máy có khe NVMe dài 80 mm. Một số khe M.2 đời cũ chỉ nhận ổ SATA.

Tốc độ tuần tự có ý nghĩa rõ nhất khi sao chép tệp lớn như video. Tốc độ mở phần mềm còn tùy vào khả năng đọc nhiều tệp nhỏ. Nên giữ lại một phần dung lượng trống cho bộ nhớ đệm và các bản cập nhật.') AND image='/catalog/310-1.webp' AND gallery='/catalog/310-2.webp,/catalog/310-3.webp,/catalog/views/310-4.webp,/catalog/views/310-5.webp'
  THEN '## [2] Gọn một ổ cho laptop
NV3 1 TB gắn trực tiếp lên bo mạch mà không cần dây dữ liệu. Đây là cách mở rộng kho ứng dụng cho laptop chỉ còn một khe M.2 trống.

## [4] Đọc tuần tự 6000 MB/s
NV3 dùng bốn làn PCIe Gen 4 để nạp dữ liệu. Khi chuyển từ ổ SATA, khác biệt dễ nhận thấy nhất ở tác vụ đọc một thư mục có nhiều tệp video lớn.

## [1] Ghi tới 4000 MB/s
Với 1 TB, ổ có thể dành khoảng 900 GB cho hệ thống và dữ liệu nếu dự trù 10% dung lượng danh định làm vùng trống.' ELSE description END,
  specs = CASE WHEN specs = 'Dung lượng: 1 TB;Kết nối: PCIe 4.0 x4;Giao thức: NVMe;Kích thước: M.2 2280;Đọc tuần tự: 6000 MB/s;Ghi tuần tự: 4000 MB/s;NAND: 3D;Loại ổ: SSD;Loại chip nhớ: 3D NAND;Trọng lượng: 7 g (Tất cả các mức dung lượng)'
  THEN 'Dung lượng: 1 TB;Kết nối: PCIe 4.0 x4;Giao thức: NVMe;Kích thước: M.2 2280;Đọc tuần tự: 6000 MB/s;Ghi tuần tự: 4000 MB/s;NAND: 3D;Loại ổ: SSD;Loại chip nhớ: 3D NAND;Trọng lượng: 7 g (Tất cả các mức dung lượng);Nhiệt độ vận hành: 0°C~70°C;Kích thước bo mạch: 22 × 80 mm' ELSE specs END
WHERE id = 310 AND sku = 'AK-310' AND name = 'Kingston NV3 NVMe 1TB';

UPDATE products SET
  description = CASE WHEN description = ('Kingston KC3000 NVMe 2TB có dung lượng 2 TB, thích hợp để lưu hệ điều hành, ứng dụng và các tệp dự án thường mở. Ổ dùng giao tiếp PCIe 4.0 x4, vì vậy hãy kiểm tra khe M.2 2280 trên máy trước khi nâng cấp.

Tốc độ tuần tự có ý nghĩa rõ nhất khi sao chép tệp lớn như video. Tốc độ mở phần mềm còn tùy vào khả năng đọc nhiều tệp nhỏ. Nên giữ lại một phần dung lượng trống cho bộ nhớ đệm và các bản cập nhật.') AND image='/catalog/423-1.webp' AND gallery='/catalog/423-2.webp,/catalog/423-3.webp,/catalog/views/423-4.webp,/catalog/views/423-5.webp'
  THEN '## [4] Chuyển nhanh thư viện dự án
KC3000 2 TB hướng tới công việc thường xuyên đọc và ghi các khối dữ liệu lớn, chẳng hạn giải nén bộ tài nguyên rồi xuất bản dựng sang thư mục khác.

## [1] Đọc và ghi cùng mức 7000 MB/s
KC3000 bản 2 TB có tốc độ tuần tự công bố cân bằng ở hai chiều. Khi sao chép giữa hai máy, hiệu năng thực tế vẫn phụ thuộc ổ bên kia.

## [5] Bố trí tệp tạm trên 2 TB
Với dự án có nhiều tệp trung gian, hãy dành khoảng trống cho cả dữ liệu giải nén và bản xuất cuối. Ví dụ, 15% dung lượng danh định của KC3000 tương đương 300 GB.' ELSE description END,
  specs = CASE WHEN specs = 'Dung lượng: 2 TB;Kết nối: PCIe 4.0 x4;Kích thước: M.2 2280;Giao thức: NVMe;Đọc tối đa: 7000 MB/s;Ghi tối đa: 7000 MB/s;Dòng ổ: KC3000;Loại ổ: SSD;Loại chip nhớ: 3D TLC NAND;Bộ điều khiển: Phison E18;NAND: 3D TLC;Trọng lượng: 9,7g'
  THEN 'Dung lượng: 2 TB;Kết nối: PCIe 4.0 x4;Kích thước: M.2 2280;Giao thức: NVMe;Đọc tối đa: 7000 MB/s;Ghi tối đa: 7000 MB/s;Dòng ổ: KC3000;Loại ổ: SSD;Loại chip nhớ: 3D TLC NAND;Bộ điều khiển: Phison E18;NAND: 3D TLC;Trọng lượng: 9,7g;Tốc độ đọc ghi 4K: Lên đến 1.000.000/1.000.000 IOPS;TBW: 1,6PBW;Nhiệt độ vận hành: 0°C~70°C;Kích thước bo mạch: 22 × 80 mm' ELSE specs END
WHERE id = 423 AND sku = 'AK-423' AND name = 'Kingston KC3000 NVMe 2TB';

UPDATE products SET
  description = CASE WHEN description = ('Samsung 9100 PRO NVMe 1TB có dung lượng 1 TB, thích hợp để lưu hệ điều hành, ứng dụng và các tệp dự án thường mở. Ổ dùng giao tiếp PCIe 5.0 x4, vì vậy hãy kiểm tra khe M.2 2280 trên máy trước khi nâng cấp.

Tốc độ tuần tự có ý nghĩa rõ nhất khi sao chép tệp lớn như video. Tốc độ mở phần mềm còn tùy vào khả năng đọc nhiều tệp nhỏ. Nên giữ lại một phần dung lượng trống cho bộ nhớ đệm và các bản cập nhật.') AND image='/catalog/424-1.webp' AND gallery='/catalog/424-3.webp,/catalog/views/424-3.webp,/catalog/views/424-4.webp,/catalog/views/424-5.webp'
  THEN '## [5] Tận dụng khe Gen 5
9100 PRO có tốc độ đọc công bố 14700 MB/s. Hãy ưu tiên khe PCIe 5.0 x4 nối với CPU để tránh giới hạn băng thông khi nạp dự án lớn.

## [1] Đọc tới 14700 MB/s
Ổ NVMe dùng giao tiếp PCIe 5.0 x4 trong kích thước M.2 2280. Tốc độ đọc tuần tự thể hiện rõ nhất khi mở tệp lớn liên tục.

## [2] 1 TB cho ứng dụng và bộ nhớ đệm
Nếu dùng 200 GB cho hệ điều hành và phần mềm, khoảng 800 GB danh định còn lại có thể chia cho thư viện dữ liệu và thư mục dựng tạm.' ELSE description END,
  specs = CASE WHEN specs = 'Dung lượng: 1 TB;Kết nối: PCIe 5.0 x4;Kích thước: M.2 2280;Giao thức: NVMe;Đọc tối đa: 14700 MB/s;Ghi tối đa: 13300 MB/s;Dòng ổ: 9100 PRO;Loại ổ: SSD;Loại chip nhớ: 3D V-NAND'
  THEN 'Dung lượng: 1 TB;Kết nối: PCIe 5.0 x4;Kích thước: M.2 2280;Giao thức: NVMe;Đọc tối đa: 14700 MB/s;Ghi tối đa: 13300 MB/s;Dòng ổ: 9100 PRO;Loại ổ: SSD;Loại chip nhớ: 3D V-NAND;Kích thước bo mạch: 22 × 80 mm' ELSE specs END
WHERE id = 424 AND sku = 'AK-424' AND name = 'Samsung 9100 PRO NVMe 1TB';

UPDATE products SET
  description = CASE WHEN description = ('Samsung 990 EVO Plus NVMe 1TB có dung lượng 1 TB, thích hợp để lưu hệ điều hành, ứng dụng và các tệp dự án thường mở. Ổ dùng giao tiếp PCIe 4.0 x4 hoặc 5.0 x2, vì vậy hãy kiểm tra khe M.2 2280 trên máy trước khi nâng cấp.

Tốc độ tuần tự có ý nghĩa rõ nhất khi sao chép tệp lớn như video. Tốc độ mở phần mềm còn tùy vào khả năng đọc nhiều tệp nhỏ. Nên giữ lại một phần dung lượng trống cho bộ nhớ đệm và các bản cập nhật.') AND image='/catalog/425-1.webp' AND gallery='/catalog/425-2.webp,/catalog/425-3.webp,/catalog/views/425-4.webp,/catalog/views/425-5.webp'
  THEN '## [3] Linh hoạt với hai chế độ PCIe
990 EVO Plus có thể giao tiếp qua bốn làn Gen 4 hoặc hai làn Gen 5. Đặc điểm này hữu ích khi đối chiếu sơ đồ chia làn của bo mạch.

## [4] Đọc tới 7150 MB/s
Ổ NVMe dùng giao tiếp PCIe 4.0 x4 hoặc 5.0 x2 trong kích thước M.2 2280. Tốc độ đọc tuần tự thể hiện rõ nhất khi mở tệp lớn liên tục.

## [1] Một ổ cho nhiều phân vùng
990 EVO Plus bản 1 TB có thể chia thành hai vùng danh định khoảng 500 GB. Hai phân vùng vẫn chia sẻ cùng bộ điều khiển và đường truyền vật lý.' ELSE description END,
  specs = CASE WHEN specs = 'Dung lượng: 1 TB;Kết nối: PCIe 4.0 x4 hoặc 5.0 x2;Kích thước: M.2 2280;Giao thức: NVMe;Đọc tối đa: 7150 MB/s;Ghi tối đa: 6300 MB/s;Dòng ổ: 990 EVO Plus;Loại ổ: SSD;Loại chip nhớ: 3D TLC NAND'
  THEN 'Dung lượng: 1 TB;Kết nối: PCIe 4.0 x4 hoặc 5.0 x2;Kích thước: M.2 2280;Giao thức: NVMe;Đọc tối đa: 7150 MB/s;Ghi tối đa: 6300 MB/s;Dòng ổ: 990 EVO Plus;Loại ổ: SSD;Loại chip nhớ: 3D TLC NAND;Kích thước bo mạch: 22 × 80 mm' ELSE specs END
WHERE id = 425 AND sku = 'AK-425' AND name = 'Samsung 990 EVO Plus NVMe 1TB';

UPDATE products SET
  description = CASE WHEN description = ('Samsung 970 EVO Plus NVMe 500GB có dung lượng 500 GB, thích hợp để lưu hệ điều hành, ứng dụng và các tệp dự án thường mở. Ổ dùng giao tiếp PCIe 3.0 x4, vì vậy hãy kiểm tra khe M.2 2280 trên máy trước khi nâng cấp.

Tốc độ tuần tự có ý nghĩa rõ nhất khi sao chép tệp lớn như video. Tốc độ mở phần mềm còn tùy vào khả năng đọc nhiều tệp nhỏ. Nên giữ lại một phần dung lượng trống cho bộ nhớ đệm và các bản cập nhật.') AND image='/catalog/426-1.webp' AND gallery='/catalog/426-2.webp,/catalog/views/426-3.webp,/catalog/views/426-4.webp,/catalog/views/426-5.webp'
  THEN '## [3] Nâng cấp máy dùng PCIe 3.0
970 EVO Plus 500 GB phù hợp để tách hệ điều hành khỏi kho dữ liệu trên HDD, giúp máy cũ khởi động và gọi ứng dụng nhanh hơn.

## [1] Đọc tới 3500 MB/s
Ổ NVMe dùng giao tiếp PCIe 3.0 x4 trong kích thước M.2 2280. Tốc độ đọc tuần tự thể hiện rõ nhất khi mở tệp lớn liên tục.

## [4] Ghi tới 3200 MB/s
Với 500 GB, ổ có thể dành khoảng 450 GB cho hệ thống và dữ liệu nếu dự trù 10% dung lượng danh định làm vùng trống.' ELSE description END,
  specs = CASE WHEN specs = 'Dung lượng: 500 GB;Kết nối: PCIe 3.0 x4;Kích thước: M.2 2280;Giao thức: NVMe;Đọc tối đa: 3500 MB/s;Ghi tối đa: 3200 MB/s;Dòng ổ: 970 EVO Plus;Loại ổ: SSD;Loại chip nhớ: 3D TLC NAND'
  THEN 'Dung lượng: 500 GB;Kết nối: PCIe 3.0 x4;Kích thước: M.2 2280;Giao thức: NVMe;Đọc tối đa: 3500 MB/s;Ghi tối đa: 3200 MB/s;Dòng ổ: 970 EVO Plus;Loại ổ: SSD;Loại chip nhớ: 3D TLC NAND;TBW: 300 TB;Kích thước bo mạch: 22 × 80 mm' ELSE specs END
WHERE id = 426 AND sku = 'AK-426' AND name = 'Samsung 970 EVO Plus NVMe 500GB';

UPDATE products SET
  description = CASE WHEN description = ('Kingston A400 M.2 SATA 240GB có dung lượng 240 GB, thích hợp để lưu hệ điều hành, ứng dụng và các tệp dự án thường mở. Ổ dùng giao tiếp SATA III, vì vậy hãy kiểm tra khe M.2 2280 trên máy trước khi nâng cấp.

Tốc độ tuần tự có ý nghĩa rõ nhất khi sao chép tệp lớn như video. Tốc độ mở phần mềm còn tùy vào khả năng đọc nhiều tệp nhỏ. Nên giữ lại một phần dung lượng trống cho bộ nhớ đệm và các bản cập nhật.') AND image='/catalog/427-1.webp' AND gallery='/catalog/427-2.webp,/catalog/427-3.webp,/catalog/views/427-4.webp,/catalog/views/427-5.webp'
  THEN '## [4] Đúng khe M.2 SATA
A400 dùng hình dáng thanh M.2 nhưng truyền dữ liệu qua SATA. Hãy tìm ký hiệu SATA trên khe laptop vì khe chỉ hỗ trợ NVMe sẽ không nhận ổ này.

## [1] Đọc tới 500 MB/s
Ổ SATA dùng giao tiếp SATA III trong kích thước M.2 2280. Tốc độ đọc tuần tự thể hiện rõ nhất khi mở tệp lớn liên tục.

## [5] Ghi tới 350 MB/s
Với 240 GB, ổ có thể dành khoảng 216 GB cho hệ thống và dữ liệu nếu dự trù 10% dung lượng danh định làm vùng trống.' ELSE description END,
  specs = CASE WHEN specs = 'Dung lượng: 240 GB;Kết nối: SATA III;Kích thước: M.2 2280;Giao thức: SATA;Đọc tối đa: 500 MB/s;Ghi tối đa: 350 MB/s;Dòng ổ: A400;Loại ổ: SSD;Loại chip nhớ: 3D NAND;NAND: 3D;Trọng lượng: 6,7g (240GB – M.2)'
  THEN 'Dung lượng: 240 GB;Kết nối: SATA III;Kích thước: M.2 2280;Giao thức: SATA;Đọc tối đa: 500 MB/s;Ghi tối đa: 350 MB/s;Dòng ổ: A400;Loại ổ: SSD;Loại chip nhớ: 3D NAND;NAND: 3D;Trọng lượng: 6,7g (240GB – M.2);Kích thước bo mạch: 22 × 80 mm' ELSE specs END
WHERE id = 427 AND sku = 'AK-427' AND name = 'Kingston A400 M.2 SATA 240GB';

UPDATE products SET
  description = CASE WHEN description = ('Samsung 870 QVO SATA 4TB có dung lượng 4 TB, thích hợp để lưu hệ điều hành, ứng dụng và các tệp dự án thường mở. Ổ dùng giao tiếp SATA III, vì vậy hãy kiểm tra khe 2,5 inch trên máy trước khi nâng cấp.

Tốc độ tuần tự có ý nghĩa rõ nhất khi sao chép tệp lớn như video. Tốc độ mở phần mềm còn tùy vào khả năng đọc nhiều tệp nhỏ. Nên giữ lại một phần dung lượng trống cho bộ nhớ đệm và các bản cập nhật.') AND image='/catalog/428-1.webp' AND gallery='/catalog/428-2.webp,/catalog/views/428-3.webp,/catalog/views/428-4.webp,/catalog/views/428-5.webp'
  THEN '## [3] Kho ảnh trong khay 2,5 inch
870 QVO đưa 4 TB lưu trữ vào khay SATA tiêu chuẩn. Bạn có thể giữ khe M.2 cho ổ hệ điều hành và dùng QVO làm thư viện ảnh.

## [4] Đọc tới 560 MB/s
Ổ SATA dùng giao tiếp SATA III trong kích thước 2,5 inch. Tốc độ đọc tuần tự thể hiện rõ nhất khi mở tệp lớn liên tục.

## [5] Ghi tới 530 MB/s
Với 4 TB, ổ có thể dành khoảng 3600 GB cho hệ thống và dữ liệu nếu dự trù 10% dung lượng danh định làm vùng trống.' ELSE description END,
  specs = CASE WHEN specs = 'Dung lượng: 4 TB;Kết nối: SATA III;Kích thước: 2,5 inch;Giao thức: SATA;Đọc tối đa: 560 MB/s;Ghi tối đa: 530 MB/s;Dòng ổ: 870 QVO;Loại ổ: SSD;Loại chip nhớ: 3D TLC NAND'
  THEN 'Dung lượng: 4 TB;Kết nối: SATA III;Kích thước: 2,5 inch;Giao thức: SATA;Đọc tối đa: 560 MB/s;Ghi tối đa: 530 MB/s;Dòng ổ: 870 QVO;Loại ổ: SSD;Loại chip nhớ: 3D TLC NAND;TBW: 1440 TB' ELSE specs END
WHERE id = 428 AND sku = 'AK-428' AND name = 'Samsung 870 QVO SATA 4TB';

UPDATE products SET
  description = CASE WHEN description = ('Ổ cứng di động nhận nguồn từ cổng USB, tiện mang theo khi sao lưu máy tính ở nhiều địa điểm. Bề mặt vỏ có các đường vân chéo.

Đợi quá trình sao chép hoàn tất và ngắt kết nối an toàn trước khi cất ổ vào túi.

Với ảnh và video, bạn có thể chia thư mục theo năm hoặc dự án để tìm lại nhanh hơn. Hãy duy trì thêm một bản sao riêng cho những dữ liệu quan trọng và định kỳ kiểm tra khả năng mở tệp.') AND image='/catalog/311-1.webp' AND gallery='/catalog/311-2.webp,/catalog/311-3.webp,/catalog/views/311-4.webp,/catalog/views/311-5.webp'
  THEN '## [3] Sao lưu ngay từ cổng USB
Expansion Portable 2 TB lấy điện trực tiếp từ máy tính. Khi sao chép dữ liệu giữa lớp học và nhà, bạn chỉ cần mang theo ổ và dây USB.

## [4] 2,5 inch · USB 3.0
Mã STKM2000400 xác định phiên bản 2 TB dùng kết nối USB 3.0. Khi đưa vào bàn làm việc, cần tính thêm khoảng trống phía sau đầu cáp để dây không bị gập.

## [5] Lưu trữ 2 TB
Nếu mỗi dự án chiếm 25 GB, dung lượng danh định tương đương khoảng 80 dự án. Định dạng ổ và dữ liệu hệ thống sẽ làm giảm con số thực tế.' ELSE description END,
  specs = CASE WHEN specs = 'Dung lượng: 2 TB;Kết nối: USB 3.0;Kích thước: 2,5 inch;Loại ổ: HDD di động;Nguồn điện: Qua USB;Mã linh kiện: STKM2000400;Màu: Đen;Giao tiếp dữ liệu: USB;Kiểu lắp đặt: Ngoài máy'
  THEN 'Dung lượng: 2 TB;Kết nối: USB 3.0;Kích thước: 2,5 inch;Loại ổ: HDD di động;Nguồn điện: Qua USB;Mã linh kiện: STKM2000400;Màu: Đen;Giao tiếp dữ liệu: USB;Kiểu lắp đặt: Ngoài máy;Dung lượng danh định theo GB: 2000 GB' ELSE specs END
WHERE id = 311 AND sku = 'AK-311' AND name = 'Seagate Expansion Portable 2TB';

UPDATE products SET
  description = CASE WHEN description = ('FireCuda dành cho máy bàn cần lưu nhiều bản cài trò chơi và video. Ổ quay 7200 vòng mỗi phút có thể dùng song song với SSD khởi động.

Cần một khay 3,5 inch, một cổng SATA trên bo mạch và đầu nguồn SATA còn trống.

Với ảnh và video, bạn có thể chia thư mục theo năm hoặc dự án để tìm lại nhanh hơn. Hãy duy trì thêm một bản sao riêng cho những dữ liệu quan trọng và định kỳ kiểm tra khả năng mở tệp.') AND image='/catalog/312-1.webp' AND gallery='/catalog/312-2.webp,/catalog/views/312-3.webp,/catalog/views/312-4.webp,/catalog/views/312-5.webp'
  THEN '## [4] Tách kho game khỏi ổ khởi động
FireCuda 4 TB có thể giữ các bản cài ít dùng trên HDD 7200 vòng/phút, nhường dung lượng SSD cho những game bạn mở thường xuyên.

## [1] 3,5 inch · SATA III
Mã ST4000DX005 xác định phiên bản 4 TB dùng kết nối SATA III. Ổ cần khay lắp và cả hai đường nguồn, dữ liệu SATA trong thùng máy.

## [5] Lưu trữ 4 TB
Nếu mỗi dự án chiếm 25 GB, dung lượng danh định tương đương khoảng 160 dự án. Định dạng ổ và dữ liệu hệ thống sẽ làm giảm con số thực tế.' ELSE description END,
  specs = CASE WHEN specs = 'Dung lượng: 4 TB;Kết nối: SATA III;Kích thước: 3,5 inch;Tốc độ quay: 7200 vòng/phút;Bộ đệm: 256 MB;Mã linh kiện: ST4000DX005;Loại ổ: HDD gắn trong;Giao tiếp dữ liệu: SATA 6 Gb/s;Kiểu lắp đặt: Trong máy'
  THEN 'Dung lượng: 4 TB;Kết nối: SATA III;Kích thước: 3,5 inch;Tốc độ quay: 7200 vòng/phút;Bộ đệm: 256 MB;Mã linh kiện: ST4000DX005;Loại ổ: HDD gắn trong;Giao tiếp dữ liệu: SATA 6 Gb/s;Kiểu lắp đặt: Trong máy;Dung lượng danh định theo GB: 4000 GB' ELSE specs END
WHERE id = 312 AND sku = 'AK-312' AND name = 'Seagate FireCuda HDD 4TB';

UPDATE products SET
  description = CASE WHEN description = ('Seagate Exos 10TB dành 10 TB cho thư viện ảnh, phim hoặc bản sao lưu theo tuần. Ổ có kích thước 3,5 inch và dùng giao tiếp SATA III. Hãy kiểm tra cổng kết nối trên thiết bị nhận dữ liệu.

Với ảnh và video, bạn có thể chia thư mục theo năm hoặc dự án để tìm lại nhanh hơn. Hãy duy trì thêm một bản sao riêng cho những dữ liệu quan trọng và định kỳ kiểm tra khả năng mở tệp.') AND image='/catalog/429-1.webp' AND gallery='/catalog/429-2.webp,/catalog/429-3.webp,/catalog/views/429-4.webp,/catalog/views/429-5.webp'
  THEN '## [3] Kho tập trung cho dữ liệu dài hạn
Exos 10 TB dành nhiều chỗ cho các bản sao lưu theo phiên bản. Với hệ thống nhiều ổ, cần dự tính cả số khay 3,5 inch và lượng nhiệt tích tụ.

## [1] 3,5 inch · SATA III
Mã ST10000NM017B xác định phiên bản 10 TB dùng kết nối SATA III. Ổ cần khay lắp và cả hai đường nguồn, dữ liệu SATA trong thùng máy.

## [5] Lưu trữ 10 TB
Nếu mỗi dự án chiếm 25 GB, dung lượng danh định tương đương khoảng 400 dự án. Định dạng ổ và dữ liệu hệ thống sẽ làm giảm con số thực tế.' ELSE description END,
  specs = CASE WHEN specs = 'Dung lượng: 10 TB;Kết nối: SATA III;Kích thước: 3,5 inch;Kiểu lắp: Gắn trong;Dòng ổ: Exos;Mã linh kiện: ST10000NM017B;Công nghệ: HDD;Giao tiếp dữ liệu: SATA 6 Gb/s;Kiểu lắp đặt: Trong máy'
  THEN 'Dung lượng: 10 TB;Kết nối: SATA III;Kích thước: 3,5 inch;Kiểu lắp: Gắn trong;Dòng ổ: Exos;Mã linh kiện: ST10000NM017B;Công nghệ: HDD;Giao tiếp dữ liệu: SATA 6 Gb/s;Kiểu lắp đặt: Trong máy;Dung lượng danh định theo GB: 10000 GB' ELSE specs END
WHERE id = 429 AND sku = 'AK-429' AND name = 'Seagate Exos 10TB';

UPDATE products SET
  description = CASE WHEN description = ('Seagate Expansion Portable 4TB dành 4 TB cho thư viện ảnh, phim hoặc bản sao lưu theo tuần. Ổ có kích thước 2,5 inch và dùng giao tiếp USB 3.0. Hãy kiểm tra cổng kết nối trên thiết bị nhận dữ liệu.

Với ảnh và video, bạn có thể chia thư mục theo năm hoặc dự án để tìm lại nhanh hơn. Hãy duy trì thêm một bản sao riêng cho những dữ liệu quan trọng và định kỳ kiểm tra khả năng mở tệp.') AND image='/catalog/430-1.webp' AND gallery='/catalog/430-2.webp,/catalog/430-3.webp,/catalog/views/430-4.webp,/catalog/views/430-5.webp'
  THEN '## [4] Mang theo nhiều mùa ảnh
Expansion Portable 4 TB đủ rộng để chia thư mục theo năm thay vì đổi ổ sau từng chuyến đi. Thiết kế lấy điện qua USB giúp giảm hành lý.

## [5] 2,5 inch · USB 3.0
Mã STKM4000400 xác định phiên bản 4 TB dùng kết nối USB 3.0. Khi đưa vào bàn làm việc, cần tính thêm khoảng trống phía sau đầu cáp để dây không bị gập.

## [3] Gom nhiều bản sao theo tháng
Nếu tạo một bản lưu 250 GB mỗi tháng, 4 TB tương đương tối đa 16 bản theo dung lượng danh định. Nên trừ thêm chỗ cho dữ liệu quản lý ổ.' ELSE description END,
  specs = CASE WHEN specs = 'Dung lượng: 4 TB;Kết nối: USB 3.0;Kích thước: 2,5 inch;Kiểu lắp: Di động;Dòng ổ: Expansion Portable;Mã linh kiện: STKM4000400;Công nghệ: HDD;Giao tiếp dữ liệu: USB;Kiểu lắp đặt: Ngoài máy;Nguồn điện: Qua USB'
  THEN 'Dung lượng: 4 TB;Kết nối: USB 3.0;Kích thước: 2,5 inch;Kiểu lắp: Di động;Dòng ổ: Expansion Portable;Mã linh kiện: STKM4000400;Công nghệ: HDD;Giao tiếp dữ liệu: USB;Kiểu lắp đặt: Ngoài máy;Nguồn điện: Qua USB;Dung lượng danh định theo GB: 4000 GB' ELSE specs END
WHERE id = 430 AND sku = 'AK-430' AND name = 'Seagate Expansion Portable 4TB';

UPDATE products SET
  description = CASE WHEN description = ('Seagate One Touch Password 5TB dành 5 TB cho thư viện ảnh, phim hoặc bản sao lưu theo tuần. Ổ có kích thước 2,5 inch và dùng giao tiếp USB 3.0. Hãy kiểm tra cổng kết nối trên thiết bị nhận dữ liệu.

Với ảnh và video, bạn có thể chia thư mục theo năm hoặc dự án để tìm lại nhanh hơn. Hãy duy trì thêm một bản sao riêng cho những dữ liệu quan trọng và định kỳ kiểm tra khả năng mở tệp.') AND image='/catalog/431-1.webp' AND gallery='/catalog/431-2.webp,/catalog/431-3.webp,/catalog/views/431-4.webp,/catalog/views/431-5.webp'
  THEN '## [1] Ổ di động có khóa mật khẩu
One Touch Password kết hợp dung lượng 5 TB với chức năng bảo vệ truy cập. Bạn có thể giữ riêng thư viện công việc khi dùng chung bàn máy.

## [4] 2,5 inch · USB 3.0
Mã STKZ5000400 xác định phiên bản 5 TB dùng kết nối USB 3.0. Khi đưa vào bàn làm việc, cần tính thêm khoảng trống phía sau đầu cáp để dây không bị gập.

## [3] Lưu trữ 5 TB
Nếu mỗi dự án chiếm 25 GB, dung lượng danh định tương đương khoảng 200 dự án. Định dạng ổ và dữ liệu hệ thống sẽ làm giảm con số thực tế.' ELSE description END,
  specs = CASE WHEN specs = 'Dung lượng: 5 TB;Kết nối: USB 3.0;Kích thước: 2,5 inch;Kiểu lắp: Di động;Dòng ổ: One Touch PW;Mã linh kiện: STKZ5000400;Công nghệ: HDD;Giao tiếp dữ liệu: USB;Kiểu lắp đặt: Ngoài máy;Nguồn điện: Qua USB'
  THEN 'Dung lượng: 5 TB;Kết nối: USB 3.0;Kích thước: 2,5 inch;Kiểu lắp: Di động;Dòng ổ: One Touch PW;Mã linh kiện: STKZ5000400;Công nghệ: HDD;Giao tiếp dữ liệu: USB;Kiểu lắp đặt: Ngoài máy;Nguồn điện: Qua USB;Dung lượng danh định theo GB: 5000 GB' ELSE specs END
WHERE id = 431 AND sku = 'AK-431' AND name = 'Seagate One Touch Password 5TB';

UPDATE products SET
  description = CASE WHEN description = ('Seagate Expansion Desktop 20TB dành 20 TB cho thư viện ảnh, phim hoặc bản sao lưu theo tuần. Ổ có kích thước 3,5 inch và dùng giao tiếp USB 3.0. Hãy kiểm tra cổng kết nối trên thiết bị nhận dữ liệu.

Với ảnh và video, bạn có thể chia thư mục theo năm hoặc dự án để tìm lại nhanh hơn. Hãy duy trì thêm một bản sao riêng cho những dữ liệu quan trọng và định kỳ kiểm tra khả năng mở tệp.') AND image='/catalog/432-1.webp' AND gallery='/catalog/432-2.webp,/catalog/432-3.webp,/catalog/views/432-4.webp,/catalog/views/432-5.webp'
  THEN '## [3] Lưu bản gốc tại bàn dựng
Expansion Desktop 20 TB dành cho các thư mục cảnh quay tích lũy qua nhiều dự án. Thiết kế dùng nguồn riêng phù hợp với một vị trí cố định cạnh máy dựng.

## [4] 3,5 inch · USB 3.0
Mã STNP20000400 xác định phiên bản 20 TB dùng kết nối USB 3.0. Khi đưa vào bàn làm việc, cần tính thêm khoảng trống phía sau đầu cáp để dây không bị gập.

## [5] Lưu trữ 20 TB
Nếu mỗi dự án chiếm 25 GB, dung lượng danh định tương đương khoảng 800 dự án. Định dạng ổ và dữ liệu hệ thống sẽ làm giảm con số thực tế.' ELSE description END,
  specs = CASE WHEN specs = 'Dung lượng: 20 TB;Kết nối: USB 3.0;Kích thước: 3,5 inch;Kiểu lắp: Để bàn;Dòng ổ: Expansion Desktop;Mã linh kiện: STNP20000400;Công nghệ: HDD;Giao tiếp dữ liệu: USB;Kiểu lắp đặt: Ngoài máy;Nguồn điện: Adapter ngoài'
  THEN 'Dung lượng: 20 TB;Kết nối: USB 3.0;Kích thước: 3,5 inch;Kiểu lắp: Để bàn;Dòng ổ: Expansion Desktop;Mã linh kiện: STNP20000400;Công nghệ: HDD;Giao tiếp dữ liệu: USB;Kiểu lắp đặt: Ngoài máy;Nguồn điện: Adapter ngoài;Dung lượng danh định theo GB: 20000 GB' ELSE specs END
WHERE id = 432 AND sku = 'AK-432' AND name = 'Seagate Expansion Desktop 20TB';

UPDATE products SET
  description = CASE WHEN description = ('Seagate Expansion Portable USB-C 2TB dành 2 TB cho thư viện ảnh, phim hoặc bản sao lưu theo tuần. Ổ có kích thước 2,5 inch và dùng giao tiếp USB-C. Hãy kiểm tra cổng kết nối trên thiết bị nhận dữ liệu.

Với ảnh và video, bạn có thể chia thư mục theo năm hoặc dự án để tìm lại nhanh hơn. Hãy duy trì thêm một bản sao riêng cho những dữ liệu quan trọng và định kỳ kiểm tra khả năng mở tệp.') AND image='/catalog/433-1.webp' AND gallery='/catalog/433-2.webp,/catalog/433-3.webp,/catalog/views/433-4.webp,/catalog/views/433-5.webp'
  THEN '## [3] Cắm trực tiếp vào laptop USB-C
Phiên bản STNN của Expansion Portable giúp bỏ qua đầu chuyển khi sao lưu trên laptop chỉ có cổng USB-C. Kiểu đầu cắm là điểm cần phân biệt với bản USB-A.

## [5] 2,5 inch · USB-C
Mã STNN2000400 xác định phiên bản 2 TB dùng kết nối USB-C. Khi đưa vào bàn làm việc, cần tính thêm khoảng trống phía sau đầu cáp để dây không bị gập.

## [1] Dành chỗ cho ảnh RAW
Với ảnh trung bình 40 MB, ổ 2 TB tương đương khoảng 50000 tệp trước khi tính định dạng và dữ liệu đi kèm. Từng máy ảnh sẽ tạo tệp có dung lượng khác nhau.' ELSE description END,
  specs = CASE WHEN specs = 'Dung lượng: 2 TB;Kết nối: USB-C;Kích thước: 2,5 inch;Kiểu lắp: Di động;Dòng ổ: Expansion Portable USB-C;Mã linh kiện: STNN2000400;Công nghệ: HDD;Giao tiếp dữ liệu: USB;Kiểu lắp đặt: Ngoài máy;Nguồn điện: Qua USB'
  THEN 'Dung lượng: 2 TB;Kết nối: USB-C;Kích thước: 2,5 inch;Kiểu lắp: Di động;Dòng ổ: Expansion Portable USB-C;Mã linh kiện: STNN2000400;Công nghệ: HDD;Giao tiếp dữ liệu: USB;Kiểu lắp đặt: Ngoài máy;Nguồn điện: Qua USB;Dung lượng danh định theo GB: 2000 GB' ELSE specs END
WHERE id = 433 AND sku = 'AK-433' AND name = 'Seagate Expansion Portable USB-C 2TB';

UPDATE products SET
  description = CASE WHEN description = ('Seagate One Touch Desktop USB-C 8TB dành 8 TB cho thư viện ảnh, phim hoặc bản sao lưu theo tuần. Ổ có kích thước 3,5 inch và dùng giao tiếp USB-C. Hãy kiểm tra cổng kết nối trên thiết bị nhận dữ liệu.

Với ảnh và video, bạn có thể chia thư mục theo năm hoặc dự án để tìm lại nhanh hơn. Hãy duy trì thêm một bản sao riêng cho những dữ liệu quan trọng và định kỳ kiểm tra khả năng mở tệp.') AND image='/catalog/434-1.webp' AND gallery='/catalog/434-2.webp,/catalog/434-3.webp,/catalog/views/434-4.webp,/catalog/views/434-5.webp'
  THEN '## [4] Điểm sao lưu cố định qua USB-C
One Touch Desktop 8 TB cho phép nối lại kho dự án sau mỗi lần mang laptop về bàn làm việc. Bộ nguồn ngoài cấp điện riêng cho ổ 3,5 inch.

## [5] 3,5 inch · USB-C
Mã STNB8000400 xác định phiên bản 8 TB dùng kết nối USB-C. Khi đưa vào bàn làm việc, cần tính thêm khoảng trống phía sau đầu cáp để dây không bị gập.

## [1] Lưu trữ 8 TB
Nếu mỗi dự án chiếm 25 GB, dung lượng danh định tương đương khoảng 320 dự án. Định dạng ổ và dữ liệu hệ thống sẽ làm giảm con số thực tế.' ELSE description END,
  specs = CASE WHEN specs = 'Dung lượng: 8 TB;Kết nối: USB-C;Kích thước: 3,5 inch;Kiểu lắp: Để bàn;Dòng ổ: One Touch Desktop;Mã linh kiện: STNB8000400;Công nghệ: HDD;Giao tiếp dữ liệu: USB;Kiểu lắp đặt: Ngoài máy;Nguồn điện: Adapter ngoài'
  THEN 'Dung lượng: 8 TB;Kết nối: USB-C;Kích thước: 3,5 inch;Kiểu lắp: Để bàn;Dòng ổ: One Touch Desktop;Mã linh kiện: STNB8000400;Công nghệ: HDD;Giao tiếp dữ liệu: USB;Kiểu lắp đặt: Ngoài máy;Nguồn điện: Adapter ngoài;Dung lượng danh định theo GB: 8000 GB' ELSE specs END
WHERE id = 434 AND sku = 'AK-434' AND name = 'Seagate One Touch Desktop USB-C 8TB';

UPDATE products SET
  description = CASE WHEN description = ('Bộ nguồn ATX cấp điện cho dàn máy có card đồ họa rời. Dây gắn liền giúp bạn nhận biết ngay các đầu cấp điện có sẵn khi lắp máy.

Hãy chừa chỗ phía sau khay bo mạch để bó gọn các dây chưa dùng và giữ lối gió thông thoáng.

Khi chọn nguồn, hãy tính cả CPU, card đồ họa, ổ đĩa và quạt. Chứng nhận hiệu suất cho biết mức chuyển đổi điện năng ở các mức tải, còn số đầu cắm quyết định thiết bị nào có thể kết nối.') AND image='/catalog/313-1.webp' AND gallery='/catalog/313-2.webp,/catalog/313-3.webp,/catalog/views/313-4.webp,/catalog/views/313-5.webp'
  THEN '## [3] Nguồn phổ thông cho máy ATX
MAG A650BN có sẵn toàn bộ dây nguồn. Khi lắp PC 650 W, có thể gom nhánh dây chưa dùng vào khoang dưới để giữ đường hút gió thông thoáng.

## [4] 650 W · 80 Plus Bronze
Với một cấu hình cần 400 W đầu ra, tải tương đương khoảng 62% công suất danh định. Chứng nhận 80 Plus Bronze mô tả hiệu suất chuyển đổi ở các mức tải quy định.

## [1] Bố trí đường cấp điện
MSI MAG A650BN 650W dùng đầu ATX 24 chân cho bo mạch. Với bộ cáp cố định, nên dành riêng một khoảng phía sau khay bo mạch để thu gọn đầu dây thừa.' ELSE description END,
  specs = CASE WHEN specs = 'Công suất: 650 W;Hiệu suất: 80 Plus Bronze;Kích thước: ATX;Dây nguồn: Gắn liền;Đầu vào: 100–240 V;Quạt: 120 mm;Màu: Đen;Kiểu lắp: ATX;Làm mát: Quạt chủ động'
  THEN 'Công suất: 650 W;Hiệu suất: 80 Plus Bronze;Kích thước: ATX;Dây nguồn: Gắn liền;Đầu vào: 100–240 V;Quạt: 120 mm;Màu: Đen;Kiểu lắp: ATX;Làm mát: Quạt chủ động;Đầu cấp nguồn chính: ATX 24 chân' ELSE specs END
WHERE id = 313 AND sku = 'AK-313' AND name = 'MSI MAG A650BN 650W';

UPDATE products SET
  description = CASE WHEN description = ('CX650 có quạt 120 mm và cáp bọc lưới màu đen. Công suất liên tục 650 W là mốc để tính nhu cầu cấp điện của cả hệ thống.

Đối chiếu số đầu EPS và PCIe với yêu cầu của bo mạch và card màn hình trước khi đặt mua.

Khi chọn nguồn, hãy tính cả CPU, card đồ họa, ổ đĩa và quạt. Chứng nhận hiệu suất cho biết mức chuyển đổi điện năng ở các mức tải, còn số đầu cắm quyết định thiết bị nào có thể kết nối.') AND image='/catalog/314-1.webp' AND gallery='/catalog/314-2.webp,/catalog/314-3.webp,/catalog/views/314-4.webp,/catalog/views/314-5.webp'
  THEN '## [3] Tản nhiệt bằng quạt 120 mm
CX650 dùng quạt nằm trên mặt rộng của bộ nguồn. Với case có lưới lọc dưới đáy, hướng quạt về phía lưới giúp nguồn lấy luồng khí riêng.

## [4] Mức tải khi chơi game
Một máy cần 325 W đầu ra sử dụng một nửa công suất CX650. Mức điện lấy từ ổ cắm sẽ cao hơn do có hao hụt trong khâu chuyển đổi.

## [1] Bố trí đường cấp điện
Corsair CX650 650W Bronze dùng đầu ATX 24 chân cho bo mạch. Với bộ cáp cố định, nên dành riêng một khoảng phía sau khay bo mạch để thu gọn đầu dây thừa.' ELSE description END,
  specs = CASE WHEN specs = 'Công suất: 650 W;Hiệu suất: 80 Plus Bronze;Kích thước: ATX;Dây nguồn: Gắn liền;Quạt: 120 mm;Đầu vào: 100–240 V;Mã linh kiện: CP-9020278-NA;Màu: Đen;Kiểu lắp: ATX;Làm mát: Quạt chủ động;Phiên bản ATX12V: V2.31'
  THEN 'Công suất: 650 W;Hiệu suất: 80 Plus Bronze;Kích thước: ATX;Dây nguồn: Gắn liền;Quạt: 120 mm;Đầu vào: 100–240 V;Mã linh kiện: CP-9020278-NA;Màu: Đen;Kiểu lắp: ATX;Làm mát: Quạt chủ động;Phiên bản ATX12V: V2.31;Đầu cấp nguồn chính: ATX 24 chân' ELSE specs END
WHERE id = 314 AND sku = 'AK-314' AND name = 'Corsair CX650 650W Bronze';

UPDATE products SET
  description = CASE WHEN description = ('be quiet! Pure Power 13 M 1000W cấp công suất 1000 W cho máy bàn và đạt chứng nhận 80 Plus Gold. Dải điện áp đầu vào là 100–240 V. Thiết kế cáp rời giúp bạn chỉ lắp những dây cần thiết cho cấu hình hiện tại.

Khi chọn nguồn, hãy tính cả CPU, card đồ họa, ổ đĩa và quạt. Chứng nhận hiệu suất cho biết mức chuyển đổi điện năng ở các mức tải, còn số đầu cắm quyết định thiết bị nào có thể kết nối.') AND image='/catalog/435-1.webp' AND gallery='/catalog/435-2.webp,/catalog/435-3.webp,/catalog/views/435-4.webp,/catalog/views/435-5.webp'
  THEN '## [4] Chọn cáp theo từng linh kiện
Pure Power 13 M có bộ cáp rời cho cấu hình 1000 W. Bạn có thể đi dây CPU trước khi lắp két nước rồi mới nối các nhánh GPU và lưu trữ.

## [3] 1000 W · 80 Plus Gold
Với một cấu hình cần 400 W đầu ra, tải tương đương khoảng 40% công suất danh định. Chứng nhận 80 Plus Gold mô tả hiệu suất chuyển đổi ở các mức tải quy định.

## [1] Bố trí đường cấp điện
be quiet! Pure Power 13 M 1000W dùng đầu ATX 24 chân cho bo mạch. Cáp tháo rời cho phép giữ lại đúng các nhánh cần cho card, ổ đĩa và bộ điều khiển quạt.' ELSE description END,
  specs = CASE WHEN specs = 'Công suất: 1000 W;Hiệu suất: 80 Plus Gold;Kiểu dây: Tháo rời toàn bộ;Điện áp vào: 100–240 V;Chuẩn nguồn: ATX 3.1;Dòng sản phẩm: Pure Power 13 M;Loại thiết bị: Nguồn máy bàn;Kiểu lắp: ATX;Làm mát: Quạt chủ động'
  THEN 'Công suất: 1000 W;Hiệu suất: 80 Plus Gold;Kiểu dây: Tháo rời toàn bộ;Điện áp vào: 100–240 V;Chuẩn nguồn: ATX 3.1;Dòng sản phẩm: Pure Power 13 M;Loại thiết bị: Nguồn máy bàn;Kiểu lắp: ATX;Làm mát: Quạt chủ động;Đầu cấp nguồn chính: ATX 24 chân' ELSE specs END
WHERE id = 435 AND sku = 'AK-435' AND name = 'be quiet! Pure Power 13 M 1000W';

UPDATE products SET
  description = CASE WHEN description = ('ASUS TUF Gaming 1200W EVO cấp công suất 1200 W cho máy bàn và đạt chứng nhận 80 Plus Gold. Dải điện áp đầu vào là 100–240 V. Thiết kế cáp rời giúp bạn chỉ lắp những dây cần thiết cho cấu hình hiện tại.

Khi chọn nguồn, hãy tính cả CPU, card đồ họa, ổ đĩa và quạt. Chứng nhận hiệu suất cho biết mức chuyển đổi điện năng ở các mức tải, còn số đầu cắm quyết định thiết bị nào có thể kết nối.') AND image='/catalog/436-1.webp' AND gallery='/catalog/436-2.webp,/catalog/436-3.webp,/catalog/views/436-4.webp,/catalog/views/436-5.webp'
  THEN '## [4] Dành công suất cho máy nhiều tải
TUF Gaming 1200W EVO phù hợp khi CPU và GPU cùng chạy lâu trong tác vụ kết xuất. Bộ cáp tháo rời giúp phân tuyến các nhánh cấp điện riêng biệt.

## [1] 1200 W · 80 Plus Gold
Với một cấu hình cần 400 W đầu ra, tải tương đương khoảng 33% công suất danh định. Chứng nhận 80 Plus Gold mô tả hiệu suất chuyển đổi ở các mức tải quy định.

## [5] Bố trí đường cấp điện
ASUS TUF Gaming 1200W EVO dùng đầu ATX 24 chân cho bo mạch. Cáp tháo rời cho phép giữ lại đúng các nhánh cần cho card, ổ đĩa và bộ điều khiển quạt.' ELSE description END,
  specs = CASE WHEN specs = 'Công suất: 1200 W;Hiệu suất: 80 Plus Gold;Kiểu dây: Tháo rời toàn bộ;Điện áp vào: 100–240 V;Chuẩn nguồn: ATX;Dòng sản phẩm: TUF Gaming EVO;Loại thiết bị: Nguồn máy bàn;Kiểu lắp: ATX;Làm mát: Quạt chủ động'
  THEN 'Công suất: 1200 W;Hiệu suất: 80 Plus Gold;Kiểu dây: Tháo rời toàn bộ;Điện áp vào: 100–240 V;Chuẩn nguồn: ATX;Dòng sản phẩm: TUF Gaming EVO;Loại thiết bị: Nguồn máy bàn;Kiểu lắp: ATX;Làm mát: Quạt chủ động;Đầu cấp nguồn chính: ATX 24 chân' ELSE specs END
WHERE id = 436 AND sku = 'AK-436' AND name = 'ASUS TUF Gaming 1200W EVO';

UPDATE products SET
  description = CASE WHEN description = ('Cooler Master Elite Gold 850W cấp công suất 850 W cho máy bàn và đạt chứng nhận 80 Plus Gold. Dải điện áp đầu vào là 100–240 V. Thiết kế cáp rời giúp bạn chỉ lắp những dây cần thiết cho cấu hình hiện tại.

Khi chọn nguồn, hãy tính cả CPU, card đồ họa, ổ đĩa và quạt. Chứng nhận hiệu suất cho biết mức chuyển đổi điện năng ở các mức tải, còn số đầu cắm quyết định thiết bị nào có thể kết nối.') AND image='/catalog/437-1.webp' AND gallery='/catalog/437-2.webp,/catalog/views/437-3.webp,/catalog/views/437-4.webp,/catalog/views/437-5.webp'
  THEN '## [4] Đầu cắm tập trung ở mặt sau
Elite Gold 850W cho phép kết nối từng bó dây tại mặt cổng của nguồn. Đây là lợi thế khi cần tháo ổ hoặc thay card trong thùng máy chật.

## [1] 850 W · 80 Plus Gold
Với một cấu hình cần 400 W đầu ra, tải tương đương khoảng 47% công suất danh định. Chứng nhận 80 Plus Gold mô tả hiệu suất chuyển đổi ở các mức tải quy định.

## [3] Bố trí đường cấp điện
Cooler Master Elite Gold 850W dùng đầu ATX 24 chân cho bo mạch. Cáp tháo rời cho phép giữ lại đúng các nhánh cần cho card, ổ đĩa và bộ điều khiển quạt.' ELSE description END,
  specs = CASE WHEN specs = 'Công suất: 850 W;Hiệu suất: 80 Plus Gold;Kiểu dây: Tháo rời toàn bộ;Điện áp vào: 100–240 V;Chuẩn nguồn: ATX 3.1;Dòng sản phẩm: Elite Gold;Loại thiết bị: Nguồn máy bàn;Kiểu lắp: ATX;Làm mát: Quạt chủ động'
  THEN 'Công suất: 850 W;Hiệu suất: 80 Plus Gold;Kiểu dây: Tháo rời toàn bộ;Điện áp vào: 100–240 V;Chuẩn nguồn: ATX 3.1;Dòng sản phẩm: Elite Gold;Loại thiết bị: Nguồn máy bàn;Kiểu lắp: ATX;Làm mát: Quạt chủ động;Đầu cấp nguồn chính: ATX 24 chân' ELSE specs END
WHERE id = 437 AND sku = 'AK-437' AND name = 'Cooler Master Elite Gold 850W';

UPDATE products SET
  description = CASE WHEN description = ('FSP VIC BD 750W cấp công suất 750 W cho máy bàn và đạt chứng nhận 80 Plus Bronze. Dải điện áp đầu vào là 200–240 V. Dây gắn liền cần khoảng trống phía sau khay bo mạch để đi dây gọn gàng.

Khi chọn nguồn, hãy tính cả CPU, card đồ họa, ổ đĩa và quạt. Chứng nhận hiệu suất cho biết mức chuyển đổi điện năng ở các mức tải, còn số đầu cắm quyết định thiết bị nào có thể kết nối.') AND image='/catalog/438-1.webp' AND gallery='/catalog/438-2.webp,/catalog/438-3.webp,/catalog/views/438-4.webp,/catalog/views/438-5.webp'
  THEN '## [2] Cấu hình 750 W dùng điện 220 V
VIC BD có dải điện áp vào 200–240 V. Đây là thông số cần kiểm tra trước tiên khi so với các nguồn 750 W hỗ trợ dải điện áp rộng hơn.

## [3] 750 W · 80 Plus Bronze
Với một cấu hình cần 400 W đầu ra, tải tương đương khoảng 53% công suất danh định. Chứng nhận 80 Plus Bronze mô tả hiệu suất chuyển đổi ở các mức tải quy định.

## [1] Bố trí đường cấp điện
FSP VIC BD 750W dùng đầu ATX 24 chân cho bo mạch. Với bộ cáp cố định, nên dành riêng một khoảng phía sau khay bo mạch để thu gọn đầu dây thừa.' ELSE description END,
  specs = CASE WHEN specs = 'Công suất: 750 W;Hiệu suất: 80 Plus Bronze;Kiểu dây: Gắn liền;Điện áp vào: 200–240 V;Chuẩn nguồn: ATX;Dòng sản phẩm: VIC BD;Loại thiết bị: Nguồn máy bàn;Kiểu lắp: ATX;Làm mát: Quạt chủ động'
  THEN 'Công suất: 750 W;Hiệu suất: 80 Plus Bronze;Kiểu dây: Gắn liền;Điện áp vào: 200–240 V;Chuẩn nguồn: ATX;Dòng sản phẩm: VIC BD;Loại thiết bị: Nguồn máy bàn;Kiểu lắp: ATX;Làm mát: Quạt chủ động;Đầu cấp nguồn chính: ATX 24 chân' ELSE specs END
WHERE id = 438 AND sku = 'AK-438' AND name = 'FSP VIC BD 750W';

UPDATE products SET
  description = CASE WHEN description = ('Corsair RM850e 850W cấp công suất 850 W cho máy bàn và đạt chứng nhận 80 Plus Gold. Dải điện áp đầu vào là 100–240 V. Thiết kế cáp rời giúp bạn chỉ lắp những dây cần thiết cho cấu hình hiện tại.

Khi chọn nguồn, hãy tính cả CPU, card đồ họa, ổ đĩa và quạt. Chứng nhận hiệu suất cho biết mức chuyển đổi điện năng ở các mức tải, còn số đầu cắm quyết định thiết bị nào có thể kết nối.') AND image='/catalog/439-1.webp' AND gallery='/catalog/439-2.webp,/catalog/439-3.webp,/catalog/views/439-4.webp,/catalog/views/439-5.webp'
  THEN '## [2] Đi dây gọn cho cấu hình ATX 3.1
RM850e có mặt cổng rời và quạt đặt bên hông khối nguồn trong hình. Với máy dùng SSD M.2, bạn có thể bỏ bớt dây nguồn SATA nếu không có thiết bị dùng chung.

## [5] 850 W cho các đợt tải đồng thời
Nếu máy tiêu thụ 510 W ở đầu ra, RM850e vận hành ở khoảng 60% công suất. Phần còn lại dành cho lúc CPU và GPU cùng tăng tải.

## [4] Bố trí đường cấp điện
Corsair RM850e 850W dùng đầu ATX 24 chân cho bo mạch. Cáp tháo rời cho phép giữ lại đúng các nhánh cần cho card, ổ đĩa và bộ điều khiển quạt.' ELSE description END,
  specs = CASE WHEN specs = 'Công suất: 850 W;Hiệu suất: 80 Plus Gold;Kiểu dây: Tháo rời toàn bộ;Điện áp vào: 100–240 V;Chuẩn nguồn: ATX 3.1;Dòng sản phẩm: RMe;Loại thiết bị: Nguồn máy bàn;Kiểu lắp: ATX;Làm mát: Quạt chủ động'
  THEN 'Công suất: 850 W;Hiệu suất: 80 Plus Gold;Kiểu dây: Tháo rời toàn bộ;Điện áp vào: 100–240 V;Chuẩn nguồn: ATX 3.1;Dòng sản phẩm: RMe;Loại thiết bị: Nguồn máy bàn;Kiểu lắp: ATX;Làm mát: Quạt chủ động;Đầu cấp nguồn chính: ATX 24 chân' ELSE specs END
WHERE id = 439 AND sku = 'AK-439' AND name = 'Corsair RM850e 850W';

UPDATE products SET
  description = CASE WHEN description = ('MSI MAG A750BNL PCIE5 III cấp công suất 750 W cho máy bàn và đạt chứng nhận 80 Plus Bronze. Dải điện áp đầu vào là 100–240 V. Dây gắn liền cần khoảng trống phía sau khay bo mạch để đi dây gọn gàng.

Khi chọn nguồn, hãy tính cả CPU, card đồ họa, ổ đĩa và quạt. Chứng nhận hiệu suất cho biết mức chuyển đổi điện năng ở các mức tải, còn số đầu cắm quyết định thiết bị nào có thể kết nối.') AND image='/catalog/440-1.webp' AND gallery='/catalog/440-2.webp,/catalog/440-3.webp,/catalog/views/440-4.webp,/catalog/views/440-5.webp'
  THEN '## [2] Bộ dây cố định cho PC chơi game
MAG A750BNL PCIE5 III có các nhánh cáp đi ra từ cùng một phía. Nên tính đường luồn dây dài nhất từ khoang nguồn tới đầu cấp điện CPU trên đỉnh bo.

## [4] 750 W với chứng nhận Bronze
Một cấu hình dùng 450 W tương đương 60% công suất đầu ra của A750BNL. Điện dùng thực tế thay đổi khi chuyển từ màn hình chờ sang trò chơi nặng.

## [5] Bố trí đường cấp điện
MSI MAG A750BNL PCIE5 III dùng đầu ATX 24 chân cho bo mạch. Với bộ cáp cố định, nên dành riêng một khoảng phía sau khay bo mạch để thu gọn đầu dây thừa.' ELSE description END,
  specs = CASE WHEN specs = 'Công suất: 750 W;Hiệu suất: 80 Plus Bronze;Kiểu dây: Gắn liền;Điện áp vào: 100–240 V;Chuẩn nguồn: ATX;Dòng sản phẩm: MAG A750BNL;Loại thiết bị: Nguồn máy bàn;Kiểu lắp: ATX;Làm mát: Quạt chủ động'
  THEN 'Công suất: 750 W;Hiệu suất: 80 Plus Bronze;Kiểu dây: Gắn liền;Điện áp vào: 100–240 V;Chuẩn nguồn: ATX;Dòng sản phẩm: MAG A750BNL;Loại thiết bị: Nguồn máy bàn;Kiểu lắp: ATX;Làm mát: Quạt chủ động;Đầu cấp nguồn chính: ATX 24 chân' ELSE specs END
WHERE id = 440 AND sku = 'AK-440' AND name = 'MSI MAG A750BNL PCIE5 III';

UPDATE products SET
  description = CASE WHEN description = ('Mặt kính phía trước nối liền với mặt bên để bạn quan sát linh kiện từ hai phía. Khoang sau dành cho nguồn và dây cáp giữ phần trưng bày gọn gàng.

Tính cả chiều dày quạt khi bố trí két nước để tránh vướng đầu cấp điện và thanh RAM.

Trước khi lắp, hãy đo chiều dài card đồ họa và chiều cao bộ tản nhiệt. Nếu đặt két nước ở mặt trước, cần tính cả độ dày của két và quạt vào khoảng trống dành cho card.') AND image='/catalog/315-1.webp' AND gallery='/catalog/315-2.webp,/catalog/315-3.webp,/catalog/views/315-4.webp,/catalog/views/315-5.webp'
  THEN '## [1] Hai khoang sau lớp kính trắng
H9 Elite tách bộ nguồn và dây dẫn khỏi khu vực trưng bày bo mạch. Tấm kính cho phép quan sát cụm quạt và card từ cả phía trước lẫn cạnh bên.

## [4] Kích thước bo mạch
Khung NZXT H9 Elite White nhận các chuẩn ATX, Micro ATX, Mini ITX. Vị trí bắt vít và khoảng trống luồn dây thay đổi tùy chiều rộng của bo.

## [2] Khoang nguồn ATX
Phiên bản màu trắng dùng bộ nguồn ATX. Khi chọn độ dài cáp, hãy đo qua các lỗ đi dây sau khay bo thay vì đo đường thẳng qua mặt kính.' ELSE description END,
  specs = CASE WHEN specs = 'Kiểu dáng: Mid Tower;Bo mạch: ATX, Micro ATX, Mini ITX;Chất liệu: Thép và kính;Khoang máy: Hai khoang;Nguồn: ATX;Khối lượng: 13,1 kg;Màu: Trắng;Kích thước: 495 × 290 × 466 mm;Chiều dài GPU tối đa: 435 mm'
  THEN 'Kiểu dáng: Mid Tower;Bo mạch: ATX, Micro ATX, Mini ITX;Chất liệu: Thép và kính;Khoang máy: Hai khoang;Nguồn: ATX;Khối lượng: 13,1 kg;Màu: Trắng;Kích thước: 495 × 290 × 466 mm;Chiều dài GPU tối đa: 435 mm;Vị trí nguồn: Khoang sau;Chiều cao tản CPU tối đa: 165 mm' ELSE specs END
WHERE id = 315 AND sku = 'AK-315' AND name = 'NZXT H9 Elite White';

UPDATE products SET
  description = CASE WHEN description = ('Mặt trước dạng lưới giúp đưa khí mát đến card đồ họa. Cửa kính bên hông cho phép quan sát linh kiện và đường đi dây.

Nếu gắn bộ tản nhiệt phía trước, hãy trừ phần không gian mà két và quạt chiếm khi chọn chiều dài card.

Trước khi lắp, hãy đo chiều dài card đồ họa và chiều cao bộ tản nhiệt. Nếu đặt két nước ở mặt trước, cần tính cả độ dày của két và quạt vào khoảng trống dành cho card.') AND image='/catalog/316-1.webp' AND gallery='/catalog/316-2.webp,/catalog/views/316-3.webp,/catalog/views/316-4.webp,/catalog/views/316-5.webp'
  THEN '## [3] Gió đi thẳng từ mặt lưới
5000D Airflow White dẫn gió từ phía trước qua khu vực GPU. Khoảng lắp card 420 mm cần trừ đi phần không gian bị chiếm nếu bổ sung két nước trước.

## [4] Kích thước bo mạch
Khung Corsair 5000D Airflow White nhận các chuẩn ATX, Micro ATX, Mini ITX. Vị trí bắt vít và khoảng trống luồn dây thay đổi tùy chiều rộng của bo.

## [5] Khoang lắp nguồn ATX
Nguồn nằm tách khỏi vùng lắp bo mạch. Trước khi cố định bộ nguồn, có thể luồn dây CPU qua lỗ phía trên để tránh vướng tản khí cao.' ELSE description END,
  specs = CASE WHEN specs = 'Kiểu dáng: Mid Tower;Chất liệu: Thép và kính;Chiều dài GPU tối đa: 420 mm;Nguồn: ATX;Mặt trước: Lưới thoáng;Mã linh kiện: CC-9011211-WW;Màu: Trắng;Kích thước case: 520 x 230 x 505 mm;Chiều cao tản CPU tối đa: 170 mm'
  THEN 'Kiểu dáng: Mid Tower;Chất liệu: Thép và kính;Chiều dài GPU tối đa: 420 mm;Nguồn: ATX;Mặt trước: Lưới thoáng;Mã linh kiện: CC-9011211-WW;Màu: Trắng;Kích thước case: 520 x 230 x 505 mm;Chiều cao tản CPU tối đa: 170 mm;Bo mạch hỗ trợ: ATX, Micro ATX, Mini ITX' ELSE specs END
WHERE id = 316 AND sku = 'AK-316' AND name = 'Corsair 5000D Airflow White';

UPDATE products SET
  description = CASE WHEN description = ('DeepCool CG540 4F có mặt bên bằng kính cường lực để quan sát linh kiện và hệ thống đèn bên trong. Vỏ hỗ trợ bo mạch ATX, Micro ATX, Mini ITX và dùng bộ nguồn chuẩn ATX.

Trước khi lắp, hãy đo chiều dài card đồ họa và chiều cao bộ tản nhiệt. Nếu đặt két nước ở mặt trước, cần tính cả độ dày của két và quạt vào khoảng trống dành cho card.') AND image='/catalog/441-1.webp' AND gallery='/catalog/441-2.webp,/catalog/441-3.webp,/catalog/views/441-4.webp,/catalog/views/441-5.webp'
  THEN '## [4] Mặt trước với ba vị trí quạt
CG540 4F bố trí hàng quạt dọc phía trước và quạt thoát phía sau. Qua kính bên, bạn có thể kiểm tra dây có vướng đường gió hay không.

## [3] Kích thước bo mạch
Khung DeepCool CG540 4F nhận các chuẩn ATX, Micro ATX, Mini ITX. Vị trí bắt vít và khoảng trống luồn dây thay đổi tùy chiều rộng của bo.

## [5] Khoang nguồn ATX
Phiên bản màu đen dùng bộ nguồn ATX. Khi chọn độ dài cáp, hãy đo qua các lỗ đi dây sau khay bo thay vì đo đường thẳng qua mặt kính.' ELSE description END,
  specs = CASE WHEN specs = 'Màu: Đen;Bo mạch hỗ trợ: ATX, Micro ATX, Mini ITX;Kiểu nguồn: ATX;Mặt bên: Kính cường lực;Khung: Thép;Dòng máy: CG540;Vị trí nguồn: Phía dưới;Kích thước case: 470 x 220 x 490 mm;Trọng lượng: 7.5Kg'
  THEN 'Màu: Đen;Bo mạch hỗ trợ: ATX, Micro ATX, Mini ITX;Kiểu nguồn: ATX;Mặt bên: Kính cường lực;Khung: Thép;Dòng máy: CG540;Vị trí nguồn: Phía dưới;Kích thước case: 470 x 220 x 490 mm;Trọng lượng: 7.5Kg;Chất liệu: Thép, Kính cường lực, Nhựa ABS;Khe mở rộng: 7 khe;Kích thước: 455×230×470mm(L×W×H)' ELSE specs END
WHERE id = 441 AND sku = 'AK-441' AND name = 'DeepCool CG540 4F';

UPDATE products SET
  description = CASE WHEN description = ('ASUS ROG Hyperion GR701 có mặt bên bằng kính cường lực để quan sát linh kiện và hệ thống đèn bên trong. Vỏ hỗ trợ bo mạch E-ATX, ATX, Micro ATX, Mini ITX và dùng bộ nguồn chuẩn ATX.

Trước khi lắp, hãy đo chiều dài card đồ họa và chiều cao bộ tản nhiệt. Nếu đặt két nước ở mặt trước, cần tính cả độ dày của két và quạt vào khoảng trống dành cho card.') AND image='/catalog/442-1.webp' AND gallery='/catalog/442-2.webp,/catalog/442-3.webp,/catalog/views/442-4.webp,/catalog/views/442-5.webp'
  THEN '## [4] Không gian cho bo E-ATX
ROG Hyperion GR701 có khung lớn để đặt bo rộng và card dài. Khi bố trí góc máy, hãy để thêm khoảng trống bên hông cho thao tác mở kính.

## [5] Kích thước bo mạch
Khung ASUS ROG Hyperion GR701 nhận các chuẩn E-ATX, ATX, Micro ATX, Mini ITX. Vị trí bắt vít và khoảng trống luồn dây thay đổi tùy chiều rộng của bo.

## [1] Khoảng lắp card 460 mm
Với một card dài 350 mm, khoảng chênh danh định là 110 mm. Nếu lắp thêm linh kiện phía trước, cần đo lại từ mặt gá card đến vật cản gần nhất.' ELSE description END,
  specs = CASE WHEN specs = 'Màu: Đen;Bo mạch hỗ trợ: E-ATX, ATX, Micro ATX, Mini ITX;Kiểu nguồn: ATX;Mặt bên: Kính cường lực;Khung: Thép và nhôm;Dòng máy: ROG Hyperion;Vị trí nguồn: Phía dưới;Kích thước case: 659 x 268 x 639 mm;Chiều dài GPU tối đa: 460 mm'
  THEN 'Màu: Đen;Bo mạch hỗ trợ: E-ATX, ATX, Micro ATX, Mini ITX;Kiểu nguồn: ATX;Mặt bên: Kính cường lực;Khung: Thép và nhôm;Dòng máy: ROG Hyperion;Vị trí nguồn: Phía dưới;Kích thước case: 659 x 268 x 639 mm;Chiều dài GPU tối đa: 460 mm;Chất liệu: Thép, Kính cường lực, Nhôm;Kích thước: Mid Tower;Cổng kết nối: 4 x USB 3.2 Gen1 2 x USB 3.2 Gen 2x2 (Type-C) 1 x Headphone + Microphone' ELSE specs END
WHERE id = 442 AND sku = 'AK-442' AND name = 'ASUS ROG Hyperion GR701';

UPDATE products SET
  description = CASE WHEN description = ('Thermaltake View 300 MX Snow có mặt bên bằng kính cường lực để quan sát linh kiện và hệ thống đèn bên trong. Vỏ hỗ trợ bo mạch E-ATX, ATX, Micro ATX, Mini ITX và dùng bộ nguồn chuẩn ATX.

Trước khi lắp, hãy đo chiều dài card đồ họa và chiều cao bộ tản nhiệt. Nếu đặt két nước ở mặt trước, cần tính cả độ dày của két và quạt vào khoảng trống dành cho card.') AND image='/catalog/443-1.webp' AND gallery='/catalog/443-3.webp,/catalog/views/443-3.webp,/catalog/views/443-4.webp,/catalog/views/443-5.webp'
  THEN '## [2] Khung trắng làm nền cho ánh sáng
View 300 MX Snow để lộ cụm quạt lớn qua mặt trước. Phần khung sáng màu giúp hiệu ứng đèn hiện rõ cả khi đặt máy cạnh màn hình.

## [4] Kích thước bo mạch
Khung Thermaltake View 300 MX Snow nhận các chuẩn E-ATX, ATX, Micro ATX, Mini ITX. Vị trí bắt vít và khoảng trống luồn dây thay đổi tùy chiều rộng của bo.

## [1] Giấu cáp dưới khoang chính
Nguồn ATX nằm ở đáy View 300 MX Snow. Cáp chạy sau khay bo giúp mặt kính phía trước và bên hông ít bị che bởi bó dây đen.' ELSE description END,
  specs = CASE WHEN specs = 'Màu: Trắng;Bo mạch hỗ trợ: E-ATX, ATX, Micro ATX, Mini ITX;Kiểu nguồn: ATX;Mặt bên: Kính cường lực;Khung: Thép;Dòng máy: View 300 MX;Vị trí nguồn: Phía dưới;Kích thước case: 505 x 230 x 506 mm;Trọng lượng: 10.4 kg / 22.9 lbs.'
  THEN 'Màu: Trắng;Bo mạch hỗ trợ: E-ATX, ATX, Micro ATX, Mini ITX;Kiểu nguồn: ATX;Mặt bên: Kính cường lực;Khung: Thép;Dòng máy: View 300 MX;Vị trí nguồn: Phía dưới;Kích thước case: 505 x 230 x 506 mm;Trọng lượng: 10.4 kg / 22.9 lbs.;Chất liệu: Kính cường lực, Thép SPCC, Nhựa ABS;Khe mở rộng: 7 (Thiết kế được cấp bằng sáng chế có thể xoay);Chiều cao tản nhiệt CPU: 175mm' ELSE specs END
WHERE id = 443 AND sku = 'AK-443' AND name = 'Thermaltake View 300 MX Snow';

UPDATE products SET
  description = CASE WHEN description = ('Corsair 7000D Airflow Black có mặt bên bằng kính cường lực để quan sát linh kiện và hệ thống đèn bên trong. Vỏ hỗ trợ bo mạch E-ATX, ATX, Micro ATX, Mini ITX và dùng bộ nguồn chuẩn ATX.

Trước khi lắp, hãy đo chiều dài card đồ họa và chiều cao bộ tản nhiệt. Nếu đặt két nước ở mặt trước, cần tính cả độ dày của két và quạt vào khoảng trống dành cho card.') AND image='/catalog/444-1.webp' AND gallery='/catalog/444-2.webp,/catalog/444-3.webp,/catalog/views/444-4.webp,/catalog/views/444-5.webp'
  THEN '## [2] Dư chỗ cho hệ thống tản nhiệt
7000D Airflow có khoang chính rộng và các mặt lưới thoáng. Người lắp nhiều quạt có thể tách đường khí vào ở mặt trước và khí thải ở nóc.

## [5] Kích thước bo mạch
Khung Corsair 7000D Airflow Black nhận các chuẩn E-ATX, ATX, Micro ATX, Mini ITX. Vị trí bắt vít và khoảng trống luồn dây thay đổi tùy chiều rộng của bo.

## [4] Tách luồng khí của nguồn
Khi đặt nguồn ATX phía dưới 7000D, hãy giữ phần hút gió dưới đáy thông thoáng. Chân đế tạo khoảng cách giữa lưới đáy và bề mặt đặt máy.' ELSE description END,
  specs = CASE WHEN specs = 'Màu: Đen;Bo mạch hỗ trợ: E-ATX, ATX, Micro ATX, Mini ITX;Kiểu nguồn: ATX;Mặt bên: Kính cường lực;Khung: Thép;Dòng máy: 7000D Airflow;Vị trí nguồn: Phía dưới;Kích thước case: 550 x 230 x 520 mm;Trọng lượng: 18.7kg'
  THEN 'Màu: Đen;Bo mạch hỗ trợ: E-ATX, ATX, Micro ATX, Mini ITX;Kiểu nguồn: ATX;Mặt bên: Kính cường lực;Khung: Thép;Dòng máy: 7000D Airflow;Vị trí nguồn: Phía dưới;Kích thước case: 550 x 230 x 520 mm;Trọng lượng: 18.7kg;Chất liệu: Thép, Kính cường lực, Nhựa' ELSE specs END
WHERE id = 444 AND sku = 'AK-444' AND name = 'Corsair 7000D Airflow Black';

UPDATE products SET
  description = CASE WHEN description = ('NZXT H5 Flow Black H51 có mặt bên bằng kính cường lực để quan sát linh kiện và hệ thống đèn bên trong. Vỏ hỗ trợ bo mạch ATX, Micro ATX, Mini ITX và dùng bộ nguồn chuẩn ATX.

Trước khi lắp, hãy đo chiều dài card đồ họa và chiều cao bộ tản nhiệt. Nếu đặt két nước ở mặt trước, cần tính cả độ dày của két và quạt vào khoảng trống dành cho card.') AND image='/catalog/445-1.webp' AND gallery='/catalog/445-2.webp,/catalog/445-3.webp,/catalog/views/445-4.webp,/catalog/views/445-5.webp'
  THEN '## [3] Hướng gió về phía card đồ họa
H5 Flow H51 có vị trí quạt nghiêng dưới khoang chính. Góc đặt này đưa luồng gió từ phía dưới tới khu vực quạt hút của GPU.

## [5] Kích thước bo mạch
Khung NZXT H5 Flow Black H51 nhận các chuẩn ATX, Micro ATX, Mini ITX. Vị trí bắt vít và khoảng trống luồn dây thay đổi tùy chiều rộng của bo.

## [2] Đi cáp quanh quạt đáy
Khoang nguồn phía dưới H5 Flow nằm gần đường gió của quạt nghiêng. Gom dây về phía sau trước khi đóng nắp giúp chừa khoảng trống cho quạt.' ELSE description END,
  specs = CASE WHEN specs = 'Màu: Đen;Bo mạch hỗ trợ: ATX, Micro ATX, Mini ITX;Kiểu nguồn: ATX;Mặt bên: Kính cường lực;Khung: Thép;Dòng máy: H5 Flow;Vị trí nguồn: Phía dưới;Kích thước case: 464 x 227 x 448 mm;Trọng lượng: 7.01 kg'
  THEN 'Màu: Đen;Bo mạch hỗ trợ: ATX, Micro ATX, Mini ITX;Kiểu nguồn: ATX;Mặt bên: Kính cường lực;Khung: Thép;Dòng máy: H5 Flow;Vị trí nguồn: Phía dưới;Kích thước case: 464 x 227 x 448 mm;Trọng lượng: 7.01 kg;Chất liệu: Thép, Kính cường lực;Khe mở rộng: Tiêu chuẩn: 7 Thẳng đứng: 0;Kích thước: H = 464 mm (Có chân) W = 227 mm D = 446 mm;Cổng kết nối: 1 x USB 3.2 Gen 1 Type-A 1 x USB 3.2 Gen 2 Type-C 1 x Headset Audio Jack' ELSE specs END
WHERE id = 445 AND sku = 'AK-445' AND name = 'NZXT H5 Flow Black H51';

UPDATE products SET
  description = CASE WHEN description = ('Lian Li O11 Dynamic Mini Snow có mặt bên bằng kính cường lực để quan sát linh kiện và hệ thống đèn bên trong. Vỏ hỗ trợ bo mạch ATX, Micro ATX, Mini ITX và dùng bộ nguồn chuẩn SFX hoặc SFX-L.

Trước khi lắp, hãy đo chiều dài card đồ họa và chiều cao bộ tản nhiệt. Nếu đặt két nước ở mặt trước, cần tính cả độ dày của két và quạt vào khoảng trống dành cho card.') AND image='/catalog/446-1.webp' AND gallery='/catalog/446-2.webp,/catalog/446-3.webp,/catalog/views/446-4.webp,/catalog/views/446-5.webp'
  THEN '## [3] Thân máy nhỏ với nguồn SFX
O11 Dynamic Mini Snow giấu nguồn ở khoang sau để dành diện tích cho bo mạch. Khi chuyển từ case ATX cũ, hãy kiểm tra nguồn có đúng cỡ SFX hoặc SFX-L.

## [1] Kích thước bo mạch
Khung Lian Li O11 Dynamic Mini Snow nhận các chuẩn ATX, Micro ATX, Mini ITX. Vị trí bắt vít và khoảng trống luồn dây thay đổi tùy chiều rộng của bo.

## [5] Khoang nguồn SFX hoặc SFX-L
Phiên bản màu trắng dùng bộ nguồn SFX hoặc SFX-L. Khi chọn độ dài cáp, hãy đo qua các lỗ đi dây sau khay bo thay vì đo đường thẳng qua mặt kính.' ELSE description END,
  specs = CASE WHEN specs = 'Màu: Trắng;Bo mạch hỗ trợ: ATX, Micro ATX, Mini ITX;Kiểu nguồn: SFX hoặc SFX-L;Mặt bên: Kính cường lực;Khung: Thép;Dòng máy: O11 Dynamic Mini;Vị trí nguồn: Khoang sau;Kích thước case: 200 x 380 x 400 mm;Chiều cao tản CPU tối đa: 170 mm'
  THEN 'Màu: Trắng;Bo mạch hỗ trợ: ATX, Micro ATX, Mini ITX;Kiểu nguồn: SFX hoặc SFX-L;Mặt bên: Kính cường lực;Khung: Thép;Dòng máy: O11 Dynamic Mini;Vị trí nguồn: Khoang sau;Kích thước case: 200 x 380 x 400 mm;Chiều cao tản CPU tối đa: 170 mm;Chất liệu: Thép, Kính cường lực;Khe mở rộng: 3 hoặc 5 hoặc 7 (phụ thuộc vào bảng điều khiển phía sau);Kích thước: (D)420mm X (W)269.5mm X (H)380mm ( Dài X Rộng X Cao)' ELSE specs END
WHERE id = 446 AND sku = 'AK-446' AND name = 'Lian Li O11 Dynamic Mini Snow';

UPDATE products SET
  description = CASE WHEN description = ('Ba tiêu cự Leica cho phép chuyển từ cảnh phố rộng sang chân dung mà không cần di chuyển nhiều. Bộ nhớ 512 GB hữu ích khi quay nhiều đoạn video trong một chuyến đi.

Tần số làm mới tối đa 144 Hz phụ thuộc ứng dụng. Để sạc ở công suất cao nhất, cần dùng bộ sạc và cáp tương thích.

Khi chụp liên tục hoặc quay video độ phân giải cao, bộ nhớ trong sẽ đầy nhanh hơn khi chỉ dùng ứng dụng nhắn tin. Bạn có thể chuyển video gốc sang máy tính và giữ bản nhẹ hơn trên điện thoại.') AND image='/catalog/317-1.webp' AND gallery='/catalog/317-2.webp,/catalog/317-3.webp,/catalog/views/317-4.webp,/catalog/views/317-5.webp'
  THEN '## [3] Từ toàn cảnh tới chân dung Leica
Ba camera sau cho phép đổi tiêu cự khi đứng cùng một vị trí. Khi quay video ngoài trời, bộ nhớ 512 GB giúp bạn giữ nhiều lần quay để lựa chọn sau.

## [4] 12 GB RAM · 512 GB lưu trữ
Dimensity 9300+ đảm nhiệm xử lý ứng dụng. RAM giữ phiên làm việc đang mở, còn bộ nhớ 512 GB chứa ảnh, video và dữ liệu ngoại tuyến sau khi tắt máy.

## [5] Hai cách nạp pin
Pin 5000 mAh hỗ trợ sạc dây tới 120 W hoặc sạc không dây 50 W. Dùng bộ sạc và cáp tương thích khi cần nạp nhanh trước khi ra ngoài.' ELSE description END,
  specs = CASE WHEN specs = 'Vi xử lý: Dimensity 9300+;RAM: 12 GB;Bộ nhớ: 512 GB;Màn hình: AMOLED 6,67 inch;Tần số: 144 Hz;Camera sau: 50 + 50 + 12 MP;Pin: 5000 mAh;Sạc có dây: 120 W;Sạc không dây: 50 W;Độ phân giải: 2712 × 1220;Camera trước: 32 MP;Bluetooth: 5.4;Kháng bụi và nước: IP68'
  THEN 'Vi xử lý: Dimensity 9300+;RAM: 12 GB;Bộ nhớ: 512 GB;Màn hình: AMOLED 6,67 inch;Tần số: 144 Hz;Camera sau: 50 + 50 + 12 MP;Pin: 5000 mAh;Sạc có dây: 120 W;Sạc không dây: 50 W;Độ phân giải: 2712 × 1220;Camera trước: 32 MP;Bluetooth: 5.4;Kháng bụi và nước: IP68;Loại RAM: LPDDR5X;Lưu trữ: UFS 4.0;GPU: Immortalis-G720 MC12;Wi-Fi: Wi-Fi 6;Quay video: Tới 8K 30 fps;Mạng di động: 5G' ELSE specs END
WHERE id = 317 AND sku = 'AK-317' AND name = 'Xiaomi 14T Pro 12GB/512GB';

UPDATE products SET
  description = CASE WHEN description = ('Màn hình 6,36 inch phù hợp với người thích thao tác bằng một tay. Tấm nền có thể giảm tần số quét khi đọc văn bản và tăng khi cuộn xem ảnh.

Máy hỗ trợ cả sạc có dây và sạc không dây. Phiên bản này dùng RAM LPDDR5X và bộ nhớ UFS 4.0.

Khi chụp liên tục hoặc quay video độ phân giải cao, bộ nhớ trong sẽ đầy nhanh hơn khi chỉ dùng ứng dụng nhắn tin. Bạn có thể chuyển video gốc sang máy tính và giữ bản nhẹ hơn trên điện thoại.') AND image='/catalog/318-1.webp' AND gallery='/catalog/318-2.webp,/catalog/views/318-3.webp,/catalog/views/318-4.webp,/catalog/views/318-5.webp'
  THEN '## [4] Hiệu năng trong thân máy 6,36 inch
Xiaomi 15 đặt Snapdragon 8 Elite sau màn hình nhỏ gọn. Dải quét 1–120 Hz cho phép giảm số lần làm mới khi bạn dừng lại đọc văn bản.

## [3] 12 GB RAM · 512 GB lưu trữ
Snapdragon 8 Elite đảm nhiệm xử lý ứng dụng. RAM giữ phiên làm việc đang mở, còn bộ nhớ 512 GB chứa ảnh, video và dữ liệu ngoại tuyến sau khi tắt máy.

## [1] Camera trước 32 MP
Bạn có thể dùng camera trước khi gọi video và đổi sang cụm sau để ghi lại khung cảnh. Cấu hình phía sau của Xiaomi 15 12GB/512GB gồm 50 + 50 + 50 MP.' ELSE description END,
  specs = CASE WHEN specs = 'Vi xử lý: Snapdragon 8 Elite;RAM: 12 GB;Bộ nhớ: 512 GB;Màn hình: AMOLED 6,36 inch;Tần số: 1–120 Hz;Pin: 5240 mAh;Sạc có dây: 90 W;Sạc không dây: 50 W;Lưu trữ: UFS 4.0;Độ phân giải: 2670 × 1200;Camera sau: 50 + 50 + 50 MP;Camera trước: 32 MP;Kháng bụi và nước: IP68'
  THEN 'Vi xử lý: Snapdragon 8 Elite;RAM: 12 GB;Bộ nhớ: 512 GB;Màn hình: AMOLED 6,36 inch;Tần số: 1–120 Hz;Pin: 5240 mAh;Sạc có dây: 90 W;Sạc không dây: 50 W;Lưu trữ: UFS 4.0;Độ phân giải: 2670 × 1200;Camera sau: 50 + 50 + 50 MP;Camera trước: 32 MP;Kháng bụi và nước: IP68;Loại RAM: LPDDR5X;GPU: Adreno 830;Mạng di động: 5G;Quay video: Tới 8K 30 fps' ELSE specs END
WHERE id = 318 AND sku = 'AK-318' AND name = 'Xiaomi 15 12GB/512GB';

UPDATE products SET
  description = CASE WHEN description = ('iPhone 16 Pro Max 256GB sử dụng chip Apple A18 Pro 6 nhân và 8 GB RAM để chuyển qua lại giữa camera, bản đồ và ứng dụng nhắn tin. Bộ nhớ 256 GB dành cho ứng dụng, video và album ảnh cá nhân.

Khi chụp liên tục hoặc quay video độ phân giải cao, bộ nhớ trong sẽ đầy nhanh hơn khi chỉ dùng ứng dụng nhắn tin. Bạn có thể chuyển video gốc sang máy tính và giữ bản nhẹ hơn trên điện thoại.') AND image='/catalog/447-1.webp' AND gallery='/catalog/447-2.webp,/catalog/views/447-3.webp,/catalog/views/447-4.webp,/catalog/views/447-5.webp'
  THEN '## [4] Khung ngắm rộng cho cảnh xa
Màn hình 6,9 inch của 16 Pro Max giúp quan sát bố cục khi dùng camera tele 5x. Nút Điều khiển camera nằm ngay trên cạnh máy để thao tác khi cầm ngang.

## [1] 8 GB RAM · 256 GB lưu trữ
Apple A18 Pro 6 nhân đảm nhiệm xử lý ứng dụng. RAM giữ phiên làm việc đang mở, còn bộ nhớ 256 GB chứa ảnh, video và dữ liệu ngoại tuyến sau khi tắt máy.

## [2] Camera trước 12 MP
Bạn có thể dùng camera trước khi gọi video và đổi sang cụm sau để ghi lại khung cảnh. Cấu hình phía sau của iPhone 16 Pro Max 256GB gồm camera chính 48 MP và camera phụ 48 MP, 12 MP.' ELSE description END,
  specs = CASE WHEN specs = 'Vi xử lý: Apple A18 Pro 6 nhân;RAM: 8 GB;Bộ nhớ: 256 GB;Công nghệ màn hình: OLED;Màn hình rộng: 6.9" - Tần số quét 120 Hz;Độ phân giải màn hình: Super Retina XDR (1320 x 2868 Pixels);Camera sau: Chính 48 MP & Phụ 48 MP, 12 MP;Camera trước: 12 MP;Hỗ trợ sạc tối đa: 20 W;Kháng nước, bụi: IP68;Mạng di động: Hỗ trợ 5G;SIM: 1 Nano SIM & 1 eSIM;Bluetooth: v5.3;Kích thước, khối lượng: Khối lượng 227g - Dày 8.25 mm - Dài 163 mm - Ngang 77.6 mm;Hệ điều hành: iOS 18;Chip đồ họa (GPU): Apple GPU 6 nhân;Danh bạ: Không giới hạn;Độ sáng tối đa: 2000 nits;Mặt kính cảm ứng: Kính cường lực Ceramic Shield;Dung lượng pin: 33 giờ'
  THEN 'Vi xử lý: Apple A18 Pro 6 nhân;RAM: 8 GB;Bộ nhớ: 256 GB;Công nghệ màn hình: OLED;Màn hình rộng: 6.9" - Tần số quét 120 Hz;Độ phân giải màn hình: Super Retina XDR (1320 x 2868 Pixels);Camera sau: Chính 48 MP & Phụ 48 MP, 12 MP;Camera trước: 12 MP;Kháng nước, bụi: IP68;Mạng di động: Hỗ trợ 5G;SIM: 1 Nano SIM & 1 eSIM;Bluetooth: v5.3;Kích thước, khối lượng: Khối lượng 227g - Dày 8.25 mm - Dài 163 mm - Ngang 77.6 mm;Hệ điều hành: iOS 18;Chip đồ họa (GPU): Apple GPU 6 nhân;Danh bạ: Không giới hạn;Độ sáng tối đa: 2000 nits;Mặt kính cảm ứng: Kính cường lực Ceramic Shield;Dung lượng pin: 33 giờ;Đèn Flash camera sau: Có;Loại pin: Li-Ion;Công nghệ pin: Sạc không dây, Sạc không dây MagSafe, Sạc ngược qua cáp, Sạc pin nhanh, Tiết kiệm pin;Bảo mật nâng cao: Mở khoá khuôn mặt Face ID;Chất liệu: Khung Titan & Mặt lưng kính cường lực;Thiết kế: Nguyên khối;Pin: Li-ion;Camera tele: Zoom quang 5×' ELSE specs END
WHERE id = 447 AND sku = 'AK-447' AND name = 'iPhone 16 Pro Max 256GB';

UPDATE products SET
  description = CASE WHEN description = ('iPhone 16 128GB sử dụng chip Apple A18 6 nhân và 8 GB RAM để chuyển qua lại giữa camera, bản đồ và ứng dụng nhắn tin. Bộ nhớ 128 GB dành cho ứng dụng, video và album ảnh cá nhân.

Khi chụp liên tục hoặc quay video độ phân giải cao, bộ nhớ trong sẽ đầy nhanh hơn khi chỉ dùng ứng dụng nhắn tin. Bạn có thể chuyển video gốc sang máy tính và giữ bản nhẹ hơn trên điện thoại.') AND image='/catalog/448-1.webp' AND gallery='/catalog/448-3.webp,/catalog/views/448-3.webp,/catalog/views/448-4.webp,/catalog/views/448-5.webp'
  THEN '## [4] Mở nhanh camera bằng một tay
Trên iPhone 16, nút Điều khiển camera cho phép mở khung ngắm từ cạnh máy. Cặp camera xếp dọc phía sau hỗ trợ ghi video không gian khi cầm ngang.

## [1] 8 GB RAM · 128 GB lưu trữ
Apple A18 6 nhân đảm nhiệm xử lý ứng dụng. RAM giữ phiên làm việc đang mở, còn bộ nhớ 128 GB chứa ảnh, video và dữ liệu ngoại tuyến sau khi tắt máy.

## [3] Camera trước 12 MP
Bạn có thể dùng camera trước khi gọi video và đổi sang cụm sau để ghi lại khung cảnh. Cấu hình phía sau của iPhone 16 128GB gồm camera chính 48 MP và camera phụ 12 MP.' ELSE description END,
  specs = CASE WHEN specs = 'Vi xử lý: Apple A18 6 nhân;RAM: 8 GB;Bộ nhớ: 128 GB;Công nghệ màn hình: OLED;Màn hình rộng: 6.1" - Tần số quét 60 Hz;Độ phân giải màn hình: Super Retina XDR (1179 x 2556 Pixels);Camera sau: Chính 48 MP & Phụ 12 MP;Camera trước: 12 MP;Hỗ trợ sạc tối đa: 20 W;Kháng nước, bụi: IP68;Mạng di động: Hỗ trợ 5G;SIM: 1 Nano SIM & 1 eSIM;Bluetooth: v5.3;Kích thước, khối lượng: Khối lượng 170g - Dày 7.8 mm - Dài 147.6 mm - Ngang 71.6 mm;Hệ điều hành: iOS 18;Chip đồ họa (GPU): Apple GPU 5 nhân;Danh bạ: Không giới hạn;Độ sáng tối đa: 2000 nits;Mặt kính cảm ứng: Kính cường lực Ceramic Shield'
  THEN 'Vi xử lý: Apple A18 6 nhân;RAM: 8 GB;Bộ nhớ: 128 GB;Công nghệ màn hình: OLED;Màn hình rộng: 6.1" - Tần số quét 60 Hz;Độ phân giải màn hình: Super Retina XDR (1179 x 2556 Pixels);Camera sau: Chính 48 MP & Phụ 12 MP;Camera trước: 12 MP;Kháng nước, bụi: IP68;Mạng di động: Hỗ trợ 5G;SIM: 1 Nano SIM & 1 eSIM;Bluetooth: v5.3;Kích thước, khối lượng: Khối lượng 170g - Dày 7.8 mm - Dài 147.6 mm - Ngang 71.6 mm;Hệ điều hành: iOS 18;Chip đồ họa (GPU): Apple GPU 5 nhân;Danh bạ: Không giới hạn;Độ sáng tối đa: 2000 nits;Mặt kính cảm ứng: Kính cường lực Ceramic Shield;Đèn Flash camera sau: Có;Loại pin: Li-Ion;Công nghệ pin: Sạc ngược qua cáp, Sạc không dây, Tiết kiệm pin, Sạc pin nhanh, Sạc không dây MagSafe;Bảo mật nâng cao: Mở khoá khuôn mặt Face ID;Dung lượng pin: 22 giờ;Chất liệu: Khung nhôm & Mặt lưng kính cường lực;Thiết kế: Nguyên khối;Nút điều khiển: Tác vụ và Điều khiển camera' ELSE specs END
WHERE id = 448 AND sku = 'AK-448' AND name = 'iPhone 16 128GB';

UPDATE products SET
  description = CASE WHEN description = ('iPhone 15 Pro 128GB sử dụng chip Apple A17 Pro 6 nhân và 8 GB RAM để chuyển qua lại giữa camera, bản đồ và ứng dụng nhắn tin. Bộ nhớ 128 GB dành cho ứng dụng, video và album ảnh cá nhân.

Khi chụp liên tục hoặc quay video độ phân giải cao, bộ nhớ trong sẽ đầy nhanh hơn khi chỉ dùng ứng dụng nhắn tin. Bạn có thể chuyển video gốc sang máy tính và giữ bản nhẹ hơn trên điện thoại.') AND image='/catalog/449-1.webp' AND gallery='/catalog/449-2.webp,/catalog/449-3.webp,/catalog/views/449-4.webp,/catalog/views/449-5.webp'
  THEN '## [5] Đổi chức năng ngay trên cạnh titan
iPhone 15 Pro có nút Tác vụ có thể gán cho ghi âm hoặc mở nhanh camera. Màn hình ProMotion 6,1 inch giữ kích thước máy gọn khi cầm dọc.

## [4] 8 GB RAM · 128 GB lưu trữ
Apple A17 Pro 6 nhân đảm nhiệm xử lý ứng dụng. RAM giữ phiên làm việc đang mở, còn bộ nhớ 128 GB chứa ảnh, video và dữ liệu ngoại tuyến sau khi tắt máy.

## [2] Camera trước 12 MP
Bạn có thể dùng camera trước khi gọi video và đổi sang cụm sau để ghi lại khung cảnh. Cấu hình phía sau của iPhone 15 Pro 128GB gồm camera chính 48 MP và camera phụ 12 MP, 12 MP.' ELSE description END,
  specs = CASE WHEN specs = 'Vi xử lý: Apple A17 Pro 6 nhân;RAM: 8 GB;Bộ nhớ: 128 GB;Công nghệ màn hình: OLED;Màn hình rộng: 6.1" - Tần số quét 120 Hz;Độ phân giải màn hình: Super Retina XDR (1179 x 2556 Pixels);Camera sau: Chính 48 MP & Phụ 12 MP, 12 MP;Camera trước: 12 MP;Hỗ trợ sạc tối đa: 20 W;Kháng nước, bụi: IP68;Mạng di động: Hỗ trợ 5G;SIM: 1 Nano SIM & 1 eSIM;Bluetooth: v5.3;Kích thước, khối lượng: Khối lượng 187g - Dày 8.25 mm - Dài 146.6 mm - Ngang 70.6 mm;Hệ điều hành: iOS 17;Tốc độ CPU: 3.78 GHz;Chip đồ họa (GPU): Apple GPU 6 nhân;Danh bạ: Không giới hạn;Độ sáng tối đa: 2000 nits;Mặt kính cảm ứng: Kính cường lực Ceramic Shield'
  THEN 'Vi xử lý: Apple A17 Pro 6 nhân;RAM: 8 GB;Bộ nhớ: 128 GB;Công nghệ màn hình: OLED;Màn hình rộng: 6.1" - Tần số quét 120 Hz;Độ phân giải màn hình: Super Retina XDR (1179 x 2556 Pixels);Camera sau: Chính 48 MP & Phụ 12 MP, 12 MP;Camera trước: 12 MP;Kháng nước, bụi: IP68;Mạng di động: Hỗ trợ 5G;SIM: 1 Nano SIM & 1 eSIM;Bluetooth: v5.3;Kích thước, khối lượng: Khối lượng 187g - Dày 8.25 mm - Dài 146.6 mm - Ngang 70.6 mm;Hệ điều hành: iOS 17;Tốc độ CPU: 3.78 GHz;Chip đồ họa (GPU): Apple GPU 6 nhân;Danh bạ: Không giới hạn;Độ sáng tối đa: 2000 nits;Mặt kính cảm ứng: Kính cường lực Ceramic Shield;Đèn Flash camera sau: Có;Loại pin: Li-Ion;Công nghệ pin: Sạc không dây, Sạc không dây MagSafe, Sạc ngược qua cáp, Sạc pin nhanh, Tiết kiệm pin;Bảo mật nâng cao: Mở khoá khuôn mặt Face ID;Dung lượng pin: 3274 mAh;Chất liệu: Khung Titan & Mặt lưng kính cường lực;Thiết kế: Nguyên khối;Vật liệu khung: Titan;Camera tele: Zoom quang 3×' ELSE specs END
WHERE id = 449 AND sku = 'AK-449' AND name = 'iPhone 15 Pro 128GB';

UPDATE products SET
  description = CASE WHEN description = ('iPhone 15 Plus 128GB sử dụng chip Apple A16 Bionic 6 nhân và 6 GB RAM để chuyển qua lại giữa camera, bản đồ và ứng dụng nhắn tin. Bộ nhớ 128 GB dành cho ứng dụng, video và album ảnh cá nhân.

Khi chụp liên tục hoặc quay video độ phân giải cao, bộ nhớ trong sẽ đầy nhanh hơn khi chỉ dùng ứng dụng nhắn tin. Bạn có thể chuyển video gốc sang máy tính và giữ bản nhẹ hơn trên điện thoại.') AND image='/catalog/450-1.webp' AND gallery='/catalog/450-2.webp,/catalog/views/450-3.webp,/catalog/views/450-4.webp,/catalog/views/450-5.webp'
  THEN '## [5] Khung hình lớn cho bản đồ
Bản Plus dùng tấm nền 6,7 inch để tên đường và hướng rẽ dễ đọc hơn. Dynamic Island giữ chỉ dẫn ở đầu màn hình khi bạn chuyển sang ứng dụng khác.

## [3] 6 GB RAM · 128 GB lưu trữ
Apple A16 Bionic 6 nhân đảm nhiệm xử lý ứng dụng. RAM giữ phiên làm việc đang mở, còn bộ nhớ 128 GB chứa ảnh, video và dữ liệu ngoại tuyến sau khi tắt máy.

## [4] Camera trước 12 MP
Bạn có thể dùng camera trước khi gọi video và đổi sang cụm sau để ghi lại khung cảnh. Cấu hình phía sau của iPhone 15 Plus 128GB gồm camera chính 48 MP và camera phụ 12 MP.' ELSE description END,
  specs = CASE WHEN specs = 'Vi xử lý: Apple A16 Bionic 6 nhân;RAM: 6 GB;Bộ nhớ: 128 GB;Công nghệ màn hình: OLED;Màn hình rộng: 6.7" - Tần số quét 60 Hz;Độ phân giải màn hình: Super Retina XDR (1290 x 2796 Pixels);Camera sau: Chính 48 MP & Phụ 12 MP;Camera trước: 12 MP;Hỗ trợ sạc tối đa: 20 W;Kháng nước, bụi: IP68;Mạng di động: Hỗ trợ 5G;SIM: 1 Nano SIM & 1 eSIM;Bluetooth: v5.3;Kích thước, khối lượng: Khối lượng 201g - Dày 7 mm - Dài 160 mm - Ngang 77 mm;Hệ điều hành: iOS 17;Tốc độ CPU: 3.46 GHz;Chip đồ họa (GPU): Apple GPU 5 nhân;Danh bạ: Không giới hạn;Độ sáng tối đa: 2000 nits'
  THEN 'Vi xử lý: Apple A16 Bionic 6 nhân;RAM: 6 GB;Bộ nhớ: 128 GB;Công nghệ màn hình: OLED;Màn hình rộng: 6.7" - Tần số quét 60 Hz;Độ phân giải màn hình: Super Retina XDR (1290 x 2796 Pixels);Camera sau: Chính 48 MP & Phụ 12 MP;Camera trước: 12 MP;Kháng nước, bụi: IP68;Mạng di động: Hỗ trợ 5G;SIM: 1 Nano SIM & 1 eSIM;Bluetooth: v5.3;Kích thước, khối lượng: Khối lượng 201g - Dày 7 mm - Dài 160 mm - Ngang 77 mm;Hệ điều hành: iOS 17;Tốc độ CPU: 3.46 GHz;Chip đồ họa (GPU): Apple GPU 5 nhân;Danh bạ: Không giới hạn;Độ sáng tối đa: 2000 nits;Đèn Flash camera sau: Có;Loại pin: Li-Ion;Công nghệ pin: Sạc pin nhanh, Sạc ngược qua cáp, Sạc không dây, Tiết kiệm pin, Sạc không dây MagSafe;Bảo mật nâng cao: Mở khoá khuôn mặt Face ID;Mặt kính cảm ứng: Kính cường lực Ceramic Shield;Dung lượng pin: 4383 mAh;Chất liệu: Khung nhôm & Mặt lưng kính cường lực;Thiết kế: Nguyên khối' ELSE specs END
WHERE id = 450 AND sku = 'AK-450' AND name = 'iPhone 15 Plus 128GB';

UPDATE products SET
  description = CASE WHEN description = ('Samsung Galaxy Z Fold6 256GB sử dụng chip Snapdragon 8 Gen 3 for Galaxy và 12 GB RAM để chuyển qua lại giữa camera, bản đồ và ứng dụng nhắn tin. Bộ nhớ 256 GB dành cho ứng dụng, video và album ảnh cá nhân.

Khi chụp liên tục hoặc quay video độ phân giải cao, bộ nhớ trong sẽ đầy nhanh hơn khi chỉ dùng ứng dụng nhắn tin. Bạn có thể chuyển video gốc sang máy tính và giữ bản nhẹ hơn trên điện thoại.') AND image='/catalog/451-1.webp' AND gallery='/catalog/451-2.webp,/catalog/451-3.webp,/catalog/views/451-4.webp,/catalog/views/451-5.webp'
  THEN '## [3] Mở ra thành hai vùng làm việc
Galaxy Z Fold6 cho phép xem nhanh tin nhắn khi gập và mở màn hình trong để đặt lịch cạnh email. Bạn có thể đối chiếu ngày hẹn mà không phải đổi cửa sổ.

## [5] 12 GB RAM · 256 GB lưu trữ
Snapdragon 8 Gen 3 for Galaxy đảm nhiệm xử lý ứng dụng. RAM giữ phiên làm việc đang mở, còn bộ nhớ 256 GB chứa ảnh, video và dữ liệu ngoại tuyến sau khi tắt máy.

## [2] Camera trước 10 MP & 4 MP
Bạn có thể dùng camera trước khi gọi video và đổi sang cụm sau để ghi lại khung cảnh. Cấu hình phía sau của Samsung Galaxy Z Fold6 256GB gồm camera chính 50 MP và camera phụ 12 MP, 10 MP.' ELSE description END,
  specs = CASE WHEN specs = 'Vi xử lý: Snapdragon 8 Gen 3 for Galaxy;RAM: 12 GB;Bộ nhớ: 256 GB;Công nghệ màn hình: Dynamic AMOLED 2X;Màn hình rộng: Chính 7.6" & Phụ 6.3" - Tần số quét 120 Hz;Độ phân giải màn hình: Chính: QXGA+ (1856 x 2160 Pixels) & Phụ: HD+ (968 x 2376 Pixels);Camera sau: Chính 50 MP & Phụ 12 MP, 10 MP;Camera trước: 10 MP & 4 MP;Hỗ trợ sạc tối đa: 25 W;Kháng nước, bụi: IP48;Mạng di động: Hỗ trợ 5G;SIM: 2 Nano SIM hoặc 2 eSIM hoặc 1 Nano SIM + 1 eSIM;Bluetooth: v5.3;Hệ điều hành: Android 14;Tốc độ CPU: 3.39 GHz;Chip đồ họa (GPU): Adreno 750;Dung lượng còn lại (khả dụng) khoảng: 216.1;Danh bạ: Không giới hạn;Độ sáng tối đa: 2600 nits;Mặt kính cảm ứng: Kính cường lực Corning Gorilla Glass Victus 2'
  THEN 'Vi xử lý: Snapdragon 8 Gen 3 for Galaxy;RAM: 12 GB;Bộ nhớ: 256 GB;Công nghệ màn hình: Dynamic AMOLED 2X;Màn hình rộng: Chính 7.6" & Phụ 6.3" - Tần số quét 120 Hz;Độ phân giải màn hình: Chính: QXGA+ (1856 x 2160 Pixels) & Phụ: HD+ (968 x 2376 Pixels);Camera sau: Chính 50 MP & Phụ 12 MP, 10 MP;Camera trước: 10 MP & 4 MP;Hỗ trợ sạc tối đa: 25 W;Kháng nước, bụi: IP48;Mạng di động: Hỗ trợ 5G;SIM: 2 Nano SIM hoặc 2 eSIM hoặc 1 Nano SIM + 1 eSIM;Bluetooth: v5.3;Hệ điều hành: Android 14;Tốc độ CPU: 3.39 GHz;Chip đồ họa (GPU): Adreno 750;Dung lượng còn lại (khả dụng) khoảng: 216.1;Danh bạ: Không giới hạn;Độ sáng tối đa: 2600 nits;Mặt kính cảm ứng: Kính cường lực Corning Gorilla Glass Victus 2;Đèn Flash camera sau: Có;Loại pin: Li-Ion;Công nghệ pin: Sạc không dây, Sạc pin nhanh, Tiết kiệm pin;Bảo mật nâng cao: Mở khoá khuôn mặt, Mở khoá vân tay cạnh viền;Dung lượng pin: 4400 mAh;Chất liệu: Khung nhôm & Mặt lưng kính cường lực;Thiết kế: Nguyên khối;Kích thước, khối lượng: Khối lượng 239g - Dày 5.6 mm (khi mở) ,  12.1 mm (khi gập) - Dài 153.5 mm - Ngang 132.6 mm (khi mở) ,  68.1 mm (khi gập);Kiểu máy: Gập ngang' ELSE specs END
WHERE id = 451 AND sku = 'AK-451' AND name = 'Samsung Galaxy Z Fold6 256GB';

UPDATE products SET
  description = CASE WHEN description = ('iPhone 15 128GB sử dụng chip Apple A16 Bionic 6 nhân và 6 GB RAM để chuyển qua lại giữa camera, bản đồ và ứng dụng nhắn tin. Bộ nhớ 128 GB dành cho ứng dụng, video và album ảnh cá nhân.

Khi chụp liên tục hoặc quay video độ phân giải cao, bộ nhớ trong sẽ đầy nhanh hơn khi chỉ dùng ứng dụng nhắn tin. Bạn có thể chuyển video gốc sang máy tính và giữ bản nhẹ hơn trên điện thoại.') AND image='/catalog/452-1.webp' AND gallery='/catalog/452-3.webp,/catalog/views/452-3.webp,/catalog/views/452-4.webp,/catalog/views/452-5.webp'
  THEN '## [5] Chân dung từ camera chính
iPhone 15 dùng vùng giữa cảm biến 48 MP để tạo góc nhìn 2x. Chọn mức này khi muốn lấy khuôn mặt gần hơn mà vẫn giữ khoảng cách tự nhiên.

## [3] Chip A16 Bionic
Sáu nhân CPU đảm nhiệm các thao tác trên ứng dụng, còn bộ xử lý hình ảnh xử lý dữ liệu từ camera. Bản 128 GB dùng chung dung lượng cho ứng dụng, ảnh và video.

## [1] Camera trước 12 MP
Bạn có thể dùng camera trước khi gọi video và đổi sang cụm sau để ghi lại khung cảnh. Cấu hình phía sau của iPhone 15 128GB gồm camera chính 48 MP và camera phụ 12 MP.' ELSE description END,
  specs = CASE WHEN specs = 'Vi xử lý: Apple A16 Bionic 6 nhân;RAM: 6 GB;Bộ nhớ: 128 GB;Công nghệ màn hình: OLED;Màn hình rộng: 6.1" - Tần số quét 60 Hz;Độ phân giải màn hình: Super Retina XDR (1179 x 2556 Pixels);Camera sau: Chính 48 MP & Phụ 12 MP;Camera trước: 12 MP;Hỗ trợ sạc tối đa: 20 W;Kháng nước, bụi: IP68;Mạng di động: Hỗ trợ 5G;SIM: 1 Nano SIM & 1 eSIM;Bluetooth: v5.3;Kích thước, khối lượng: Khối lượng 171g - Dày 7.8 mm - Dài 147.6 mm - Ngang 71.6 mm;Hệ điều hành: iOS 17;Tốc độ CPU: 3.46 GHz;Chip đồ họa (GPU): Apple GPU 5 nhân;Dung lượng còn lại (khả dụng) khoảng: 113 GB;Danh bạ: Không giới hạn;Độ sáng tối đa: 2000 nits'
  THEN 'Vi xử lý: Apple A16 Bionic 6 nhân;RAM: 6 GB;Bộ nhớ: 128 GB;Công nghệ màn hình: OLED;Màn hình rộng: 6.1" - Tần số quét 60 Hz;Độ phân giải màn hình: Super Retina XDR (1179 x 2556 Pixels);Camera sau: Chính 48 MP & Phụ 12 MP;Camera trước: 12 MP;Kháng nước, bụi: IP68;Mạng di động: Hỗ trợ 5G;SIM: 1 Nano SIM & 1 eSIM;Bluetooth: v5.3;Kích thước, khối lượng: Khối lượng 171g - Dày 7.8 mm - Dài 147.6 mm - Ngang 71.6 mm;Hệ điều hành: iOS 17;Tốc độ CPU: 3.46 GHz;Chip đồ họa (GPU): Apple GPU 5 nhân;Dung lượng còn lại (khả dụng) khoảng: 113 GB;Danh bạ: Không giới hạn;Độ sáng tối đa: 2000 nits;Đèn Flash camera sau: Có;Loại pin: Li-Ion;Công nghệ pin: Sạc không dây, Sạc không dây MagSafe, Sạc ngược qua cáp, Sạc pin nhanh, Tiết kiệm pin;Bảo mật nâng cao: Mở khoá khuôn mặt Face ID;Mặt kính cảm ứng: Kính cường lực Ceramic Shield;Dung lượng pin: 3349 mAh;Chất liệu: Khung nhôm & Mặt lưng kính cường lực;Thiết kế: Nguyên khối' ELSE specs END
WHERE id = 452 AND sku = 'AK-452' AND name = 'iPhone 15 128GB';

UPDATE products SET
  description = CASE WHEN description = ('Màn hình AMOLED Full HD+ hiển thị rõ chữ khi đọc tài liệu. Camera chính 108 MP cho phép cắt lại khung hình từ ảnh chụp đủ sáng.

Đây là bản 4G dùng Helio G99-Ultra. Bộ nhớ 256 GB dành cho ứng dụng, video và ảnh cá nhân.

Khi đọc tài liệu, hãy thử tăng cỡ chữ và bật độ sáng tự động. Với cuộc gọi video kéo dài, chuyển sang Wi-Fi ổn định thường giúp hạn chế gián đoạn khi di chuyển giữa các vùng phủ sóng.') AND image='/catalog/319-1.webp' AND gallery='/catalog/319-2.webp,/catalog/319-3.webp,/catalog/views/319-4.webp,/catalog/views/319-5.webp'
  THEN '## [4] Giữ chi tiết khi cắt lại ảnh
Camera chính 108 MP của Redmi Note 14 4G hữu ích khi chụp cảnh nhiều chi tiết dưới ánh sáng tốt rồi cắt lại một phần để đăng.

## [1] 8 GB RAM · 256 GB lưu trữ
Helio G99-Ultra đảm nhiệm xử lý ứng dụng. RAM giữ phiên làm việc đang mở, còn bộ nhớ 256 GB chứa ảnh, video và dữ liệu ngoại tuyến sau khi tắt máy.

## [5] Camera trước 20 MP
Bạn có thể dùng camera trước khi gọi video và đổi sang cụm sau để ghi lại khung cảnh. Cấu hình phía sau của Xiaomi Redmi Note 14 4G 8GB/256GB gồm 108 + 2 + 2 MP.' ELSE description END,
  specs = CASE WHEN specs = 'Vi xử lý: Helio G99-Ultra;RAM: 8 GB;Bộ nhớ: 256 GB;Màn hình: AMOLED 6,67 inch;Độ phân giải: 2400 × 1080;Tần số: 120 Hz;Camera chính: 108 MP;Pin: 5500 mAh;Sạc có dây: 33 W;Camera trước: 20 MP;Kháng bụi và nước: IP54;Mạng di động: 4G'
  THEN 'Vi xử lý: Helio G99-Ultra;RAM: 8 GB;Bộ nhớ: 256 GB;Màn hình: AMOLED 6,67 inch;Độ phân giải: 2400 × 1080;Tần số: 120 Hz;Camera chính: 108 MP;Pin: 5500 mAh;Sạc có dây: 33 W;Camera trước: 20 MP;Kháng bụi và nước: IP54;Mạng di động: 4G;Loại RAM: LPDDR4X;Lưu trữ: UFS 2.2;Camera sau: 108 + 2 + 2 MP' ELSE specs END
WHERE id = 319 AND sku = 'AK-319' AND name = 'Xiaomi Redmi Note 14 4G 8GB/256GB';

UPDATE products SET
  description = CASE WHEN description = ('Màn hình lớn giúp nhìn rõ phụ đề và bản đồ khi di chuyển. Pin 6000 mAh phù hợp với lịch học hoặc làm việc dài ngày.

Máy nặng khoảng 205 g và có cổng 3,5 mm để sử dụng tai nghe có dây.

Khi đọc tài liệu, hãy thử tăng cỡ chữ và bật độ sáng tự động. Với cuộc gọi video kéo dài, chuyển sang Wi-Fi ổn định thường giúp hạn chế gián đoạn khi di chuyển giữa các vùng phủ sóng.') AND image='/catalog/320-1.webp' AND gallery='/catalog/320-2.webp,/catalog/320-3.webp,/catalog/views/320-4.webp,/catalog/views/320-5.webp'
  THEN '## [4] Màn hình rộng cho bài giảng
Với đường chéo 6,9 inch, Redmi 15C dành nhiều diện tích cho phụ đề và biểu đồ. Pin 6000 mAh phù hợp với lịch học trải dài cả ngày.

## [3] 6 GB RAM · 128 GB lưu trữ
Helio G81-Ultra đảm nhiệm xử lý ứng dụng. RAM giữ phiên làm việc đang mở, còn bộ nhớ 128 GB chứa ảnh, video và dữ liệu ngoại tuyến sau khi tắt máy.

## [5] Camera trước 8 MP
Bạn có thể dùng camera trước khi gọi video và đổi sang cụm sau để ghi lại khung cảnh. Cấu hình phía sau của Xiaomi Redmi 15C 6GB/128GB gồm 50 MP.' ELSE description END,
  specs = CASE WHEN specs = 'Vi xử lý: Helio G81-Ultra;RAM: 6 GB;Bộ nhớ: 128 GB;Màn hình: 6,9 inch;Độ phân giải: 1600 × 720;Tần số: 120 Hz;Camera chính: 50 MP;Pin: 6000 mAh;Sạc có dây: 33 W;Camera trước: 8 MP;Kháng bụi và nước: IP64;Mạng di động: 4G'
  THEN 'Vi xử lý: Helio G81-Ultra;RAM: 6 GB;Bộ nhớ: 128 GB;Màn hình: 6,9 inch;Độ phân giải: 1600 × 720;Tần số: 120 Hz;Camera chính: 50 MP;Pin: 6000 mAh;Sạc có dây: 33 W;Camera trước: 8 MP;Kháng bụi và nước: IP64;Mạng di động: 4G;Loại RAM: LPDDR4X;Lưu trữ: eMMC 5.1;Mật độ điểm ảnh: 254 ppi' ELSE specs END
WHERE id = 320 AND sku = 'AK-320' AND name = 'Xiaomi Redmi 15C 6GB/128GB';

UPDATE products SET
  description = CASE WHEN description = ('Samsung Galaxy A16 256GB phù hợp cho việc học trực tuyến, gọi video và đọc tin tức hằng ngày. Máy kết hợp vi xử lý MediaTek Helio G99 8 nhân, RAM 8 GB và bộ nhớ trong 256 GB cho ứng dụng cùng tài liệu tải về.

Khi đọc tài liệu, hãy thử tăng cỡ chữ và bật độ sáng tự động. Với cuộc gọi video kéo dài, chuyển sang Wi-Fi ổn định thường giúp hạn chế gián đoạn khi di chuyển giữa các vùng phủ sóng.') AND image='/catalog/453-1.webp' AND gallery='/catalog/453-2.webp,/catalog/453-3.webp,/catalog/views/453-4.webp,/catalog/views/453-5.webp'
  THEN '## [5] Bộ nhớ rộng cho tài liệu và ảnh
Galaxy A16 bản 256 GB có chỗ cho nhiều bài giảng tải trước. Màn hình Super AMOLED 6,7 inch thuận tiện khi kiểm tra ảnh chụp trang sách ngay sau buổi học.

## [4] 8 GB RAM · 256 GB lưu trữ
MediaTek Helio G99 8 nhân đảm nhiệm xử lý ứng dụng. RAM giữ phiên làm việc đang mở, còn bộ nhớ 256 GB chứa ảnh, video và dữ liệu ngoại tuyến sau khi tắt máy.

## [2] Camera trước 13 MP
Bạn có thể dùng camera trước khi gọi video và đổi sang cụm sau để ghi lại khung cảnh. Cấu hình phía sau của Samsung Galaxy A16 256GB gồm camera chính 50 MP và camera phụ 5 MP, 2 MP.' ELSE description END,
  specs = CASE WHEN specs = 'Vi xử lý: MediaTek Helio G99 8 nhân;RAM: 8 GB;Bộ nhớ: 256 GB;Công nghệ màn hình: Super AMOLED;Màn hình rộng: 6.7" - Tần số quét 90 Hz;Độ phân giải màn hình: Full HD+ (1080 x 2340 Pixels);Camera sau: Chính 50 MP & Phụ 5 MP, 2 MP;Camera trước: 13 MP;Hỗ trợ sạc tối đa: 25 W;Kháng nước, bụi: IP54;Mạng di động: Hỗ trợ 4G;SIM: 2 Nano SIM;Bluetooth: v5.3;Kích thước, khối lượng: Khối lượng 192g - Dày 7.9 mm - Dài 164.4 mm - Ngang 77.9 mm;Hệ điều hành: Android 14;Tốc độ CPU: 2.2 GHz;Chip đồ họa (GPU): Mali-G57;Dung lượng còn lại (khả dụng) khoảng: 237 GB;Danh bạ: Không giới hạn;Độ sáng tối đa: 800 nits'
  THEN 'Vi xử lý: MediaTek Helio G99 8 nhân;RAM: 8 GB;Bộ nhớ: 256 GB;Công nghệ màn hình: Super AMOLED;Màn hình rộng: 6.7" - Tần số quét 90 Hz;Độ phân giải màn hình: Full HD+ (1080 x 2340 Pixels);Camera sau: Chính 50 MP & Phụ 5 MP, 2 MP;Camera trước: 13 MP;Hỗ trợ sạc tối đa: 25 W;Kháng nước, bụi: IP54;Mạng di động: Hỗ trợ 4G;SIM: 2 Nano SIM;Bluetooth: v5.3;Kích thước, khối lượng: Khối lượng 192g - Dày 7.9 mm - Dài 164.4 mm - Ngang 77.9 mm;Hệ điều hành: Android 14;Tốc độ CPU: 2.2 GHz;Chip đồ họa (GPU): Mali-G57;Dung lượng còn lại (khả dụng) khoảng: 237 GB;Danh bạ: Không giới hạn;Độ sáng tối đa: 800 nits;Đèn Flash camera sau: Có;Thẻ nhớ: MicroSD, hỗ trợ tối đa 1 TB;Loại pin: Li-Ion;Công nghệ pin: Tiết kiệm pin, Sạc pin nhanh;Bảo mật nâng cao: Mở khoá vân tay cạnh viền, Mở khoá khuôn mặt;Quay phim camera sau: HD 720p@120fps, FullHD 1080p@30fps;Mặt kính cảm ứng: Kính cường lực;Dung lượng pin: 5000 mAh;Chất liệu: Khung & Mặt lưng nhựa;Thiết kế: Nguyên khối;Tính năng đặc biệt: Chạm 2 lần sáng màn hình' ELSE specs END
WHERE id = 453 AND sku = 'AK-453' AND name = 'Samsung Galaxy A16 256GB';

UPDATE products SET
  description = CASE WHEN description = ('Samsung Galaxy A15 8GB/128GB phù hợp cho việc học trực tuyến, gọi video và đọc tin tức hằng ngày. Máy kết hợp vi xử lý MediaTek Helio G99 8 nhân, RAM 8 GB và bộ nhớ trong 128 GB cho ứng dụng cùng tài liệu tải về.

Khi đọc tài liệu, hãy thử tăng cỡ chữ và bật độ sáng tự động. Với cuộc gọi video kéo dài, chuyển sang Wi-Fi ổn định thường giúp hạn chế gián đoạn khi di chuyển giữa các vùng phủ sóng.') AND image='/catalog/454-1.webp' AND gallery='/catalog/454-2.webp,/catalog/454-3.webp,/catalog/views/454-4.webp,/catalog/views/454-5.webp'
  THEN '## [2] Màu sắc trên màn hình 6,5 inch
Galaxy A15 kết hợp Super AMOLED và chip Helio G99. Khi đọc truyện tranh, phần nền tối tách rõ khỏi chữ và hình vẽ trên tấm nền tự phát sáng.

## [3] 8 GB RAM · 128 GB lưu trữ
MediaTek Helio G99 8 nhân đảm nhiệm xử lý ứng dụng. RAM giữ phiên làm việc đang mở, còn bộ nhớ 128 GB chứa ảnh, video và dữ liệu ngoại tuyến sau khi tắt máy.

## [5] Camera trước 13 MP
Bạn có thể dùng camera trước khi gọi video và đổi sang cụm sau để ghi lại khung cảnh. Cấu hình phía sau của Samsung Galaxy A15 8GB/128GB gồm camera chính 50 MP và camera phụ 5 MP, 2 MP.' ELSE description END,
  specs = CASE WHEN specs = 'Vi xử lý: MediaTek Helio G99 8 nhân;RAM: 8 GB;Bộ nhớ: 128 GB;Công nghệ màn hình: Super AMOLED;Màn hình rộng: 6.5" - Tần số quét 90 Hz;Độ phân giải màn hình: Full HD+ (1080 x 2340 Pixels);Camera sau: Chính 50 MP & Phụ 5 MP, 2 MP;Camera trước: 13 MP;Hỗ trợ sạc tối đa: 25 W;Mạng di động: Hỗ trợ 4G;SIM: 2 Nano SIM;Bluetooth: v5.3;Kích thước, khối lượng: Khối lượng 200g - Dày 8.4 mm - Dài 160.1 mm - Ngang 76.8 mm;Hệ điều hành: Android 14;Tốc độ CPU: 2 GHz;Chip đồ họa (GPU): Mali-G57;Danh bạ: Không giới hạn;Độ sáng tối đa: 800 nits;Mặt kính cảm ứng: Kính thường'
  THEN 'Vi xử lý: MediaTek Helio G99 8 nhân;RAM: 8 GB;Bộ nhớ: 128 GB;Công nghệ màn hình: Super AMOLED;Màn hình rộng: 6.5" - Tần số quét 90 Hz;Độ phân giải màn hình: Full HD+ (1080 x 2340 Pixels);Camera sau: Chính 50 MP & Phụ 5 MP, 2 MP;Camera trước: 13 MP;Hỗ trợ sạc tối đa: 25 W;Mạng di động: Hỗ trợ 4G;SIM: 2 Nano SIM;Bluetooth: v5.3;Kích thước, khối lượng: Khối lượng 200g - Dày 8.4 mm - Dài 160.1 mm - Ngang 76.8 mm;Hệ điều hành: Android 14;Tốc độ CPU: 2 GHz;Chip đồ họa (GPU): Mali-G57;Danh bạ: Không giới hạn;Độ sáng tối đa: 800 nits;Mặt kính cảm ứng: Kính thường;Đèn Flash camera sau: Có;Thẻ nhớ: MicroSD, hỗ trợ tối đa 1 TB;Loại pin: Li-Po;Công nghệ pin: Sạc pin nhanh, Tiết kiệm pin;Bảo mật nâng cao: Mở khoá khuôn mặt, Mở khoá vân tay cạnh viền;Quay phim camera sau: FullHD 1080p@30fps, HD 720p@120fps, HD 720p@30fps;Dung lượng pin: 5000 mAh;Chất liệu: Khung & Mặt lưng nhựa;Thiết kế: Nguyên khối' ELSE specs END
WHERE id = 454 AND sku = 'AK-454' AND name = 'Samsung Galaxy A15 8GB/128GB';

UPDATE products SET
  description = CASE WHEN description = ('vivo Y28 8GB/128GB phù hợp cho việc học trực tuyến, gọi video và đọc tin tức hằng ngày. Máy kết hợp vi xử lý MediaTek Helio G85 8 nhân, RAM 8 GB và bộ nhớ trong 128 GB cho ứng dụng cùng tài liệu tải về.

Khi đọc tài liệu, hãy thử tăng cỡ chữ và bật độ sáng tự động. Với cuộc gọi video kéo dài, chuyển sang Wi-Fi ổn định thường giúp hạn chế gián đoạn khi di chuyển giữa các vùng phủ sóng.') AND image='/catalog/455-1.webp' AND gallery='/catalog/455-2.webp,/catalog/455-3.webp,/catalog/views/455-4.webp,/catalog/views/455-5.webp'
  THEN '## [2] Cuộn trang ở 90 Hz
vivo Y28 có màn hình LCD 6,68 inch và RAM 8 GB. Cấu hình này phù hợp để chuyển giữa bảng giá dài và ứng dụng trả lời khách.

## [5] 8 GB RAM · 128 GB lưu trữ
MediaTek Helio G85 8 nhân đảm nhiệm xử lý ứng dụng. RAM giữ phiên làm việc đang mở, còn bộ nhớ 128 GB chứa ảnh, video và dữ liệu ngoại tuyến sau khi tắt máy.

## [3] Camera trước 8 MP
Bạn có thể dùng camera trước khi gọi video và đổi sang cụm sau để ghi lại khung cảnh. Cấu hình phía sau của vivo Y28 8GB/128GB gồm camera chính 50 MP và camera phụ 2 MP.' ELSE description END,
  specs = CASE WHEN specs = 'Vi xử lý: MediaTek Helio G85 8 nhân;RAM: 8 GB;Bộ nhớ: 128 GB;Công nghệ màn hình: IPS LCD;Màn hình rộng: 6.68 - Tần số quét 90 Hz;Độ phân giải màn hình: HD+ (720 x 1608 Pixels);Camera sau: Chính 50 MP & Phụ 2 MP;Camera trước: 8 MP;Hỗ trợ sạc tối đa: 44 W;Kháng nước, bụi: IP64;Mạng di động: Hỗ trợ 4G;SIM: 2 Nano SIM;Bluetooth: v5.0;Kích thước, khối lượng: Khối lượng 199g - Dày 7.99 mm (Xanh đen) ,  8.09 mm (Cam) - Dài 165.7 mm - Ngang 76 mm;Hệ điều hành: Android 14;Tốc độ CPU: 2 nhân 2.0 GHz & 6 nhân 1.8 GHz;Chip đồ họa (GPU): Mali-G52;Danh bạ: Không giới hạn;Độ sáng tối đa: 1000 nits'
  THEN 'Vi xử lý: MediaTek Helio G85 8 nhân;RAM: 8 GB;Bộ nhớ: 128 GB;Công nghệ màn hình: IPS LCD;Màn hình rộng: 6.68 - Tần số quét 90 Hz;Độ phân giải màn hình: HD+ (720 x 1608 Pixels);Camera sau: Chính 50 MP & Phụ 2 MP;Camera trước: 8 MP;Hỗ trợ sạc tối đa: 44 W;Kháng nước, bụi: IP64;Mạng di động: Hỗ trợ 4G;SIM: 2 Nano SIM;Bluetooth: v5.0;Kích thước, khối lượng: Khối lượng 199g - Dày 7.99 mm (Xanh đen) ,  8.09 mm (Cam) - Dài 165.7 mm - Ngang 76 mm;Hệ điều hành: Android 14;Tốc độ CPU: 2 nhân 2.0 GHz & 6 nhân 1.8 GHz;Chip đồ họa (GPU): Mali-G52;Danh bạ: Không giới hạn;Độ sáng tối đa: 1000 nits;Đèn Flash camera sau: Có;Thẻ nhớ: MicroSD, hỗ trợ tối đa 1 TB;Loại pin: Li-Ion;Công nghệ pin: Sạc pin nhanh, Siêu tiết kiệm pin, Tiết kiệm pin;Bảo mật nâng cao: Mở khoá khuôn mặt, Mở khoá vân tay cạnh viền;Quay phim camera sau: FullHD 1080p@30fps, HD 720p@30fps;Mặt kính cảm ứng: Kính cường lực CSG;Dung lượng pin: 6000 mAh;Chất liệu: Khung & Mặt lưng nhựa;Thiết kế: Nguyên khối' ELSE specs END
WHERE id = 455 AND sku = 'AK-455' AND name = 'vivo Y28 8GB/128GB';

UPDATE products SET
  description = CASE WHEN description = ('vivo Y03 128GB phù hợp cho việc học trực tuyến, gọi video và đọc tin tức hằng ngày. Máy kết hợp vi xử lý MediaTek Helio G85 8 nhân, RAM 4 GB và bộ nhớ trong 128 GB cho ứng dụng cùng tài liệu tải về.

Khi đọc tài liệu, hãy thử tăng cỡ chữ và bật độ sáng tự động. Với cuộc gọi video kéo dài, chuyển sang Wi-Fi ổn định thường giúp hạn chế gián đoạn khi di chuyển giữa các vùng phủ sóng.') AND image='/catalog/456-1.webp' AND gallery='/catalog/456-2.webp,/catalog/456-3.webp,/catalog/views/456-4.webp,/catalog/views/456-5.webp'
  THEN '## [5] Lưu ảnh chụp nhanh trên máy
vivo Y03 dùng Helio G85 và bộ nhớ 128 GB cho các tác vụ cơ bản. Chụp lại ghi chú bằng camera sau rồi phân loại ngay trên màn hình 6,56 inch.

## [2] 4 GB RAM đi cùng Helio G85
Y03 dành RAM cho các ứng dụng đang mở. Với tác vụ chuyển qua lại giữa camera và trình duyệt, nên đóng các trò chơi chạy nền để giảm số lần tải lại trang.

## [4] Camera trước 5 MP
Bạn có thể dùng camera trước khi gọi video và đổi sang cụm sau để ghi lại khung cảnh. Cấu hình phía sau của vivo Y03 128GB gồm camera chính 13 MP và camera phụ 0.08 MP.' ELSE description END,
  specs = CASE WHEN specs = 'Vi xử lý: MediaTek Helio G85 8 nhân;RAM: 4 GB;Bộ nhớ: 128 GB;Công nghệ màn hình: IPS LCD;Màn hình rộng: 6.56" - Tần số quét 90 Hz;Độ phân giải màn hình: HD+ (720 x 1612 Pixels);Camera sau: Chính 13 MP & Phụ 0.08 MP;Camera trước: 5 MP;Hỗ trợ sạc tối đa: 15 W;Kháng nước, bụi: IP54;Mạng di động: Hỗ trợ 4G;SIM: 2 Nano SIM;Bluetooth: v5.0;Kích thước, khối lượng: Khối lượng 185g - Dày 8.39 mm - Dài 163.63 mm - Ngang 75.58 mm;Hệ điều hành: Android 14;Tốc độ CPU: 2 nhân 2.0 GHz & 6 nhân 1.8 GHz;Chip đồ họa (GPU): Mali-G52;Dung lượng còn lại (khả dụng) khoảng: 111 GB;Danh bạ: Không giới hạn;Độ sáng tối đa: 528 nits'
  THEN 'Vi xử lý: MediaTek Helio G85 8 nhân;RAM: 4 GB;Bộ nhớ: 128 GB;Công nghệ màn hình: IPS LCD;Màn hình rộng: 6.56" - Tần số quét 90 Hz;Độ phân giải màn hình: HD+ (720 x 1612 Pixels);Camera sau: Chính 13 MP & Phụ 0.08 MP;Camera trước: 5 MP;Hỗ trợ sạc tối đa: 15 W;Kháng nước, bụi: IP54;Mạng di động: Hỗ trợ 4G;SIM: 2 Nano SIM;Bluetooth: v5.0;Kích thước, khối lượng: Khối lượng 185g - Dày 8.39 mm - Dài 163.63 mm - Ngang 75.58 mm;Hệ điều hành: Android 14;Tốc độ CPU: 2 nhân 2.0 GHz & 6 nhân 1.8 GHz;Chip đồ họa (GPU): Mali-G52;Dung lượng còn lại (khả dụng) khoảng: 111 GB;Danh bạ: Không giới hạn;Độ sáng tối đa: 528 nits;Đèn Flash camera sau: Có;Thẻ nhớ: MicroSD, hỗ trợ tối đa 1 TB;Loại pin: Li-Ion;Công nghệ pin: Tiết kiệm pin;Bảo mật nâng cao: Mở khoá khuôn mặt;Quay phim camera sau: HD 720p@120fps, FullHD 1080p@30fps, HD 720p@30fps;Mặt kính cảm ứng: Kính cường lực CSG;Dung lượng pin: 5000 mAh;Chất liệu: Khung & Mặt lưng nhựa;Thiết kế: Nguyên khối' ELSE specs END
WHERE id = 456 AND sku = 'AK-456' AND name = 'vivo Y03 128GB';

UPDATE products SET
  description = CASE WHEN description = ('realme Note 60 6GB/128GB phù hợp cho việc học trực tuyến, gọi video và đọc tin tức hằng ngày. Máy kết hợp vi xử lý Unisoc Tiger T612, RAM 6 GB và bộ nhớ trong 128 GB cho ứng dụng cùng tài liệu tải về.

Khi đọc tài liệu, hãy thử tăng cỡ chữ và bật độ sáng tự động. Với cuộc gọi video kéo dài, chuyển sang Wi-Fi ổn định thường giúp hạn chế gián đoạn khi di chuyển giữa các vùng phủ sóng.') AND image='/catalog/457-1.webp' AND gallery='/catalog/457-2.webp,/catalog/457-3.webp,/catalog/views/457-4.webp,/catalog/views/457-5.webp'
  THEN '## [3] Đọc nội dung dài theo chiều dọc
realme Note 60 có khung hiển thị gần 6,75 inch với tần số 90 Hz. Những dòng văn bản dịch chuyển theo bước nhỏ hơn khi bạn cuộn chậm.

## [2] 6 GB RAM · 128 GB lưu trữ
Unisoc Tiger T612 đảm nhiệm xử lý ứng dụng. RAM giữ phiên làm việc đang mở, còn bộ nhớ 128 GB chứa ảnh, video và dữ liệu ngoại tuyến sau khi tắt máy.

## [4] Camera trước 5 MP
Bạn có thể dùng camera trước khi gọi video và đổi sang cụm sau để ghi lại khung cảnh. Cấu hình phía sau của realme Note 60 6GB/128GB gồm camera chính 32 MP & Cảm biến Flicker.' ELSE description END,
  specs = CASE WHEN specs = 'Vi xử lý: Unisoc Tiger T612;RAM: 6 GB;Bộ nhớ: 128 GB;Công nghệ màn hình: IPS LCD;Màn hình rộng: 6.745 - Tần số quét 90 Hz;Độ phân giải màn hình: HD+ (720 x 1600 Pixels);Camera sau: Chính 32 MP & Cảm biến Flicker;Camera trước: 5 MP;Hỗ trợ sạc tối đa: 10 W;Kháng nước, bụi: IP64;Mạng di động: Hỗ trợ 4G;SIM: 2 Nano SIM;Bluetooth: v5.0;Kích thước, khối lượng: Khối lượng 187g - Dày 7.84 mm - Dài 167.26 mm - Ngang 76.67 mm;Hệ điều hành: Android 14;Tốc độ CPU: 1.8 GHz;Chip đồ họa (GPU): Mali-G57;Danh bạ: Không giới hạn;Độ sáng tối đa: 560 nits'
  THEN 'Vi xử lý: Unisoc Tiger T612;RAM: 6 GB;Bộ nhớ: 128 GB;Công nghệ màn hình: IPS LCD;Màn hình rộng: 6.745 - Tần số quét 90 Hz;Độ phân giải màn hình: HD+ (720 x 1600 Pixels);Camera sau: Chính 32 MP & Cảm biến Flicker;Camera trước: 5 MP;Hỗ trợ sạc tối đa: 10 W;Kháng nước, bụi: IP64;Mạng di động: Hỗ trợ 4G;SIM: 2 Nano SIM;Bluetooth: v5.0;Kích thước, khối lượng: Khối lượng 187g - Dày 7.84 mm - Dài 167.26 mm - Ngang 76.67 mm;Hệ điều hành: Android 14;Tốc độ CPU: 1.8 GHz;Chip đồ họa (GPU): Mali-G57;Danh bạ: Không giới hạn;Độ sáng tối đa: 560 nits;Đèn Flash camera sau: Có;Thẻ nhớ: MicroSD, hỗ trợ tối đa 2 TB;Loại pin: Li-Po;Công nghệ pin: Tiết kiệm pin;Bảo mật nâng cao: Mở khoá khuôn mặt, Mở khoá vân tay cạnh viền;Quay phim camera sau: FullHD 1080p@30fps, HD 720p@30fps, SD 480p@30fps;Mặt kính cảm ứng: Kính cường lực Panda;Dung lượng pin: 5000 mAh;Chất liệu: Khung & Mặt lưng nhựa;Thiết kế: Nguyên khối;Tính năng đặc biệt: Mở rộng bộ nhớ RAM' ELSE specs END
WHERE id = 457 AND sku = 'AK-457' AND name = 'realme Note 60 6GB/128GB';

UPDATE products SET
  description = CASE WHEN description = ('Xiaomi Redmi 13C 4GB/128GB phù hợp cho việc học trực tuyến, gọi video và đọc tin tức hằng ngày. Máy kết hợp vi xử lý MediaTek Helio G85 8 nhân, RAM 4 GB và bộ nhớ trong 128 GB cho ứng dụng cùng tài liệu tải về.

Khi đọc tài liệu, hãy thử tăng cỡ chữ và bật độ sáng tự động. Với cuộc gọi video kéo dài, chuyển sang Wi-Fi ổn định thường giúp hạn chế gián đoạn khi di chuyển giữa các vùng phủ sóng.') AND image='/catalog/458-1.webp' AND gallery='/catalog/458-2.webp,/catalog/458-3.webp,/catalog/views/458-4.webp,/catalog/views/458-5.webp'
  THEN '## [3] Thiết bị thứ hai cho liên lạc
Redmi 13C 4 GB phù hợp làm máy chuyên nhận cuộc gọi và tin nhắn. Bộ nhớ 128 GB để lại khoảng trống cho tệp đính kèm và bản đồ ngoại tuyến.

## [1] 128 GB lưu trữ trên Redmi 13C
Bản 4 GB RAM dùng chip Helio G85 tám nhân. Ảnh tải về, tin nhắn đa phương tiện và kho ứng dụng cùng sử dụng bộ nhớ trong 128 GB.

## [4] Camera trước 8 MP
Bạn có thể dùng camera trước khi gọi video và đổi sang cụm sau để ghi lại khung cảnh. Cấu hình phía sau của Xiaomi Redmi 13C 4GB/128GB gồm camera chính 50 MP và camera phụ 2 MP.' ELSE description END,
  specs = CASE WHEN specs = 'Vi xử lý: MediaTek Helio G85 8 nhân;RAM: 4 GB;Bộ nhớ: 128 GB;Công nghệ màn hình: IPS LCD;Màn hình rộng: 6.74" - Tần số quét 90 Hz;Độ phân giải màn hình: HD+ (720 x 1600 Pixels);Camera sau: Chính 50 MP & Phụ 2 MP;Camera trước: 8 MP;Hỗ trợ sạc tối đa: 18 W;Mạng di động: Hỗ trợ 4G;SIM: 2 Nano SIM;Bluetooth: v5.3;Kích thước, khối lượng: Khối lượng 192g - Dày 08.09 mm - Dài 168 mm - Ngang 78 mm;Hệ điều hành: Android 13;Tốc độ CPU: 2 nhân 2.0 GHz & 6 nhân 1.8 GHz;Chip đồ họa (GPU): Mali-G52 MC2;Danh bạ: Không giới hạn;Độ sáng tối đa: 600 nits;Mặt kính cảm ứng: Kính cường lực Corning Gorilla Glass'
  THEN 'Vi xử lý: MediaTek Helio G85 8 nhân;RAM: 4 GB;Bộ nhớ: 128 GB;Công nghệ màn hình: IPS LCD;Màn hình rộng: 6.74" - Tần số quét 90 Hz;Độ phân giải màn hình: HD+ (720 x 1600 Pixels);Camera sau: Chính 50 MP & Phụ 2 MP;Camera trước: 8 MP;Hỗ trợ sạc tối đa: 18 W;Mạng di động: Hỗ trợ 4G;SIM: 2 Nano SIM;Bluetooth: v5.3;Kích thước, khối lượng: Khối lượng 192g - Dày 08.09 mm - Dài 168 mm - Ngang 78 mm;Hệ điều hành: Android 13;Tốc độ CPU: 2 nhân 2.0 GHz & 6 nhân 1.8 GHz;Chip đồ họa (GPU): Mali-G52 MC2;Danh bạ: Không giới hạn;Độ sáng tối đa: 600 nits;Mặt kính cảm ứng: Kính cường lực Corning Gorilla Glass;Đèn Flash camera sau: Có;Thẻ nhớ: MicroSD, hỗ trợ tối đa 1 TB;Loại pin: Li-Po;Công nghệ pin: Sạc pin nhanh, Siêu tiết kiệm pin, Tiết kiệm pin;Bảo mật nâng cao: Mở khoá khuôn mặt, Mở khoá vân tay cạnh viền;Quay phim camera sau: FullHD 1080p@30fps, HD 720p@30fps;Dung lượng pin: 5000 mAh;Chất liệu: Khung & Mặt lưng nhựa;Thiết kế: Nguyên khối' ELSE specs END
WHERE id = 458 AND sku = 'AK-458' AND name = 'Xiaomi Redmi 13C 4GB/128GB';

UPDATE products SET
  description = CASE WHEN description = ('Màn hình OLED 14 inch có độ tương phản cao, phù hợp khi xem ảnh hoặc trình chiếu. Khung hình 16:10 cho thêm chiều cao khi soạn văn bản.

Đồ họa tích hợp phục vụ công việc văn phòng và chỉnh sửa ảnh cơ bản. Ổ SSD có dung lượng 512 GB.

RAM ảnh hưởng đến số tài liệu và thẻ trình duyệt có thể mở cùng lúc. Khi làm việc với bảng tính lớn, hãy thử đặt cửa sổ dữ liệu cạnh báo cáo và điều chỉnh tỷ lệ hiển thị để đọc rõ các cột.') AND image='/catalog/321-1.webp' AND gallery='/catalog/321-2.webp,/catalog/321-3.webp,/catalog/views/321-4.webp,/catalog/views/321-5.webp'
  THEN '## [2] Màn hình OLED cho góc học tập nhỏ
Vivobook S 14 hiển thị 1200 dòng điểm ảnh theo chiều dọc. Trên khung 14 inch, phần chiều cao này hữu ích khi vừa xem mã nguồn vừa theo dõi cửa sổ lệnh.

## [4] Ryzen AI 5 330
Máy có 16 GB RAM và ổ SSD 512 GB. Phần mềm biên tập có thể giữ dữ liệu đang xử lý trong RAM, đồng thời ghi các tệp trung gian xuống SSD.

## [1] Màn hình 14 inch
Độ phân giải gốc của ASUS Vivobook S 14 M3407KA-SF034W là 1920 × 1200. Giữ độ phân giải này và thay đổi tỷ lệ chữ trong hệ điều hành để đường nét hiển thị rõ hơn.' ELSE description END,
  specs = CASE WHEN specs = 'CPU: Ryzen AI 5 330;RAM: 16 GB;SSD: 512 GB;Màn hình: 14 inch;Tấm nền: OLED;Độ phân giải: 1920 × 1200;Đồ họa: AMD Radeon;Tỷ lệ: 16:10;Card đồ họa: AMD Radeon Graphics;Dòng CPU: Ryzen AI 5'
  THEN 'CPU: Ryzen AI 5 330;RAM: 16 GB;SSD: 512 GB;Màn hình: 14 inch;Tấm nền: OLED;Độ phân giải: 1920 × 1200;Đồ họa: Radeon 820M;Tỷ lệ: 16:10;Card đồ họa: AMD Radeon Graphics;Dòng CPU: Ryzen AI 5;Số nhân: 4;Số luồng: 8' ELSE specs END
WHERE id = 321 AND sku = 'AK-321' AND name = 'ASUS Vivobook S 14 M3407KA-SF034W';

UPDATE products SET
  description = CASE WHEN description = ('Không gian hiển thị 16 inch thuận tiện khi mở bảng tính cạnh tài liệu tham khảo. Tấm nền IPS giúp người ngồi bên cạnh theo dõi nội dung.

Core Ultra 7 đi kèm 16 GB RAM, phù hợp cho công việc cần chuyển đổi liên tục giữa nhiều ứng dụng.

RAM ảnh hưởng đến số tài liệu và thẻ trình duyệt có thể mở cùng lúc. Khi làm việc với bảng tính lớn, hãy thử đặt cửa sổ dữ liệu cạnh báo cáo và điều chỉnh tỷ lệ hiển thị để đọc rõ các cột.') AND image='/catalog/322-1.webp' AND gallery='/catalog/322-2.webp,/catalog/322-3.webp,/catalog/views/322-4.webp,/catalog/views/322-5.webp'
  THEN '## [1] Hai bảng tính cạnh nhau
Vivobook 16 dành mặt phẳng rộng 16 inch cho việc đối chiếu báo cáo. Core Ultra 7 255H có thể xử lý các bước tính toán đồng thời với cuộc họp trực tuyến.

## [4] Core Ultra 7 255H
Cấu hình 16 nhân, 16 luồng đi kèm 16 GB RAM. Khi xuất báo cáo có nhiều phép tính độc lập, phần mềm hỗ trợ đa luồng có thể chia các phép tính cho nhiều nhân.

## [5] Màn hình 16 inch
Độ phân giải gốc của ASUS Vivobook 16 X1607CA-MB399W là 1920 × 1200. Giữ độ phân giải này và thay đổi tỷ lệ chữ trong hệ điều hành để đường nét hiển thị rõ hơn.' ELSE description END,
  specs = CASE WHEN specs = 'CPU: Core Ultra 7 255H;RAM: 16 GB;SSD: 512 GB;Màn hình: 16 inch;Tấm nền: IPS;Độ phân giải: 1920 × 1200;Đồ họa: Intel Graphics;Tỷ lệ: 16:10;Dòng CPU: Core Ultra 7;Số nhân: 16;Số luồng: 16'
  THEN 'CPU: Core Ultra 7 255H;RAM: 16 GB;SSD: 512 GB;Màn hình: 16 inch;Tấm nền: IPS;Độ phân giải: 1920 × 1200;Đồ họa: Intel Graphics;Tỷ lệ: 16:10;Dòng CPU: Core Ultra 7;Số nhân: 16;Số luồng: 16' ELSE specs END
WHERE id = 322 AND sku = 'AK-322' AND name = 'ASUS Vivobook 16 X1607CA-MB399W';

UPDATE products SET
  description = CASE WHEN description = ('HP 240R G10-C3RU7AT dùng Intel Core 5 Raptor Lake - 120U và RAM 16 GB để xử lý bảng tính, họp trực tuyến và mở nhiều tài liệu cùng lúc. Màn hình 14 inch cho phép làm việc ngay cả khi không có màn hình rời.

RAM ảnh hưởng đến số tài liệu và thẻ trình duyệt có thể mở cùng lúc. Khi làm việc với bảng tính lớn, hãy thử đặt cửa sổ dữ liệu cạnh báo cáo và điều chỉnh tỷ lệ hiển thị để đọc rõ các cột.') AND image='/catalog/459-1.webp' AND gallery='/catalog/459-2.webp,/catalog/459-3.webp,/catalog/views/459-4.webp,/catalog/views/459-5.webp'
  THEN '## [2] Máy 14 inch cho lịch di chuyển
HP 240R G10 đặt Core 5 120U và RAM 16 GB trong khung gọn. Bàn làm việc nhỏ vẫn còn chỗ cho sổ tay bên cạnh máy.

## [4] Core 5 120U và 16 GB RAM
Cấu hình 10 nhân, 12 luồng cho phép phân chia các tác vụ nền với cửa sổ chính. SSD 512 GB dùng khe M.2 2280 và có thể tháo khi cần nâng cấp.

## [5] Màn hình 14 inch
Độ phân giải gốc của HP 240R G10-C3RU7AT là Full HD (1920 x 1080). Giữ độ phân giải này và thay đổi tỷ lệ chữ trong hệ điều hành để đường nét hiển thị rõ hơn.' ELSE description END,
  specs = CASE WHEN specs = 'CPU: Intel Core 5 Raptor Lake - 120U;RAM: 16 GB;Ổ cứng: 512 GB SSD PCIe M.2 (2280) (Có thể tháo rời, lắp thanh khác tối đa 1 TB (2280));Card màn hình: Card tích hợp - Intel UHD Graphics;Kích thước màn hình: 14 inch;Độ phân giải: Full HD (1920 x 1080);Tấm nền: IPS;Số nhân: 10;Số luồng: 12;Loại RAM: DDR4 (1 khe 16 GB + 1 khe rời);Hỗ trợ RAM tối đa: 32 GB;Thông tin Pin: 3 cell, 41.04 Wh;Hệ điều hành: Windows 11 Home SL;Tốc độ CPU: 1.40 GHz (Lên đến 5.00 GHz khi tải nặng);Tốc độ Bus RAM: 3200 MHz;Độ phủ màu: 45% NTSC;Webcam: HD webcam;Đèn bàn phím: Không có đèn;Bảo mật: Công tắc khoá camera;Kích thước: Dài 323.7 mm - Rộng 215 mm - Dày 9.3 mm - Nặng 1.402 kg'
  THEN 'CPU: Intel Core 5 Raptor Lake - 120U;RAM: 16 GB;Ổ cứng: 512 GB SSD PCIe M.2 (2280) (Có thể tháo rời, lắp thanh khác tối đa 1 TB (2280));Card màn hình: Card tích hợp - Intel UHD Graphics;Kích thước màn hình: 14 inch;Độ phân giải: Full HD (1920 x 1080);Tấm nền: IPS;Số nhân: 10;Số luồng: 12;Loại RAM: DDR4 (1 khe 16 GB + 1 khe rời);Hỗ trợ RAM tối đa: 32 GB;Thông tin Pin: 3 cell, 41.04 Wh;Hệ điều hành: Windows 11 Home SL;Tốc độ CPU: 1.40 GHz (Lên đến 5.00 GHz khi tải nặng);Tốc độ Bus RAM: 3200 MHz;Độ phủ màu: 45% NTSC;Webcam: HD webcam;Đèn bàn phím: Không có đèn;Bảo mật: Công tắc khoá camera;Kích thước: Dài 323.7 mm - Rộng 215 mm - Dày 9.3 mm - Nặng 1.402 kg;Công nghệ màn hình: 300 nits, Chống chói Anti Glare;Kết nối không dây: Wi-Fi 6 (802.11ax), Bluetooth 5.4;Cổng giao tiếp: HDMI, 2 x USB 3.2, Jack tai nghe 3.5 mm, 1 x USB 3.2 Gen 2 Type-C (hỗ trợ DisplayPort, Power delivery, HP Sleep and Charge);Công nghệ âm thanh: Dual speakers, Realtek High Definition Audio;Chất liệu: Vỏ nhựa' ELSE specs END
WHERE id = 459 AND sku = 'AK-459' AND name = 'HP 240R G10-C3RU7AT';

UPDATE products SET
  description = CASE WHEN description = ('Dell 15 DC15255-DC5R5973W1-2Y dùng AMD Ryzen 5 - 7530U và RAM 16 GB để xử lý bảng tính, họp trực tuyến và mở nhiều tài liệu cùng lúc. Màn hình 15.6 inch cho phép làm việc ngay cả khi không có màn hình rời.

RAM ảnh hưởng đến số tài liệu và thẻ trình duyệt có thể mở cùng lúc. Khi làm việc với bảng tính lớn, hãy thử đặt cửa sổ dữ liệu cạnh báo cáo và điều chỉnh tỷ lệ hiển thị để đọc rõ các cột.') AND image='/catalog/460-1.webp' AND gallery='/catalog/460-2.webp,/catalog/460-3.webp,/catalog/views/460-4.webp,/catalog/views/460-5.webp'
  THEN '## [3] Ryzen sáu nhân cho công việc nhóm
Dell 15 dùng Ryzen 5 7530U để xử lý bảng dữ liệu trong lúc mở nhiều tab trình duyệt. Khung 15,6 inch phù hợp khi cùng đồng nghiệp xem một bản trình bày.

## [1] Ryzen 5 7530U
Bộ xử lý AMD phối hợp với Radeon tích hợp để hiển thị bài giảng và bản trình bày. SSD NVMe 512 GB cho phép giữ các tệp thường mở trên máy.

## [5] Màn hình 15.6 inch
Độ phân giải gốc của Dell 15 DC15255-DC5R5973W1-2Y là Full HD (1920 x 1200). Ở tần số 120 Hz, màn hình cập nhật nhanh khi cuộn nội dung hay theo dõi chuyển động trong trò chơi.' ELSE description END,
  specs = CASE WHEN specs = 'CPU: AMD Ryzen 5 - 7530U;RAM: 16 GB;Ổ cứng: 512 GB SSD M.2 NVMe PCIe 4.0 (Có thể tháo ra, lắp thanh khác tối đa 1 TB);Card màn hình: Card tích hợp - AMD Radeon Graphics;Kích thước màn hình: 15.6 inch;Độ phân giải: Full HD (1920 x 1200);Tấm nền: WVA;Tần số: 120 Hz;Số nhân: 6;Số luồng: 12;Loại RAM: DDR4 (1 khe 16 GB + 1 khe rời);Hỗ trợ RAM tối đa: 16 GB;Thông tin Pin: 3-cell Li-ion, 41 Wh;Hệ điều hành: Windows 11 Home + Office Home 2024 + Microsoft 365 Basic 1 năm;Tốc độ CPU: 2.00 GHz (Lên đến 4.50 GHz khi tải nặng);Hiệu năng xử lý AI (TOPS): 2,2;Tốc độ Bus RAM: 3200 MHz;Độ phủ màu: 45% NTSC;Khe đọc thẻ nhớ: SD;Webcam: HD webcam'
  THEN 'CPU: AMD Ryzen 5 - 7530U;RAM: 16 GB;Ổ cứng: 512 GB SSD M.2 NVMe PCIe 4.0 (Có thể tháo ra, lắp thanh khác tối đa 1 TB);Card màn hình: Card tích hợp - AMD Radeon Graphics;Kích thước màn hình: 15.6 inch;Độ phân giải: Full HD (1920 x 1200);Tấm nền: WVA;Tần số: 120 Hz;Số nhân: 6;Số luồng: 12;Loại RAM: DDR4 (1 khe 16 GB + 1 khe rời);Hỗ trợ RAM tối đa: 16 GB;Thông tin Pin: 3-cell Li-ion, 41 Wh;Hệ điều hành: Windows 11 Home + Office Home 2024 + Microsoft 365 Basic 1 năm;Tốc độ CPU: 2.00 GHz (Lên đến 4.50 GHz khi tải nặng);Hiệu năng xử lý AI (TOPS): 2,2;Tốc độ Bus RAM: 3200 MHz;Độ phủ màu: 45% NTSC;Khe đọc thẻ nhớ: SD;Webcam: HD webcam;Công nghệ màn hình: 250 nits, Chống chói Anti Glare;Kết nối không dây: Bluetooth, Wi-Fi 5(802.11ac);Cổng giao tiếp: 1 x USB 2.0, 1 x USB 3.2 Gen 1 Type-C, 1 x USB 3.2, HDMI 1.4, 1 x Headphone/microphone combo;Công nghệ âm thanh: Realtek Audio;Chất liệu: Vỏ nhựa' ELSE specs END
WHERE id = 460 AND sku = 'AK-460' AND name = 'Dell 15 DC15255-DC5R5973W1-2Y';

UPDATE products SET
  description = CASE WHEN description = ('HP 15 fc0023AU-D0BH1PA dùng AMD Ryzen 5 - 7520U và RAM 16 GB để xử lý bảng tính, họp trực tuyến và mở nhiều tài liệu cùng lúc. Màn hình 15.6 inch cho phép làm việc ngay cả khi không có màn hình rời.

RAM ảnh hưởng đến số tài liệu và thẻ trình duyệt có thể mở cùng lúc. Khi làm việc với bảng tính lớn, hãy thử đặt cửa sổ dữ liệu cạnh báo cáo và điều chỉnh tỷ lệ hiển thị để đọc rõ các cột.') AND image='/catalog/461-1.webp' AND gallery='/catalog/461-2.webp,/catalog/461-3.webp,/catalog/views/461-4.webp,/catalog/views/461-5.webp'
  THEN '## [1] Soạn bài trên màn hình Full HD
HP 15 fc0023AU dùng Radeon 610M tích hợp để hiển thị bài giảng và video. Tấm nền 15,6 inch đủ rộng để đặt phần ghi chú cạnh nội dung trình chiếu.

## [4] 16 GB cho các cửa sổ học tập
Ryzen 5 7520U dùng chung bộ nhớ máy với Radeon 610M. Cấu hình 16 GB giúp dành RAM cho cả trình duyệt, ứng dụng gọi video và đồ họa tích hợp.

## [2] Màn hình 15.6 inch
Độ phân giải gốc của HP 15 fc0023AU-D0BH1PA là Full HD (1920 x 1080). Giữ độ phân giải này và thay đổi tỷ lệ chữ trong hệ điều hành để đường nét hiển thị rõ hơn.' ELSE description END,
  specs = CASE WHEN specs = 'CPU: AMD Ryzen 5 - 7520U;RAM: 16 GB;Ổ cứng: 512 GB SSD M.2 NVMe PCIe;Card màn hình: Card tích hợp - AMD Radeon 610M Graphics;Kích thước màn hình: 15.6 inch;Độ phân giải: Full HD (1920 x 1080);Số nhân: 4;Số luồng: 8;Loại RAM: LPDDR5 (Onboard);Hỗ trợ RAM tối đa: 16 GB;Thông tin Pin: 3-cell Li-ion, 41 Wh;Hệ điều hành: Windows 11 Home SL;Tốc độ CPU: 2.80 GHz (Lên đến 4.30 GHz khi tải nặng);Tốc độ Bus RAM: 5500 MHz;Độ phủ màu: 45% NTSC;Webcam: HP True Vision 720p HD camera;Đèn bàn phím: Không có đèn;Công nghệ âm thanh: Dual speakers;Kích thước: Dài 359.8 mm - Rộng 236 mm - Dày 18.6 mm - Nặng 1.59 kg;Chất liệu: Vỏ nhựa'
  THEN 'CPU: AMD Ryzen 5 - 7520U;RAM: 16 GB;Ổ cứng: 512 GB SSD M.2 NVMe PCIe;Card màn hình: Card tích hợp - AMD Radeon 610M Graphics;Kích thước màn hình: 15.6 inch;Độ phân giải: Full HD (1920 x 1080);Số nhân: 4;Số luồng: 8;Loại RAM: LPDDR5 (Onboard);Hỗ trợ RAM tối đa: 16 GB;Thông tin Pin: 3-cell Li-ion, 41 Wh;Hệ điều hành: Windows 11 Home SL;Tốc độ CPU: 2.80 GHz (Lên đến 4.30 GHz khi tải nặng);Tốc độ Bus RAM: 5500 MHz;Độ phủ màu: 45% NTSC;Webcam: HP True Vision 720p HD camera;Đèn bàn phím: Không có đèn;Công nghệ âm thanh: Dual speakers;Kích thước: Dài 359.8 mm - Rộng 236 mm - Dày 18.6 mm - Nặng 1.59 kg;Chất liệu: Vỏ nhựa;Công nghệ màn hình: 250 nits, Micro-edge, Chống chói Anti Glare;Kết nối không dây: Bluetooth 5.4, Wi-Fi 6 (2 x 2);Cổng giao tiếp: 1 x Headphone/microphone combo, 1 x USB Type-C (chỉ hỗ trợ truyền dữ liệu), HDMI 1.4, 2 x USB Type-A;Bảo mật: TPM 2.0, Công tắc khoá camera' ELSE specs END
WHERE id = 461 AND sku = 'AK-461' AND name = 'HP 15 fc0023AU-D0BH1PA';

UPDATE products SET
  description = CASE WHEN description = ('MSI Modern 15 F1MG-1264VN dùng Intel Core 5 120U và RAM 16 GB để xử lý bảng tính, họp trực tuyến và mở nhiều tài liệu cùng lúc. Màn hình 15.6 inch cho phép làm việc ngay cả khi không có màn hình rời.

RAM ảnh hưởng đến số tài liệu và thẻ trình duyệt có thể mở cùng lúc. Khi làm việc với bảng tính lớn, hãy thử đặt cửa sổ dữ liệu cạnh báo cáo và điều chỉnh tỷ lệ hiển thị để đọc rõ các cột.') AND image='/catalog/462-1.webp' AND gallery='/catalog/462-3.webp,/catalog/views/462-3.webp,/catalog/views/462-4.webp,/catalog/views/462-5.webp'
  THEN '## [4] Tách dữ liệu làm việc khỏi kho lưu trữ
MSI Modern 15 có SSD M.2 512 GB cho phần mềm thường dùng. Core 5 120U cùng đồ họa tích hợp phù hợp với công việc chủ yếu trên trình duyệt.

## [3] Bộ nhớ DDR4 thay thế được
Modern 15 có hai thanh 8 GB lắp trên hai khe. Muốn vượt mức 16 GB hiện tại, bạn cần thay ít nhất một thanh thay vì chỉ cắm thêm.

## [5] Màn hình 15.6 inch
Độ phân giải gốc của MSI Modern 15 F1MG-1264VN là Full HD (1920 x 1080). Giữ độ phân giải này và thay đổi tỷ lệ chữ trong hệ điều hành để đường nét hiển thị rõ hơn.' ELSE description END,
  specs = CASE WHEN specs = 'CPU: Intel Core 5 120U;RAM: 16 GB;Ổ cứng: 512 GB SSD PCIe M.2 (2280);Card màn hình: Intel Graphics;Kích thước màn hình: 15.6 inch;Độ phân giải: Full HD (1920 x 1080);Tấm nền: IPS;Số luồng: 12;Loại RAM: DDR4 (1 khe 8 GB + 1 khe 8 GB);Hỗ trợ RAM tối đa: 64 GB;Thông tin Pin: 3-cell, 46.8 Wh;Hệ điều hành: Windows 11 Home SL;Tốc độ CPU: 1.45 GHz;Tốc độ Bus RAM: 3200 MHz;Khe đọc thẻ nhớ: Micro SD;Webcam: HD webcam;Đèn bàn phím: Đơn sắc - Màu trắng;Công nghệ âm thanh: Hi-Res Audio;Chất liệu: Plastic (nhựa dẻo)'
  THEN 'CPU: Intel Core 5 120U;RAM: 16 GB;Ổ cứng: 512 GB SSD PCIe M.2 (2280);Card màn hình: Intel Graphics;Kích thước màn hình: 15.6 inch;Độ phân giải: Full HD (1920 x 1080);Tấm nền: IPS;Số luồng: 12;Loại RAM: DDR4 (1 khe 8 GB + 1 khe 8 GB);Hỗ trợ RAM tối đa: 64 GB;Thông tin Pin: 3-cell, 46.8 Wh;Hệ điều hành: Windows 11 Home SL;Tốc độ CPU: 1.45 GHz;Tốc độ Bus RAM: 3200 MHz;Khe đọc thẻ nhớ: Micro SD;Webcam: HD webcam;Đèn bàn phím: Đơn sắc - Màu trắng;Công nghệ âm thanh: Hi-Res Audio;Chất liệu: Plastic (nhựa dẻo);Kết nối không dây: Bluetooth 5.3 + LE, Wi-Fi 6;Cổng giao tiếp: 1 x USB 3.2 Gen 2 Type-C, HDMI, 3 x USB 3.2 Gen 1 Type-A, LAN (RJ45), 1 x Headphone/ Microphone combo audio jack' ELSE specs END
WHERE id = 462 AND sku = 'AK-462' AND name = 'MSI Modern 15 F1MG-1264VN';

UPDATE products SET
  description = CASE WHEN description = ('Lenovo IdeaPad Slim 3 15IPH11-83UR00A4VN dùng Intel Core Ultra 5 Panther Lake - 322 và RAM 16 GB để xử lý bảng tính, họp trực tuyến và mở nhiều tài liệu cùng lúc. Màn hình 15.3 inch cho phép làm việc ngay cả khi không có màn hình rời.

RAM ảnh hưởng đến số tài liệu và thẻ trình duyệt có thể mở cùng lúc. Khi làm việc với bảng tính lớn, hãy thử đặt cửa sổ dữ liệu cạnh báo cáo và điều chỉnh tỷ lệ hiển thị để đọc rõ các cột.') AND image='/catalog/463-1.webp' AND gallery='/catalog/463-2.webp,/catalog/463-3.webp,/catalog/views/463-4.webp,/catalog/views/463-5.webp'
  THEN '## [3] Thêm chiều cao cho trang tài liệu
IdeaPad Slim 3 có màn hình 15,3 inch tỷ lệ 16:10. Ở cùng tỷ lệ thu phóng, độ cao 1200 pixel cho phép xem nhiều hàng hơn màn hình Full HD.

## [4] Lưu dự án trên SSD 512 GB
Core Ultra 5 322 dùng 16 GB RAM khi xử lý tài liệu đang mở. SSD giữ bản gốc và các phiên bản lưu tự động để tiếp tục công việc sau khi tắt máy.

## [1] Màn hình 15.3 inch
Độ phân giải gốc của Lenovo IdeaPad Slim 3 15IPH11-83UR00A4VN là WUXGA (1920 x 1200). Ở tần số 60 Hz, màn hình cập nhật nhanh khi cuộn nội dung hay theo dõi chuyển động trong trò chơi.' ELSE description END,
  specs = CASE WHEN specs = 'SSD: 512 GB;CPU: Intel Core Ultra 5 Panther Lake - 322;RAM: 16 GB;Card màn hình: Card tích hợp - Intel Graphics;Kích thước màn hình: 15.3 inch;Độ phân giải: WUXGA (1920 x 1200);Tấm nền: IPS;Tần số: 60 Hz;Số nhân: 6;Số luồng: 6;Loại RAM: DDR5 (1 khe RAM);Hỗ trợ RAM tối đa: 16 GB;Thông tin Pin: 3-cell Li-ion, 60 Wh;Hệ điều hành: Windows 11 Home SL;Tốc độ CPU: 2.50 GHz (Lên đến 4.40 GHz khi tải nặng);Hiệu năng xử lý AI (TOPS): Lên đến 46 TOPS;Tốc độ Bus RAM: 5600 MHz;Độ phủ màu: 45% NTSC;Khe đọc thẻ nhớ: SD;Webcam: FHD Webcam, IR camera'
  THEN 'SSD: 512 GB;CPU: Intel Core Ultra 5 Panther Lake - 322;RAM: 16 GB;Card màn hình: Card tích hợp - Intel Graphics;Kích thước màn hình: 15.3 inch;Độ phân giải: WUXGA (1920 x 1200);Tấm nền: IPS;Tần số: 60 Hz;Số nhân: 6;Số luồng: 6;Loại RAM: DDR5 (1 khe RAM);Hỗ trợ RAM tối đa: 16 GB;Thông tin Pin: 3-cell Li-ion, 60 Wh;Hệ điều hành: Windows 11 Home SL;Tốc độ CPU: 2.50 GHz (Lên đến 4.40 GHz khi tải nặng);Hiệu năng xử lý AI (TOPS): Lên đến 46 TOPS;Tốc độ Bus RAM: 5600 MHz;Độ phủ màu: 45% NTSC;Khe đọc thẻ nhớ: SD;Webcam: FHD Webcam, IR camera;Công nghệ màn hình: Chống chói Anti Glare, 400 nits;Kết nối không dây: Wi-Fi 6 (802.11ax), Bluetooth 5.3;Cổng giao tiếp: Jack tai nghe 3.5 mm, 1 x USB-C (hỗ trợ Power Delivery và DisplayPort 1.2), 2 x USB Type-A, HDMI 1.4;Bảo mật: TPM 2.0, Nhận diện khuôn mặt (FaceID), Công tắc khoá camera;Công nghệ âm thanh: High Definition (HD) Audio, Dolby Audio;Chất liệu: Mặt lưng nhôm - Mặt dưới nhựa' ELSE specs END
WHERE id = 463 AND sku = 'AK-463' AND name = 'Lenovo IdeaPad Slim 3 15IPH11-83UR00A4VN';

UPDATE products SET
  description = CASE WHEN description = ('ASUS Zenbook 14 UX3405CA-ST629W dùng Intel Core Ultra 7 Arrow Lake - 255H và RAM 32 GB để xử lý bảng tính, họp trực tuyến và mở nhiều tài liệu cùng lúc. Màn hình 14 inch cho phép làm việc ngay cả khi không có màn hình rời.

RAM ảnh hưởng đến số tài liệu và thẻ trình duyệt có thể mở cùng lúc. Khi làm việc với bảng tính lớn, hãy thử đặt cửa sổ dữ liệu cạnh báo cáo và điều chỉnh tỷ lệ hiển thị để đọc rõ các cột.') AND image='/catalog/464-1.webp' AND gallery='/catalog/464-2.webp,/catalog/464-3.webp,/catalog/views/464-4.webp,/catalog/views/464-5.webp'
  THEN '## [1] Độ phân giải 3K trên 14 inch
Zenbook 14 hiển thị chi tiết nhỏ ở độ phân giải 2880 × 1800. Với 32 GB RAM, bạn có thể mở đồng thời ảnh gốc và nhiều phiên bản chỉnh màu.

## [4] Intel Core Ultra 7 Arrow Lake 255H
Máy có 32 GB RAM và ổ SSD 512 GB. Phần mềm biên tập có thể giữ dữ liệu đang xử lý trong RAM, đồng thời ghi các tệp trung gian xuống SSD.

## [5] Màn hình 14 inch
Độ phân giải gốc của ASUS Zenbook 14 UX3405CA-ST629W là 3K (2880 x 1800) OLED. Ở tần số 120 Hz, màn hình cập nhật nhanh khi cuộn nội dung hay theo dõi chuyển động trong trò chơi.' ELSE description END,
  specs = CASE WHEN specs = 'CPU: Intel Core Ultra 7 Arrow Lake - 255H;RAM: 32 GB;Ổ cứng: 512 GB SSD M.2 NVMe PCIe 4.0;Card màn hình: Card tích hợp - Intel Arc Graphics;Kích thước màn hình: 14 inch;Độ phân giải: 3K (2880 x 1800) OLED;Tấm nền: OLED;Tần số: 120 Hz;Số nhân: 16;Số luồng: 16;Loại RAM: LPDDR5X (Onboard);Hỗ trợ RAM tối đa: 32 GB;Thông tin Pin: 4-cell Li-ion, 75 Wh;Hệ điều hành: Windows 11 Home;Tốc độ CPU: 2.00 GHz (Lên đến 5.10 GHz khi tải nặng);NPU: Intel AI Boost;Hiệu năng xử lý AI (TOPS): Lên đến 13 TOPS;Tốc độ Bus RAM: 7467 MHz;Độ phủ màu: 100% DCI-P3;Webcam: FHD Webcam, IR camera'
  THEN 'CPU: Intel Core Ultra 7 Arrow Lake - 255H;RAM: 32 GB;Ổ cứng: 512 GB SSD M.2 NVMe PCIe 4.0;Card màn hình: Card tích hợp - Intel Arc Graphics;Kích thước màn hình: 14 inch;Độ phân giải: 3K (2880 x 1800) OLED;Tấm nền: OLED;Tần số: 120 Hz;Số nhân: 16;Số luồng: 16;Loại RAM: LPDDR5X (Onboard);Hỗ trợ RAM tối đa: 32 GB;Thông tin Pin: 4-cell Li-ion, 75 Wh;Hệ điều hành: Windows 11 Home;Tốc độ CPU: 2.00 GHz (Lên đến 5.10 GHz khi tải nặng);NPU: Intel AI Boost;Hiệu năng xử lý AI (TOPS): Lên đến 13 TOPS;Tốc độ Bus RAM: 7467 MHz;Độ phủ màu: 100% DCI-P3;Webcam: FHD Webcam, IR camera;Công nghệ màn hình: 500 nits, Màn hình bảo vệ mắt - EYE CARE, Glossy Display, Low Blue Light, DisplayHDR True Black 1000, 1.07 tỷ màu;Kết nối không dây: Bluetooth 5.4, Wi-Fi 7 (802.11be);Cổng giao tiếp: 2 x Thunderbolt 4 (hỗ trợ Power Delivery, DisplayPort), HDMI 2.1, Jack tai nghe 3.5 mm, 1 x USB-A (hỗ trợ USB 3.2 Gen 1);Đèn bàn phím: Đơn sắc - Màu trắng;Bảo mật: TPM 2.0, Công tắc khoá camera, Nhận diện khuôn mặt (FaceID);Công nghệ âm thanh: Công nghệ Smart AMP;Chất liệu: Vỏ kim loại' ELSE specs END
WHERE id = 464 AND sku = 'AK-464' AND name = 'ASUS Zenbook 14 UX3405CA-ST629W';

UPDATE products SET
  description = CASE WHEN description = ('Tấm nền 180 Hz giúp theo dõi chuyển động trong các trò chơi có nhịp độ nhanh. RTX 3050 cũng hỗ trợ tăng tốc trong ứng dụng đồ họa tương thích.

Chọn mức thiết lập hình ảnh theo từng trò chơi để cân bằng độ chi tiết và tốc độ khung hình.

Với game thi đấu, ưu tiên tốc độ khung hình và độ trễ. Với game thế giới mở, hãy thử tăng chất lượng kết cấu từng mức và theo dõi mức sử dụng bộ nhớ đồ họa trước khi bật thêm hiệu ứng.') AND image='/catalog/323-1.webp' AND gallery='/catalog/323-2.webp,/catalog/323-3.webp,/catalog/views/323-4.webp,/catalog/views/323-5.webp'
  THEN '## [3] Kết hợp lập trình và chơi game
Nitro V 15 chia tải giữa Core 7 240H và RTX 3050. CPU đảm nhận khâu biên dịch, còn GPU rời dùng để kiểm thử cảnh 3D trong trình chỉnh sửa.

## [5] Core 7 240H
Máy có 16 GB RAM và ổ SSD 512 GB. Đồ họa GeForce RTX 3050 phụ trách dựng khung hình, tách phần việc này khỏi CPU.

## [1] Màn hình 15.6 inch
Độ phân giải gốc của Acer Nitro V 15 ANV15-52-74UM là 1920 × 1080. Ở tần số 180 Hz, màn hình cập nhật nhanh khi cuộn nội dung hay theo dõi chuyển động trong trò chơi.' ELSE description END,
  specs = CASE WHEN specs = 'CPU: Core 7 240H;RAM: 16 GB;SSD: 512 GB;Đồ họa: GeForce RTX 3050;Màn hình: 15,6 inch;Độ phân giải: 1920 × 1080;Tần số: 180 Hz;Hệ điều hành: Windows 11;Dòng CPU: Core 7;Dòng GPU: RTX 3050;Kích thước màn hình: 15.6 inch'
  THEN 'CPU: Core 7 240H;RAM: 16 GB;SSD: 512 GB;Đồ họa: GeForce RTX 3050;Màn hình: 15,6 inch;Độ phân giải: 1920 × 1080;Tần số: 180 Hz;Hệ điều hành: Windows 11;Dòng CPU: Core 7;Dòng GPU: RTX 3050;Kích thước màn hình: 15.6 inch' ELSE specs END
WHERE id = 323 AND sku = 'AK-323' AND name = 'Acer Nitro V 15 ANV15-52-74UM';

UPDATE products SET
  description = CASE WHEN description = ('Aspire 7 kết hợp màn hình Full HD với card rời 4 GB, phù hợp cho học tập, dựng video ngắn và chơi game sau giờ học.

Với các trò chơi cần nhiều bộ nhớ đồ họa, giảm chất lượng vân bề mặt sẽ giúp hạn chế tình trạng giật hình.

Với game thi đấu, ưu tiên tốc độ khung hình và độ trễ. Với game thế giới mở, hãy thử tăng chất lượng kết cấu từng mức và theo dõi mức sử dụng bộ nhớ đồ họa trước khi bật thêm hiệu ứng.') AND image='/catalog/324-1.webp' AND gallery='/catalog/324-2.webp,/catalog/324-3.webp,/catalog/views/324-4.webp,/catalog/views/324-5.webp'
  THEN '## [3] Đồ họa rời trong thiết kế giản dị
Aspire 7 dùng RTX 3050 bản 4 GB cho cả ứng dụng tăng tốc bằng GPU và game Full HD. Khi dựng bài thuyết trình 3D, nên theo dõi dung lượng kết cấu.

## [1] Core 5 210H và RTX 3050
CPU dòng H đảm nhiệm các bước chuẩn bị dữ liệu trong khi GPU xử lý hình ảnh. Bộ nhớ đồ họa 4 GB tách biệt với 16 GB RAM hệ thống.

## [5] Màn hình 15.6 inch
Độ phân giải gốc của Acer Aspire 7 A715-59G-59RD là 1920 × 1080. Ở tần số 144 Hz, màn hình cập nhật nhanh khi cuộn nội dung hay theo dõi chuyển động trong trò chơi.' ELSE description END,
  specs = CASE WHEN specs = 'CPU: Core 5 210H;RAM: 16 GB;SSD: 512 GB;Đồ họa: GeForce RTX 3050;VRAM: 4 GB;Màn hình: 15,6 inch;Độ phân giải: 1920 × 1080;Tần số: 144 Hz;Hệ điều hành: Windows 11;Dòng CPU: Core 5;Dòng GPU: RTX 3050;Kích thước màn hình: 15.6 inch'
  THEN 'CPU: Core 5 210H;RAM: 16 GB;SSD: 512 GB;Đồ họa: GeForce RTX 3050;VRAM: 4 GB;Màn hình: 15,6 inch;Độ phân giải: 1920 × 1080;Tần số: 144 Hz;Hệ điều hành: Windows 11;Dòng CPU: Core 5;Dòng GPU: RTX 3050;Kích thước màn hình: 15.6 inch' ELSE specs END
WHERE id = 324 AND sku = 'AK-324' AND name = 'Acer Aspire 7 A715-59G-59RD';

UPDATE products SET
  description = CASE WHEN description = ('ASUS TUF Gaming A15 FA506NCQ-HN005W kết hợp AMD Ryzen 7 - 170 và RAM 16 GB cho nhu cầu chơi game lẫn biên tập video. Cấu hình đồ họa của phiên bản này là Card rời - NVIDIA GeForce RTX 3050, 4 GB, đảm nhận việc kết xuất hình ảnh trong game.

Với game thi đấu, ưu tiên tốc độ khung hình và độ trễ. Với game thế giới mở, hãy thử tăng chất lượng kết cấu từng mức và theo dõi mức sử dụng bộ nhớ đồ họa trước khi bật thêm hiệu ứng.') AND image='/catalog/465-1.webp' AND gallery='/catalog/465-2.webp,/catalog/465-3.webp,/catalog/views/465-4.webp,/catalog/views/465-5.webp'
  THEN '## [3] Không gian phím cho thao tác nhanh
TUF Gaming A15 kết hợp bàn phím có cụm số với màn hình 15,6 inch. Bản RTX 3050 4 GB phù hợp để thử từng mức thiết lập đồ họa ở 1080p.

## [4] AMD Ryzen 7 170
Máy có 16 GB RAM và ổ SSD 512 GB. Đồ họa NVIDIA GeForce RTX 3050, 4 GB phụ trách dựng khung hình, tách phần việc này khỏi CPU.

## [5] Màn hình 15.6 inch
Độ phân giải gốc của ASUS TUF Gaming A15 FA506NCQ-HN005W là Full HD (1920 x 1080). Ở tần số 144 Hz, màn hình cập nhật nhanh khi cuộn nội dung hay theo dõi chuyển động trong trò chơi.' ELSE description END,
  specs = CASE WHEN specs = 'SSD: 512 GB;CPU: AMD Ryzen 7 - 170;RAM: 16 GB;Card màn hình: Card rời - NVIDIA GeForce RTX 3050, 4 GB;Kích thước màn hình: 15.6 inch;Độ phân giải: Full HD (1920 x 1080);Tấm nền: IPS;Tần số: 144 Hz;Số nhân: 8;Số luồng: 16;Loại RAM: DDR5 (1 khe 16 GB + 1 khe rời);Hỗ trợ RAM tối đa: 64 GB;Thông tin Pin: 3-cell Li-ion, 48 Wh;Hệ điều hành: Windows 11 Home;Tốc độ CPU: 3.20 GHz (Lên đến 4.75 GHz khi tải nặng);Hiệu năng xử lý AI (TOPS): Lên đến 110 TOPS;Số nhân GPU: 2048 CUDA Cores;Công suất đồ hoạ - TGP: 60 W - 75 W;Tốc độ Bus RAM: 4800 MHz;Webcam: HD webcam'
  THEN 'SSD: 512 GB;CPU: AMD Ryzen 7 - 170;RAM: 16 GB;Card màn hình: Card rời - NVIDIA GeForce RTX 3050, 4 GB;Kích thước màn hình: 15.6 inch;Độ phân giải: Full HD (1920 x 1080);Tấm nền: IPS;Tần số: 144 Hz;Số nhân: 8;Số luồng: 16;Loại RAM: DDR5 (1 khe 16 GB + 1 khe rời);Hỗ trợ RAM tối đa: 64 GB;Thông tin Pin: 3-cell Li-ion, 48 Wh;Hệ điều hành: Windows 11 Home;Tốc độ CPU: 3.20 GHz (Lên đến 4.75 GHz khi tải nặng);Hiệu năng xử lý AI (TOPS): Lên đến 110 TOPS;Số nhân GPU: 2048 CUDA Cores;Công suất đồ hoạ - TGP: 60 W - 75 W;Tốc độ Bus RAM: 4800 MHz;Webcam: HD webcam;Độ phủ màu: 62.5% sRGB, 45% NTSC, 47.34% Adobe RGB;Công nghệ màn hình: 250 nits, Chống chói Anti Glare, Adaptive-Sync;Kết nối không dây: Bluetooth 5.3, Wi-Fi 6 (802.11ax);Cổng giao tiếp: 3 x USB 3.2, LAN (RJ45), 1 x USB 3.2 Gen 2 Type-C (Hỗ trợ DisplayPort), Jack tai nghe 3.5 mm;Đèn bàn phím: Đèn chuyển màu RGB - 1 vùng;Bảo mật: TPM 2.0;Công nghệ âm thanh: Realtek High Definition Audio, AI noise-canceling technology, DTS Audio;Chất liệu: Vỏ nhựa' ELSE specs END
WHERE id = 465 AND sku = 'AK-465' AND name = 'ASUS TUF Gaming A15 FA506NCQ-HN005W';

UPDATE products SET
  description = CASE WHEN description = ('HP Gaming VICTUS 15 fa2731TX-B85LNPA kết hợp Intel Core i5 Raptor Lake - 13420H và RAM 16 GB cho nhu cầu chơi game lẫn biên tập video. Cấu hình đồ họa của phiên bản này là Card rời - NVIDIA GeForce RTX 3050, 6 GB, đảm nhận việc kết xuất hình ảnh trong game.

Với game thi đấu, ưu tiên tốc độ khung hình và độ trễ. Với game thế giới mở, hãy thử tăng chất lượng kết cấu từng mức và theo dõi mức sử dụng bộ nhớ đồ họa trước khi bật thêm hiệu ứng.') AND image='/catalog/466-1.webp' AND gallery='/catalog/466-2.webp,/catalog/466-3.webp,/catalog/views/466-4.webp,/catalog/views/466-5.webp'
  THEN '## [1] Bản RTX 3050 có 6 GB riêng
Victus 15 fa2731TX có thêm vùng nhớ cho kết cấu ở độ phân giải Full HD. Core i5-13420H xử lý các tác vụ nền khi GPU đang dựng khung hình.

## [4] Intel Core i5 Raptor Lake 13420H
Máy có 16 GB RAM và ổ SSD 512 GB. Đồ họa NVIDIA GeForce RTX 3050, 6 GB phụ trách dựng khung hình, tách phần việc này khỏi CPU.

## [5] Màn hình 15.6 inch
Độ phân giải gốc của HP Gaming VICTUS 15 fa2731TX-B85LNPA là Full HD (1920 x 1080). Ở tần số 144 Hz, màn hình cập nhật nhanh khi cuộn nội dung hay theo dõi chuyển động trong trò chơi.' ELSE description END,
  specs = CASE WHEN specs = 'CPU: Intel Core i5 Raptor Lake - 13420H;RAM: 16 GB;Ổ cứng: 512 GB SSD NVMe PCIe (Có thể tháo ra, lắp thanh khác tối đa 2 TB);Card màn hình: Card rời - NVIDIA GeForce RTX 3050, 6 GB;Kích thước màn hình: 15.6 inch;Độ phân giải: Full HD (1920 x 1080);Tấm nền: IPS;Tần số: 144 Hz;Số nhân: 8;Số luồng: 12;Loại RAM: DDR4 (1 khe 16 GB + 1 khe rời);Hỗ trợ RAM tối đa: 32 GB;Thông tin Pin: 3-cell Li-ion, 52.5 Wh;Hệ điều hành: Windows 11 Home SL;Tốc độ CPU: 2.10 GHz (Lên đến 4.60 GHz khi tải nặng);Số nhân GPU: 2304 CUDA Cores;Công suất đồ hoạ - TGP: 70 W;Tốc độ Bus RAM: 3200 MHz;Độ phủ màu: 62.5% sRGB;Webcam: HD webcam'
  THEN 'CPU: Intel Core i5 Raptor Lake - 13420H;RAM: 16 GB;Ổ cứng: 512 GB SSD NVMe PCIe (Có thể tháo ra, lắp thanh khác tối đa 2 TB);Card màn hình: Card rời - NVIDIA GeForce RTX 3050, 6 GB;Kích thước màn hình: 15.6 inch;Độ phân giải: Full HD (1920 x 1080);Tấm nền: IPS;Tần số: 144 Hz;Số nhân: 8;Số luồng: 12;Loại RAM: DDR4 (1 khe 16 GB + 1 khe rời);Hỗ trợ RAM tối đa: 32 GB;Thông tin Pin: 3-cell Li-ion, 52.5 Wh;Hệ điều hành: Windows 11 Home SL;Tốc độ CPU: 2.10 GHz (Lên đến 4.60 GHz khi tải nặng);Số nhân GPU: 2304 CUDA Cores;Công suất đồ hoạ - TGP: 70 W;Tốc độ Bus RAM: 3200 MHz;Độ phủ màu: 62.5% sRGB;Webcam: HD webcam;Công nghệ màn hình: 300 nits, Chống chói Anti Glare;Kết nối không dây: Bluetooth 5.4, Wi-Fi 6 (802.11ax);Cổng giao tiếp: 1 x USB Type-C (hỗ trợ DisplayPort 1.4), HDMI, 1 x Headphone/microphone combo, 2 x USB 3.2, LAN (RJ45);Đèn bàn phím: Đơn sắc - Màu trắng;Công nghệ âm thanh: Realtek High Definition Audio, HP Audio Boost, Audio by B&O, DTS:X ULTRA;Chất liệu: Vỏ nhựa' ELSE specs END
WHERE id = 466 AND sku = 'AK-466' AND name = 'HP Gaming VICTUS 15 fa2731TX-B85LNPA';

UPDATE products SET
  description = CASE WHEN description = ('MSI Cyborg 15 Black Edition A13VEO-2608VN kết hợp Intel Core i7 Raptor Lake - 13620H và RAM 16 GB cho nhu cầu chơi game lẫn biên tập video. Cấu hình đồ họa của phiên bản này là Card rời - NVIDIA GeForce RTX 4050, 6 GB, đảm nhận việc kết xuất hình ảnh trong game.

Với game thi đấu, ưu tiên tốc độ khung hình và độ trễ. Với game thế giới mở, hãy thử tăng chất lượng kết cấu từng mức và theo dõi mức sử dụng bộ nhớ đồ họa trước khi bật thêm hiệu ứng.') AND image='/catalog/467-1.webp' AND gallery='/catalog/467-2.webp,/catalog/467-3.webp,/catalog/views/467-4.webp,/catalog/views/467-5.webp'
  THEN '## [2] Khung hình bổ sung với RTX 4050
Cyborg 15 Black Edition hỗ trợ tạo khung hình bằng DLSS trong trò chơi tương thích. Đây là lựa chọn để thử khi muốn cảnh chuyển động trông liền mạch hơn.

## [4] Intel Core i7 Raptor Lake 13620H
Máy có 16 GB RAM và ổ SSD 512 GB. Đồ họa NVIDIA GeForce RTX 4050, 6 GB phụ trách dựng khung hình, tách phần việc này khỏi CPU.

## [5] Màn hình 15.6 inch
Độ phân giải gốc của MSI Cyborg 15 Black Edition A13VEO-2608VN là Full HD (1920 x 1080). Ở tần số 144 Hz, màn hình cập nhật nhanh khi cuộn nội dung hay theo dõi chuyển động trong trò chơi.' ELSE description END,
  specs = CASE WHEN specs = 'CPU: Intel Core i7 Raptor Lake - 13620H;RAM: 16 GB;Ổ cứng: 512 GB SSD M.2 NVMe PCIe 4.0;Card màn hình: Card rời - NVIDIA GeForce RTX 4050, 6 GB;Kích thước màn hình: 15.6 inch;Độ phân giải: Full HD (1920 x 1080);Tấm nền: IPS;Tần số: 144 Hz;Số nhân: 10;Số luồng: 16;Loại RAM: DDR4 (1 khe 8 GB + 1 khe 8 GB);Hỗ trợ RAM tối đa: 64 GB;Thông tin Pin: 3 cell, 53.5 Wh;Hệ điều hành: Windows 11 Home SL;Tốc độ CPU: 1.8 GHz;Hiệu năng xử lý AI (TOPS): Lên đến 194 TOPS;Số nhân GPU: 2560 CUDA Cores;Công suất đồ hoạ - TGP: 45 W;Tốc độ Bus RAM: 3200 MHz;Công nghệ màn hình: 250 nits'
  THEN 'CPU: Intel Core i7 Raptor Lake - 13620H;RAM: 16 GB;Ổ cứng: 512 GB SSD M.2 NVMe PCIe 4.0;Card màn hình: Card rời - NVIDIA GeForce RTX 4050, 6 GB;Kích thước màn hình: 15.6 inch;Độ phân giải: Full HD (1920 x 1080);Tấm nền: IPS;Tần số: 144 Hz;Số nhân: 10;Số luồng: 16;Loại RAM: DDR4 (1 khe 8 GB + 1 khe 8 GB);Hỗ trợ RAM tối đa: 64 GB;Thông tin Pin: 3 cell, 53.5 Wh;Hệ điều hành: Windows 11 Home SL;Tốc độ CPU: 1.8 GHz;Hiệu năng xử lý AI (TOPS): Lên đến 194 TOPS;Số nhân GPU: 2560 CUDA Cores;Công suất đồ hoạ - TGP: 45 W;Tốc độ Bus RAM: 3200 MHz;Công nghệ màn hình: 250 nits;Kết nối không dây: Bluetooth 5.3, Wi-Fi 6E (802.11ax);Cổng giao tiếp: LAN (RJ45), HDMI, 2 x USB 3.2, 1 x USB 3.2 Gen 2 Type-C (Hỗ trợ DisplayPort), 1 x Headphone/microphone combo;Đèn bàn phím: Đơn sắc - Màu xanh;Bảo mật: TPM 2.0;Công nghệ âm thanh: Realtek High Definition Audio;Webcam: HD webcam;Chất liệu: Khung kim loại - Mặt lưng nhựa' ELSE specs END
WHERE id = 467 AND sku = 'AK-467' AND name = 'MSI Cyborg 15 Black Edition A13VEO-2608VN';

UPDATE products SET
  description = CASE WHEN description = ('Lenovo Gaming LOQ 15IRX9-83DV003CVN kết hợp Intel Core i5 Raptor Lake - 13450HX và RAM 16 GB cho nhu cầu chơi game lẫn biên tập video. Cấu hình đồ họa của phiên bản này là Card rời - NVIDIA GeForce RTX 3050, 6 GB, đảm nhận việc kết xuất hình ảnh trong game.

Với game thi đấu, ưu tiên tốc độ khung hình và độ trễ. Với game thế giới mở, hãy thử tăng chất lượng kết cấu từng mức và theo dõi mức sử dụng bộ nhớ đồ họa trước khi bật thêm hiệu ứng.') AND image='/catalog/468-1.webp' AND gallery='/catalog/468-2.webp,/catalog/468-3.webp,/catalog/views/468-4.webp,/catalog/views/468-5.webp'
  THEN '## [3] CPU dòng HX cho dự án nhiều tệp
LOQ 15IRX9 dùng Core i5-13450HX cho các bước biên dịch song song. RTX 3050 6 GB đảm nhận phần hiển thị khi bạn chạy thử dự án sau đó.

## [4] RTX 3050 với 6 GB VRAM
LOQ dùng bộ nhớ đồ họa riêng cho kết cấu trò chơi. Nhờ vậy 16 GB RAM hệ thống vẫn dành cho hệ điều hành, phần mềm gọi thoại và dữ liệu của game.

## [1] Màn hình 15.6 inch
Độ phân giải gốc của Lenovo Gaming LOQ 15IRX9-83DV003CVN là Full HD (1920 x 1080). Ở tần số 144 Hz, màn hình cập nhật nhanh khi cuộn nội dung hay theo dõi chuyển động trong trò chơi.' ELSE description END,
  specs = CASE WHEN specs = 'CPU: Intel Core i5 Raptor Lake - 13450HX;RAM: 16 GB;Ổ cứng: 512 GB SSD NVMe PCIe 4.0 (Có thể tháo ra, lắp thanh khác tối đa 1 TB);Card màn hình: Card rời - NVIDIA GeForce RTX 3050, 6 GB;Kích thước màn hình: 15.6 inch;Độ phân giải: Full HD (1920 x 1080);Tần số: 144 Hz;Số nhân: 10;Số luồng: 16;Loại RAM: DDR5 (1 khe 16 GB + 1 khe rời);Hỗ trợ RAM tối đa: 32 GB;Thông tin Pin: 60 Wh;Hệ điều hành: Windows 11 Home SL;Tốc độ CPU: 2.40 GHz (Lên đến 4.60 GHz khi tải nặng);Hiệu năng xử lý AI (TOPS): Lên đến 142 TOPS;Số nhân GPU: 2040 CUDA Cores;Công suất đồ hoạ - TGP: 95 W;Tốc độ Bus RAM: 4800 MHz;Độ phủ màu: 100% sRGB;Webcam: HD webcam'
  THEN 'CPU: Intel Core i5 Raptor Lake - 13450HX;RAM: 16 GB;Ổ cứng: 512 GB SSD NVMe PCIe 4.0 (Có thể tháo ra, lắp thanh khác tối đa 1 TB);Card màn hình: Card rời - NVIDIA GeForce RTX 3050, 6 GB;Kích thước màn hình: 15.6 inch;Độ phân giải: Full HD (1920 x 1080);Tần số: 144 Hz;Số nhân: 10;Số luồng: 16;Loại RAM: DDR5 (1 khe 16 GB + 1 khe rời);Hỗ trợ RAM tối đa: 32 GB;Thông tin Pin: 60 Wh;Hệ điều hành: Windows 11 Home SL;Tốc độ CPU: 2.40 GHz (Lên đến 4.60 GHz khi tải nặng);Hiệu năng xử lý AI (TOPS): Lên đến 142 TOPS;Số nhân GPU: 2040 CUDA Cores;Công suất đồ hoạ - TGP: 95 W;Tốc độ Bus RAM: 4800 MHz;Độ phủ màu: 100% sRGB;Webcam: HD webcam;Công nghệ màn hình: G-Sync, Low Blue Light, Chống chói Anti Glare;Kết nối không dây: Wi-Fi 6 (802.11ax), Bluetooth 5.2;Đèn bàn phím: Đơn sắc - Màu trắng;Bảo mật: Công tắc khoá camera, TPM 2.0;Công nghệ âm thanh: Nahimic Audio;Chất liệu: Vỏ nhựa' ELSE specs END
WHERE id = 468 AND sku = 'AK-468' AND name = 'Lenovo Gaming LOQ 15IRX9-83DV003CVN';

UPDATE products SET
  description = CASE WHEN description = ('GIGABYTE Gaming A16 GA6H-GAMING-A16-CMHI2VN893SH kết hợp Intel Core i7 Raptor Lake - 13620H và RAM 16 GB cho nhu cầu chơi game lẫn biên tập video. Cấu hình đồ họa của phiên bản này là Card rời - NVIDIA GeForce RTX 4050, 6 GB, đảm nhận việc kết xuất hình ảnh trong game.

Với game thi đấu, ưu tiên tốc độ khung hình và độ trễ. Với game thế giới mở, hãy thử tăng chất lượng kết cấu từng mức và theo dõi mức sử dụng bộ nhớ đồ họa trước khi bật thêm hiệu ứng.') AND image='/catalog/469-1.webp' AND gallery='/catalog/469-2.webp,/catalog/469-3.webp,/catalog/views/469-4.webp,/catalog/views/469-5.webp'
  THEN '## [3] Khung 16:10 cho cả game và đồ họa
Gaming A16 có thêm chiều cao để đặt thanh thời gian dưới cửa sổ xem trước. Cấu hình RTX 4050 6 GB hỗ trợ xử lý các hiệu ứng tương thích trên GPU.

## [1] Core i7 và đồ họa Ada
Core i7-13620H kết hợp với RTX 4050 bản 6 GB để xử lý tác vụ CPU lẫn GPU. Ổ NVMe 512 GB là nơi cài ứng dụng và lưu các dự án đang dựng.

## [5] Màn hình 16 inch
Độ phân giải gốc của GIGABYTE Gaming A16 GA6H-GAMING-A16-CMHI2VN893SH là WUXGA (1920 x 1200). Ở tần số 165 Hz, màn hình cập nhật nhanh khi cuộn nội dung hay theo dõi chuyển động trong trò chơi.' ELSE description END,
  specs = CASE WHEN specs = 'CPU: Intel Core i7 Raptor Lake - 13620H;RAM: 16 GB;Ổ cứng: 512 GB SSD NVMe PCIe (Có thể tháo ra, lắp thanh khác tối đa 4 TB);Card màn hình: Card rời - NVIDIA GeForce RTX 4050, 6 GB;Kích thước màn hình: 16 inch;Độ phân giải: WUXGA (1920 x 1200);Tấm nền: IPS;Tần số: 165 Hz;Số nhân: 10;Số luồng: 16;Loại RAM: DDR5 (1 khe 16 GB + 1 khe rời);Hỗ trợ RAM tối đa: 64 GB;Thông tin Pin: 76 Wh;Hệ điều hành: Windows 11 Home SL;Tốc độ CPU: 2.40 GHz (Lên đến 4.90 GHz khi tải nặng);Hiệu năng xử lý AI (TOPS): Lên đến 194 TOPS;Số nhân GPU: 2560 CUDA Cores;Công suất đồ hoạ - TGP: 75 W;Tốc độ Bus RAM: 5200 MHz;Độ phủ màu: 45% NTSC'
  THEN 'CPU: Intel Core i7 Raptor Lake - 13620H;RAM: 16 GB;Ổ cứng: 512 GB SSD NVMe PCIe (Có thể tháo ra, lắp thanh khác tối đa 4 TB);Card màn hình: Card rời - NVIDIA GeForce RTX 4050, 6 GB;Kích thước màn hình: 16 inch;Độ phân giải: WUXGA (1920 x 1200);Tấm nền: IPS;Tần số: 165 Hz;Số nhân: 10;Số luồng: 16;Loại RAM: DDR5 (1 khe 16 GB + 1 khe rời);Hỗ trợ RAM tối đa: 64 GB;Thông tin Pin: 76 Wh;Hệ điều hành: Windows 11 Home SL;Tốc độ CPU: 2.40 GHz (Lên đến 4.90 GHz khi tải nặng);Hiệu năng xử lý AI (TOPS): Lên đến 194 TOPS;Số nhân GPU: 2560 CUDA Cores;Công suất đồ hoạ - TGP: 75 W;Tốc độ Bus RAM: 5200 MHz;Độ phủ màu: 45% NTSC;Công nghệ màn hình: Chống chói Anti Glare, 300 nits;Kết nối không dây: Wi-Fi 6E (802.11ax), Bluetooth 5.2;Cổng giao tiếp: 2 x USB 3.2, Jack tai nghe 3.5 mm, 1 x USB 2.0, 1 x USB Type-C 3.2 (hỗ trợ Power Delivery và DisplayPort), LAN (RJ45), HDMI;Đèn bàn phím: Đơn sắc;Công nghệ âm thanh: DTS:X ULTRA;Webcam: HD webcam;Chất liệu: Vỏ nhựa' ELSE specs END
WHERE id = 469 AND sku = 'AK-469' AND name = 'GIGABYTE Gaming A16 GA6H-GAMING-A16-CMHI2VN893SH';

UPDATE products SET
  description = CASE WHEN description = ('MSI Gaming Katana 15 HX B14WFK-025VN kết hợp Intel Core i7 Raptor Lake - 14650HX và RAM 16 GB cho nhu cầu chơi game lẫn biên tập video. Cấu hình đồ họa của phiên bản này là Card rời - NVIDIA GeForce RTX 5060, 8 GB, đảm nhận việc kết xuất hình ảnh trong game.

Với game thi đấu, ưu tiên tốc độ khung hình và độ trễ. Với game thế giới mở, hãy thử tăng chất lượng kết cấu từng mức và theo dõi mức sử dụng bộ nhớ đồ họa trước khi bật thêm hiệu ứng.') AND image='/catalog/470-1.webp' AND gallery='/catalog/470-2.webp,/catalog/470-3.webp,/catalog/views/470-4.webp,/catalog/views/470-5.webp'
  THEN '## [2] Chơi game ở độ phân giải QHD
Katana 15 HX ghép RTX 5060 8 GB với tấm nền 2560 × 1440. Hình ảnh có thêm chi tiết ở khoảng cách xa, đặc biệt với cảnh thành phố và đường chân trời.

## [5] Intel Core i7 Raptor Lake 14650HX
Máy có 16 GB RAM và ổ SSD 512 GB. Đồ họa NVIDIA GeForce RTX 5060, 8 GB phụ trách dựng khung hình, tách phần việc này khỏi CPU.

## [1] Màn hình 15.6 inch
Độ phân giải gốc của MSI Gaming Katana 15 HX B14WFK-025VN là QHD (2560 x 1440). Ở tần số 165 Hz, màn hình cập nhật nhanh khi cuộn nội dung hay theo dõi chuyển động trong trò chơi.' ELSE description END,
  specs = CASE WHEN specs = 'CPU: Intel Core i7 Raptor Lake - 14650HX;RAM: 16 GB;Ổ cứng: 512 GB SSD PCIe M.2 (2280) (Có thể tháo rời, lắp thanh khác tối đa 4 TB (2280));Card màn hình: Card rời - NVIDIA GeForce RTX 5060, 8 GB;Kích thước màn hình: 15.6 inch;Độ phân giải: QHD (2560 x 1440);Tấm nền: IPS;Tần số: 165 Hz;Số nhân: 16;Số luồng: 24;Loại RAM: DDR5 (1 khe 8 GB + 1 khe 8 GB);Hỗ trợ RAM tối đa: 96 GB;Thông tin Pin: 4-cell Li-Po, 75 Wh;Hệ điều hành: Windows 11 Home SL;Tốc độ CPU: 2.20 GHz (Lên đến 5.20 GHz khi tải nặng);Tốc độ Bus RAM: 5600 MHz;Độ phủ màu: 100% DCI-P3;Webcam: HD webcam;Đèn bàn phím: Đèn chuyển màu RGB - 4 vùng;Công nghệ âm thanh: Nahimic 3'
  THEN 'CPU: Intel Core i7 Raptor Lake - 14650HX;RAM: 16 GB;Ổ cứng: 512 GB SSD PCIe M.2 (2280) (Có thể tháo rời, lắp thanh khác tối đa 4 TB (2280));Card màn hình: Card rời - NVIDIA GeForce RTX 5060, 8 GB;Kích thước màn hình: 15.6 inch;Độ phân giải: QHD (2560 x 1440);Tấm nền: IPS;Tần số: 165 Hz;Số nhân: 16;Số luồng: 24;Loại RAM: DDR5 (1 khe 8 GB + 1 khe 8 GB);Hỗ trợ RAM tối đa: 96 GB;Thông tin Pin: 4-cell Li-Po, 75 Wh;Hệ điều hành: Windows 11 Home SL;Tốc độ CPU: 2.20 GHz (Lên đến 5.20 GHz khi tải nặng);Tốc độ Bus RAM: 5600 MHz;Độ phủ màu: 100% DCI-P3;Webcam: HD webcam;Đèn bàn phím: Đèn chuyển màu RGB - 4 vùng;Công nghệ âm thanh: Nahimic 3;Công nghệ màn hình: Chống chói Anti Glare, 300 nits;Kết nối không dây: Bluetooth 5.3, Wi-Fi 6E (802.11ax);Cổng giao tiếp: 3 x USB 3.2, 1 x USB Type-C 3.2 (hỗ trợ Power Delivery và DisplayPort), LAN (RJ45), Jack tai nghe 3.5 mm, HDMI 2.1;Chất liệu: Vỏ nhựa' ELSE specs END
WHERE id = 470 AND sku = 'AK-470' AND name = 'MSI Gaming Katana 15 HX B14WFK-025VN';

UPDATE products SET
  description = CASE WHEN description = ('Độ phân giải 4K giúp quan sát chi tiết ảnh và nét chữ trên cùng một màn hình 27 inch. Chân đế cho phép xoay dọc khi dàn trang.

Khi nối laptop bằng USB-C, hãy kiểm tra cổng của máy có hỗ trợ xuất hình DisplayPort.

Độ phân giải quyết định lượng chi tiết có thể hiển thị. Khi chỉnh ảnh, nên đặt màn hình ở nơi ít ánh sáng phản chiếu và chọn cấu hình màu phù hợp với nơi xuất bản, chẳng hạn sRGB cho nội dung web.') AND image='/catalog/325-1.webp' AND gallery='/catalog/325-2.webp,/catalog/325-3.webp,/catalog/views/325-4.webp,/catalog/views/325-5.webp'
  THEN '## [4] Kiểm tra ảnh ở kích thước lớn
ProArt PA279CV-R có hơn tám triệu điểm ảnh trên đường chéo 27 inch. Bạn có thể xem chi tiết vùng tóc và đường viền sản phẩm khi chỉnh ảnh cho cửa hàng.

## [1] IPS · 16:9
Khung hình 3840 × 2160 có 8.294.400 điểm ảnh. Khi kiểm tra ảnh, chọn mức thu phóng 100% để đối chiếu từng điểm của ảnh với điểm ảnh màn hình.

## [2] 60 Hz
Ở 60 Hz, mỗi lần làm mới cách nhau khoảng 16,67 ms. Để dùng mức này, đầu xuất hình, dây nối và cổng nhận cần hỗ trợ cùng độ phân giải và tần số.' ELSE description END,
  specs = CASE WHEN specs = 'Màn hình: 27 inch;Tấm nền: IPS;Độ phân giải: 3840 × 2160;Tần số: 60 Hz;Tỷ lệ: 16:9;Dòng: ProArt;Kết nối: USB-C, HDMI, DisplayPort;Loại màn hình: Phẳng;Đèn nền: LED'
  THEN 'Màn hình: 27 inch;Tấm nền: IPS;Độ phân giải: 3840 × 2160;Tần số: 60 Hz;Tỷ lệ: 16:9;Dòng: ProArt;Kết nối: USB-C, HDMI, DisplayPort;Loại màn hình: Phẳng;Đèn nền: LED;Số điểm ảnh: 8.294.400' ELSE specs END
WHERE id = 325 AND sku = 'AK-325' AND name = 'ASUS ProArt PA279CV-R 27 inch';

UPDATE products SET
  description = CASE WHEN description = ('Tấm nền IPS 27 inch cho góc nhìn rộng khi cùng xem bản thiết kế. Độ phân giải QHD đủ chỗ đặt thanh công cụ hai bên vùng chỉnh sửa.

Bạn có thể dùng tư thế dọc khi đọc tài liệu dài hoặc thiết kế giao diện điện thoại.

Độ phân giải quyết định lượng chi tiết có thể hiển thị. Khi chỉnh ảnh, nên đặt màn hình ở nơi ít ánh sáng phản chiếu và chọn cấu hình màu phù hợp với nơi xuất bản, chẳng hạn sRGB cho nội dung web.') AND image='/catalog/326-1.webp' AND gallery='/catalog/326-2.webp,/catalog/326-3.webp,/catalog/views/326-4.webp,/catalog/views/326-5.webp'
  THEN '## [3] Xoay dọc để dàn trang
Chân đế PA278QEV cho phép chuyển màn hình QHD sang chiều dọc. Bố cục này thuận tiện khi rà cả trang tạp chí hoặc theo dõi một tệp mã nhiều dòng.

## [2] IPS · 16:9
Khung hình 2560 × 1440 có 3.686.400 điểm ảnh. Khi kiểm tra ảnh, chọn mức thu phóng 100% để đối chiếu từng điểm của ảnh với điểm ảnh màn hình.

## [5] 75 Hz
Ở 75 Hz, mỗi lần làm mới cách nhau khoảng 13,33 ms. Để dùng mức này, đầu xuất hình, dây nối và cổng nhận cần hỗ trợ cùng độ phân giải và tần số.' ELSE description END,
  specs = CASE WHEN specs = 'Màn hình: 27 inch;Tấm nền: IPS;Độ phân giải: 2560 × 1440;Tần số: 75 Hz;Tỷ lệ: 16:9;Dòng: ProArt;Chuẩn hình ảnh: QHD;Loại màn hình: Phẳng;Đèn nền: LED;Góc nhìn: 178 (H) / 178 (V)'
  THEN 'Màn hình: 27 inch;Tấm nền: IPS;Độ phân giải: 2560 × 1440;Tần số: 75 Hz;Tỷ lệ: 16:9;Dòng: ProArt;Chuẩn hình ảnh: QHD;Loại màn hình: Phẳng;Đèn nền: LED;Góc nhìn: 178 (H) / 178 (V);Số điểm ảnh: 3.686.400' ELSE specs END
WHERE id = 326 AND sku = 'AK-326' AND name = 'ASUS ProArt PA278QEV 27 inch';

UPDATE products SET
  description = CASE WHEN description = ('ASUS ProArt PA247CV trang bị tấm nền IPS kích thước 24 inch, độ phân giải Full HD (1920 x 1080). Khi xử lý ảnh hoặc dàn trang, bạn có thể đặt thanh công cụ cạnh vùng xem trước để theo dõi thay đổi ngay lúc chỉnh sửa.

Độ phân giải quyết định lượng chi tiết có thể hiển thị. Khi chỉnh ảnh, nên đặt màn hình ở nơi ít ánh sáng phản chiếu và chọn cấu hình màu phù hợp với nơi xuất bản, chẳng hạn sRGB cho nội dung web.') AND image='/catalog/471-1.webp' AND gallery='/catalog/views/471-2.webp,/catalog/views/471-3.webp,/catalog/views/471-4.webp,/catalog/views/471-5.webp'
  THEN '## [4] Màn hình phụ cho bảng công cụ
PA247CV dùng IPS Full HD trong khung 24 inch. Khi ghép với màn hình chính, bạn có thể dành riêng vùng này cho bảng màu và danh sách lớp.

## [3] IPS · 16:9
Khung hình Full HD (1920 x 1080) có 2.073.600 điểm ảnh. Khi kiểm tra ảnh, chọn mức thu phóng 100% để đối chiếu từng điểm của ảnh với điểm ảnh màn hình.

## [5] 75 Hz cho chuyển động giao diện
Tại 75 Hz, khoảng cách giữa hai lần quét là 13,33 ms. Chuyển sang mức này trong cài đặt màn hình để thử khi kéo cửa sổ hoặc cuộn trang dài.' ELSE description END,
  specs = CASE WHEN specs = 'Kích thước màn hình: 24 inch;Tấm nền: IPS;Độ phân giải: Full HD (1920 x 1080);Tần số: 75 Hz;Thời gian phản hồi: 5 ms;Độ sáng: 300 cd/m²;Mục đích: Đồ họa;Tỷ lệ: 16:9;Loại màn hình: Phẳng;Đèn nền: LED;Kích thước hiển thị: 23.8 inch;Góc nhìn: 178°'
  THEN 'Kích thước màn hình: 24 inch;Tấm nền: IPS;Độ phân giải: Full HD (1920 x 1080);Tần số: 75 Hz;Thời gian phản hồi: 5 ms;Độ sáng: 300 cd/m²;Mục đích: Đồ họa;Tỷ lệ: 16:9;Loại màn hình: Phẳng;Đèn nền: LED;Kích thước hiển thị: 23.8 inch;Góc nhìn: 178°;Số điểm ảnh: 2.073.600' ELSE specs END
WHERE id = 471 AND sku = 'AK-471' AND name = 'ASUS ProArt PA247CV';

UPDATE products SET
  description = CASE WHEN description = ('ASUS ProArt PA249CGV trang bị tấm nền IPS kích thước 24 inch, độ phân giải 1920 × 1200. Khi xử lý ảnh hoặc dàn trang, bạn có thể đặt thanh công cụ cạnh vùng xem trước để theo dõi thay đổi ngay lúc chỉnh sửa.

Độ phân giải quyết định lượng chi tiết có thể hiển thị. Khi chỉnh ảnh, nên đặt màn hình ở nơi ít ánh sáng phản chiếu và chọn cấu hình màu phù hợp với nơi xuất bản, chẳng hạn sRGB cho nội dung web.') AND image='/catalog/472-1.webp' AND gallery='/catalog/472-2.webp,/catalog/472-3.webp,/catalog/views/472-4.webp,/catalog/views/472-5.webp'
  THEN '## [3] Khung 16:10 cho thiết kế giao diện
ProArt PA249CGV hiển thị 1920 × 1200 điểm ảnh ở 144 Hz. Chiều cao bổ sung dành chỗ cho thanh công cụ khi xem thử chuyển động trên trang web.

## [1] IPS · 16:10
Khung hình 1920 × 1200 có 2.304.000 điểm ảnh. Khi kiểm tra ảnh, chọn mức thu phóng 100% để đối chiếu từng điểm của ảnh với điểm ảnh màn hình.

## [5] 144 Hz
Ở 144 Hz, mỗi lần làm mới cách nhau khoảng 6,94 ms. Để dùng mức này, đầu xuất hình, dây nối và cổng nhận cần hỗ trợ cùng độ phân giải và tần số.' ELSE description END,
  specs = CASE WHEN specs = 'Kích thước màn hình: 24 inch;Tấm nền: IPS;Độ phân giải: 1920 × 1200;Tần số: 144 Hz;Thời gian phản hồi: 5 ms;Độ sáng: 350 cd/m²;Mục đích: Đồ họa;Tỷ lệ: 16:10;Loại màn hình: Phẳng;Đèn nền: LED'
  THEN 'Kích thước màn hình: 24 inch;Tấm nền: IPS;Độ phân giải: 1920 × 1200;Tần số: 144 Hz;Thời gian phản hồi: 5 ms;Độ sáng: 350 cd/m²;Mục đích: Đồ họa;Tỷ lệ: 16:10;Loại màn hình: Phẳng;Đèn nền: LED;Số điểm ảnh: 2.304.000' ELSE specs END
WHERE id = 472 AND sku = 'AK-472' AND name = 'ASUS ProArt PA249CGV';

UPDATE products SET
  description = CASE WHEN description = ('ASUS ProArt PA279CDV trang bị tấm nền QD-OLED kích thước 27 inch, độ phân giải 4K/UHD (3840 x 2160). Khi xử lý ảnh hoặc dàn trang, bạn có thể đặt thanh công cụ cạnh vùng xem trước để theo dõi thay đổi ngay lúc chỉnh sửa.

Độ phân giải quyết định lượng chi tiết có thể hiển thị. Khi chỉnh ảnh, nên đặt màn hình ở nơi ít ánh sáng phản chiếu và chọn cấu hình màu phù hợp với nơi xuất bản, chẳng hạn sRGB cho nội dung web.') AND image='/catalog/473-1.webp' AND gallery='/catalog/473-2.webp,/catalog/473-3.webp,/catalog/views/473-4.webp,/catalog/views/473-5.webp'
  THEN '## [3] Xem vùng tối trên tấm nền QD-OLED
PA279CDV cho phép từng điểm ảnh tự phát sáng. Khi hậu kỳ cảnh đêm, bạn có thể xem lại chuyển động ở 120 Hz và kiểm tra vùng sáng nhỏ trên nền đen.

## [4] QD-OLED · 16:9
Khung hình 4K/UHD (3840 x 2160) có 8.294.400 điểm ảnh. Khi kiểm tra ảnh, chọn mức thu phóng 100% để đối chiếu từng điểm của ảnh với điểm ảnh màn hình.

## [5] 120 Hz
Ở 120 Hz, mỗi lần làm mới cách nhau khoảng 8,33 ms. Để dùng mức này, đầu xuất hình, dây nối và cổng nhận cần hỗ trợ cùng độ phân giải và tần số.' ELSE description END,
  specs = CASE WHEN specs = 'Kích thước màn hình: 27 inch;Tấm nền: QD-OLED;Độ phân giải: 4K/UHD (3840 x 2160);Tần số: 120 Hz;Thời gian phản hồi: 0.1 ms;Độ sáng: SDR: 250,HDR: 1000 cd/m²;Mục đích: Đồ họa;Tỷ lệ: 16:9;Loại màn hình: Phẳng;Đèn nền: Tự phát sáng'
  THEN 'Kích thước màn hình: 27 inch;Tấm nền: QD-OLED;Độ phân giải: 4K/UHD (3840 x 2160);Tần số: 120 Hz;Thời gian phản hồi: 0.1 ms;Độ sáng: SDR: 250,HDR: 1000 cd/m²;Mục đích: Đồ họa;Tỷ lệ: 16:9;Loại màn hình: Phẳng;Đèn nền: Tự phát sáng;Số điểm ảnh: 8.294.400' ELSE specs END
WHERE id = 473 AND sku = 'AK-473' AND name = 'ASUS ProArt PA279CDV';

UPDATE products SET
  description = CASE WHEN description = ('ViewSonic ColorPro VP2766-4K trang bị tấm nền IPS kích thước 27 inch, độ phân giải 4K/UHD (3840 x 2160). Khi xử lý ảnh hoặc dàn trang, bạn có thể đặt thanh công cụ cạnh vùng xem trước để theo dõi thay đổi ngay lúc chỉnh sửa.

Độ phân giải quyết định lượng chi tiết có thể hiển thị. Khi chỉnh ảnh, nên đặt màn hình ở nơi ít ánh sáng phản chiếu và chọn cấu hình màu phù hợp với nơi xuất bản, chẳng hạn sRGB cho nội dung web.') AND image='/catalog/474-1.webp' AND gallery='/catalog/474-3.webp,/catalog/views/474-3.webp,/catalog/views/474-4.webp,/catalog/views/474-5.webp'
  THEN '## [1] Dựng video 4K ở 120 Hz
ColorPro VP2766-4K kết hợp độ phân giải cao với tần số quét 120 Hz. Bạn có thể rà chuyển động máy quay và quan sát chi tiết nguồn trên cùng màn hình.

## [4] 4K trên đường chéo 27 inch
Tấm nền IPS có mật độ xấp xỉ 163 điểm ảnh mỗi inch. Khi kiểm tra chữ nhỏ trên bản thiết kế, bạn có thể chuyển giữa kích thước thực và chế độ phóng to.

## [3] 120 Hz khi xem lại video
Tần số quét 120 Hz chia hết cho 24, 30 và 60 fps. Khi phần mềm phát đúng nhịp, mỗi khung hình của phim 24 fps có thể giữ trong năm lần quét.' ELSE description END,
  specs = CASE WHEN specs = 'Kích thước màn hình: 27 inch;Tấm nền: IPS;Độ phân giải: 4K/UHD (3840 x 2160);Tần số: 120 Hz;Thời gian phản hồi: 5 ms;Độ sáng: 350 cd/m²;Mục đích: Đồ họa;Tỷ lệ: 16:9;Loại màn hình: Phẳng;Đèn nền: LED'
  THEN 'Kích thước màn hình: 27 inch;Tấm nền: IPS;Độ phân giải: 4K/UHD (3840 x 2160);Tần số: 120 Hz;Thời gian phản hồi: 5 ms;Độ sáng: 350 cd/m²;Mục đích: Đồ họa;Tỷ lệ: 16:9;Loại màn hình: Phẳng;Đèn nền: LED;Số điểm ảnh: 8.294.400' ELSE specs END
WHERE id = 474 AND sku = 'AK-474' AND name = 'ViewSonic ColorPro VP2766-4K';

UPDATE products SET
  description = CASE WHEN description = ('LG 27UP850K-W trang bị tấm nền IPS kích thước 27 inch, độ phân giải 4K/UHD (3840 x 2160). Khi xử lý ảnh hoặc dàn trang, bạn có thể đặt thanh công cụ cạnh vùng xem trước để theo dõi thay đổi ngay lúc chỉnh sửa.

Độ phân giải quyết định lượng chi tiết có thể hiển thị. Khi chỉnh ảnh, nên đặt màn hình ở nơi ít ánh sáng phản chiếu và chọn cấu hình màu phù hợp với nơi xuất bản, chẳng hạn sRGB cho nội dung web.') AND image='/catalog/475-1.webp' AND gallery='/catalog/475-2.webp,/catalog/views/475-3.webp,/catalog/views/475-4.webp,/catalog/views/475-5.webp'
  THEN '## [2] Đối chiếu bản in và bản số
LG 27UP850K-W hiển thị nội dung 4K trên nền IPS. Phần chân và mặt lưng sáng màu phù hợp cho bàn thiết kế mở, nơi khách có thể ngồi phía đối diện.

## [3] Tấm nền IPS 16:9
LG 27UP850K-W hiển thị 3840 điểm ngang và 2160 điểm dọc. Ảnh chụp theo tỷ lệ 3:2 vẫn còn chỗ cho thanh công cụ bên cạnh khi xem vừa chiều cao.

## [4] Làm việc ở 60 Hz
Mức 60 Hz tương ứng một lần cập nhật mỗi 16,67 ms. Khi dựng video 30 fps, mỗi khung nguồn có thể hiển thị trong hai chu kỳ liên tiếp.' ELSE description END,
  specs = CASE WHEN specs = 'Kích thước màn hình: 27 inch;Tấm nền: IPS;Độ phân giải: 4K/UHD (3840 x 2160);Tần số: 60 Hz;Thời gian phản hồi: GTG 5 ms;Độ sáng: 320 cd/m²;Mục đích: Đồ họa;Tỷ lệ: 16:9;Loại màn hình: Phẳng;Đèn nền: LED'
  THEN 'Kích thước màn hình: 27 inch;Tấm nền: IPS;Độ phân giải: 4K/UHD (3840 x 2160);Tần số: 60 Hz;Thời gian phản hồi: GTG 5 ms;Độ sáng: 320 cd/m²;Mục đích: Đồ họa;Tỷ lệ: 16:9;Loại màn hình: Phẳng;Đèn nền: LED;Số điểm ảnh: 8.294.400' ELSE specs END
WHERE id = 475 AND sku = 'AK-475' AND name = 'LG 27UP850K-W';

UPDATE products SET
  description = CASE WHEN description = ('Dell UltraSharp U3225QE trang bị tấm nền IPS kích thước 32 inch, độ phân giải 4K/UHD (3840 x 2160). Khi xử lý ảnh hoặc dàn trang, bạn có thể đặt thanh công cụ cạnh vùng xem trước để theo dõi thay đổi ngay lúc chỉnh sửa.

Độ phân giải quyết định lượng chi tiết có thể hiển thị. Khi chỉnh ảnh, nên đặt màn hình ở nơi ít ánh sáng phản chiếu và chọn cấu hình màu phù hợp với nơi xuất bản, chẳng hạn sRGB cho nội dung web.') AND image='/catalog/476-1.webp' AND gallery='/catalog/476-2.webp,/catalog/476-3.webp,/catalog/views/476-4.webp,/catalog/views/476-5.webp'
  THEN '## [1] Chia màn hình thành bốn vùng làm việc
Mặt hiển thị 32 inch của U3225QE có thể chia thành bốn vùng 1920 × 1080 ở tỷ lệ gốc. Bố trí này hữu ích khi giám sát nhiều bảng dữ liệu.

## [4] Mật độ điểm ảnh của bản 32 inch
Khung 4K cỡ 32 inch tương ứng khoảng 138 ppi. So với màn hình 27 inch cùng số điểm ảnh, chữ hiển thị lớn hơn khi giữ nguyên mức thu phóng.

## [3] Cuộn bảng dữ liệu ở 120 Hz
U3225QE cập nhật vị trí con trỏ sau mỗi chu kỳ khoảng 8,33 ms. Khi nối qua đế chuyển, hãy kiểm tra đế có xuất được đồng thời 4K và 120 Hz.' ELSE description END,
  specs = CASE WHEN specs = 'Kích thước màn hình: 32 inch;Tấm nền: IPS;Độ phân giải: 4K/UHD (3840 x 2160);Tần số: 120 Hz;Thời gian phản hồi: 5 ms;Độ sáng: 600 cd/m²;Mục đích: Đồ họa;Tỷ lệ: 16:9;Loại màn hình: Phẳng;Đèn nền: LED'
  THEN 'Kích thước màn hình: 32 inch;Tấm nền: IPS;Độ phân giải: 4K/UHD (3840 x 2160);Tần số: 120 Hz;Thời gian phản hồi: 5 ms;Độ sáng: 600 cd/m²;Mục đích: Đồ họa;Tỷ lệ: 16:9;Loại màn hình: Phẳng;Đèn nền: LED;Số điểm ảnh: 8.294.400' ELSE specs END
WHERE id = 476 AND sku = 'AK-476' AND name = 'Dell UltraSharp U3225QE';

UPDATE products SET
  description = CASE WHEN description = ('Độ phân giải QHD tạo không gian rộng để quan sát bản đồ và giao diện trò chơi. Tấm nền Fast IPS hỗ trợ tần số quét tối đa 220 Hz.

Kiểm tra cổng kết nối và chọn tần số quét trong cài đặt màn hình sau khi lắp.

Tần số quét cho biết màn hình có thể cập nhật hình ảnh bao nhiêu lần mỗi giây. Hãy kiểm tra chuẩn cáp và đầu ra của card đồ họa để đạt đúng độ phân giải và tần số mong muốn.') AND image='/catalog/327-1.webp' AND gallery='/catalog/327-2.webp,/catalog/327-3.webp,/catalog/views/327-4.webp,/catalog/views/327-5.webp'
  THEN '## [3] Theo dõi mục tiêu ở độ phân giải QHD
VG27AQ5F kết hợp tấm nền Fast IPS 27 inch và mức quét 220 Hz. Trong game đua xe, bạn vẫn có thể quan sát đường chân trời khi chuyển góc lái nhanh.

## [1] Fast IPS · 16:9
Khung hình 2560 × 1440 có 3.686.400 điểm ảnh. Đây là lượng điểm ảnh GPU cần tạo ra cho một khung khi dựng ở độ phân giải gốc.

## [4] 220 Hz (ép xung)
Ở 220 Hz, mỗi lần làm mới cách nhau khoảng 4,55 ms. Để dùng mức này, đầu xuất hình, dây nối và cổng nhận cần hỗ trợ cùng độ phân giải và tần số.' ELSE description END,
  specs = CASE WHEN specs = 'Màn hình: 27 inch;Tấm nền: Fast IPS;Độ phân giải: 2560 × 1440;Tần số: 220 Hz;Phản hồi tối thiểu: 0,3 ms;Tỷ lệ: 16:9;Dòng: TUF Gaming;Loại màn hình: Phẳng;Đèn nền: LED;Màu sắc hiển thị: 16,7 triệu màu'
  THEN 'Màn hình: 27 inch;Tấm nền: Fast IPS;Độ phân giải: 2560 × 1440;Tần số: 220 Hz (ép xung);Phản hồi tối thiểu: 0,3 ms;Tỷ lệ: 16:9;Dòng: TUF Gaming;Loại màn hình: Phẳng;Đèn nền: LED;Màu sắc hiển thị: 16,7 triệu màu;Số điểm ảnh: 3.686.400' ELSE specs END
WHERE id = 327 AND sku = 'AK-327' AND name = 'ASUS TUF Gaming VG27AQ5F 27 inch';

UPDATE products SET
  description = CASE WHEN description = ('Khung hình Full HD giảm lượng điểm ảnh mà card đồ họa phải xử lý so với màn hình QHD. Điều này hữu ích khi ưu tiên tốc độ khung hình.

Tần số quét tối đa 200 Hz phù hợp cho các trò chơi cần phản xạ nhanh và theo dõi mục tiêu liên tục.

Tần số quét cho biết màn hình có thể cập nhật hình ảnh bao nhiêu lần mỗi giây. Hãy kiểm tra chuẩn cáp và đầu ra của card đồ họa để đạt đúng độ phân giải và tần số mong muốn.') AND image='/catalog/328-1.webp' AND gallery='/catalog/328-2.webp,/catalog/328-3.webp,/catalog/views/328-4.webp,/catalog/views/328-5.webp'
  THEN '## [3] Tập trung vào trung tâm khung hình
VG259Q5A dùng khung 24,5 inch Full HD để thu gọn khoảng nhìn từ tâm ngắm tới bản đồ nhỏ. Mức 200 Hz phù hợp khi máy duy trì tốc độ khung hình cao.

## [1] Fast IPS · 16:9
Khung hình 1920 × 1080 có 2.073.600 điểm ảnh. Đây là lượng điểm ảnh GPU cần tạo ra cho một khung khi dựng ở độ phân giải gốc.

## [5] 200 Hz
Ở 200 Hz, mỗi lần làm mới cách nhau khoảng 5,0 ms. Để dùng mức này, đầu xuất hình, dây nối và cổng nhận cần hỗ trợ cùng độ phân giải và tần số.' ELSE description END,
  specs = CASE WHEN specs = 'Tấm nền: Fast IPS;Độ phân giải: 1920 × 1080;Tần số: 200 Hz;Phản hồi tối thiểu: 0,3 ms;Độ sáng: 300 cd/m²;Tỷ lệ: 16:9;Dòng: TUF Gaming;Loại màn hình: Phẳng;Đèn nền: LED;Đường chéo: 24,5 inch'
  THEN 'Tấm nền: Fast IPS;Độ phân giải: 1920 × 1080;Tần số: 200 Hz;Phản hồi tối thiểu: 0,3 ms;Độ sáng: 300 cd/m²;Tỷ lệ: 16:9;Dòng: TUF Gaming;Loại màn hình: Phẳng;Đèn nền: LED;Đường chéo: 24,5 inch;Số điểm ảnh: 2.073.600' ELSE specs END
WHERE id = 328 AND sku = 'AK-328' AND name = 'ASUS TUF Gaming VG259Q5A';

UPDATE products SET
  description = CASE WHEN description = ('ASUS TUF GAMING VG27AQM5A sử dụng tấm nền Fast IPS kích thước 27 inch với độ phân giải 2K/QHD (2560 x 1440). Khi chơi game tốc độ cao, hãy chọn tần số quét tương ứng trong cài đặt hiển thị của máy tính.

Tần số quét cho biết màn hình có thể cập nhật hình ảnh bao nhiêu lần mỗi giây. Hãy kiểm tra chuẩn cáp và đầu ra của card đồ họa để đạt đúng độ phân giải và tần số mong muốn.') AND image='/catalog/477-1.webp' AND gallery='/catalog/477-2.webp,/catalog/477-3.webp,/catalog/views/477-4.webp,/catalog/views/477-5.webp'
  THEN '## [2] Quét 300 lần mỗi giây
VG27AQM5A có chu kỳ làm mới khoảng 3,33 mili giây ở mức 300 Hz. Đây là thời gian giữa hai lần quét màn hình, khác với thời gian chuyển màu của điểm ảnh.

## [1] Fast IPS · 16:9
Khung hình 2K/QHD (2560 x 1440) có 3.686.400 điểm ảnh. Đây là lượng điểm ảnh GPU cần tạo ra cho một khung khi dựng ở độ phân giải gốc.

## [5] 300 Hz
Ở 300 Hz, mỗi lần làm mới cách nhau khoảng 3,33 ms. Để dùng mức này, đầu xuất hình, dây nối và cổng nhận cần hỗ trợ cùng độ phân giải và tần số.' ELSE description END,
  specs = CASE WHEN specs = 'Kích thước màn hình: 27 inch;Tấm nền: Fast IPS;Độ phân giải: 2K/QHD (2560 x 1440);Tần số: 300 Hz;Thời gian phản hồi: 1 ms;Độ sáng: 300 cd/m²;Mục đích: Gaming;Tỷ lệ: 16:9;Loại màn hình: Phẳng;Đèn nền: LED'
  THEN 'Kích thước màn hình: 27 inch;Tấm nền: Fast IPS;Độ phân giải: 2K/QHD (2560 x 1440);Tần số: 300 Hz;Thời gian phản hồi: 1 ms;Độ sáng: 300 cd/m²;Mục đích: Gaming;Tỷ lệ: 16:9;Loại màn hình: Phẳng;Đèn nền: LED;Số điểm ảnh: 3.686.400' ELSE specs END
WHERE id = 477 AND sku = 'AK-477' AND name = 'ASUS TUF GAMING VG27AQM5A';

UPDATE products SET
  description = CASE WHEN description = ('ASUS TUF GAMING VG27AQME5F sử dụng tấm nền Fast IPS kích thước 27 inch với độ phân giải 2K/QHD (2560 x 1440). Khi chơi game tốc độ cao, hãy chọn tần số quét tương ứng trong cài đặt hiển thị của máy tính.

Tần số quét cho biết màn hình có thể cập nhật hình ảnh bao nhiêu lần mỗi giây. Hãy kiểm tra chuẩn cáp và đầu ra của card đồ họa để đạt đúng độ phân giải và tần số mong muốn.') AND image='/catalog/478-1.webp' AND gallery='/catalog/478-2.webp,/catalog/478-3.webp,/catalog/views/478-4.webp,/catalog/views/478-5.webp'
  THEN '## [3] Quan sát chuyển động trên Fast IPS
VG27AQME5F dùng độ phân giải QHD và mức quét 255 Hz. Để kiểm tra máy có tận dụng được màn hình hay không, hãy theo dõi FPS ở đúng 2560 × 1440.

## [2] 3,69 triệu điểm ảnh mỗi khung
Tấm nền Fast IPS hiển thị 2560 × 1440 điểm ảnh. Khi giảm chất lượng hiệu ứng để tăng FPS, có thể giữ độ phân giải gốc để chữ trên giao diện vẫn sắc nét.

## [4] 255 Hz
Ở 255 Hz, mỗi lần làm mới cách nhau khoảng 3,92 ms. Để dùng mức này, đầu xuất hình, dây nối và cổng nhận cần hỗ trợ cùng độ phân giải và tần số.' ELSE description END,
  specs = CASE WHEN specs = 'Kích thước màn hình: 27 inch;Tấm nền: Fast IPS;Độ phân giải: 2K/QHD (2560 x 1440);Tần số: 255 Hz;Thời gian phản hồi: 0.3 ms;Mục đích: Gaming;Tỷ lệ: 16:9;Loại màn hình: Phẳng;Đèn nền: LED'
  THEN 'Kích thước màn hình: 27 inch;Tấm nền: Fast IPS;Độ phân giải: 2K/QHD (2560 x 1440);Tần số: 255 Hz;Thời gian phản hồi: 0.3 ms;Mục đích: Gaming;Tỷ lệ: 16:9;Loại màn hình: Phẳng;Đèn nền: LED;Số điểm ảnh: 3.686.400' ELSE specs END
WHERE id = 478 AND sku = 'AK-478' AND name = 'ASUS TUF GAMING VG27AQME5F';

UPDATE products SET
  description = CASE WHEN description = ('ASUS TUF GAMING VG249QE5A-R sử dụng tấm nền IPS kích thước 24 inch với độ phân giải Full HD (1920 x 1080). Khi chơi game tốc độ cao, hãy chọn tần số quét tương ứng trong cài đặt hiển thị của máy tính.

Tần số quét cho biết màn hình có thể cập nhật hình ảnh bao nhiêu lần mỗi giây. Hãy kiểm tra chuẩn cáp và đầu ra của card đồ họa để đạt đúng độ phân giải và tần số mong muốn.') AND image='/catalog/479-1.webp' AND gallery='/catalog/479-3.webp,/catalog/views/479-3.webp,/catalog/views/479-4.webp,/catalog/views/479-5.webp'
  THEN '## [1] Chế độ ép xung cho Full HD
VG249QE5A-R có thể đạt mức quét 146 Hz ở chế độ ép xung. Với máy chơi game phổ thông, độ phân giải Full HD giúp giảm số điểm ảnh GPU cần dựng.

## [3] IPS · 16:9
Khung hình Full HD (1920 x 1080) có 2.073.600 điểm ảnh. Đây là lượng điểm ảnh GPU cần tạo ra cho một khung khi dựng ở độ phân giải gốc.

## [5] 146 Hz
Ở 146 Hz, mỗi lần làm mới cách nhau khoảng 6,85 ms. Để dùng mức này, đầu xuất hình, dây nối và cổng nhận cần hỗ trợ cùng độ phân giải và tần số.' ELSE description END,
  specs = CASE WHEN specs = 'Kích thước màn hình: 24 inch;Tấm nền: IPS;Độ phân giải: Full HD (1920 x 1080);Tần số: 146 Hz;Thời gian phản hồi: 1 ms;Độ sáng: 300 cd/m²;Mục đích: Gaming;Tỷ lệ: 16:9;Loại màn hình: Phẳng;Đèn nền: LED'
  THEN 'Kích thước màn hình: 24 inch;Tấm nền: IPS;Độ phân giải: Full HD (1920 x 1080);Tần số: 146 Hz;Thời gian phản hồi: 1 ms;Độ sáng: 300 cd/m²;Mục đích: Gaming;Tỷ lệ: 16:9;Loại màn hình: Phẳng;Đèn nền: LED;Số điểm ảnh: 2.073.600' ELSE specs END
WHERE id = 479 AND sku = 'AK-479' AND name = 'ASUS TUF GAMING VG249QE5A-R';

UPDATE products SET
  description = CASE WHEN description = ('ASUS TUF GAMING VG259QMR5A sử dụng tấm nền Fast IPS kích thước 25 inch với độ phân giải Full HD (1920 x 1080). Khi chơi game tốc độ cao, hãy chọn tần số quét tương ứng trong cài đặt hiển thị của máy tính.

Tần số quét cho biết màn hình có thể cập nhật hình ảnh bao nhiêu lần mỗi giây. Hãy kiểm tra chuẩn cáp và đầu ra của card đồ họa để đạt đúng độ phân giải và tần số mong muốn.') AND image='/catalog/480-1.webp' AND gallery='/catalog/480-2.webp,/catalog/480-3.webp,/catalog/views/480-4.webp,/catalog/views/480-5.webp'
  THEN '## [4] Tối ưu cho các trận đấu tốc độ cao
VG259QMR5A đạt 310 Hz trên tấm nền Fast IPS cỡ 25 inch. Mỗi chu kỳ quét chỉ khoảng 3,23 mili giây khi chạy ở mức tối đa.

## [1] Full HD cho mục tiêu 310 Hz
Một khung 1920 × 1080 chứa hơn hai triệu điểm ảnh. Giảm số điểm cần vẽ mỗi khung giúp GPU có thêm thời gian cho các lượt cập nhật liên tiếp.

## [2] 310 Hz
Ở 310 Hz, mỗi lần làm mới cách nhau khoảng 3,23 ms. Để dùng mức này, đầu xuất hình, dây nối và cổng nhận cần hỗ trợ cùng độ phân giải và tần số.' ELSE description END,
  specs = CASE WHEN specs = 'Kích thước màn hình: 25 inch;Tấm nền: Fast IPS;Độ phân giải: Full HD (1920 x 1080);Tần số: 310 Hz;Thời gian phản hồi: 0.3 ms;Độ sáng: 300 cd/m²;Mục đích: Gaming;Tỷ lệ: 16:9;Loại màn hình: Phẳng;Đèn nền: LED'
  THEN 'Kích thước màn hình: 25 inch;Tấm nền: Fast IPS;Độ phân giải: Full HD (1920 x 1080);Tần số: 310 Hz;Thời gian phản hồi: 0.3 ms;Độ sáng: 300 cd/m²;Mục đích: Gaming;Tỷ lệ: 16:9;Loại màn hình: Phẳng;Đèn nền: LED;Số điểm ảnh: 2.073.600' ELSE specs END
WHERE id = 480 AND sku = 'AK-480' AND name = 'ASUS TUF GAMING VG259QMR5A';

UPDATE products SET
  description = CASE WHEN description = ('ASUS TUF GAMING VG27UQEL5A sử dụng tấm nền Fast IPS kích thước 27 inch với độ phân giải 4K/UHD (3840 x 2160). Khi chơi game tốc độ cao, hãy chọn tần số quét tương ứng trong cài đặt hiển thị của máy tính.

Tần số quét cho biết màn hình có thể cập nhật hình ảnh bao nhiêu lần mỗi giây. Hãy kiểm tra chuẩn cáp và đầu ra của card đồ họa để đạt đúng độ phân giải và tần số mong muốn.') AND image='/catalog/481-1.webp' AND gallery='/catalog/481-2.webp,/catalog/481-3.webp,/catalog/views/481-4.webp,/catalog/views/481-5.webp'
  THEN '## [1] Hai chế độ cho hai kiểu chơi
VG27UQEL5A chuyển giữa 4K 80 Hz để thưởng thức phong cảnh và Full HD 310 Hz cho các trận đấu cần phản ứng nhanh, ngay trên cùng tấm nền.

## [2] Fast IPS · 16:9
Khung hình 4K/UHD (3840 x 2160) có 8.294.400 điểm ảnh. Đây là lượng điểm ảnh GPU cần tạo ra cho một khung khi dựng ở độ phân giải gốc.

## [4] 80 Hz ở 4K, 310 Hz ở Full HD
Ở 80 Hz, mỗi lần làm mới cách nhau khoảng 12,5 ms. Để dùng mức này, đầu xuất hình, dây nối và cổng nhận cần hỗ trợ cùng độ phân giải và tần số.' ELSE description END,
  specs = CASE WHEN specs = 'Kích thước màn hình: 27 inch;Tấm nền: Fast IPS;Độ phân giải: 4K/UHD (3840 x 2160);Tần số: 80 Hz ở 4K, 310 Hz ở Full HD;Thời gian phản hồi: 1 ms;Độ sáng: 400 cd/m²;Mục đích: Gaming;Tỷ lệ: 16:9;Loại màn hình: Phẳng;Đèn nền: LED'
  THEN 'Kích thước màn hình: 27 inch;Tấm nền: Fast IPS;Độ phân giải: 4K/UHD (3840 x 2160);Tần số: 80 Hz ở 4K, 310 Hz ở Full HD;Thời gian phản hồi: 1 ms;Độ sáng: 400 cd/m²;Mục đích: Gaming;Tỷ lệ: 16:9;Loại màn hình: Phẳng;Đèn nền: LED;Số điểm ảnh: 8.294.400' ELSE specs END
WHERE id = 481 AND sku = 'AK-481' AND name = 'ASUS TUF GAMING VG27UQEL5A';

UPDATE products SET
  description = CASE WHEN description = ('MSI MAG 272QP QD-OLED X24 sử dụng tấm nền QD-OLED kích thước 27 inch với độ phân giải 2K/QHD (2560 x 1440). Khi chơi game tốc độ cao, hãy chọn tần số quét tương ứng trong cài đặt hiển thị của máy tính.

Tần số quét cho biết màn hình có thể cập nhật hình ảnh bao nhiêu lần mỗi giây. Hãy kiểm tra chuẩn cáp và đầu ra của card đồ họa để đạt đúng độ phân giải và tần số mong muốn.') AND image='/catalog/482-1.webp' AND gallery='/catalog/482-2.webp,/catalog/482-3.webp,/catalog/views/482-4.webp,/catalog/views/482-5.webp'
  THEN '## [4] Tương phản cao khi cảnh thay đổi nhanh
MAG 272QP QD-OLED X24 có điểm ảnh tự phát sáng cùng tần số 240 Hz. Các vùng sáng nhỏ như biển hiệu trong game đua xe nổi bật trên nền tối.

## [1] Điểm ảnh tự phát sáng
Tấm nền QD-OLED có thể tắt từng điểm khi hiển thị đen. Trên bản QHD 27 inch, điều này giúp tách các đường viền sáng nhỏ khỏi vùng tối liền kề.

## [3] 240 Hz
Ở 240 Hz, mỗi lần làm mới cách nhau khoảng 4,17 ms. Để dùng mức này, đầu xuất hình, dây nối và cổng nhận cần hỗ trợ cùng độ phân giải và tần số.' ELSE description END,
  specs = CASE WHEN specs = 'Kích thước màn hình: 27 inch;Tấm nền: QD-OLED;Độ phân giải: 2K/QHD (2560 x 1440);Tần số: 240 Hz;Thời gian phản hồi: 0.03 ms;Độ sáng: SDR: 200, HDR: 400 cd/m²;Mục đích: Gaming;Tỷ lệ: 16:9;Loại màn hình: Phẳng;Đèn nền: Tự phát sáng'
  THEN 'Kích thước màn hình: 27 inch;Tấm nền: QD-OLED;Độ phân giải: 2K/QHD (2560 x 1440);Tần số: 240 Hz;Thời gian phản hồi: 0.03 ms;Độ sáng: SDR: 200, HDR: 400 cd/m²;Mục đích: Gaming;Tỷ lệ: 16:9;Loại màn hình: Phẳng;Đèn nền: Tự phát sáng;Số điểm ảnh: 3.686.400' ELSE specs END
WHERE id = 482 AND sku = 'AK-482' AND name = 'MSI MAG 272QP QD-OLED X24';

UPDATE products SET
  description = CASE WHEN description = ('Mỗi bên tai nghe nặng khoảng 5 g. Hộp sạc nhỏ gọn giúp cất tai nghe giữa các cuộc gọi và nạp lại pin khi di chuyển.

Bluetooth 5.4 hỗ trợ kết nối không dây. Khoảng cách hoạt động thực tế thay đổi theo tường ngăn và môi trường sử dụng.

Độ kín giữa tai nghe và tai ảnh hưởng đến âm trầm lẫn lượng tiếng ồn bên ngoài. Hãy chỉnh vị trí đeo trước khi thay đổi bộ cân bằng âm thanh và thử lại bằng một bản nhạc quen thuộc.') AND image='/catalog/329-1.webp' AND gallery='/catalog/329-2.webp,/catalog/329-3.webp,/catalog/views/329-4.webp,/catalog/views/329-5.webp'
  THEN '## [4] Hộp sạc riêng cho hai tai
Redmi Buds 6 có pin 54 mAh ở mỗi bên và hộp 475 mAh. Bạn có thể đặt tai nghe trở lại hộp giữa các cuộc gọi để bổ sung năng lượng.

## [5] Bluetooth 5.4
Xiaomi Redmi Buds 6 sử dụng kết nối Bluetooth 5.4. Khi ghép đôi lần đầu, hãy chọn tai nghe làm cả đầu ra âm nhạc lẫn âm thanh cuộc gọi.

## [1] Sạc lại giữa các lần nghe
Hộp có pin 475 mAh và nhận điện qua USB-C. Mỗi tai nặng 5 g với pin riêng 54 mAh, vì vậy hai bên có thể cạn pin ở các thời điểm khác nhau.' ELSE description END,
  specs = CASE WHEN specs = 'Kết nối: Bluetooth 5.4;Pin mỗi bên: 54 mAh;Pin hộp: 475 mAh;Cổng sạc: USB-C;Khối lượng mỗi bên: 5 g;Tổng khối lượng: 43,2 g;Phạm vi: 10 m trong không gian mở;Model: M2429E1;Thiết kế: Nhét tai;Chống ồn chủ động: Có'
  THEN 'Kết nối: Bluetooth 5.4;Pin mỗi bên: 54 mAh;Pin hộp: 475 mAh;Cổng sạc: USB-C;Khối lượng mỗi bên: 5 g;Tổng khối lượng: 43,2 g;Phạm vi: 10 m trong không gian mở;Model: M2429E1;Thiết kế: Nhét tai;Chống ồn chủ động: Có;Thời gian nghe: Tối đa 10 giờ;Kèm hộp sạc: Tối đa 42 giờ' ELSE specs END
WHERE id = 329 AND sku = 'AK-329' AND name = 'Xiaomi Redmi Buds 6';

UPDATE products SET
  description = CASE WHEN description = ('Buds 6 Lite có thân tai nhẹ và hộp sạc USB-C. Một lần sạc hỗ trợ nghe nhạc tối đa 7 giờ trong điều kiện thử nghiệm của hãng.

Chọn nút tai vừa vặn để giữ tai nghe ổn định. Âm lượng và chế độ chống ồn có thể làm thay đổi thời lượng pin.

Độ kín giữa tai nghe và tai ảnh hưởng đến âm trầm lẫn lượng tiếng ồn bên ngoài. Hãy chỉnh vị trí đeo trước khi thay đổi bộ cân bằng âm thanh và thử lại bằng một bản nhạc quen thuộc.') AND image='/catalog/330-1.webp' AND gallery='/catalog/330-2.webp,/catalog/330-3.webp,/catalog/views/330-4.webp,/catalog/views/330-5.webp'
  THEN '## [1] Tai nghe nhẹ cho hành trình dài
Mỗi bên Buds 6 Lite nặng 4,2 g. Thời gian nghe tối đa 7 giờ trong một lượt có thể kéo dài qua nhiều chặng nhờ hộp sạc đi kèm.

## [4] Bluetooth 5.3
Xiaomi Redmi Buds 6 Lite sử dụng kết nối Bluetooth 5.3. Khi ghép đôi lần đầu, hãy chọn tai nghe làm cả đầu ra âm nhạc lẫn âm thanh cuộc gọi.

## [5] Sạc lại giữa các lần nghe
Hộp có pin 480 mAh và nhận điện qua USB-C. Mỗi tai nặng 4,2 g với pin riêng 45 mAh, vì vậy hai bên có thể cạn pin ở các thời điểm khác nhau.' ELSE description END,
  specs = CASE WHEN specs = 'Dải tần: 20 Hz–20 kHz;Pin mỗi bên: 45 mAh;Pin hộp: 480 mAh;Cổng sạc: USB-C;Khối lượng mỗi bên: 4,2 g;Thời gian nghe: Tối đa 7 giờ;Kèm hộp sạc: Tối đa 38 giờ;Thiết kế: Nhét tai;Kết nối: Bluetooth 5.3;Chống ồn chủ động: Có'
  THEN 'Dải tần: 20 Hz–20 kHz;Pin mỗi bên: 45 mAh;Pin hộp: 480 mAh;Cổng sạc: USB-C;Khối lượng mỗi bên: 4,2 g;Thời gian nghe: Tối đa 7 giờ;Kèm hộp sạc: Tối đa 38 giờ;Thiết kế: Nhét tai;Kết nối: Bluetooth 5.3;Chống ồn chủ động: Có;Kháng bụi và nước: IP54 (tai nghe)' ELSE specs END
WHERE id = 330 AND sku = 'AK-330' AND name = 'Xiaomi Redmi Buds 6 Lite';

UPDATE products SET
  description = CASE WHEN description = ('Apple AirPods Pro 3 Trắng MFHP4 có thiết kế nhét tai với kết nối Bluetooth 5.3. Chế độ chống ồn chủ động giúp tập trung vào giọng nói khi nghe podcast giữa nơi đông người.

Độ kín giữa tai nghe và tai ảnh hưởng đến âm trầm lẫn lượng tiếng ồn bên ngoài. Hãy chỉnh vị trí đeo trước khi thay đổi bộ cân bằng âm thanh và thử lại bằng một bản nhạc quen thuộc.') AND image='/catalog/483-1.webp' AND gallery='/catalog/483-2.webp,/catalog/483-3.webp,/catalog/views/483-4.webp,/catalog/views/483-5.webp'
  THEN '## [5] Nghe tập trung với chống ồn chủ động
AirPods Pro 3 có thể phát nhạc tối đa 8 giờ mỗi lần sạc khi bật ANC. Tính cả các lần sạc lại từ hộp, tổng thời gian ở chế độ này lên tới 24 giờ.

## [1] Bluetooth 5.3
Apple AirPods Pro 3 Trắng MFHP4 sử dụng kết nối Bluetooth 5.3. Khi ghép đôi lần đầu, hãy chọn tai nghe làm cả đầu ra âm nhạc lẫn âm thanh cuộc gọi.

## [3] Thời lượng mỗi lần sạc
Thời gian nghe công bố cho Apple AirPods Pro 3 Trắng MFHP4 là tối đa 8 giờ nghe khi bật anc. Âm lượng và thời gian dùng micro ảnh hưởng đến khoảng cách giữa hai lần sạc.' ELSE description END,
  specs = CASE WHEN specs = 'Thiết kế: Nhét tai;Kết nối: Bluetooth 5.3;Thời gian sử dụng: Khoảng 8 giờ (khi bật ANC);Thời gian sử dụng hộp sạc: 32 giờ;Cổng sạc: Sạc MagSafe, Type-C;Điều khiển: Cảm ứng chạm;Tương thích: iOS (iPhone), iPadOS (iPad), tvOS, visionOS, watchOS;Kết nối cùng lúc: 1 thiết bị;Kích thước, khối lượng: Dài 03.09 cm - Rộng 1.92 cm - Cao 2.7 cm - Nặng 5.55g'
  THEN 'Thiết kế: Nhét tai;Kết nối: Bluetooth 5.3;Thời gian sử dụng: Tối đa 8 giờ nghe khi bật ANC;Thời gian sử dụng hộp sạc: Tổng tối đa 24 giờ nghe khi bật ANC, tính cả hộp;Cổng sạc: Sạc MagSafe, Type-C;Điều khiển: Cảm ứng chạm;Tương thích: iOS (iPhone), iPadOS (iPad), tvOS, visionOS, watchOS;Kết nối cùng lúc: 1 thiết bị;Kích thước, khối lượng: Cao 30,9 mm, rộng 19,2 mm, mỗi bên 5,55 g;Chip âm thanh: Apple H2;Kháng bụi và nước: IP57;Khối lượng hộp sạc: 43,99 g' ELSE specs END
WHERE id = 483 AND sku = 'AK-483' AND name = 'Apple AirPods Pro 3 Trắng MFHP4';

UPDATE products SET
  description = CASE WHEN description = ('ASUS ROG PELTA có thiết kế chụp tai với kết nối 2.4 GHz. Đầu thu không dây giúp bàn chơi game gọn hơn và để tay di chuyển tự do khi dùng chuột.

Độ kín giữa tai nghe và tai ảnh hưởng đến âm trầm lẫn lượng tiếng ồn bên ngoài. Hãy chỉnh vị trí đeo trước khi thay đổi bộ cân bằng âm thanh và thử lại bằng một bản nhạc quen thuộc.') AND image='/catalog/484-1.webp' AND gallery='/catalog/484-3.webp,/catalog/views/484-3.webp,/catalog/views/484-4.webp,/catalog/views/484-5.webp'
  THEN '## [4] Không vướng dây khi đổi tư thế
ROG Pelta dùng đường truyền 2,4 GHz cho góc chơi game. Micro đặt phía trước miệng giúp bạn trao đổi với đồng đội trong lúc tay vẫn ở bàn phím.

## [3] 2.4 GHz
ASUS ROG PELTA sử dụng kết nối 2.4 GHz. Khi ghép đôi lần đầu, hãy chọn tai nghe làm cả đầu ra âm nhạc lẫn âm thanh cuộc gọi.

## [5] Thời lượng mỗi lần sạc
Thời gian nghe công bố cho ASUS ROG PELTA là tối đa 70 giờ. Âm lượng và thời gian dùng micro ảnh hưởng đến khoảng cách giữa hai lần sạc.' ELSE description END,
  specs = CASE WHEN specs = 'Thiết kế: Chụp tai;Kết nối: 2.4 GHz;Thời gian sử dụng: Tối đa 70 giờ;Cổng sạc: Type-C;Jack cắm: Type C;Điều khiển: Bánh xe lăn, Phím nhấn;Phím điều khiển: Bật/Tắt Mic, Chuyển bài hát, Chỉnh đèn, Kết nối Bluetooth, Nhận/Ngắt cuộc gọi, Từ chối cuộc gọi;Tương thích: Android, iOS, Windows, MacOS, Nintendo Switch, PC, PlayStation 4, PlayStation 5;Kết nối cùng lúc: 2 thiết bị;Công nghệ âm thanh: Driver 50 mm, Âm thanh nổi;Kích thước, khối lượng: Dài 16.94 cm - Rộng 9.3 cm - Cao 22.32 cm - Nặng 309g;Sản xuất tại: Trung Quốc;Thời gian sạc tai nghe: 2 giờ'
  THEN 'Thiết kế: Chụp tai;Kết nối: 2.4 GHz;Thời gian sử dụng: Tối đa 70 giờ;Cổng sạc: Type-C;Jack cắm: Type C;Điều khiển: Bánh xe lăn, Phím nhấn;Phím điều khiển: Bật/Tắt Mic, Chuyển bài hát, Chỉnh đèn, Kết nối Bluetooth, Nhận/Ngắt cuộc gọi, Từ chối cuộc gọi;Tương thích: Android, iOS, Windows, MacOS, Nintendo Switch, PC, PlayStation 4, PlayStation 5;Kết nối cùng lúc: 2 thiết bị;Công nghệ âm thanh: Driver 50 mm, Âm thanh nổi;Kích thước, khối lượng: Dài 16.94 cm - Rộng 9.3 cm - Cao 22.32 cm - Nặng 309g;Sản xuất tại: Trung Quốc;Thời gian sạc tai nghe: 2 giờ' ELSE specs END
WHERE id = 484 AND sku = 'AK-484' AND name = 'ASUS ROG PELTA';

UPDATE products SET
  description = CASE WHEN description = ('ASUS ROG Cetra II Core có thiết kế nhét tai với kết nối 3.5 mm. Đầu cắm âm thanh tiêu chuẩn phù hợp với người cần nghe ngay mà không phải sạc pin tai nghe.

Độ kín giữa tai nghe và tai ảnh hưởng đến âm trầm lẫn lượng tiếng ồn bên ngoài. Hãy chỉnh vị trí đeo trước khi thay đổi bộ cân bằng âm thanh và thử lại bằng một bản nhạc quen thuộc.') AND image='/catalog/485-1.webp' AND gallery='/catalog/485-2.webp,/catalog/485-3.webp,/catalog/views/485-4.webp,/catalog/views/485-5.webp'
  THEN '## [5] Chỉnh âm lượng ngay trên dây
Cetra II Core đặt cụm điều khiển trên dây dài 130 cm. Đầu cắm 3,5 mm cho phép bắt đầu nghe ngay trên thiết bị có cổng âm thanh tương thích.

## [3] 3.5 mm
ASUS ROG Cetra II Core sử dụng kết nối 3.5 mm. Dây dài 130 cm cho phép ước lượng khoảng cách từ tai tới cổng trên máy trước khi sắp xếp chỗ ngồi.

## [1] Điều khiển khi đang đeo
Cụm điều khiển của ASUS ROG Cetra II Core dùng phím nhấn. Các thao tác trên tai nghe gồm phát/dừng chơi nhạc, tăng/giảm âm lượng.' ELSE description END,
  specs = CASE WHEN specs = 'Thiết kế: Nhét tai;Jack cắm: 3.5 mm;Chiều dài dây: 130 cm;Điều khiển: Phím nhấn;Phím điều khiển: Phát/dừng chơi nhạc, Tăng/giảm âm lượng;Kết nối cùng lúc: 1 thiết bị;Công nghệ âm thanh: ASUS Essence;Kích thước, khối lượng: Nặng 18g;Sản xuất tại: Trung Quốc;Tiện ích: Có mic thoại'
  THEN 'Thiết kế: Nhét tai;Jack cắm: 3.5 mm;Chiều dài dây: 130 cm;Điều khiển: Phím nhấn;Phím điều khiển: Phát/dừng chơi nhạc, Tăng/giảm âm lượng;Kết nối cùng lúc: 1 thiết bị;Công nghệ âm thanh: ASUS Essence;Kích thước, khối lượng: Nặng 18g;Sản xuất tại: Trung Quốc;Tiện ích: Có mic thoại' ELSE specs END
WHERE id = 485 AND sku = 'AK-485' AND name = 'ASUS ROG Cetra II Core';

UPDATE products SET
  description = CASE WHEN description = ('Sony WH-CH530 có thiết kế chụp tai với kết nối Bluetooth 5.2. Thời lượng nghe nhạc tối đa 50 giờ phù hợp với người thường xuyên di chuyển giữa nhà và văn phòng.

Độ kín giữa tai nghe và tai ảnh hưởng đến âm trầm lẫn lượng tiếng ồn bên ngoài. Hãy chỉnh vị trí đeo trước khi thay đổi bộ cân bằng âm thanh và thử lại bằng một bản nhạc quen thuộc.') AND image='/catalog/486-1.webp' AND gallery='/catalog/486-2.webp,/catalog/views/486-3.webp,/catalog/views/486-4.webp,/catalog/views/486-5.webp'
  THEN '## [4] Chuyển từ nhạc sang cuộc gọi
WH-CH530 có thể kết nối hai thiết bị cùng lúc. Khi đang nghe nhạc trên laptop, bạn có thể nhận cuộc gọi từ điện thoại mà không cần ghép nối lại.

## [2] Bluetooth 5.2
Sony WH-CH530 sử dụng kết nối Bluetooth 5.2. Khi ghép đôi lần đầu, hãy chọn tai nghe làm cả đầu ra âm nhạc lẫn âm thanh cuộc gọi.

## [5] Thời lượng mỗi lần sạc
Thời gian nghe công bố cho Sony WH-CH530 là tối đa 50 giờ nghe nhạc. Âm lượng và thời gian dùng micro ảnh hưởng đến khoảng cách giữa hai lần sạc.' ELSE description END,
  specs = CASE WHEN specs = 'Thiết kế: Chụp tai;Kết nối: Bluetooth 5.2;Thời gian sử dụng: Tối đa 50 giờ nghe nhạc;Kết nối cùng lúc: 2 thiết bị;Công nghệ âm thanh: DSEE, 360 Reality Audio;Kích thước, khối lượng: Dài 17.5 cm - Rộng 4.5 cm - Cao 20 cm - Nặng 147g;Sản xuất tại: Việt Nam;Ứng dụng kết nối: Sound connect;Màng loa: 30 mm'
  THEN 'Thiết kế: Chụp tai;Kết nối: Bluetooth 5.2;Thời gian sử dụng: Tối đa 50 giờ nghe nhạc;Kết nối cùng lúc: 2 thiết bị;Công nghệ âm thanh: DSEE, 360 Reality Audio;Kích thước, khối lượng: Dài 17.5 cm - Rộng 4.5 cm - Cao 20 cm - Nặng 147g;Sản xuất tại: Việt Nam;Ứng dụng kết nối: Sound connect;Màng loa: 30 mm;Công nghệ kết nối: Bluetooth 6.0;Cổng sạc: USB-C;Thời gian đàm thoại: Tối đa 40 giờ' ELSE specs END
WHERE id = 486 AND sku = 'AK-486' AND name = 'Sony WH-CH530';

UPDATE products SET
  description = CASE WHEN description = ('ASUS TUF H3 có thiết kế chụp tai với kết nối 3.5 mm. Kết nối analog phù hợp cho các buổi chơi game dài mà không phải theo dõi dung lượng pin.

Độ kín giữa tai nghe và tai ảnh hưởng đến âm trầm lẫn lượng tiếng ồn bên ngoài. Hãy chỉnh vị trí đeo trước khi thay đổi bộ cân bằng âm thanh và thử lại bằng một bản nhạc quen thuộc.') AND image='/catalog/487-1.webp' AND gallery='/catalog/487-2.webp,/catalog/487-3.webp,/catalog/views/487-4.webp,/catalog/views/487-5.webp'
  THEN '## [5] Điều chỉnh bằng bánh xe
TUF H3 đặt núm cuộn ở cụm chụp tai để thay đổi âm lượng theo cảm giác tay. Cáp 1,3 m phù hợp với laptop hoặc tay cầm có cổng 3,5 mm.

## [3] 3.5 mm
ASUS TUF H3 sử dụng kết nối 3.5 mm. Dây dài 1.3 m cho phép ước lượng khoảng cách từ tai tới cổng trên máy trước khi sắp xếp chỗ ngồi.

## [4] Điều khiển khi đang đeo
Cụm điều khiển của ASUS TUF H3 dùng bánh xe lăn. Các thao tác trên tai nghe gồm tăng/giảm âm lượng.' ELSE description END,
  specs = CASE WHEN specs = 'Thiết kế: Chụp tai;Jack cắm: 3.5 mm;Chiều dài dây: 1.3 m;Điều khiển: Bánh xe lăn;Phím điều khiển: Tăng/giảm âm lượng;Tương thích: Android, MacOS, Máy chơi game Nintendo Switch, PS4, Windows, Xbox 1;Kết nối cùng lúc: 1 thiết bị;Công nghệ âm thanh: Driver 50 mm, Âm thanh vòm 7.1;Kích thước, khối lượng: Dài 10 cm - Rộng 8 cm - Cao 4 cm - Nặng 294g;Sản xuất tại: Trung Quốc;Tiện ích: Có mic thoại'
  THEN 'Thiết kế: Chụp tai;Jack cắm: 3.5 mm;Chiều dài dây: 1.3 m;Điều khiển: Bánh xe lăn;Phím điều khiển: Tăng/giảm âm lượng;Tương thích: Android, MacOS, Máy chơi game Nintendo Switch, PS4, Windows, Xbox 1;Kết nối cùng lúc: 1 thiết bị;Công nghệ âm thanh: Driver 50 mm, Âm thanh vòm 7.1;Kích thước, khối lượng: Dài 10 cm - Rộng 8 cm - Cao 4 cm - Nặng 294g;Sản xuất tại: Trung Quốc;Tiện ích: Có mic thoại' ELSE specs END
WHERE id = 487 AND sku = 'AK-487' AND name = 'ASUS TUF H3';

UPDATE products SET
  description = CASE WHEN description = ('ASUS TUF H1 Gen II có thiết kế chụp tai với kết nối USB-A. Cáp dài 2 m giúp bạn dễ nối tai nghe với thùng máy đặt bên dưới bàn làm việc.

Độ kín giữa tai nghe và tai ảnh hưởng đến âm trầm lẫn lượng tiếng ồn bên ngoài. Hãy chỉnh vị trí đeo trước khi thay đổi bộ cân bằng âm thanh và thử lại bằng một bản nhạc quen thuộc.') AND image='/catalog/488-1.webp' AND gallery='/catalog/488-3.webp,/catalog/views/488-3.webp,/catalog/views/488-4.webp,/catalog/views/488-5.webp'
  THEN '## [2] Cáp USB dài tới thùng máy
TUF H1 Gen II cho phép nối từ tai nghe tới máy tính dưới gầm bàn bằng dây 2 m. Phím tắt micro hữu ích khi cần trao đổi riêng giữa trận.

## [3] USB-A
ASUS TUF H1 Gen II sử dụng kết nối USB-A. Dây dài 2 m cho phép ước lượng khoảng cách từ tai tới cổng trên máy trước khi sắp xếp chỗ ngồi.

## [5] Điều khiển khi đang đeo
Cụm điều khiển của ASUS TUF H1 Gen II dùng phím nhấn. Các thao tác trên tai nghe gồm bật/tắt mic, chuyển chế độ, chỉnh đèn, tăng/giảm âm lượng.' ELSE description END,
  specs = CASE WHEN specs = 'Thiết kế: Chụp tai;Jack cắm: USB-A;Chiều dài dây: 2 m;Điều khiển: Phím nhấn;Phím điều khiển: Bật/Tắt Mic, Chuyển chế độ, Chỉnh đèn, Tăng/giảm âm lượng;Tương thích: PC, PlayStation 4, PlayStation 5;Kết nối cùng lúc: 1 thiết bị;Công nghệ âm thanh: Driver 40 mm, Âm thanh vòm 7.1;Kích thước, khối lượng: Nặng 297g;Sản xuất tại: Trung Quốc'
  THEN 'Thiết kế: Chụp tai;Jack cắm: USB-A;Chiều dài dây: 2 m;Điều khiển: Phím nhấn;Phím điều khiển: Bật/Tắt Mic, Chuyển chế độ, Chỉnh đèn, Tăng/giảm âm lượng;Tương thích: PC, PlayStation 4, PlayStation 5;Kết nối cùng lúc: 1 thiết bị;Công nghệ âm thanh: Driver 40 mm, Âm thanh vòm 7.1;Kích thước, khối lượng: Nặng 297g;Sản xuất tại: Trung Quốc' ELSE specs END
WHERE id = 488 AND sku = 'AK-488' AND name = 'ASUS TUF H1 Gen II';

UPDATE products SET
  description = CASE WHEN description = ('Hai củ loa có công suất lần lượt 20 W và 10 W trong thân loa dài gần 20 cm. Dây đeo ở cạnh giúp mang loa từ phòng làm việc ra ngoài.

Thời gian sạc khoảng 2,5 giờ với nguồn 5 V/3 A. Thời gian phát thay đổi theo âm lượng.

Đặt loa trên mặt phẳng chắc chắn và hướng về khu vực nghe. Nếu tiếng trầm lấn át giọng hát, hãy dịch loa ra xa tường hoặc góc phòng rồi thử lại với cùng mức âm lượng.') AND image='/catalog/331-1.webp' AND gallery='/catalog/331-2.webp,/catalog/views/331-3.webp,/catalog/views/331-4.webp,/catalog/views/331-5.webp'
  THEN '## [3] Mang nhạc tới buổi dã ngoại
Sound Outdoor 30 W kết hợp thân loa 597 g và mức bảo vệ IP67. Dây đeo giúp mang loa từ balô tới vị trí nghe mà vẫn rảnh một tay.

## [4] Công suất 30 W
Thân loa có kích thước 196,6 × 68 × 66 mm. Đây là mốc để cân đối khoảng đặt loa và khoảng trống cho cổng USB-C.

## [5] Bluetooth 5.4
Khi phát không dây, thời lượng tham khảo của Xiaomi Sound Outdoor 30W là khoảng 12 giờ. Phát ở âm lượng cao liên tục có thể rút ngắn thời gian này.' ELSE description END,
  specs = CASE WHEN specs = 'Công suất: 30 W;Kết nối: Bluetooth 5.4;Dải tần: 60 Hz–20 kHz;Pin: 2600 mAh;Thời gian phát: Khoảng 12 giờ;Khối lượng: 597 g;Kích thước: 196,6 × 68 × 66 mm;Model: MDZ-38-DB;Kháng bụi và nước: IP67;Cổng sạc: USB-C'
  THEN 'Công suất: 30 W;Kết nối: Bluetooth 5.4;Dải tần: 60 Hz–20 kHz;Pin: 2600 mAh;Thời gian phát: Khoảng 12 giờ;Khối lượng: 597 g;Kích thước: 196,6 × 68 × 66 mm;Model: MDZ-38-DB;Kháng bụi và nước: IP67;Cổng sạc: USB-C;Thời gian sạc: Khoảng 2,5 giờ' ELSE specs END
WHERE id = 331 AND sku = 'AK-331' AND name = 'Xiaomi Sound Outdoor 30W';

UPDATE products SET
  description = CASE WHEN description = ('Thân loa chỉ rộng khoảng 9 cm và nặng 200 g, dễ bỏ vào túi khi đi học hoặc du lịch. Công suất 5 W phù hợp nghe nhạc ở khoảng cách gần.

Loa nhận nguồn sạc 5 V/1 A và cần khoảng ba giờ để nạp đầy theo công bố của hãng.

Đặt loa trên mặt phẳng chắc chắn và hướng về khu vực nghe. Nếu tiếng trầm lấn át giọng hát, hãy dịch loa ra xa tường hoặc góc phòng rồi thử lại với cùng mức âm lượng.') AND image='/catalog/332-1.webp' AND gallery='/catalog/332-2.webp,/catalog/views/332-3.webp,/catalog/views/332-4.webp,/catalog/views/332-5.webp'
  THEN '## [3] Một chiếc loa chỉ 200 g
Sound Pocket có thân dài hơn 9 cm và quai xách nhỏ. Công suất 5 W phù hợp nghe podcast gần bàn làm việc hoặc phát nhạc trong góc đọc sách.

## [4] Công suất 5 W
Thân loa có kích thước 90,8 × 74,4 × 42,6 mm. Đây là mốc để cân đối khoảng đặt loa và khoảng trống cho cổng USB-C.

## [1] Bluetooth 5.4
Khi phát không dây, thời lượng tham khảo của Xiaomi Sound Pocket 5W là khoảng 10 giờ. Phát ở âm lượng cao liên tục có thể rút ngắn thời gian này.' ELSE description END,
  specs = CASE WHEN specs = 'Công suất: 5 W;Kết nối: Bluetooth 5.4;Dải tần: 100 Hz–20 kHz;Pin: 1000 mAh;Thời gian phát: Khoảng 10 giờ;Khối lượng: 200 g;Kích thước: 90,8 × 74,4 × 42,6 mm;Model: MDZ-37-DB;Kháng bụi và nước: IP67;Cổng sạc: USB-C'
  THEN 'Công suất: 5 W;Kết nối: Bluetooth 5.4;Dải tần: 100 Hz–20 kHz;Pin: 1000 mAh;Thời gian phát: Khoảng 10 giờ;Khối lượng: 200 g;Kích thước: 90,8 × 74,4 × 42,6 mm;Model: MDZ-37-DB;Kháng bụi và nước: IP67;Cổng sạc: USB-C;Thời gian sạc: Khoảng 3 giờ' ELSE specs END
WHERE id = 332 AND sku = 'AK-332' AND name = 'Xiaomi Sound Pocket 5W';

UPDATE products SET
  description = CASE WHEN description = ('Marshall Party Bromley 750 phát nhạc từ điện thoại qua Bluetooth với công suất 500W. Thời lượng phát tham khảo là hơn 40 tiếng (tùy âm lượng). Mức âm lượng và chế độ phát thực tế sẽ ảnh hưởng đến thời gian giữa hai lần sạc.

Đặt loa trên mặt phẳng chắc chắn và hướng về khu vực nghe. Nếu tiếng trầm lấn át giọng hát, hãy dịch loa ra xa tường hoặc góc phòng rồi thử lại với cùng mức âm lượng.') AND image='/catalog/489-1.webp' AND gallery='/catalog/views/489-2.webp,/catalog/views/489-3.webp,/catalog/views/489-4.webp,/catalog/views/489-5.webp'
  THEN '## [4] Di chuyển loa giữa các khu vực sự kiện
Bromley 750 có tay kéo và bánh xe cho thân loa công suất 500 W. Bạn có thể chuyển từ sân sang khu sinh hoạt chung mà không cần bê toàn bộ khối loa.

## [5] Công suất 500 W
Thân loa có kích thước cao 65.2 cm - ngang 41.3 cm - sâu 35.5 cm - nặng 23.9 kg. Đây là mốc để cân đối khoảng đặt loa và khoảng trống cho cổng Type-C.

## [3] Auracast, Bluetooth 5.3 LE
Khi phát không dây, thời lượng tham khảo của Marshall Party Bromley 750 là hơn 40 tiếng (tùy âm lượng). Phát ở âm lượng cao liên tục có thể rút ngắn thời gian này.' ELSE description END,
  specs = CASE WHEN specs = 'Kết nối: Bluetooth;Công suất: 500W;Thời gian sử dụng: Hơn 40 tiếng (Tùy âm lượng);Thời gian sạc: Sạc khoảng 3.5 tiếng;Nguồn: AC;Kết nối không dây: Auracast, Bluetooth 5.3 LE;Kích thước: Cao 65.2 cm - Ngang 41.3 cm - Sâu 35.5 cm - Nặng 23.9 kg;Chất liệu: Bọc da, Kim Loại, Nhựa;Sản xuất tại: Trung Quốc;Cổng sạc: Type-C;Cổng khác: XLR/6.3 mm;Điều khiển bằng điện thoại: Marshall Bluetooth;Tổng số lượng loa Woofer: 2 loa;Kích thước loa Woofer: 25.4'
  THEN 'Kết nối: Bluetooth;Công suất: 500 W;Thời gian sử dụng: Hơn 40 tiếng (Tùy âm lượng);Thời gian sạc: Sạc khoảng 3.5 tiếng;Nguồn: AC;Kết nối không dây: Auracast, Bluetooth 5.3 LE;Kích thước: Cao 65.2 cm - Ngang 41.3 cm - Sâu 35.5 cm - Nặng 23.9 kg;Chất liệu: Bọc da, Kim Loại, Nhựa;Sản xuất tại: Trung Quốc;Cổng sạc: Type-C;Cổng khác: XLR/6.3 mm;Điều khiển bằng điện thoại: Marshall Bluetooth;Tổng số lượng loa Woofer: 2 loa;Kích thước loa Woofer: 25.4;Công nghệ âm thanh: True Stereophonic, Âm thanh nổi 360°' ELSE specs END
WHERE id = 489 AND sku = 'AK-489' AND name = 'Marshall Party Bromley 750';

UPDATE products SET
  description = CASE WHEN description = ('Marshall Middleton II phát nhạc từ điện thoại qua Bluetooth với công suất 80 W. Thời lượng phát tham khảo là dùng khoảng 30 tiếng. Mức âm lượng và chế độ phát thực tế sẽ ảnh hưởng đến thời gian giữa hai lần sạc.

Đặt loa trên mặt phẳng chắc chắn và hướng về khu vực nghe. Nếu tiếng trầm lấn át giọng hát, hãy dịch loa ra xa tường hoặc góc phòng rồi thử lại với cùng mức âm lượng.') AND image='/catalog/490-1.webp' AND gallery='/catalog/490-2.webp,/catalog/490-3.webp,/catalog/views/490-4.webp,/catalog/views/490-5.webp'
  THEN '## [4] Phát nhạc từ cả nguồn analog
Middleton II có cổng AUX 3,5 mm bên cạnh Bluetooth. Máy nghe nhạc cũ có thể dùng dây trong khi điện thoại vẫn sẵn sàng cho danh sách phát tiếp theo.

## [3] Công suất 80 W
Thân loa có kích thước cao 9.8 cm - ngang 23 cm - sâu 11 cm - nặng 1.8 kg. Đây là mốc để cân đối khoảng đặt loa và khoảng trống cho cổng Type-C.

## [1] Bluetooth 5.3
Khi phát không dây, thời lượng tham khảo của Marshall Middleton II là khoảng 30 tiếng. Phát ở âm lượng cao liên tục có thể rút ngắn thời gian này.' ELSE description END,
  specs = CASE WHEN specs = 'Kết nối: Bluetooth;Công suất: 80 W;Thời gian sử dụng: Dùng khoảng 30 tiếng;Thời gian sạc: Sạc khoảng 3 tiếng;Nguồn: Pin;Kết nối không dây: Bluetooth 5.3;Kích thước: Cao 9.8 cm - Ngang 23 cm - Sâu 11 cm - Nặng 1.8 kg;Chất liệu: Kim loại, Nhựa tái chế;Sản xuất tại: Trung Quốc;Cổng phát nhạc: AUX 3.5 mm;Cổng sạc: Type-C;Điều khiển bằng điện thoại: Marshall Bluetooth'
  THEN 'Kết nối: Bluetooth;Công suất: 80 W;Thời gian sử dụng: Dùng khoảng 30 tiếng;Thời gian sạc: Sạc khoảng 3 tiếng;Nguồn: Pin;Kết nối không dây: Bluetooth 5.3;Kích thước: Cao 9.8 cm - Ngang 23 cm - Sâu 11 cm - Nặng 1.8 kg;Chất liệu: Kim loại, Nhựa tái chế;Sản xuất tại: Trung Quốc;Cổng phát nhạc: AUX 3.5 mm;Cổng sạc: Type-C;Điều khiển bằng điện thoại: Marshall Bluetooth;Công nghệ âm thanh: Hi-Res Audio, True Stereophonic;Phím điều khiển: Chuyển bài hát, Chỉnh Bass/Treble, Nút kết nối Bluetooth, Nút nguồn, Phát/dừng chơi nhạc, Tăng/giảm âm lượng' ELSE specs END
WHERE id = 490 AND sku = 'AK-490' AND name = 'Marshall Middleton II';

UPDATE products SET
  description = CASE WHEN description = ('JBL Charge 6 phát nhạc từ điện thoại qua Bluetooth với công suất 45 W. Thời lượng phát tham khảo là dùng khoảng 28 tiếng. Mức âm lượng và chế độ phát thực tế sẽ ảnh hưởng đến thời gian giữa hai lần sạc.

Đặt loa trên mặt phẳng chắc chắn và hướng về khu vực nghe. Nếu tiếng trầm lấn át giọng hát, hãy dịch loa ra xa tường hoặc góc phòng rồi thử lại với cùng mức âm lượng.') AND image='/catalog/491-1.webp' AND gallery='/catalog/491-2.webp,/catalog/views/491-3.webp,/catalog/views/491-4.webp,/catalog/views/491-5.webp'
  THEN '## [3] Quai xách cho những lần đổi chỗ
JBL Charge 6 có quai để mang loa bằng một tay. Khi đặt nằm ngang, cụm phím phía trên vẫn dễ tiếp cận để chuyển bài hoặc điều chỉnh âm lượng.

## [5] Công suất 45 W
Thân loa có kích thước cao 9.4 cm - ngang 22 cm - sâu 9.85 cm - nặng 0.99 kg. Đây là mốc để cân đối khoảng đặt loa và khoảng trống cho cổng Type-C.

## [1] Bluetooth 5.4
Khi phát không dây, thời lượng tham khảo của JBL Charge 6 là khoảng 28 tiếng. Phát ở âm lượng cao liên tục có thể rút ngắn thời gian này.' ELSE description END,
  specs = CASE WHEN specs = 'Kết nối: Bluetooth;Công suất: 45 W;Thời gian sử dụng: Dùng khoảng 28 tiếng;Thời gian sạc: Sạc khoảng 3 tiếng;Nguồn: Pin;Công suất liên tục: 40W;Kết nối không dây: Bluetooth 5.4;Kích thước: Cao 9.4 cm - Ngang 22 cm - Sâu 9.85 cm - Nặng 0.99 kg;Chất liệu: Lưới vải, Nhựa tái chế;Sản xuất tại: Trung Quốc;Công suất cực đỉnh: 45W;Cổng sạc: Type-C;Điều khiển bằng điện thoại: JBL Portable'
  THEN 'Kết nối: Bluetooth;Công suất: 45 W;Thời gian sử dụng: Dùng khoảng 28 tiếng;Thời gian sạc: Sạc khoảng 3 tiếng;Nguồn: Pin;Công suất liên tục: 40W;Kết nối không dây: Bluetooth 5.4;Kích thước: Cao 9.4 cm - Ngang 22 cm - Sâu 9.85 cm - Nặng 0.99 kg;Chất liệu: Lưới vải, Nhựa tái chế;Sản xuất tại: Trung Quốc;Công suất cực đỉnh: 45W;Cổng sạc: Type-C;Điều khiển bằng điện thoại: JBL Portable;Công nghệ âm thanh: Công nghệ AI Sound Boost, JBL Pro Sound;Phím điều khiển: Bật/Tắt bluetooth, Chuyển bài hát, Kết nối với nhiều loa, Phát/dừng chơi nhạc, Tăng/giảm âm lượng' ELSE specs END
WHERE id = 491 AND sku = 'AK-491' AND name = 'JBL Charge 6';

UPDATE products SET
  description = CASE WHEN description = ('JBL Partybox 720 phát nhạc từ điện thoại qua Bluetooth với công suất 800 W. Thời lượng phát tham khảo là dùng khoảng 15 tiếng. Mức âm lượng và chế độ phát thực tế sẽ ảnh hưởng đến thời gian giữa hai lần sạc.

Đặt loa trên mặt phẳng chắc chắn và hướng về khu vực nghe. Nếu tiếng trầm lấn át giọng hát, hãy dịch loa ra xa tường hoặc góc phòng rồi thử lại với cùng mức âm lượng.') AND image='/catalog/492-1.webp' AND gallery='/catalog/492-2.webp,/catalog/views/492-3.webp,/catalog/views/492-4.webp,/catalog/views/492-5.webp'
  THEN '## [1] Ánh sáng theo nhịp cho sân khấu nhỏ
PartyBox 720 tích hợp hiệu ứng sáng quanh hai củ loa lớn. Mặt điều khiển phía trên cho phép thao tác trực tiếp khi loa được đặt đứng trên sàn.

## [5] Công suất 800 W
Thân loa có kích thước cao 40.6 cm - ngang 41.6 cm - sâu 94.2 cm - nặng 34.9 kg. Đây là mốc để cân đối khoảng đặt loa và khoảng trống cho cổng Type-C.

## [3] Bluetooth 5.4
Khi phát không dây, thời lượng tham khảo của JBL Partybox 720 là khoảng 15 tiếng. Phát ở âm lượng cao liên tục có thể rút ngắn thời gian này.' ELSE description END,
  specs = CASE WHEN specs = 'Kết nối: Bluetooth;Công suất: 800 W;Thời gian sử dụng: Dùng khoảng 15 tiếng;Thời gian sạc: Sạc khoảng 3 tiếng;Nguồn: AC 100 - 240V ~ 50/60 Hz, Pin;Công suất liên tục: 800W;Kết nối không dây: Bluetooth 5.4;Kích thước: Cao 40.6 cm - Ngang 41.6 cm - Sâu 94.2 cm - Nặng 34.9 kg;Chất liệu: Lưới kim loại sơn tĩnh điện, Nhựa;Sản xuất tại: Trung Quốc;Số lượng kênh: 2 kênh;Số đường tiếng của loa: 2 đường tiếng;Công nghệ âm thanh: JBL Pro Sound;Cổng sạc: Type-C;Tổng số lượng loa Woofer: 2 loa'
  THEN 'Kết nối: Bluetooth;Công suất: 800 W;Thời gian sử dụng: Dùng khoảng 15 tiếng;Thời gian sạc: Sạc khoảng 3 tiếng;Nguồn: AC 100 - 240V ~ 50/60 Hz, Pin;Công suất liên tục: 800W;Kết nối không dây: Bluetooth 5.4;Kích thước: Cao 40.6 cm - Ngang 41.6 cm - Sâu 94.2 cm - Nặng 34.9 kg;Chất liệu: Lưới kim loại sơn tĩnh điện, Nhựa;Sản xuất tại: Trung Quốc;Số lượng kênh: 2 kênh;Số đường tiếng của loa: 2 đường tiếng;Công nghệ âm thanh: JBL Pro Sound;Cổng sạc: Type-C;Tổng số lượng loa Woofer: 2 loa' ELSE specs END
WHERE id = 492 AND sku = 'AK-492' AND name = 'JBL Partybox 720';

UPDATE products SET
  description = CASE WHEN description = ('Soundcore Boom Go 3i phát nhạc từ điện thoại qua Bluetooth với công suất 15W. Thời lượng phát tham khảo là dùng khoảng 6 - 40 tiếng (tùy âm lượng/đèn/chế độ). Mức âm lượng và chế độ phát thực tế sẽ ảnh hưởng đến thời gian giữa hai lần sạc.

Đặt loa trên mặt phẳng chắc chắn và hướng về khu vực nghe. Nếu tiếng trầm lấn át giọng hát, hãy dịch loa ra xa tường hoặc góc phòng rồi thử lại với cùng mức âm lượng.') AND image='/catalog/493-1.webp' AND gallery='/catalog/493-2.webp,/catalog/views/493-3.webp,/catalog/views/493-4.webp,/catalog/views/493-5.webp'
  THEN '## [2] Treo loa bên ngoài balô
Boom Go 3i có dây gắn trên thân loa vuông nhỏ. Mức âm lượng, đèn và chế độ phát khiến thời gian sử dụng thực tế thay đổi đáng kể giữa các chuyến đi.

## [4] Công suất 15 W
Thân loa có kích thước cao 10.6 cm - ngang 10.2 cm - sâu 4.5 cm - nặng 0.38 kg. Đây là mốc để cân đối khoảng đặt loa và khoảng trống cho cổng Type-C.

## [5] Bluetooth 6.0
Khi phát không dây, thời lượng tham khảo của Soundcore Boom Go 3i là khoảng 6 - 40 tiếng (tùy âm lượng/đèn/chế độ). Phát ở âm lượng cao liên tục có thể rút ngắn thời gian này.' ELSE description END,
  specs = CASE WHEN specs = 'Kết nối: Bluetooth;Công suất: 15W;Thời gian sử dụng: Dùng khoảng 6 - 40 tiếng (tùy âm lượng/đèn/chế độ);Thời gian sạc: Sạc khoảng 4 tiếng;Nguồn: AC 110 – 240V ~ 50/60Hz;Kết nối không dây: Bluetooth 6.0;Kích thước: Cao 10.6 cm - Ngang 10.2 cm - Sâu 4.5 cm - Nặng 0.38 kg;Chất liệu: Nhựa;Sản xuất tại: Trung Quốc;Công nghệ âm thanh: BassUp 2.0;Cổng sạc: Type-C;Điều khiển bằng điện thoại: Bằng ứng dụng Soundcore'
  THEN 'Kết nối: Bluetooth;Công suất: 15 W;Thời gian sử dụng: Dùng khoảng 6 - 40 tiếng (tùy âm lượng/đèn/chế độ);Thời gian sạc: Sạc khoảng 4 tiếng;Nguồn: Pin sạc;Kết nối không dây: Bluetooth 6.0;Kích thước: Cao 10.6 cm - Ngang 10.2 cm - Sâu 4.5 cm - Nặng 0.38 kg;Chất liệu: Nhựa;Sản xuất tại: Trung Quốc;Công nghệ âm thanh: BassUp 2.0;Cổng sạc: Type-C;Điều khiển bằng điện thoại: Bằng ứng dụng Soundcore' ELSE specs END
WHERE id = 493 AND sku = 'AK-493' AND name = 'Soundcore Boom Go 3i';

UPDATE products SET
  description = CASE WHEN description = ('Havit SQ146BT 1 Mic phát nhạc từ điện thoại qua Bluetooth với công suất 60 W. Thời lượng phát tham khảo là dùng khoảng 10.5h (với 50% âm lượng). Mức âm lượng và chế độ phát thực tế sẽ ảnh hưởng đến thời gian giữa hai lần sạc.

Đặt loa trên mặt phẳng chắc chắn và hướng về khu vực nghe. Nếu tiếng trầm lấn át giọng hát, hãy dịch loa ra xa tường hoặc góc phòng rồi thử lại với cùng mức âm lượng.') AND image='/catalog/494-1.webp' AND gallery='/catalog/494-2.webp,/catalog/views/494-3.webp,/catalog/views/494-4.webp,/catalog/views/494-5.webp'
  THEN '## [3] Một micro cho phần giao lưu
SQ146BT đi kèm một micro để chuyển từ nghe nhạc sang hát hoặc dẫn trò chơi. Với âm lượng 50%, thời lượng tham khảo của loa là khoảng 10,5 giờ.

## [4] Công suất 60 W
Thân loa có kích thước cao 30 cm - ngang 25.5 cm - sâu 24.5 cm - nặng 3.1 kg. Đây là mốc để cân đối khoảng đặt loa và khoảng trống cho cổng Type-C.

## [1] Bluetooth 5.3
Khi phát không dây, thời lượng tham khảo của Havit SQ146BT 1 Mic là khoảng 10.5h (với 50% âm lượng). Phát ở âm lượng cao liên tục có thể rút ngắn thời gian này.' ELSE description END,
  specs = CASE WHEN specs = 'Kết nối: Bluetooth;Công suất: 60 W;Thời gian sử dụng: Dùng khoảng 10.5h (với 50% âm lượng);Thời gian sạc: Sạc khoảng 2.2 tiếng;Nguồn: Pin;Kết nối không dây: Bluetooth 5.3;Kích thước: Cao 30 cm - Ngang 25.5 cm - Sâu 24.5 cm - Nặng 3.1 kg;Chất liệu: ABS, Lưới sắt;Sản xuất tại: Trung Quốc;Cổng sạc: Type-C'
  THEN 'Kết nối: Bluetooth;Công suất: 60 W;Thời gian sử dụng: Dùng khoảng 10.5h (với 50% âm lượng);Thời gian sạc: Sạc khoảng 2.2 tiếng;Nguồn: Pin;Kết nối không dây: Bluetooth 5.3;Kích thước: Cao 30 cm - Ngang 25.5 cm - Sâu 24.5 cm - Nặng 3.1 kg;Chất liệu: ABS, Lưới sắt;Sản xuất tại: Trung Quốc;Cổng sạc: Type-C' ELSE specs END
WHERE id = 494 AND sku = 'AK-494' AND name = 'Havit SQ146BT 1 Mic';

UPDATE products SET
  description = CASE WHEN description = ('Cơ chế bấm êm thích hợp với thư viện và văn phòng chung. Thân chuột có phần lõm để đặt ngón cái khi dùng tay phải.

Chuột kết nối qua đầu thu USB. Hãy dành một cổng phù hợp trên máy hoặc bộ chia cổng.

Độ nhạy cao giúp đi hết chiều ngang màn hình với ít chuyển động tay hơn. Khi chỉnh ảnh hoặc chọn các ô nhỏ trong bảng tính, bạn có thể hạ tốc độ con trỏ để tăng độ chính xác.') AND image='/catalog/333-1.webp' AND gallery='/catalog/333-2.webp,/catalog/333-3.webp,/catalog/views/333-4.webp,/catalog/views/333-5.webp'
  THEN '## [3] Nhấp chuột trong phòng yên tĩnh
M331 Silent giảm tiếng bấm khi làm việc cạnh người khác. Ba nút cơ bản và độ nhạy cố định 1000 DPI tạo cách điều khiển quen thuộc trên máy bàn.

## [1] 1000 DPI
Độ nhạy của Logitech M331 Silent Black là 1000 DPI. Khi chỉnh ảnh, giảm tốc độ con trỏ giúp chọn đúng mép vùng cần tách.

## [5] Khối lượng 91 g
Với trọng lượng 91 g, chuột kết nối qua Không dây 2,4 GHz. Khi mang theo máy, kiểm tra kiểu kết nối giúp bạn chuẩn bị đúng phụ kiện.' ELSE description END,
  specs = CASE WHEN specs = 'Kết nối: Không dây 2,4 GHz;Cảm biến: Quang học;Độ nhạy: 1000 DPI;Tần số phản hồi: 125 Hz;Số nút: 3;Pin: AA;Khối lượng: 91 g;Màu: Đen;Độ phân giải (DPI): 1000 - 1000 DPI;Loại pin: Pin AA;Model: Logitech M331 Silent;Kiểu kết nối: Không dây 2.4 GHz;Tích hợp Unifying: Có;DPI tối thiểu: 1000±;Phạm vi không dây: 10 mét;Thời gian sử dụng pin: 24 tháng (tùy vào các yếu tố khác);Kích thước: 105,4 x 67,9 x 38,4 mm;Tương thích: Windows 7, 8, 10 trở lên MacOS 10.5 trở lên Linux Kernel 2.6+;Phụ kiện: 1 pin AA Đầu thu nano'
  THEN 'Kết nối: Không dây 2,4 GHz;Cảm biến: Quang học;Độ nhạy: 1000 DPI;Tần số phản hồi: 125 Hz;Số nút: 3;Pin: AA;Khối lượng: 91 g;Màu: Đen;Độ phân giải (DPI): 1000 - 1000 DPI;Loại pin: Pin AA;Model: Logitech M331 Silent;Kiểu kết nối: Không dây 2.4 GHz;Tích hợp Unifying: Có;DPI tối thiểu: 1000±;Phạm vi không dây: 10 mét;Thời gian sử dụng pin: 24 tháng (tùy vào các yếu tố khác);Kích thước: 105,4 x 67,9 x 38,4 mm;Tương thích: Windows 7, 8, 10 trở lên MacOS 10.5 trở lên Linux Kernel 2.6+;Phụ kiện: 1 pin AA Đầu thu nano' ELSE specs END
WHERE id = 333 AND sku = 'AK-333' AND name = 'Logitech M331 Silent Black';

UPDATE products SET
  description = CASE WHEN description = ('Con lăn cạnh ngón cái hỗ trợ cuộn ngang trong bảng tính và trên dòng thời gian dựng phim. Cảm biến Darkfield có thể điều chỉnh đến 8000 DPI.

Thân chuột cao và nặng 150 g phù hợp cho người thích đặt cả lòng bàn tay lên chuột khi làm việc.

Độ nhạy cao giúp đi hết chiều ngang màn hình với ít chuyển động tay hơn. Khi chỉnh ảnh hoặc chọn các ô nhỏ trong bảng tính, bạn có thể hạ tốc độ con trỏ để tăng độ chính xác.') AND image='/catalog/334-1.webp' AND gallery='/catalog/334-2.webp,/catalog/334-3.webp,/catalog/views/334-4.webp,/catalog/views/334-5.webp'
  THEN '## [4] Cuộn ngang bằng ngón cái
MX Master 4 bố trí bánh xe phụ ở cạnh thân để di chuyển qua các cột bảng tính. Ngón trỏ vẫn có thể dùng bánh xe chính để xem từng hàng.

## [5] 200–8000 DPI
Độ nhạy của Logitech MX Master 4 Graphite là 200–8000 DPI. Khi chỉnh ảnh, giảm tốc độ con trỏ giúp chọn đúng mép vùng cần tách.

## [1] Khối lượng 150 g
Với trọng lượng 150 g, chuột kết nối qua Bluetooth và đầu thu. Khi mang theo máy, kiểm tra kiểu kết nối giúp bạn chuẩn bị đúng phụ kiện.' ELSE description END,
  specs = CASE WHEN specs = 'Cảm biến: Darkfield;Độ nhạy: 200–8000 DPI;Kết nối: Bluetooth và đầu thu;Pin: Li-ion sạc lại;Khối lượng: 150 g;Dáng chuột: Tay phải;Màu: Xám;Cảm biến (Sensor): Cảm biến Darkfield 8K DPI;Độ phân giải (DPI): 200 - 8000 DPI;Loại pin: Pin sạc Li-ion'
  THEN 'Cảm biến: Darkfield;Độ nhạy: 200–8000 DPI;Kết nối: Bluetooth và đầu thu;Pin: Li-ion sạc lại;Khối lượng: 150 g;Dáng chuột: Tay phải;Màu: Xám;Cảm biến (Sensor): Cảm biến Darkfield 8K DPI;Độ phân giải (DPI): 200 - 8000 DPI;Loại pin: Pin sạc Li-ion' ELSE specs END
WHERE id = 334 AND sku = 'AK-334' AND name = 'Logitech MX Master 4 Graphite';

UPDATE products SET
  description = CASE WHEN description = ('Logitech Signature M650 hỗ trợ kết nối Bluetooth, Đầu thu USB Receiver và độ nhạy 4000 DPI. Khi làm việc với nhiều cửa sổ, bạn có thể chỉnh tốc độ con trỏ để giảm quãng đường di chuột trên bàn.

Độ nhạy cao giúp đi hết chiều ngang màn hình với ít chuyển động tay hơn. Khi chỉnh ảnh hoặc chọn các ô nhỏ trong bảng tính, bạn có thể hạ tốc độ con trỏ để tăng độ chính xác.') AND image='/catalog/495-1.webp' AND gallery='/catalog/495-2.webp,/catalog/495-3.webp,/catalog/views/495-4.webp,/catalog/views/495-5.webp'
  THEN '## [4] Thân bo cong cho ngày làm việc dài
Signature M650 có phần hông lõm để ngón cái tựa vào khi kéo thả. Chọn đầu thu USB cho máy bàn hoặc Bluetooth để chừa cổng trên laptop.

## [3] 4000 DPI
Độ nhạy của Logitech Signature M650 là 4000 DPI. Khi chỉnh ảnh, giảm tốc độ con trỏ giúp chọn đúng mép vùng cần tách.

## [1] Khối lượng 101.4 g
Với trọng lượng 101.4 g, chuột kết nối qua Bluetooth, Đầu thu USB Receiver. Khi mang theo máy, kiểm tra kiểu kết nối giúp bạn chuẩn bị đúng phụ kiện.' ELSE description END,
  specs = CASE WHEN specs = 'Cảm biến: High Precision Optical;Độ nhạy: 4000 DPI;Kết nối: Bluetooth, Đầu thu USB Receiver;Số nút bấm: 4;Khối lượng: 101.4 g;Ứng dụng điều khiển: Logitech Options+;Loại pin: 1 viên pin AA;Tương thích: Windows;Thời gian: Dùng khoảng 24 tháng - Không;Tính năng đặc biệt: Silent;Sản xuất tại: Trung Quốc'
  THEN 'Cảm biến: High Precision Optical;Độ nhạy: 4000 DPI;Kết nối: Bluetooth, Đầu thu USB Receiver;Số nút bấm: 4;Khối lượng: 101.4 g;Ứng dụng điều khiển: Logitech Options+;Loại pin: 1 viên pin AA;Tương thích: Windows;Thời gian: Dùng khoảng 24 tháng - Không;Tính năng đặc biệt: Silent;Sản xuất tại: Trung Quốc' ELSE specs END
WHERE id = 495 AND sku = 'AK-495' AND name = 'Logitech Signature M650';

UPDATE products SET
  description = CASE WHEN description = ('Rapoo M590 hỗ trợ kết nối Bluetooth, Đầu thu USB Receiver và độ nhạy 4800 DPI. Khi làm việc với nhiều cửa sổ, bạn có thể chỉnh tốc độ con trỏ để giảm quãng đường di chuột trên bàn.

Độ nhạy cao giúp đi hết chiều ngang màn hình với ít chuyển động tay hơn. Khi chỉnh ảnh hoặc chọn các ô nhỏ trong bảng tính, bạn có thể hạ tốc độ con trỏ để tăng độ chính xác.') AND image='/catalog/496-1.webp' AND gallery='/catalog/496-2.webp,/catalog/496-3.webp,/catalog/views/496-4.webp,/catalog/views/496-5.webp'
  THEN '## [3] Đi hết màn hình với ít chuyển động
M590 có mức nhạy tối đa 4800 DPI cho người dùng bàn di nhỏ. Giảm tốc độ con trỏ khi chuyển từ duyệt nhiều cửa sổ sang chỉnh chi tiết hình vẽ.

## [4] 4800 DPI
Độ nhạy của Rapoo M590 là 4800 DPI. Khi chỉnh ảnh, giảm tốc độ con trỏ giúp chọn đúng mép vùng cần tách.

## [5] Khối lượng 195 g
Với trọng lượng 195 g, chuột kết nối qua Bluetooth, Đầu thu USB Receiver. Khi mang theo máy, kiểm tra kiểu kết nối giúp bạn chuẩn bị đúng phụ kiện.' ELSE description END,
  specs = CASE WHEN specs = 'Cảm biến: Quang học;Độ nhạy: 4800 DPI;Kết nối: Bluetooth, Đầu thu USB Receiver;Số nút bấm: 3;Khối lượng: 195 g;Switch: Switch (Silent/Low-Noise);Loại pin: 1 viên pin AA;Tương thích: ChromeOS, Windows, iOS, iPadOS, MacOS;Tính năng đặc biệt: Silent;Sản xuất tại: Trung Quốc'
  THEN 'Cảm biến: Quang học;Độ nhạy: 4800 DPI;Kết nối: Bluetooth, Đầu thu USB Receiver;Số nút bấm: 3;Khối lượng: 195 g;Switch: Switch (Silent/Low-Noise);Loại pin: 1 viên pin AA;Tương thích: ChromeOS, Windows, iOS, iPadOS, MacOS;Tính năng đặc biệt: Silent;Sản xuất tại: Trung Quốc' ELSE specs END
WHERE id = 496 AND sku = 'AK-496' AND name = 'Rapoo M590';

UPDATE products SET
  description = CASE WHEN description = ('Philips SPK7438 hỗ trợ kết nối Bluetooth, Đầu thu USB Receiver và độ nhạy 1600 DPI. Khi làm việc với nhiều cửa sổ, bạn có thể chỉnh tốc độ con trỏ để giảm quãng đường di chuột trên bàn.

Độ nhạy cao giúp đi hết chiều ngang màn hình với ít chuyển động tay hơn. Khi chỉnh ảnh hoặc chọn các ô nhỏ trong bảng tính, bạn có thể hạ tốc độ con trỏ để tăng độ chính xác.') AND image='/catalog/497-1.webp' AND gallery='/catalog/497-2.webp,/catalog/497-3.webp,/catalog/views/497-4.webp,/catalog/views/497-5.webp'
  THEN '## [5] Thân thấp cho ngăn phụ của túi máy
SPK7438 nặng khoảng 55 g theo công bố. Chuột dùng một viên AA nên bạn có thể dự phòng pin mà không cần mang thêm cáp sạc.

## [3] 1600 DPI
Độ nhạy của Philips SPK7438 là 1600 DPI. Khi chỉnh ảnh, giảm tốc độ con trỏ giúp chọn đúng mép vùng cần tách.

## [4] Khối lượng 55 ± 5 g
Với trọng lượng 55 ± 5 g, chuột kết nối qua Bluetooth, Đầu thu USB Receiver. Khi mang theo máy, kiểm tra kiểu kết nối giúp bạn chuẩn bị đúng phụ kiện.' ELSE description END,
  specs = CASE WHEN specs = 'Độ nhạy: 1600 DPI;Kết nối: Bluetooth, Đầu thu USB Receiver;Khối lượng: 55 ± 5g;Loại pin: 1 viên pin AA;Tương thích: Android, Linux, Windows;Loại chuột: Bluetooth, Không dây;Độ dài dây/Khoảng cách kết nối: 10 - 15 m;Sản xuất tại: Trung Quốc;Nguồn điện: Pin thay thế'
  THEN 'Độ nhạy: 1600 DPI;Kết nối: Bluetooth, Đầu thu USB Receiver;Khối lượng: 55 ± 5 g;Loại pin: 1 viên pin AA;Tương thích: Android, Linux, Windows;Loại chuột: Bluetooth, Không dây;Độ dài dây/Khoảng cách kết nối: 10 - 15 m;Sản xuất tại: Trung Quốc;Nguồn điện: Pin thay thế;Số nút: 4' ELSE specs END
WHERE id = 497 AND sku = 'AK-497' AND name = 'Philips SPK7438';

UPDATE products SET
  description = CASE WHEN description = ('Logitech MX Anywhere 3s hỗ trợ kết nối Bluetooth LE, Logi Bolt và độ nhạy 8000 DPI. Khi làm việc với nhiều cửa sổ, bạn có thể chỉnh tốc độ con trỏ để giảm quãng đường di chuột trên bàn.

Độ nhạy cao giúp đi hết chiều ngang màn hình với ít chuyển động tay hơn. Khi chỉnh ảnh hoặc chọn các ô nhỏ trong bảng tính, bạn có thể hạ tốc độ con trỏ để tăng độ chính xác.') AND image='/catalog/498-1.webp' AND gallery='/catalog/498-2.webp,/catalog/498-3.webp,/catalog/views/498-4.webp,/catalog/views/498-5.webp'
  THEN '## [2] Cảm biến cho nhiều mặt bàn
MX Anywhere 3S dùng Darkfield để theo dõi chuyển động trên nhiều bề mặt, kể cả kính đủ dày. Thiết kế gọn thích hợp với người đổi chỗ làm thường xuyên.

## [5] 8000 DPI
Độ nhạy của Logitech MX Anywhere 3s là 8000 DPI. Khi chỉnh ảnh, giảm tốc độ con trỏ giúp chọn đúng mép vùng cần tách.

## [4] Khối lượng 99 g
Với trọng lượng 99 g, chuột kết nối qua Bluetooth LE, Logi Bolt. Khi mang theo máy, kiểm tra kiểu kết nối giúp bạn chuẩn bị đúng phụ kiện.' ELSE description END,
  specs = CASE WHEN specs = 'Cảm biến: Darkfield (di chuyển trên mọi bề mặt);Độ nhạy: 8000 DPI;Kết nối: Bluetooth LE, Logi Bolt;Số nút bấm: 6;Khối lượng: 99 g;Ứng dụng điều khiển: Logitech Options+;Loại pin: Pin sạc;Tương thích: Android, ChromeOS, Linux, Windows, iPadOS;Cổng sạc: USB Type-C;Sản xuất tại: Trung Quốc'
  THEN 'Cảm biến: Darkfield (di chuyển trên mọi bề mặt);Độ nhạy: 8000 DPI;Kết nối: Bluetooth LE, Logi Bolt;Số nút bấm: 6;Khối lượng: 99 g;Ứng dụng điều khiển: Logitech Options+;Loại pin: Pin sạc;Tương thích: Android, ChromeOS, Linux, Windows, iPadOS;Cổng sạc: USB Type-C;Sản xuất tại: Trung Quốc;Tính năng đặc biệt: Mag-speed, 1000 dòng 1 giây, Silent' ELSE specs END
WHERE id = 498 AND sku = 'AK-498' AND name = 'Logitech MX Anywhere 3s';

UPDATE products SET
  description = CASE WHEN description = ('Logitech M240 hỗ trợ kết nối Bluetooth và độ nhạy 4000 DPI. Khi làm việc với nhiều cửa sổ, bạn có thể chỉnh tốc độ con trỏ để giảm quãng đường di chuột trên bàn.

Độ nhạy cao giúp đi hết chiều ngang màn hình với ít chuyển động tay hơn. Khi chỉnh ảnh hoặc chọn các ô nhỏ trong bảng tính, bạn có thể hạ tốc độ con trỏ để tăng độ chính xác.') AND image='/catalog/499-1.webp' AND gallery='/catalog/499-2.webp,/catalog/499-3.webp,/catalog/views/499-4.webp,/catalog/views/499-5.webp'
  THEN '## [4] Dùng Bluetooth không cần đầu thu
M240 ghép trực tiếp với laptop qua Bluetooth. Thiết kế ba nút phù hợp khi cần một con chuột đơn giản để trình chiếu trên máy ít cổng USB.

## [2] 4000 DPI
Độ nhạy của Logitech M240 là 4000 DPI. Khi chỉnh ảnh, giảm tốc độ con trỏ giúp chọn đúng mép vùng cần tách.

## [5] Khối lượng 73.8 g
Với trọng lượng 73.8 g (bao gồm hộp), chuột kết nối qua Bluetooth. Khi mang theo máy, kiểm tra kiểu kết nối giúp bạn chuẩn bị đúng phụ kiện.' ELSE description END,
  specs = CASE WHEN specs = 'Cảm biến: Advanced Optical;Độ nhạy: 4000 DPI;Kết nối: Bluetooth;Số nút bấm: 3;Khối lượng: 73.8 g (bao gồm hộp);Ứng dụng điều khiển: Logi Options+;Loại pin: 1 viên pin AA;Tương thích: Windows;Tính năng đặc biệt: Silent;Sản xuất tại: Trung Quốc'
  THEN 'Cảm biến: Advanced Optical;Độ nhạy: 4000 DPI;Kết nối: Bluetooth;Số nút bấm: 3;Khối lượng: 73.8 g (bao gồm hộp);Ứng dụng điều khiển: Logi Options+;Loại pin: 1 viên pin AA;Tương thích: Windows;Tính năng đặc biệt: Silent;Sản xuất tại: Trung Quốc' ELSE specs END
WHERE id = 499 AND sku = 'AK-499' AND name = 'Logitech M240';

UPDATE products SET
  description = CASE WHEN description = ('Rapoo B2W hỗ trợ kết nối Bluetooth, Đầu thu USB Receiver và độ nhạy 1200 - 2400 DPI. Khi làm việc với nhiều cửa sổ, bạn có thể chỉnh tốc độ con trỏ để giảm quãng đường di chuột trên bàn.

Độ nhạy cao giúp đi hết chiều ngang màn hình với ít chuyển động tay hơn. Khi chỉnh ảnh hoặc chọn các ô nhỏ trong bảng tính, bạn có thể hạ tốc độ con trỏ để tăng độ chính xác.') AND image='/catalog/500-1.webp' AND gallery='/catalog/500-2.webp,/catalog/500-3.webp,/catalog/views/500-4.webp,/catalog/views/500-5.webp'
  THEN '## [2] Đổi mức nhạy theo công việc
Rapoo B2W cho phép chuyển trong khoảng 1200–2400 DPI. Mức thấp thuận tiện khi chọn ô nhỏ, còn mức cao giúp đưa con trỏ qua màn hình rộng.

## [5] 1200 - 2400 DPI
Độ nhạy của Rapoo B2W là 1200 - 2400 DPI. Khi chỉnh ảnh, giảm tốc độ con trỏ giúp chọn đúng mép vùng cần tách.

## [4] Khối lượng 60 g
Với trọng lượng 60 g, chuột kết nối qua Bluetooth, Đầu thu USB Receiver. Khi mang theo máy, kiểm tra kiểu kết nối giúp bạn chuẩn bị đúng phụ kiện.' ELSE description END,
  specs = CASE WHEN specs = 'Độ nhạy: 1200 - 2400 DPI;Kết nối: Bluetooth, Đầu thu USB Receiver;Số nút bấm: 5;Khối lượng: 60 g;Loại pin: 1 viên pin AA;Tương thích: Windows 7/8/10/11, macOS 10.4 trở lên;Loại chuột: Bluetooth, Không dây;Độ dài dây/Khoảng cách kết nối: 10 m;Tính năng đặc biệt: Silent;Sản xuất tại: Trung Quốc'
  THEN 'Độ nhạy: 1200 - 2400 DPI;Kết nối: Bluetooth, Đầu thu USB Receiver;Số nút bấm: 5;Khối lượng: 60 g;Loại pin: 1 viên pin AA;Tương thích: Windows 7/8/10/11, macOS 10.4 trở lên;Loại chuột: Bluetooth, Không dây;Độ dài dây/Khoảng cách kết nối: 10 m;Tính năng đặc biệt: Silent;Sản xuất tại: Trung Quốc' ELSE specs END
WHERE id = 500 AND sku = 'AK-500' AND name = 'Rapoo B2W';

UPDATE products SET
  description = CASE WHEN description = ('Bàn phím mỏng có các phím tròn, phù hợp để gõ văn bản trên máy tính bảng hoặc laptop đặt trên giá đỡ. Ba phím chuyển kênh giúp đổi thiết bị mà không phải ghép nối lại.

Bố cục gọn không có cụm số riêng, dành nhiều diện tích hơn cho chuột và sổ tay.

Hãy căn phần phím chữ theo tâm màn hình và chừa khoảng trống bên tay dùng chuột. Nếu thường xuyên nhập số liệu, kiểm tra vị trí cụm phím số và các phím điều hướng trước khi chọn.') AND image='/catalog/335-1.webp' AND gallery='/catalog/335-2.webp,/catalog/335-3.webp,/catalog/views/335-4.webp,/catalog/views/335-5.webp'
  THEN '## [3] Đổi giữa ba thiết bị
Pebble Keys 2 K380s có ba kênh Bluetooth để chuyển từ laptop sang máy tính bảng hoặc điện thoại. Hàng phím tròn thấp giúp giữ thân bàn phím mỏng.

## [4] Ba kênh Bluetooth
Với Logitech Pebble Keys 2 K380s Rose, bạn có thể đặt ngón tay trên các phím tròn, thấp và dùng phím chuyển kênh để đổi thiết bị.

## [1] Kết nối tại bàn làm việc
Các lựa chọn kết nối trên Logitech Pebble Keys 2 K380s Rose gồm Bluetooth. Khi chuyển chỗ ngồi, hãy kiểm tra đúng thiết bị đang nhận phím trước khi gõ.' ELSE description END,
  specs = CASE WHEN specs = 'Kết nối: Bluetooth;Chuyển thiết bị: 3 kênh;Pin: 2 × AAA;Dạng phím: Tròn, thấp;Chất liệu: Nhựa;Màu: Hồng;Đèn báo: Pin và kênh Bluetooth;Kích thước/Layout: 1800 Compact (96%);Đèn LED: LED pin, 3 LED kênh Bluetooth;Model: Bàn Phím Bluetooth Logitech K380S;Loại kết nối: Không dây - Bluetooth Ghép cặp với nhiều thiết bị (lên tới 3 thiết bị);Phạm vi không dây: 10m;Loại bàn phím: TKL;Tuổi thọ pin: 36 tháng;Kết nối / Nguồn: Công tắc bật/tắt;Trọng lượng: 415 g'
  THEN 'Kết nối: Bluetooth;Chuyển thiết bị: 3 kênh;Pin: 2 × AAA;Dạng phím: Tròn, thấp;Chất liệu: Nhựa;Màu: Hồng;Đèn báo: Pin và kênh Bluetooth;Đèn LED: LED pin, 3 LED kênh Bluetooth;Model: Bàn Phím Bluetooth Logitech K380S;Loại kết nối: Không dây - Bluetooth Ghép cặp với nhiều thiết bị (lên tới 3 thiết bị);Phạm vi không dây: 10m;Loại bàn phím: TKL;Tuổi thọ pin: 36 tháng;Kết nối / Nguồn: Công tắc bật/tắt;Trọng lượng: 415 g' ELSE specs END
WHERE id = 335 AND sku = 'AK-335' AND name = 'Logitech Pebble Keys 2 K380s Rose';

UPDATE products SET
  description = CASE WHEN description = ('Bố cục TKL loại bỏ cụm số bên phải nhưng giữ hàng phím chức năng và phím điều hướng. Switch tactile tạo một điểm phản hồi rõ khi nhấn.

Dùng đầu thu LIGHTSPEED cho máy chơi game, Bluetooth cho thiết bị thứ hai hoặc cáp USB khi cần sạc.

Hãy căn phần phím chữ theo tâm màn hình và chừa khoảng trống bên tay dùng chuột. Nếu thường xuyên nhập số liệu, kiểm tra vị trí cụm phím số và các phím điều hướng trước khi chọn.') AND image='/catalog/336-1.webp' AND gallery='/catalog/336-2.webp,/catalog/336-3.webp,/catalog/views/336-4.webp,/catalog/views/336-5.webp'
  THEN '## [3] Thêm khoảng trống cho tay chuột
G Pro X TKL lược bỏ cụm phím số nhưng giữ nhóm điều hướng. Switch Tactile tạo một điểm phản hồi khi nhấn để bạn nhận biết thao tác bằng đầu ngón tay.

## [2] 87 phím
Với Logitech G Pro X TKL Lightspeed Tactile, bố cục 87 phím giúp bạn ước lượng phần bàn dành cho cụm điều hướng và khoảng di chuột bên phải.

## [5] Kết nối tại bàn làm việc
Các lựa chọn kết nối trên Logitech G Pro X TKL Lightspeed Tactile gồm LIGHTSPEED, Bluetooth, USB. Nếu máy nằm dưới bàn, hãy tính thêm khoảng dây đi vòng sau màn hình.' ELSE description END,
  specs = CASE WHEN specs = 'Bố cục: TKL;Số phím: 87;Switch: Tactile;Kết nối: LIGHTSPEED, Bluetooth, USB;Keycap: PBT double-shot;Đèn: RGB;Màu: Đen;Kích thước/Layout: TKL/Tenkeyless (80%);Số lượng phím: 87 phím;Phương thức kết nối: Wireless 2.4GHz, USB, Bluetooth;Chất liệu Keycap: PBT Double Shot;Chất liệu vỏ: Nhựa + Kim loại;Model: Logitech G Pro X TKL Light Speed;Kiểu dáng: Tenkeyless (TKL);Đèn led: RGB LIGHTSYNC;Thời lượng pin: Lên đến 50h;Phạm vị kết nối: Lên đến 10m'
  THEN 'Bố cục: TKL;Số phím: 87;Switch: Tactile;Kết nối: LIGHTSPEED, Bluetooth, USB;Keycap: PBT double-shot;Đèn: RGB;Màu: Đen;Kích thước/Layout: TKL/Tenkeyless (80%);Số lượng phím: 87 phím;Phương thức kết nối: Wireless 2.4GHz, USB, Bluetooth;Chất liệu Keycap: PBT Double Shot;Chất liệu vỏ: Nhựa + Kim loại;Model: Logitech G Pro X TKL Light Speed;Kiểu dáng: Tenkeyless (TKL);Đèn led: RGB LIGHTSYNC;Thời lượng pin: Lên đến 50h;Phạm vị kết nối: Lên đến 10m' ELSE specs END
WHERE id = 336 AND sku = 'AK-336' AND name = 'Logitech G Pro X TKL Lightspeed Tactile';

UPDATE products SET
  description = CASE WHEN description = ('ASUS ROG Azoth X M704 Storm có 82 phím và hỗ trợ kết nối Bluetooth 5.1, USB 2.0 (Type - C sang Type - A), USB Receiver (đầu thu USB). Hãy cân đối khoảng trống cho chuột với nhu cầu sử dụng cụm phím số khi bố trí góc làm việc.

Hãy căn phần phím chữ theo tâm màn hình và chừa khoảng trống bên tay dùng chuột. Nếu thường xuyên nhập số liệu, kiểm tra vị trí cụm phím số và các phím điều hướng trước khi chọn.') AND image='/catalog/501-1.webp' AND gallery='/catalog/501-2.webp,/catalog/501-3.webp,/catalog/views/501-4.webp,/catalog/views/501-5.webp'
  THEN '## [1] Giữ hàng phím chức năng trên khung 75%
ROG Azoth X đưa 82 phím vào bố cục rút gọn. Bạn vẫn dùng được hàng F và cụm mũi tên khi bàn chỉ còn ít chỗ cho bàn phím.

## [4] 82 phím
Với ASUS ROG Azoth X M704 Storm, bố cục 82 phím giúp bạn ước lượng phần bàn dành cho cụm điều hướng và khoảng di chuột bên phải.

## [5] Kết nối tại bàn làm việc
Các lựa chọn kết nối trên ASUS ROG Azoth X M704 Storm gồm Bluetooth 5.1, USB 2.0 (Type - C sang Type - A), USB Receiver (đầu thu USB). Nếu máy nằm dưới bàn, hãy tính thêm khoảng dây đi vòng sau màn hình.' ELSE description END,
  specs = CASE WHEN specs = 'Kiểu bàn phím: Cỡ 75%;Kết nối: Bluetooth 5.1, USB 2.0 (Type - C sang Type - A), USB Receiver (đầu thu USB);Số phím: 82;Loại switch: Storm Switch;Chất liệu keycaps: PBT;Tương thích: Windows 11, macOS 10.11 trở lên;Đèn LED: RGB;Cổng sạc: USB Type-C;Pin: Li-ion;Phần mềm hỗ trợ: Armoury Crate;Kích thước Khối lượng: Dài 32 cm - Rộng 13.62 cm - Cao 4 cm - Nặng 1.6 kg;Sản xuất tại: Trung Quốc;Các phím đặc biệt: Núm điều chỉnh 3 chiều;Thời gian sạc đầy: Khoảng 2 giờ;Thời gian sử dụng: Khoảng 200 giờ khi tắt đèn RGB và Khoảng 80–100 giờ khi bật RGB ở mức trung bình;Tính năng khác: Màn hình OLED hiển thị thông tin hệ thống hoặc tùy chỉnh'
  THEN 'Kiểu bàn phím: Cỡ 75%;Kết nối: Bluetooth 5.1, USB 2.0 (Type - C sang Type - A), USB Receiver (đầu thu USB);Số phím: 82;Loại switch: Storm Switch;Chất liệu keycaps: PBT;Tương thích: Windows 11, macOS 10.11 trở lên;Đèn LED: RGB;Cổng sạc: USB Type-C;Pin: Li-ion;Phần mềm hỗ trợ: Armoury Crate;Kích thước Khối lượng: Dài 32 cm - Rộng 13.62 cm - Cao 4 cm - Nặng 1.6 kg;Sản xuất tại: Trung Quốc;Các phím đặc biệt: Núm điều chỉnh 3 chiều;Thời gian sạc đầy: Khoảng 2 giờ;Thời gian sử dụng: Khoảng 200 giờ khi tắt đèn RGB và Khoảng 80–100 giờ khi bật RGB ở mức trung bình;Tính năng khác: Màn hình OLED hiển thị thông tin hệ thống hoặc tùy chỉnh' ELSE specs END
WHERE id = 501 AND sku = 'AK-501' AND name = 'ASUS ROG Azoth X M704 Storm';

UPDATE products SET
  description = CASE WHEN description = ('Logitech Signature Slim Solar K980 có 108 phím và hỗ trợ kết nối Bluetooth. Hãy cân đối khoảng trống cho chuột với nhu cầu sử dụng cụm phím số khi bố trí góc làm việc.

Hãy căn phần phím chữ theo tâm màn hình và chừa khoảng trống bên tay dùng chuột. Nếu thường xuyên nhập số liệu, kiểm tra vị trí cụm phím số và các phím điều hướng trước khi chọn.') AND image='/catalog/502-1.webp' AND gallery='/catalog/502-3.webp,/catalog/views/502-3.webp,/catalog/views/502-4.webp,/catalog/views/502-5.webp'
  THEN '## [2] Thu năng lượng từ ánh sáng trên bàn
Signature Slim Solar K980 có dải thu sáng phía trên hàng phím. Để vùng này tiếp xúc với ánh sáng phòng giúp duy trì nguồn cho bàn phím Bluetooth.

## [3] 108 phím
Với Logitech Signature Slim Solar K980, bố cục 108 phím giúp bạn ước lượng phần bàn dành cho cụm điều hướng và khoảng di chuột bên phải.

## [5] Kết nối tại bàn làm việc
Các lựa chọn kết nối trên Logitech Signature Slim Solar K980 gồm Bluetooth. Khi chuyển chỗ ngồi, hãy kiểm tra đúng thiết bị đang nhận phím trước khi gõ.' ELSE description END,
  specs = CASE WHEN specs = 'Kiểu bàn phím: Full size;Kết nối: Bluetooth;Số phím: 108;Chất liệu keycaps: 70% nhựa tái chế;Tương thích: Windows, iOS;Cổng sạc: Năng lượng mặt trời;Phần mềm hỗ trợ: Logi Options +;Kích thước Khối lượng: Dài 43 cm - Rộng 14.29 cm - Cao 02.02 cm - Nặng 700 g;Sản xuất tại: Trung Quốc;Thời gian sử dụng: 4 tháng (điều kiện tối hoàn toàn);Tính năng khác: Tự sạc bằng năng lượng mặt trời tái tạo và ánh sáng nhân tạo có sẵn'
  THEN 'Kiểu bàn phím: Full size;Kết nối: Bluetooth;Số phím: 108;Chất liệu keycaps: 70% nhựa tái chế;Tương thích: Windows, iOS;Cổng sạc: Năng lượng mặt trời;Phần mềm hỗ trợ: Logi Options +;Kích thước Khối lượng: Dài 43 cm - Rộng 14.29 cm - Cao 02.02 cm - Nặng 700 g;Sản xuất tại: Trung Quốc;Thời gian sử dụng: 4 tháng (điều kiện tối hoàn toàn);Tính năng khác: Tự sạc bằng năng lượng mặt trời tái tạo và ánh sáng nhân tạo có sẵn' ELSE specs END
WHERE id = 502 AND sku = 'AK-502' AND name = 'Logitech Signature Slim Solar K980';

UPDATE products SET
  description = CASE WHEN description = ('ASUS TUF Gaming K3 Gen II có 97 phím và hỗ trợ kết nối Dây cắm USB. Hãy cân đối khoảng trống cho chuột với nhu cầu sử dụng cụm phím số khi bố trí góc làm việc.

Hãy căn phần phím chữ theo tâm màn hình và chừa khoảng trống bên tay dùng chuột. Nếu thường xuyên nhập số liệu, kiểm tra vị trí cụm phím số và các phím điều hướng trước khi chọn.') AND image='/catalog/503-1.webp' AND gallery='/catalog/503-2.webp,/catalog/views/503-3.webp,/catalog/views/503-4.webp,/catalog/views/503-5.webp'
  THEN '## [2] Cụm số trên bàn phím 97 phím
TUF Gaming K3 Gen II rút bớt khoảng cách giữa các cụm phím để vẫn giữ bàn số. Red Switch có hành trình tuyến tính khi nhấn liên tiếp.

## [5] 97 phím
Với ASUS TUF Gaming K3 Gen II, bố cục 97 phím giúp bạn ước lượng phần bàn dành cho cụm điều hướng và khoảng di chuột bên phải.

## [3] Kết nối tại bàn làm việc
Các lựa chọn kết nối trên ASUS TUF Gaming K3 Gen II gồm Dây cắm USB. Nếu máy nằm dưới bàn, hãy tính thêm khoảng dây đi vòng sau màn hình.' ELSE description END,
  specs = CASE WHEN specs = 'Kết nối: Dây cắm USB;Số phím: 97;Loại switch: Red Switch;Chất liệu keycaps: ABS;Tương thích: Chrome OS, Windows;Đèn LED: RGB;Kích thước Khối lượng: Dài 38 cm - Rộng 15.3 cm - Cao 3.8 cm - Nặng 1008g;Sản xuất tại: Trung Quốc;Định dạng: 97 phím có cụm số'
  THEN 'Kết nối: Dây cắm USB;Số phím: 97;Loại switch: Red Switch;Chất liệu keycaps: ABS;Tương thích: Chrome OS, Windows;Đèn LED: RGB;Kích thước Khối lượng: Dài 38 cm - Rộng 15.3 cm - Cao 3.8 cm - Nặng 1008g;Sản xuất tại: Trung Quốc;Định dạng: 97 phím có cụm số;Kiểu bàn phím: Cơ' ELSE specs END
WHERE id = 503 AND sku = 'AK-503' AND name = 'ASUS TUF Gaming K3 Gen II';

UPDATE products SET
  description = CASE WHEN description = ('ASUS TUF Gaming K1 có 104 phím và hỗ trợ kết nối Dây cắm USB. Hãy cân đối khoảng trống cho chuột với nhu cầu sử dụng cụm phím số khi bố trí góc làm việc.

Hãy căn phần phím chữ theo tâm màn hình và chừa khoảng trống bên tay dùng chuột. Nếu thường xuyên nhập số liệu, kiểm tra vị trí cụm phím số và các phím điều hướng trước khi chọn.') AND image='/catalog/504-1.webp' AND gallery='/catalog/504-3.webp,/catalog/views/504-3.webp,/catalog/views/504-4.webp,/catalog/views/504-5.webp'
  THEN '## [3] Chỉnh âm lượng không cần rời trò chơi
Núm điều khiển trên TUF Gaming K1 giúp hạ nhanh tiếng game để nghe đồng đội. Bố cục đủ 104 phím giữ riêng vùng nhập số và điều hướng.

## [4] 104 phím
Với ASUS TUF Gaming K1, bố cục 104 phím giúp bạn ước lượng phần bàn dành cho cụm điều hướng và khoảng di chuột bên phải.

## [2] Kết nối tại bàn làm việc
Các lựa chọn kết nối trên ASUS TUF Gaming K1 gồm Dây cắm USB. Nếu máy nằm dưới bàn, hãy tính thêm khoảng dây đi vòng sau màn hình.' ELSE description END,
  specs = CASE WHEN specs = 'Kiểu bàn phím: Full size;Kết nối: Dây cắm USB;Số phím: 104;Tương thích: Windows;Đèn LED: RGB;Phần mềm hỗ trợ: Armoury Crate;Sản xuất tại: Trung Quốc;Khối lượng: 810 g;Điều chỉnh âm lượng: Núm xoay'
  THEN 'Kiểu bàn phím: Full size;Kết nối: Dây cắm USB;Số phím: 104;Tương thích: Windows;Đèn LED: RGB;Phần mềm hỗ trợ: Armoury Crate;Sản xuất tại: Trung Quốc;Khối lượng: 810 g;Điều chỉnh âm lượng: Núm xoay;Công nghệ phím: Màng cao su' ELSE specs END
WHERE id = 504 AND sku = 'AK-504' AND name = 'ASUS TUF Gaming K1';

UPDATE products SET
  description = CASE WHEN description = ('Akko FUN60 Pro SP có 61 phím và hỗ trợ kết nối Kết nối có dây qua cổng Type-C. Hãy cân đối khoảng trống cho chuột với nhu cầu sử dụng cụm phím số khi bố trí góc làm việc.

Hãy căn phần phím chữ theo tâm màn hình và chừa khoảng trống bên tay dùng chuột. Nếu thường xuyên nhập số liệu, kiểm tra vị trí cụm phím số và các phím điều hướng trước khi chọn.') AND image='/catalog/505-1.webp' AND gallery='/catalog/505-2.webp,/catalog/505-3.webp,/catalog/views/505-4.webp,/catalog/views/505-5.webp'
  THEN '## [3] Phím từ trong bố cục 60%
FUN60 Pro SP dùng switch Glare Magnetic trên khung 61 phím. Bàn phím rất gọn nhưng người hay dùng hàng F cần làm quen với tổ hợp phím phụ.

## [5] 61 phím
Với Akko FUN60 Pro SP, bố cục 61 phím giúp bạn ước lượng phần bàn dành cho cụm điều hướng và khoảng di chuột bên phải.

## [2] Kết nối tại bàn làm việc
Các lựa chọn kết nối trên Akko FUN60 Pro SP gồm Kết nối có dây qua cổng Type-C. Khi chuyển chỗ ngồi, hãy kiểm tra đúng thiết bị đang nhận phím trước khi gõ.' ELSE description END,
  specs = CASE WHEN specs = 'Kiểu bàn phím: Cỡ 60%;Kết nối: Kết nối có dây qua cổng Type-C;Số phím: 61;Loại switch: Glare Magnetic;Chất liệu keycaps: PBT;Tương thích: Linux, Windows;Đèn LED: RGB;Phần mềm hỗ trợ: MonsGeek Driver;Kích thước Khối lượng: Dài 29 cm - Rộng 10.2 cm - Cao 5.2 cm - Nặng 850 g;Sản xuất tại: Trung Quốc'
  THEN 'Kiểu bàn phím: Cỡ 60%;Kết nối: Kết nối có dây qua cổng Type-C;Số phím: 61;Loại switch: Glare Magnetic;Chất liệu keycaps: PBT;Tương thích: Linux, Windows;Đèn LED: RGB;Phần mềm hỗ trợ: MonsGeek Driver;Kích thước Khối lượng: Dài 29 cm - Rộng 10.2 cm - Cao 5.2 cm - Nặng 850 g;Sản xuất tại: Trung Quốc' ELSE specs END
WHERE id = 505 AND sku = 'AK-505' AND name = 'Akko FUN60 Pro SP';

UPDATE products SET
  description = CASE WHEN description = ('Razer BlackWidow V4 TKL HyperSpeed có 87 phím và hỗ trợ kết nối Bluetooth, Kết nối có dây qua cổng Type-C, USB Receiver (đầu thu USB). Hãy cân đối khoảng trống cho chuột với nhu cầu sử dụng cụm phím số khi bố trí góc làm việc.

Hãy căn phần phím chữ theo tâm màn hình và chừa khoảng trống bên tay dùng chuột. Nếu thường xuyên nhập số liệu, kiểm tra vị trí cụm phím số và các phím điều hướng trước khi chọn.') AND image='/catalog/506-1.webp' AND gallery='/catalog/506-2.webp,/catalog/views/506-3.webp,/catalog/views/506-4.webp,/catalog/views/506-5.webp'
  THEN '## [4] Chuyển từ góc game sang bàn làm việc
BlackWidow V4 TKL có thể dùng đầu thu HyperSpeed với PC và Bluetooth với máy khác. Thiết kế không bàn số dành khoảng rộng cho các cú rê chuột.

## [2] 87 phím
Với Razer BlackWidow V4 TKL HyperSpeed, bố cục 87 phím giúp bạn ước lượng phần bàn dành cho cụm điều hướng và khoảng di chuột bên phải.

## [5] Kết nối tại bàn làm việc
Các lựa chọn kết nối trên Razer BlackWidow V4 TKL HyperSpeed gồm Bluetooth, Kết nối có dây qua cổng Type-C, USB Receiver (đầu thu USB). Nếu máy nằm dưới bàn, hãy tính thêm khoảng dây đi vòng sau màn hình.' ELSE description END,
  specs = CASE WHEN specs = 'Kiểu bàn phím: Tenkeyless (Rút gọn);Kết nối: Bluetooth, Kết nối có dây qua cổng Type-C, USB Receiver (đầu thu USB);Số phím: 87;Loại switch: Razer Mechanical Switches Gen-3 (Tactile);Chất liệu keycaps: ABS Doubleshot;Tương thích: Linux, Windows;Đèn LED: Razer Chroma RGB;Cổng sạc: USB Type-C;Phần mềm hỗ trợ: Razer Synapse;Kích thước Khối lượng: Dài 36 cm - Rộng 15.36 cm - Cao 4.35 cm - Nặng 974.3 g;Sản xuất tại: Trung Quốc;Thời gian sạc đầy: 3 giờ;Thời gian sử dụng: Khoảng 60 ngày (Không bật đèn RGB)'
  THEN 'Kiểu bàn phím: Tenkeyless (Rút gọn);Kết nối: Bluetooth, Kết nối có dây qua cổng Type-C, USB Receiver (đầu thu USB);Số phím: 87;Loại switch: Razer Mechanical Switches Gen-3 (Tactile);Chất liệu keycaps: ABS Doubleshot;Tương thích: Linux, Windows;Đèn LED: Razer Chroma RGB;Cổng sạc: USB Type-C;Phần mềm hỗ trợ: Razer Synapse;Kích thước Khối lượng: Dài 36 cm - Rộng 15.36 cm - Cao 4.35 cm - Nặng 974.3 g;Sản xuất tại: Trung Quốc;Thời gian sạc đầy: 3 giờ;Thời gian sử dụng: Khoảng 60 ngày (Không bật đèn RGB)' ELSE specs END
WHERE id = 506 AND sku = 'AK-506' AND name = 'Razer BlackWidow V4 TKL HyperSpeed';

UPDATE products SET
  description = CASE WHEN description = ('Pin dự phòng dài 10,5 cm với hai chuẩn cổng ra cho điện thoại và phụ kiện. Cổng USB-C hỗ trợ công suất tối đa 33 W trên thiết bị tương thích.

Dung lượng cấp ra ở 5 V khác dung lượng của lõi pin do quá trình chuyển đổi điện áp.

Dung lượng ghi trên pin được đo tại điện áp của lõi pin. Khi sạc điện thoại qua USB, quá trình chuyển đổi điện áp tiêu hao một phần năng lượng. Số lần sạc còn thay đổi theo mức sử dụng điện thoại trong lúc cắm dây.') AND image='/catalog/337-1.webp' AND gallery='/catalog/337-2.webp,/catalog/337-3.webp,/catalog/views/337-4.webp,/catalog/views/337-5.webp'
  THEN '## [3] Một pin cho hai thế hệ dây sạc
Pocket Edition Pro có cả đầu ra USB-A và USB-C. Bạn có thể tiếp tục dùng dây cũ cho phụ kiện và dùng USB-C cho điện thoại hỗ trợ sạc nhanh.

## [4] Công suất 33 W
Đầu ra có dây của Xiaomi 33W Power Bank Pocket Edition Pro 10000mAh đạt tới 33 W. Máy nhận và cáp quyết định mức công suất thực tế ở từng giai đoạn sạc.

## [5] 10000 mAh trong thân pin
Mức 10000 mAh là điện lượng danh định của lõi pin. Khi đổi sang điện áp cấp cho thiết bị, một phần năng lượng hao hụt qua mạch chuyển đổi.' ELSE description END,
  specs = CASE WHEN specs = 'Dung lượng: 10000 mAh;Công suất: 33 W;Đầu vào: USB-C;Đầu ra: USB-A và USB-C;Loại pin: Li-ion;Dung lượng định mức: 5600 mAh ở 5 V/3 A;Kích thước: 105 × 55,8 × 25,5 mm;Model: PB1030ZM;Số cổng ra: 2;Sạc nhanh: Có'
  THEN 'Dung lượng: 10000 mAh;Công suất: 33 W;Đầu vào: USB-C;Đầu ra: USB-A và USB-C;Loại pin: Li-ion;Dung lượng định mức: 5600 mAh ở 5 V/3 A;Kích thước: 105 × 55,8 × 25,5 mm;Model: PB1030ZM;Số cổng ra: 2;Sạc nhanh: Có;Điện lượng danh định: 10 Ah' ELSE specs END
WHERE id = 337 AND sku = 'AK-337' AND name = 'Xiaomi 33W Power Bank Pocket Edition Pro 10000mAh';

UPDATE products SET
  description = CASE WHEN description = ('Mặt sạc không dây giúp bạn đặt điện thoại lên pin khi ngồi tại bàn. Khi cần mang theo trong túi, kết nối có dây hỗ trợ Power Delivery tối đa 18 W.

Căn giữa cuộn sạc của điện thoại với mặt pin. Ốp lưng dày có thể làm giảm hiệu quả sạc không dây.

Dung lượng ghi trên pin được đo tại điện áp của lõi pin. Khi sạc điện thoại qua USB, quá trình chuyển đổi điện áp tiêu hao một phần năng lượng. Số lần sạc còn thay đổi theo mức sử dụng điện thoại trong lúc cắm dây.') AND image='/catalog/338-1.webp' AND gallery='/catalog/338-2.webp,/catalog/views/338-3.webp,/catalog/views/338-4.webp,/catalog/views/338-5.webp'
  THEN '## [4] Đặt điện thoại lên mặt sạc
Cube X II có bề mặt sạc Qi công suất tối đa 10 W. Nếu chỉ có ít thời gian nghỉ, nối dây với thiết bị hỗ trợ Power Delivery để dùng mức 18 W.

## [2] Công suất 18 W
Đầu ra có dây của MIPOW Cube X 10000 PD 18W II đạt tới 18 W. Máy nhận và cáp quyết định mức công suất thực tế ở từng giai đoạn sạc.

## [3] Pin 10000 mAh và sạc Qi
Khi dùng mặt sạc không dây của Cube X, hãy căn vùng nhận điện ở lưng điện thoại vào giữa đế. Độ lệch và độ dày ốp có thể ảnh hưởng tốc độ nạp.' ELSE description END,
  specs = CASE WHEN specs = 'Dung lượng: 10000 mAh;Sạc có dây: 18 W;Sạc không dây: 10 W;Giao thức: Power Delivery;Chất liệu: ABS và PC;Model: SPX01W-T;Phiên bản: II;Màu sắc: Đen;Cổng sạc: USB-C;Chuẩn sạc không dây: Qi'
  THEN 'Dung lượng: 10000 mAh;Sạc có dây: 18 W;Sạc không dây: 10 W;Giao thức: Power Delivery;Chất liệu: ABS và PC;Model: SPX01W-T;Phiên bản: II;Cổng sạc: USB-C;Chuẩn sạc không dây: Qi;Điện lượng danh định: 10 Ah;Màu minh họa: Đỏ, trắng, đen' ELSE specs END
WHERE id = 338 AND sku = 'AK-338' AND name = 'MIPOW Cube X 10000 PD 18W II';

UPDATE products SET
  description = CASE WHEN description = ('Anker MagGo 2 Pro A110R 10000mAh 45W mang theo nguồn điện dự phòng 10000 mAh cho những ngày di chuyển dài. Cổng USB-C hỗ trợ sạc với công suất công bố 45W. Công suất thực tế còn phụ thuộc vào dây cáp và thiết bị nhận.

Dung lượng ghi trên pin được đo tại điện áp của lõi pin. Khi sạc điện thoại qua USB, quá trình chuyển đổi điện áp tiêu hao một phần năng lượng. Số lần sạc còn thay đổi theo mức sử dụng điện thoại trong lúc cắm dây.') AND image='/catalog/507-1.webp' AND gallery='/catalog/507-2.webp,/catalog/views/507-3.webp,/catalog/views/507-4.webp,/catalog/views/507-5.webp'
  THEN '## [1] Vừa sạc vừa dựng điện thoại
MagGo 2 Pro A110R có chân đỡ để đặt điện thoại trên bàn khi xem video. Mặt sạc từ tính giữ máy tương thích ở vị trí dễ nhìn trong lúc nạp pin.

## [2] Công suất 45 W
Đầu ra có dây của Anker MagGo 2 Pro A110R 10000mAh 45W đạt tới 45 W. Máy nhận và cáp quyết định mức công suất thực tế ở từng giai đoạn sạc.

## [5] Nạp lại bằng bộ sạc PD
Dung lượng 10000 mAh của A110R cần khoảng 3–4 giờ để nạp đầy theo điều kiện tham khảo với củ sạc PD 30 W. Thời gian sẽ thay đổi nếu dùng bộ sạc công suất thấp hơn.' ELSE description END,
  specs = CASE WHEN specs = 'Công suất: 45W;Cổng: USB-C;Dung lượng pin: 10000 mAh;Thời gian sạc đầy pin: 3 - 4 giờ (dùng Adapter PD 30W);Nguồn ra: Sạc không dây: 25W Max, Type C: 5V - 3A, 9V - 3A, 15V - 3A, 20V - 2.25A (Max 45W);Nguồn vào: Type C: 5V - 3A, 9V - 3A, 12V - 3A, 15V - 3A, 20V - 2.25A (Max 45W);Kích thước: Dài 10.4 cm x Rộng 7.1 cm x Cao 1.8 cm;Khối lượng: 220g;Sản xuất tại: Trung Quốc'
  THEN 'Công suất: 45 W;Cổng: USB-C;Dung lượng pin: 10000 mAh;Thời gian sạc đầy pin: 3 - 4 giờ (dùng Adapter PD 30W);Nguồn ra: Sạc không dây: 25W Max, Type C: 5V - 3A, 9V - 3A, 15V - 3A, 20V - 2.25A (Max 45W);Nguồn vào: Type C: 5V - 3A, 9V - 3A, 12V - 3A, 15V - 3A, 20V - 2.25A (Max 45W);Kích thước: Dài 10.4 cm x Rộng 7.1 cm x Cao 1.8 cm;Khối lượng: 220 g;Sản xuất tại: Trung Quốc;Điện lượng danh định: 10 Ah' ELSE specs END
WHERE id = 507 AND sku = 'AK-507' AND name = 'Anker MagGo 2 Pro A110R 10000mAh 45W';

UPDATE products SET
  description = CASE WHEN description = ('Ugreen PB610 10000mAh 45W mang theo nguồn điện dự phòng 10000 mAh cho những ngày di chuyển dài. Cổng USB-C hỗ trợ sạc với công suất công bố 45W. Công suất thực tế còn phụ thuộc vào dây cáp và thiết bị nhận.

Dung lượng ghi trên pin được đo tại điện áp của lõi pin. Khi sạc điện thoại qua USB, quá trình chuyển đổi điện áp tiêu hao một phần năng lượng. Số lần sạc còn thay đổi theo mức sử dụng điện thoại trong lúc cắm dây.') AND image='/catalog/508-1.webp' AND gallery='/catalog/508-2.webp,/catalog/views/508-3.webp,/catalog/views/508-4.webp,/catalog/views/508-5.webp'
  THEN '## [4] Dây sạc đi cùng thân pin
PB610 có dây tích hợp tạo thành quai nhỏ trên đỉnh. Với thiết bị dùng đúng đầu cắm, bạn có thể sạc ngay mà không phải tìm dây trong balô.

## [1] Công suất 45 W
Đầu ra có dây của Ugreen PB610 10000mAh 45W đạt tới 45 W. Máy nhận và cáp quyết định mức công suất thực tế ở từng giai đoạn sạc.

## [3] 10000 mAh trong thân pin
Mức 10000 mAh là điện lượng danh định của lõi pin. Hiệu suất công bố là 60%, nên cần dự trù tổn hao chuyển đổi khi tính số lần nạp.' ELSE description END,
  specs = CASE WHEN specs = 'Công suất: 45W;Cổng: USB-C;Dung lượng pin: 10000 mAh;Hiệu suất sạc: 60%;Lõi pin: Li-Ion;Công nghệ/Tiện ích: Chứng nhận CE, Màn hình TFT hiển thị, Power Delivery, Quick Charge 3.0;Thời gian sạc đầy pin: Khoảng 3 - 4 giờ;Nguồn vào: Type C: 5V - 3A, 12V - 2.91A, 15V - 2.33A (Max 35W);Kích thước: Dài 10.9 cm - Rộng 5.58 cm - Dày 2.55 cm;Khối lượng: 250g;Sản xuất tại: Trung Quốc'
  THEN 'Công suất: 45 W;Cổng: USB-C;Dung lượng pin: 10000 mAh;Hiệu suất sạc: 60%;Lõi pin: Li-Ion;Công nghệ/Tiện ích: Chứng nhận CE, Màn hình TFT hiển thị, Power Delivery, Quick Charge 3.0;Thời gian sạc đầy pin: Khoảng 3 - 4 giờ;Nguồn vào: Type C: 5V - 3A, 12V - 2.91A, 15V - 2.33A (Max 35W);Kích thước: Dài 10.9 cm - Rộng 5.58 cm - Dày 2.55 cm;Khối lượng: 250 g;Sản xuất tại: Trung Quốc;Điện lượng danh định: 10 Ah' ELSE specs END
WHERE id = 508 AND sku = 'AK-508' AND name = 'Ugreen PB610 10000mAh 45W';

UPDATE products SET
  description = CASE WHEN description = ('Xmobile TFT PY015 10000mAh 20W mang theo nguồn điện dự phòng 10000 mAh cho những ngày di chuyển dài. Cổng USB-C hỗ trợ sạc với công suất công bố 20W. Công suất thực tế còn phụ thuộc vào dây cáp và thiết bị nhận.

Dung lượng ghi trên pin được đo tại điện áp của lõi pin. Khi sạc điện thoại qua USB, quá trình chuyển đổi điện áp tiêu hao một phần năng lượng. Số lần sạc còn thay đổi theo mức sử dụng điện thoại trong lúc cắm dây.') AND image='/catalog/509-1.webp' AND gallery='/catalog/509-2.webp,/catalog/views/509-3.webp,/catalog/views/509-4.webp,/catalog/views/509-5.webp'
  THEN '## [2] Theo dõi mức pin trên màn hình TFT
PY015 hiển thị trạng thái ngay trên thân để bạn ước lượng lượng điện còn lại. Mặt sạc từ tính giúp giữ pin sát lưng điện thoại tương thích.

## [4] Công suất 20 W
Đầu ra có dây của Xmobile TFT PY015 10000mAh 20W đạt tới 20 W. Máy nhận và cáp quyết định mức công suất thực tế ở từng giai đoạn sạc.

## [5] 10000 mAh trong thân pin
Mức 10000 mAh là điện lượng danh định của lõi pin. Hiệu suất công bố là 65 - 70%, nên cần dự trù tổn hao chuyển đổi khi tính số lần nạp.' ELSE description END,
  specs = CASE WHEN specs = 'Công suất: 20W;Cổng: USB-C;Dung lượng pin: 10000 mAh;Hiệu suất sạc: 65 - 70%;Lõi pin: Li-Polymer;Công nghệ/Tiện ích: Power Delivery;Thời gian sạc đầy pin: Sạc khoảng 3 - 4 tiếng;Nguồn ra: Type-C output: 5V⎓3A 9V⎓2.22A 12V⎓1.67A (PD20W), Wireless charging output: 5W/7.5W/10W/15W;Kích thước: Dày 1.6 cm - Rộng 6.75 cm - Dài 10.35 cm;Sản xuất tại: Trung Quốc'
  THEN 'Công suất: 20 W;Cổng: USB-C;Dung lượng pin: 10000 mAh;Hiệu suất sạc: 65 - 70%;Lõi pin: Li-Polymer;Công nghệ/Tiện ích: Power Delivery;Thời gian sạc đầy pin: Sạc khoảng 3 - 4 tiếng;Nguồn ra: Type-C output: 5V⎓3A 9V⎓2.22A 12V⎓1.67A (PD20W), Wireless charging output: 5W/7.5W/10W/15W;Kích thước: Dày 1.6 cm - Rộng 6.75 cm - Dài 10.35 cm;Sản xuất tại: Trung Quốc;Điện lượng danh định: 10 Ah' ELSE specs END
WHERE id = 509 AND sku = 'AK-509' AND name = 'Xmobile TFT PY015 10000mAh 20W';

UPDATE products SET
  description = CASE WHEN description = ('Baseus Qpow 3 Ultra 20000mAh 45W mang theo nguồn điện dự phòng 20000 mAh cho những ngày di chuyển dài. Cổng USB-C hỗ trợ sạc với công suất công bố 45W. Công suất thực tế còn phụ thuộc vào dây cáp và thiết bị nhận.

Dung lượng ghi trên pin được đo tại điện áp của lõi pin. Khi sạc điện thoại qua USB, quá trình chuyển đổi điện áp tiêu hao một phần năng lượng. Số lần sạc còn thay đổi theo mức sử dụng điện thoại trong lúc cắm dây.') AND image='/catalog/510-1.webp' AND gallery='/catalog/510-2.webp,/catalog/views/510-3.webp,/catalog/views/510-4.webp,/catalog/views/510-5.webp'
  THEN '## [4] Dung lượng lớn cho ngày đi xa
Qpow 3 Ultra mang theo 20000 mAh cùng dây sạc tích hợp. Thiết kế này hữu ích khi vừa dùng bản đồ trên điện thoại vừa phải di chuyển giữa các điểm dừng.

## [3] Công suất 45 W
Đầu ra có dây của Baseus Qpow 3 Ultra 20000mAh 45W đạt tới 45 W. Máy nhận và cáp quyết định mức công suất thực tế ở từng giai đoạn sạc.

## [5] 20000 mAh trong thân pin
Mức 20000 mAh là điện lượng danh định của lõi pin. Hiệu suất công bố là 60%, nên cần dự trù tổn hao chuyển đổi khi tính số lần nạp.' ELSE description END,
  specs = CASE WHEN specs = 'Công suất: 45W;Cổng: USB-C;Dung lượng pin: 20000 mAh;Hiệu suất sạc: 60%;Lõi pin: Li-Ion;Thời gian sạc đầy pin: 5 giờ (dùng Adapter 3A);Kích thước: Dày 3 cm - Rộng 6.8 cm - Dài 12.2 cm;Khối lượng: 350g;Sản xuất tại: Trung Quốc'
  THEN 'Công suất: 45 W;Cổng: USB-C;Dung lượng pin: 20000 mAh;Hiệu suất sạc: 60%;Lõi pin: Li-Ion;Thời gian sạc đầy pin: 5 giờ (dùng Adapter 3A);Kích thước: Dày 3 cm - Rộng 6.8 cm - Dài 12.2 cm;Khối lượng: 350 g;Sản xuất tại: Trung Quốc;Điện lượng danh định: 20 Ah' ELSE specs END
WHERE id = 510 AND sku = 'AK-510' AND name = 'Baseus Qpow 3 Ultra 20000mAh 45W';

UPDATE products SET
  description = CASE WHEN description = ('Ugreen PB727 10000mAh 55W mang theo nguồn điện dự phòng 10000 mAh cho những ngày di chuyển dài. Cổng USB-C hỗ trợ sạc với công suất công bố 55W. Công suất thực tế còn phụ thuộc vào dây cáp và thiết bị nhận.

Dung lượng ghi trên pin được đo tại điện áp của lõi pin. Khi sạc điện thoại qua USB, quá trình chuyển đổi điện áp tiêu hao một phần năng lượng. Số lần sạc còn thay đổi theo mức sử dụng điện thoại trong lúc cắm dây.') AND image='/catalog/511-1.webp' AND gallery='/catalog/511-2.webp,/catalog/views/511-3.webp,/catalog/views/511-4.webp,/catalog/views/511-5.webp'
  THEN '## [3] Cắm sạc và xem trạng thái cùng lúc
PB727 bố trí màn hình ở phần đầu thân pin, dễ quan sát khi dây đang nối. Mức tối đa 55 W còn phụ thuộc giao thức mà thiết bị nhận hỗ trợ.

## [1] Công suất 55 W
Đầu ra có dây của Ugreen PB727 10000mAh 55W đạt tới 55 W. Máy nhận và cáp quyết định mức công suất thực tế ở từng giai đoạn sạc.

## [5] 10000 mAh trong thân pin
Mức 10000 mAh là điện lượng danh định của lõi pin. Hiệu suất công bố là 56%, nên cần dự trù tổn hao chuyển đổi khi tính số lần nạp.' ELSE description END,
  specs = CASE WHEN specs = 'Công suất: 55W;Cổng: USB-C;Dung lượng pin: 10000 mAh;Hiệu suất sạc: 56%;Lõi pin: Li-Ion;Thời gian sạc đầy pin: Khoảng 2 giờ (dùng Adapter 45W);Nguồn vào: Type C: 5V - 3A, 9V - 3A, 12V - 2.92A, 15V - 2.33A (Max 35W);Kích thước: Dày 3.35 cm - Rộng 5.05 cm - Dài 9.03 cm;Khối lượng: 325g;Sản xuất tại: Trung Quốc'
  THEN 'Công suất: 55 W;Cổng: USB-C;Dung lượng pin: 10000 mAh;Hiệu suất sạc: 56%;Lõi pin: Li-Ion;Thời gian sạc đầy pin: Khoảng 2 giờ (dùng Adapter 45W);Nguồn vào: Type C: 5V - 3A, 9V - 3A, 12V - 2.92A, 15V - 2.33A (Max 35W);Kích thước: Dày 3.35 cm - Rộng 5.05 cm - Dài 9.03 cm;Khối lượng: 325 g;Sản xuất tại: Trung Quốc;Điện lượng danh định: 10 Ah' ELSE specs END
WHERE id = 511 AND sku = 'AK-511' AND name = 'Ugreen PB727 10000mAh 55W';

UPDATE products SET
  description = CASE WHEN description = ('Anker Zolo A1695 25000mAh 165W mang theo nguồn điện dự phòng 25000 mAh cho những ngày di chuyển dài. Cổng USB-C hỗ trợ sạc với công suất công bố 165W. Công suất thực tế còn phụ thuộc vào dây cáp và thiết bị nhận.

Dung lượng ghi trên pin được đo tại điện áp của lõi pin. Khi sạc điện thoại qua USB, quá trình chuyển đổi điện áp tiêu hao một phần năng lượng. Số lần sạc còn thay đổi theo mức sử dụng điện thoại trong lúc cắm dây.') AND image='/catalog/512-1.webp' AND gallery='/catalog/512-2.webp,/catalog/512-3.webp,/catalog/views/512-4.webp,/catalog/views/512-5.webp'
  THEN '## [4] Phân bổ công suất cho cả bộ thiết bị
Anker Zolo A1695 có tổng công suất tới 165 W. Khi sạc laptop cùng điện thoại, hãy đối chiếu giới hạn từng cổng vì tổng công suất được chia cho các thiết bị.

## [3] Công suất 165 W
Đầu ra có dây của Anker Zolo A1695 25000mAh 165W đạt tới 165 W. Máy nhận và cáp quyết định mức công suất thực tế ở từng giai đoạn sạc.

## [5] 25000 mAh trong thân pin
Mức 25000 mAh là điện lượng danh định của lõi pin. Hiệu suất công bố là 60%, nên cần dự trù tổn hao chuyển đổi khi tính số lần nạp.' ELSE description END,
  specs = CASE WHEN specs = 'Công suất: 165W;Cổng: USB-C;Dung lượng pin: 25000 mAh;Hiệu suất sạc: 60%;Lõi pin: Li-Ion;Thời gian sạc đầy pin: 3 giờ (dùng Adapter 65W);Nguồn vào: Type C: 5V - 3A, 9V - 2.22A, 12V - 1.5A, 15V - 3A, 20V - 5A (Max 100W);Kích thước: Dày 4.9 cm - Rộng 5.4 cm - Dài 15.7 cm;Khối lượng: 555g;Sản xuất tại: Trung Quốc'
  THEN 'Công suất: 165 W;Cổng: USB-C;Dung lượng pin: 25000 mAh;Hiệu suất sạc: 60%;Lõi pin: Li-Ion;Thời gian sạc đầy pin: 3 giờ (dùng Adapter 65W);Nguồn vào: Type C: 5V - 3A, 9V - 2.22A, 12V - 1.5A, 15V - 3A, 20V - 5A (Max 100W);Kích thước: Dày 4.9 cm - Rộng 5.4 cm - Dài 15.7 cm;Khối lượng: 555 g;Sản xuất tại: Trung Quốc;Điện lượng danh định: 25 Ah' ELSE specs END
WHERE id = 512 AND sku = 'AK-512' AND name = 'Anker Zolo A1695 25000mAh 165W';

UPDATE products SET
  description = CASE WHEN description = ('Cảm biến APS-C kết hợp lấy nét theo chủ thể, phù hợp chụp chân dung và quay video cá nhân. Màn hình xoay lật cho phép tự kiểm tra khung hình khi đứng trước máy.

Phiên bản này chỉ có thân máy. Bạn cần chọn thêm ống kính ngàm RF hoặc RF-S phù hợp với góc chụp.

Khi chụp chân dung, hãy thử tăng khoảng cách với hậu cảnh để chủ thể nổi bật hơn. Với ảnh phong cảnh, kiểm tra cả bốn góc khung hình trước khi bấm máy để loại bỏ các chi tiết gây phân tâm.') AND image='/catalog/339-1.webp' AND gallery='/catalog/339-2.webp,/catalog/views/339-3.webp,/catalog/views/339-4.webp,/catalog/views/339-5.webp'
  THEN '## [1] Tự chọn ống kính đầu tiên
EOS R50 bản Body dành cho người muốn chọn riêng ống kính RF hoặc RF-S. Cảm biến APS-C 24,2 MP cùng lấy nét Dual Pixel CMOS AF II phù hợp khi chụp chủ thể di chuyển.

## [3] 24,2 MP cho ảnh tĩnh
Cảm biến CMOS APS-C ghi ảnh ở độ phân giải 24,2 MP. Khi cần xuất cả bản ngang lẫn bản dọc, hãy chừa khoảng trống hai bên chủ thể để cắt lại.

## [5] Quay phim 4K 30 fps
Canon EOS R50 Body có màn hình LCD xoay lật 3 inch để xem bố cục và kiểm tra lại cảnh vừa ghi. Chế độ 4K 30 fps là mốc để chọn độ phân giải cho dự án dựng.' ELSE description END,
  specs = CASE WHEN specs = 'Cảm biến: CMOS APS-C;Độ phân giải: 24,2 MP;Ngàm: Canon RF;Video: 4K 30 fps;Chụp liên tiếp: Tối đa 15 fps điện tử;Lấy nét: Dual Pixel CMOS AF II;Màn hình: LCD xoay lật 3 inch;Màu: Đen;Kết nối: Wi-Fi và Bluetooth'
  THEN 'Cảm biến: CMOS APS-C;Độ phân giải: 24,2 MP;Ngàm: Canon RF;Video: 4K 30 fps;Chụp liên tiếp: Tối đa 15 fps điện tử;Lấy nét: Dual Pixel CMOS AF II;Màn hình: LCD xoay lật 3 inch;Màu: Đen;Kết nối: Wi-Fi và Bluetooth;Bộ xử lý hình ảnh: DIGIC X;Ống kính đi kèm: Không kèm;Thẻ nhớ: SD, SDHC, SDXC UHS-I' ELSE specs END
WHERE id = 339 AND sku = 'AK-339' AND name = 'Canon EOS R50 Body';

UPDATE products SET
  description = CASE WHEN description = ('Ống kính zoom điện đi kèm cho phép chuyển từ góc rộng khi tự quay sang khung hình hẹp khi giới thiệu đồ vật. Màn hình mở sang bên giúp quan sát bố cục khi gắn micro.

Ngàm Sony E cho phép đổi sang ống kính chân dung hoặc góc rộng hơn khi nhu cầu quay thay đổi.

Khi chụp chân dung, hãy thử tăng khoảng cách với hậu cảnh để chủ thể nổi bật hơn. Với ảnh phong cảnh, kiểm tra cả bốn góc khung hình trước khi bấm máy để loại bỏ các chi tiết gây phân tâm.') AND image='/catalog/340-1.webp' AND gallery='/catalog/340-2.webp,/catalog/views/340-3.webp,/catalog/views/340-4.webp,/catalog/views/340-5.webp'
  THEN '## [2] Tự căn khung khi quay một mình
ZV-E10 có màn hình lật sang bên để kiểm tra bố cục từ phía trước. Ống kính 16–50 mm OSS II đi kèm cho phép đổi từ cảnh rộng sang cận cảnh sản phẩm.

## [4] 24,2 MP cho ảnh tĩnh
Cảm biến Exmor CMOS APS-C ghi ảnh ở độ phân giải 24,2 MP. Khi cần xuất cả bản ngang lẫn bản dọc, hãy chừa khoảng trống hai bên chủ thể để cắt lại.

## [1] Quay phim 4K 30 fps
Sony ZV-E10 + E PZ 16–50mm OSS II có màn hình LCD xoay lật 3 inch để xem bố cục và kiểm tra lại cảnh vừa ghi. Chế độ 4K 30 fps là mốc để chọn độ phân giải cho dự án dựng.' ELSE description END,
  specs = CASE WHEN specs = 'Cảm biến: Exmor CMOS APS-C;Độ phân giải: 24,2 MP;Ngàm: Sony E;Ống kính: 16–50 mm;Khẩu độ: f/3.5–5.6;Video: 4K 30 fps;Màn hình: LCD xoay lật 3 inch;Màu: Đen;Khối lượng: 343 g gồm pin và thẻ nhớ;Dải ISO ảnh tĩnh: 100–32000;Kết nối: Wi-Fi, Bluetooth'
  THEN 'Cảm biến: Exmor CMOS APS-C;Độ phân giải: 24,2 MP;Ngàm: Sony E;Ống kính: 16–50 mm;Khẩu độ: f/3.5–5.6;Video: 4K 30 fps;Màn hình: LCD xoay lật 3 inch;Màu: Đen;Khối lượng: 343 g gồm pin và thẻ nhớ;Dải ISO ảnh tĩnh: 100–32000;Kết nối: Wi-Fi, Bluetooth;Chống rung ống kính: Optical SteadyShot;Kính ngắm: Không có;Pin: NP-FW50' ELSE specs END
WHERE id = 340 AND sku = 'AK-340' AND name = 'Sony ZV-E10 + E PZ 16–50mm OSS II';

UPDATE products SET
  description = CASE WHEN description = ('Canon PowerShot SX740 HS kết hợp cảm biến CMOS 1/2,3 inch với độ phân giải 20,3 MP. Tiêu cự tương đương 24–960 mm là cơ sở để bạn ước lượng góc nhìn khi chụp đường phố, chân dung hoặc phong cảnh.

Khi chụp chân dung, hãy thử tăng khoảng cách với hậu cảnh để chủ thể nổi bật hơn. Với ảnh phong cảnh, kiểm tra cả bốn góc khung hình trước khi bấm máy để loại bỏ các chi tiết gây phân tâm.') AND image='/catalog/513-1.webp' AND gallery='/catalog/513-2.webp,/catalog/views/513-3.webp,/catalog/views/513-4.webp,/catalog/views/513-5.webp'
  THEN '## [2] Zoom quang từ phố tới đỉnh tháp
SX740 HS có dải tiêu cự tương đương 24–960 mm. Từ cùng vị trí, bạn có thể ghi cả tòa nhà rồi lấy chi tiết kiến trúc trên mái bằng zoom quang 40×.

## [3] 20,3 MP cho ảnh tĩnh
Cảm biến CMOS 1/2,3 inch ghi ảnh ở độ phân giải 20,3 MP. Khi cần xuất cả bản ngang lẫn bản dọc, hãy chừa khoảng trống hai bên chủ thể để cắt lại.

## [5] Quay phim 4K
Canon PowerShot SX740 HS có màn hình LCD 3 inch lật 180° để xem bố cục và kiểm tra lại cảnh vừa ghi. Chế độ 4K là mốc để chọn độ phân giải cho dự án dựng.' ELSE description END,
  specs = CASE WHEN specs = 'Cảm biến: CMOS 1/2,3 inch;Độ phân giải: 20,3 MP;Tiêu cự tương đương: 24–960 mm;Khẩu độ: f/3.3–6.9;Video: 4K;Loại ống kính: Zoom quang 40×;Dòng máy: PowerShot;Màn hình: LCD 3 inch lật 180°;Kết nối: Wi-Fi, Bluetooth;Khối lượng: Khoảng 299 g'
  THEN 'Cảm biến: CMOS 1/2,3 inch;Độ phân giải: 20,3 MP;Tiêu cự tương đương: 24–960 mm;Khẩu độ: f/3.3–6.9;Video: 4K;Loại ống kính: Zoom quang 40×;Dòng máy: PowerShot;Màn hình: LCD 3 inch lật 180°;Kết nối: Wi-Fi, Bluetooth;Khối lượng: Khoảng 299 g;Bộ xử lý hình ảnh: DIGIC 8' ELSE specs END
WHERE id = 513 AND sku = 'AK-513' AND name = 'Canon PowerShot SX740 HS';

UPDATE products SET
  description = CASE WHEN description = ('OM System Tough TG-7 kết hợp cảm biến CMOS 1/2,3 inch với độ phân giải 12 MP. Tiêu cự tương đương 25–100 mm là cơ sở để bạn ước lượng góc nhìn khi chụp đường phố, chân dung hoặc phong cảnh.

Khi chụp chân dung, hãy thử tăng khoảng cách với hậu cảnh để chủ thể nổi bật hơn. Với ảnh phong cảnh, kiểm tra cả bốn góc khung hình trước khi bấm máy để loại bỏ các chi tiết gây phân tâm.') AND image='/catalog/514-1.webp' AND gallery='/catalog/514-3.webp,/catalog/views/514-3.webp,/catalog/views/514-4.webp,/catalog/views/514-5.webp'
  THEN '## [4] Chụp bên hồ và ghi lại vị trí
Tough TG-7 có thân chống nước và định vị GPS. Người đi thực địa có thể xem lại vị trí chụp của từng tấm ảnh sau hành trình qua nhiều địa điểm.

## [3] 12 MP cho ảnh tĩnh
Cảm biến CMOS 1/2,3 inch ghi ảnh ở độ phân giải 12 MP. Khi cần xuất cả bản ngang lẫn bản dọc, hãy chừa khoảng trống hai bên chủ thể để cắt lại.

## [5] Quay phim 4K
OM System Tough TG-7 có màn hình LCD 3 inch để xem bố cục và kiểm tra lại cảnh vừa ghi. Chế độ 4K là mốc để chọn độ phân giải cho dự án dựng.' ELSE description END,
  specs = CASE WHEN specs = 'Cảm biến: CMOS 1/2,3 inch;Độ phân giải: 12 MP;Tiêu cự tương đương: 25–100 mm;Khẩu độ: f/2–4.9;Video: 4K;Loại ống kính: Zoom quang 4×;Dòng máy: Tough;Màn hình: LCD 3 inch;Chống nước: 15 m;Định vị: GPS'
  THEN 'Cảm biến: CMOS 1/2,3 inch;Độ phân giải: 12 MP;Tiêu cự tương đương: 25–100 mm;Khẩu độ: f/2–4.9;Video: 4K;Loại ống kính: Zoom quang 4×;Dòng máy: Tough;Màn hình: LCD 3 inch;Chống nước: 15 m;Định vị: GPS' ELSE specs END
WHERE id = 514 AND sku = 'AK-514' AND name = 'OM System Tough TG-7';

UPDATE products SET
  description = CASE WHEN description = ('Ricoh GR IV kết hợp cảm biến CMOS APS-C với độ phân giải 25,74 MP. Tiêu cự tương đương 28 mm là cơ sở để bạn ước lượng góc nhìn khi chụp đường phố, chân dung hoặc phong cảnh.

Khi chụp chân dung, hãy thử tăng khoảng cách với hậu cảnh để chủ thể nổi bật hơn. Với ảnh phong cảnh, kiểm tra cả bốn góc khung hình trước khi bấm máy để loại bỏ các chi tiết gây phân tâm.') AND image='/catalog/515-1.webp' AND gallery='/catalog/515-2.webp,/catalog/515-3.webp,/catalog/views/515-4.webp,/catalog/views/515-5.webp'
  THEN '## [2] Một góc nhìn cố định cho ảnh phố
GR IV dùng ống kính tương đương 28 mm trên cảm biến APS-C. Việc giữ nguyên tiêu cự giúp bạn quen với phạm vi khung hình trước cả khi đưa máy lên.

## [5] 25,74 MP cho ảnh tĩnh
Cảm biến CMOS APS-C ghi ảnh ở độ phân giải 25,74 MP. Khi cần xuất cả bản ngang lẫn bản dọc, hãy chừa khoảng trống hai bên chủ thể để cắt lại.

## [1] Quay phim Full HD
Ricoh GR IV có màn hình LCD cảm ứng 3 inch để xem bố cục và kiểm tra lại cảnh vừa ghi. Chế độ Full HD là mốc để chọn độ phân giải cho dự án dựng.' ELSE description END,
  specs = CASE WHEN specs = 'Cảm biến: CMOS APS-C;Độ phân giải: 25,74 MP;Tiêu cự tương đương: 28 mm;Khẩu độ: f/2.8;Video: Full HD;Loại ống kính: Tiêu cự cố định;Dòng máy: GR;Màn hình: LCD cảm ứng 3 inch;Tiêu cự thực: 18,3 mm;Bộ nhớ trong: Khoảng 53 GB'
  THEN 'Cảm biến: CMOS APS-C;Độ phân giải: 25,74 MP;Tiêu cự tương đương: 28 mm;Khẩu độ: f/2.8;Video: Full HD;Loại ống kính: Tiêu cự cố định;Dòng máy: GR;Màn hình: LCD cảm ứng 3 inch;Tiêu cự thực: 18,3 mm;Bộ nhớ trong: Khoảng 53 GB' ELSE specs END
WHERE id = 515 AND sku = 'AK-515' AND name = 'Ricoh GR IV';

UPDATE products SET
  description = CASE WHEN description = ('Canon PowerShot G7 X Mark III kết hợp cảm biến CMOS 1 inch với độ phân giải 20,1 MP. Tiêu cự tương đương 24–100 mm là cơ sở để bạn ước lượng góc nhìn khi chụp đường phố, chân dung hoặc phong cảnh.

Khi chụp chân dung, hãy thử tăng khoảng cách với hậu cảnh để chủ thể nổi bật hơn. Với ảnh phong cảnh, kiểm tra cả bốn góc khung hình trước khi bấm máy để loại bỏ các chi tiết gây phân tâm.') AND image='/catalog/516-1.webp' AND gallery='/catalog/516-2.webp,/catalog/516-3.webp,/catalog/views/516-4.webp,/catalog/views/516-5.webp'
  THEN '## [3] Ống kính sáng cho cảnh trong nhà
G7 X Mark III mở tới f/1.8 ở đầu góc rộng để thu thêm ánh sáng. Xoay sang tiêu cự tương đương 100 mm khi muốn lấy chân dung gần hơn.

## [1] 20,1 MP cho ảnh tĩnh
Cảm biến CMOS 1 inch ghi ảnh ở độ phân giải 20,1 MP. Khi cần xuất cả bản ngang lẫn bản dọc, hãy chừa khoảng trống hai bên chủ thể để cắt lại.

## [5] Quay phim 4K
Canon PowerShot G7 X Mark III có màn hình LCD cảm ứng 3 inch để xem bố cục và kiểm tra lại cảnh vừa ghi. Chế độ 4K là mốc để chọn độ phân giải cho dự án dựng.' ELSE description END,
  specs = CASE WHEN specs = 'Cảm biến: CMOS 1 inch;Độ phân giải: 20,1 MP;Tiêu cự tương đương: 24–100 mm;Khẩu độ: f/1.8–2.8;Video: 4K;Loại ống kính: Zoom quang 4,2×;Dòng máy: PowerShot;Màn hình: LCD cảm ứng 3 inch;Kết nối: Wi-Fi, Bluetooth;Khối lượng: Khoảng 304 g'
  THEN 'Cảm biến: CMOS 1 inch;Độ phân giải: 20,1 MP;Tiêu cự tương đương: 24–100 mm;Khẩu độ: f/1.8–2.8;Video: 4K;Loại ống kính: Zoom quang 4,2×;Dòng máy: PowerShot;Màn hình: LCD cảm ứng 3 inch;Kết nối: Wi-Fi, Bluetooth;Khối lượng: Khoảng 304 g;Bộ xử lý hình ảnh: DIGIC 8' ELSE specs END
WHERE id = 516 AND sku = 'AK-516' AND name = 'Canon PowerShot G7 X Mark III';

UPDATE products SET
  description = CASE WHEN description = ('Sony Cyber-shot RX100 VII kết hợp cảm biến Exmor RS 1 inch với độ phân giải 20,1 MP. Tiêu cự tương đương 24–200 mm là cơ sở để bạn ước lượng góc nhìn khi chụp đường phố, chân dung hoặc phong cảnh.

Khi chụp chân dung, hãy thử tăng khoảng cách với hậu cảnh để chủ thể nổi bật hơn. Với ảnh phong cảnh, kiểm tra cả bốn góc khung hình trước khi bấm máy để loại bỏ các chi tiết gây phân tâm.') AND image='/catalog/517-1.webp' AND gallery='/catalog/517-3.webp,/catalog/views/517-3.webp,/catalog/views/517-4.webp,/catalog/views/517-5.webp'
  THEN '## [2] Kính ngắm bật lên khi trời nắng
RX100 VII có kính ngắm điện tử để căn hình khi màn hình sau bị lóa. Dải 24–200 mm cho phép theo dõi chủ thể từ gần tới xa mà không thay ống.

## [3] 20,1 MP cho ảnh tĩnh
Cảm biến Exmor RS 1 inch ghi ảnh ở độ phân giải 20,1 MP. Khi cần xuất cả bản ngang lẫn bản dọc, hãy chừa khoảng trống hai bên chủ thể để cắt lại.

## [4] Quay phim 4K
Sony Cyber-shot RX100 VII có màn hình LCD 3 inch để xem bố cục và kiểm tra lại cảnh vừa ghi. Chế độ 4K là mốc để chọn độ phân giải cho dự án dựng.' ELSE description END,
  specs = CASE WHEN specs = 'Cảm biến: Exmor RS 1 inch;Độ phân giải: 20,1 MP;Tiêu cự tương đương: 24–200 mm;Khẩu độ: f/2.8–4.5;Video: 4K;Loại ống kính: Zoom quang 8,3×;Dòng máy: RX100;Màn hình: LCD 3 inch;Kính ngắm: OLED;Khối lượng: Khoảng 302 g'
  THEN 'Cảm biến: Exmor RS 1 inch;Độ phân giải: 20,1 MP;Tiêu cự tương đương: 24–200 mm;Khẩu độ: f/2.8–4.5;Video: 4K;Loại ống kính: Zoom quang 8,3×;Dòng máy: RX100;Màn hình: LCD 3 inch;Kính ngắm: OLED;Khối lượng: Khoảng 302 g;Lấy nét: 357 điểm theo pha, 425 điểm tương phản' ELSE specs END
WHERE id = 517 AND sku = 'AK-517' AND name = 'Sony Cyber-shot RX100 VII';

UPDATE products SET
  description = CASE WHEN description = ('Fujifilm X half White kết hợp cảm biến CMOS 1 inch với độ phân giải 17,74 MP. Tiêu cự tương đương 32 mm là cơ sở để bạn ước lượng góc nhìn khi chụp đường phố, chân dung hoặc phong cảnh.

Khi chụp chân dung, hãy thử tăng khoảng cách với hậu cảnh để chủ thể nổi bật hơn. Với ảnh phong cảnh, kiểm tra cả bốn góc khung hình trước khi bấm máy để loại bỏ các chi tiết gây phân tâm.') AND image='/catalog/518-1.webp' AND gallery='/catalog/518-2.webp,/catalog/518-3.webp,/catalog/views/518-4.webp,/catalog/views/518-5.webp'
  THEN '## [2] Bố cục dọc ngay khi cầm ngang
X half dùng cảm biến theo chiều dọc và kính ngắm quang học. Góc nhìn tương đương 32 mm hợp với ảnh đời thường có cả con người và bối cảnh.

## [5] 17,74 MP cho ảnh tĩnh
Cảm biến CMOS 1 inch ghi ảnh ở độ phân giải 17,74 MP. Khi cần xuất cả bản ngang lẫn bản dọc, hãy chừa khoảng trống hai bên chủ thể để cắt lại.

## [4] Quay phim 1440 × 1080
Fujifilm X half White có màn hình LCD 2,4 inch để xem bố cục và kiểm tra lại cảnh vừa ghi. Chế độ 1440 × 1080 là mốc để chọn độ phân giải cho dự án dựng.' ELSE description END,
  specs = CASE WHEN specs = 'Cảm biến: CMOS 1 inch;Độ phân giải: 17,74 MP;Tiêu cự tương đương: 32 mm;Khẩu độ: f/2.8;Video: 1440 × 1080;Loại ống kính: Tiêu cự cố định;Dòng máy: X half;Màn hình: LCD 2,4 inch;Kính ngắm: Quang học;Khối lượng: Khoảng 240 g'
  THEN 'Cảm biến: CMOS 1 inch;Độ phân giải: 17,74 MP;Tiêu cự tương đương: 32 mm;Khẩu độ: f/2.8;Video: 1440 × 1080;Loại ống kính: Tiêu cự cố định;Dòng máy: X half;Màn hình: LCD 2,4 inch;Kính ngắm: Quang học;Khối lượng: Khoảng 240 g' ELSE specs END
WHERE id = 518 AND sku = 'AK-518' AND name = 'Fujifilm X half White';

UPDATE products SET
  description = CASE WHEN description = ('Chế độ 4K tốc độ cao cho phép làm chậm các pha chuyển động khi dựng phim. Góc nhìn rộng giữ cả người và cảnh trong khung khi đặt máy gần chủ thể.

Gói Adventure phù hợp với chuyến đi dài nhờ có thêm pin và phụ kiện cầm tay. Kiểm tra nắp cổng và ngăn pin trước khi quay dưới nước.

Tốc độ khung hình cao hữu ích cho các đoạn cần phát chậm. Hãy quay thử một đoạn ngắn để kiểm tra góc nhìn, độ ổn định và âm thanh trước khi bắt đầu một cảnh quay dài.') AND image='/catalog/341-1.webp' AND gallery='/catalog/341-2.webp,/catalog/341-3.webp,/catalog/views/341-4.webp,/catalog/views/341-5.webp'
  THEN '## [3] Góc rộng để kể lại hành trình
Action 4 có trường nhìn tối đa 155° để giữ cả đường đi và một phần phương tiện trong khung. Chế độ 4K 120 fps cho phép phát chậm đoạn chuyển hướng.

## [4] 4K 120 fps
DJI Osmo Action 4 Adventure Combo dùng cảm biến CMOS 1/1,3 inch. Khi quay ở chế độ 4K 120 fps, hãy kiểm tra tốc độ ghi của thẻ và dung lượng trống trước cảnh dài.

## [5] RockSteady 3.0
Hệ thống RockSteady 3.0 giúp hạn chế thay đổi khung hình do chuyển động của người cầm. Xem lại góc nhìn sau khi bật ổn định vì máy có thể cắt bớt phần rìa ảnh.' ELSE description END,
  specs = CASE WHEN specs = 'Cảm biến: CMOS 1/1,3 inch;Video: 4K 120 fps;Góc nhìn: 155°;Độ sâu không vỏ: 18 m;Khối lượng: 145 g;Màu video: D-Log M 10 bit;Gói: Adventure Combo;Trọng lượng: 145g không có vỏ chống nước;Khối lượng thân: 145 g'
  THEN 'Cảm biến: CMOS 1/1,3 inch;Video: 4K 120 fps;Góc nhìn: 155°;Độ sâu không vỏ: 18 m;Khối lượng: 145 g;Màu video: D-Log M 10 bit;Gói: Adventure Combo;Khối lượng thân: 145 g;Pin: 1770 mAh;Chống rung: RockSteady 3.0;Lưu trữ mở rộng: microSD' ELSE specs END
WHERE id = 341 AND sku = 'AK-341' AND name = 'DJI Osmo Action 4 Adventure Combo';

UPDATE products SET
  description = CASE WHEN description = ('Hai màn hình OLED hỗ trợ căn khung từ phía trước hoặc phía sau. Bộ nhớ tích hợp cho phép ghi hình ngay cả khi bạn quên mang theo thẻ nhớ.

Khi quay liên tục ở độ phân giải cao, nên chuẩn bị thêm thẻ microSD tương thích để có đủ không gian lưu trữ.

Tốc độ khung hình cao hữu ích cho các đoạn cần phát chậm. Hãy quay thử một đoạn ngắn để kiểm tra góc nhìn, độ ổn định và âm thanh trước khi bắt đầu một cảnh quay dài.') AND image='/catalog/342-1.webp' AND gallery='/catalog/342-2.webp,/catalog/views/342-3.webp,/catalog/views/342-4.webp,/catalog/views/342-5.webp'
  THEN '## [3] Ghi hình khi chưa lắp thẻ
Action 5 Pro có khoảng 47 GB bộ nhớ trong khả dụng. Bạn vẫn có thể quay những cảnh đầu tiên nếu thẻ nhớ đang nằm trong đầu đọc ở nhà.

## [2] 4K 120 fps
DJI Osmo Action 5 Pro Standard Combo dùng cảm biến CMOS 1/1,3 inch. Khi quay ở chế độ 4K 120 fps, hãy kiểm tra tốc độ ghi của thẻ và dung lượng trống trước cảnh dài.

## [5] Chống rung và hai màn hình
RockSteady giúp ổn định đường nét khi di chuyển. Hai màn hình OLED trên Action 5 Pro cho phép kiểm tra phần khung còn lại từ cả phía trước và sau máy.' ELSE description END,
  specs = CASE WHEN specs = 'Cảm biến: CMOS 1/1,3 inch;Ảnh: 40 MP;Video: 4K 120 fps;Lưu trữ khả dụng tích hợp: 47 GB;Pin: 1950 mAh;Màn hình: OLED hai mặt;Gói: Standard Combo;Kháng nước không vỏ: 20 m;Khối lượng thân: 146 g'
  THEN 'Cảm biến: CMOS 1/1,3 inch;Ảnh: 40 MP;Video: 4K 120 fps;Lưu trữ khả dụng tích hợp: 47 GB;Pin: 1950 mAh;Màn hình: OLED hai mặt;Gói: Standard Combo;Kháng nước không vỏ: 20 m;Khối lượng thân: 146 g;Chống rung: RockSteady 3.0;Lưu trữ mở rộng: microSD' ELSE specs END
WHERE id = 342 AND sku = 'AK-342' AND name = 'DJI Osmo Action 5 Pro Standard Combo';

UPDATE products SET
  description = CASE WHEN description = ('DJI Osmo Pocket 3 Creator Combo sử dụng cảm biến CMOS 1 inch để ghi video 4K 120 fps quay chậm. Hệ thống Gimbal 3 trục giúp kiểm soát rung khi quay trong lúc di chuyển, phù hợp cho các đoạn phim du lịch và nhật ký cá nhân.

Tốc độ khung hình cao hữu ích cho các đoạn cần phát chậm. Hãy quay thử một đoạn ngắn để kiểm tra góc nhìn, độ ổn định và âm thanh trước khi bắt đầu một cảnh quay dài.') AND image='/catalog/519-1.webp' AND gallery='/catalog/519-2.webp,/catalog/519-3.webp,/catalog/views/519-4.webp,/catalog/views/519-5.webp'
  THEN '## [4] Chuyển động mượt khi vừa đi vừa nói
Gimbal ba trục trên Pocket 3 tự điều chỉnh hướng camera khi tay di chuyển. Cảm biến một inch hỗ trợ ghi lại gương mặt trong bối cảnh ánh sáng thay đổi.

## [2] 4K 120 fps quay chậm
DJI Osmo Pocket 3 Creator Combo dùng cảm biến CMOS 1 inch. Khi quay ở chế độ 4K 120 fps quay chậm, hãy kiểm tra tốc độ ghi của thẻ và dung lượng trống trước cảnh dài.

## [5] Gimbal 3 trục
Hệ thống Gimbal 3 trục giúp hạn chế thay đổi khung hình do chuyển động của người cầm. Cần chừa không gian để các trục xoay tự do khi đổi hướng.' ELSE description END,
  specs = CASE WHEN specs = 'Cảm biến: CMOS 1 inch;Video: 4K 120 fps quay chậm;Ổn định hình ảnh: Gimbal 3 trục;Kiểu máy: Cầm tay;Gói sản phẩm: Creator Combo;Lưu trữ mở rộng: microSD;Cổng kết nối: USB-C;Trọng lượng: 179g;Khối lượng thân: 179 g'
  THEN 'Cảm biến: CMOS 1 inch;Video: 4K 120 fps quay chậm;Ổn định hình ảnh: Gimbal 3 trục;Kiểu máy: Cầm tay;Gói sản phẩm: Creator Combo;Lưu trữ mở rộng: microSD;Cổng kết nối: USB-C;Khối lượng thân: 179 g;Màn hình: OLED xoay 2 inch;Khẩu độ: f/2.0;Tiêu cự tương đương: 20 mm' ELSE specs END
WHERE id = 519 AND sku = 'AK-519' AND name = 'DJI Osmo Pocket 3 Creator Combo';

UPDATE products SET
  description = CASE WHEN description = ('DJI Osmo Action 3 Adventure Combo sử dụng cảm biến CMOS 1/1,7 inch để ghi video 4K 120 fps. Hệ thống RockSteady giúp kiểm soát rung khi quay trong lúc di chuyển, phù hợp cho các đoạn phim du lịch và nhật ký cá nhân.

Tốc độ khung hình cao hữu ích cho các đoạn cần phát chậm. Hãy quay thử một đoạn ngắn để kiểm tra góc nhìn, độ ổn định và âm thanh trước khi bắt đầu một cảnh quay dài.') AND image='/catalog/520-1.webp' AND gallery='/catalog/520-2.webp,/catalog/views/520-3.webp,/catalog/views/520-4.webp,/catalog/views/520-5.webp'
  THEN '## [4] Giữ khung hình ổn định bằng RockSteady
Action 3 có màn hình ở cả hai mặt để kiểm tra bố cục khi máy quay về phía người dùng. RockSteady giúp giảm rung trong đoạn quay hành động.

## [3] 4K 120 fps
DJI Osmo Action 3 Adventure Combo dùng cảm biến CMOS 1/1,7 inch. Khi quay ở chế độ 4K 120 fps, hãy kiểm tra tốc độ ghi của thẻ và dung lượng trống trước cảnh dài.

## [5] RockSteady
Hệ thống RockSteady giúp hạn chế thay đổi khung hình do chuyển động của người cầm. Xem lại góc nhìn sau khi bật ổn định vì máy có thể cắt bớt phần rìa ảnh.' ELSE description END,
  specs = CASE WHEN specs = 'Cảm biến: CMOS 1/1,7 inch;Video: 4K 120 fps;Ổn định hình ảnh: RockSteady;Kiểu máy: Camera hành động;Gói sản phẩm: Adventure Combo;Lưu trữ mở rộng: microSD;Cổng kết nối: USB-C;Khối lượng: 145g;Khẩu độ: f/2.8;Góc nhìn: 155°;Chống nước: 16m (không case bảo vệ)'
  THEN 'Cảm biến: CMOS 1/1,7 inch;Video: 4K 120 fps;Ổn định hình ảnh: RockSteady;Kiểu máy: Camera hành động;Gói sản phẩm: Adventure Combo;Lưu trữ mở rộng: microSD;Cổng kết nối: USB-C;Khối lượng: 145 g;Khẩu độ: f/2.8;Góc nhìn: 155°;Chống nước: 16m (không case bảo vệ)' ELSE specs END
WHERE id = 520 AND sku = 'AK-520' AND name = 'DJI Osmo Action 3 Adventure Combo';

UPDATE products SET
  description = CASE WHEN description = ('DJI Osmo 360 Standard Combo sử dụng cảm biến Hai cảm biến toàn cảnh để ghi video 8K 50 fps toàn cảnh. Hệ thống HorizonSteady giúp kiểm soát rung khi quay trong lúc di chuyển, phù hợp cho các đoạn phim du lịch và nhật ký cá nhân.

Tốc độ khung hình cao hữu ích cho các đoạn cần phát chậm. Hãy quay thử một đoạn ngắn để kiểm tra góc nhìn, độ ổn định và âm thanh trước khi bắt đầu một cảnh quay dài.') AND image='/catalog/521-1.webp' AND gallery='/catalog/521-2.webp,/catalog/views/521-3.webp,/catalog/views/521-4.webp,/catalog/views/521-5.webp'
  THEN '## [4] Chọn góc nhìn sau buổi quay
Osmo 360 dùng hai cảm biến để ghi lại không gian quanh máy. Từ tệp toàn cảnh 8K, bạn có thể chọn lại hướng nhìn khi dựng bản ngang hoặc dọc.

## [5] 8K 50 fps toàn cảnh
DJI Osmo 360 Standard Combo dùng cảm biến Hai cảm biến toàn cảnh. Khi quay ở chế độ 8K 50 fps toàn cảnh, hãy kiểm tra tốc độ ghi của thẻ và dung lượng trống trước cảnh dài.

## [1] HorizonSteady
Hệ thống HorizonSteady giúp hạn chế thay đổi khung hình do chuyển động của người cầm. Xem lại góc nhìn sau khi bật ổn định vì máy có thể cắt bớt phần rìa ảnh.' ELSE description END,
  specs = CASE WHEN specs = 'Cảm biến: Hai cảm biến toàn cảnh;Video: 8K 50 fps toàn cảnh;Ổn định hình ảnh: HorizonSteady;Kiểu máy: Camera 360°;Gói sản phẩm: Standard Combo;Lưu trữ mở rộng: microSD;Cổng kết nối: USB-C;Bộ nhớ khả dụng: 105 GB;Khối lượng: 183 g'
  THEN 'Cảm biến: Hai cảm biến toàn cảnh;Video: 8K 50 fps toàn cảnh;Ổn định hình ảnh: HorizonSteady;Kiểu máy: Camera 360°;Gói sản phẩm: Standard Combo;Lưu trữ mở rộng: microSD;Cổng kết nối: USB-C;Bộ nhớ khả dụng: 105 GB;Khối lượng: 183 g;Pin: 1950 mAh;Kháng nước: 10 m' ELSE specs END
WHERE id = 521 AND sku = 'AK-521' AND name = 'DJI Osmo 360 Standard Combo';

UPDATE products SET
  description = CASE WHEN description = ('DJI Osmo Nano 64GB sử dụng cảm biến CMOS 1/1,3 inch để ghi video 4K 60 fps. Hệ thống RockSteady giúp kiểm soát rung khi quay trong lúc di chuyển, phù hợp cho các đoạn phim du lịch và nhật ký cá nhân.

Tốc độ khung hình cao hữu ích cho các đoạn cần phát chậm. Hãy quay thử một đoạn ngắn để kiểm tra góc nhìn, độ ổn định và âm thanh trước khi bắt đầu một cảnh quay dài.') AND image='/catalog/522-1.webp' AND gallery='/catalog/522-3.webp,/catalog/views/522-3.webp,/catalog/views/522-4.webp,/catalog/views/522-5.webp'
  THEN '## [4] Quay từ góc nhìn người đeo
Osmo Nano 64 GB có mô-đun camera nhỏ có thể tách ra để đeo. Khi quay thao tác thủ công, cả hai tay vẫn tự do để thực hiện từng bước.

## [3] 4K 60 fps
DJI Osmo Nano 64GB dùng cảm biến CMOS 1/1,3 inch. Khi quay ở chế độ 4K 60 fps, hãy kiểm tra tốc độ ghi của thẻ và dung lượng trống trước cảnh dài.

## [5] RockSteady cho góc quay đeo người
Khi gắn Nano lên áo, mỗi bước chân đều có thể làm khung hình rung. Quay thử vài giây giúp kiểm tra độ nghiêng của ngàm và mức ổn định trước khi bắt đầu.' ELSE description END,
  specs = CASE WHEN specs = 'Cảm biến: CMOS 1/1,3 inch;Video: 4K 60 fps;Ổn định hình ảnh: RockSteady;Kiểu máy: Camera đeo người;Gói sản phẩm: Standard Combo 64 GB;Lưu trữ mở rộng: microSD qua dock;Cổng kết nối: USB-C;Khẩu độ tối đa: f/2.8;Bộ nhớ trong: 64 GB;Trọng lượng: 52 g'
  THEN 'Cảm biến: CMOS 1/1,3 inch;Video: 4K 60 fps;Ổn định hình ảnh: RockSteady;Kiểu máy: Camera đeo người;Gói sản phẩm: Standard Combo 64 GB;Lưu trữ mở rộng: microSD qua dock;Cổng kết nối: USB-C;Khẩu độ tối đa: f/2.8;Bộ nhớ trong: 64 GB;Trọng lượng: 52 g' ELSE specs END
WHERE id = 522 AND sku = 'AK-522' AND name = 'DJI Osmo Nano 64GB';

UPDATE products SET
  description = CASE WHEN description = ('DJI Osmo Action 6 Standard Combo sử dụng cảm biến CMOS 1/1,1 inch để ghi video 4K 120 fps. Hệ thống RockSteady giúp kiểm soát rung khi quay trong lúc di chuyển, phù hợp cho các đoạn phim du lịch và nhật ký cá nhân.

Tốc độ khung hình cao hữu ích cho các đoạn cần phát chậm. Hãy quay thử một đoạn ngắn để kiểm tra góc nhìn, độ ổn định và âm thanh trước khi bắt đầu một cảnh quay dài.') AND image='/catalog/523-1.webp' AND gallery='/catalog/523-2.webp,/catalog/523-3.webp,/catalog/views/523-4.webp,/catalog/views/523-5.webp'
  THEN '## [3] Bắt khoảnh khắc nhanh ở 4K
Action 6 dùng cảm biến 1/1,1 inch và có thể ghi tới 120 khung hình mỗi giây ở 4K. Đưa đoạn này lên dòng thời gian 30 fps để xem chậm bốn lần.

## [4] 4K 120 fps
DJI Osmo Action 6 Standard Combo dùng cảm biến CMOS 1/1,1 inch. Khi quay ở chế độ 4K 120 fps, hãy kiểm tra tốc độ ghi của thẻ và dung lượng trống trước cảnh dài.

## [5] Khẩu độ thay đổi
Action 6 cho phép thay đổi khẩu độ từ f/2.0 tới f/4.0. Khép khẩu giảm lượng ánh sáng tới cảm biến và có thể tăng vùng rõ khi ghi hình ở cự ly gần.' ELSE description END,
  specs = CASE WHEN specs = 'Cảm biến: CMOS 1/1,1 inch;Video: 4K 120 fps;Ổn định hình ảnh: RockSteady;Kiểu máy: Camera hành động;Gói sản phẩm: Standard Combo;Lưu trữ mở rộng: microSD;Cổng kết nối: USB-C;Khẩu độ: f/2.0-f/4.0;Pin: 1950 mAh'
  THEN 'Cảm biến: CMOS 1/1,1 inch;Video: 4K 120 fps;Ổn định hình ảnh: RockSteady;Kiểu máy: Camera hành động;Gói sản phẩm: Standard Combo;Lưu trữ mở rộng: microSD;Cổng kết nối: USB-C;Khẩu độ: f/2.0-f/4.0;Pin: 1950 mAh;Số micro: 3' ELSE specs END
WHERE id = 523 AND sku = 'AK-523' AND name = 'DJI Osmo Action 6 Standard Combo';

UPDATE products SET
  description = CASE WHEN description = ('DJI Osmo Pocket 4P Standard Combo sử dụng cảm biến CMOS 1 inch góc rộng để ghi video 4K. Hệ thống Gimbal 3 trục giúp kiểm soát rung khi quay trong lúc di chuyển, phù hợp cho các đoạn phim du lịch và nhật ký cá nhân.

Tốc độ khung hình cao hữu ích cho các đoạn cần phát chậm. Hãy quay thử một đoạn ngắn để kiểm tra góc nhìn, độ ổn định và âm thanh trước khi bắt đầu một cảnh quay dài.') AND image='/catalog/524-1.webp' AND gallery='/catalog/524-2.webp,/catalog/views/524-3.webp,/catalog/views/524-4.webp,/catalog/views/524-5.webp'
  THEN '## [3] Hai góc máy trên một tay cầm
Pocket 4P kết hợp hai camera với gimbal ba trục. Bạn có thể chuyển từ khung rộng mô tả căn phòng sang chi tiết trên bàn mà vẫn giữ vị trí đứng.

## [5] 4K
DJI Osmo Pocket 4P Standard Combo dùng cảm biến CMOS 1 inch góc rộng. Khi quay ở chế độ 4K, hãy kiểm tra tốc độ ghi của thẻ và dung lượng trống trước cảnh dài.

## [4] Gimbal ba trục, zoom quang 3×
Pocket 4P dùng cảm biến riêng cho ống kính tele. Khi đổi hướng ở tiêu cự dài, chuyển động tay dễ nhìn thấy hơn nên gimbal đặc biệt hữu ích cho các cú lia chậm.' ELSE description END,
  specs = CASE WHEN specs = 'Cảm biến: CMOS 1 inch góc rộng;Video: 4K;Ổn định hình ảnh: Gimbal 3 trục;Kiểu máy: Cầm tay hai camera;Gói sản phẩm: Standard Combo;Lưu trữ mở rộng: microSD;Cổng kết nối: USB-C;Hồ sơ màu: D-Log 2/D-Log mới;Loại thiết bị: Camera gimbal'
  THEN 'Cảm biến: CMOS 1 inch góc rộng;Video: 4K;Ổn định hình ảnh: Gimbal 3 trục;Kiểu máy: Cầm tay hai camera;Gói sản phẩm: Standard Combo;Lưu trữ mở rộng: microSD;Cổng kết nối: USB-C;Hồ sơ màu: D-Log 2/D-Log mới;Loại thiết bị: Camera gimbal;Bộ nhớ trong: 103 GB;Zoom quang học: 3×;Cảm biến tele: CMOS 1/1,28 inch;Kết nối không dây: Wi-Fi 6' ELSE specs END
WHERE id = 524 AND sku = 'AK-524' AND name = 'DJI Osmo Pocket 4P Standard Combo';

UPDATE products SET
  description = CASE WHEN description = ('Khung bảo vệ cánh quạt gập lại quanh thân để tiết kiệm chỗ trong túi. Camera hỗ trợ quay HDR cho cảnh có vùng sáng và bóng râm chênh lệch lớn.

RC-N3 sử dụng điện thoại làm màn hình. Mốc 31 phút là kết quả trong điều kiện thử nghiệm của hãng.

Thời lượng bay công bố được đo trong điều kiện thử nghiệm. Gió và các lần thay đổi tốc độ có thể làm giảm thời gian thực tế. Hãy lập danh sách góc quay và dành đủ pin cho hành trình trở về.') AND image='/catalog/343-1.webp' AND gallery='/catalog/343-2.webp,/catalog/views/343-3.webp,/catalog/views/343-4.webp,/catalog/views/343-5.webp'
  THEN '## [4] Gấp gọn sau mỗi chuyến đi
DJI Flip có các vòng bảo vệ cánh gập sát thân khi cất. Cấu hình dưới 249 g cùng bộ điều khiển RC-N3 phù hợp cho hành lý giới hạn trọng lượng.

## [5] 4K 60 fps HDR
Hệ thống ghi hình của DJI Flip + RC-N3 sử dụng CMOS 1/1,3 inch. Chế độ 4K 60 fps HDR cho phép giữ lại nhiều chi tiết khi chọn khung hình ở bước hậu kỳ.

## [1] Thời lượng tối đa 31 phút
Thời gian bay của DJI Flip + RC-N3 được công bố trong điều kiện thử nghiệm. Nhiệt độ, gió và các lần đổi tốc độ đều có thể làm giảm thời lượng pin thực tế.' ELSE description END,
  specs = CASE WHEN specs = 'Cảm biến: CMOS 1/1,3 inch;Video: 4K 60 fps HDR;Màu video: D-Log M 10 bit;Thời gian bay: Tối đa 31 phút;Khối lượng: Dưới 249 g;Tay điều khiển: RC-N3;Thiết kế: Gập gọn;Trọng lượng: 249g;Gimbal: 3 trục'
  THEN 'Cảm biến: CMOS 1/1,3 inch;Video: 4K 60 fps HDR;Màu video: D-Log M 10 bit;Thời gian bay: Tối đa 31 phút;Khối lượng: Dưới 249 g;Tay điều khiển: RC-N3;Thiết kế: Gập gọn;Trọng lượng: 249g;Gimbal: 3 trục;Khẩu độ: f/1.7;Tiêu cự tương đương: 24 mm' ELSE specs END
WHERE id = 343 AND sku = 'AK-343' AND name = 'DJI Flip + RC-N3';

UPDATE products SET
  description = CASE WHEN description = ('Camera góc rộng ghi toàn cảnh, còn ống kính tele trung bình giúp tách chi tiết kiến trúc khỏi hậu cảnh. Hai góc nhìn tạo nhiều lựa chọn khi dựng cùng một phân đoạn.

Bản cơ bản đi kèm RC-N3 dùng màn hình điện thoại. Thời lượng mỗi chuyến bay thay đổi theo gió và chế độ ghi hình.

Thời lượng bay công bố được đo trong điều kiện thử nghiệm. Gió và các lần thay đổi tốc độ có thể làm giảm thời gian thực tế. Hãy lập danh sách góc quay và dành đủ pin cho hành trình trở về.') AND image='/catalog/344-1.webp' AND gallery='/catalog/344-2.webp,/catalog/views/344-3.webp,/catalog/views/344-4.webp,/catalog/views/344-5.webp'
  THEN '## [4] Hai tiêu cự cho cùng cảnh quan
Air 3S có camera chính cảm biến một inch và camera tele tương đương 70 mm. Một góc dành cho toàn cảnh, góc còn lại giúp nhấn vào công trình ở xa.

## [3] 4K 60 fps HDR
Hệ thống ghi hình của DJI Air 3S + RC-N3 sử dụng CMOS 1 inch, 50 MP. Chế độ 4K 60 fps HDR cho phép giữ lại nhiều chi tiết khi chọn khung hình ở bước hậu kỳ.

## [5] Thời lượng tối đa 45 phút
Thời gian bay của DJI Air 3S + RC-N3 được công bố trong điều kiện thử nghiệm. Nhiệt độ, gió và các lần đổi tốc độ đều có thể làm giảm thời lượng pin thực tế.' ELSE description END,
  specs = CASE WHEN specs = 'Camera chính: CMOS 1 inch, 50 MP;Camera tele: CMOS 1/1,3 inch, 48 MP;Tiêu cự tele tương đương: 70 mm;Video: 4K 60 fps HDR;Thời gian bay: Tối đa 45 phút;Khối lượng: 724 g;Tay điều khiển: RC-N3;Tiêu cự góc rộng tương đương: 24 mm;Bộ nhớ trong: 42 GB'
  THEN 'Camera chính: CMOS 1 inch, 50 MP;Camera tele: CMOS 1/1,3 inch, 48 MP;Tiêu cự tele tương đương: 70 mm;Video: 4K 60 fps HDR;Thời gian bay: Tối đa 45 phút;Khối lượng: 724 g;Tay điều khiển: RC-N3;Tiêu cự góc rộng tương đương: 24 mm;Bộ nhớ trong: 42 GB;Gimbal: 3 trục;Khẩu độ góc rộng: f/1.8;Khẩu độ tele: f/2.8' ELSE specs END
WHERE id = 344 AND sku = 'AK-344' AND name = 'DJI Air 3S + RC-N3';

UPDATE products SET
  description = CASE WHEN description = ('DJI Neo 2 ghi hình 4K 60 fps bằng hệ thống camera CMOS 1/2 inch. Thời gian bay tối đa theo công bố là 19 phút. Khi lên lịch quay ngoại cảnh, hãy dự trù thêm thời gian cho hành trình trở về.

Thời lượng bay công bố được đo trong điều kiện thử nghiệm. Gió và các lần thay đổi tốc độ có thể làm giảm thời gian thực tế. Hãy lập danh sách góc quay và dành đủ pin cho hành trình trở về.') AND image='/catalog/525-1.webp' AND gallery='/catalog/525-2.webp,/catalog/525-3.webp,/catalog/views/525-4.webp,/catalog/views/525-5.webp'
  THEN '## [2] Mang theo khi đạp xe
Neo 2 có thân nhỏ và gimbal hai trục. Góc rộng giữ được cả người và cảnh vật xung quanh khi ghi lại một chặng đường ngoài trời.

## [4] 4K 60 fps
Hệ thống ghi hình của DJI Neo 2 sử dụng CMOS 1/2 inch. Chế độ 4K 60 fps cho phép giữ lại nhiều chi tiết khi chọn khung hình ở bước hậu kỳ.

## [5] Thời lượng 19 phút
Thời gian bay của DJI Neo 2 được công bố trong điều kiện thử nghiệm. Nhiệt độ, gió và các lần đổi tốc độ đều có thể làm giảm thời lượng pin thực tế.' ELSE description END,
  specs = CASE WHEN specs = 'Camera: CMOS 1/2 inch;Video: 4K 60 fps;Thời gian bay tối đa: 19 phút;Góc quay: Góc rộng;Dòng máy: Neo 2;Kiểu sản phẩm: Drone quay cá nhân;Hãng: DJI;Trọng lượng: 151g;Gimbal: 2 trục;Bộ nhớ trong: 49GB'
  THEN 'Camera: CMOS 1/2 inch;Video: 4K 60 fps;Thời gian bay tối đa: 19 phút;Góc quay: Góc rộng;Dòng máy: Neo 2;Kiểu sản phẩm: Drone quay cá nhân;Hãng: DJI;Trọng lượng: 151g;Gimbal: 2 trục;Bộ nhớ trong: 49GB' ELSE specs END
WHERE id = 525 AND sku = 'AK-525' AND name = 'DJI Neo 2';

UPDATE products SET
  description = CASE WHEN description = ('DJI Mini 5 Pro ghi hình 4K 60 fps HDR bằng hệ thống camera CMOS 1 inch. Thời gian bay tối đa theo công bố là 36 phút với pin tiêu chuẩn. Khi lên lịch quay ngoại cảnh, hãy dự trù thêm thời gian cho hành trình trở về.

Thời lượng bay công bố được đo trong điều kiện thử nghiệm. Gió và các lần thay đổi tốc độ có thể làm giảm thời gian thực tế. Hãy lập danh sách góc quay và dành đủ pin cho hành trình trở về.') AND image='/catalog/526-1.webp' AND gallery='/catalog/526-2.webp,/catalog/views/526-3.webp,/catalog/views/526-4.webp,/catalog/views/526-5.webp'
  THEN '## [4] Cảm biến một inch trên thân Mini
Mini 5 Pro kết hợp cảm biến lớn với thân gập gọn. Chế độ 4K HDR hữu ích khi khung hình có cả bầu trời sáng và mặt đất trong bóng râm.

## [1] 4K 60 fps HDR
Hệ thống ghi hình của DJI Mini 5 Pro sử dụng CMOS 1 inch. Chế độ 4K 60 fps HDR cho phép giữ lại nhiều chi tiết khi chọn khung hình ở bước hậu kỳ.

## [5] Thời lượng 36 phút với pin tiêu chuẩn
Thời gian bay của DJI Mini 5 Pro được công bố trong điều kiện thử nghiệm. Nhiệt độ, gió và các lần đổi tốc độ đều có thể làm giảm thời lượng pin thực tế.' ELSE description END,
  specs = CASE WHEN specs = 'Camera: CMOS 1 inch;Video: 4K 60 fps HDR;Thời gian bay tối đa: 36 phút với pin tiêu chuẩn;Góc quay: Góc rộng;Dòng máy: Mini 5 Pro;Kiểu sản phẩm: Drone gập gọn;Hãng: DJI;Truyền sóng: DJI O4+;Trọng lượng: 249,9 g;Bộ nhớ trong: 42GB'
  THEN 'Camera: CMOS 1 inch;Video: 4K 60 fps HDR;Thời gian bay tối đa: 36 phút với pin tiêu chuẩn;Góc quay: Góc rộng;Dòng máy: Mini 5 Pro;Kiểu sản phẩm: Drone gập gọn;Hãng: DJI;Truyền sóng: DJI O4+;Trọng lượng: 249,9 g;Bộ nhớ trong: 42GB' ELSE specs END
WHERE id = 526 AND sku = 'AK-526' AND name = 'DJI Mini 5 Pro';

UPDATE products SET
  description = CASE WHEN description = ('DJI Mavic 4 Pro ghi hình 6K 60 fps HDR bằng hệ thống camera Hasselblad CMOS 4/3. Thời gian bay tối đa theo công bố là 51 phút. Khi lên lịch quay ngoại cảnh, hãy dự trù thêm thời gian cho hành trình trở về.

Thời lượng bay công bố được đo trong điều kiện thử nghiệm. Gió và các lần thay đổi tốc độ có thể làm giảm thời gian thực tế. Hãy lập danh sách góc quay và dành đủ pin cho hành trình trở về.') AND image='/catalog/527-1.webp' AND gallery='/catalog/527-2.webp,/catalog/views/527-3.webp,/catalog/views/527-4.webp,/catalog/views/527-5.webp'
  THEN '## [5] Ba camera cho nhiều lớp phong cảnh
Mavic 4 Pro có camera chính Hasselblad và hai góc tele. Bạn có thể chuyển từ khung toàn rộng sang từng lớp núi xa trước khi dựng đoạn phim 6K.

## [4] 6K 60 fps HDR
Hệ thống ghi hình của DJI Mavic 4 Pro sử dụng Hasselblad CMOS 4/3. Chế độ 6K 60 fps HDR cho phép giữ lại nhiều chi tiết khi chọn khung hình ở bước hậu kỳ.

## [3] Thời lượng 51 phút
Thời gian bay của DJI Mavic 4 Pro được công bố trong điều kiện thử nghiệm. Nhiệt độ, gió và các lần đổi tốc độ đều có thể làm giảm thời lượng pin thực tế.' ELSE description END,
  specs = CASE WHEN specs = 'Camera: Hasselblad CMOS 4/3;Video: 6K 60 fps HDR;Thời gian bay tối đa: 51 phút;Góc quay: Góc rộng và hai tele;Dòng máy: Mavic 4 Pro;Kiểu sản phẩm: Drone ba camera;Hãng: DJI;Trọng lượng: 1063g;Gimbal: Gimbal Infinity với khả năng xoay 360° Hỗ trợ chụp góc ngẩng lên 70°'
  THEN 'Camera: Hasselblad CMOS 4/3;Video: 6K 60 fps HDR;Thời gian bay tối đa: 51 phút;Góc quay: Góc rộng và hai tele;Dòng máy: Mavic 4 Pro;Kiểu sản phẩm: Drone ba camera;Hãng: DJI;Trọng lượng: 1063g;Gimbal: Infinity 360°;Độ phân giải camera chính: 100 MP' ELSE specs END
WHERE id = 527 AND sku = 'AK-527' AND name = 'DJI Mavic 4 Pro';

UPDATE products SET
  description = CASE WHEN description = ('DJI Mavic 3 Pro + DJI RC ghi hình 5.1K 50 fps bằng hệ thống camera Hasselblad CMOS 4/3. Thời gian bay tối đa theo công bố là 43 phút. Khi lên lịch quay ngoại cảnh, hãy dự trù thêm thời gian cho hành trình trở về.

Thời lượng bay công bố được đo trong điều kiện thử nghiệm. Gió và các lần thay đổi tốc độ có thể làm giảm thời gian thực tế. Hãy lập danh sách góc quay và dành đủ pin cho hành trình trở về.') AND image='/catalog/528-1.webp' AND gallery='/catalog/528-2.webp,/catalog/views/528-3.webp,/catalog/views/528-4.webp,/catalog/views/528-5.webp'
  THEN '## [5] Điều khiển với màn hình riêng
Bộ Mavic 3 Pro này có DJI RC tích hợp màn hình để xem đường truyền hình ảnh. Camera chính Hasselblad hỗ trợ ghi hình 5.1K cho các cảnh cần cắt lại.

## [1] 5.1K 50 fps
Hệ thống ghi hình của DJI Mavic 3 Pro + DJI RC sử dụng Hasselblad CMOS 4/3. Chế độ 5.1K 50 fps cho phép giữ lại nhiều chi tiết khi chọn khung hình ở bước hậu kỳ.

## [2] Thời lượng 43 phút
Thời gian bay của DJI Mavic 3 Pro + DJI RC được công bố trong điều kiện thử nghiệm. Nhiệt độ, gió và các lần đổi tốc độ đều có thể làm giảm thời lượng pin thực tế.' ELSE description END,
  specs = CASE WHEN specs = 'Camera: Hasselblad CMOS 4/3;Video: 5.1K 50 fps;Thời gian bay tối đa: 43 phút;Góc quay: Góc rộng và hai tele;Dòng máy: Mavic 3 Pro;Kiểu sản phẩm: Drone ba camera;Hãng: DJI;Trọng lượng: 958g;Chống rung: Gimbal chống rung 3 trục;Hệ thống truyền video: O3+'
  THEN 'Camera: Hasselblad CMOS 4/3;Video: 5.1K 50 fps;Thời gian bay tối đa: 43 phút;Góc quay: Góc rộng và hai tele;Dòng máy: Mavic 3 Pro;Kiểu sản phẩm: Drone ba camera;Hãng: DJI;Trọng lượng: 958g;Chống rung: Gimbal chống rung 3 trục;Hệ thống truyền video: O3+' ELSE specs END
WHERE id = 528 AND sku = 'AK-528' AND name = 'DJI Mavic 3 Pro + DJI RC';

UPDATE products SET
  description = CASE WHEN description = ('DJI Avata 360 Fly More Combo ghi hình 8K 60 fps HDR bằng hệ thống camera Hai ống kính. Thời gian bay tối đa theo công bố là 23 phút. Khi lên lịch quay ngoại cảnh, hãy dự trù thêm thời gian cho hành trình trở về.

Thời lượng bay công bố được đo trong điều kiện thử nghiệm. Gió và các lần thay đổi tốc độ có thể làm giảm thời gian thực tế. Hãy lập danh sách góc quay và dành đủ pin cho hành trình trở về.') AND image='/catalog/529-1.webp' AND gallery='/catalog/views/529-2.webp,/catalog/views/529-3.webp,/catalog/views/529-4.webp,/catalog/views/529-5.webp'
  THEN '## [4] Căn lại đường chân trời ở hậu kỳ
Avata 360 ghi video toàn cảnh bằng hai ống kính. Tệp 8K 60 fps HDR cho phép chọn hướng nhìn và nhịp chuyển cảnh sau khi kết thúc buổi ghi hình.

## [3] 8K 60 fps HDR
Hệ thống ghi hình của DJI Avata 360 Fly More Combo sử dụng Hai ống kính. Chế độ 8K 60 fps HDR cho phép giữ lại nhiều chi tiết khi chọn khung hình ở bước hậu kỳ.

## [5] Thời lượng 23 phút
Thời gian bay của DJI Avata 360 Fly More Combo được công bố trong điều kiện thử nghiệm. Nhiệt độ, gió và các lần đổi tốc độ đều có thể làm giảm thời lượng pin thực tế.' ELSE description END,
  specs = CASE WHEN specs = 'Camera: Hai ống kính;Video: 8K 60 fps HDR;Thời gian bay tối đa: 23 phút;Góc quay: Toàn cảnh 360°;Dòng máy: Avata 360;Kiểu sản phẩm: Drone FPV;Hãng: DJI;Loại thiết bị: Flycam;Ghi hình: Ảnh tĩnh và video'
  THEN 'Camera: Hai ống kính;Video: 8K 60 fps HDR;Thời gian bay tối đa: 23 phút;Góc quay: Toàn cảnh 360°;Dòng máy: Avata 360;Kiểu sản phẩm: Drone FPV;Hãng: DJI;Loại thiết bị: Flycam;Ghi hình: Ảnh tĩnh và video;Khối lượng: Khoảng 455 g;Bộ nhớ trong: 42 GB' ELSE specs END
WHERE id = 529 AND sku = 'AK-529' AND name = 'DJI Avata 360 Fly More Combo';

UPDATE products SET
  description = CASE WHEN description = ('DJI Lito X1 + RC-N3 ghi hình 4K 60 fps HDR bằng hệ thống camera CMOS 1/1,3 inch. Thời gian bay tối đa theo công bố là 36 phút với pin tiêu chuẩn. Khi lên lịch quay ngoại cảnh, hãy dự trù thêm thời gian cho hành trình trở về.

Thời lượng bay công bố được đo trong điều kiện thử nghiệm. Gió và các lần thay đổi tốc độ có thể làm giảm thời gian thực tế. Hãy lập danh sách góc quay và dành đủ pin cho hành trình trở về.') AND image='/catalog/530-1.webp' AND gallery='/catalog/530-2.webp,/catalog/530-3.webp,/catalog/views/530-4.webp,/catalog/views/530-5.webp'
  THEN '## [5] Xem trước khung hình qua điện thoại
Bộ Lito X1 dùng RC-N3 kết hợp điện thoại làm màn hình. Camera góc rộng ghi 4K 60 fps để giữ chuyển động liền mạch khi cảnh vật thay đổi.

## [3] 4K 60 fps HDR
Hệ thống ghi hình của DJI Lito X1 + RC-N3 sử dụng CMOS 1/1,3 inch. Chế độ 4K 60 fps HDR cho phép giữ lại nhiều chi tiết khi chọn khung hình ở bước hậu kỳ.

## [4] Thời lượng 36 phút với pin tiêu chuẩn
Thời gian bay của DJI Lito X1 + RC-N3 được công bố trong điều kiện thử nghiệm. Nhiệt độ, gió và các lần đổi tốc độ đều có thể làm giảm thời lượng pin thực tế.' ELSE description END,
  specs = CASE WHEN specs = 'Camera: CMOS 1/1,3 inch;Video: 4K 60 fps HDR;Thời gian bay tối đa: 36 phút với pin tiêu chuẩn;Góc quay: Góc rộng;Dòng máy: Lito X1;Kiểu sản phẩm: Drone gập gọn;Hãng: DJI;Loại thiết bị: Flycam;Ghi hình: Ảnh tĩnh và video'
  THEN 'Camera: CMOS 1/1,3 inch;Video: 4K 60 fps HDR;Thời gian bay tối đa: 36 phút với pin tiêu chuẩn;Góc quay: Góc rộng;Dòng máy: Lito X1;Kiểu sản phẩm: Drone gập gọn;Hãng: DJI;Loại thiết bị: Flycam;Ghi hình: Ảnh tĩnh và video;Bộ nhớ trong: 42 GB;Tay điều khiển: RC-N3' ELSE specs END
WHERE id = 530 AND sku = 'AK-530' AND name = 'DJI Lito X1 + RC-N3';

UPDATE products SET
  description = CASE WHEN description = ('Tay cầm DualSense truyền phản hồi rung và thay đổi lực cản ở cò bấm trong các trò chơi hỗ trợ. Bàn cảm ứng nằm giữa hai cụm phím chính.

Bạn có thể dùng cáp USB-C để sạc. Khả năng hỗ trợ từng tính năng khi chơi trên PC tùy thuộc trò chơi.

Hãy kiểm tra nền tảng tương thích và chọn chế độ kết nối phù hợp trước khi mở trò chơi. Trong phần cài đặt, bạn có thể điều chỉnh vùng chết của cần analog để nhân vật phản hồi đúng với thao tác tay.') AND image='/catalog/views/345-1.webp' AND gallery='/catalog/views/345-2.webp,/catalog/views/345-3.webp,/catalog/views/345-4.webp,/catalog/views/345-5.webp'
  THEN '## [4] Cảm nhận lực ngay trên cò bấm
DualSense Starlight Blue thay đổi độ cản cò trong trò chơi hỗ trợ, chẳng hạn khi đạp phanh trên đường đua. Phản hồi xúc giác bổ sung cảm giác bề mặt đường.

## [2] Nền tảng hỗ trợ
Phiên bản xanh của Sony DualSense Starlight Blue hỗ trợ PlayStation 5. Một số trò chơi yêu cầu chọn tay cầm làm thiết bị nhập trong phần cài đặt.

## [1] Đường truyền điều khiển
Kiểu kết nối của Sony DualSense Starlight Blue là Bluetooth, USB-C. Với kết nối không dây, hãy chọn đúng chế độ theo nền tảng đang chơi.' ELSE description END,
  specs = CASE WHEN specs = 'Nền tảng: PlayStation 5;Kết nối: Bluetooth, USB-C;Phản hồi: Haptic Feedback;Cò bấm: Adaptive Triggers;Bàn di chuột: Đa điểm;Khối lượng: 280 g;Màu: Xanh;Model: CFI-ZCT1G 05;Kích thước: 160 x 66 x 106 mm;Màu sắc: Xanh dương;Phiên bản: DualSense;Số tay cầm đi kèm: 1 cái;Trọng lượng: 0.28 kg;Touchpad: 2 Point Touch Pad, Capacitive Type, Click Mechanism;Monitor: SIXAXIS motion sensing system (three-axis gyroscope + three-axis accelerometer);Audio: Built-in Microphone Array, Built-in Mono Speaker, Stereo Headset Jack'
  THEN 'Nền tảng: PlayStation 5;Kết nối: Bluetooth, USB-C;Phản hồi: Haptic Feedback;Cò bấm: Adaptive Triggers;Bàn di chuột: Đa điểm;Khối lượng: 280 g;Màu: Xanh;Model: CFI-ZCT1G 05;Kích thước: 160 x 66 x 106 mm;Màu sắc: Xanh dương;Phiên bản: DualSense;Số tay cầm đi kèm: 1 cái;Trọng lượng: 0.28 kg;Touchpad: 2 Point Touch Pad, Capacitive Type, Click Mechanism;Monitor: SIXAXIS motion sensing system (three-axis gyroscope + three-axis accelerometer);Audio: Built-in Microphone Array, Built-in Mono Speaker, Stereo Headset Jack;Sạc: USB-C;Micro tích hợp: Có' ELSE specs END
WHERE id = 345 AND sku = 'AK-345' AND name = 'Sony DualSense Starlight Blue';

UPDATE products SET
  description = CASE WHEN description = ('Thiết kế có dây cho phép chơi lâu mà không phải theo dõi mức pin. Cần analog bố trí lệch theo kiểu tay cầm Xbox.

Chế độ phản hồi tốc độ cao dành cho PC. Hãy kiểm tra khoảng cách từ cổng USB đến vị trí ngồi trước khi bố trí góc chơi.

Hãy kiểm tra nền tảng tương thích và chọn chế độ kết nối phù hợp trước khi mở trò chơi. Trong phần cài đặt, bạn có thể điều chỉnh vùng chết của cần analog để nhân vật phản hồi đúng với thao tác tay.') AND image='/catalog/346-1.webp' AND gallery='/catalog/346-2.webp,/catalog/346-3.webp,/catalog/views/346-4.webp,/catalog/views/346-5.webp'
  THEN '## [3] Kết nối trực tiếp tại bàn thi đấu
Wolverine V3 Tournament Edition lấy tín hiệu qua cáp USB. Bố cục cần lệch quen thuộc cho người luân phiên giữa máy Xbox và PC.

## [1] Nền tảng hỗ trợ
Phiên bản trắng của Razer Wolverine V3 Tournament Edition White hỗ trợ Xbox Series X/S, PC. Một số trò chơi yêu cầu chọn tay cầm làm thiết bị nhập trong phần cài đặt.

## [5] Đường truyền điều khiển
Kiểu kết nối của Razer Wolverine V3 Tournament Edition White là có dây. Kết nối bằng dây giúp bạn bắt đầu ngay mà không cần ghép đôi.' ELSE description END,
  specs = CASE WHEN specs = 'Nền tảng: Xbox Series X/S, PC;Kết nối: Có dây;Đầu cáp: USB-A sang USB-C;Bố cục: Xbox;Cần analog: Bất đối xứng;Tần số phản hồi PC: Tối đa 1000 Hz;Màu: Trắng;Cổng kết nối: USB Type-C (tay cầm), USB Type-A (đầu cáp), Audio 3.5mm;Kiểu layout: Xbox Layout, ABXY, 2 analog bất đối xứng, D-Pad 8 hướng;Polling Rate: 1000 Hz;Tính năng rung: Có, hỗ trợ điều chỉnh cường độ rung'
  THEN 'Nền tảng: Xbox Series X/S, PC;Kết nối: Có dây;Đầu cáp: USB-A sang USB-C;Bố cục: Xbox;Cần analog: Bất đối xứng;Tần số phản hồi PC: Tối đa 1000 Hz;Màu: Trắng;Cổng kết nối: USB Type-C (tay cầm), USB Type-A (đầu cáp), Audio 3.5mm;Kiểu layout: Xbox Layout, ABXY, 2 analog bất đối xứng, D-Pad 8 hướng;Polling Rate: 1000 Hz;Tính năng rung: Có, hỗ trợ điều chỉnh cường độ rung' ELSE specs END
WHERE id = 346 AND sku = 'AK-346' AND name = 'Razer Wolverine V3 Tournament Edition White';

UPDATE products SET
  description = CASE WHEN description = ('Razer Wolverine V3 Pro 8K PC là tay cầm màu đen với các kiểu kết nối Có dây, Wireless 2.4GHz (USB Receiver). Bạn có thể lựa chọn cách kết nối theo khoảng cách từ chỗ ngồi đến thiết bị chơi game. Hãy đối chiếu nền tảng hỗ trợ trước khi ghép nối.

Hãy kiểm tra nền tảng tương thích và chọn chế độ kết nối phù hợp trước khi mở trò chơi. Trong phần cài đặt, bạn có thể điều chỉnh vùng chết của cần analog để nhân vật phản hồi đúng với thao tác tay.') AND image='/catalog/531-1.webp' AND gallery='/catalog/531-2.webp,/catalog/531-3.webp,/catalog/views/531-4.webp,/catalog/views/531-5.webp'
  THEN '## [4] Phản hồi tốc độ cao cho PC
Wolverine V3 Pro 8K PC hỗ trợ mức báo cáo tới 8000 Hz. Khi bật đúng chế độ, thiết bị có thể gửi dữ liệu nhiều lần trong một khung hình game.

## [5] Nền tảng hỗ trợ
Phiên bản đen của Razer Wolverine V3 Pro 8K PC hỗ trợ PC Windows 11 64-bit trở lên. Một số trò chơi yêu cầu chọn tay cầm làm thiết bị nhập trong phần cài đặt.

## [2] Đường truyền điều khiển
Kiểu kết nối của Razer Wolverine V3 Pro 8K PC là có dây, Wireless 2.4GHz (USB Receiver). Với kết nối không dây, hãy chọn đúng chế độ theo nền tảng đang chơi.' ELSE description END,
  specs = CASE WHEN specs = 'Màu: Đen;Loại thiết bị: Tay cầm chơi game;Kết nối: Có dây, Wireless 2.4GHz (USB Receiver);Cổng kết nối: USB Type-C (tay cầm), USB Type-A (receiver/đầu cáp);Tương thích: PC Windows 11 64-bit trở lên;Kiểu layout: Xbox-style, ABXY, 2 analog bất đối xứng, D-Pad 8 hướng;Tần số phản hồi: Tối đa 8000 Hz;Cần điều khiển: TMR;Thiết kế: Cần analog lệch'
  THEN 'Màu: Đen;Loại thiết bị: Tay cầm chơi game;Kết nối: Có dây, Wireless 2.4GHz (USB Receiver);Cổng kết nối: USB Type-C (tay cầm), USB Type-A (receiver/đầu cáp);Tương thích: PC Windows 11 64-bit trở lên;Kiểu layout: Xbox-style, ABXY, 2 analog bất đối xứng, D-Pad 8 hướng;Tần số phản hồi: Tối đa 8000 Hz;Cần điều khiển: TMR;Thiết kế: Cần analog lệch;D-pad: 8 hướng' ELSE specs END
WHERE id = 531 AND sku = 'AK-531' AND name = 'Razer Wolverine V3 Pro 8K PC';

UPDATE products SET
  description = CASE WHEN description = ('Razer Raiju V3 Pro White là tay cầm màu trắng với các kiểu kết nối Có dây, Không dây 2.4GHz. Bạn có thể lựa chọn cách kết nối theo khoảng cách từ chỗ ngồi đến thiết bị chơi game. Hãy đối chiếu nền tảng hỗ trợ trước khi ghép nối.

Hãy kiểm tra nền tảng tương thích và chọn chế độ kết nối phù hợp trước khi mở trò chơi. Trong phần cài đặt, bạn có thể điều chỉnh vùng chết của cần analog để nhân vật phản hồi đúng với thao tác tay.') AND image='/catalog/532-1.webp' AND gallery='/catalog/532-2.webp,/catalog/532-3.webp,/catalog/views/532-4.webp,/catalog/views/532-5.webp'
  THEN '## [3] Hai cần TMR bố trí đối xứng
Raiju V3 Pro White giữ vị trí hai cần quen thuộc trên tay cầm PlayStation. Cảm biến TMR đọc chuyển động thông qua biến đổi từ trường khi bạn nghiêng cần.

## [1] Nền tảng hỗ trợ
Phiên bản trắng của Razer Raiju V3 Pro White hỗ trợ Windows, PC, PlayStation. Một số trò chơi yêu cầu chọn tay cầm làm thiết bị nhập trong phần cài đặt.

## [5] Đường truyền điều khiển
Kiểu kết nối của Razer Raiju V3 Pro White là có dây, Không dây 2.4GHz. Với kết nối không dây, hãy chọn đúng chế độ theo nền tảng đang chơi.' ELSE description END,
  specs = CASE WHEN specs = 'Màu: Trắng;Loại thiết bị: Tay cầm chơi game;Kết nối: Có dây, Không dây 2.4GHz;Cổng kết nối: USB Type-C, USB-A Receiver, Audio 3.5mm;Tương thích: Windows, PC, PlayStation;Kiểu layout: PlayStation Layout, 2 analog đối xứng, D-Pad 8 hướng, 4 nút mặt trước;Tần số phản hồi: 2000 Hz;Thời lượng pin: 40 giờ;Cần điều khiển: TMR;Nền tảng console: PS5'
  THEN 'Màu: Trắng;Loại thiết bị: Tay cầm chơi game;Kết nối: Có dây, Không dây 2.4GHz;Cổng kết nối: USB Type-C, USB-A Receiver, Audio 3.5mm;Tương thích: Windows, PC, PlayStation;Kiểu layout: PlayStation Layout, 2 analog đối xứng, D-Pad 8 hướng, 4 nút mặt trước;Tần số phản hồi: 2000 Hz;Thời lượng pin: 40 giờ;Cần điều khiển: TMR;Nền tảng console: PS5' ELSE specs END
WHERE id = 532 AND sku = 'AK-532' AND name = 'Razer Raiju V3 Pro White';

UPDATE products SET
  description = CASE WHEN description = ('Flydigi Dune Fox White là tay cầm màu trắng với các kiểu kết nối Có dây, Bluetooth, Không dây 2.4GHz. Bạn có thể lựa chọn cách kết nối theo khoảng cách từ chỗ ngồi đến thiết bị chơi game. Hãy đối chiếu nền tảng hỗ trợ trước khi ghép nối.

Hãy kiểm tra nền tảng tương thích và chọn chế độ kết nối phù hợp trước khi mở trò chơi. Trong phần cài đặt, bạn có thể điều chỉnh vùng chết của cần analog để nhân vật phản hồi đúng với thao tác tay.') AND image='/catalog/533-1.webp' AND gallery='/catalog/533-2.webp,/catalog/533-3.webp,/catalog/views/533-4.webp,/catalog/views/533-5.webp'
  THEN '## [3] Đổi kiểu kết nối theo chỗ ngồi
Dune Fox có thể dùng dây ở bàn PC, đầu thu khi ngồi xa hoặc Bluetooth trên thiết bị tương thích. Cổng Type-C nằm ở cạnh trên để dây đi ra trước.

## [4] Nền tảng hỗ trợ
Phiên bản trắng của Flydigi Dune Fox White hỗ trợ Windows, Android, iOS, Nintendo Switch. Một số trò chơi yêu cầu chọn tay cầm làm thiết bị nhập trong phần cài đặt.

## [5] Đường truyền điều khiển
Kiểu kết nối của Flydigi Dune Fox White là có dây, Bluetooth, Không dây 2.4GHz. Với kết nối không dây, hãy chọn đúng chế độ theo nền tảng đang chơi.' ELSE description END,
  specs = CASE WHEN specs = 'Màu: Trắng;Loại thiết bị: Tay cầm chơi game;Kết nối: Có dây, Bluetooth, Không dây 2.4GHz;Cổng kết nối: Type-C;Dung lượng pin: 600 mAh;Tương thích: Windows, Android, iOS, Nintendo Switch;Kiểu layout: Xbox;Tần số phản hồi: 500 Hz;Thời lượng pin: 15 giờ;Tính năng rung: Dual Motor Vibration'
  THEN 'Màu: Trắng;Loại thiết bị: Tay cầm chơi game;Kết nối: Có dây, Bluetooth, Không dây 2.4GHz;Cổng kết nối: Type-C;Dung lượng pin: 600 mAh;Tương thích: Windows, Android, iOS, Nintendo Switch;Kiểu layout: Xbox;Tần số phản hồi: 500 Hz;Thời lượng pin: 15 giờ;Tính năng rung: Dual Motor Vibration' ELSE specs END
WHERE id = 533 AND sku = 'AK-533' AND name = 'Flydigi Dune Fox White';

UPDATE products SET
  description = CASE WHEN description = ('Flydigi Direwolf 4 White là tay cầm màu trắng với các kiểu kết nối Có dây, Bluetooth, Không dây 2.4GHz. Bạn có thể lựa chọn cách kết nối theo khoảng cách từ chỗ ngồi đến thiết bị chơi game. Hãy đối chiếu nền tảng hỗ trợ trước khi ghép nối.

Hãy kiểm tra nền tảng tương thích và chọn chế độ kết nối phù hợp trước khi mở trò chơi. Trong phần cài đặt, bạn có thể điều chỉnh vùng chết của cần analog để nhân vật phản hồi đúng với thao tác tay.') AND image='/catalog/534-1.webp' AND gallery='/catalog/534-2.webp,/catalog/views/534-3.webp,/catalog/views/534-4.webp,/catalog/views/534-5.webp'
  THEN '## [5] Một tay cầm cho máy tính và Switch
Direwolf 4 hỗ trợ cả PC lẫn Nintendo Switch. Khi đổi nền tảng, kiểm tra lại vị trí nút xác nhận trong game vì bố cục vật lý theo kiểu Xbox.

## [1] Nền tảng hỗ trợ
Phiên bản trắng của Flydigi Direwolf 4 White hỗ trợ PC, Nintendo Switch, iOS, Android. Một số trò chơi yêu cầu chọn tay cầm làm thiết bị nhập trong phần cài đặt.

## [4] Đường truyền điều khiển
Kiểu kết nối của Flydigi Direwolf 4 White là có dây, Bluetooth, Không dây 2.4GHz. Với kết nối không dây, hãy chọn đúng chế độ theo nền tảng đang chơi.' ELSE description END,
  specs = CASE WHEN specs = 'Màu: Trắng;Loại thiết bị: Tay cầm chơi game;Kết nối: Có dây, Bluetooth, Không dây 2.4GHz;Cổng kết nối: USB-C;Tương thích: PC, Nintendo Switch, iOS, Android;Kiểu layout: Xbox;Tần số phản hồi: 1000 Hz;Tính năng rung: Rung phản hồi kép motor bất đối xứng;Bố cục nút: ABXY'
  THEN 'Màu: Trắng;Loại thiết bị: Tay cầm chơi game;Kết nối: Có dây, Bluetooth, Không dây 2.4GHz;Cổng kết nối: USB-C;Tương thích: PC, Nintendo Switch, iOS, Android;Kiểu layout: Xbox;Tần số phản hồi: 1000 Hz;Tính năng rung: Rung phản hồi kép motor bất đối xứng;Bố cục nút: ABXY;Kiểu cần analog: Bất đối xứng' ELSE specs END
WHERE id = 534 AND sku = 'AK-534' AND name = 'Flydigi Direwolf 4 White';

UPDATE products SET
  description = CASE WHEN description = ('Flydigi Apex 5 White là tay cầm màu trắng với các kiểu kết nối USB Receiver, Bluetooth, Có dây. Bạn có thể lựa chọn cách kết nối theo khoảng cách từ chỗ ngồi đến thiết bị chơi game. Hãy đối chiếu nền tảng hỗ trợ trước khi ghép nối.

Hãy kiểm tra nền tảng tương thích và chọn chế độ kết nối phù hợp trước khi mở trò chơi. Trong phần cài đặt, bạn có thể điều chỉnh vùng chết của cần analog để nhân vật phản hồi đúng với thao tác tay.') AND image='/catalog/535-1.webp' AND gallery='/catalog/535-2.webp,/catalog/535-3.webp,/catalog/views/535-4.webp,/catalog/views/535-5.webp'
  THEN '## [4] Theo dõi trạng thái ngay trên tay cầm
Apex 5 có màn hình nhỏ ở giữa cụm điều khiển. Bạn có thể xem trạng thái thiết bị trong lúc chơi thay vì mở cửa sổ phần mềm trên PC.

## [5] Nền tảng hỗ trợ
Phiên bản trắng của Flydigi Apex 5 White hỗ trợ Android, iOS, PC, Nintendo Switch. Một số trò chơi yêu cầu chọn tay cầm làm thiết bị nhập trong phần cài đặt.

## [3] Đường truyền điều khiển
Kiểu kết nối của Flydigi Apex 5 White là USB Receiver, Bluetooth, có dây. Với kết nối không dây, hãy chọn đúng chế độ theo nền tảng đang chơi.' ELSE description END,
  specs = CASE WHEN specs = 'Màu: Trắng;Loại thiết bị: Tay cầm chơi game;Kết nối: USB Receiver, Bluetooth, Có dây;Cổng kết nối: USB-C;Dung lượng pin: 1500 mAh;Tương thích: Android, iOS, PC, Nintendo Switch;Kiểu layout: Rotary D-Pad 2.0, ABXY micro switch 2.0, 6 nút phụ gán lại được;Tần số phản hồi: 1000 Hz;Thời lượng pin: 20 giờ;Tính năng rung: Rung cò và tay cầm'
  THEN 'Màu: Trắng;Loại thiết bị: Tay cầm chơi game;Kết nối: USB Receiver, Bluetooth, Có dây;Cổng kết nối: USB-C;Dung lượng pin: 1500 mAh;Tương thích: Android, iOS, PC, Nintendo Switch;Kiểu layout: Rotary D-Pad 2.0, ABXY micro switch 2.0, 6 nút phụ gán lại được;Tần số phản hồi: 1000 Hz;Thời lượng pin: 20 giờ;Tính năng rung: Rung cò và tay cầm' ELSE specs END
WHERE id = 535 AND sku = 'AK-535' AND name = 'Flydigi Apex 5 White';

UPDATE products SET
  description = CASE WHEN description = ('Flydigi Apex 6 Pro Haptics Elite White là tay cầm màu trắng với các kiểu kết nối USB Receiver, Bluetooth, Có dây. Bạn có thể lựa chọn cách kết nối theo khoảng cách từ chỗ ngồi đến thiết bị chơi game. Hãy đối chiếu nền tảng hỗ trợ trước khi ghép nối.

Hãy kiểm tra nền tảng tương thích và chọn chế độ kết nối phù hợp trước khi mở trò chơi. Trong phần cài đặt, bạn có thể điều chỉnh vùng chết của cần analog để nhân vật phản hồi đúng với thao tác tay.') AND image='/catalog/536-1.webp' AND gallery='/catalog/536-2.webp,/catalog/536-3.webp,/catalog/views/536-4.webp,/catalog/views/536-5.webp'
  THEN '## [3] Điểm tựa cho các ngón phía sau
Mặt lưng Apex 6 Pro Haptics Elite có thêm vùng điều khiển để ngón cái vẫn ở cần analog. Phiên bản trắng đi kèm pin dung lượng 1560 mAh.

## [2] Nền tảng hỗ trợ
Phiên bản trắng của Flydigi Apex 6 Pro Haptics Elite White hỗ trợ Android, iOS, PC, MacOS, Nintendo Switch. Một số trò chơi yêu cầu chọn tay cầm làm thiết bị nhập trong phần cài đặt.

## [4] Đường truyền điều khiển
Kiểu kết nối của Flydigi Apex 6 Pro Haptics Elite White là USB Receiver, Bluetooth, có dây. Với kết nối không dây, hãy chọn đúng chế độ theo nền tảng đang chơi.' ELSE description END,
  specs = CASE WHEN specs = 'Màu: Trắng;Loại thiết bị: Tay cầm chơi game;Kết nối: USB Receiver, Bluetooth, Có dây;Cổng kết nối: USB-C;Dung lượng pin: 1560 mAh;Tương thích: Android, iOS, PC, MacOS, Nintendo Switch;Kiểu layout: Hybrid D-Pad 2.0, Mecha-Tactile ABXY 2.0, 6 nút sau gán lại được;Tần số phản hồi: 1000 Hz;Thời lượng pin: 25 giờ;Tính năng rung: Nhận diện âm thanh AI 4 luồng VCM'
  THEN 'Màu: Trắng;Loại thiết bị: Tay cầm chơi game;Kết nối: USB Receiver, Bluetooth, Có dây;Cổng kết nối: USB-C;Dung lượng pin: 1560 mAh;Tương thích: Android, iOS, PC, MacOS, Nintendo Switch;Kiểu layout: Hybrid D-Pad 2.0, Mecha-Tactile ABXY 2.0, 6 nút sau gán lại được;Tần số phản hồi: 1000 Hz;Thời lượng pin: 25 giờ;Tính năng rung: Nhận diện âm thanh AI 4 luồng VCM' ELSE specs END
WHERE id = 536 AND sku = 'AK-536' AND name = 'Flydigi Apex 6 Pro Haptics Elite White';

UPDATE products SET
  description = CASE WHEN description = ('Các nút bổ sung gần ngón cái giúp gán thao tác thường dùng trong trò chơi và phần mềm sáng tạo. Con lăn có thể chuyển giữa cuộn từng nấc và cuộn tự do.

Cấu hình độ nhạy và chức năng nút trong Logitech G HUB để dùng các thiết lập khác nhau cho từng ứng dụng.

DPI và độ nhạy trong game cùng quyết định quãng đường ngắm. Hãy thử một lần rê chuột ngang bàn di và chỉ thay đổi một thông số mỗi lần để tìm thiết lập phù hợp.') AND image='/catalog/347-1.webp' AND gallery='/catalog/347-2.webp,/catalog/347-3.webp,/catalog/views/347-4.webp,/catalog/views/347-5.webp'
  THEN '## [3] Cân chỉnh trọng lượng và phím tắt
G502 LIGHTSPEED có các khối tạ rời để thay đổi cảm giác rê. Với 11 nút lập trình, bạn có thể chuyển các lệnh thường dùng từ bàn phím sang chuột.

## [2] Tối đa 25600 DPI
Độ nhạy của Logitech G502 LIGHTSPEED Wireless là tối đa 25600 DPI. Để giữ cảm giác ngắm nhất quán, hãy cố định DPI rồi chỉnh độ nhạy ngay trong từng trò chơi.

## [1] Khối lượng 114 g
Với trọng lượng 114 g, chuột kết nối qua LIGHTSPEED 2,4 GHz. Khi mang theo máy, kiểm tra kiểu kết nối giúp bạn chuẩn bị đúng phụ kiện.' ELSE description END,
  specs = CASE WHEN specs = 'Cảm biến: HERO 25K;Độ nhạy: Tối đa 25600 DPI;Kết nối: LIGHTSPEED 2,4 GHz;Số nút lập trình: 11;Tần số phản hồi: 1000 Hz;Pin: Li-ion sạc lại;Màu: Đen;Loại pin: Pin sạc Li-ion;Khối lượng: 114 g;Kích thước: 132 × 75 × 40 mm;Tạ điều chỉnh: Tối đa 16 g'
  THEN 'Cảm biến: HERO 25K;Độ nhạy: Tối đa 25600 DPI;Kết nối: LIGHTSPEED 2,4 GHz;Số nút lập trình: 11;Tần số phản hồi: 1000 Hz;Pin: Li-ion sạc lại;Màu: Đen;Loại pin: Pin sạc Li-ion;Khối lượng: 114 g;Kích thước: 132 × 75 × 40 mm;Tạ điều chỉnh: Tối đa 16 g;Phần mềm: Logitech G HUB' ELSE specs END
WHERE id = 347 AND sku = 'AK-347' AND name = 'Logitech G502 LIGHTSPEED Wireless';

UPDATE products SET
  description = CASE WHEN description = ('Thân chuột gọn với hai phím bên và nút đổi độ nhạy ngay sau con lăn. Kết nối USB có dây phù hợp cho máy cố định tại bàn.

Phần mềm G HUB cho phép lưu các mức DPI và đổi hiệu ứng ánh sáng theo sở thích.

DPI và độ nhạy trong game cùng quyết định quãng đường ngắm. Hãy thử một lần rê chuột ngang bàn di và chỉ thay đổi một thông số mỗi lần để tìm thiết lập phù hợp.') AND image='/catalog/348-1.webp' AND gallery='/catalog/348-2.webp,/catalog/views/348-3.webp,/catalog/views/348-4.webp,/catalog/views/348-5.webp'
  THEN '## [2] Sáu nút cho cách chơi gọn
G102 LIGHTSYNC có hai nút bên hông, thuận tiện khi đổi công cụ bằng ngón cái. Kết nối USB cố định giúp duy trì mức phản hồi 1000 Hz mà không cần sạc.

## [4] 200–8000 DPI
Độ nhạy của Logitech G102 LIGHTSYNC Black là 200–8000 DPI. Để giữ cảm giác ngắm nhất quán, hãy cố định DPI rồi chỉnh độ nhạy ngay trong từng trò chơi.

## [5] Khối lượng 85 g
Với trọng lượng 85 g, chuột kết nối qua USB có dây. Bạn cần một cổng USB trống trên máy hoặc hub trong tầm dây.' ELSE description END,
  specs = CASE WHEN specs = 'Cảm biến: Quang học;Độ nhạy: 200–8000 DPI;Kết nối: USB có dây;Tần số phản hồi: 1000 Hz;Số nút: 6;Khối lượng: 85 g;Đèn: RGB;Màu: Đen;Độ phân giải (DPI): 200 - 8000 DPI;Đèn LED: RGB 16.8 triệu màu'
  THEN 'Cảm biến: Quang học;Độ nhạy: 200–8000 DPI;Kết nối: USB có dây;Tần số phản hồi: 1000 Hz;Số nút: 6;Khối lượng: 85 g;Đèn: RGB;Màu: Đen;Độ phân giải (DPI): 200 - 8000 DPI;Đèn LED: RGB 16.8 triệu màu;Phần mềm: Logitech G HUB' ELSE specs END
WHERE id = 348 AND sku = 'AK-348' AND name = 'Logitech G102 LIGHTSYNC Black';

UPDATE products SET
  description = CASE WHEN description = ('ASUS ROG Strix Impact III hỗ trợ độ nhạy 36000 DPI và kết nối Bluetooth, Đầu thu USB Receiver. Với game cần ngắm chính xác, bạn có thể giảm độ nhạy trong trò chơi để kiểm soát từng chuyển động nhỏ.

DPI và độ nhạy trong game cùng quyết định quãng đường ngắm. Hãy thử một lần rê chuột ngang bàn di và chỉ thay đổi một thông số mỗi lần để tìm thiết lập phù hợp.') AND image='/catalog/537-1.webp' AND gallery='/catalog/537-3.webp,/catalog/views/537-3.webp,/catalog/views/537-4.webp,/catalog/views/537-5.webp'
  THEN '## [5] Cảm biến AimPoint dưới thân chuột
ROG Strix Impact III không dây có cảm biến quang 36000 DPI. Đầu thu 2,4 GHz phục vụ PC chơi game, còn Bluetooth thuận tiện khi làm việc trên laptop.

## [2] 36000 DPI
Độ nhạy của ASUS ROG Strix Impact III là 36000 DPI. Để giữ cảm giác ngắm nhất quán, hãy cố định DPI rồi chỉnh độ nhạy ngay trong từng trò chơi.

## [3] Khối lượng 57 g
Với trọng lượng 57 g, chuột kết nối qua Bluetooth, không dây 2,4 GHz. Khi mang theo máy, kiểm tra kiểu kết nối giúp bạn chuẩn bị đúng phụ kiện.' ELSE description END,
  specs = CASE WHEN specs = 'Cảm biến: ROG AimPoint (optical);Độ nhạy: 36000 DPI;Kết nối: Bluetooth, không dây 2,4 GHz;Số nút bấm: 2 nút trái phải + 2 nút bấm tiếp theo/quay lại;Khối lượng: 57 g;Tần số phản hồi: 1000 Hz;Đèn LED: RGB;Switch: ROG 70M Mechanical Switch;Ứng dụng điều khiển: Armoury Crate;Loại pin: Pin AA hoặc Pin AAA;Tương thích: Windows;Feet: PTFE 100%;Sản xuất tại: Trung Quốc'
  THEN 'Cảm biến: ROG AimPoint (optical);Độ nhạy: 36000 DPI;Kết nối: Bluetooth, không dây 2,4 GHz;Số nút bấm: 2 nút trái phải + 2 nút bấm tiếp theo/quay lại;Khối lượng: 57 g;Tần số phản hồi: 1000 Hz;Đèn LED: RGB;Switch: ROG 70M Mechanical Switch;Ứng dụng điều khiển: Armoury Crate;Loại pin: Pin AA hoặc Pin AAA;Tương thích: Windows;Feet: PTFE 100%;Sản xuất tại: Trung Quốc;Nguồn: Pin AA hoặc AAA;Tên phiên bản: ROG Strix Impact III Wireless' ELSE specs END
WHERE id = 537 AND sku = 'AK-537' AND name = 'ASUS ROG Strix Impact III';

UPDATE products SET
  description = CASE WHEN description = ('ASUS TUF M3 Gen II hỗ trợ độ nhạy 8000 DPI và kết nối Dây cắm USB. Với game cần ngắm chính xác, bạn có thể giảm độ nhạy trong trò chơi để kiểm soát từng chuyển động nhỏ.

DPI và độ nhạy trong game cùng quyết định quãng đường ngắm. Hãy thử một lần rê chuột ngang bàn di và chỉ thay đổi một thông số mỗi lần để tìm thiết lập phù hợp.') AND image='/catalog/538-1.webp' AND gallery='/catalog/538-3.webp,/catalog/views/538-3.webp,/catalog/views/538-4.webp,/catalog/views/538-5.webp'
  THEN '## [3] Bấm nhanh bằng ngón cái
TUF M3 Gen II có hai nút hông ở phía trái thân chuột. Gán chúng cho thao tác đổi vật phẩm để tay còn lại tiếp tục giữ phím di chuyển.

## [4] 8000 DPI
Độ nhạy của ASUS TUF M3 Gen II là 8000 DPI. Để giữ cảm giác ngắm nhất quán, hãy cố định DPI rồi chỉnh độ nhạy ngay trong từng trò chơi.

## [1] Khối lượng 59 g
Với trọng lượng 59 g, chuột kết nối qua Dây cắm USB. Bạn cần một cổng USB trống trên máy hoặc hub trong tầm dây.' ELSE description END,
  specs = CASE WHEN specs = 'Cảm biến: PAW3318;Độ nhạy: 8000 DPI;Kết nối: Dây cắm USB;Số nút bấm: 2 nút trái phải + 6 nút bấm lập trình được;Khối lượng: 59 g;Tần số phản hồi: 1000 Hz;Đèn LED: RGB;Switch: TTC Gold switch;Ứng dụng điều khiển: Armoury Crate;Tương thích: Windows;Feet: PTFE 100%;Sản xuất tại: Trung Quốc'
  THEN 'Cảm biến: PAW3318;Độ nhạy: 8000 DPI;Kết nối: Dây cắm USB;Số nút bấm: 2 nút trái phải + 6 nút bấm lập trình được;Khối lượng: 59 g;Tần số phản hồi: 1000 Hz;Đèn LED: RGB;Switch: TTC Gold switch;Ứng dụng điều khiển: Armoury Crate;Tương thích: Windows;Feet: PTFE 100%;Sản xuất tại: Trung Quốc' ELSE specs END
WHERE id = 538 AND sku = 'AK-538' AND name = 'ASUS TUF M3 Gen II';

UPDATE products SET
  description = CASE WHEN description = ('Razer Basilisk V3 hỗ trợ độ nhạy 26000 DPI và kết nối Dây cắm USB. Với game cần ngắm chính xác, bạn có thể giảm độ nhạy trong trò chơi để kiểm soát từng chuyển động nhỏ.

DPI và độ nhạy trong game cùng quyết định quãng đường ngắm. Hãy thử một lần rê chuột ngang bàn di và chỉ thay đổi một thông số mỗi lần để tìm thiết lập phù hợp.') AND image='/catalog/539-1.webp' AND gallery='/catalog/539-3.webp,/catalog/views/539-3.webp,/catalog/views/539-4.webp,/catalog/views/539-5.webp'
  THEN '## [4] Chuyển giữa cuộn nhanh và cuộn từng nấc
Basilisk V3 có bánh xe HyperScroll để chuyển từ lướt danh sách dài sang chọn chính xác từng mục. Phần tựa ngón cái hỗ trợ giữ chuột khi rê ngang.

## [2] 26000 DPI
Độ nhạy của Razer Basilisk V3 là 26000 DPI. Để giữ cảm giác ngắm nhất quán, hãy cố định DPI rồi chỉnh độ nhạy ngay trong từng trò chơi.

## [5] Khối lượng 101 g
Với trọng lượng 101 g, chuột kết nối qua Dây cắm USB. Bạn cần một cổng USB trống trên máy hoặc hub trong tầm dây.' ELSE description END,
  specs = CASE WHEN specs = 'Cảm biến: Razer™ Focus+;Độ nhạy: 26000 DPI;Kết nối: Dây cắm USB;Số nút bấm: 1 + 10 nút;Khối lượng: 101 g;Tần số phản hồi: 125/500/1000 Hz (wired);Đèn LED: RGB 16.8 triệu màu;Switch: Optical Mouse Switch 2nd-gen;Ứng dụng điều khiển: Razer Synapse 3;Tương thích: Windows;Feet: PTFE;Thiết kế & Công thái học: Công thái học tay phải;Tính năng đặc biệt: HyperScroll tilt wheel;Sản xuất tại: Trung Quốc'
  THEN 'Cảm biến: Razer™ Focus+;Độ nhạy: 26000 DPI;Kết nối: Dây cắm USB;Số nút bấm: 1 + 10 nút;Khối lượng: 101 g;Tần số phản hồi: 125/500/1000 Hz (wired);Đèn LED: RGB 16.8 triệu màu;Switch: Optical Mouse Switch 2nd-gen;Ứng dụng điều khiển: Razer Synapse 3;Tương thích: Windows;Feet: PTFE;Thiết kế & Công thái học: Công thái học tay phải;Tính năng đặc biệt: HyperScroll tilt wheel;Sản xuất tại: Trung Quốc' ELSE specs END
WHERE id = 539 AND sku = 'AK-539' AND name = 'Razer Basilisk V3';

UPDATE products SET
  description = CASE WHEN description = ('Logitech G304 hỗ trợ độ nhạy 12000 DPI và kết nối Đầu thu USB Receiver. Với game cần ngắm chính xác, bạn có thể giảm độ nhạy trong trò chơi để kiểm soát từng chuyển động nhỏ.

DPI và độ nhạy trong game cùng quyết định quãng đường ngắm. Hãy thử một lần rê chuột ngang bàn di và chỉ thay đổi một thông số mỗi lần để tìm thiết lập phù hợp.') AND image='/catalog/540-1.webp' AND gallery='/catalog/540-2.webp,/catalog/540-3.webp,/catalog/views/540-4.webp,/catalog/views/540-5.webp'
  THEN '## [4] Không dây bằng một viên AA
G304 dùng đầu thu USB và pin rời nên có thể thay pin giữa các buổi chơi. Sáu nút có thể được thiết lập qua phần mềm G HUB.

## [3] 12000 DPI
Độ nhạy của Logitech G304 là 12000 DPI. Để giữ cảm giác ngắm nhất quán, hãy cố định DPI rồi chỉnh độ nhạy ngay trong từng trò chơi.

## [2] Khối lượng 99 g
Với trọng lượng 99 g, chuột kết nối qua Đầu thu USB Receiver. Khi mang theo máy, kiểm tra kiểu kết nối giúp bạn chuẩn bị đúng phụ kiện.' ELSE description END,
  specs = CASE WHEN specs = 'Độ nhạy: 12000 DPI;Kết nối: Đầu thu USB Receiver;Số nút bấm: 6;Khối lượng: 99 g;Ứng dụng điều khiển: G HUB;Loại pin: 1 viên pin AA;Tương thích: ChromeOS, Windows;Loại chuột: Gaming, Không dây;Sản xuất tại: Việt Nam'
  THEN 'Độ nhạy: 12000 DPI;Kết nối: Đầu thu USB Receiver;Số nút bấm: 6;Khối lượng: 99 g;Ứng dụng điều khiển: G HUB;Loại pin: 1 viên pin AA;Tương thích: ChromeOS, Windows;Loại chuột: Gaming, Không dây;Sản xuất tại: Việt Nam;Cảm biến: HERO' ELSE specs END
WHERE id = 540 AND sku = 'AK-540' AND name = 'Logitech G304';

UPDATE products SET
  description = CASE WHEN description = ('Corsair Katar PRO hỗ trợ độ nhạy 12400 DPI và kết nối Dây cắm USB. Với game cần ngắm chính xác, bạn có thể giảm độ nhạy trong trò chơi để kiểm soát từng chuyển động nhỏ.

DPI và độ nhạy trong game cùng quyết định quãng đường ngắm. Hãy thử một lần rê chuột ngang bàn di và chỉ thay đổi một thông số mỗi lần để tìm thiết lập phù hợp.') AND image='/catalog/541-1.webp' AND gallery='/catalog/541-3.webp,/catalog/views/541-3.webp,/catalog/views/541-4.webp,/catalog/views/541-5.webp'
  THEN '## [3] Thân 69 g cho thao tác nhấc chuột
Katar PRO phù hợp với người đặt độ nhạy thấp và thường nhấc chuột về giữa bàn di. Cáp USB cấp điện trực tiếp để giữ thân nhẹ.

## [2] 12400 DPI
Độ nhạy của Corsair Katar PRO là 12400 DPI. Để giữ cảm giác ngắm nhất quán, hãy cố định DPI rồi chỉnh độ nhạy ngay trong từng trò chơi.

## [5] Khối lượng 69 g
Với trọng lượng 69 g, chuột kết nối qua Dây cắm USB. Bạn cần một cổng USB trống trên máy hoặc hub trong tầm dây.' ELSE description END,
  specs = CASE WHEN specs = 'Độ nhạy: 12400 DPI;Kết nối: Dây cắm USB;Khối lượng: 69 g;Đèn LED: RGB;Ứng dụng điều khiển: iCUE;Tương thích: Windows;Loại chuột: Có dây, Gaming;Độ dài dây/Khoảng cách kết nối: Dây dài 180 cm;Sản xuất tại: Trung Quốc'
  THEN 'Độ nhạy: 12400 DPI;Kết nối: Dây cắm USB;Khối lượng: 69 g;Đèn LED: RGB;Ứng dụng điều khiển: iCUE;Tương thích: Windows;Loại chuột: Có dây, Gaming;Độ dài dây/Khoảng cách kết nối: Dây dài 180 cm;Sản xuất tại: Trung Quốc;Số nút: 6' ELSE specs END
WHERE id = 541 AND sku = 'AK-541' AND name = 'Corsair Katar PRO';

UPDATE products SET
  description = CASE WHEN description = ('Corsair Harpoon RGB hỗ trợ độ nhạy 10000 DPI và kết nối Bluetooth, Dây cắm USB, Đầu thu USB Receiver. Với game cần ngắm chính xác, bạn có thể giảm độ nhạy trong trò chơi để kiểm soát từng chuyển động nhỏ.

DPI và độ nhạy trong game cùng quyết định quãng đường ngắm. Hãy thử một lần rê chuột ngang bàn di và chỉ thay đổi một thông số mỗi lần để tìm thiết lập phù hợp.') AND image='/catalog/542-1.webp' AND gallery='/catalog/542-2.webp,/catalog/542-3.webp,/catalog/views/542-4.webp,/catalog/views/542-5.webp'
  THEN '## [5] Ba cách dùng một con chuột
Harpoon RGB cho phép dùng dây, đầu thu USB hoặc Bluetooth. Bạn có thể để đầu thu ở máy bàn và ghép Bluetooth với laptop công việc.

## [2] 10000 DPI
Độ nhạy của Corsair Harpoon RGB là 10000 DPI. Để giữ cảm giác ngắm nhất quán, hãy cố định DPI rồi chỉnh độ nhạy ngay trong từng trò chơi.

## [1] Khối lượng 99 g
Với trọng lượng 99 g, chuột kết nối qua Bluetooth, Dây cắm USB, Đầu thu USB Receiver. Bạn cần một cổng USB trống trên máy hoặc hub trong tầm dây.' ELSE description END,
  specs = CASE WHEN specs = 'Độ nhạy: 10000 DPI;Kết nối: Bluetooth, Dây cắm USB, Đầu thu USB Receiver;Khối lượng: 99 g;Đèn LED: RGB;Ứng dụng điều khiển: iCUE;Loại pin: Pin sạc;Tương thích: Windows;Loại chuột: Bluetooth, Không dây;Cổng sạc: Micro USB;Sản xuất tại: Trung Quốc'
  THEN 'Độ nhạy: 10000 DPI;Kết nối: Bluetooth, Dây cắm USB, Đầu thu USB Receiver;Khối lượng: 99 g;Đèn LED: RGB;Ứng dụng điều khiển: iCUE;Loại pin: Pin sạc;Tương thích: Windows;Loại chuột: Bluetooth, Không dây;Cổng sạc: Micro USB;Sản xuất tại: Trung Quốc;Phần mềm: Corsair iCUE' ELSE specs END
WHERE id = 542 AND sku = 'AK-542' AND name = 'Corsair Harpoon RGB';

UPDATE products SET
  description = CASE WHEN description = ('Màn hình Full HD nằm giữa hai cụm điều khiển, giúp chơi game PC mà không cần đặt máy trên bàn. Bộ nhớ LPDDR5 chạy ở chế độ kênh đôi.

Ổ SSD M.2 2280 có dung lượng 512 GB. Hãy kiểm tra dung lượng yêu cầu của các tựa game lớn trước khi cài.

Dung lượng khả dụng sau khi cài hệ thống sẽ thấp hơn bộ nhớ danh định. Hãy chừa chỗ cho bản cập nhật và kiểm tra cách đồng bộ dữ liệu lưu trước khi gỡ trò chơi để chuyển sang tựa khác.') AND image='/catalog/349-1.webp' AND gallery='/catalog/349-2.webp,/catalog/349-3.webp,/catalog/views/349-4.webp,/catalog/views/349-5.webp'
  THEN '## [2] Thư viện PC trong hai tay
ROG Xbox Ally dùng Ryzen Z2 A và bộ nhớ dùng chung 16 GB. Hai báng cầm nhô ra hai bên giúp bạn giữ máy khi điều khiển bằng cần analog.

## [4] AMD Radeon
AMD Ryzen Z2 A phối hợp với đồ họa AMD Radeon và 16 GB RAM. Dung lượng này phục vụ các tác vụ đang chạy, tách biệt với không gian cài trò chơi.

## [5] Windows 11 Home
Trên ASUS ROG Xbox Ally RC73YA-NH002W, hệ thống Windows 11 Home sử dụng một phần ổ 512 GB. Hãy kiểm tra dung lượng còn trống trước khi tải thêm gói ngôn ngữ và bản cập nhật.' ELSE description END,
  specs = CASE WHEN specs = 'CPU: AMD Ryzen Z2 A;Đồ họa: AMD Radeon;RAM: 16 GB;Loại RAM: LPDDR5;SSD: 512 GB;Màn hình: 7 inch;Độ phân giải: 1920 × 1080;Độ sáng: 500 nit;Tỷ lệ: 16:9;GPU: AMD Radeon™ Graphics;Ổ cứng: 512GB PCIe® 4.0 NVMe™ M.2 SSD (1 slot 2280);AURA SYNC: Có;Wifi: Wi-Fi 6E(802.11ax) (Triple band) (2*2);Bluetooth: Bluetooth 5.2;Bảo mật: Fingerprint Sensor Microsoft Pluton security processor;Hệ điều hành: Windows 11 Home;Pin: 60WHrs, 4S1P, 4-cell Li-ion;Trọng lượng: 670 g (1.48 lbs);Màu sắc: White;Kích thước: 29.0 x 12.1 x 2.75 ~ 5.09 cm'
  THEN 'CPU: AMD Ryzen Z2 A;Đồ họa: AMD Radeon;RAM: 16 GB;Loại RAM: LPDDR5;SSD: 512 GB;Màn hình: 7 inch;Độ phân giải: 1920 × 1080;Độ sáng: 500 nit;Tỷ lệ: 16:9;GPU: AMD Radeon™ Graphics;Ổ cứng: 512GB PCIe® 4.0 NVMe™ M.2 SSD (1 slot 2280);AURA SYNC: Có;Wifi: Wi-Fi 6E(802.11ax) (Triple band) (2*2);Bluetooth: Bluetooth 5.2;Bảo mật: Fingerprint Sensor Microsoft Pluton security processor;Hệ điều hành: Windows 11 Home;Pin: 60 Wh;Trọng lượng: 670 g (1.48 lbs);Màu sắc: White;Kích thước: 29.0 x 12.1 x 2.75 ~ 5.09 cm;Tần số: 120 Hz' ELSE specs END
WHERE id = 349 AND sku = 'AK-349' AND name = 'ASUS ROG Xbox Ally RC73YA-NH002W';

UPDATE products SET
  description = CASE WHEN description = ('Màn hình cảm ứng tỷ lệ 16:10 dành thêm chiều cao cho bản đồ và bảng điều khiển. Bộ nhớ 32 GB được chia sẻ giữa các ứng dụng và đồ họa tích hợp.

SSD 1 TB cung cấp chỗ cho nhiều trò chơi. Bạn có thể điều chỉnh mức đồ họa để ưu tiên thời lượng sử dụng khi di chuyển.

Dung lượng khả dụng sau khi cài hệ thống sẽ thấp hơn bộ nhớ danh định. Hãy chừa chỗ cho bản cập nhật và kiểm tra cách đồng bộ dữ liệu lưu trước khi gỡ trò chơi để chuyển sang tựa khác.') AND image='/catalog/350-1.webp' AND gallery='/catalog/350-2.webp,/catalog/350-3.webp,/catalog/views/350-4.webp,/catalog/views/350-5.webp'
  THEN '## [2] 32 GB bộ nhớ cho hệ đồ họa tích hợp
Claw 8 AI+ ghép Core Ultra 7 258V với Arc 140V. Bộ nhớ LPDDR5X được chia sẻ giữa trò chơi, hệ điều hành và phần đồ họa.

## [4] Intel Arc 140V
Core Ultra 7 258V phối hợp với đồ họa Intel Arc 140V và 32 GB RAM. Dung lượng này phục vụ các tác vụ đang chạy, tách biệt với không gian cài trò chơi.

## [5] Windows 11 Home
Trên MSI Claw 8 AI+ A2VM-079VN, hệ thống Windows 11 Home sử dụng một phần ổ 1 TB. Hãy kiểm tra dung lượng còn trống trước khi tải thêm gói ngôn ngữ và bản cập nhật.' ELSE description END,
  specs = CASE WHEN specs = 'CPU: Core Ultra 7 258V;Đồ họa: Intel Arc 140V;RAM: 32 GB;Loại RAM: LPDDR5X;SSD: 1 TB;Màn hình: 8 inch;Độ phân giải: 1920 × 1200;Tần số: 120 Hz;Độ sáng: 500 nit;Ổ lưu trữ: 1TB M.2 2230 SSD slot (NVMe PCIe Gen4);Card đồ họa: Up to Intel® Arc™ 140V GPU;Cổng giao tiếp: 1x Micro SD Card Reader 2x Thunderbolt™ 4 (DisplayPort™/ Power Delivery 3.0);Audio: 2x 2W Speaker 1x Mic-in/Headphone-out Combo Jack;Wifi: Wi-Fi 7;Bluetooth: Bluetooth 5.4;Hệ điều hành: Windows 11 Home;Pin: 80 Battery (Whr) 6 Cell, 65W PD adapter;Trọng lượng: 795g;Màu sắc: Sandstorm;Kích thước: 299 x 126 x 24mm'
  THEN 'CPU: Core Ultra 7 258V;Đồ họa: Intel Arc 140V;RAM: 32 GB;Loại RAM: LPDDR5X;SSD: 1 TB;Màn hình: 8 inch;Độ phân giải: 1920 × 1200;Tần số: 120 Hz;Độ sáng: 500 nit;Ổ lưu trữ: 1TB M.2 2230 SSD slot (NVMe PCIe Gen4);Card đồ họa: Up to Intel® Arc™ 140V GPU;Cổng giao tiếp: 1x Micro SD Card Reader 2x Thunderbolt™ 4 (DisplayPort™/ Power Delivery 3.0);Audio: 2x 2W Speaker 1x Mic-in/Headphone-out Combo Jack;Wifi: Wi-Fi 7;Bluetooth: Bluetooth 5.4;Hệ điều hành: Windows 11 Home;Pin: 80 Battery (Whr) 6 Cell, 65W PD adapter;Trọng lượng: 795g;Màu sắc: Sandstorm;Kích thước: 299 x 126 x 24mm' ELSE specs END
WHERE id = 350 AND sku = 'AK-350' AND name = 'MSI Claw 8 AI+ A2VM-079VN';

UPDATE products SET
  description = CASE WHEN description = ('MSI Claw A8 BZ2EM-008VN sử dụng bộ xử lý AMD Ryzen Z2 Extreme cùng đồ họa Radeon và bộ nhớ 24 GB. Hãy đối chiếu thư viện trò chơi trên nền tảng này và dung lượng cài đặt trước khi chọn phiên bản máy.

Dung lượng khả dụng sau khi cài hệ thống sẽ thấp hơn bộ nhớ danh định. Hãy chừa chỗ cho bản cập nhật và kiểm tra cách đồng bộ dữ liệu lưu trước khi gỡ trò chơi để chuyển sang tựa khác.') AND image='/catalog/543-1.webp' AND gallery='/catalog/543-2.webp,/catalog/543-3.webp,/catalog/views/543-4.webp,/catalog/views/543-5.webp'
  THEN '## [5] Chơi game trên khung 8 inch
Claw A8 dùng Ryzen Z2 Extreme cùng màn hình 1920 × 1200. Chiều cao hiển thị bổ sung hữu ích với các trò chơi có nhiều thanh công cụ.

## [3] Radeon
AMD Ryzen Z2 Extreme phối hợp với đồ họa Radeon và 24 GB RAM. Dung lượng này phục vụ các tác vụ đang chạy, tách biệt với không gian cài trò chơi.

## [1] Windows 11
Trên MSI Claw A8 BZ2EM-008VN, hệ thống Windows 11 sử dụng một phần ổ 1 TB SSD. Hãy kiểm tra dung lượng còn trống trước khi tải thêm gói ngôn ngữ và bản cập nhật.' ELSE description END,
  specs = CASE WHEN specs = 'CPU: AMD Ryzen Z2 Extreme;Đồ họa: Radeon;RAM: 24 GB;Lưu trữ: 1 TB SSD;Màn hình hoặc đầu ra: 8 inch 1920 × 1200;Dạng máy: Cầm tay;Hệ điều hành: Windows 11;Ổ lưu trữ: 1TB NVMe PCIe Gen4x4 SSD ( Tổng 1 khe);Card đồ họa: AMD Radeon™ 890M;Màn hình: 8" FHD+ (1920x1200), 120Hz, hỗ trợ VRR, IPS-level;Audio: 2x 2W Speaker 1x Mic-in/Headphone-out Combo Jack;Wifi: Wi-Fi 7;Bluetooth: Bluetooth 5.4;Pin: 4 cell / 80 Whr 65W chuẩn Power Delivery;Trọng lượng: 765g;Màu sắc: Trắng;Kích thước: 299.5 x 126.2 x 24.0mm'
  THEN 'CPU: AMD Ryzen Z2 Extreme;Đồ họa: Radeon;RAM: 24 GB;Lưu trữ: 1 TB SSD;Màn hình hoặc đầu ra: 8 inch 1920 × 1200;Dạng máy: Cầm tay;Hệ điều hành: Windows 11;Ổ lưu trữ: 1TB NVMe PCIe Gen4x4 SSD ( Tổng 1 khe);Card đồ họa: AMD Radeon™ 890M;Màn hình: 8" FHD+ (1920x1200), 120Hz, hỗ trợ VRR, IPS-level;Audio: 2x 2W Speaker 1x Mic-in/Headphone-out Combo Jack;Wifi: Wi-Fi 7;Bluetooth: Bluetooth 5.4;Pin: 4 cell / 80 Whr 65W chuẩn Power Delivery;Trọng lượng: 765g;Màu sắc: Trắng;Kích thước: 299.5 x 126.2 x 24.0mm' ELSE specs END
WHERE id = 543 AND sku = 'AK-543' AND name = 'MSI Claw A8 BZ2EM-008VN';

UPDATE products SET
  description = CASE WHEN description = ('MSI Claw A1M sử dụng bộ xử lý Intel Core Ultra cùng đồ họa Intel Arc và bộ nhớ 16 GB. Hãy đối chiếu thư viện trò chơi trên nền tảng này và dung lượng cài đặt trước khi chọn phiên bản máy.

Dung lượng khả dụng sau khi cài hệ thống sẽ thấp hơn bộ nhớ danh định. Hãy chừa chỗ cho bản cập nhật và kiểm tra cách đồng bộ dữ liệu lưu trước khi gỡ trò chơi để chuyển sang tựa khác.') AND image='/catalog/544-1.webp' AND gallery='/catalog/544-2.webp,/catalog/544-3.webp,/catalog/views/544-4.webp,/catalog/views/544-5.webp'
  THEN '## [3] Windows trong thân máy 7 inch
MSI Claw A1M cho phép cài các trình khởi chạy game PC trên Windows 11. Tấm nền Full HD 120 Hz hợp với game nhẹ có tốc độ khung hình cao.

## [4] Intel Arc
Intel Core Ultra phối hợp với đồ họa Intel Arc và 16 GB RAM. Dung lượng này phục vụ các tác vụ đang chạy, tách biệt với không gian cài trò chơi.

## [5] Windows 11
Trên MSI Claw A1M, hệ thống Windows 11 sử dụng một phần ổ SSD M.2. Hãy kiểm tra dung lượng còn trống trước khi tải thêm gói ngôn ngữ và bản cập nhật.' ELSE description END,
  specs = CASE WHEN specs = 'CPU: Intel Core Ultra;Đồ họa: Intel Arc;RAM: 16 GB;Lưu trữ: SSD M.2;Màn hình hoặc đầu ra: 7 inch Full HD;Dạng máy: Cầm tay;Hệ điều hành: Windows 11;Tần số quét: 120 Hz;Độ phân giải: 1920 × 1080;Pin: 53 Wh'
  THEN 'CPU: Intel Core Ultra;Đồ họa: Intel Arc;RAM: 16 GB;Lưu trữ: SSD M.2;Màn hình hoặc đầu ra: 7 inch Full HD;Dạng máy: Cầm tay;Hệ điều hành: Windows 11;Tần số quét: 120 Hz;Độ phân giải: 1920 × 1080;Pin: 53 Wh' ELSE specs END
WHERE id = 544 AND sku = 'AK-544' AND name = 'MSI Claw A1M';

UPDATE products SET
  description = CASE WHEN description = ('Lenovo Legion Go sử dụng bộ xử lý AMD Ryzen Z1 Extreme cùng đồ họa Radeon và bộ nhớ 16 GB. Hãy đối chiếu thư viện trò chơi trên nền tảng này và dung lượng cài đặt trước khi chọn phiên bản máy.

Dung lượng khả dụng sau khi cài hệ thống sẽ thấp hơn bộ nhớ danh định. Hãy chừa chỗ cho bản cập nhật và kiểm tra cách đồng bộ dữ liệu lưu trước khi gỡ trò chơi để chuyển sang tựa khác.') AND image='/catalog/545-1.webp' AND gallery='/catalog/545-2.webp,/catalog/545-3.webp,/catalog/views/545-4.webp,/catalog/views/545-5.webp'
  THEN '## [4] Tháo tay cầm và đặt máy lên bàn
Legion Go có chân chống sau lưng cùng hai tay cầm tháo rời. Bạn có thể đặt màn hình 8,8 inch trên bàn thay vì giữ toàn bộ trọng lượng trên tay.

## [5] Radeon
AMD Ryzen Z1 Extreme phối hợp với đồ họa Radeon và 16 GB RAM. Dung lượng này phục vụ các tác vụ đang chạy, tách biệt với không gian cài trò chơi.

## [1] Windows 11
Trên Lenovo Legion Go, hệ thống Windows 11 sử dụng một phần ổ SSD M.2. Hãy kiểm tra dung lượng còn trống trước khi tải thêm gói ngôn ngữ và bản cập nhật.' ELSE description END,
  specs = CASE WHEN specs = 'CPU: AMD Ryzen Z1 Extreme;Đồ họa: Radeon;RAM: 16 GB;Lưu trữ: SSD M.2;Màn hình hoặc đầu ra: 8,8 inch 2560 × 1600;Dạng máy: Cầm tay;Hệ điều hành: Windows 11;Ổ cứng: 512GB PCIe® 4.0 NVMe™ M.2 SSD (2242);Audio: Stereo speakers, 2W x2, High Definition (HD) Audio;Chuẩn WIFI: AMD Wi-Fi® 6E RZ616, 802.11ax (2x2);Bluetooth: v5.3;Pin: Integrated Li-Polymer 49.2Wh;Sạc: 65W USB-C® (3-pin) AC adapter, supports PD 3.0, 100-240V, 50-60Hz;Màu sắc: Shadow black'
  THEN 'CPU: AMD Ryzen Z1 Extreme;Đồ họa: Radeon;RAM: 16 GB;Lưu trữ: SSD M.2;Màn hình hoặc đầu ra: 8,8 inch 2560 × 1600;Dạng máy: Cầm tay;Hệ điều hành: Windows 11;Ổ cứng: 512GB PCIe® 4.0 NVMe™ M.2 SSD (2242);Audio: Stereo speakers, 2W x2, High Definition (HD) Audio;Chuẩn WIFI: AMD Wi-Fi® 6E RZ616, 802.11ax (2x2);Bluetooth: v5.3;Pin: 49,2 Wh;Sạc: 65W USB-C® (3-pin) AC adapter, supports PD 3.0, 100-240V, 50-60Hz;Màu sắc: Shadow black;Tần số: 144 Hz' ELSE specs END
WHERE id = 545 AND sku = 'AK-545' AND name = 'Lenovo Legion Go';

UPDATE products SET
  description = CASE WHEN description = ('Sony PlayStation 5 Slim CFI-2018A sử dụng bộ xử lý AMD Zen 2, 8 nhân cùng đồ họa AMD RDNA 2 và bộ nhớ 16 GB GDDR6. Hãy đối chiếu thư viện trò chơi trên nền tảng này và dung lượng cài đặt trước khi chọn phiên bản máy.

Dung lượng khả dụng sau khi cài hệ thống sẽ thấp hơn bộ nhớ danh định. Hãy chừa chỗ cho bản cập nhật và kiểm tra cách đồng bộ dữ liệu lưu trước khi gỡ trò chơi để chuyển sang tựa khác.') AND image='/catalog/546-1.webp' AND gallery='/catalog/546-2.webp,/catalog/546-3.webp,/catalog/views/546-4.webp,/catalog/views/546-5.webp'
  THEN '## [2] Bản Slim có ổ đọc đĩa
PS5 Slim CFI-2018A có phần ổ đĩa nhô ra một bên thân. SSD 1 TB lưu dữ liệu cài đặt của cả trò chơi mua trên đĩa lẫn bản tải về.

## [3] AMD RDNA 2
AMD Zen 2, 8 nhân phối hợp với đồ họa AMD RDNA 2 và 16 GB GDDR6 RAM. Dung lượng này phục vụ các tác vụ đang chạy, tách biệt với không gian cài trò chơi.

## [5] PS5
Trên Sony PlayStation 5 Slim CFI-2018A, hệ thống PS5 sử dụng một phần ổ 1 TB SSD. Hãy kiểm tra dung lượng còn trống trước khi tải thêm gói ngôn ngữ và bản cập nhật.' ELSE description END,
  specs = CASE WHEN specs = 'CPU: AMD Zen 2, 8 nhân;Đồ họa: AMD RDNA 2;RAM: 16 GB GDDR6;Lưu trữ: 1 TB SSD;Màn hình hoặc đầu ra: HDMI;Dạng máy: Console có ổ đĩa;Hệ điều hành: PS5;Kích thước: 358 x 96 x 216 mm;Màu sắc: Trắng;Model: CFI-2018A 01;Phiên bản: Slim;Số tay cầm đi kèm: 1 cái;Tay cầm đi kèm: DualSense;Trọng lượng: 3.2 kg;Ổ cứng: 1TB;Card đồ họa: AMD Radeon RDNA 2;Ổ đĩa: Ultra HD Blu-ray;Audio: "Tempest” 3D AudioTech;Cổng kết nối: HDMI 2.1 USB-A USB-C;Kích thước: 35.8cm x 9,6cm x 21.6cm (Bản ổ đĩa)'
  THEN 'CPU: AMD Zen 2, 8 nhân;Đồ họa: AMD RDNA 2;RAM: 16 GB GDDR6;Lưu trữ: 1 TB SSD;Màn hình hoặc đầu ra: HDMI;Dạng máy: Console có ổ đĩa;Hệ điều hành: PS5;Kích thước: 358 x 96 x 216 mm;Màu sắc: Trắng;Model: CFI-2018A 01;Phiên bản: Slim;Số tay cầm đi kèm: 1 cái;Tay cầm đi kèm: DualSense;Trọng lượng: 3.2 kg;Ổ cứng: 1TB;Card đồ họa: AMD Radeon RDNA 2;Ổ đĩa: Ultra HD Blu-ray;Audio: "Tempest” 3D AudioTech;Cổng kết nối: HDMI 2.1 USB-A USB-C;Kích thước: 35.8cm x 9,6cm x 21.6cm (Bản ổ đĩa);Ổ quang: Ultra HD Blu-ray;Wi-Fi: Wi-Fi 6' ELSE specs END
WHERE id = 546 AND sku = 'AK-546' AND name = 'Sony PlayStation 5 Slim CFI-2018A';

UPDATE products SET
  description = CASE WHEN description = ('Sony PlayStation 5 Standard CFI-1018A sử dụng bộ xử lý AMD Zen 2, 8 nhân cùng đồ họa AMD RDNA 2 và bộ nhớ 16 GB GDDR6. Hãy đối chiếu thư viện trò chơi trên nền tảng này và dung lượng cài đặt trước khi chọn phiên bản máy.

Dung lượng khả dụng sau khi cài hệ thống sẽ thấp hơn bộ nhớ danh định. Hãy chừa chỗ cho bản cập nhật và kiểm tra cách đồng bộ dữ liệu lưu trước khi gỡ trò chơi để chuyển sang tựa khác.') AND image='/catalog/547-1.webp' AND gallery='/catalog/547-2.webp,/catalog/views/547-3.webp,/catalog/views/547-4.webp,/catalog/views/547-5.webp'
  THEN '## [4] Hai cách đặt máy trên kệ TV
PS5 Standard CFI-1018A có thể đặt ngang hoặc đứng với chân đế đúng chiều. Hãy đo chiều sâu của kệ và tính cả phần nhô ra của đầu cáp HDMI.

## [3] Bộ nhớ hợp nhất GDDR6
PS5 bản tiêu chuẩn sử dụng 16 GB GDDR6 cho CPU Zen 2 và GPU RDNA 2. Dữ liệu đang dựng nằm trong vùng nhớ này, còn tệp cài đặt được lưu trên SSD 825 GB.

## [5] PS5
Trên Sony PlayStation 5 Standard CFI-1018A, hệ thống PS5 sử dụng một phần ổ 825 GB SSD. Hãy kiểm tra dung lượng còn trống trước khi tải thêm gói ngôn ngữ và bản cập nhật.' ELSE description END,
  specs = CASE WHEN specs = 'CPU: AMD Zen 2, 8 nhân;Đồ họa: AMD RDNA 2;RAM: 16 GB GDDR6;Lưu trữ: 825 GB SSD;Màn hình hoặc đầu ra: HDMI;Dạng máy: Console có ổ đĩa;Hệ điều hành: PS5;Bộ nhớ trong: 825GB;Hiệu năng GPU: 10.28 TFLOPS;Jack tai nghe: 3.5 mm;Phiên bản: Standard Edition;Tốc độ CPU: 3.5 Ghz;Độ phân giải hỗ trợ: 4K, 8K'
  THEN 'CPU: AMD Zen 2, 8 nhân;Đồ họa: AMD RDNA 2;RAM: 16 GB GDDR6;Lưu trữ: 825 GB SSD;Màn hình hoặc đầu ra: HDMI;Dạng máy: Console có ổ đĩa;Hệ điều hành: PS5;Bộ nhớ trong: 825GB;Hiệu năng GPU: 10.28 TFLOPS;Jack tai nghe: 3.5 mm;Phiên bản: Standard Edition;Tốc độ CPU: 3.5 Ghz;Độ phân giải hỗ trợ: 4K, 8K;Ổ quang: Ultra HD Blu-ray;Wi-Fi: Wi-Fi 6' ELSE specs END
WHERE id = 547 AND sku = 'AK-547' AND name = 'Sony PlayStation 5 Standard CFI-1018A';

UPDATE products SET
  description = CASE WHEN description = ('Valve Steam Deck OLED 512GB sử dụng bộ xử lý AMD Zen 2, 4 nhân cùng đồ họa AMD RDNA 2 và bộ nhớ 16 GB LPDDR5. Hãy đối chiếu thư viện trò chơi trên nền tảng này và dung lượng cài đặt trước khi chọn phiên bản máy.

Dung lượng khả dụng sau khi cài hệ thống sẽ thấp hơn bộ nhớ danh định. Hãy chừa chỗ cho bản cập nhật và kiểm tra cách đồng bộ dữ liệu lưu trước khi gỡ trò chơi để chuyển sang tựa khác.') AND image='/catalog/548-1.webp' AND gallery='/catalog/548-2.webp,/catalog/views/548-3.webp,/catalog/views/548-4.webp,/catalog/views/548-5.webp'
  THEN '## [4] Màu đen trên màn hình OLED cầm tay
Steam Deck OLED 512 GB có màn hình 7,4 inch 90 Hz. Trong game có nhiều vùng tối, điểm ảnh tự phát sáng giữ ranh giới rõ giữa hậu cảnh và chi tiết sáng.

## [1] AMD RDNA 2
AMD Zen 2, 4 nhân phối hợp với đồ họa AMD RDNA 2 và 16 GB LPDDR5 RAM. Dung lượng này phục vụ các tác vụ đang chạy, tách biệt với không gian cài trò chơi.

## [5] SteamOS
Trên Valve Steam Deck OLED 512GB, hệ thống SteamOS sử dụng một phần ổ 512 GB SSD. Hãy kiểm tra dung lượng còn trống trước khi tải thêm gói ngôn ngữ và bản cập nhật.' ELSE description END,
  specs = CASE WHEN specs = 'CPU: AMD Zen 2, 4 nhân;Đồ họa: AMD RDNA 2;RAM: 16 GB LPDDR5;Lưu trữ: 512 GB SSD;Màn hình hoặc đầu ra: OLED 7,4 inch 90 Hz;Dạng máy: Cầm tay;Hệ điều hành: SteamOS;Độ phân giải: 1280 × 800;Pin: 50 Wh;Kết nối: Wi-Fi 6E, Bluetooth 5.3;Khối lượng: Khoảng 640 g'
  THEN 'CPU: AMD Zen 2, 4 nhân;Đồ họa: AMD RDNA 2;RAM: 16 GB LPDDR5;Lưu trữ: 512 GB SSD;Màn hình hoặc đầu ra: OLED 7,4 inch 90 Hz;Dạng máy: Cầm tay;Hệ điều hành: SteamOS;Độ phân giải: 1280 × 800;Pin: 50 Wh;Kết nối: Wi-Fi 6E, Bluetooth 5.3;Khối lượng: Khoảng 640 g;Thẻ nhớ: microSD UHS-I;Cổng: USB-C, jack 3,5 mm' ELSE specs END
WHERE id = 548 AND sku = 'AK-548' AND name = 'Valve Steam Deck OLED 512GB';

UPDATE products SET
  description = CASE WHEN description = ('Thân máy có đáy vuông cạnh 24 cm, thuận tiện đặt cạnh bàn hoặc sát khu vực sinh hoạt. Lưu lượng lọc hạt 360 m³ mỗi giờ phù hợp với phòng cỡ vừa.

Chọn vị trí thoáng cho các mặt hút khí và theo dõi thời điểm thay lõi để duy trì lưu lượng.

Diện tích sử dụng trong thông số là mốc tham khảo khi chọn phòng. Đồ nội thất và cách chia phòng có thể ảnh hưởng đến hiệu quả thực tế. Hãy dành khoảng trống quanh thiết bị để dễ vệ sinh và bảo trì.') AND image='/catalog/351-1.webp' AND gallery='/catalog/351-2.webp,/catalog/351-3.webp,/catalog/views/351-4.webp,/catalog/views/351-5.webp'
  THEN '## [4] Lọc bụi cho phòng 25–43 m²
Air Purifier 4 Lite hút không khí qua các mặt dưới thân và đẩy khí lên phía trên. Chỉ số CADR 360 m³/giờ giúp so sánh khả năng xử lý bụi giữa các phòng.

## [3] Cảm biến bụi mịn PM2.5
Cảm biến theo dõi hạt bụi trong không khí để bạn nhận biết sự thay đổi sau khi mở cửa hoặc bật máy. Lõi lọc hình trụ có thể thay thế khi đến kỳ.

## [2] Thân máy rộng 24 cm
Đáy máy vuông 24 × 24 cm và chiều cao 53,35 cm thuận tiện đặt bên cạnh kệ thấp. Hãy chừa khoảng thoáng quanh cửa hút và phía trên miệng gió.' ELSE description END,
  specs = CASE WHEN specs = 'Diện tích: 25–43 m²;Lưu lượng CADR: 360 m³/giờ;Độ ồn: Tối đa 61 dB(A);Kích thước: 240 × 240 × 533,5 mm;Khối lượng: 4,8 kg;Model: AC-M17-SC;Bộ lọc: Thay thế được;Cảm biến: Bụi mịn PM2.5;Kết nối: Wi-Fi 2,4 GHz'
  THEN 'Diện tích: 25–43 m²;Lưu lượng CADR: 360 m³/giờ;Độ ồn: Tối đa 61 dB(A);Kích thước: 240 × 240 × 533,5 mm;Khối lượng: 4,8 kg;Model: AC-M17-SC;Bộ lọc: Thay thế được;Cảm biến: Bụi mịn PM2.5;Kết nối: Wi-Fi 2,4 GHz;Loại bộ lọc: Lõi trụ;Ứng dụng: Xiaomi Home' ELSE specs END
WHERE id = 351 AND sku = 'AK-351' AND name = 'Xiaomi Smart Air Purifier 4 Lite';

UPDATE products SET
  description = CASE WHEN description = ('Robot có thân tròn đường kính 32,5 cm để di chuyển quanh chân bàn ghế. Chức năng hút và lau giúp duy trì sàn sạch giữa các lần vệ sinh kỹ.

Đo khoảng hở dưới ghế và giường so với chiều cao 98 mm của máy, đồng thời chừa lối trống trước đế sạc.

Diện tích sử dụng trong thông số là mốc tham khảo khi chọn phòng. Đồ nội thất và cách chia phòng có thể ảnh hưởng đến hiệu quả thực tế. Hãy dành khoảng trống quanh thiết bị để dễ vệ sinh và bảo trì.') AND image='/catalog/352-1.webp' AND gallery='/catalog/352-2.webp,/catalog/352-3.webp,/catalog/views/352-4.webp,/catalog/views/352-5.webp'
  THEN '## [3] Lập bản đồ với cụm laser trên nóc
Robot S20 dùng điều hướng LDS để xác định vị trí và chia đường đi. Chiều cao 98 mm là mốc cần đo khi muốn robot đi dưới gầm giường.

## [2] Lực hút tới 5000 Pa
S20 gom bụi vào trong thân máy rộng 325 mm. Đường kính này cũng giúp ước lượng robot có lọt qua hai chân ghế hay cần dọn lối trước khi chạy.

## [5] Pin danh định 3200 mAh
Pin có dung lượng định mức 2900 mAh và điện áp 14,4 V. Qua Xiaomi Home, bạn có thể chia lịch dọn thành từng khu vực để phù hợp với thời gian vắng nhà.' ELSE description END,
  specs = CASE WHEN specs = 'Công suất: 45 W;Pin danh định: 3200 mAh;Pin định mức: 2900 mAh;Điện áp: 14,4 V;Đường kính: 325 mm;Chiều cao: 98 mm;Khối lượng: 3,5 kg;Model: D106;Điện áp sạc: 20 V;Điều hướng: Laser LDS'
  THEN 'Công suất: 45 W;Pin danh định: 3200 mAh;Pin định mức: 2900 mAh;Điện áp: 14,4 V;Đường kính: 325 mm;Chiều cao: 98 mm;Khối lượng: 3,5 kg;Model: D106;Điện áp sạc: 20 V;Điều hướng: Laser LDS;Lực hút tối đa: 5000 Pa;Ứng dụng: Xiaomi Home' ELSE specs END
WHERE id = 352 AND sku = 'AK-352' AND name = 'Xiaomi Robot Vacuum S20';

UPDATE products SET
  description = CASE WHEN description = ('Dreame L10s Ultra Gen 2 có lực hút tối đa 10000 Pa và pin 5200 mAh. Diện tích sử dụng tham khảo là dưới 250m². Khi lên lịch dọn từng phòng, bạn có thể ưu tiên khu vực có nhiều bụi như cửa ra vào.

Diện tích sử dụng trong thông số là mốc tham khảo khi chọn phòng. Đồ nội thất và cách chia phòng có thể ảnh hưởng đến hiệu quả thực tế. Hãy dành khoảng trống quanh thiết bị để dễ vệ sinh và bảo trì.') AND image='/catalog/549-1.webp' AND gallery='/catalog/549-2.webp,/catalog/views/549-3.webp,/catalog/views/549-4.webp,/catalog/views/549-5.webp'
  THEN '## [5] Đưa robot về trạm sau chu trình
L10s Ultra Gen 2 kết hợp lực hút 10000 Pa với trạm chăm sóc giẻ lau. Bạn có thể ưu tiên hút hành lang trước rồi lau phần sàn phòng khách.

## [1] 10000 Pa ở mức cao nhất
Dreame L10s Ultra Gen 2 sử dụng giẻ lau xoay kép. Khi lập lịch dọn, hãy tách khu vực nhiều bụi khỏi những phòng chỉ cần lau nhẹ để điều chỉnh lực hút.

## [4] Chia lịch theo diện tích
Diện tích tham khảo là dưới 250m². Với pin 5200 mAh, thời gian dọn thay đổi theo số lượt đi lại, loại sàn và mức hút đã chọn.' ELSE description END,
  specs = CASE WHEN specs = 'Lực hút tối đa: 10000 Pa;Diện tích sử dụng: Dưới 250m²;Pin: 5200 mAh;Công suất: 75W;Thời gian dùng - sạc: Dùng khoảng 150 phút - Sạc khoảng 4 giờ;Khả năng vượt vật cản: >20 mm;Loại giẻ lau: Giẻ lau xoay kép;Bộ lọc: HEPA 10;Ứng dụng kết nối: Dreamehome, Không giới hạn tài khoản kết nối, Wifi 2.4 GHz;Số bản đồ: 4;Dung tích khoang chứa bụi: 300 ml;Độ ồn: 63 dB;Tự động nâng giẻ lau: 10.5 mm;Tốc độ xoay: 180 vòng/phút;Loại chổi chính: Chổi cao su đơn;Dung tích túi rác trạm: 3.2 lít;Dung tích khoang chứa nước: 4.5 lít chứa nước sạch, 4 lít chứa nước bẩn;Bộ cấp thoát nước tự động: Có hỗ trợ tương thích (không kèm theo máy);Kích thước - Khối lượng robot: Ngang 35 cm - Cao 9.72 cm - Sâu 35 cm - Nặng 4 kg;Kích thước - Khối lượng trạm sạc: Ngang 34 cm - Cao 59 cm - Sâu 45.5 cm - Nặng 9.4 kg'
  THEN 'Lực hút tối đa: 10000 Pa;Diện tích sử dụng: Dưới 250m²;Pin: 5200 mAh;Công suất: 75 W;Thời gian dùng - sạc: Dùng khoảng 150 phút - Sạc khoảng 4 giờ;Khả năng vượt vật cản: >20 mm;Loại giẻ lau: Giẻ lau xoay kép;Bộ lọc: HEPA 10;Ứng dụng kết nối: Dreamehome, Không giới hạn tài khoản kết nối, Wifi 2.4 GHz;Số bản đồ: 4;Dung tích khoang chứa bụi: 300 ml;Độ ồn: 63 dB;Tự động nâng giẻ lau: 10.5 mm;Tốc độ xoay: 180 vòng/phút;Loại chổi chính: Chổi cao su đơn;Dung tích túi rác trạm: 3.2 lít;Dung tích khoang chứa nước: 4.5 lít chứa nước sạch, 4 lít chứa nước bẩn;Bộ cấp thoát nước tự động: Có hỗ trợ tương thích (không kèm theo máy);Kích thước - Khối lượng robot: Ngang 35 cm - Cao 9.72 cm - Sâu 35 cm - Nặng 4 kg;Kích thước - Khối lượng trạm sạc: Ngang 34 cm - Cao 59 cm - Sâu 45.5 cm - Nặng 9.4 kg;Tự giặt giẻ - Sấy khô: Có giặt giẻ, Sấy giẻ: 45°C trong 2 giờ;Điều khiển giọng nói: Amazon Alexa, Google Home, Siri' ELSE specs END
WHERE id = 549 AND sku = 'AK-549' AND name = 'Dreame L10s Ultra Gen 2';

UPDATE products SET
  description = CASE WHEN description = ('Ecovacs Deebot T90 Pro Omni có lực hút tối đa 30000 Pa và pin 4000 mAh - Pin Lithium-ion. Diện tích sử dụng tham khảo là 400m². Khi lên lịch dọn từng phòng, bạn có thể ưu tiên khu vực có nhiều bụi như cửa ra vào.

Diện tích sử dụng trong thông số là mốc tham khảo khi chọn phòng. Đồ nội thất và cách chia phòng có thể ảnh hưởng đến hiệu quả thực tế. Hãy dành khoảng trống quanh thiết bị để dễ vệ sinh và bảo trì.') AND image='/catalog/550-1.webp' AND gallery='/catalog/550-2.webp,/catalog/550-3.webp,/catalog/views/550-4.webp,/catalog/views/550-5.webp'
  THEN '## [4] Con lăn lau dưới thân máy
DEEBOT T90 Pro Omni có cụm con lăn để xử lý vệt bám khi di chuyển. Mặt dưới cũng là nơi cần kiểm tra tóc quấn sau một chu trình dài.

## [5] 30000 Pa ở mức cao nhất
Ecovacs Deebot T90 Pro Omni sử dụng cuộn lăn lau. Khi lập lịch dọn, hãy tách khu vực nhiều bụi khỏi những phòng chỉ cần lau nhẹ để điều chỉnh lực hút.

## [2] Chia lịch theo diện tích
Diện tích tham khảo là 400m². Với pin 4000 mAh, thời gian dọn thay đổi theo số lượt đi lại, loại sàn và mức hút đã chọn.' ELSE description END,
  specs = CASE WHEN specs = 'Lực hút tối đa: 30000 Pa;Diện tích sử dụng: 400m²;Pin: 4000 mAh - Pin Lithium-ion;Công suất: 65W;Thời gian dùng - sạc: Dùng khoảng 120 - 140 phút - Sạc khoảng 2.5 giờ;Khả năng vượt vật cản: 24 mm;Loại giẻ lau: Cuộn lăn lau;Bộ lọc: M6;Ứng dụng kết nối: Ecovacs Home, Wifi 4.0, 2.4 GHz;Số bản đồ: 3;Dung tích khoang chứa bụi: 260 ml;Độ ồn: 71 dB;Tự động nâng giẻ lau: 15 mm;Tốc độ xoay: 200 vòng/phút;Loại chổi chính: Chổi cao su kép;Dung tích túi rác trạm: 3 lít;Dung tích khoang chứa nước: 4 lít chứa nước sạch, 2.2 lít chứa nước bẩn;Kích thước - Khối lượng robot: Ngang 35.5 cm - Cao 9.5 cm - Sâu 35.1 cm - Nặng 5.3 kg;Kích thước - Khối lượng trạm sạc: Ngang 34 cm - Cao 50 cm - Sâu 46 cm - Nặng 7.9 kg;Phiên bản: Quốc tế'
  THEN 'Lực hút tối đa: 30000 Pa;Diện tích sử dụng: 400m²;Pin: 4000 mAh - Pin Lithium-ion;Công suất: 65 W;Thời gian dùng - sạc: Dùng khoảng 120 - 140 phút - Sạc khoảng 2.5 giờ;Khả năng vượt vật cản: 24 mm;Loại giẻ lau: Cuộn lăn lau;Bộ lọc: M6;Ứng dụng kết nối: Ecovacs Home, Wifi 4.0, 2.4 GHz;Số bản đồ: 3;Dung tích khoang chứa bụi: 260 ml;Độ ồn: 71 dB;Tự động nâng giẻ lau: 15 mm;Tốc độ xoay: 200 vòng/phút;Loại chổi chính: Chổi cao su kép;Dung tích túi rác trạm: 3 lít;Dung tích khoang chứa nước: 4 lít chứa nước sạch, 2.2 lít chứa nước bẩn;Kích thước - Khối lượng robot: Ngang 35.5 cm - Cao 9.5 cm - Sâu 35.1 cm - Nặng 5.3 kg;Kích thước - Khối lượng trạm sạc: Ngang 34 cm - Cao 50 cm - Sâu 46 cm - Nặng 7.9 kg;Phiên bản: Quốc tế;Tự giặt giẻ - Sấy khô: Giặt giẻ: 40 - 75°C, Sấy giẻ: 45°C trong 2 giờ;Điều khiển giọng nói: Agent Yiko (Tiếng Việt), Amazon Alexa, Google Assistant;Chế độ hút/lau: Hút trước lau sau, Lau nhà theo khu vực, Vừa hút vừa lau' ELSE specs END
WHERE id = 550 AND sku = 'AK-550' AND name = 'Ecovacs Deebot T90 Pro Omni';

UPDATE products SET
  description = CASE WHEN description = ('Dreame D20 Ultra có lực hút tối đa 13000 Pa và pin 5200 mAh. Diện tích sử dụng tham khảo là dưới 250m². Khi lên lịch dọn từng phòng, bạn có thể ưu tiên khu vực có nhiều bụi như cửa ra vào.

Diện tích sử dụng trong thông số là mốc tham khảo khi chọn phòng. Đồ nội thất và cách chia phòng có thể ảnh hưởng đến hiệu quả thực tế. Hãy dành khoảng trống quanh thiết bị để dễ vệ sinh và bảo trì.') AND image='/catalog/551-1.webp' AND gallery='/catalog/551-2.webp,/catalog/views/551-3.webp,/catalog/views/551-4.webp,/catalog/views/551-5.webp'
  THEN '## [4] Chia công việc theo từng phòng
D20 Ultra dùng hai đĩa lau phía sau và chổi hút bên dưới. Với lực hút tối đa 13000 Pa, bạn có thể dành lượt hút riêng cho khu vực có nhiều vụn khô.

## [3] 13000 Pa ở mức cao nhất
Dreame D20 Ultra sử dụng giẻ lau xoay kép. Khi lập lịch dọn, hãy tách khu vực nhiều bụi khỏi những phòng chỉ cần lau nhẹ để điều chỉnh lực hút.

## [1] Pin 5200 mAh cho nhiều lượt lau
Thời lượng tham khảo của D20 Ultra là 120–150 phút. Tách lịch giữa các phòng giúp robot hoàn thành khu vực đang ưu tiên trước khi quay về trạm sạc.' ELSE description END,
  specs = CASE WHEN specs = 'Lực hút tối đa: 13000 Pa;Diện tích sử dụng: Dưới 250m²;Pin: 5200 mAh;Công suất: 75W;Thời gian dùng - sạc: Dùng khoảng 120 - 150 phút - Sạc khoảng 3.5 giờ;Khả năng vượt vật cản: >20 mm;Loại giẻ lau: Giẻ lau xoay kép;Bộ lọc: HEPA 10;Ứng dụng kết nối: Dreamehome, Không giới hạn tài khoản kết nối, Wifi 4.0, 2.4 GHz;Số bản đồ: 4;Dung tích khoang chứa bụi: 320 ml;Độ ồn: 63 dB;Tự động nâng giẻ lau: 10.5 mm;Tốc độ xoay: 180 vòng/phút;Loại chổi chính: Chổi cao su đơn;Dung tích túi rác trạm: 3.2 lít;Dung tích khoang chứa nước: 4.5 lít chứa nước sạch, 4 lít chứa nước bẩn;Bộ cấp thoát nước tự động: Không hỗ trợ;Kích thước - Khối lượng robot: Ngang 35 cm - Cao 9.5 cm - Sâu 35 cm - Nặng 3.9 kg;Kích thước - Khối lượng trạm sạc: Ngang 34 cm - Cao 59 cm - Sâu 45.6 cm - Nặng 8.3 kg'
  THEN 'Lực hút tối đa: 13000 Pa;Diện tích sử dụng: Dưới 250m²;Pin: 5200 mAh;Công suất: 75 W;Thời gian dùng - sạc: Dùng khoảng 120 - 150 phút - Sạc khoảng 3.5 giờ;Khả năng vượt vật cản: >20 mm;Loại giẻ lau: Giẻ lau xoay kép;Bộ lọc: HEPA 10;Ứng dụng kết nối: Dreamehome, Không giới hạn tài khoản kết nối, Wifi 4.0, 2.4 GHz;Số bản đồ: 4;Dung tích khoang chứa bụi: 320 ml;Độ ồn: 63 dB;Tự động nâng giẻ lau: 10.5 mm;Tốc độ xoay: 180 vòng/phút;Loại chổi chính: Chổi cao su đơn;Dung tích túi rác trạm: 3.2 lít;Dung tích khoang chứa nước: 4.5 lít chứa nước sạch, 4 lít chứa nước bẩn;Bộ cấp thoát nước tự động: Không hỗ trợ;Kích thước - Khối lượng robot: Ngang 35 cm - Cao 9.5 cm - Sâu 35 cm - Nặng 3.9 kg;Kích thước - Khối lượng trạm sạc: Ngang 34 cm - Cao 59 cm - Sâu 45.6 cm - Nặng 8.3 kg;Tự giặt giẻ - Sấy khô: Có giặt giẻ, Sấy giẻ: 45°C trong 2 giờ;Điều khiển giọng nói: Amazon Alexa, Google Home, Siri' ELSE specs END
WHERE id = 551 AND sku = 'AK-551' AND name = 'Dreame D20 Ultra';

UPDATE products SET
  description = CASE WHEN description = ('Dreame X50 Ultra có lực hút tối đa 20000 Pa và pin 6400 mAh. Diện tích sử dụng tham khảo là dưới 250m². Khi lên lịch dọn từng phòng, bạn có thể ưu tiên khu vực có nhiều bụi như cửa ra vào.

Diện tích sử dụng trong thông số là mốc tham khảo khi chọn phòng. Đồ nội thất và cách chia phòng có thể ảnh hưởng đến hiệu quả thực tế. Hãy dành khoảng trống quanh thiết bị để dễ vệ sinh và bảo trì.') AND image='/catalog/552-1.webp' AND gallery='/catalog/552-2.webp,/catalog/views/552-3.webp,/catalog/views/552-4.webp,/catalog/views/552-5.webp'
  THEN '## [4] Xử lý các ngưỡng cửa trong nhà
X50 Ultra có cơ cấu nâng hỗ trợ vượt gờ. Với nhà nhiều phòng, cần đối chiếu hình dạng ngưỡng thực tế để tránh phải chuyển robot bằng tay.

## [5] 20000 Pa ở mức cao nhất
Dreame X50 Ultra sử dụng giẻ lau xoay kép. Khi lập lịch dọn, hãy tách khu vực nhiều bụi khỏi những phòng chỉ cần lau nhẹ để điều chỉnh lực hút.

## [1] Chia lịch theo diện tích
Diện tích tham khảo là dưới 250m². Với pin 6400 mAh, thời gian dọn thay đổi theo số lượt đi lại, loại sàn và mức hút đã chọn.' ELSE description END,
  specs = CASE WHEN specs = 'Lực hút tối đa: 20000 Pa;Diện tích sử dụng: Dưới 250m²;Pin: 6400 mAh;Công suất: 75W;Thời gian dùng - sạc: Dùng khoảng 120 - 150 phút - Sạc khoảng 4 giờ;Khả năng vượt vật cản: Gờ đôi >60 mm (42 + 18 mm);Loại giẻ lau: Giẻ lau xoay kép;Bộ lọc: HEPA 10;Ứng dụng kết nối: Dreamehome, Không giới hạn tài khoản kết nối, Wifi 4.0, 2.4 GHz;Số bản đồ: 4;Dung tích khoang chứa bụi: 395 ml;Độ ồn: 63 dB;Tự động nâng giẻ lau: 10.5 mm;Tốc độ xoay: 200 vòng/phút;Loại chổi chính: Chổi cao su kép;Dung tích túi rác trạm: 3.2 lít;Dung tích khoang chứa nước: 4.5 lít chứa nước sạch, 4 lít chứa nước bẩn;Bộ cấp thoát nước tự động: Có hỗ trợ tương thích (không kèm theo máy);Kích thước - Khối lượng robot: Ngang 35 cm - Cao 8.95 cm - Sâu 35 cm - Nặng 4.06 kg;Kích thước - Khối lượng trạm sạc: Ngang 34 cm - Cao 59 cm - Sâu 45.7 cm - Nặng 9.54 kg'
  THEN 'Lực hút tối đa: 20000 Pa;Diện tích sử dụng: Dưới 250m²;Pin: 6400 mAh;Công suất: 75 W;Thời gian dùng - sạc: Dùng khoảng 120 - 150 phút - Sạc khoảng 4 giờ;Khả năng vượt vật cản: Gờ đôi >60 mm (42 + 18 mm);Loại giẻ lau: Giẻ lau xoay kép;Bộ lọc: HEPA 10;Ứng dụng kết nối: Dreamehome, Không giới hạn tài khoản kết nối, Wifi 4.0, 2.4 GHz;Số bản đồ: 4;Dung tích khoang chứa bụi: 395 ml;Độ ồn: 63 dB;Tự động nâng giẻ lau: 10.5 mm;Tốc độ xoay: 200 vòng/phút;Loại chổi chính: Chổi cao su kép;Dung tích túi rác trạm: 3.2 lít;Dung tích khoang chứa nước: 4.5 lít chứa nước sạch, 4 lít chứa nước bẩn;Bộ cấp thoát nước tự động: Có hỗ trợ tương thích (không kèm theo máy);Kích thước - Khối lượng robot: Ngang 35 cm - Cao 8.95 cm - Sâu 35 cm - Nặng 4.06 kg;Kích thước - Khối lượng trạm sạc: Ngang 34 cm - Cao 59 cm - Sâu 45.7 cm - Nặng 9.54 kg;Tự giặt giẻ - Sấy khô: Giặt giẻ: 80°C, Sấy giẻ: 45°C trong 2 giờ;Điều khiển giọng nói: Amazon Alexa, Google Home, Siri' ELSE specs END
WHERE id = 552 AND sku = 'AK-552' AND name = 'Dreame X50 Ultra';

UPDATE products SET
  description = CASE WHEN description = ('Xiaomi Robot Vacuum S40C có lực hút tối đa 5000 Pa và pin 2600 mAh - Pin Lithium-ion. Diện tích sử dụng tham khảo là 150m². Khi lên lịch dọn từng phòng, bạn có thể ưu tiên khu vực có nhiều bụi như cửa ra vào.

Diện tích sử dụng trong thông số là mốc tham khảo khi chọn phòng. Đồ nội thất và cách chia phòng có thể ảnh hưởng đến hiệu quả thực tế. Hãy dành khoảng trống quanh thiết bị để dễ vệ sinh và bảo trì.') AND image='/catalog/553-1.webp' AND gallery='/catalog/553-2.webp,/catalog/553-3.webp,/catalog/views/553-4.webp,/catalog/views/553-5.webp'
  THEN '## [4] Quan sát đường hút và chổi cạnh
S40C dùng chổi bên để gom bụi dọc chân tường về đường hút chính. Thiết kế tròn thuận tiện khi robot phải xoay giữa các chân ghế.

## [2] 5000 Pa ở mức cao nhất
Xiaomi Robot Vacuum S40C sử dụng giẻ lau thường hình bán nguyệt. Khi lập lịch dọn, hãy tách khu vực nhiều bụi khỏi những phòng chỉ cần lau nhẹ để điều chỉnh lực hút.

## [5] Chia lịch theo diện tích
Diện tích tham khảo là 150m². Với pin 2600 mAh, thời gian dọn thay đổi theo số lượt đi lại, loại sàn và mức hút đã chọn.' ELSE description END,
  specs = CASE WHEN specs = 'Lực hút tối đa: 5000 Pa;Diện tích sử dụng: 150m²;Pin: 2600 mAh - Pin Lithium-ion;Công suất: 55W;Thời gian dùng - sạc: Dùng khoảng 120 phút - Sạc khoảng 6 giờ;Khả năng vượt vật cản: 18 mm;Loại giẻ lau: Giẻ lau thường hình bán nguyệt;Bộ lọc: Bộ lọc HEPA;Ứng dụng kết nối: Kết nối tối đa 10 tài khoản, Wifi 4.0, 2.4 GHz, Xiaomi Home;Số bản đồ: 4;Dung tích khoang chứa bụi: 520 ml;Độ ồn: 65 dB;Loại chổi chính: Chổi lông cao su;Dung tích khoang chứa nước: 260 ml;Kích thước - Khối lượng robot: Ngang 34 cm - Cao 9.7 cm - Sâu 34 cm - Nặng 3.81 kg;Kích thước - Khối lượng trạm sạc: Ngang 13 cm - Cao 9.5 cm - Sâu 12.1 cm - Nặng 2 kg;Phiên bản: Quốc tế;Sản xuất tại: Trung Quốc'
  THEN 'Lực hút tối đa: 5000 Pa;Diện tích sử dụng: 150m²;Pin: 2600 mAh - Pin Lithium-ion;Công suất: 55 W;Thời gian dùng - sạc: Dùng khoảng 120 phút - Sạc khoảng 6 giờ;Khả năng vượt vật cản: 18 mm;Loại giẻ lau: Giẻ lau thường hình bán nguyệt;Bộ lọc: Bộ lọc HEPA;Ứng dụng kết nối: Kết nối tối đa 10 tài khoản, Wifi 4.0, 2.4 GHz, Xiaomi Home;Số bản đồ: 4;Dung tích khoang chứa bụi: 520 ml;Độ ồn: 65 dB;Loại chổi chính: Chổi lông cao su;Dung tích khoang chứa nước: 260 ml;Kích thước - Khối lượng robot: Ngang 34 cm - Cao 9.7 cm - Sâu 34 cm - Nặng 3.81 kg;Kích thước - Khối lượng trạm sạc: Ngang 13 cm - Cao 9.5 cm - Sâu 12.1 cm - Nặng 2 kg;Phiên bản: Quốc tế;Sản xuất tại: Trung Quốc;Điều khiển giọng nói: Amazon Alexa, Google Assistant' ELSE specs END
WHERE id = 553 AND sku = 'AK-553' AND name = 'Xiaomi Robot Vacuum S40C';

UPDATE products SET
  description = CASE WHEN description = ('Xiaomi Robot Vacuum X20+ có lực hút tối đa 6000 Pa và pin 5200 mAh - Pin Lithium-ion. Diện tích sử dụng tham khảo là 280m². Khi lên lịch dọn từng phòng, bạn có thể ưu tiên khu vực có nhiều bụi như cửa ra vào.

Diện tích sử dụng trong thông số là mốc tham khảo khi chọn phòng. Đồ nội thất và cách chia phòng có thể ảnh hưởng đến hiệu quả thực tế. Hãy dành khoảng trống quanh thiết bị để dễ vệ sinh và bảo trì.') AND image='/catalog/554-1.webp' AND gallery='/catalog/554-2.webp,/catalog/views/554-3.webp,/catalog/views/554-4.webp,/catalog/views/554-5.webp'
  THEN '## [1] Hai đĩa lau và trạm đa năng
X20+ quay hai miếng lau bên dưới thân, sau đó quay về trạm để làm sạch giẻ. Khi bố trí trạm, hãy chừa không gian phía trên để nhấc bình nước.

## [4] 6000 Pa ở mức cao nhất
Xiaomi Robot Vacuum X20+ sử dụng giẻ lau xoay kép. Khi lập lịch dọn, hãy tách khu vực nhiều bụi khỏi những phòng chỉ cần lau nhẹ để điều chỉnh lực hút.

## [5] Chia lịch theo diện tích
Diện tích tham khảo là 280m². Với pin 5200 mAh, thời gian dọn thay đổi theo số lượt đi lại, loại sàn và mức hút đã chọn.' ELSE description END,
  specs = CASE WHEN specs = 'Lực hút tối đa: 6000 Pa;Diện tích sử dụng: 280m²;Pin: 5200 mAh - Pin Lithium-ion;Công suất: 75W;Thời gian dùng - sạc: Dùng khoảng 140 phút - Sạc khoảng 6.5 giờ;Khả năng vượt vật cản: 20 mm;Loại giẻ lau: Giẻ lau xoay kép;Bộ lọc: Bộ lọc HEPA;Ứng dụng kết nối: Kết nối tối đa 10 tài khoản, Wifi 4.0, 2.4 GHz, Xiaomi Home;Số bản đồ: 4;Dung tích khoang chứa bụi: 350;Tự động nâng giẻ lau: 7 mm;Tốc độ xoay: 180 vòng/phút;Loại chổi chính: Chổi lông cao su;Dung tích khoang chứa nước: 4 lít chứa nước sạch, 4 lít chứa nước bẩn;Bộ cấp thoát nước tự động: Không hỗ trợ;Kích thước - Khối lượng robot: Ngang 35 cm - Cao 9.7 cm - Sâu 35 cm - Nặng 3.67 kg;Kích thước - Khối lượng trạm sạc: Ngang 34 cm - Cao 58.6 cm - Sâu 42.7 cm - Nặng 12.3 kg;Phiên bản: Quốc tế;Sản xuất tại: Trung Quốc'
  THEN 'Lực hút tối đa: 6000 Pa;Diện tích sử dụng: 280m²;Pin: 5200 mAh - Pin Lithium-ion;Công suất: 75 W;Thời gian dùng - sạc: Dùng khoảng 140 phút - Sạc khoảng 6.5 giờ;Khả năng vượt vật cản: 20 mm;Loại giẻ lau: Giẻ lau xoay kép;Bộ lọc: Bộ lọc HEPA;Ứng dụng kết nối: Kết nối tối đa 10 tài khoản, Wifi 4.0, 2.4 GHz, Xiaomi Home;Số bản đồ: 4;Dung tích khoang chứa bụi: 350;Tự động nâng giẻ lau: 7 mm;Tốc độ xoay: 180 vòng/phút;Loại chổi chính: Chổi lông cao su;Dung tích khoang chứa nước: 4 lít chứa nước sạch, 4 lít chứa nước bẩn;Bộ cấp thoát nước tự động: Không hỗ trợ;Kích thước - Khối lượng robot: Ngang 35 cm - Cao 9.7 cm - Sâu 35 cm - Nặng 3.67 kg;Kích thước - Khối lượng trạm sạc: Ngang 34 cm - Cao 58.6 cm - Sâu 42.7 cm - Nặng 12.3 kg;Phiên bản: Quốc tế;Sản xuất tại: Trung Quốc;Tự giặt giẻ - Sấy khô: Có sấy khô, Giặt giẻ: 80°C;Điều khiển giọng nói: Amazon Alexa, Google Assistant' ELSE specs END
WHERE id = 554 AND sku = 'AK-554' AND name = 'Xiaomi Robot Vacuum X20+';

UPDATE products SET
  description = CASE WHEN description = ('Giỏ chiên 6,5 lít có đủ diện tích để xếp nhiều phần thực phẩm trong một mẻ. Kết nối Wi-Fi giúp theo dõi quá trình nấu qua ứng dụng.

Khi bố trí trên kệ, hãy tính thêm khoảng kéo giỏ ra phía trước và khoảng trống cho luồng khí phía sau.

Khi đo vị trí đặt máy, hãy tính thêm khoảng trống để mở nắp hoặc cửa và lấy thực phẩm ra ngoài. Các bộ phận thường xuyên tiếp xúc với thực phẩm cần được vệ sinh theo hướng dẫn đi kèm.') AND image='/catalog/353-1.webp' AND gallery='/catalog/353-2.webp,/catalog/views/353-3.webp,/catalog/views/353-4.webp,/catalog/views/353-5.webp'
  THEN '## [5] Giỏ 6,5 lít cho mẻ lớn
Nồi chiên Xiaomi 6,5 lít cho phép trải nguyên liệu ra đáy giỏ thay vì xếp chồng dày. Khoảng hở giữa các phần thức ăn giúp khí nóng lưu thông.

## [3] 1800 W
Xiaomi Smart Air Fryer 6.5L hoạt động với nguồn 220–240 V ở tần số 50–60 Hz. Công suất ghi trên máy là 1800 W, mức tiêu thụ thay đổi theo chu trình.

## [4] Sắp xếp trên mặt bếp
Kích thước của máy là 389 × 287 × 317 mm. Cần chừa thêm khoảng phía trước để kéo hết rổ chiên và đặt nguyên liệu lên bàn.' ELSE description END,
  specs = CASE WHEN specs = 'Dung tích: 6,5 lít;Công suất: 1800 W;Điện áp: 220–240 V;Tần số điện: 50–60 Hz;Kết nối: Wi-Fi 2,4 GHz;Khối lượng: 5,4 kg;Kích thước: 389 × 287 × 317 mm;Model: MAF10;Cả bao bì: 6,5 kg;Điều khiển: Xiaomi Home'
  THEN 'Dung tích: 6,5 lít;Công suất: 1800 W;Điện áp: 220–240 V;Tần số điện: 50–60 Hz;Kết nối: Wi-Fi 2,4 GHz;Khối lượng: 5,4 kg;Kích thước: 389 × 287 × 317 mm;Model: MAF10;Cả bao bì: 6,5 kg;Điều khiển: Xiaomi Home;Nhiệt độ: 40–220 °C' ELSE specs END
WHERE id = 353 AND sku = 'AK-353' AND name = 'Xiaomi Smart Air Fryer 6.5L';

UPDATE products SET
  description = CASE WHEN description = ('Cửa sổ trên giỏ cho phép quan sát màu thực phẩm trong lúc nấu mà không phải kéo giỏ ra liên tục. Thân nồi rộng khoảng 25 cm phù hợp với quầy bếp nhỏ.

Kết nối nồi với mạng Wi-Fi 2,4 GHz để dùng các tính năng điều khiển trong ứng dụng Xiaomi Home.

Khi đo vị trí đặt máy, hãy tính thêm khoảng trống để mở nắp hoặc cửa và lấy thực phẩm ra ngoài. Các bộ phận thường xuyên tiếp xúc với thực phẩm cần được vệ sinh theo hướng dẫn đi kèm.') AND image='/catalog/354-1.webp' AND gallery='/catalog/354-2.webp,/catalog/354-3.webp,/catalog/views/354-4.webp,/catalog/views/354-5.webp'
  THEN '## [3] Quan sát món ăn qua cửa sổ
Air Fryer Pro 4L có ô kính ở mặt trước để theo dõi độ vàng của bề mặt. Bạn có thể quan sát trong lúc nồi chạy mà không cần kéo giỏ ra nhiều lần.

## [2] 1600 W
Xiaomi Smart Air Fryer Pro 4L hoạt động với nguồn 220–240 V ở tần số 50–60 Hz. Công suất ghi trên máy là 1600 W, mức tiêu thụ thay đổi theo chu trình.

## [5] Sắp xếp trên mặt bếp
Kích thước của máy là 251 × 335 × 304 mm. Cần chừa thêm khoảng phía trước để kéo hết rổ chiên và đặt nguyên liệu lên bàn.' ELSE description END,
  specs = CASE WHEN specs = 'Dung tích: 4 lít;Công suất: 1600 W;Điện áp: 220–240 V;Tần số điện: 50–60 Hz;Kết nối: Wi-Fi 2,4 GHz;Kích thước: 251 × 335 × 304 mm;Màu: Trắng;Khối lượng: 3,9 kg;Cả bao bì: 5,2 kg;Vật liệu rổ: Hợp kim'
  THEN 'Dung tích: 4 lít;Công suất: 1600 W;Điện áp: 220–240 V;Tần số điện: 50–60 Hz;Kết nối: Wi-Fi 2,4 GHz;Kích thước: 251 × 335 × 304 mm;Màu: Trắng;Khối lượng: 3,9 kg;Cả bao bì: 5,2 kg;Vật liệu rổ: Hợp kim;Nhiệt độ: 40–200 °C;Cửa sổ quan sát: Có' ELSE specs END
WHERE id = 354 AND sku = 'AK-354' AND name = 'Xiaomi Smart Air Fryer Pro 4L';

UPDATE products SET
  description = CASE WHEN description = ('Xiaomi Smart Multifunctional Rice Cooker 3L là nồi cơm điện có công suất 595–710 W, dùng điện áp 220–240 V. Dung tích 3 lít cho phép chuẩn bị cơm cho nhiều người trong một lần nấu.

Khi đo vị trí đặt máy, hãy tính thêm khoảng trống để mở nắp hoặc cửa và lấy thực phẩm ra ngoài. Các bộ phận thường xuyên tiếp xúc với thực phẩm cần được vệ sinh theo hướng dẫn đi kèm.') AND image='/catalog/555-1.webp' AND gallery='/catalog/555-2.webp,/catalog/views/555-3.webp,/catalog/views/555-4.webp,/catalog/views/555-5.webp'
  THEN '## [3] Phân biệt dung tích gạo và nước
Thông số 3 lít của MFB120A-1 là dung tích nước định mức. Lượng gạo định mức 1 lít là con số hữu ích hơn khi chọn nồi theo khẩu phần.

## [4] 595–710 W
Xiaomi Smart Multifunctional Rice Cooker 3L hoạt động với nguồn 220–240 V ở tần số 50–60 Hz. Công suất ghi trên máy là 595–710 W, mức tiêu thụ thay đổi theo chu trình.

## [5] Sắp xếp trên mặt bếp
Lòng nồi hợp kim nhôm có thể lấy ra để đong gạo. Kết nối Wi-Fi 2,4 GHz hỗ trợ sử dụng các chức năng thông minh qua điện thoại.' ELSE description END,
  specs = CASE WHEN specs = 'Loại thiết bị: Nồi cơm điện;Công suất: 595–710 W;Điện áp: 220–240 V;Tần số điện: 50–60 Hz;Model: MFB120A-1;Dung tích gạo: 1 lít;Dung tích nước: 3 lít;Vật liệu lòng nồi: Hợp kim nhôm;Kết nối: Wi-Fi 2,4 GHz'
  THEN 'Loại thiết bị: Nồi cơm điện;Công suất: 595–710 W;Điện áp: 220–240 V;Tần số điện: 50–60 Hz;Model: MFB120A-1;Dung tích gạo: 1 lít;Dung tích nước: 3 lít;Vật liệu lòng nồi: Hợp kim nhôm;Kết nối: Wi-Fi 2,4 GHz;Chuẩn Wi-Fi: IEEE 802.11 b/g/n;Tương thích: Android 8.0 hoặc iOS 12.0 trở lên' ELSE specs END
WHERE id = 555 AND sku = 'AK-555' AND name = 'Xiaomi Smart Multifunctional Rice Cooker 3L';

UPDATE products SET
  description = CASE WHEN description = ('Xiaomi Multifunctional Rice Cooker 1.5L là nồi cơm điện có công suất 320–380 W, dùng điện áp 220–240 V. Lòng nồi 1,5 lít phù hợp với khẩu phần nhỏ hoặc căn bếp ít chỗ trống.

Khi đo vị trí đặt máy, hãy tính thêm khoảng trống để mở nắp hoặc cửa và lấy thực phẩm ra ngoài. Các bộ phận thường xuyên tiếp xúc với thực phẩm cần được vệ sinh theo hướng dẫn đi kèm.') AND image='/catalog/556-1.webp' AND gallery='/catalog/556-2.webp,/catalog/views/556-3.webp,/catalog/views/556-4.webp,/catalog/views/556-5.webp'
  THEN '## [4] Nồi nhỏ cho bếp ít diện tích
MFB05M0-9 có bề ngang chưa tới 20 cm và lòng nồi hợp kim nhôm. Dung tích gạo 0,48 lít phù hợp khi thường nấu từng mẻ nhỏ.

## [2] 320–380 W
Xiaomi Multifunctional Rice Cooker 1.5L hoạt động với nguồn 220–240 V ở tần số 50–60 Hz. Công suất ghi trên máy là 320–380 W, mức tiêu thụ thay đổi theo chu trình.

## [1] Sắp xếp trên mặt bếp
Kích thước của máy là 196 × 221 × 181 mm. Khi chọn vị trí, hãy tính thêm khoảng trống để thao tác và lấy thực phẩm ra ngoài.' ELSE description END,
  specs = CASE WHEN specs = 'Loại thiết bị: Nồi cơm điện;Công suất: 320–380 W;Điện áp: 220–240 V;Tần số điện: 50–60 Hz;Model: MFB05M0-9;Dung tích gạo: 0,48 lít;Dung tích nước: 1,5 lít;Vật liệu lòng nồi: Hợp kim nhôm;Kích thước: 196 × 221 × 181 mm'
  THEN 'Loại thiết bị: Nồi cơm điện;Công suất: 320–380 W;Điện áp: 220–240 V;Tần số điện: 50–60 Hz;Model: MFB05M0-9;Dung tích gạo: 0,48 lít;Dung tích nước: 1,5 lít;Vật liệu lòng nồi: Hợp kim nhôm;Kích thước: 196 × 221 × 181 mm;Công suất chế độ tắt: 0,4 W;Phụ kiện: Cốc đong, muôi xới, dây nguồn' ELSE specs END
WHERE id = 556 AND sku = 'AK-556' AND name = 'Xiaomi Multifunctional Rice Cooker 1.5L';

UPDATE products SET
  description = CASE WHEN description = ('Xiaomi Smart Blender là máy xay nấu có công suất 1000 W khi xay, dùng điện áp 220–240 V. Bạn có thể chuẩn bị sinh tố trái cây hoặc món súp xay ngay tại nhà.

Khi đo vị trí đặt máy, hãy tính thêm khoảng trống để mở nắp hoặc cửa và lấy thực phẩm ra ngoài. Các bộ phận thường xuyên tiếp xúc với thực phẩm cần được vệ sinh theo hướng dẫn đi kèm.') AND image='/catalog/557-1.webp' AND gallery='/catalog/557-2.webp,/catalog/557-3.webp,/catalog/views/557-4.webp,/catalog/views/557-5.webp'
  THEN '## [3] Xay lạnh và nấu nóng trong cùng cối
Smart Blender có giới hạn riêng cho từng chế độ. Cối chứa tới 1,6 lít đồ uống lạnh hoặc 1,2 lít đồ uống nóng để có khoảng trống khi gia nhiệt.

## [2] 1000 W khi xay
Xiaomi Smart Blender hoạt động với nguồn 220–240 V ở tần số 50–60 Hz. Công suất ghi trên máy là 1000 W khi xay, mức tiêu thụ thay đổi theo chu trình.

## [4] Sắp xếp trên mặt bếp
Kích thước của máy là 188 × 222 × 436 mm. Khi chọn vị trí, hãy tính thêm khoảng trống để thao tác và lấy thực phẩm ra ngoài.' ELSE description END,
  specs = CASE WHEN specs = 'Loại thiết bị: Máy xay nấu;Công suất: 1000 W khi xay;Điện áp: 220–240 V;Tần số điện: 50–60 Hz;Model: MPBJ001ACM-1A;Đồ uống lạnh: 1,6 lít;Đồ uống nóng: 1,2 lít;Công suất gia nhiệt: 800–950 W;Kích thước: 188 × 222 × 436 mm;Kết nối: Wi-Fi 2,4 GHz'
  THEN 'Loại thiết bị: Máy xay nấu;Công suất: 1000 W khi xay;Điện áp: 220–240 V;Tần số điện: 50–60 Hz;Model: MPBJ001ACM-1A;Đồ uống lạnh: 1,6 lít;Đồ uống nóng: 1,2 lít;Công suất gia nhiệt: 800–950 W;Kích thước: 188 × 222 × 436 mm;Kết nối: Wi-Fi 2,4 GHz' ELSE specs END
WHERE id = 557 AND sku = 'AK-557' AND name = 'Xiaomi Smart Blender';

UPDATE products SET
  description = CASE WHEN description = ('Xiaomi Microwave Oven 20L là lò vi sóng có công suất 1100 W đầu vào, dùng điện áp 220–230 V. Khoang 20 lít phù hợp để hâm nóng thức ăn theo từng phần.

Khi đo vị trí đặt máy, hãy tính thêm khoảng trống để mở nắp hoặc cửa và lấy thực phẩm ra ngoài. Các bộ phận thường xuyên tiếp xúc với thực phẩm cần được vệ sinh theo hướng dẫn đi kèm.') AND image='/catalog/558-1.webp' AND gallery='/catalog/558-2.webp,/catalog/558-3.webp,/catalog/views/558-4.webp,/catalog/views/558-5.webp'
  THEN '## [3] Khoang 20 lít trong thân rộng 456 mm
Lò vi sóng Xiaomi phù hợp với khu vực hâm nóng riêng. Mức 1100 W trên nhãn là công suất điện đầu vào, cần phân biệt với công suất vi sóng đầu ra.

## [1] 1100 W đầu vào
Xiaomi Microwave Oven 20L hoạt động với nguồn 220–230 V ở tần số 50 Hz. Công suất ghi trên máy là 1100 W đầu vào, mức tiêu thụ thay đổi theo chu trình.

## [5] Sắp xếp trên mặt bếp
Kích thước của máy là 456 × 343 × 264 mm. Khi chọn vị trí, hãy tính thêm khoảng trống để thao tác và lấy thực phẩm ra ngoài.' ELSE description END,
  specs = CASE WHEN specs = 'Loại thiết bị: Lò vi sóng;Công suất: 1100 W đầu vào;Điện áp: 220–230 V;Tần số điện: 50 Hz;Model: MWB010-2A;Dung tích: 20 lít;Tần số vi sóng: 2450 MHz;Kích thước: 456 × 343 × 264 mm;Cơ chế gia nhiệt: Vi sóng'
  THEN 'Loại thiết bị: Lò vi sóng;Công suất: 1100 W đầu vào;Điện áp: 220–230 V;Tần số điện: 50 Hz;Model: MWB010-2A;Dung tích: 20 lít;Tần số vi sóng: 2450 MHz;Kích thước: 456 × 343 × 264 mm;Cơ chế gia nhiệt: Vi sóng;Điều khiển: Núm xoay' ELSE specs END
WHERE id = 558 AND sku = 'AK-558' AND name = 'Xiaomi Microwave Oven 20L';

UPDATE products SET
  description = CASE WHEN description = ('Xiaomi Smart Kettle 2 Pro là ấm điện có công suất 1800 W, dùng điện áp 220–240 V. Có thể lựa chọn nhiệt độ nước phù hợp khi pha trà hoặc cà phê.

Khi đo vị trí đặt máy, hãy tính thêm khoảng trống để mở nắp hoặc cửa và lấy thực phẩm ra ngoài. Các bộ phận thường xuyên tiếp xúc với thực phẩm cần được vệ sinh theo hướng dẫn đi kèm.') AND image='/catalog/559-1.webp' AND gallery='/catalog/559-2.webp,/catalog/views/559-3.webp,/catalog/views/559-4.webp,/catalog/views/559-5.webp'
  THEN '## [5] Điều chỉnh nước nóng cho từng loại trà
Smart Kettle 2 Pro có dung tích 1,7 lít và điều khiển trên thân ấm. Bạn có thể chọn mức nhiệt theo đồ uống thay vì luôn đun tới cùng một nhiệt độ.

## [4] 1800 W
Xiaomi Smart Kettle 2 Pro hoạt động với nguồn 220–240 V ở tần số 50–60 Hz. Công suất ghi trên máy là 1800 W, mức tiêu thụ thay đổi theo chu trình.

## [2] Sắp xếp trên mặt bếp
Kích thước của máy là 273 × 155 × 242 mm. Khi chọn vị trí, hãy tính thêm khoảng trống để thao tác và lấy thực phẩm ra ngoài.' ELSE description END,
  specs = CASE WHEN specs = 'Loại thiết bị: Ấm điện;Công suất: 1800 W;Điện áp: 220–240 V;Tần số điện: 50–60 Hz;Model: MJJYSH01-A;Dung tích: 1,7 lít;Khối lượng: 1,2 kg;Kết nối: Wi-Fi 2,4 GHz;Kích thước: 273 × 155 × 242 mm'
  THEN 'Loại thiết bị: Ấm điện;Công suất: 1800 W;Điện áp: 220–240 V;Tần số điện: 50–60 Hz;Model: MJJYSH01-A;Dung tích: 1,7 lít;Khối lượng: 1,2 kg;Kết nối: Wi-Fi 2,4 GHz;Kích thước: 273 × 155 × 242 mm;Chuẩn Wi-Fi: IEEE 802.11 b/g/n;Phụ kiện: Đế cấp điện' ELSE specs END
WHERE id = 559 AND sku = 'AK-559' AND name = 'Xiaomi Smart Kettle 2 Pro';

UPDATE products SET
  description = CASE WHEN description = ('Xiaomi Induction Cooker Lite là bếp từ đơn có công suất 2100 W, dùng điện áp 220–240 V. Bếp đơn gọn cho bàn ăn, sử dụng với nồi có đáy nhiễm từ.

Khi đo vị trí đặt máy, hãy tính thêm khoảng trống để mở nắp hoặc cửa và lấy thực phẩm ra ngoài. Các bộ phận thường xuyên tiếp xúc với thực phẩm cần được vệ sinh theo hướng dẫn đi kèm.') AND image='/catalog/560-1.webp' AND gallery='/catalog/560-2.webp,/catalog/views/560-3.webp,/catalog/views/560-4.webp,/catalog/views/560-5.webp'
  THEN '## [3] Bếp đơn cho bàn ăn nhỏ
Induction Cooker Lite có mặt bếp rộng 280 mm và núm điều chỉnh ở cạnh trước. Đáy nồi cần nhiễm từ để làm việc với cơ chế gia nhiệt cảm ứng.

## [4] 2100 W
Xiaomi Induction Cooker Lite hoạt động với nguồn 220–240 V ở tần số 50–60 Hz. Công suất ghi trên máy là 2100 W, mức tiêu thụ thay đổi theo chu trình.

## [5] Sắp xếp trên mặt bếp
Kích thước của máy là 280 × 265 × 75 mm. Khi chọn vị trí, hãy tính thêm khoảng trống để thao tác và lấy thực phẩm ra ngoài.' ELSE description END,
  specs = CASE WHEN specs = 'Loại thiết bị: Bếp từ đơn;Công suất: 2100 W;Điện áp: 220–240 V;Tần số điện: 50–60 Hz;Model: DCL002CM-1;Kích thước: 280 × 265 × 75 mm;Khối lượng: 2,1 kg;Cả bao bì: 2,5 kg;Loại nồi: Đáy nhiễm từ'
  THEN 'Loại thiết bị: Bếp từ đơn;Công suất: 2100 W;Điện áp: 220–240 V;Tần số điện: 50–60 Hz;Model: DCL002CM-1;Kích thước: 280 × 265 × 75 mm;Khối lượng: 2,1 kg;Cả bao bì: 2,5 kg;Loại nồi: Đáy nhiễm từ;Điều khiển: Núm xoay' ELSE specs END
WHERE id = 560 AND sku = 'AK-560' AND name = 'Xiaomi Induction Cooker Lite';

UPDATE products SET
  description = CASE WHEN description = ('Mặt chữ nhật hiển thị nhiều dòng thông báo cùng lúc. Khung nhôm và thân đồng hồ nặng khoảng 33,5 g khi chưa gắn dây.

Bạn có thể nghe gọi qua Bluetooth khi điện thoại ở gần. Thời lượng pin phụ thuộc vào độ sáng, cuộc gọi và tần suất tập luyện.

Độ sáng, số thông báo và thời gian bật màn hình ảnh hưởng đến số ngày sử dụng giữa hai lần sạc. Khi tập ngoài trời, hãy chọn mặt đồng hồ có độ tương phản cao để xem nhanh thời gian và tiến độ.') AND image='/catalog/355-1.webp' AND gallery='/catalog/355-2.webp,/catalog/views/355-3.webp,/catalog/views/355-4.webp,/catalog/views/355-5.webp'
  THEN '## [4] Mặt chữ nhật cho thông báo dài
Redmi Watch 5 có màn hình AMOLED 2,07 inch. Phần hiển thị cao 514 điểm ảnh giúp đọc nhiều dòng nội dung trước khi cần cuộn.

## [1] AMOLED 2,07 inch
Với độ phân giải 432 × 514, Xiaomi Redmi Watch 5 có thể hiển thị cả thời gian và chỉ số hoạt động. Khi đang di chuyển, mặt ít chi tiết sẽ dễ đọc hơn.

## [5] Đồng bộ với điện thoại
Xiaomi Redmi Watch 5 kết nối qua Bluetooth 5.3. Ứng dụng Mi Fitness giúp xem lại các buổi tập trên màn hình lớn và tùy chỉnh thông báo trên cổ tay.' ELSE description END,
  specs = CASE WHEN specs = 'Màn hình: AMOLED 2,07 inch;Độ phân giải: 432 × 514;Tần số: 60 Hz;Độ sáng HBM: 1500 nit;Pin: 550 mAh;Thời gian dùng điển hình: 24 ngày;Khối lượng thân: 33,5 g;Khung: Hợp kim nhôm;Kháng nước: 5 ATM;Ứng dụng: Mi Fitness;Định vị: GNSS;Kết nối: Bluetooth 5.3'
  THEN 'Màn hình: AMOLED 2,07 inch;Độ phân giải: 432 × 514;Tần số: 60 Hz;Độ sáng HBM: 1500 nit;Pin: 550 mAh;Thời gian dùng điển hình: 24 ngày;Khối lượng thân: 33,5 g;Khung: Hợp kim nhôm;Kháng nước: 5 ATM;Ứng dụng: Mi Fitness;Định vị: GNSS;Kết nối: Bluetooth 5.3;Sạc: Từ tính' ELSE specs END
WHERE id = 355 AND sku = 'AK-355' AND name = 'Xiaomi Redmi Watch 5';

UPDATE products SET
  description = CASE WHEN description = ('Mặt tròn 466 × 466 điểm ảnh phù hợp với giao diện kim truyền thống lẫn mặt số thể thao. Loa và micro cho phép nhận cuộc gọi khi kết nối điện thoại.

Thân đồng hồ rộng 47,3 mm. Nên đối chiếu với bề ngang cổ tay khi chọn giữa mặt tròn và vòng đeo nhỏ gọn.

Độ sáng, số thông báo và thời gian bật màn hình ảnh hưởng đến số ngày sử dụng giữa hai lần sạc. Khi tập ngoài trời, hãy chọn mặt đồng hồ có độ tương phản cao để xem nhanh thời gian và tiến độ.') AND image='/catalog/356-1.webp' AND gallery='/catalog/356-2.webp,/catalog/356-3.webp,/catalog/views/356-4.webp,/catalog/views/356-5.webp'
  THEN '## [3] Giao diện tròn cho mặt đồng hồ kim
Watch S4 có vùng hiển thị cân xứng 466 × 466 pixel. Các vạch phút nằm quanh mép tròn, để lại phần trung tâm cho kim và thông tin vận động.

## [1] AMOLED 1,43 inch
Với độ phân giải 466 × 466, Xiaomi Watch S4 có thể hiển thị cả thời gian và chỉ số hoạt động. Khi đang di chuyển, mặt ít chi tiết sẽ dễ đọc hơn.

## [5] Đồng bộ với điện thoại
Xiaomi Watch S4 kết nối qua Bluetooth 5.3. Ứng dụng Mi Fitness giúp xem lại các buổi tập trên màn hình lớn và tùy chỉnh thông báo trên cổ tay.' ELSE description END,
  specs = CASE WHEN specs = 'Màn hình: AMOLED 1,43 inch;Độ phân giải: 466 × 466;Tần số: 60 Hz;Độ sáng HBM: 1500 nit;Pin: 486 mAh;Thời gian dùng điển hình: 15 ngày;Khối lượng thân: 44,5 g;Khung: Hợp kim nhôm;Kháng nước: 5 ATM;Ứng dụng: Mi Fitness;Định vị: GNSS;Kết nối: Bluetooth 5.3'
  THEN 'Màn hình: AMOLED 1,43 inch;Độ phân giải: 466 × 466;Tần số: 60 Hz;Độ sáng HBM: 1500 nit;Pin: 486 mAh;Thời gian dùng điển hình: 15 ngày;Khối lượng thân: 44,5 g;Khung: Hợp kim nhôm;Kháng nước: 5 ATM;Ứng dụng: Mi Fitness;Định vị: GNSS;Kết nối: Bluetooth 5.3;Sạc: Từ tính' ELSE specs END
WHERE id = 356 AND sku = 'AK-356' AND name = 'Xiaomi Watch S4';

UPDATE products SET
  description = CASE WHEN description = ('Huawei Watch Fit 5 trang bị màn hình AMOLED giúp đọc thông báo và theo dõi các chỉ số vận động ngay trên cổ tay. Khi tập luyện ngoài trời, bạn có thể chọn mặt đồng hồ ưu tiên thời gian và số bước.

Độ sáng, số thông báo và thời gian bật màn hình ảnh hưởng đến số ngày sử dụng giữa hai lần sạc. Khi tập ngoài trời, hãy chọn mặt đồng hồ có độ tương phản cao để xem nhanh thời gian và tiến độ.') AND image='/catalog/561-1.webp' AND gallery='/catalog/561-3.webp,/catalog/views/561-3.webp,/catalog/views/561-4.webp,/catalog/views/561-5.webp'
  THEN '## [5] Xem nhanh số liệu trên cổ tay
Watch Fit 5 có màn hình chữ nhật 1,82 inch và khung nhôm. Khi đi bộ, bạn có thể để thời gian cùng quãng đường trên hai hàng riêng.

## [3] AMOLED 1.82 inch
Với độ phân giải 480 × 408 pixels, Huawei Watch Fit 5 có thể hiển thị cả thời gian và chỉ số hoạt động. Khi đang di chuyển, mặt ít chi tiết sẽ dễ đọc hơn.

## [2] Đồng bộ với điện thoại
Huawei Watch Fit 5 kết nối qua Bluetooth v5.2, WLAN 2.4 GHz. Ứng dụng Huawei Health giúp xem lại các buổi tập trên màn hình lớn và tùy chỉnh thông báo trên cổ tay.' ELSE description END,
  specs = CASE WHEN specs = 'Công nghệ màn hình: AMOLED;Kích thước màn hình: 1.82 inch;Độ phân giải: 480 × 408 pixels;Chất liệu mặt: Kính cường lực;Chất liệu khung viền: Nhôm;Chất liệu dây: Fluoro;Chu vi cổ tay phù hợp: 12 -19;Chống nước / Kháng nước: Chống nước 5 ATM - ISO 22810:2010 (Tắm, bơi vùng nước nông);Ứng dụng quản lý: Huawei Health;Định vị: GPS, GLONASS, BDS, QZSS, Galileo;Kết nối: Bluetooth v5.2, WLAN 2.4 GHz;Kích thước mặt: 42.9mm;Độ rộng dây: 2 cm;Khả năng thay dây: Có;Thời gian sạc: Khoảng 1.25 giờ;Cổng sạc: Đế sạc nam châm;Hỗ trợ nghe gọi: Nghe gọi ngay trên đồng hồ;Tiện ích đặc biệt: Màn hình luôn hiển thị;Hệ điều hành: Harmony OS;Sản xuất tại: Trung Quốc'
  THEN 'Công nghệ màn hình: AMOLED;Kích thước màn hình: 1.82 inch;Độ phân giải: 480 × 408 pixels;Chất liệu mặt: Kính cường lực;Chất liệu khung viền: Nhôm;Chất liệu dây: Fluoro;Chu vi cổ tay phù hợp: 12 -19 cm;Chống nước / Kháng nước: Chống nước 5 ATM - ISO 22810:2010 (Tắm, bơi vùng nước nông);Ứng dụng quản lý: Huawei Health;Định vị: GPS, GLONASS, BDS, QZSS, Galileo;Kết nối: Bluetooth v5.2, WLAN 2.4 GHz;Kích thước mặt: 42.9mm;Độ rộng dây: 2 cm;Khả năng thay dây: Có;Thời gian sạc: Khoảng 1.25 giờ;Cổng sạc: Đế sạc nam châm;Hỗ trợ nghe gọi: Nghe gọi ngay trên đồng hồ;Tiện ích đặc biệt: Màn hình luôn hiển thị;Hệ điều hành: Harmony OS;Sản xuất tại: Trung Quốc;Kết nối được với hệ điều hành: iOS 13 trở lên, Android 8.0 trở lên' ELSE specs END
WHERE id = 561 AND sku = 'AK-561' AND name = 'Huawei Watch Fit 5';

UPDATE products SET
  description = CASE WHEN description = ('Huawei Watch Fit 5 Pro trang bị màn hình AMOLED giúp đọc thông báo và theo dõi các chỉ số vận động ngay trên cổ tay. Khi tập luyện ngoài trời, bạn có thể chọn mặt đồng hồ ưu tiên thời gian và số bước.

Độ sáng, số thông báo và thời gian bật màn hình ảnh hưởng đến số ngày sử dụng giữa hai lần sạc. Khi tập ngoài trời, hãy chọn mặt đồng hồ có độ tương phản cao để xem nhanh thời gian và tiến độ.') AND image='/catalog/562-1.webp' AND gallery='/catalog/views/562-2.webp,/catalog/views/562-3.webp,/catalog/views/562-4.webp,/catalog/views/562-5.webp'
  THEN '## [3] Mặt kính sapphire trên bản Pro
Watch Fit 5 Pro có vùng hiển thị 1,92 inch dưới kính sapphire. Thiết kế này phù hợp với người đeo đồng hồ cả ngày và thường xuyên làm việc tại bàn.

## [5] AMOLED 1.92 inch
Với độ phân giải 480 × 408 pixels, Huawei Watch Fit 5 Pro có thể hiển thị cả thời gian và chỉ số hoạt động. Khi đang di chuyển, mặt ít chi tiết sẽ dễ đọc hơn.

## [4] Đồng bộ với điện thoại
Huawei Watch Fit 5 Pro kết nối qua Bluetooth v5.2, NFC. Ứng dụng Huawei Health giúp xem lại các buổi tập trên màn hình lớn và tùy chỉnh thông báo trên cổ tay.' ELSE description END,
  specs = CASE WHEN specs = 'Công nghệ màn hình: AMOLED;Kích thước màn hình: 1.92 inch;Độ phân giải: 480 × 408 pixels;Chất liệu mặt: Kính Sapphire;Chất liệu khung viền: Khung Nhôm - Viền Titanium;Chất liệu dây: Fluoro;Chu vi cổ tay phù hợp: 13 - 21 cm;Chống nước / Kháng nước: Chống nước 5 ATM - ISO 22810:2010 (Tắm, bơi vùng nước nông);Ứng dụng quản lý: Huawei Health;Định vị: Beidou, GPS, NAVIC, Galileo, GLONASS, QZSS, Băng tần kép (L1 và L5);Kết nối: Bluetooth v5.2, NFC;Kích thước mặt: 44.5mm;Độ rộng dây: 2 cm;Khả năng thay dây: Có;Kích thước, khối lượng: Dài 44.5mm - Ngang 40.8mm - Dày 9.5mm - Nặng 30.4g;Thời gian sạc: Khoảng 1 giờ;Cổng sạc: Đế sạc nam châm;Hỗ trợ nghe gọi: Nghe gọi ngay trên đồng hồ;Hệ điều hành: Harmony OS;Sản xuất tại: Trung Quốc'
  THEN 'Công nghệ màn hình: AMOLED;Kích thước màn hình: 1.92 inch;Độ phân giải: 480 × 408 pixels;Chất liệu mặt: Kính Sapphire;Chất liệu khung viền: Khung Nhôm - Viền Titanium;Chất liệu dây: Fluoro;Chu vi cổ tay phù hợp: 13 - 21 cm;Chống nước / Kháng nước: Chống nước 5 ATM - ISO 22810:2010 (Tắm, bơi vùng nước nông);Ứng dụng quản lý: Huawei Health;Định vị: Beidou, GPS, NAVIC, Galileo, GLONASS, QZSS, Băng tần kép (L1 và L5);Kết nối: Bluetooth v5.2, NFC;Kích thước mặt: 44.5mm;Độ rộng dây: 2 cm;Khả năng thay dây: Có;Kích thước, khối lượng: Dài 44.5mm - Ngang 40.8mm - Dày 9.5mm - Nặng 30.4g;Thời gian sạc: Khoảng 1 giờ;Cổng sạc: Đế sạc nam châm;Hỗ trợ nghe gọi: Nghe gọi ngay trên đồng hồ;Hệ điều hành: Harmony OS;Sản xuất tại: Trung Quốc;Kết nối được với hệ điều hành: Android 9.0 trở lên, iOS 13 trở lên' ELSE specs END
WHERE id = 562 AND sku = 'AK-562' AND name = 'Huawei Watch Fit 5 Pro';

UPDATE products SET
  description = CASE WHEN description = ('Samsung Galaxy Watch8 LTE 40mm trang bị màn hình Super AMOLED giúp đọc thông báo và theo dõi các chỉ số vận động ngay trên cổ tay. Khi tập luyện ngoài trời, bạn có thể chọn mặt đồng hồ ưu tiên thời gian và số bước.

Độ sáng, số thông báo và thời gian bật màn hình ảnh hưởng đến số ngày sử dụng giữa hai lần sạc. Khi tập ngoài trời, hãy chọn mặt đồng hồ có độ tương phản cao để xem nhanh thời gian và tiến độ.') AND image='/catalog/563-1.webp' AND gallery='/catalog/563-2.webp,/catalog/563-3.webp,/catalog/views/563-4.webp,/catalog/views/563-5.webp'
  THEN '## [1] Liên lạc qua LTE khi để điện thoại ở nhà
Galaxy Watch8 LTE 40 mm hỗ trợ kết nối di động với gói dịch vụ tương thích. Mặt Super AMOLED 1,34 inch giữ thân máy gọn trên cổ tay.

## [4] Super AMOLED 1.34 inch
Với độ phân giải 438 x 438 pixels, Samsung Galaxy Watch8 LTE 40mm có thể hiển thị cả thời gian và chỉ số hoạt động. Khi đang di chuyển, mặt ít chi tiết sẽ dễ đọc hơn.

## [5] Đồng bộ với điện thoại
Samsung Galaxy Watch8 LTE 40mm kết nối qua Wifi, Bluetooth v5.3, NFC. Ứng dụng Galaxy Wearable, Samsung Health, Samsung Health Monitor giúp xem lại các buổi tập trên màn hình lớn và tùy chỉnh thông báo trên cổ tay.' ELSE description END,
  specs = CASE WHEN specs = 'Công nghệ màn hình: Super AMOLED;Kích thước màn hình: 1.34 inch;Độ phân giải: 438 x 438 pixels;Thời gian sử dụng pin: Khoảng 40 giờ (Khi tắt Always-On-Display);Chất liệu mặt: Kính Sapphire;Chất liệu khung viền: Nhôm nguyên khối;Chất liệu dây: Silicone;Chống nước / Kháng nước: Chống nước 5 ATM - ISO 22810:2010 (Tắm, bơi vùng nước nông);Ứng dụng quản lý: Galaxy Wearable, Samsung Health, Samsung Health Monitor;Định vị: Băng tần kép (L1 và L5), Beidou, GLONASS, Galileo, GPS;Kết nối: Wifi, Bluetooth v5.3, NFC;Kích thước mặt: 40mm;Độ rộng dây: 2.69 cm;Khả năng thay dây: Có;Kích thước, khối lượng: Dài 42.7mm - Ngang 40.4mm - Dày 8.6mm - Nặng 30.1g;Thời gian sạc: Khoảng 1.1 giờ;Dung lượng pin: 325 mAh;Cổng sạc: Đế sạc nam châm;Sim: eSIM;Hỗ trợ nghe gọi: Nghe gọi độc lập'
  THEN 'Công nghệ màn hình: Super AMOLED;Kích thước màn hình: 1.34 inch;Độ phân giải: 438 x 438 pixels;Thời gian sử dụng pin: Khoảng 40 giờ (Khi tắt Always-On-Display);Chất liệu mặt: Kính Sapphire;Chất liệu khung viền: Nhôm nguyên khối;Chất liệu dây: Silicone;Chống nước / Kháng nước: Chống nước 5 ATM - ISO 22810:2010 (Tắm, bơi vùng nước nông);Ứng dụng quản lý: Galaxy Wearable, Samsung Health, Samsung Health Monitor;Định vị: Băng tần kép (L1 và L5), Beidou, GLONASS, Galileo, GPS;Kết nối: Wifi, Bluetooth v5.3, NFC;Kích thước mặt: 40mm;Độ rộng dây: 2.69 cm;Khả năng thay dây: Có;Kích thước, khối lượng: Dài 42.7mm - Ngang 40.4mm - Dày 8.6mm - Nặng 30.1g;Thời gian sạc: Khoảng 1.1 giờ;Dung lượng pin: 325 mAh;Cổng sạc: Đế sạc nam châm;Sim: eSIM;Hỗ trợ nghe gọi: Nghe gọi độc lập;Hệ điều hành: Wear OS được tùy biến bởi Samsung;Kết nối được với hệ điều hành: Android 12 trở lên dùng Google Mobile Service' ELSE specs END
WHERE id = 563 AND sku = 'AK-563' AND name = 'Samsung Galaxy Watch8 LTE 40mm';

UPDATE products SET
  description = CASE WHEN description = ('Huawei Watch GT Runner 2 trang bị màn hình AMOLED giúp đọc thông báo và theo dõi các chỉ số vận động ngay trên cổ tay. Khi tập luyện ngoài trời, bạn có thể chọn mặt đồng hồ ưu tiên thời gian và số bước.

Độ sáng, số thông báo và thời gian bật màn hình ảnh hưởng đến số ngày sử dụng giữa hai lần sạc. Khi tập ngoài trời, hãy chọn mặt đồng hồ có độ tương phản cao để xem nhanh thời gian và tiến độ.') AND image='/catalog/564-1.webp' AND gallery='/catalog/564-2.webp,/catalog/564-3.webp,/catalog/views/564-4.webp,/catalog/views/564-5.webp'
  THEN '## [4] Mặt tròn dành cho buổi chạy
Watch GT Runner 2 hiển thị dữ liệu trên tấm nền 466 × 466 pixel. Một mặt tập chỉ gồm thời gian, nhịp độ và quãng đường sẽ dễ đọc hơn khi tay chuyển động.

## [2] AMOLED 1.32 inch
Với độ phân giải 466 x 466 pixels, Huawei Watch GT Runner 2 có thể hiển thị cả thời gian và chỉ số hoạt động. Khi đang di chuyển, mặt ít chi tiết sẽ dễ đọc hơn.

## [5] Đồng bộ với điện thoại
Huawei Watch GT Runner 2 kết nối qua Wi-Fi 6, WLAN, Bluetooth v6.0. Ứng dụng Huawei Health giúp xem lại các buổi tập trên màn hình lớn và tùy chỉnh thông báo trên cổ tay.' ELSE description END,
  specs = CASE WHEN specs = 'Công nghệ màn hình: AMOLED;Kích thước màn hình: 1.32 inch;Độ phân giải: 466 x 466 pixels;Thời gian sử dụng pin: Khoảng 7 ngày (khi sử dụng thường xuyên), Khoảng 14 ngày (ở chế độ cơ bản);Chất liệu mặt: Kính cường lực Kunlun;Chất liệu khung viền: Hợp kim Titanium;Chất liệu dây: Nylon;Chu vi cổ tay phù hợp: 12 - 19;Chống nước / Kháng nước: Kháng nước IP69;Ứng dụng quản lý: Huawei Health;Định vị: GNSS, GPS, GLONASS, Băng tần kép (L1 và L5), QZSS, NAVIC, Beidou, Galileo;Kết nối: Wi-Fi 6, WLAN, Bluetooth v6.0;Kích thước mặt: 43.5mm;Độ rộng dây: 2.2 cm;Khả năng thay dây: Có;Thời gian sạc: Khoảng 45 phút;Cổng sạc: Sạc không dây;Hỗ trợ nghe gọi: Nghe gọi ngay trên đồng hồ;Tiện ích đặc biệt: Màn hình luôn hiển thị;Hệ điều hành: Harmony OS'
  THEN 'Công nghệ màn hình: AMOLED;Kích thước màn hình: 1.32 inch;Độ phân giải: 466 x 466 pixels;Thời gian sử dụng pin: Khoảng 7 ngày (khi sử dụng thường xuyên), Khoảng 14 ngày (ở chế độ cơ bản);Chất liệu mặt: Kính cường lực Kunlun;Chất liệu khung viền: Hợp kim Titanium;Chất liệu dây: Nylon;Chu vi cổ tay phù hợp: 12 - 19 cm;Chống nước / Kháng nước: Kháng nước IP69;Ứng dụng quản lý: Huawei Health;Định vị: GNSS, GPS, GLONASS, Băng tần kép (L1 và L5), QZSS, NAVIC, Beidou, Galileo;Kết nối: Wi-Fi 6, WLAN, Bluetooth v6.0;Kích thước mặt: 43.5mm;Độ rộng dây: 2.2 cm;Khả năng thay dây: Có;Thời gian sạc: Khoảng 45 phút;Cổng sạc: Sạc không dây;Hỗ trợ nghe gọi: Nghe gọi ngay trên đồng hồ;Tiện ích đặc biệt: Màn hình luôn hiển thị;Hệ điều hành: Harmony OS;Kết nối được với hệ điều hành: Android 9.0 trở lên, iOS 13 trở lên' ELSE specs END
WHERE id = 564 AND sku = 'AK-564' AND name = 'Huawei Watch GT Runner 2';

UPDATE products SET
  description = CASE WHEN description = ('Apple Watch SE 3 GPS 40mm trang bị màn hình OLED giúp đọc thông báo và theo dõi các chỉ số vận động ngay trên cổ tay. Khi tập luyện ngoài trời, bạn có thể chọn mặt đồng hồ ưu tiên thời gian và số bước.

Độ sáng, số thông báo và thời gian bật màn hình ảnh hưởng đến số ngày sử dụng giữa hai lần sạc. Khi tập ngoài trời, hãy chọn mặt đồng hồ có độ tương phản cao để xem nhanh thời gian và tiến độ.') AND image='/catalog/565-1.webp' AND gallery='/catalog/565-2.webp,/catalog/565-3.webp,/catalog/views/565-4.webp,/catalog/views/565-5.webp'
  THEN '## [4] Theo dõi lộ trình bằng GPS
Apple Watch SE 3 bản GPS 40 mm ghi nhận lộ trình ngoài trời. Khi lập kế hoạch chuyến đi, cần phân biệt thời lượng pin thông thường và chế độ tiết kiệm.

## [1] OLED 40mm
Với độ phân giải 324 x 394 pixels, Apple Watch SE 3 GPS 40mm có thể hiển thị cả thời gian và chỉ số hoạt động. Khi đang di chuyển, mặt ít chi tiết sẽ dễ đọc hơn.

## [5] Đồng bộ với điện thoại
Apple Watch SE 3 GPS 40mm kết nối qua Wifi, GPS, Bluetooth v5.3. Ứng dụng Watch giúp xem lại các buổi tập trên màn hình lớn và tùy chỉnh thông báo trên cổ tay.' ELSE description END,
  specs = CASE WHEN specs = 'Công nghệ màn hình: OLED;Độ phân giải: 324 x 394 pixels;Thời gian sử dụng pin: Khoảng 32 giờ ở chế độ tiết kiệm pin, Khoảng 18 giờ (ở chế độ sử dụng thông thường);Chất liệu mặt: Ion-X strengthened glass;Chất liệu khung viền: Nhôm;Chất liệu dây: Silicone;Chu vi cổ tay phù hợp: 13 - 20 cm;Chống nước / Kháng nước: Chống nước 5 ATM - ISO 22810:2010 (Tắm, bơi vùng nước nông);Ứng dụng quản lý: Watch;Định vị: QZSS, GPS, Galileo, GLONASS;Kết nối: Wifi, GPS, Bluetooth v5.3;Kích thước mặt: 40mm;Khả năng thay dây: Có;Kích thước, khối lượng: Dài 40mm - Ngang 34mm - Dày 10.7mm - Nặng 26.3g;Cổng sạc: Đế sạc nam châm;Hỗ trợ nghe gọi: Nghe gọi ngay trên đồng hồ;CPU: Apple S10;Bộ nhớ trong: 64 GB;Hệ điều hành: watchOS phiên bản mới nhất;Kết nối được với hệ điều hành: iPhone 11 trở lên, bao gồm iPhone SE (thế hệ thứ 2 trở lên), chạy iOS 27 trở lên'
  THEN 'Công nghệ màn hình: OLED;Độ phân giải: 324 x 394 pixels;Thời gian sử dụng pin: Khoảng 32 giờ ở chế độ tiết kiệm pin, Khoảng 18 giờ (ở chế độ sử dụng thông thường);Chất liệu mặt: Ion-X strengthened glass;Chất liệu khung viền: Nhôm;Chất liệu dây: Silicone;Chu vi cổ tay phù hợp: 13 - 20 cm;Chống nước / Kháng nước: Chống nước 5 ATM - ISO 22810:2010 (Tắm, bơi vùng nước nông);Ứng dụng quản lý: Watch;Định vị: QZSS, GPS, Galileo, GLONASS;Kết nối: Wifi, GPS, Bluetooth v5.3;Kích thước mặt: 40mm;Khả năng thay dây: Có;Kích thước, khối lượng: Dài 40mm - Ngang 34mm - Dày 10.7mm - Nặng 26.3g;Cổng sạc: Đế sạc nam châm;Hỗ trợ nghe gọi: Nghe gọi ngay trên đồng hồ;CPU: Apple S10;Bộ nhớ trong: 64 GB;Hệ điều hành: watchOS phiên bản mới nhất;Kết nối được với hệ điều hành: iPhone 11 trở lên, bao gồm iPhone SE (thế hệ thứ 2 trở lên), chạy iOS 27 trở lên' ELSE specs END
WHERE id = 565 AND sku = 'AK-565' AND name = 'Apple Watch SE 3 GPS 40mm';

UPDATE products SET
  description = CASE WHEN description = ('Huawei Watch Fit 4 trang bị màn hình AMOLED giúp đọc thông báo và theo dõi các chỉ số vận động ngay trên cổ tay. Khi tập luyện ngoài trời, bạn có thể chọn mặt đồng hồ ưu tiên thời gian và số bước.

Độ sáng, số thông báo và thời gian bật màn hình ảnh hưởng đến số ngày sử dụng giữa hai lần sạc. Khi tập ngoài trời, hãy chọn mặt đồng hồ có độ tương phản cao để xem nhanh thời gian và tiến độ.') AND image='/catalog/566-1.webp' AND gallery='/catalog/566-3.webp,/catalog/views/566-3.webp,/catalog/views/566-4.webp,/catalog/views/566-5.webp'
  THEN '## [3] Theo dõi hoạt động với khung nhôm nhẹ
Watch Fit 4 có màn hình 1,82 inch và dây tháo thay được. Bạn có thể đổi dây theo kích thước cổ tay mà vẫn giữ nguyên phần thân và dữ liệu.

## [2] AMOLED 1.82 inch
Với độ phân giải 480 × 408 pixels, Huawei Watch Fit 4 có thể hiển thị cả thời gian và chỉ số hoạt động. Khi đang di chuyển, mặt ít chi tiết sẽ dễ đọc hơn.

## [4] Đồng bộ với điện thoại
Huawei Watch Fit 4 kết nối qua Bluetooth v5.2. Ứng dụng Huawei Health giúp xem lại các buổi tập trên màn hình lớn và tùy chỉnh thông báo trên cổ tay.' ELSE description END,
  specs = CASE WHEN specs = 'Công nghệ màn hình: AMOLED;Kích thước màn hình: 1.82 inch;Độ phân giải: 480 × 408 pixels;Chất liệu mặt: Kính cường lực;Chất liệu khung viền: Hợp kim nhôm;Chất liệu dây: Silicone;Chu vi cổ tay phù hợp: Tím : 12 - 19 cm Xám - Trắng - Đen: 13 - 21 cm;Chống nước / Kháng nước: Chống nước 5 ATM - ISO 22810:2010 (Tắm, bơi vùng nước nông);Ứng dụng quản lý: Huawei Health;Định vị: QZSS, Beidou, GPS, Galileo, Băng tần kép (L1 và L5), GLONASS;Kết nối: Bluetooth v5.2;Kích thước mặt: 43mm;Độ rộng dây: 2 cm;Khả năng thay dây: Có;Kích thước, khối lượng: Dài 43mm - Ngang 38mm - Dày 9.5mm - Nặng 27g;Thời gian sạc: Khoảng 1.25 giờ;Cổng sạc: Đế sạc nam châm;Hỗ trợ nghe gọi: Nghe gọi ngay trên đồng hồ;Hệ điều hành: Harmony OS;Sản xuất tại: Trung Quốc'
  THEN 'Công nghệ màn hình: AMOLED;Kích thước màn hình: 1.82 inch;Độ phân giải: 480 × 408 pixels;Chất liệu mặt: Kính cường lực;Chất liệu khung viền: Hợp kim nhôm;Chất liệu dây: Silicone;Chu vi cổ tay phù hợp: Tím : 12 - 19 cm Xám - Trắng - Đen: 13 - 21 cm;Chống nước / Kháng nước: Chống nước 5 ATM - ISO 22810:2010 (Tắm, bơi vùng nước nông);Ứng dụng quản lý: Huawei Health;Định vị: QZSS, Beidou, GPS, Galileo, Băng tần kép (L1 và L5), GLONASS;Kết nối: Bluetooth v5.2;Kích thước mặt: 43mm;Độ rộng dây: 2 cm;Khả năng thay dây: Có;Kích thước, khối lượng: Dài 43mm - Ngang 38mm - Dày 9.5mm - Nặng 27g;Thời gian sạc: Khoảng 1.25 giờ;Cổng sạc: Đế sạc nam châm;Hỗ trợ nghe gọi: Nghe gọi ngay trên đồng hồ;Hệ điều hành: Harmony OS;Sản xuất tại: Trung Quốc;Cảm biến: Khí áp kế, Gia tốc kế, Con quay hồi chuyển, Cảm biến ánh sáng, Cảm biến nhịp tim quang học (PPG), Cảm biến từ;Kết nối được với hệ điều hành: iOS 13 trở lên, Android 8.0 trở lên' ELSE specs END
WHERE id = 566 AND sku = 'AK-566' AND name = 'Huawei Watch Fit 4';

UPDATE products SET
  description = CASE WHEN description = ('Thân vòng hẹp và nhẹ giúp giảm vướng khi gõ phím hoặc vận động. Màn hình dọc dành cho thông báo ngắn và các chỉ số tập luyện.

Dây TPU đi kèm có thể điều chỉnh cho cổ tay khoảng 135–210 mm. Đầu sạc từ tính gắn vào mặt sau của vòng.

Đeo vòng vừa vặn để cảm biến tiếp xúc ổn định với cổ tay khi vận động. Đồng bộ với ứng dụng điện thoại sau buổi tập để xem lại các khoảng hoạt động và so sánh tiến độ giữa các ngày.') AND image='/catalog/357-1.webp' AND gallery='/catalog/357-2.webp,/catalog/views/357-3.webp,/catalog/views/357-4.webp,/catalog/views/357-5.webp'
  THEN '## [5] Sạc từ tính ngay trên thân vòng
Smart Band 9 dùng đầu sạc từ tính áp vào mặt sau. Thân 15,8 g và màn hình dài 1,62 inch phù hợp khi muốn đeo cả ngày với ít vướng víu.

## [3] AMOLED 1,62 inch
Với độ phân giải 192 × 490, Xiaomi Smart Band 9 có thể hiển thị cả thời gian và chỉ số hoạt động. Khi đang di chuyển, mặt ít chi tiết sẽ dễ đọc hơn.

## [4] Đồng bộ với điện thoại
Xiaomi Smart Band 9 kết nối qua Bluetooth 5.4. Ứng dụng Mi Fitness giúp xem lại các buổi tập trên màn hình lớn và tùy chỉnh thông báo trên cổ tay.' ELSE description END,
  specs = CASE WHEN specs = 'Màn hình: AMOLED 1,62 inch;Độ phân giải: 192 × 490;Độ sáng: 1200 nit;Pin: 233 mAh;Sạc: Từ tính;Thời gian sạc: Khoảng 1 giờ;Thời gian dùng điển hình: 21 ngày;Khối lượng thân: 15,8 g;Kháng nước: 5 ATM;Ứng dụng: Mi Fitness;Kết nối: Bluetooth 5.4'
  THEN 'Màn hình: AMOLED 1,62 inch;Độ phân giải: 192 × 490;Độ sáng: 1200 nit;Pin: 233 mAh;Sạc: Từ tính;Thời gian sạc: Khoảng 1 giờ;Thời gian dùng điển hình: 21 ngày;Khối lượng thân: 15,8 g;Kháng nước: 5 ATM;Ứng dụng: Mi Fitness;Kết nối: Bluetooth 5.4;Kích thước thân: 46,53 × 21,63 × 10,95 mm' ELSE specs END
WHERE id = 357 AND sku = 'AK-357' AND name = 'Xiaomi Smart Band 9';

UPDATE products SET
  description = CASE WHEN description = ('Màn hình rộng hơn bản Smart Band 9 giúp xem nhiều chỉ số trong cùng một buổi tập. Định vị GNSS tích hợp hỗ trợ ghi lại lộ trình ngoài trời.

Khi theo dõi quãng đường, hãy chờ vòng nhận tín hiệu định vị trước khi bắt đầu. Sử dụng GNSS thường xuyên sẽ làm pin giảm nhanh hơn.

Đeo vòng vừa vặn để cảm biến tiếp xúc ổn định với cổ tay khi vận động. Đồng bộ với ứng dụng điện thoại sau buổi tập để xem lại các khoảng hoạt động và so sánh tiến độ giữa các ngày.') AND image='/catalog/358-1.webp' AND gallery='/catalog/358-2.webp,/catalog/358-3.webp,/catalog/views/358-4.webp,/catalog/views/358-5.webp'
  THEN '## [3] Ghi đường chạy bằng GNSS
Smart Band 9 Pro tích hợp định vị để ghi lộ trình ngoài trời. Màn hình 1,74 inch rộng hơn dạng vòng thon, đủ chỗ cho các ô số liệu đặt cạnh nhau.

## [1] AMOLED 1,74 inch
Với độ phân giải 336 × 480, Xiaomi Smart Band 9 Pro có thể hiển thị cả thời gian và chỉ số hoạt động. Khi đang di chuyển, mặt ít chi tiết sẽ dễ đọc hơn.

## [5] Đồng bộ với điện thoại
Xiaomi Smart Band 9 Pro kết nối qua Bluetooth 5.4. Ứng dụng Mi Fitness giúp xem lại các buổi tập trên màn hình lớn và tùy chỉnh thông báo trên cổ tay.' ELSE description END,
  specs = CASE WHEN specs = 'Màn hình: AMOLED 1,74 inch;Độ phân giải: 336 × 480;Độ sáng: 1200 nit;Pin: 350 mAh;Kết nối: Bluetooth 5.4;Định vị: GNSS;Khối lượng thân: 24,5 g;Kích thước: 43,27 × 32,49 × 10,8 mm;Kháng nước: 5 ATM;Ứng dụng: Mi Fitness;Sạc: Từ tính'
  THEN 'Màn hình: AMOLED 1,74 inch;Độ phân giải: 336 × 480;Độ sáng: 1200 nit;Pin: 350 mAh;Kết nối: Bluetooth 5.4;Định vị: GNSS;Khối lượng thân: 24,5 g;Kích thước: 43,27 × 32,49 × 10,8 mm;Kháng nước: 5 ATM;Ứng dụng: Mi Fitness;Sạc: Từ tính;Thời gian dùng điển hình: 21 ngày' ELSE specs END
WHERE id = 358 AND sku = 'AK-358' AND name = 'Xiaomi Smart Band 9 Pro';

UPDATE products SET
  description = CASE WHEN description = ('Huawei Band 11 Aluminium sử dụng màn hình AMOLED để hiển thị thời gian, thông báo và tiến độ vận động. Bạn có thể theo dõi số bước trong ngày và xem lại các buổi tập trên điện thoại đã ghép nối.

Đeo vòng vừa vặn để cảm biến tiếp xúc ổn định với cổ tay khi vận động. Đồng bộ với ứng dụng điện thoại sau buổi tập để xem lại các khoảng hoạt động và so sánh tiến độ giữa các ngày.') AND image='/catalog/567-1.webp' AND gallery='/catalog/567-2.webp,/catalog/567-3.webp,/catalog/views/567-4.webp,/catalog/views/567-5.webp'
  THEN '## [4] Khung nhôm với màn hình dọc
Band 11 Aluminium có màn hình AMOLED cao 482 pixel. Khi bật chế độ luôn hiển thị, bạn có thể xem giờ nhanh nhưng cần sạc thường xuyên hơn.

## [3] AMOLED 1.62 inch
Với độ phân giải 286 x 482 pixels, Huawei Band 11 Aluminium có thể hiển thị cả thời gian và chỉ số hoạt động. Khi đang di chuyển, mặt ít chi tiết sẽ dễ đọc hơn.

## [5] Đồng bộ với điện thoại
Huawei Band 11 Aluminium kết nối qua Bluetooth v6.0. Ứng dụng Huawei Health giúp xem lại các buổi tập trên màn hình lớn và tùy chỉnh thông báo trên cổ tay.' ELSE description END,
  specs = CASE WHEN specs = 'Công nghệ màn hình: AMOLED;Kích thước màn hình: 1.62 inch;Độ phân giải: 286 x 482 pixels;Thời gian sử dụng pin: Khoảng 3 ngày (khi bật Always On Display), Khoảng 8 ngày (ở chế độ cơ bản);Chất liệu mặt: Kính cường lực;Chất liệu khung viền: Hợp kim nhôm;Chất liệu dây: Cao su;Chu vi cổ tay phù hợp: 13 - 21 cm;Chống nước / Kháng nước: Kháng nước 5 ATM (Tắm, đi mưa thoải mái);Ứng dụng quản lý: Huawei Health;Kết nối: Bluetooth v6.0;Kích thước mặt: 42.6mm;Độ rộng dây: 2.2 cm;Khả năng thay dây: Có;Thời gian sạc: Khoảng 45 phút;Dung lượng pin: 300 mAh;Cổng sạc: Đế sạc nam châm;Hệ điều hành: Harmony OS;Sản xuất tại: Trung Quốc;Thời gian ra mắt: 03/2026'
  THEN 'Công nghệ màn hình: AMOLED;Kích thước màn hình: 1.62 inch;Độ phân giải: 286 x 482 pixels;Thời gian sử dụng pin: Khoảng 3 ngày (khi bật Always On Display), Khoảng 8 ngày (ở chế độ cơ bản);Chất liệu mặt: Kính cường lực;Chất liệu khung viền: Hợp kim nhôm;Chất liệu dây: Cao su;Chu vi cổ tay phù hợp: 13 - 21 cm;Chống nước / Kháng nước: Kháng nước 5 ATM (Tắm, đi mưa thoải mái);Ứng dụng quản lý: Huawei Health;Kết nối: Bluetooth v6.0;Kích thước mặt: 42.6mm;Độ rộng dây: 2.2 cm;Khả năng thay dây: Có;Thời gian sạc: Khoảng 45 phút;Dung lượng pin: 300 mAh;Cổng sạc: Đế sạc nam châm;Hệ điều hành: Harmony OS;Sản xuất tại: Trung Quốc;Thời gian ra mắt: 03/2026;Cảm biến: Con quay hồi chuyển, Cảm biến ánh sáng, Cảm biến từ, Cảm biến nhịp tim quang học (PPG), Gia tốc kế;Kết nối được với hệ điều hành: iOS 13 trở lên, Android 9.0 trở lên' ELSE specs END
WHERE id = 567 AND sku = 'AK-567' AND name = 'Huawei Band 11 Aluminium';

UPDATE products SET
  description = CASE WHEN description = ('Xiaomi Smart Band 10 Pro sử dụng màn hình AMOLED để hiển thị thời gian, thông báo và tiến độ vận động. Bạn có thể theo dõi số bước trong ngày và xem lại các buổi tập trên điện thoại đã ghép nối.

Đeo vòng vừa vặn để cảm biến tiếp xúc ổn định với cổ tay khi vận động. Đồng bộ với ứng dụng điện thoại sau buổi tập để xem lại các khoảng hoạt động và so sánh tiến độ giữa các ngày.') AND image='/catalog/568-1.webp' AND gallery='/catalog/568-3.webp,/catalog/views/568-3.webp,/catalog/views/568-4.webp,/catalog/views/568-5.webp'
  THEN '## [5] Mặt vòng rộng cho số liệu buổi tập
Smart Band 10 Pro bố trí màn hình 1,74 inch theo dạng chữ nhật. Bạn có thể giữ mặt hiển thị trong buổi tập và tắt chế độ luôn sáng vào ngày nghỉ.

## [2] AMOLED 1.74 inch
Với độ phân giải 480 x 336 pixels, Xiaomi Smart Band 10 Pro có thể hiển thị cả thời gian và chỉ số hoạt động. Khi đang di chuyển, mặt ít chi tiết sẽ dễ đọc hơn.

## [4] Đồng bộ với điện thoại
Xiaomi Smart Band 10 Pro kết nối qua Bluetooth v5.4. Ứng dụng Mi Fitness giúp xem lại các buổi tập trên màn hình lớn và tùy chỉnh thông báo trên cổ tay.' ELSE description END,
  specs = CASE WHEN specs = 'Công nghệ màn hình: AMOLED;Kích thước màn hình: 1.74 inch;Độ phân giải: 480 x 336 pixels;Thời gian sử dụng pin: Khoảng 7 ngày (khi bật Always On Display), Khoảng 21 ngày (ở chế độ cơ bản);Chất liệu mặt: Kính cường lực 2.5D;Chất liệu khung viền: Hợp kim nhôm;Chất liệu dây: TPU;Chu vi cổ tay phù hợp: 13.5 - 20.5;Chống nước / Kháng nước: Kháng nước 5 ATM (Tắm, bơi vùng nước nông);Ứng dụng quản lý: Mi Fitness;Định vị: GPS, QZSS, Galileo, GLONASS, GNSS, BDS;Kết nối: Bluetooth v5.4;Kích thước mặt: 46mm;Độ rộng dây: 2 cm;Khả năng thay dây: Có;Thời gian sạc: Khoảng 2 giờ;Dung lượng pin: 350 mAh;Cổng sạc: Dây sạc nam châm;Hệ điều hành: HyperOS;Sản xuất tại: Trung Quốc'
  THEN 'Công nghệ màn hình: AMOLED;Kích thước màn hình: 1.74 inch;Độ phân giải: 480 x 336 pixels;Thời gian sử dụng pin: Khoảng 7 ngày (khi bật Always On Display), Khoảng 21 ngày (ở chế độ cơ bản);Chất liệu mặt: Kính cường lực 2.5D;Chất liệu khung viền: Hợp kim nhôm;Chất liệu dây: TPU;Chu vi cổ tay phù hợp: 13.5 - 20.5 cm;Chống nước / Kháng nước: Kháng nước 5 ATM (Tắm, bơi vùng nước nông);Ứng dụng quản lý: Mi Fitness;Định vị: GPS, QZSS, Galileo, GLONASS, GNSS, BDS;Kết nối: Bluetooth v5.4;Kích thước mặt: 46mm;Độ rộng dây: 2 cm;Khả năng thay dây: Có;Thời gian sạc: Khoảng 2 giờ;Dung lượng pin: 350 mAh;Cổng sạc: Dây sạc nam châm;Hệ điều hành: HyperOS;Sản xuất tại: Trung Quốc;Cảm biến: Cảm biến từ, Con quay hồi chuyển, Cảm biến ánh sáng môi trường, Cảm biến nhịp tim quang học (PPG), Cảm biến gia tốc;Kết nối được với hệ điều hành: iOS 14.0 trở lên, Android 8.0 trở lên' ELSE specs END
WHERE id = 568 AND sku = 'AK-568' AND name = 'Xiaomi Smart Band 10 Pro';

UPDATE products SET
  description = CASE WHEN description = ('Huawei Band 11 Pro sử dụng màn hình AMOLED để hiển thị thời gian, thông báo và tiến độ vận động. Bạn có thể theo dõi số bước trong ngày và xem lại các buổi tập trên điện thoại đã ghép nối.

Đeo vòng vừa vặn để cảm biến tiếp xúc ổn định với cổ tay khi vận động. Đồng bộ với ứng dụng điện thoại sau buổi tập để xem lại các khoảng hoạt động và so sánh tiến độ giữa các ngày.') AND image='/catalog/569-1.webp' AND gallery='/catalog/569-2.webp,/catalog/views/569-3.webp,/catalog/views/569-4.webp,/catalog/views/569-5.webp'
  THEN '## [3] Đọc dữ liệu khi đổi góc cổ tay
Band 11 Pro có khung hiển thị thon với độ phân giải 286 × 482 pixel. Mặt đồng hồ chữ số lớn phù hợp khi chỉ có thể nhìn nhanh lúc vận động.

## [1] AMOLED 1.62 inch
Với độ phân giải 286 x 482 pixels, Huawei Band 11 Pro có thể hiển thị cả thời gian và chỉ số hoạt động. Khi đang di chuyển, mặt ít chi tiết sẽ dễ đọc hơn.

## [5] Đồng bộ với điện thoại
Huawei Band 11 Pro kết nối qua Bluetooth v6.0. Ứng dụng Huawei Health giúp xem lại các buổi tập trên màn hình lớn và tùy chỉnh thông báo trên cổ tay.' ELSE description END,
  specs = CASE WHEN specs = 'Công nghệ màn hình: AMOLED;Kích thước màn hình: 1.62 inch;Độ phân giải: 286 x 482 pixels;Thời gian sử dụng pin: Khoảng 3 ngày (khi bật Always On Display), Khoảng 8 ngày (ở chế độ cơ bản);Chất liệu mặt: Kính cường lực;Chất liệu khung viền: Hợp kim nhôm;Chất liệu dây: Cao su;Chu vi cổ tay phù hợp: 13 - 21 cm;Chống nước / Kháng nước: Kháng nước 5 ATM (Tắm, đi mưa thoải mái);Ứng dụng quản lý: Huawei Health;Định vị: GNSS;Kết nối: Bluetooth v6.0;Kích thước mặt: 42.6mm;Độ rộng dây: 2.2 cm;Khả năng thay dây: Có;Thời gian sạc: Khoảng 45 phút;Dung lượng pin: 300 mAh;Cổng sạc: Đế sạc nam châm;Hệ điều hành: Harmony OS;Sản xuất tại: Trung Quốc'
  THEN 'Công nghệ màn hình: AMOLED;Kích thước màn hình: 1.62 inch;Độ phân giải: 286 x 482 pixels;Thời gian sử dụng pin: Khoảng 3 ngày (khi bật Always On Display), Khoảng 8 ngày (ở chế độ cơ bản);Chất liệu mặt: Kính cường lực;Chất liệu khung viền: Hợp kim nhôm;Chất liệu dây: Cao su;Chu vi cổ tay phù hợp: 13 - 21 cm;Chống nước / Kháng nước: Kháng nước 5 ATM (Tắm, đi mưa thoải mái);Ứng dụng quản lý: Huawei Health;Định vị: GNSS;Kết nối: Bluetooth v6.0;Kích thước mặt: 42.6mm;Độ rộng dây: 2.2 cm;Khả năng thay dây: Có;Thời gian sạc: Khoảng 45 phút;Dung lượng pin: 300 mAh;Cổng sạc: Đế sạc nam châm;Hệ điều hành: Harmony OS;Sản xuất tại: Trung Quốc;Cảm biến: Con quay hồi chuyển, Gia tốc kế, Cảm biến nhịp tim quang học (PPG), Cảm biến ánh sáng, Cảm biến từ;Kết nối được với hệ điều hành: Android 9.0 trở lên, iOS 13 trở lên' ELSE specs END
WHERE id = 569 AND sku = 'AK-569' AND name = 'Huawei Band 11 Pro';

UPDATE products SET
  description = CASE WHEN description = ('Samsung Galaxy Fit3 sử dụng màn hình AMOLED để hiển thị thời gian, thông báo và tiến độ vận động. Bạn có thể theo dõi số bước trong ngày và xem lại các buổi tập trên điện thoại đã ghép nối.

Đeo vòng vừa vặn để cảm biến tiếp xúc ổn định với cổ tay khi vận động. Đồng bộ với ứng dụng điện thoại sau buổi tập để xem lại các khoảng hoạt động và so sánh tiến độ giữa các ngày.') AND image='/catalog/570-1.webp' AND gallery='/catalog/570-3.webp,/catalog/views/570-3.webp,/catalog/views/570-4.webp,/catalog/views/570-5.webp'
  THEN '## [5] Đọc tin nhắn trên màn hình 1,6 inch
Galaxy Fit3 có tấm nền AMOLED với 402 điểm ảnh theo chiều dọc. Màn hình đủ để xem người gửi và dòng đầu của thông báo ngay trên cổ tay.

## [3] AMOLED 1.6 inch
Với độ phân giải 256 x 402 pixels, Samsung Galaxy Fit3 có thể hiển thị cả thời gian và chỉ số hoạt động. Khi đang di chuyển, mặt ít chi tiết sẽ dễ đọc hơn.

## [1] Đồng bộ với điện thoại
Samsung Galaxy Fit3 kết nối qua Bluetooth v5.3. Ứng dụng Galaxy Wearable, Samsung Health giúp xem lại các buổi tập trên màn hình lớn và tùy chỉnh thông báo trên cổ tay.' ELSE description END,
  specs = CASE WHEN specs = 'Công nghệ màn hình: AMOLED;Kích thước màn hình: 1.6 inch;Độ phân giải: 256 x 402 pixels;Thời gian sử dụng pin: Khoảng 13 ngày;Chất liệu mặt: Kính thường;Chất liệu khung viền: Nhôm;Chất liệu dây: Silicone;Chống nước / Kháng nước: Kháng nước 5 ATM (Tắm, bơi vùng nước nông);Ứng dụng quản lý: Galaxy Wearable, Samsung Health;Kết nối: Bluetooth v5.3;Kích thước mặt: 40mm;Độ rộng dây: 2.4 cm;Khả năng thay dây: Có;Kích thước, khối lượng: Dài 42.9mm - Ngang 28.8mm - Dày 9.9mm - Nặng 36.8g;Thời gian sạc: Khoảng 1.5 giờ;Dung lượng pin: 208 mAh;Cổng sạc: Đế sạc nam châm;Bộ nhớ trong: 256 MB;Hệ điều hành: FreeRTOS;Kết nối được với hệ điều hành: Android 10.0 trở lên'
  THEN 'Công nghệ màn hình: AMOLED;Kích thước màn hình: 1.6 inch;Độ phân giải: 256 x 402 pixels;Thời gian sử dụng pin: Khoảng 13 ngày;Chất liệu mặt: Kính thường;Chất liệu khung viền: Nhôm;Chất liệu dây: Silicone;Chống nước / Kháng nước: Kháng nước 5 ATM (Tắm, bơi vùng nước nông);Ứng dụng quản lý: Galaxy Wearable, Samsung Health;Kết nối: Bluetooth v5.3;Kích thước mặt: 40mm;Độ rộng dây: 2.4 cm;Khả năng thay dây: Có;Kích thước, khối lượng: Dài 42.9mm - Ngang 28.8mm - Dày 9.9mm - Nặng 36.8g;Thời gian sạc: Khoảng 1.5 giờ;Dung lượng pin: 208 mAh;Cổng sạc: Đế sạc nam châm;Bộ nhớ trong: 256 MB;Hệ điều hành: FreeRTOS;Kết nối được với hệ điều hành: Android 10.0 trở lên;Cảm biến: Gia tốc kế, Cảm biến áp suất không khí, Con quay hồi chuyển, Cảm biến nhịp tim, Cảm biến ánh sáng' ELSE specs END
WHERE id = 570 AND sku = 'AK-570' AND name = 'Samsung Galaxy Fit3';

UPDATE products SET
  description = CASE WHEN description = ('Huawei Band 9 sử dụng màn hình AMOLED để hiển thị thời gian, thông báo và tiến độ vận động. Bạn có thể theo dõi số bước trong ngày và xem lại các buổi tập trên điện thoại đã ghép nối.

Đeo vòng vừa vặn để cảm biến tiếp xúc ổn định với cổ tay khi vận động. Đồng bộ với ứng dụng điện thoại sau buổi tập để xem lại các khoảng hoạt động và so sánh tiến độ giữa các ngày.') AND image='/catalog/571-1.webp' AND gallery='/catalog/571-2.webp,/catalog/views/571-3.webp,/catalog/views/571-4.webp,/catalog/views/571-5.webp'
  THEN '## [4] Vòng nhỏ cho nhu cầu đeo liên tục
Band 9 của Huawei dùng màn hình 1,47 inch với dây điều chỉnh theo nấc. Thời lượng tối đa 14 ngày được tính ở cấu hình sử dụng tiết kiệm hơn chế độ luôn sáng.

## [1] AMOLED 1.47 inch
Với độ phân giải 194 x 368 pixels, Huawei Band 9 có thể hiển thị cả thời gian và chỉ số hoạt động. Khi đang di chuyển, mặt ít chi tiết sẽ dễ đọc hơn.

## [5] Đồng bộ với điện thoại
Huawei Band 9 kết nối qua Bluetooth v5.0. Ứng dụng Huawei Health giúp xem lại các buổi tập trên màn hình lớn và tùy chỉnh thông báo trên cổ tay.' ELSE description END,
  specs = CASE WHEN specs = 'Công nghệ màn hình: AMOLED;Kích thước màn hình: 1.47 inch;Độ phân giải: 194 x 368 pixels;Thời gian sử dụng pin: Khoảng 14 ngày (thời gian sử dụng tối đa), Khoảng 3 ngày (khi bật Always On Display);Chất liệu mặt: Kính cường lực;Chất liệu khung viền: Nhựa;Chất liệu dây: Cao su;Chu vi cổ tay phù hợp: 14 - 21 cm;Chống nước / Kháng nước: Chống nước 5 ATM - ISO 22810:2010 (Tắm, bơi vùng nước nông);Ứng dụng quản lý: Huawei Health;Kết nối: Bluetooth v5.0;Kích thước mặt: 43.45;Khả năng thay dây: Có;Kích thước, khối lượng: 43.45 - 24.86 - 8.99 - 14;Thời gian sạc: Khoảng 45 phút;Dung lượng pin: 189 mAh;Cổng sạc: Dây sạc nam châm;Tiện ích đặc biệt: Màn hình luôn hiển thị;Hệ điều hành: Harmony OS;Sản xuất tại: Trung Quốc'
  THEN 'Công nghệ màn hình: AMOLED;Kích thước màn hình: 1.47 inch;Độ phân giải: 194 x 368 pixels;Thời gian sử dụng pin: Khoảng 14 ngày (thời gian sử dụng tối đa), Khoảng 3 ngày (khi bật Always On Display);Chất liệu mặt: Kính cường lực;Chất liệu khung viền: Nhựa;Chất liệu dây: Cao su;Chu vi cổ tay phù hợp: 14 - 21 cm;Chống nước / Kháng nước: Chống nước 5 ATM - ISO 22810:2010 (Tắm, bơi vùng nước nông);Ứng dụng quản lý: Huawei Health;Kết nối: Bluetooth v5.0;Kích thước mặt: 43.45;Khả năng thay dây: Có;Kích thước, khối lượng: 43.45 - 24.86 - 8.99 - 14;Thời gian sạc: Khoảng 45 phút;Dung lượng pin: 189 mAh;Cổng sạc: Dây sạc nam châm;Tiện ích đặc biệt: Màn hình luôn hiển thị;Hệ điều hành: Harmony OS;Sản xuất tại: Trung Quốc;Cảm biến: Cảm biến ánh sáng môi trường, Cảm biến nhịp tim quang học (PPG), Cảm biến từ, Con quay hồi chuyển, Gia tốc kế;Kết nối được với hệ điều hành: Android 8.0 trở lên, iOS 13 trở lên' ELSE specs END
WHERE id = 571 AND sku = 'AK-571' AND name = 'Huawei Band 9';

UPDATE products SET
  description = CASE WHEN description = ('Xiaomi Smart Band 10 sử dụng màn hình AMOLED 1,72 inch để hiển thị thời gian, thông báo và tiến độ vận động. Bạn có thể theo dõi số bước trong ngày và xem lại các buổi tập trên điện thoại đã ghép nối.

Đeo vòng vừa vặn để cảm biến tiếp xúc ổn định với cổ tay khi vận động. Đồng bộ với ứng dụng điện thoại sau buổi tập để xem lại các khoảng hoạt động và so sánh tiến độ giữa các ngày.') AND image='/catalog/572-1.webp' AND gallery='/catalog/572-2.webp,/catalog/572-3.webp,/catalog/views/572-4.webp,/catalog/views/572-5.webp'
  THEN '## [3] Hiển thị rõ khi chuyển ra ngoài trời
Smart Band 10 có độ sáng HBM tới 1500 nit trên màn hình 1,72 inch. Chế độ sáng cao giúp nhìn các chữ số khi ánh sáng xung quanh tăng.

## [4] AMOLED 1,72 inch
Với độ phân giải 212 × 520, Xiaomi Smart Band 10 có thể hiển thị cả thời gian và chỉ số hoạt động. Khi đang di chuyển, mặt ít chi tiết sẽ dễ đọc hơn.

## [5] Đồng bộ với điện thoại
Xiaomi Smart Band 10 kết nối qua Bluetooth 5.4. Ứng dụng Mi Fitness giúp xem lại các buổi tập trên màn hình lớn và tùy chỉnh thông báo trên cổ tay.' ELSE description END,
  specs = CASE WHEN specs = 'Màn hình: AMOLED 1,72 inch;Độ phân giải: 212 × 520;Độ sáng HBM: 1500 nit;Pin: 233 mAh;Khối lượng thân: 15,95 g;Kích thước: 46,57 × 22,54 × 10,95 mm;Cảm biến: Gia tốc, con quay hồi chuyển, la bàn;Kháng nước: 5 ATM;Ứng dụng: Mi Fitness;Sạc: Từ tính;Kết nối: Bluetooth 5.4'
  THEN 'Màn hình: AMOLED 1,72 inch;Độ phân giải: 212 × 520;Độ sáng HBM: 1500 nit;Pin: 233 mAh;Khối lượng thân: 15,95 g;Kích thước: 46,57 × 22,54 × 10,95 mm;Cảm biến: Gia tốc, con quay hồi chuyển, la bàn;Kháng nước: 5 ATM;Ứng dụng: Mi Fitness;Sạc: Từ tính;Kết nối: Bluetooth 5.4;Thời gian dùng điển hình: 21 ngày' ELSE specs END
WHERE id = 572 AND sku = 'AK-572' AND name = 'Xiaomi Smart Band 10';
