ALTER TABLE categories ADD COLUMN parent_id bigint REFERENCES categories;
ALTER TABLE products ADD COLUMN description text NOT NULL DEFAULT '';
ALTER TABLE ratings ADD COLUMN comment text NOT NULL DEFAULT '', ADD COLUMN updated_at timestamptz DEFAULT now();
INSERT INTO categories(id,name) VALUES(201,'Linh kiện PC');
INSERT INTO categories(id,name,parent_id) VALUES
(202,'Bộ vi xử lý (CPU)',201),(203,'Card đồ họa',201),(204,'Bo mạch chủ',201),(205,'Bộ nhớ RAM',201),
(206,'Ổ cứng SSD',201),(207,'Ổ cứng HDD',201),(208,'Nguồn máy tính',201),(209,'Vỏ máy tính',201),
(210,'Điện thoại cao cấp',1),(211,'Điện thoại phổ thông',1),
(212,'Laptop văn phòng',2),(213,'Laptop gaming',2),
(214,'Màn hình đồ họa',3),(215,'Màn hình gaming',3),
(216,'Tai nghe',4),(217,'Loa Bluetooth',4),
(218,'Chuột máy tính',5),(219,'Bàn phím',5),(220,'Pin dự phòng',5),
(221,'Máy ảnh kỹ thuật số',101),(222,'Camera hành trình',101),(223,'Flycam',101),
(224,'Tay cầm chơi game',102),(225,'Phụ kiện gaming',102),(226,'Máy chơi game',102),
(227,'Thiết bị vệ sinh',103),(228,'Thiết bị nhà bếp',103),
(229,'Đồng hồ thông minh',104),(230,'Vòng đeo tay',104);
UPDATE products p SET category_id=m.child,description=m.info FROM (VALUES
(1,210,'Màn hình OLED 6,9 inch dành nhiều không gian cho phim và tài liệu. Bộ nhớ 256 GB giúp bạn lưu ảnh từ camera 48 MP ngay trên máy.'),
(2,212,'Màn hình 14 inch vừa gọn để mang theo mỗi ngày. RAM 16 GB hỗ trợ mở nhiều tài liệu và ứng dụng cùng lúc, còn ổ SSD 512 GB dành cho dữ liệu làm việc.'),
(3,216,'Chống ồn chủ động giúp bạn tập trung khi di chuyển hoặc làm việc ở không gian chung. Bluetooth 5.3 kết nối không dây với điện thoại và laptop. Thời lượng pin công bố lên đến 40 giờ.'),
(4,214,'Tấm nền IPS 27 inch hiển thị hình ảnh 4K chi tiết. Tần số 120 Hz cho chuyển động mượt khi cuộn trang và dựng video.'),
(5,218,'Chuột nhỏ gọn kết nối qua Bluetooth, giúp bạn giữ cổng USB cho các thiết bị khác. Độ nhạy 1600 DPI phù hợp với công việc văn phòng.'),
(6,211,'Màn hình AMOLED 6,4 inch kết hợp pin 5000 mAh cho nhu cầu đọc tin, xem phim và liên lạc hằng ngày.'),
(7,216,'Tai nghe nhỏ gọn có chống ồn chủ động. Hộp sạc mang lại tổng thời gian nghe lên đến 24 giờ.'),
(8,213,'Màn hình 165 Hz dành cho các tựa game có nhịp độ nhanh. RAM 32 GB và SSD 1 TB cho phép vừa chơi vừa chạy các công cụ ghi hình.'),
(9,214,'Màn hình IPS Full HD 24 inch phù hợp với bàn làm việc nhỏ và các tác vụ chỉnh sửa ảnh cơ bản.'),
(10,219,'Bố cục 68 phím dành thêm không gian cho chuột. Switch linear cho hành trình phím liền mạch.'),
(11,210,'Màn hình 6,1 inch gọn trong tay, kết hợp RAM 8 GB và bộ nhớ 128 GB cho ứng dụng và ảnh cá nhân.'),
(12,217,'Loa 30 W với thời gian phát lên đến 12 giờ, phù hợp cho buổi nghe nhạc cùng bạn bè ở nhà hoặc ngoài trời.'),
(13,212,'RAM 16 GB giúp bạn chuyển giữa tài liệu và trình duyệt khi học tập. SSD 256 GB thích hợp cho các tệp làm việc hằng ngày.'),
(14,215,'Màn hình 32 inch kết hợp độ phân giải QHD với tần số 180 Hz. Hãy kiểm tra đầu ra của card đồ họa để tận dụng tần số quét tối đa.'),
(15,220,'Pin dự phòng 20000 mAh hỗ trợ công suất 30 W. Tốc độ sạc còn phụ thuộc thiết bị và dây cáp.'),
(16,211,'RAM 6 GB và pin 4500 mAh đáp ứng các nhu cầu cơ bản như nhắn tin, gọi video và xem bản đồ.'),
(101,221,'Cảm biến full frame 33 MP cho phép cắt cúp khi hậu kỳ. Máy cũng hỗ trợ quay video 4K.'),
(102,221,'Cảm biến APS-C 24 MP phù hợp để chụp đường phố, chân dung và lưu lại các chuyến đi.'),
(103,222,'Camera ghi hình 4K và hỗ trợ chống nước đến 10 m, phù hợp ghi lại hoạt động ngoài trời.'),
(104,223,'Góc quay trên cao với video 4K. Thời gian bay tối đa 30 phút thay đổi theo gió và điều kiện sử dụng.'),
(105,224,'Tay cầm Bluetooth giúp chơi game từ xa mà không cần kéo dây. Pin hỗ trợ đến 12 giờ chơi.'),
(106,225,'Chuột USB có đèn RGB và độ nhạy tối đa 16000 DPI dành cho góc máy chơi game.'),
(107,225,'Kết nối USB và âm thanh 7.1 giúp phân biệt hướng âm khi chơi game trên máy tính.'),
(108,226,'Máy chơi game cầm tay với màn hình OLED 7 inch và bộ nhớ 256 GB để lưu thư viện trò chơi.'),
(109,227,'Bộ lọc HEPA dành cho phòng có diện tích đến 40 m². Đặt máy ở vị trí thoáng để không cản luồng khí.'),
(110,228,'Khoang 6 lít cho phép chuẩn bị nhiều phần ăn cùng lúc. Công suất 1800 W thích hợp cho các món chiên và nướng.'),
(111,227,'Lực hút 5000 Pa hỗ trợ làm sạch bụi sàn. Thời gian hoạt động lên đến 180 phút tùy chế độ.'),
(112,228,'Bình nước 1,5 lít giúp bạn pha nhiều tách liên tiếp. Hệ thống bơm có áp suất tối đa 15 bar.'),
(113,229,'Màn hình AMOLED màu sắc rõ nét và pin đến 48 giờ phù hợp cho lịch vận động hằng ngày.'),
(114,229,'Đồng hồ màu đen với màn hình AMOLED và thời lượng sử dụng đến 72 giờ giữa hai lần sạc.'),
(115,229,'Phiên bản màu kem dùng màn hình LCD và pin đến 36 giờ, dễ phối với trang phục hằng ngày.'),
(116,230,'Vòng tay màu tím có màn hình OLED và thời lượng pin đến 14 ngày, thuận tiện cho những chuyến đi dài.')
) m(id,child,info) JOIN categories c ON c.id=m.child WHERE m.id=p.id AND p.category_id=c.parent_id;
INSERT INTO brands(id,name) VALUES(201,'AMD');
INSERT INTO products(id,name,sku,category_id,brand_id,price,image,specs,description) VALUES
(201,'AMD Ryzen 5 5600X','R5-5600X',202,201,3290000,'33','Socket: AM4;Kiến trúc: Zen 3;Số nhân: 6;Số luồng: 12;Xung cơ bản: 3,7 GHz;Boost tối đa: 4,6 GHz;Cache L3: 32 MB;TDP: 65 W;Bộ nhớ: DDR4-3200;Đồ họa: Cần card rời;Màu: Bạc','Ryzen 5 5600X sử dụng kiến trúc Zen 3 với 6 nhân và 12 luồng. Bộ nhớ đệm L3 32 MB giúp các nhân truy cập nhanh dữ liệu thường dùng khi chơi game hoặc xử lý ảnh.

Nếu nâng cấp máy AM4, hãy kiểm tra phiên bản BIOS của bo mạch chủ trước khi lắp. Bạn cần card đồ họa rời để xuất hình và bộ nhớ DDR4.'),
(202,'AMD Ryzen 7 5800X','R7-5800X',202,201,4890000,'34','Socket: AM4;Kiến trúc: Zen 3;Số nhân: 8;Số luồng: 16;Xung cơ bản: 3,8 GHz;Boost tối đa: 4,7 GHz;Cache L3: 32 MB;TDP: 105 W;Bộ nhớ: DDR4-3200;Đồ họa: Cần card rời;Màu: Bạc','8 nhân và 16 luồng phù hợp với tác vụ dựng video và chạy nhiều ứng dụng. Chuẩn bị tản nhiệt tương thích AM4 và card đồ họa rời khi lắp máy.'),
(203,'Vega Dual 8 GB','VG-D8',203,102,6190000,'35','Bộ nhớ: 8 GB;Loại RAM: GDDR6;Kết nối: PCIe 4.0;Quạt: 2;Màu: Đen','Hai quạt làm mát và bộ nhớ GDDR6 8 GB cho cấu hình chơi game Full HD. Kiểm tra không gian trống trong vỏ máy trước khi lắp.'),
(204,'Vega Ice 12 GB','VG-I12',203,102,9390000,'36','Bộ nhớ: 12 GB;Loại RAM: GDDR6;Kết nối: PCIe 4.0;Quạt: 3;Màu: Trắng','Ba quạt trải dọc bộ tản nhiệt. Bộ nhớ 12 GB giúp lưu nhiều chi tiết hình ảnh khi chơi game hoặc thiết kế 3D.'),
(205,'Orion B550 Core','OB550',204,2,2450000,'37','Socket: AM4;Chipset: B550;Bộ nhớ: DDR4;Kích thước: ATX;Màu: Đen','Bo mạch chủ ATX cho hệ thống Ryzen AM4 dùng RAM DDR4. Kiểm tra phiên bản BIOS tương ứng với CPU.'),
(206,'Orion B550 Studio','OB550S',204,2,3190000,'38','Socket: AM4;Chipset: B550;Bộ nhớ: DDR4;Kích thước: ATX;Màu: Bạc','Phiên bản tông bạc cho máy tính làm việc. Socket AM4 và chipset B550 hỗ trợ xây dựng hệ thống dùng bộ nhớ DDR4.'),
(207,'Forma DDR4 16 GB','FR16',205,5,990000,'39','Dung lượng: 16 GB;Bộ nhớ: DDR4;Tốc độ: 3200 MT/s;Cấu hình: 2 × 8 GB;Màu: Đen','Bộ hai thanh DDR4 8 GB cho cấu hình kênh đôi. Lắp theo sơ đồ khe nhớ trong tài liệu bo mạch chủ.'),
(208,'Forma RGB DDR4 32 GB','FR32',205,5,1890000,'40','Dung lượng: 32 GB;Bộ nhớ: DDR4;Tốc độ: 3200 MT/s;Cấu hình: 2 × 16 GB;Màu: Trắng','Hai thanh 16 GB có đèn RGB phù hợp cho góc máy sáng màu và các ứng dụng cần nhiều RAM.'),
(209,'Orion NVMe M.2 1 TB','ON1',206,2,1790000,'41','Dung lượng: 1 TB;Kết nối: PCIe 4.0;Kích thước: M.2 2280;Màu: Đen','SSD M.2 lắp trực tiếp lên bo mạch chủ. Kiểm tra khe NVMe hỗ trợ chiều dài 80 mm.'),
(210,'Forma SATA 1 TB','FS512',206,5,890000,'42','Dung lượng: 1 TB;Kết nối: SATA III;Kích thước: 2,5 inch;Màu: Bạc','Ổ SSD SATA 2,5 inch phù hợp nâng cấp máy dùng ổ cứng cơ có cùng kết nối.'),
(211,'Orion Blue HDD 2 TB','OB2',207,2,1490000,'43','Dung lượng: 2 TB;Kết nối: SATA III;Kích thước: 3,5 inch;Màu: Xanh','Ổ cứng máy bàn dành cho kho ảnh và tài liệu. Cần khay 3,5 inch cùng dây nguồn và dữ liệu SATA.'),
(212,'Orion Red HDD 4 TB','OR4',207,2,2650000,'44','Dung lượng: 4 TB;Kết nối: SATA III;Kích thước: 3,5 inch;Màu: Đỏ','Dung lượng 4 TB thích hợp lưu video độ phân giải cao. Nên duy trì thêm một bản sao dữ liệu ở thiết bị khác.'),
(213,'Vega Bronze 650W','VB650',208,102,1390000,'45','Công suất: 650 W;Kích thước: ATX;Hiệu suất: 80 Plus Bronze;Màu: Đen','Nguồn ATX 650 W cho máy tính để bàn. Đối chiếu công suất đề nghị và đầu cấp điện của card đồ họa trước khi chọn.'),
(214,'Vega Gold 850W','VG850',208,102,2490000,'46','Công suất: 850 W;Kích thước: ATX;Hiệu suất: 80 Plus Gold;Màu: Trắng','Bộ nguồn tông trắng công suất 850 W cho cấu hình nhiều linh kiện. Kiểm tra kích thước khoang nguồn và đầu cấp điện.'),
(215,'Vega Air Tower','VAT',209,102,1290000,'47','Kích thước: ATX;Kiểu dáng: Mid Tower;Chất liệu: Thép và kính;Màu: Đen','Vỏ máy Mid Tower hỗ trợ bo mạch ATX. Mặt kính bên hông để lộ linh kiện và ánh sáng từ quạt.'),
(216,'Vega Frost Tower','VFT',209,102,1690000,'48','Kích thước: ATX;Kiểu dáng: Mid Tower;Chất liệu: Thép và kính;Màu: Trắng','Vỏ máy trắng kết hợp mặt kính và quạt sáng màu. Đo chiều dài card đồ họa và chiều cao tản nhiệt trước khi lắp.');
INSERT INTO offers SELECT id,10,now()+interval '17 days' FROM products WHERE id IN (201,204,209,215);
SELECT setval('products_id_seq',greatest(216,(select last_value from products_id_seq)));
SELECT setval('brands_id_seq',greatest(201,(select last_value from brands_id_seq)));
SELECT setval('categories_id_seq',greatest(230,(select last_value from categories_id_seq)));
