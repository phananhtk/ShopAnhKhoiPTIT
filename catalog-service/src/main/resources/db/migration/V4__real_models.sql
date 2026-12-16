-- Real model references. Store prices and opening stock are for demonstrations.
ALTER TABLE products ADD COLUMN gallery text NOT NULL DEFAULT '';
ALTER TABLE products ADD COLUMN source_url text;

INSERT INTO brands(name) VALUES ('AMD') ON CONFLICT (name) DO NOTHING;
INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 301,'AMD Ryzen 5 5600GT','AK-301',202,id,3290000,'/catalog/301-1.webp','/catalog/301-2.webp','https://gearvn.com/products/bo-vi-xu-ly-amd-ryzen-5-5600gt',
'Socket: AM4;Kiến trúc: Zen 3;Số nhân: 6;Số luồng: 12;Xung cơ bản: 3,6 GHz;Boost tối đa: 4,6 GHz;Cache L3: 16 MB;Bộ nhớ: DDR4;TDP: 65 W;Đồ họa: Radeon tích hợp',
'Đồ họa Radeon tích hợp giúp bạn dựng một bộ máy làm việc mà chưa cần mua card rời. Sáu nhân xử lý có thể chạy song song trình duyệt, cuộc họp video và bảng tính.

Chọn bo mạch AM4 có cổng xuất hình và BIOS hỗ trợ 5600GT. Hai thanh DDR4 chạy kênh đôi sẽ giúp đồ họa tích hợp có thêm băng thông.'
FROM brands WHERE name='AMD';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 302,'AMD Ryzen 7 5700X3D','AK-302',202,id,5490000,'/catalog/302-1.webp','/catalog/302-2.webp','https://gearvn.com/products/bo-vi-xu-ly-amd-ryzen-7-5700x3d',
'Socket: AM4;Kiến trúc: Zen 3;Số nhân: 8;Số luồng: 16;Xung cơ bản: 3 GHz;Boost tối đa: 4,1 GHz;Cache L3: 96 MB;Bộ nhớ: DDR4;TDP: 105 W;Đồ họa: Cần card rời',
'Bộ nhớ đệm L3 96 MB giúp CPU giữ lại nhiều dữ liệu của trò chơi, giảm số lần phải truy cập RAM. Đây là lựa chọn nâng cấp đáng cân nhắc cho máy AM4 đang có sẵn card đồ họa.

Kiểm tra danh sách CPU được bo mạch hỗ trợ và chuẩn bị tản nhiệt phù hợp với mức TDP 105 W.'
FROM brands WHERE name='AMD';

INSERT INTO brands(name) VALUES ('ASUS') ON CONFLICT (name) DO NOTHING;
INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 303,'ASUS Prime GeForce RTX 5060 Ti 16GB OC','AK-303',203,id,16490000,'/catalog/303-1.webp','/catalog/303-2.webp,/catalog/303-3.webp','https://gearvn.com/products/card-man-hinh-asus-geforce-rtx-5060-ti-prime-oc-16gb',
'GPU: RTX 5060 Ti;Bộ nhớ: 16 GB;Loại RAM: GDDR7;Bus bộ nhớ: 128 bit;Nhân CUDA: 4608;Kết nối: PCIe 5.0;Quạt: 3;Màu: Đen',
'Bộ nhớ GDDR7 16 GB dành không gian cho bộ vân bề mặt độ phân giải cao và cảnh 3D phức tạp. Ba quạt trải dọc thân card để đẩy khí qua cụm lá tản nhiệt.

Đo khoảng trống từ khe PCIe đến quạt mặt trước, đặc biệt khi thùng máy đã lắp két nước.'
FROM brands WHERE name='ASUS';

INSERT INTO brands(name) VALUES ('MSI') ON CONFLICT (name) DO NOTHING;
INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 304,'MSI GeForce RTX 5060 Ti Ventus 2X OC Plus 16GB','AK-304',203,id,15990000,'/catalog/304-1.webp','/catalog/304-2.webp','https://gearvn.com/products/card-man-hinh-msi-geforce-rtx-5060-ti-ventus-2x-oc-plus-16gb',
'GPU: RTX 5060 Ti;Bộ nhớ: 16 GB;Loại RAM: GDDR7;Bus bộ nhớ: 128 bit;Nhân CUDA: 4608;Quạt: 2;Công suất: 180 W;Màu: Đen',
'Thiết kế hai quạt dành cho người cần card gọn mà vẫn muốn giữ dung lượng bộ nhớ 16 GB. Mặt sau có tấm che bảo vệ bảng mạch.

Khi chọn nguồn, hãy cộng cả mức tiêu thụ của CPU và các linh kiện khác vào công suất của card.'
FROM brands WHERE name='MSI';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 305,'MSI B550M PRO-VDH WIFI','AK-305',204,id,2690000,'/catalog/305-1.webp','/catalog/305-2.webp','https://gearvn.com/products/bo-mach-chu-msi-b550m-pro-vdh-wifi',
'Socket: AM4;Chipset: B550;Kích thước: Micro ATX;Bộ nhớ: DDR4;Khe RAM: 4;Khe M.2: 2;Mạng không dây: Wi-Fi;Màu: Đen',
'Bo mạch Micro ATX có Wi-Fi tích hợp, thuận tiện khi góc làm việc xa bộ phát mạng. Hai khe M.2 cho phép tách ổ hệ điều hành và ổ dữ liệu.

Bạn có thể bắt đầu với hai thanh DDR4 và dành hai khe còn lại để mở rộng sau này.'
FROM brands WHERE name='MSI';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 306,'ASUS Prime B550M-A','AK-306',204,id,2490000,'/catalog/306-1.webp','/catalog/306-2.webp,/catalog/306-3.webp','https://gearvn.com/products/bo-mach-chu-asus-prime-b550m-a',
'Socket: AM4;Chipset: B550;Kích thước: Micro ATX;Bộ nhớ: DDR4;Khe RAM: 4;Khe M.2: 2;Dòng CPU: AMD Ryzen;Màu: Đen',
'Bốn khe RAM và hai vị trí gắn SSD M.2 nằm trên một bo mạch nhỏ gọn. Cấu hình này phù hợp cho máy bàn Ryzen vừa dùng học tập vừa xử lý ảnh.

Đối chiếu đời Ryzen với phiên bản BIOS. Để dùng cổng hình trên bo mạch, CPU phải có đồ họa tích hợp.'
FROM brands WHERE name='ASUS';

INSERT INTO brands(name) VALUES ('Corsair') ON CONFLICT (name) DO NOTHING;
INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 307,'Corsair Vengeance LPX DDR4 16GB','AK-307',205,id,1190000,'/catalog/307-1.webp','/catalog/307-2.webp,/catalog/307-3.webp','https://gearvn.com/products/ram-corsair-vengeance-lpx-16gb-3200mhz-ddr4-cmk16gx4m1e3200c16',
'Dung lượng: 16 GB;Bộ nhớ: DDR4;Tốc độ: 3200 MT/s;Cấu hình: 1 × 16 GB;Độ trễ: CL16;Điện áp XMP: 1,35 V;Mã linh kiện: CMK16GX4M1E3200C16;Màu: Đen',
'Thanh RAM có tản nhiệt thấp, thuận tiện khi lắp cạnh bộ tản CPU lớn. Dung lượng 16 GB trên một khe giúp giữ lại vị trí trống để nâng cấp.

Để đạt tốc độ công bố, kiểm tra khả năng hỗ trợ cấu hình XMP của CPU và bo mạch.'
FROM brands WHERE name='Corsair';

INSERT INTO brands(name) VALUES ('G.Skill') ON CONFLICT (name) DO NOTHING;
INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 308,'G.Skill Ripjaws M5 RGB DDR5 32GB','AK-308',205,id,3390000,'/catalog/308-1.webp','/catalog/308-2.webp,/catalog/308-3.webp','https://gearvn.com/products/ram-ddr5-gskill-ripjaws-m5-rgb-2x16gb-5200mhz-white-cl40-f5-5200j4040a16gx2-rm5rw',
'Dung lượng: 32 GB;Bộ nhớ: DDR5;Tốc độ: 5200 MT/s;Cấu hình: 2 × 16 GB;Độ trễ: CL40;Đèn: RGB;Màu: Trắng;Mã linh kiện: F5-5200J4040A16GX2-RM5RW',
'Hai thanh RAM màu trắng có dải sáng RGB trên cạnh trên. Bộ nhớ 32 GB phù hợp cho dự án chỉnh ảnh nhiều lớp và chạy máy ảo.

Bộ này chỉ lắp được trên bo mạch DDR5. Dùng cặp khe được chỉ định trong hướng dẫn bo mạch để chạy hai kênh.'
FROM brands WHERE name='G.Skill';

INSERT INTO brands(name) VALUES ('Samsung') ON CONFLICT (name) DO NOTHING;
INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 309,'Samsung 990 PRO NVMe 2TB','AK-309',206,id,4690000,'/catalog/309-1.webp','/catalog/309-2.webp,/catalog/309-3.webp','https://gearvn.com/products/o-cung-ssd-samsung-990-pro-2tb-pcie-gen4-nvme-mz-v9p2t0bw',
'Dung lượng: 2 TB;Kết nối: PCIe 4.0 x4;Giao thức: NVMe;Kích thước: M.2 2280;Đọc tuần tự: 7450 MB/s;Ghi tuần tự: 6900 MB/s;NAND: TLC;Mã linh kiện: MZ-V9P2T0BW',
'Ổ SSD 2 TB có thể chứa cả thư viện trò chơi lẫn các dự án video. Tốc độ đọc tuần tự cao hữu ích khi di chuyển các tệp nguồn lớn.

Khe M.2 cần hỗ trợ PCIe Gen 4 x4 để khai thác tốc độ tối đa. Hiệu năng thực tế thay đổi theo nhiệt độ và dung lượng trống.'
FROM brands WHERE name='Samsung';

INSERT INTO brands(name) VALUES ('Kingston') ON CONFLICT (name) DO NOTHING;
INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 310,'Kingston NV3 NVMe 1TB','AK-310',206,id,1790000,'/catalog/310-1.webp','/catalog/310-2.webp,/catalog/310-3.webp','https://gearvn.com/products/o-cung-ssd-kingston-nv3-1tb-m-2-pcie-nvme-gen4',
'Dung lượng: 1 TB;Kết nối: PCIe 4.0 x4;Giao thức: NVMe;Kích thước: M.2 2280;Đọc tuần tự: 6000 MB/s;Ghi tuần tự: 4000 MB/s;NAND: 3D;Loại ổ: SSD',
'NV3 gắn trực tiếp vào khe M.2 mà không cần dây nguồn hay dây dữ liệu. Dung lượng 1 TB phù hợp cho hệ điều hành, ứng dụng và thư mục làm việc.

Kiểm tra máy có khe NVMe dài 80 mm. Một số khe M.2 đời cũ chỉ nhận ổ SATA.'
FROM brands WHERE name='Kingston';

INSERT INTO brands(name) VALUES ('Seagate') ON CONFLICT (name) DO NOTHING;
INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 311,'Seagate Expansion Portable 2TB','AK-311',207,id,1890000,'/catalog/311-1.webp','/catalog/311-2.webp,/catalog/311-3.webp','https://gearvn.com/products/o-cung-di-dong-hdd-seagate-expansionp-2tb-2-5e-usb-3-0-stkm2000400',
'Dung lượng: 2 TB;Kết nối: USB 3.0;Kích thước: 2,5 inch;Loại ổ: HDD di động;Nguồn điện: Qua USB;Mã linh kiện: STKM2000400;Màu: Đen',
'Ổ cứng di động nhận nguồn từ cổng USB, tiện mang theo khi sao lưu máy tính ở nhiều địa điểm. Bề mặt vỏ có các đường vân chéo.

Đợi quá trình sao chép hoàn tất và ngắt kết nối an toàn trước khi cất ổ vào túi.'
FROM brands WHERE name='Seagate';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 312,'Seagate FireCuda HDD 4TB','AK-312',207,id,3890000,'/catalog/312-1.webp','/catalog/312-2.webp','https://gearvn.com/products/o-cung-hdd-seagate-firecuda-4tb',
'Dung lượng: 4 TB;Kết nối: SATA III;Kích thước: 3,5 inch;Tốc độ quay: 7200 vòng/phút;Bộ đệm: 256 MB;Mã linh kiện: ST4000DX005;Loại ổ: HDD gắn trong',
'FireCuda dành cho máy bàn cần lưu nhiều bản cài trò chơi và video. Ổ quay 7200 vòng mỗi phút có thể dùng song song với SSD khởi động.

Cần một khay 3,5 inch, một cổng SATA trên bo mạch và đầu nguồn SATA còn trống.'
FROM brands WHERE name='Seagate';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 313,'MSI MAG A650BN 650W','AK-313',208,id,1190000,'/catalog/313-1.webp','/catalog/313-2.webp,/catalog/313-3.webp','https://gearvn.com/products/nguon-msi-mag-a650bn',
'Công suất: 650 W;Hiệu suất: 80 Plus Bronze;Kích thước: ATX;Dây nguồn: Gắn liền;Đầu vào: 100–240 V;Quạt: 120 mm;Màu: Đen',
'Bộ nguồn ATX cấp điện cho dàn máy có card đồ họa rời. Dây gắn liền giúp bạn nhận biết ngay các đầu cấp điện có sẵn khi lắp máy.

Hãy chừa chỗ phía sau khay bo mạch để bó gọn các dây chưa dùng và giữ lối gió thông thoáng.'
FROM brands WHERE name='MSI';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 314,'Corsair CX650 650W Bronze','AK-314',208,id,1390000,'/catalog/314-1.webp','/catalog/314-2.webp,/catalog/314-3.webp','https://gearvn.com/products/nguon-may-tinh-corsair-cx650-80-plus-bronze-650w-cp-9020278-na',
'Công suất: 650 W;Hiệu suất: 80 Plus Bronze;Kích thước: ATX;Dây nguồn: Gắn liền;Quạt: 120 mm;Đầu vào: 100–240 V;Mã linh kiện: CP-9020278-NA;Màu: Đen',
'CX650 có quạt 120 mm và cáp bọc lưới màu đen. Công suất liên tục 650 W là mốc để tính nhu cầu cấp điện của cả hệ thống.

Đối chiếu số đầu EPS và PCIe với yêu cầu của bo mạch và card màn hình trước khi đặt mua.'
FROM brands WHERE name='Corsair';

INSERT INTO brands(name) VALUES ('NZXT') ON CONFLICT (name) DO NOTHING;
INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 315,'NZXT H9 Elite White','AK-315',209,id,5290000,'/catalog/315-1.webp','/catalog/315-2.webp,/catalog/315-3.webp','https://gearvn.com/products/case-nzxt-h9-elite-white-3-fan-rgb',
'Kiểu dáng: Mid Tower;Bo mạch: ATX, Micro ATX, Mini ITX;Chất liệu: Thép và kính;Khoang máy: Hai khoang;Nguồn: ATX;Khối lượng: 13,1 kg;Màu: Trắng',
'Mặt kính phía trước nối liền với mặt bên để bạn quan sát linh kiện từ hai phía. Khoang sau dành cho nguồn và dây cáp giữ phần trưng bày gọn gàng.

Tính cả chiều dày quạt khi bố trí két nước để tránh vướng đầu cấp điện và thanh RAM.'
FROM brands WHERE name='NZXT';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 316,'Corsair 5000D Airflow White','AK-316',209,id,3290000,'/catalog/316-1.webp','/catalog/316-2.webp,/catalog/316-3.webp','https://gearvn.com/products/case-corsair-5000d-airflow-tempered-glass-white',
'Kiểu dáng: Mid Tower;Chất liệu: Thép và kính;Chiều dài GPU tối đa: 420 mm;Nguồn: ATX;Mặt trước: Lưới thoáng;Mã linh kiện: CC-9011211-WW;Màu: Trắng',
'Mặt trước dạng lưới giúp đưa khí mát đến card đồ họa. Cửa kính bên hông cho phép quan sát linh kiện và đường đi dây.

Nếu gắn bộ tản nhiệt phía trước, hãy trừ phần không gian mà két và quạt chiếm khi chọn chiều dài card.'
FROM brands WHERE name='Corsair';

INSERT INTO brands(name) VALUES ('Xiaomi') ON CONFLICT (name) DO NOTHING;
INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 317,'Xiaomi 14T Pro 12GB/512GB','AK-317',210,id,14990000,'/catalog/317-1.webp','/catalog/317-2.webp,/catalog/317-3.webp','https://www.mi.com/vn/product/xiaomi-14t-pro/specs/',
'Vi xử lý: Dimensity 9300+;RAM: 12 GB;Bộ nhớ: 512 GB;Màn hình: AMOLED 6,67 inch;Tần số: 144 Hz;Camera sau: 50 + 50 + 12 MP;Pin: 5000 mAh;Sạc có dây: 120 W;Sạc không dây: 50 W',
'Ba tiêu cự Leica cho phép chuyển từ cảnh phố rộng sang chân dung mà không cần di chuyển nhiều. Bộ nhớ 512 GB hữu ích khi quay nhiều đoạn video trong một chuyến đi.

Tần số làm mới tối đa 144 Hz phụ thuộc ứng dụng. Để sạc ở công suất cao nhất, cần dùng bộ sạc và cáp tương thích.'
FROM brands WHERE name='Xiaomi';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 318,'Xiaomi 15 12GB/512GB','AK-318',210,id,19990000,'/catalog/318-1.webp','/catalog/318-2.webp','https://www.mi.com/vn/product/xiaomi-15/specs/',
'Vi xử lý: Snapdragon 8 Elite;RAM: 12 GB;Bộ nhớ: 512 GB;Màn hình: AMOLED 6,36 inch;Tần số: 1–120 Hz;Pin: 5240 mAh;Sạc có dây: 90 W;Sạc không dây: 50 W;Lưu trữ: UFS 4.0',
'Màn hình 6,36 inch phù hợp với người thích thao tác bằng một tay. Tấm nền có thể giảm tần số quét khi đọc văn bản và tăng khi cuộn xem ảnh.

Máy hỗ trợ cả sạc có dây và sạc không dây. Phiên bản này dùng RAM LPDDR5X và bộ nhớ UFS 4.0.'
FROM brands WHERE name='Xiaomi';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 319,'Xiaomi Redmi Note 14 4G 8GB/256GB','AK-319',211,id,4490000,'/catalog/319-1.webp','/catalog/319-2.webp,/catalog/319-3.webp','https://www.mi.com/vn/product/redmi-note-14/specs/',
'Vi xử lý: Helio G99-Ultra;RAM: 8 GB;Bộ nhớ: 256 GB;Màn hình: AMOLED 6,67 inch;Độ phân giải: 2400 × 1080;Tần số: 120 Hz;Camera chính: 108 MP;Pin: 5500 mAh;Sạc có dây: 33 W',
'Màn hình AMOLED Full HD+ hiển thị rõ chữ khi đọc tài liệu. Camera chính 108 MP cho phép cắt lại khung hình từ ảnh chụp đủ sáng.

Đây là bản 4G dùng Helio G99-Ultra. Bộ nhớ 256 GB dành cho ứng dụng, video và ảnh cá nhân.'
FROM brands WHERE name='Xiaomi';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 320,'Xiaomi Redmi 15C 6GB/128GB','AK-320',211,id,3290000,'/catalog/320-1.webp','/catalog/320-2.webp,/catalog/320-3.webp','https://www.mi.com/vn/product/redmi-15c/specs/',
'Vi xử lý: Helio G81-Ultra;RAM: 6 GB;Bộ nhớ: 128 GB;Màn hình: 6,9 inch;Độ phân giải: 1600 × 720;Tần số: 120 Hz;Camera chính: 50 MP;Pin: 6000 mAh;Sạc có dây: 33 W',
'Màn hình lớn giúp nhìn rõ phụ đề và bản đồ khi di chuyển. Pin 6000 mAh phù hợp với lịch học hoặc làm việc dài ngày.

Máy nặng khoảng 205 g và có cổng 3,5 mm để sử dụng tai nghe có dây.'
FROM brands WHERE name='Xiaomi';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 321,'ASUS Vivobook S 14 M3407KA-SF034W','AK-321',212,id,23990000,'/catalog/321-1.webp','/catalog/321-2.webp,/catalog/321-3.webp','https://gearvn.com/products/laptop-asus-vivobook-s-14-m3407ka-sf034w-ryzen-ai-5-330-16gb-512gb-14-fhd-oled',
'CPU: Ryzen AI 5 330;RAM: 16 GB;SSD: 512 GB;Màn hình: 14 inch;Tấm nền: OLED;Độ phân giải: 1920 × 1200;Đồ họa: AMD Radeon;Tỷ lệ: 16:10',
'Màn hình OLED 14 inch có độ tương phản cao, phù hợp khi xem ảnh hoặc trình chiếu. Khung hình 16:10 cho thêm chiều cao khi soạn văn bản.

Đồ họa tích hợp phục vụ công việc văn phòng và chỉnh sửa ảnh cơ bản. Ổ SSD có dung lượng 512 GB.'
FROM brands WHERE name='ASUS';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 322,'ASUS Vivobook 16 X1607CA-MB399W','AK-322',212,id,24990000,'/catalog/322-1.webp','/catalog/322-2.webp,/catalog/322-3.webp','https://gearvn.com/products/laptop-asus-vivobook-16-x1607ca-mb399w-ultra-7-255h-16gb-512gb-16-fhd-ips',
'CPU: Core Ultra 7 255H;RAM: 16 GB;SSD: 512 GB;Màn hình: 16 inch;Tấm nền: IPS;Độ phân giải: 1920 × 1200;Đồ họa: Intel Graphics;Tỷ lệ: 16:10',
'Không gian hiển thị 16 inch thuận tiện khi mở bảng tính cạnh tài liệu tham khảo. Tấm nền IPS giúp người ngồi bên cạnh theo dõi nội dung.

Core Ultra 7 đi kèm 16 GB RAM, phù hợp cho công việc cần chuyển đổi liên tục giữa nhiều ứng dụng.'
FROM brands WHERE name='ASUS';

INSERT INTO brands(name) VALUES ('Acer') ON CONFLICT (name) DO NOTHING;
INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 323,'Acer Nitro V 15 ANV15-52-74UM','AK-323',213,id,25990000,'/catalog/323-1.webp','/catalog/323-2.webp,/catalog/323-3.webp','https://gearvn.com/products/laptop-gaming-acer-nitro-v-propanel-anv15-52-74um',
'CPU: Core 7 240H;RAM: 16 GB;SSD: 512 GB;Đồ họa: GeForce RTX 3050;Màn hình: 15,6 inch;Độ phân giải: 1920 × 1080;Tần số: 180 Hz;Hệ điều hành: Windows 11',
'Tấm nền 180 Hz giúp theo dõi chuyển động trong các trò chơi có nhịp độ nhanh. RTX 3050 cũng hỗ trợ tăng tốc trong ứng dụng đồ họa tương thích.

Chọn mức thiết lập hình ảnh theo từng trò chơi để cân bằng độ chi tiết và tốc độ khung hình.'
FROM brands WHERE name='Acer';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 324,'Acer Aspire 7 A715-59G-59RD','AK-324',213,id,18990000,'/catalog/324-1.webp','/catalog/324-2.webp,/catalog/324-3.webp','https://gearvn.com/products/laptop-gaming-acer-aspire-7-a715-59g-59rd',
'CPU: Core 5 210H;RAM: 16 GB;SSD: 512 GB;Đồ họa: GeForce RTX 3050;VRAM: 4 GB;Màn hình: 15,6 inch;Độ phân giải: 1920 × 1080;Tần số: 144 Hz;Hệ điều hành: Windows 11',
'Aspire 7 kết hợp màn hình Full HD với card rời 4 GB, phù hợp cho học tập, dựng video ngắn và chơi game sau giờ học.

Với các trò chơi cần nhiều bộ nhớ đồ họa, giảm chất lượng vân bề mặt sẽ giúp hạn chế tình trạng giật hình.'
FROM brands WHERE name='Acer';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 325,'ASUS ProArt PA279CV-R 27 inch','AK-325',214,id,11490000,'/catalog/325-1.webp','/catalog/325-2.webp,/catalog/325-3.webp','https://gearvn.com/products/man-hinh-asus-proart-pa279cv-r-27-ips-4k-chuyen-do-hoa',
'Màn hình: 27 inch;Tấm nền: IPS;Độ phân giải: 3840 × 2160;Tần số: 60 Hz;Tỷ lệ: 16:9;Dòng: ProArt;Kết nối: USB-C, HDMI, DisplayPort',
'Độ phân giải 4K giúp quan sát chi tiết ảnh và nét chữ trên cùng một màn hình 27 inch. Chân đế cho phép xoay dọc khi dàn trang.

Khi nối laptop bằng USB-C, hãy kiểm tra cổng của máy có hỗ trợ xuất hình DisplayPort.'
FROM brands WHERE name='ASUS';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 326,'ASUS ProArt PA278QEV 27 inch','AK-326',214,id,6090000,'/catalog/326-1.webp','/catalog/326-2.webp,/catalog/326-3.webp','https://gearvn.com/products/man-hinh-asus-proart-pa278qev-27-ips-2k-75hz-chuyen-do-hoa',
'Màn hình: 27 inch;Tấm nền: IPS;Độ phân giải: 2560 × 1440;Tần số: 75 Hz;Tỷ lệ: 16:9;Dòng: ProArt;Chuẩn hình ảnh: QHD',
'Tấm nền IPS 27 inch cho góc nhìn rộng khi cùng xem bản thiết kế. Độ phân giải QHD đủ chỗ đặt thanh công cụ hai bên vùng chỉnh sửa.

Bạn có thể dùng tư thế dọc khi đọc tài liệu dài hoặc thiết kế giao diện điện thoại.'
FROM brands WHERE name='ASUS';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 327,'ASUS TUF Gaming VG27AQ5F 27 inch','AK-327',215,id,4290000,'/catalog/327-1.webp','/catalog/327-2.webp,/catalog/327-3.webp','https://gearvn.com/products/man-hinh-asus-tuf-gaming-vg27aq5f-27-fast-ips-2k-220hz-chuyen-game',
'Màn hình: 27 inch;Tấm nền: Fast IPS;Độ phân giải: 2560 × 1440;Tần số: 220 Hz;Phản hồi tối thiểu: 0,3 ms;Tỷ lệ: 16:9;Dòng: TUF Gaming',
'Độ phân giải QHD tạo không gian rộng để quan sát bản đồ và giao diện trò chơi. Tấm nền Fast IPS hỗ trợ tần số quét tối đa 220 Hz.

Kiểm tra cổng kết nối và chọn tần số quét trong cài đặt màn hình sau khi lắp.'
FROM brands WHERE name='ASUS';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 328,'ASUS TUF Gaming VG259Q5A','AK-328',215,id,2590000,'/catalog/328-1.webp','/catalog/328-2.webp,/catalog/328-3.webp','https://gearvn.com/products/man-hinh-asus-tuf-gaming-vg259q5a-25-fast-ips-200hz-gsync-chuyen-game',
'Tấm nền: Fast IPS;Độ phân giải: 1920 × 1080;Tần số: 200 Hz;Phản hồi tối thiểu: 0,3 ms;Độ sáng: 300 cd/m²;Tỷ lệ: 16:9;Dòng: TUF Gaming',
'Khung hình Full HD giảm lượng điểm ảnh mà card đồ họa phải xử lý so với màn hình QHD. Điều này hữu ích khi ưu tiên tốc độ khung hình.

Tần số quét tối đa 200 Hz phù hợp cho các trò chơi cần phản xạ nhanh và theo dõi mục tiêu liên tục.'
FROM brands WHERE name='ASUS';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 329,'Xiaomi Redmi Buds 6','AK-329',216,id,1090000,'/catalog/329-1.webp','/catalog/329-2.webp,/catalog/329-3.webp','https://www.mi.com/vn/product/redmi-buds-6/specs/',
'Kết nối: Bluetooth 5.4;Pin mỗi bên: 54 mAh;Pin hộp: 475 mAh;Cổng sạc: USB-C;Khối lượng mỗi bên: 5 g;Tổng khối lượng: 43,2 g;Phạm vi: 10 m trong không gian mở;Model: M2429E1',
'Mỗi bên tai nghe nặng khoảng 5 g. Hộp sạc nhỏ gọn giúp cất tai nghe giữa các cuộc gọi và nạp lại pin khi di chuyển.

Bluetooth 5.4 hỗ trợ kết nối không dây. Khoảng cách hoạt động thực tế thay đổi theo tường ngăn và môi trường sử dụng.'
FROM brands WHERE name='Xiaomi';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 330,'Xiaomi Redmi Buds 6 Lite','AK-330',216,id,590000,'/catalog/330-1.webp','/catalog/330-2.webp,/catalog/330-3.webp','https://www.mi.com/vn/product/redmi-buds-6-lite/specs/',
'Dải tần: 20 Hz–20 kHz;Pin mỗi bên: 45 mAh;Pin hộp: 480 mAh;Cổng sạc: USB-C;Khối lượng mỗi bên: 4,2 g;Thời gian nghe: Tối đa 7 giờ;Kèm hộp sạc: Tối đa 38 giờ',
'Buds 6 Lite có thân tai nhẹ và hộp sạc USB-C. Một lần sạc hỗ trợ nghe nhạc tối đa 7 giờ trong điều kiện thử nghiệm của hãng.

Chọn nút tai vừa vặn để giữ tai nghe ổn định. Âm lượng và chế độ chống ồn có thể làm thay đổi thời lượng pin.'
FROM brands WHERE name='Xiaomi';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 331,'Xiaomi Sound Outdoor 30W','AK-331',217,id,1190000,'/catalog/331-1.webp','/catalog/331-2.webp','https://www.mi.com/vn/product/xiaomi-sound-outdoor/specs/',
'Công suất: 30 W;Kết nối: Bluetooth 5.4;Dải tần: 60 Hz–20 kHz;Pin: 2600 mAh;Thời gian phát: Khoảng 12 giờ;Khối lượng: 597 g;Kích thước: 196,6 × 68 × 66 mm;Model: MDZ-38-DB',
'Hai củ loa có công suất lần lượt 20 W và 10 W trong thân loa dài gần 20 cm. Dây đeo ở cạnh giúp mang loa từ phòng làm việc ra ngoài.

Thời gian sạc khoảng 2,5 giờ với nguồn 5 V/3 A. Thời gian phát thay đổi theo âm lượng.'
FROM brands WHERE name='Xiaomi';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 332,'Xiaomi Sound Pocket 5W','AK-332',217,id,490000,'/catalog/332-1.webp','/catalog/332-2.webp','https://www.mi.com/vn/product/xiaomi-sound-pocket/specs/',
'Công suất: 5 W;Kết nối: Bluetooth 5.4;Dải tần: 100 Hz–20 kHz;Pin: 1000 mAh;Thời gian phát: Khoảng 10 giờ;Khối lượng: 200 g;Kích thước: 90,8 × 74,4 × 42,6 mm;Model: MDZ-37-DB',
'Thân loa chỉ rộng khoảng 9 cm và nặng 200 g, dễ bỏ vào túi khi đi học hoặc du lịch. Công suất 5 W phù hợp nghe nhạc ở khoảng cách gần.

Loa nhận nguồn sạc 5 V/1 A và cần khoảng ba giờ để nạp đầy theo công bố của hãng.'
FROM brands WHERE name='Xiaomi';

INSERT INTO brands(name) VALUES ('Logitech') ON CONFLICT (name) DO NOTHING;
INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 333,'Logitech M331 Silent Black','AK-333',218,id,360000,'/catalog/333-1.webp','/catalog/333-2.webp,/catalog/333-3.webp','https://gearvn.com/products/chuot-khong-day-logitech-m331-silent',
'Kết nối: Không dây 2,4 GHz;Cảm biến: Quang học;Độ nhạy: 1000 DPI;Tần số phản hồi: 125 Hz;Số nút: 3;Pin: AA;Khối lượng: 91 g;Màu: Đen',
'Cơ chế bấm êm thích hợp với thư viện và văn phòng chung. Thân chuột có phần lõm để đặt ngón cái khi dùng tay phải.

Chuột kết nối qua đầu thu USB. Hãy dành một cổng phù hợp trên máy hoặc bộ chia cổng.'
FROM brands WHERE name='Logitech';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 334,'Logitech MX Master 4 Graphite','AK-334',218,id,2890000,'/catalog/334-1.webp','/catalog/334-2.webp,/catalog/334-3.webp','https://gearvn.com/products/chuot-khong-day-logitech-mx-master-4-graphite-1',
'Cảm biến: Darkfield;Độ nhạy: 200–8000 DPI;Kết nối: Bluetooth và đầu thu;Pin: Li-ion sạc lại;Khối lượng: 150 g;Dáng chuột: Tay phải;Màu: Xám',
'Con lăn cạnh ngón cái hỗ trợ cuộn ngang trong bảng tính và trên dòng thời gian dựng phim. Cảm biến Darkfield có thể điều chỉnh đến 8000 DPI.

Thân chuột cao và nặng 150 g phù hợp cho người thích đặt cả lòng bàn tay lên chuột khi làm việc.'
FROM brands WHERE name='Logitech';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 335,'Logitech Pebble Keys 2 K380s Rose','AK-335',219,id,790000,'/catalog/335-1.webp','/catalog/335-2.webp,/catalog/335-3.webp','https://gearvn.com/products/ban-phim-logitech-pebble-keys-2-k380s-rose',
'Kết nối: Bluetooth;Chuyển thiết bị: 3 kênh;Pin: 2 × AAA;Dạng phím: Tròn, thấp;Chất liệu: Nhựa;Màu: Hồng;Đèn báo: Pin và kênh Bluetooth',
'Bàn phím mỏng có các phím tròn, phù hợp để gõ văn bản trên máy tính bảng hoặc laptop đặt trên giá đỡ. Ba phím chuyển kênh giúp đổi thiết bị mà không phải ghép nối lại.

Bố cục gọn không có cụm số riêng, dành nhiều diện tích hơn cho chuột và sổ tay.'
FROM brands WHERE name='Logitech';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 336,'Logitech G Pro X TKL Lightspeed Tactile','AK-336',219,id,3990000,'/catalog/336-1.webp','/catalog/336-2.webp,/catalog/336-3.webp','https://gearvn.com/products/ban-phim-logitech-g-pro-x-tkl-light-speed-tactile-switch-black',
'Bố cục: TKL;Số phím: 87;Switch: Tactile;Kết nối: LIGHTSPEED, Bluetooth, USB;Keycap: PBT double-shot;Đèn: RGB;Màu: Đen',
'Bố cục TKL loại bỏ cụm số bên phải nhưng giữ hàng phím chức năng và phím điều hướng. Switch tactile tạo một điểm phản hồi rõ khi nhấn.

Dùng đầu thu LIGHTSPEED cho máy chơi game, Bluetooth cho thiết bị thứ hai hoặc cáp USB khi cần sạc.'
FROM brands WHERE name='Logitech';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 337,'Xiaomi 33W Power Bank Pocket Edition Pro 10000mAh','AK-337',220,id,790000,'/catalog/337-1.webp','/catalog/337-2.webp,/catalog/337-3.webp','https://www.mi.com/vn/product/xiaomi-33w-power-bank-10000mah-pocket-edition-pro/specs/',
'Dung lượng: 10000 mAh;Công suất: 33 W;Đầu vào: USB-C;Đầu ra: USB-A và USB-C;Loại pin: Li-ion;Dung lượng định mức: 5600 mAh ở 5 V/3 A;Kích thước: 105 × 55,8 × 25,5 mm;Model: PB1030ZM',
'Pin dự phòng dài 10,5 cm với hai chuẩn cổng ra cho điện thoại và phụ kiện. Cổng USB-C hỗ trợ công suất tối đa 33 W trên thiết bị tương thích.

Dung lượng cấp ra ở 5 V khác dung lượng của lõi pin do quá trình chuyển đổi điện áp.'
FROM brands WHERE name='Xiaomi';

INSERT INTO brands(name) VALUES ('MIPOW') ON CONFLICT (name) DO NOTHING;
INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 338,'MIPOW Cube X 10000 PD 18W II','AK-338',220,id,990000,'/catalog/338-1.webp','/catalog/338-2.webp','https://gearvn.com/products/sac-du-phong-khong-day-mipow-cube-x-10000-pd-18w-10w-ver-ii-spx01w-t',
'Dung lượng: 10000 mAh;Sạc có dây: 18 W;Sạc không dây: 10 W;Giao thức: Power Delivery;Chất liệu: ABS và PC;Model: SPX01W-T;Phiên bản: II',
'Mặt sạc không dây giúp bạn đặt điện thoại lên pin khi ngồi tại bàn. Khi cần mang theo trong túi, kết nối có dây hỗ trợ Power Delivery tối đa 18 W.

Căn giữa cuộn sạc của điện thoại với mặt pin. Ốp lưng dày có thể làm giảm hiệu quả sạc không dây.'
FROM brands WHERE name='MIPOW';

INSERT INTO brands(name) VALUES ('Canon') ON CONFLICT (name) DO NOTHING;
INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 339,'Canon EOS R50 Body','AK-339',221,id,15490000,'/catalog/339-1.webp','/catalog/339-2.webp','https://vjshop.vn/may-anh-mirrorless/canon-eos-r50-body',
'Cảm biến: CMOS APS-C;Độ phân giải: 24,2 MP;Ngàm: Canon RF;Video: 4K 30 fps;Chụp liên tiếp: Tối đa 15 fps điện tử;Lấy nét: Dual Pixel CMOS AF II;Màn hình: LCD xoay lật 3 inch;Màu: Đen',
'Cảm biến APS-C kết hợp lấy nét theo chủ thể, phù hợp chụp chân dung và quay video cá nhân. Màn hình xoay lật cho phép tự kiểm tra khung hình khi đứng trước máy.

Phiên bản này chỉ có thân máy. Bạn cần chọn thêm ống kính ngàm RF hoặc RF-S phù hợp với góc chụp.'
FROM brands WHERE name='Canon';

INSERT INTO brands(name) VALUES ('Sony') ON CONFLICT (name) DO NOTHING;
INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 340,'Sony ZV-E10 + E PZ 16–50mm OSS II','AK-340',221,id,16990000,'/catalog/340-1.webp','/catalog/340-2.webp,/catalog/340-3.webp','https://vjshop.vn/may-anh-mirrorless/sony-zv-e10-lens-16-50mm-f35-56-oss-ii-black-chinh-hang',
'Cảm biến: Exmor CMOS APS-C;Độ phân giải: 24,2 MP;Ngàm: Sony E;Ống kính: 16–50 mm;Khẩu độ: f/3.5–5.6;Video: 4K 30 fps;Màn hình: LCD xoay lật 3 inch;Màu: Đen',
'Ống kính zoom điện đi kèm cho phép chuyển từ góc rộng khi tự quay sang khung hình hẹp khi giới thiệu đồ vật. Màn hình mở sang bên giúp quan sát bố cục khi gắn micro.

Ngàm Sony E cho phép đổi sang ống kính chân dung hoặc góc rộng hơn khi nhu cầu quay thay đổi.'
FROM brands WHERE name='Sony';

INSERT INTO brands(name) VALUES ('DJI') ON CONFLICT (name) DO NOTHING;
INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 341,'DJI Osmo Action 4 Adventure Combo','AK-341',222,id,7390000,'/catalog/341-1.webp','/catalog/341-2.webp,/catalog/341-3.webp','https://vjshop.vn/action-camera/dji-osmo-action-4',
'Cảm biến: CMOS 1/1,3 inch;Video: 4K 120 fps;Góc nhìn: 155°;Độ sâu không vỏ: 18 m;Khối lượng: 145 g;Màu video: D-Log M 10 bit;Gói: Adventure Combo',
'Chế độ 4K tốc độ cao cho phép làm chậm các pha chuyển động khi dựng phim. Góc nhìn rộng giữ cả người và cảnh trong khung khi đặt máy gần chủ thể.

Gói Adventure phù hợp với chuyến đi dài nhờ có thêm pin và phụ kiện cầm tay. Kiểm tra nắp cổng và ngăn pin trước khi quay dưới nước.'
FROM brands WHERE name='DJI';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 342,'DJI Osmo Action 5 Pro Standard Combo','AK-342',222,id,8490000,'/catalog/342-1.webp','/catalog/342-2.webp','https://vjshop.vn/action-camera/dji-osmo-action-5-pro-standard-combo',
'Cảm biến: CMOS 1/1,3 inch;Ảnh: 40 MP;Video: 4K 120 fps;Lưu trữ khả dụng tích hợp: 47 GB;Pin: 1950 mAh;Màn hình: OLED hai mặt;Gói: Standard Combo',
'Hai màn hình OLED hỗ trợ căn khung từ phía trước hoặc phía sau. Bộ nhớ tích hợp cho phép ghi hình ngay cả khi bạn quên mang theo thẻ nhớ.

Khi quay liên tục ở độ phân giải cao, nên chuẩn bị thêm thẻ microSD tương thích để có đủ không gian lưu trữ.'
FROM brands WHERE name='DJI';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 343,'DJI Flip + RC-N3','AK-343',223,id,10990000,'/catalog/343-1.webp','/catalog/343-2.webp','https://vjshop.vn/dji-fpv/dji-flip-dji-rc-n3',
'Cảm biến: CMOS 1/1,3 inch;Video: 4K 60 fps HDR;Màu video: D-Log M 10 bit;Thời gian bay: Tối đa 31 phút;Khối lượng: Dưới 249 g;Tay điều khiển: RC-N3;Thiết kế: Gập gọn',
'Khung bảo vệ cánh quạt gập lại quanh thân để tiết kiệm chỗ trong túi. Camera hỗ trợ quay HDR cho cảnh có vùng sáng và bóng râm chênh lệch lớn.

RC-N3 sử dụng điện thoại làm màn hình. Mốc 31 phút là kết quả trong điều kiện thử nghiệm của hãng.'
FROM brands WHERE name='DJI';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 344,'DJI Air 3S + RC-N3','AK-344',223,id,26990000,'/catalog/344-1.webp','/catalog/344-2.webp','https://vjshop.vn/flycam/dji-air-3s-base-dji-rc-n3',
'Camera chính: CMOS 1 inch, 50 MP;Camera tele: CMOS 1/1,3 inch, 48 MP;Tiêu cự tele tương đương: 70 mm;Video: 4K 60 fps HDR;Thời gian bay: Tối đa 45 phút;Khối lượng: 724 g;Tay điều khiển: RC-N3',
'Camera góc rộng ghi toàn cảnh, còn ống kính tele trung bình giúp tách chi tiết kiến trúc khỏi hậu cảnh. Hai góc nhìn tạo nhiều lựa chọn khi dựng cùng một phân đoạn.

Bản cơ bản đi kèm RC-N3 dùng màn hình điện thoại. Thời lượng mỗi chuyến bay thay đổi theo gió và chế độ ghi hình.'
FROM brands WHERE name='DJI';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 345,'Sony DualSense Starlight Blue','AK-345',224,id,1990000,'/catalog/345-1.webp','/catalog/345-2.webp,/catalog/345-3.webp','https://gearvn.com/products/tay-cam-khong-day-dualsense-blue-sony-playstation-cfi-zct1g-05',
'Nền tảng: PlayStation 5;Kết nối: Bluetooth, USB-C;Phản hồi: Haptic Feedback;Cò bấm: Adaptive Triggers;Bàn di chuột: Đa điểm;Khối lượng: 280 g;Màu: Xanh;Model: CFI-ZCT1G 05',
'Tay cầm DualSense truyền phản hồi rung và thay đổi lực cản ở cò bấm trong các trò chơi hỗ trợ. Bàn cảm ứng nằm giữa hai cụm phím chính.

Bạn có thể dùng cáp USB-C để sạc. Khả năng hỗ trợ từng tính năng khi chơi trên PC tùy thuộc trò chơi.'
FROM brands WHERE name='Sony';

INSERT INTO brands(name) VALUES ('Razer') ON CONFLICT (name) DO NOTHING;
INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 346,'Razer Wolverine V3 Tournament Edition White','AK-346',224,id,2450000,'/catalog/346-1.webp','/catalog/346-2.webp,/catalog/346-3.webp','https://gearvn.com/products/tay-cam-choi-game-razer-wolverine-v3-tournament-edition-xbox-series-x-s-white',
'Nền tảng: Xbox Series X/S, PC;Kết nối: Có dây;Đầu cáp: USB-A sang USB-C;Bố cục: Xbox;Cần analog: Bất đối xứng;Tần số phản hồi PC: Tối đa 1000 Hz;Màu: Trắng',
'Thiết kế có dây cho phép chơi lâu mà không phải theo dõi mức pin. Cần analog bố trí lệch theo kiểu tay cầm Xbox.

Chế độ phản hồi tốc độ cao dành cho PC. Hãy kiểm tra khoảng cách từ cổng USB đến vị trí ngồi trước khi bố trí góc chơi.'
FROM brands WHERE name='Razer';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 347,'Logitech G502 LIGHTSPEED Wireless','AK-347',225,id,2290000,'/catalog/347-1.webp','/catalog/347-2.webp,/catalog/347-3.webp','https://gearvn.com/products/chuot-logitech-g502-lightspeed-wireless-black',
'Cảm biến: HERO 25K;Độ nhạy: Tối đa 25600 DPI;Kết nối: LIGHTSPEED 2,4 GHz;Số nút lập trình: 11;Tần số phản hồi: 1000 Hz;Pin: Li-ion sạc lại;Màu: Đen',
'Các nút bổ sung gần ngón cái giúp gán thao tác thường dùng trong trò chơi và phần mềm sáng tạo. Con lăn có thể chuyển giữa cuộn từng nấc và cuộn tự do.

Cấu hình độ nhạy và chức năng nút trong Logitech G HUB để dùng các thiết lập khác nhau cho từng ứng dụng.'
FROM brands WHERE name='Logitech';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 348,'Logitech G102 LIGHTSYNC Black','AK-348',225,id,400000,'/catalog/348-1.webp','/catalog/348-2.webp','https://gearvn.com/products/chuot-logitech-g102-lightsync-rgb-black',
'Cảm biến: Quang học;Độ nhạy: 200–8000 DPI;Kết nối: USB có dây;Tần số phản hồi: 1000 Hz;Số nút: 6;Khối lượng: 85 g;Đèn: RGB;Màu: Đen',
'Thân chuột gọn với hai phím bên và nút đổi độ nhạy ngay sau con lăn. Kết nối USB có dây phù hợp cho máy cố định tại bàn.

Phần mềm G HUB cho phép lưu các mức DPI và đổi hiệu ứng ánh sáng theo sở thích.'
FROM brands WHERE name='Logitech';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 349,'ASUS ROG Xbox Ally RC73YA-NH002W','AK-349',226,id,14990000,'/catalog/349-1.webp','/catalog/349-2.webp,/catalog/349-3.webp','https://gearvn.com/products/may-choi-game-cam-tay-asus-rog-xbox-ally-rc73ya-nh002w',
'CPU: AMD Ryzen Z2 A;Đồ họa: AMD Radeon;RAM: 16 GB;Loại RAM: LPDDR5;SSD: 512 GB;Màn hình: 7 inch;Độ phân giải: 1920 × 1080;Độ sáng: 500 nit;Tỷ lệ: 16:9',
'Màn hình Full HD nằm giữa hai cụm điều khiển, giúp chơi game PC mà không cần đặt máy trên bàn. Bộ nhớ LPDDR5 chạy ở chế độ kênh đôi.

Ổ SSD M.2 2280 có dung lượng 512 GB. Hãy kiểm tra dung lượng yêu cầu của các tựa game lớn trước khi cài.'
FROM brands WHERE name='ASUS';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 350,'MSI Claw 8 AI+ A2VM-079VN','AK-350',226,id,28990000,'/catalog/350-1.webp','/catalog/350-2.webp,/catalog/350-3.webp','https://gearvn.com/products/may-choi-game-cam-tay-msi-claw-8-ai-a2vm-079vn',
'CPU: Core Ultra 7 258V;Đồ họa: Intel Arc 140V;RAM: 32 GB;Loại RAM: LPDDR5X;SSD: 1 TB;Màn hình: 8 inch;Độ phân giải: 1920 × 1200;Tần số: 120 Hz;Độ sáng: 500 nit',
'Màn hình cảm ứng tỷ lệ 16:10 dành thêm chiều cao cho bản đồ và bảng điều khiển. Bộ nhớ 32 GB được chia sẻ giữa các ứng dụng và đồ họa tích hợp.

SSD 1 TB cung cấp chỗ cho nhiều trò chơi. Bạn có thể điều chỉnh mức đồ họa để ưu tiên thời lượng sử dụng khi di chuyển.'
FROM brands WHERE name='MSI';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 351,'Xiaomi Smart Air Purifier 4 Lite','AK-351',227,id,2490000,'/catalog/351-1.webp','/catalog/351-2.webp,/catalog/351-3.webp','https://www.mi.com/vn/product/xiaomi-smart-air-purifier-4-lite/specs/',
'Diện tích: 25–43 m²;Lưu lượng CADR: 360 m³/giờ;Độ ồn: Tối đa 61 dB(A);Kích thước: 240 × 240 × 533,5 mm;Khối lượng: 4,8 kg;Model: AC-M17-SC;Bộ lọc: Thay thế được',
'Thân máy có đáy vuông cạnh 24 cm, thuận tiện đặt cạnh bàn hoặc sát khu vực sinh hoạt. Lưu lượng lọc hạt 360 m³ mỗi giờ phù hợp với phòng cỡ vừa.

Chọn vị trí thoáng cho các mặt hút khí và theo dõi thời điểm thay lõi để duy trì lưu lượng.'
FROM brands WHERE name='Xiaomi';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 352,'Xiaomi Robot Vacuum S20','AK-352',227,id,3990000,'/catalog/352-1.webp','/catalog/352-2.webp,/catalog/352-3.webp','https://www.mi.com/vn/product/xiaomi-robot-vacuum-s20/specs/',
'Công suất: 45 W;Pin danh định: 3200 mAh;Pin định mức: 2900 mAh;Điện áp: 14,4 V;Đường kính: 325 mm;Chiều cao: 98 mm;Khối lượng: 3,5 kg;Model: D106',
'Robot có thân tròn đường kính 32,5 cm để di chuyển quanh chân bàn ghế. Chức năng hút và lau giúp duy trì sàn sạch giữa các lần vệ sinh kỹ.

Đo khoảng hở dưới ghế và giường so với chiều cao 98 mm của máy, đồng thời chừa lối trống trước đế sạc.'
FROM brands WHERE name='Xiaomi';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 353,'Xiaomi Smart Air Fryer 6.5L','AK-353',228,id,2490000,'/catalog/353-1.webp','/catalog/353-2.webp,/catalog/353-3.webp','https://www.mi.com/vn/product/xiaomi-smart-air-fryer-6-5-liter/specs/',
'Dung tích: 6,5 lít;Công suất: 1800 W;Điện áp: 220–240 V;Tần số điện: 50–60 Hz;Kết nối: Wi-Fi 2,4 GHz;Khối lượng: 5,4 kg;Kích thước: 389 × 287 × 317 mm;Model: MAF10',
'Giỏ chiên 6,5 lít có đủ diện tích để xếp nhiều phần thực phẩm trong một mẻ. Kết nối Wi-Fi giúp theo dõi quá trình nấu qua ứng dụng.

Khi bố trí trên kệ, hãy tính thêm khoảng kéo giỏ ra phía trước và khoảng trống cho luồng khí phía sau.'
FROM brands WHERE name='Xiaomi';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 354,'Xiaomi Smart Air Fryer Pro 4L','AK-354',228,id,1890000,'/catalog/354-1.webp','/catalog/354-2.webp,/catalog/354-3.webp','https://www.mi.com/vn/product/xiaomi-smart-air-fryer-pro-4l/specs/',
'Dung tích: 4 lít;Công suất: 1600 W;Điện áp: 220–240 V;Tần số điện: 50–60 Hz;Kết nối: Wi-Fi 2,4 GHz;Kích thước: 251 × 335 × 304 mm;Màu: Trắng',
'Cửa sổ trên giỏ cho phép quan sát màu thực phẩm trong lúc nấu mà không phải kéo giỏ ra liên tục. Thân nồi rộng khoảng 25 cm phù hợp với quầy bếp nhỏ.

Kết nối nồi với mạng Wi-Fi 2,4 GHz để dùng các tính năng điều khiển trong ứng dụng Xiaomi Home.'
FROM brands WHERE name='Xiaomi';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 355,'Xiaomi Redmi Watch 5','AK-355',229,id,2490000,'/catalog/355-1.webp','/catalog/355-2.webp','https://www.mi.com/vn/product/redmi-watch-5/specs/',
'Màn hình: AMOLED 2,07 inch;Độ phân giải: 432 × 514;Tần số: 60 Hz;Độ sáng HBM: 1500 nit;Pin: 550 mAh;Thời gian dùng điển hình: 24 ngày;Khối lượng thân: 33,5 g;Khung: Hợp kim nhôm',
'Mặt chữ nhật hiển thị nhiều dòng thông báo cùng lúc. Khung nhôm và thân đồng hồ nặng khoảng 33,5 g khi chưa gắn dây.

Bạn có thể nghe gọi qua Bluetooth khi điện thoại ở gần. Thời lượng pin phụ thuộc vào độ sáng, cuộc gọi và tần suất tập luyện.'
FROM brands WHERE name='Xiaomi';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 356,'Xiaomi Watch S4','AK-356',229,id,3990000,'/catalog/356-1.webp','/catalog/356-2.webp,/catalog/356-3.webp','https://www.mi.com/vn/product/xiaomi-watch-s4/specs/',
'Màn hình: AMOLED 1,43 inch;Độ phân giải: 466 × 466;Tần số: 60 Hz;Độ sáng HBM: 1500 nit;Pin: 486 mAh;Thời gian dùng điển hình: 15 ngày;Khối lượng thân: 44,5 g;Khung: Hợp kim nhôm',
'Mặt tròn 466 × 466 điểm ảnh phù hợp với giao diện kim truyền thống lẫn mặt số thể thao. Loa và micro cho phép nhận cuộc gọi khi kết nối điện thoại.

Thân đồng hồ rộng 47,3 mm. Nên đối chiếu với bề ngang cổ tay khi chọn giữa mặt tròn và vòng đeo nhỏ gọn.'
FROM brands WHERE name='Xiaomi';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 357,'Xiaomi Smart Band 9','AK-357',230,id,890000,'/catalog/357-1.webp','/catalog/357-2.webp','https://www.mi.com/vn/product/xiaomi-smart-band-9/specs/',
'Màn hình: AMOLED 1,62 inch;Độ phân giải: 192 × 490;Độ sáng: 1200 nit;Pin: 233 mAh;Sạc: Từ tính;Thời gian sạc: Khoảng 1 giờ;Thời gian dùng điển hình: 21 ngày;Khối lượng thân: 15,8 g',
'Thân vòng hẹp và nhẹ giúp giảm vướng khi gõ phím hoặc vận động. Màn hình dọc dành cho thông báo ngắn và các chỉ số tập luyện.

Dây TPU đi kèm có thể điều chỉnh cho cổ tay khoảng 135–210 mm. Đầu sạc từ tính gắn vào mặt sau của vòng.'
FROM brands WHERE name='Xiaomi';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 358,'Xiaomi Smart Band 9 Pro','AK-358',230,id,1490000,'/catalog/358-1.webp','/catalog/358-2.webp,/catalog/358-3.webp','https://www.mi.com/vn/product/xiaomi-smart-band-9-pro/specs/',
'Màn hình: AMOLED 1,74 inch;Độ phân giải: 336 × 480;Độ sáng: 1200 nit;Pin: 350 mAh;Kết nối: Bluetooth 5.4;Định vị: GNSS;Khối lượng thân: 24,5 g;Kích thước: 43,27 × 32,49 × 10,8 mm',
'Màn hình rộng hơn bản Smart Band 9 giúp xem nhiều chỉ số trong cùng một buổi tập. Định vị GNSS tích hợp hỗ trợ ghi lại lộ trình ngoài trời.

Khi theo dõi quãng đường, hãy chờ vòng nhận tín hiệu định vị trước khi bắt đầu. Sử dụng GNSS thường xuyên sẽ làm pin giảm nhanh hơn.'
FROM brands WHERE name='Xiaomi';

SELECT setval('products_id_seq',greatest(358,(select last_value from products_id_seq)));
