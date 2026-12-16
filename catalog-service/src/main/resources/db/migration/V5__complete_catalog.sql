-- Preserve retired product IDs for existing orders and inventory records.
ALTER TABLE products ADD COLUMN archived boolean NOT NULL DEFAULT false;
UPDATE products SET active=false, archived=true
WHERE id BETWEEN 1 AND 16 OR id BETWEEN 101 AND 116 OR id BETWEEN 203 AND 216;
ALTER TABLE products ADD CONSTRAINT retired_inactive CHECK (NOT archived OR NOT active);

INSERT INTO brands(name) VALUES ('AMD'), ('ASUS'), ('Akko'), ('Anker'), ('Apple'), ('Baseus'), ('Canon'), ('Cooler Master'), ('Corsair'), ('DJI'), ('DeepCool'), ('Dell'), ('Dreame'), ('Ecovacs'), ('FSP'), ('Flydigi'), ('Fujifilm'), ('G.Skill'), ('Gigabyte'), ('HP'), ('Havit'), ('Huawei'), ('JBL'), ('Kingston'), ('LG'), ('Lenovo'), ('Lian Li'), ('Logitech'), ('MSI'), ('Marshall'), ('NZXT'), ('OM System'), ('Philips'), ('Rapoo'), ('Razer'), ('Ricoh'), ('SSTC'), ('Samsung'), ('Seagate'), ('Sony'), ('Soundcore'), ('Thermaltake'), ('Ugreen'), ('Valve'), ('ViewSonic'), ('Xiaomi'), ('Xmobile'), ('be quiet!'), ('realme'), ('vivo') ON CONFLICT (name) DO NOTHING;
UPDATE products SET (image,gallery,source_url)=('/catalog/201-1.webp','/catalog/201-2.webp,/catalog/201-3.webp','https://gearvn.com/products/amd-ryzen-5-5600x-32mb-3-7ghz-boost-4-6ghz-6-nhan-12-luong') WHERE id=201;
UPDATE products SET (image,gallery,source_url)=('/catalog/202-1.webp','/catalog/202-2.webp,/catalog/202-3.webp','https://gearvn.com/products/amd-ryzen-7-5800x-32mb-3-8ghz-boost-4-7ghz-8-nhan-16-luong') WHERE id=202;

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 401,'AMD Ryzen 5 5500GT','AK-401',202,id,3990000,'/catalog/401-1.webp','/catalog/401-2.webp,/catalog/401-3.webp','https://gearvn.com/products/bo-vi-xu-ly-amd-ryzen-5-5500gt-3-6ghz-boost-4-4ghz-6-nhan-12-luong-19mb-am4',
'Số nhân: 6;Số luồng: 12;Xung cơ bản: 3,6 GHz;Boost tối đa: 4,4 GHz;Cache L3: 16 MB;TDP: 65 W;Đồ họa: Radeon tích hợp;Socket: AM4;Bộ nhớ: DDR4',
'AMD Ryzen 5 5500GT mang đến 6 nhân và 12 luồng cho máy tính dùng socket AM4. Xung cơ bản 3,6 GHz có thể tăng lên tới 4,4 GHz khi điều kiện nhiệt độ cho phép. Đồ họa tích hợp cho phép xuất hình qua cổng trên bo mạch chủ.' FROM brands WHERE name='AMD';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 402,'AMD Ryzen 7 5700','AK-402',202,id,4790000,'/catalog/402-1.webp','/catalog/402-2.webp,/catalog/402-3.webp','https://gearvn.com/products/bo-vi-xu-ly-amd-ryzen-7-5700',
'Số nhân: 8;Số luồng: 16;Xung cơ bản: 3,7 GHz;Boost tối đa: 4,6 GHz;Cache L3: 16 MB;TDP: 65 W;Đồ họa: Cần card rời;Socket: AM4;Bộ nhớ: DDR4',
'AMD Ryzen 7 5700 mang đến 8 nhân và 16 luồng cho máy tính dùng socket AM4. Xung cơ bản 3,7 GHz có thể tăng lên tới 4,6 GHz khi điều kiện nhiệt độ cho phép. Bạn cần thêm card đồ họa rời để xuất hình ra màn hình.' FROM brands WHERE name='AMD';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 403,'AMD Ryzen 5 5600X3D','AK-403',202,id,6490000,'/catalog/403-1.webp','/catalog/403-2.webp,/catalog/403-3.webp','https://gearvn.com/products/bo-vi-xu-ly-amd-ryzen-5-5600x3d-4-40-ghz-6-nhan-12-luong-96-mb-am4',
'Số nhân: 6;Số luồng: 12;Xung cơ bản: 3,3 GHz;Boost tối đa: 4,4 GHz;Cache L3: 96 MB;TDP: 105 W;Đồ họa: Cần card rời;Socket: AM4;Bộ nhớ: DDR4',
'AMD Ryzen 5 5600X3D mang đến 6 nhân và 12 luồng cho máy tính dùng socket AM4. Xung cơ bản 3,3 GHz có thể tăng lên tới 4,4 GHz khi điều kiện nhiệt độ cho phép. Bạn cần thêm card đồ họa rời để xuất hình ra màn hình.' FROM brands WHERE name='AMD';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 404,'AMD Ryzen 5 5500X3D','AK-404',202,id,5190000,'/catalog/404-1.webp','/catalog/404-2.webp,/catalog/404-3.webp','https://gearvn.com/products/bo-vi-xu-ly-amd-ryzen-5-5500x3d-3-0-ghz-boost-4-0ghz-6-nhan-12-luong-96mb-am4',
'Số nhân: 6;Số luồng: 12;Xung cơ bản: 3 GHz;Boost tối đa: 4 GHz;Cache L3: 96 MB;TDP: 105 W;Đồ họa: Cần card rời;Socket: AM4;Bộ nhớ: DDR4',
'AMD Ryzen 5 5500X3D mang đến 6 nhân và 12 luồng cho máy tính dùng socket AM4. Xung cơ bản 3 GHz có thể tăng lên tới 4 GHz khi điều kiện nhiệt độ cho phép. Bạn cần thêm card đồ họa rời để xuất hình ra màn hình.' FROM brands WHERE name='AMD';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 405,'ASUS TUF Gaming GeForce RTX 5090 OC 32GB','AK-405',203,id,219990000,'/catalog/405-1.webp','/catalog/405-2.webp,/catalog/405-3.webp','https://gearvn.com/products/card-man-hinh-asus-tuf-rtx5090-o32g-gaming',
'GPU: RTX 5090;Bộ nhớ: 32 GB;Loại RAM: GDDR7;Bus bộ nhớ: 512 bit;Nhân CUDA hoặc bộ xử lý luồng: 21760 CUDA;Kết nối: PCIe 5.0;Dòng sản phẩm: TUF Gaming OC',
'ASUS TUF Gaming GeForce RTX 5090 OC 32GB dùng GPU RTX 5090 với 32 GB bộ nhớ GDDR7 trên bus 512 bit. Dung lượng bộ nhớ này được dùng để lưu kết cấu và khung hình trong lúc chơi game hoặc dựng cảnh 3D.' FROM brands WHERE name='ASUS';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 406,'Gigabyte Radeon RX 9060 XT Gaming OC 8GB','AK-406',203,id,15290000,'/catalog/406-1.webp','/catalog/406-2.webp,/catalog/406-3.webp','https://gearvn.com/products/card-man-hinh-gigabyte-radeon-rx-9060-xt-gaming-oc-8gb-gddr6',
'GPU: RX 9060 XT;Bộ nhớ: 8 GB;Loại RAM: GDDR6;Bus bộ nhớ: 128 bit;Nhân CUDA hoặc bộ xử lý luồng: 2048 bộ xử lý luồng;Kết nối: PCIe 5.0;Dòng sản phẩm: Gaming OC',
'Gigabyte Radeon RX 9060 XT Gaming OC 8GB dùng GPU RX 9060 XT với 8 GB bộ nhớ GDDR6 trên bus 128 bit. Dung lượng bộ nhớ này được dùng để lưu kết cấu và khung hình trong lúc chơi game hoặc dựng cảnh 3D.' FROM brands WHERE name='Gigabyte';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 407,'Gigabyte GeForce RTX 3050 Windforce OC 6GB','AK-407',203,id,6390000,'/catalog/407-1.webp','/catalog/407-2.webp,/catalog/407-3.webp','https://gearvn.com/products/card-man-hinh-gigabyte-geforce-rtx-3050-windforce-oc-6g',
'GPU: RTX 3050;Bộ nhớ: 6 GB;Loại RAM: GDDR6;Bus bộ nhớ: 96 bit;Nhân CUDA hoặc bộ xử lý luồng: 2304 CUDA;Kết nối: PCIe 4.0;Dòng sản phẩm: Windforce OC',
'Gigabyte GeForce RTX 3050 Windforce OC 6GB dùng GPU RTX 3050 với 6 GB bộ nhớ GDDR6 trên bus 96 bit. Dung lượng bộ nhớ này được dùng để lưu kết cấu và khung hình trong lúc chơi game hoặc dựng cảnh 3D.' FROM brands WHERE name='Gigabyte';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 408,'ASUS Prime GeForce RTX 4060 Ti OC 8GB','AK-408',203,id,12990000,'/catalog/408-1.webp','/catalog/408-2.webp,/catalog/408-3.webp','https://gearvn.com/products/card-man-hinh-asus-prime-geforce-rtx-4060-ti-8gb-gddr6-oc-edition-prime-rtx4060ti-o8g',
'GPU: RTX 4060 Ti;Bộ nhớ: 8 GB;Loại RAM: GDDR6;Bus bộ nhớ: 128 bit;Nhân CUDA hoặc bộ xử lý luồng: 4352 CUDA;Kết nối: PCIe 4.0;Dòng sản phẩm: Prime OC',
'ASUS Prime GeForce RTX 4060 Ti OC 8GB dùng GPU RTX 4060 Ti với 8 GB bộ nhớ GDDR6 trên bus 128 bit. Dung lượng bộ nhớ này được dùng để lưu kết cấu và khung hình trong lúc chơi game hoặc dựng cảnh 3D.' FROM brands WHERE name='ASUS';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 409,'Gigabyte GeForce RTX 3060 Windforce OC V2 12GB','AK-409',203,id,13690000,'/catalog/409-1.webp','/catalog/409-2.webp,/catalog/409-3.webp','https://gearvn.com/products/card-man-hinh-gigabyte-geforce-rtx-3060-windforce-oc-12g-v2-gv-n3060wf2oc-12gd',
'GPU: RTX 3060;Bộ nhớ: 12 GB;Loại RAM: GDDR6;Bus bộ nhớ: 192 bit;Nhân CUDA hoặc bộ xử lý luồng: 3584 CUDA;Kết nối: PCIe 4.0;Dòng sản phẩm: Windforce OC V2',
'Gigabyte GeForce RTX 3060 Windforce OC V2 12GB dùng GPU RTX 3060 với 12 GB bộ nhớ GDDR6 trên bus 192 bit. Dung lượng bộ nhớ này được dùng để lưu kết cấu và khung hình trong lúc chơi game hoặc dựng cảnh 3D.' FROM brands WHERE name='Gigabyte';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 410,'MSI GeForce RTX 5050 Gaming OC 8GB','AK-410',203,id,8790000,'/catalog/410-1.webp','/catalog/410-2.webp,/catalog/410-3.webp','https://gearvn.com/products/card-man-hinh-msi-geforce-rtx-5050-gaming-oc-8gb',
'GPU: RTX 5050;Bộ nhớ: 8 GB;Loại RAM: GDDR6;Bus bộ nhớ: 128 bit;Nhân CUDA hoặc bộ xử lý luồng: 2560 CUDA;Kết nối: PCIe 5.0;Dòng sản phẩm: Gaming OC',
'MSI GeForce RTX 5050 Gaming OC 8GB dùng GPU RTX 5050 với 8 GB bộ nhớ GDDR6 trên bus 128 bit. Dung lượng bộ nhớ này được dùng để lưu kết cấu và khung hình trong lúc chơi game hoặc dựng cảnh 3D.' FROM brands WHERE name='MSI';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 411,'Gigabyte B550M Aorus Elite AX','AK-411',204,id,3190000,'/catalog/411-1.webp','/catalog/411-2.webp,/catalog/411-3.webp','https://gearvn.com/products/bo-mach-chu-gigabyte-b550m-aorus-elite-ax',
'Socket: AM4;Chipset: B550;Bộ nhớ: DDR4;Kích thước: Micro ATX;Khe RAM: 4;Khe M.2: 2;Nền tảng: AMD Ryzen',
'Gigabyte B550M Aorus Elite AX kết hợp chipset B550 với socket AM4 và khe RAM DDR4. Khi lắp máy, hãy chọn thùng hỗ trợ chuẩn Micro ATX và kiểm tra phiên bản BIOS cần cho CPU dự định dùng.' FROM brands WHERE name='Gigabyte';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 412,'MSI A520M-A PRO','AK-412',204,id,1590000,'/catalog/412-1.webp','/catalog/412-2.webp,/catalog/412-3.webp','https://gearvn.com/products/bo-mach-chu-msi-a520m-a-pro',
'Socket: AM4;Chipset: A520;Bộ nhớ: DDR4;Kích thước: Micro ATX;Khe RAM: 2;Khe M.2: 1;Nền tảng: AMD Ryzen',
'MSI A520M-A PRO kết hợp chipset A520 với socket AM4 và khe RAM DDR4. Khi lắp máy, hãy chọn thùng hỗ trợ chuẩn Micro ATX và kiểm tra phiên bản BIOS cần cho CPU dự định dùng.' FROM brands WHERE name='MSI';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 413,'MSI MPG B550 Gaming Plus','AK-413',204,id,3890000,'/catalog/413-1.webp','/catalog/413-2.webp,/catalog/413-3.webp','https://gearvn.com/products/bo-mach-chu-msi-mpg-b550-gaming-plus-ddr4',
'Socket: AM4;Chipset: B550;Bộ nhớ: DDR4;Kích thước: ATX;Khe RAM: 4;Khe M.2: 2;Nền tảng: AMD Ryzen',
'MSI MPG B550 Gaming Plus kết hợp chipset B550 với socket AM4 và khe RAM DDR4. Khi lắp máy, hãy chọn thùng hỗ trợ chuẩn ATX và kiểm tra phiên bản BIOS cần cho CPU dự định dùng.' FROM brands WHERE name='MSI';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 414,'MSI B550M PRO-VDH','AK-414',204,id,2790000,'/catalog/414-1.webp','/catalog/414-2.webp,/catalog/414-3.webp','https://gearvn.com/products/bo-mach-chu-msi-b550m-pro-vdh',
'Socket: AM4;Chipset: B550;Bộ nhớ: DDR4;Kích thước: Micro ATX;Khe RAM: 4;Khe M.2: 2;Nền tảng: AMD Ryzen',
'MSI B550M PRO-VDH kết hợp chipset B550 với socket AM4 và khe RAM DDR4. Khi lắp máy, hãy chọn thùng hỗ trợ chuẩn Micro ATX và kiểm tra phiên bản BIOS cần cho CPU dự định dùng.' FROM brands WHERE name='MSI';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 415,'MSI B650M Gaming WiFi','AK-415',204,id,3990000,'/catalog/415-1.webp','/catalog/415-2.webp,/catalog/415-3.webp','https://gearvn.com/products/bo-mach-chu-msi-b650m-gaming-wifi-ddr5',
'Socket: AM5;Chipset: B650;Bộ nhớ: DDR5;Kích thước: Micro ATX;Khe RAM: 2;Khe M.2: 2;Nền tảng: AMD Ryzen',
'MSI B650M Gaming WiFi kết hợp chipset B650 với socket AM5 và khe RAM DDR5. Khi lắp máy, hãy chọn thùng hỗ trợ chuẩn Micro ATX và kiểm tra phiên bản BIOS cần cho CPU dự định dùng.' FROM brands WHERE name='MSI';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 416,'ASUS TUF Gaming B650M-E WiFi','AK-416',204,id,4390000,'/catalog/416-1.webp','/catalog/416-2.webp,/catalog/416-3.webp','https://gearvn.com/products/bo-mach-chu-asus-tuf-gaming-b650m-e-wifi-ddr5',
'Socket: AM5;Chipset: B650;Bộ nhớ: DDR5;Kích thước: Micro ATX;Khe RAM: 4;Khe M.2: 2;Nền tảng: AMD Ryzen',
'ASUS TUF Gaming B650M-E WiFi kết hợp chipset B650 với socket AM5 và khe RAM DDR5. Khi lắp máy, hãy chọn thùng hỗ trợ chuẩn Micro ATX và kiểm tra phiên bản BIOS cần cho CPU dự định dùng.' FROM brands WHERE name='ASUS';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 417,'G.Skill Ripjaws M5 RGB 32GB DDR5-6000','AK-417',205,id,9990000,'/catalog/417-1.webp','/catalog/417-2.webp,/catalog/417-3.webp','https://gearvn.com/products/ram-ddr5-gskill-ripjaws-m5-rgb-black-2x16gb-6000mhz-black-cl36-f5-6000j3636f16gx2-rm5rk',
'Dung lượng: 32 GB;Bộ nhớ: DDR5;Tốc độ: 6000 MT/s;Cấu hình: 2 × 16 GB;Độ trễ: CL36;Loại khe: DIMM;Dòng sản phẩm: Ripjaws M5',
'G.Skill Ripjaws M5 RGB 32GB DDR5-6000 cung cấp 32 GB bộ nhớ DDR5 theo cấu hình 2 × 16 GB. Để đạt tốc độ 6000 MT/s, bộ điều khiển nhớ của CPU và bo mạch chủ cần hỗ trợ mức này.' FROM brands WHERE name='G.Skill';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 418,'Corsair Dominator Titanium RGB 64GB DDR5-6600','AK-418',205,id,27490000,'/catalog/418-1.webp','/catalog/418-2.webp,/catalog/418-3.webp','https://gearvn.com/products/ram-corsair-dominator-titanium-black-64gb-2x32gb-rgb-6600-ddr5-cmp64gx5m2x6600c32',
'Dung lượng: 64 GB;Bộ nhớ: DDR5;Tốc độ: 6600 MT/s;Cấu hình: 2 × 32 GB;Độ trễ: CL32;Loại khe: DIMM;Dòng sản phẩm: Dominator Titanium',
'Corsair Dominator Titanium RGB 64GB DDR5-6600 cung cấp 64 GB bộ nhớ DDR5 theo cấu hình 2 × 32 GB. Để đạt tốc độ 6600 MT/s, bộ điều khiển nhớ của CPU và bo mạch chủ cần hỗ trợ mức này.' FROM brands WHERE name='Corsair';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 419,'SSTC U3200A 8GB DDR4-3200','AK-419',205,id,1990000,'/catalog/419-1.webp','/catalog/419-2.webp,/catalog/419-3.webp','https://gearvn.com/products/ram-sstc-8gb-ddr4-3200mhz-u3200a-c22-8gb',
'Dung lượng: 8 GB;Bộ nhớ: DDR4;Tốc độ: 3200 MT/s;Cấu hình: 1 × 8 GB;Độ trễ: CL22;Loại khe: DIMM;Dòng sản phẩm: U3200A',
'SSTC U3200A 8GB DDR4-3200 cung cấp 8 GB bộ nhớ DDR4 theo cấu hình 1 × 8 GB. Để đạt tốc độ 3200 MT/s, bộ điều khiển nhớ của CPU và bo mạch chủ cần hỗ trợ mức này.' FROM brands WHERE name='SSTC';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 420,'Corsair Vengeance 96GB DDR5-6000','AK-420',205,id,49990000,'/catalog/420-1.webp','/catalog/420-2.webp,/catalog/420-3.webp','https://gearvn.com/products/ram-corsair-vengeance-gray-96gb-2x48gb-6000mhz-ddr5',
'Dung lượng: 96 GB;Bộ nhớ: DDR5;Tốc độ: 6000 MT/s;Cấu hình: 2 × 48 GB;Độ trễ: CL36;Loại khe: DIMM;Dòng sản phẩm: Vengeance',
'Corsair Vengeance 96GB DDR5-6000 cung cấp 96 GB bộ nhớ DDR5 theo cấu hình 2 × 48 GB. Để đạt tốc độ 6000 MT/s, bộ điều khiển nhớ của CPU và bo mạch chủ cần hỗ trợ mức này.' FROM brands WHERE name='Corsair';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 421,'Kingston Fury Beast RGB 16GB DDR5-6000','AK-421',205,id,5690000,'/catalog/421-1.webp','/catalog/421-2.webp,/catalog/421-3.webp','https://gearvn.com/products/ram-kingston-fury-beast-rgb-16gb-1x16gb-bus-5600-ddr5-kf560c36bbe2a-16',
'Dung lượng: 16 GB;Bộ nhớ: DDR5;Tốc độ: 6000 MT/s;Cấu hình: 1 × 16 GB;Độ trễ: CL36;Loại khe: DIMM;Dòng sản phẩm: Fury Beast',
'Kingston Fury Beast RGB 16GB DDR5-6000 cung cấp 16 GB bộ nhớ DDR5 theo cấu hình 1 × 16 GB. Để đạt tốc độ 6000 MT/s, bộ điều khiển nhớ của CPU và bo mạch chủ cần hỗ trợ mức này.' FROM brands WHERE name='Kingston';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 422,'G.Skill Trident Z 32GB DDR4-3200','AK-422',205,id,4890000,'/catalog/422-1.webp','/catalog/422-2.webp,/catalog/422-3.webp','https://gearvn.com/products/ram-g-skill-trident-z-32gb-2x16gb-3200mhz-ddr4-f4-3200c16d-32gtzr',
'Dung lượng: 32 GB;Bộ nhớ: DDR4;Tốc độ: 3200 MT/s;Cấu hình: 2 × 16 GB;Độ trễ: CL16;Loại khe: DIMM;Dòng sản phẩm: Trident Z',
'G.Skill Trident Z 32GB DDR4-3200 cung cấp 32 GB bộ nhớ DDR4 theo cấu hình 2 × 16 GB. Để đạt tốc độ 3200 MT/s, bộ điều khiển nhớ của CPU và bo mạch chủ cần hỗ trợ mức này.' FROM brands WHERE name='G.Skill';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 423,'Kingston KC3000 NVMe 2TB','AK-423',206,id,13990000,'/catalog/423-1.webp','/catalog/423-2.webp,/catalog/423-3.webp','https://gearvn.com/products/ssd-kingston-kc3000-2tb-m-2-pcie-gen-4-nvme',
'Dung lượng: 2 TB;Kết nối: PCIe 4.0 x4;Kích thước: M.2 2280;Giao thức: NVMe;Đọc tối đa: 7000 MB/s;Ghi tối đa: 7000 MB/s;Dòng ổ: KC3000',
'Kingston KC3000 NVMe 2TB có dung lượng 2 TB, thích hợp để lưu hệ điều hành, ứng dụng và các tệp dự án thường mở. Ổ dùng giao tiếp PCIe 4.0 x4, vì vậy hãy kiểm tra khe M.2 2280 trên máy trước khi nâng cấp.' FROM brands WHERE name='Kingston';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 424,'Samsung 9100 PRO NVMe 1TB','AK-424',206,id,8690000,'/catalog/424-1.webp','/catalog/424-2.webp,/catalog/424-3.webp','https://gearvn.com/products/o-cung-ssd-samsung-9100-pro-nvme-m-2-1tb-gen5',
'Dung lượng: 1 TB;Kết nối: PCIe 5.0 x4;Kích thước: M.2 2280;Giao thức: NVMe;Đọc tối đa: 14700 MB/s;Ghi tối đa: 13300 MB/s;Dòng ổ: 9100 PRO',
'Samsung 9100 PRO NVMe 1TB có dung lượng 1 TB, thích hợp để lưu hệ điều hành, ứng dụng và các tệp dự án thường mở. Ổ dùng giao tiếp PCIe 5.0 x4, vì vậy hãy kiểm tra khe M.2 2280 trên máy trước khi nâng cấp.' FROM brands WHERE name='Samsung';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 425,'Samsung 990 EVO Plus NVMe 1TB','AK-425',206,id,7190000,'/catalog/425-1.webp','/catalog/425-2.webp,/catalog/425-3.webp','https://gearvn.com/products/o-cung-ssd-samsung-990-evo-plus-mz-v9s1t0bw',
'Dung lượng: 1 TB;Kết nối: PCIe 4.0 x4 hoặc 5.0 x2;Kích thước: M.2 2280;Giao thức: NVMe;Đọc tối đa: 7150 MB/s;Ghi tối đa: 6300 MB/s;Dòng ổ: 990 EVO Plus',
'Samsung 990 EVO Plus NVMe 1TB có dung lượng 1 TB, thích hợp để lưu hệ điều hành, ứng dụng và các tệp dự án thường mở. Ổ dùng giao tiếp PCIe 4.0 x4 hoặc 5.0 x2, vì vậy hãy kiểm tra khe M.2 2280 trên máy trước khi nâng cấp.' FROM brands WHERE name='Samsung';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 426,'Samsung 970 EVO Plus NVMe 500GB','AK-426',206,id,2190000,'/catalog/426-1.webp','/catalog/426-2.webp','https://gearvn.com/products/ssd-samsung-970-evo-plus-500g-m-2-nvme-500gb',
'Dung lượng: 500 GB;Kết nối: PCIe 3.0 x4;Kích thước: M.2 2280;Giao thức: NVMe;Đọc tối đa: 3500 MB/s;Ghi tối đa: 3200 MB/s;Dòng ổ: 970 EVO Plus',
'Samsung 970 EVO Plus NVMe 500GB có dung lượng 500 GB, thích hợp để lưu hệ điều hành, ứng dụng và các tệp dự án thường mở. Ổ dùng giao tiếp PCIe 3.0 x4, vì vậy hãy kiểm tra khe M.2 2280 trên máy trước khi nâng cấp.' FROM brands WHERE name='Samsung';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 427,'Kingston A400 M.2 SATA 240GB','AK-427',206,id,390000,'/catalog/427-1.webp','/catalog/427-2.webp,/catalog/427-3.webp','https://gearvn.com/products/ssd-kingston-a400-240gb-m-2-sata-3',
'Dung lượng: 240 GB;Kết nối: SATA III;Kích thước: M.2 2280;Giao thức: SATA;Đọc tối đa: 500 MB/s;Ghi tối đa: 350 MB/s;Dòng ổ: A400',
'Kingston A400 M.2 SATA 240GB có dung lượng 240 GB, thích hợp để lưu hệ điều hành, ứng dụng và các tệp dự án thường mở. Ổ dùng giao tiếp SATA III, vì vậy hãy kiểm tra khe M.2 2280 trên máy trước khi nâng cấp.' FROM brands WHERE name='Kingston';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 428,'Samsung 870 QVO SATA 4TB','AK-428',206,id,10990000,'/catalog/428-1.webp','/catalog/428-2.webp,/catalog/428-3.webp','https://gearvn.com/products/ssd-samsung-860-qvo-4tb',
'Dung lượng: 4 TB;Kết nối: SATA III;Kích thước: 2,5 inch;Giao thức: SATA;Đọc tối đa: 560 MB/s;Ghi tối đa: 530 MB/s;Dòng ổ: 870 QVO',
'Samsung 870 QVO SATA 4TB có dung lượng 4 TB, thích hợp để lưu hệ điều hành, ứng dụng và các tệp dự án thường mở. Ổ dùng giao tiếp SATA III, vì vậy hãy kiểm tra khe 2,5 inch trên máy trước khi nâng cấp.' FROM brands WHERE name='Samsung';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 429,'Seagate Exos 10TB','AK-429',207,id,9990000,'/catalog/429-1.webp','/catalog/429-2.webp,/catalog/429-3.webp','https://gearvn.com/products/o-cung-hdd-seagate-enterprise-exos-10tb-st10000nm017b',
'Dung lượng: 10 TB;Kết nối: SATA III;Kích thước: 3,5 inch;Kiểu lắp: Gắn trong;Dòng ổ: Exos;Mã linh kiện: ST10000NM017B;Công nghệ: HDD',
'Seagate Exos 10TB dành 10 TB cho thư viện ảnh, phim hoặc bản sao lưu theo tuần. Ổ có kích thước 3,5 inch và dùng giao tiếp SATA III. Hãy kiểm tra cổng kết nối trên thiết bị nhận dữ liệu.' FROM brands WHERE name='Seagate';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 430,'Seagate Expansion Portable 4TB','AK-430',207,id,6190000,'/catalog/430-1.webp','/catalog/430-2.webp,/catalog/430-3.webp','https://gearvn.com/products/o-cung-di-dong-hdd-seagate-expansionp-4tb-2-5e-usb-3-0-stkm4000400',
'Dung lượng: 4 TB;Kết nối: USB 3.0;Kích thước: 2,5 inch;Kiểu lắp: Di động;Dòng ổ: Expansion Portable;Mã linh kiện: STKM4000400;Công nghệ: HDD',
'Seagate Expansion Portable 4TB dành 4 TB cho thư viện ảnh, phim hoặc bản sao lưu theo tuần. Ổ có kích thước 2,5 inch và dùng giao tiếp USB 3.0. Hãy kiểm tra cổng kết nối trên thiết bị nhận dữ liệu.' FROM brands WHERE name='Seagate';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 431,'Seagate One Touch Password 5TB','AK-431',207,id,8590000,'/catalog/431-1.webp','/catalog/431-2.webp,/catalog/431-3.webp','https://gearvn.com/products/o-cung-di-dong-hdd-seagate-one-touch-pw-5tb-2-5e-usb-3-0-stkz5000400',
'Dung lượng: 5 TB;Kết nối: USB 3.0;Kích thước: 2,5 inch;Kiểu lắp: Di động;Dòng ổ: One Touch PW;Mã linh kiện: STKZ5000400;Công nghệ: HDD',
'Seagate One Touch Password 5TB dành 5 TB cho thư viện ảnh, phim hoặc bản sao lưu theo tuần. Ổ có kích thước 2,5 inch và dùng giao tiếp USB 3.0. Hãy kiểm tra cổng kết nối trên thiết bị nhận dữ liệu.' FROM brands WHERE name='Seagate';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 432,'Seagate Expansion Desktop 20TB','AK-432',207,id,24990000,'/catalog/432-1.webp','/catalog/432-2.webp,/catalog/432-3.webp','https://gearvn.com/products/o-cung-di-dong-hdd-seagate-expansiond-20tb-3-5e-usb-3-0-stnp20000400',
'Dung lượng: 20 TB;Kết nối: USB 3.0;Kích thước: 3,5 inch;Kiểu lắp: Để bàn;Dòng ổ: Expansion Desktop;Mã linh kiện: STNP20000400;Công nghệ: HDD',
'Seagate Expansion Desktop 20TB dành 20 TB cho thư viện ảnh, phim hoặc bản sao lưu theo tuần. Ổ có kích thước 3,5 inch và dùng giao tiếp USB 3.0. Hãy kiểm tra cổng kết nối trên thiết bị nhận dữ liệu.' FROM brands WHERE name='Seagate';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 433,'Seagate Expansion Portable USB-C 2TB','AK-433',207,id,4350000,'/catalog/433-1.webp','/catalog/433-2.webp,/catalog/433-3.webp','https://gearvn.com/products/o-cung-di-dong-hdd-seagate-expansionp-refesh-2tb-2-5e-type-c-stnn2000400',
'Dung lượng: 2 TB;Kết nối: USB-C;Kích thước: 2,5 inch;Kiểu lắp: Di động;Dòng ổ: Expansion Portable USB-C;Mã linh kiện: STNN2000400;Công nghệ: HDD',
'Seagate Expansion Portable USB-C 2TB dành 2 TB cho thư viện ảnh, phim hoặc bản sao lưu theo tuần. Ổ có kích thước 2,5 inch và dùng giao tiếp USB-C. Hãy kiểm tra cổng kết nối trên thiết bị nhận dữ liệu.' FROM brands WHERE name='Seagate';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 434,'Seagate One Touch Desktop USB-C 8TB','AK-434',207,id,10990000,'/catalog/434-1.webp','/catalog/434-2.webp,/catalog/434-3.webp','https://gearvn.com/products/o-cung-di-dong-hdd-seagate-one-touch-8tb-3-5e-type-c-min-15w-grey-stnb8000400',
'Dung lượng: 8 TB;Kết nối: USB-C;Kích thước: 3,5 inch;Kiểu lắp: Để bàn;Dòng ổ: One Touch Desktop;Mã linh kiện: STNB8000400;Công nghệ: HDD',
'Seagate One Touch Desktop USB-C 8TB dành 8 TB cho thư viện ảnh, phim hoặc bản sao lưu theo tuần. Ổ có kích thước 3,5 inch và dùng giao tiếp USB-C. Hãy kiểm tra cổng kết nối trên thiết bị nhận dữ liệu.' FROM brands WHERE name='Seagate';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 435,'be quiet! Pure Power 13 M 1000W','AK-435',208,id,4990000,'/catalog/435-1.webp','/catalog/435-2.webp,/catalog/435-3.webp','https://gearvn.com/products/nguon-be-quiet-pure-power-13m-1000w-atx-3-1-pcie-5-1-80-plus-gold-full-modular',
'Công suất: 1000 W;Hiệu suất: 80 Plus Gold;Kiểu dây: Tháo rời toàn bộ;Điện áp vào: 100–240 V;Chuẩn nguồn: ATX 3.1;Dòng sản phẩm: Pure Power 13 M;Loại thiết bị: Nguồn máy bàn',
'be quiet! Pure Power 13 M 1000W cấp công suất 1000 W cho máy bàn và đạt chứng nhận 80 Plus Gold. Dải điện áp đầu vào là 100–240 V. Thiết kế cáp rời giúp bạn chỉ lắp những dây cần thiết cho cấu hình hiện tại.' FROM brands WHERE name='be quiet!';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 436,'ASUS TUF Gaming 1200W EVO','AK-436',208,id,5190000,'/catalog/436-1.webp','/catalog/436-2.webp,/catalog/436-3.webp','https://gearvn.com/products/nguon-may-tinh-asus-tuf-gaming-1200w-evo-80-plus-gold-full-modular-1200w',
'Công suất: 1200 W;Hiệu suất: 80 Plus Gold;Kiểu dây: Tháo rời toàn bộ;Điện áp vào: 100–240 V;Chuẩn nguồn: ATX;Dòng sản phẩm: TUF Gaming EVO;Loại thiết bị: Nguồn máy bàn',
'ASUS TUF Gaming 1200W EVO cấp công suất 1200 W cho máy bàn và đạt chứng nhận 80 Plus Gold. Dải điện áp đầu vào là 100–240 V. Thiết kế cáp rời giúp bạn chỉ lắp những dây cần thiết cho cấu hình hiện tại.' FROM brands WHERE name='ASUS';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 437,'Cooler Master Elite Gold 850W','AK-437',208,id,2290000,'/catalog/437-1.webp','/catalog/437-2.webp','https://gearvn.com/products/nguon-may-tinh-cooler-master-elite-gold-850-atx-3-1-full-modular',
'Công suất: 850 W;Hiệu suất: 80 Plus Gold;Kiểu dây: Tháo rời toàn bộ;Điện áp vào: 100–240 V;Chuẩn nguồn: ATX 3.1;Dòng sản phẩm: Elite Gold;Loại thiết bị: Nguồn máy bàn',
'Cooler Master Elite Gold 850W cấp công suất 850 W cho máy bàn và đạt chứng nhận 80 Plus Gold. Dải điện áp đầu vào là 100–240 V. Thiết kế cáp rời giúp bạn chỉ lắp những dây cần thiết cho cấu hình hiện tại.' FROM brands WHERE name='Cooler Master';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 438,'FSP VIC BD 750W','AK-438',208,id,1490000,'/catalog/438-1.webp','/catalog/438-2.webp,/catalog/438-3.webp','https://gearvn.com/products/nguon-may-tinh-fsp-vic-bd-750w-80-plus-bronze-750w',
'Công suất: 750 W;Hiệu suất: 80 Plus Bronze;Kiểu dây: Gắn liền;Điện áp vào: 200–240 V;Chuẩn nguồn: ATX;Dòng sản phẩm: VIC BD;Loại thiết bị: Nguồn máy bàn',
'FSP VIC BD 750W cấp công suất 750 W cho máy bàn và đạt chứng nhận 80 Plus Bronze. Dải điện áp đầu vào là 200–240 V. Dây gắn liền cần khoảng trống phía sau khay bo mạch để đi dây gọn gàng.' FROM brands WHERE name='FSP';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 439,'Corsair RM850e 850W','AK-439',208,id,2990000,'/catalog/439-1.webp','/catalog/439-2.webp,/catalog/439-3.webp','https://gearvn.com/products/nguon-may-tinh-corsair-rm850e-atx-3-1-80-plus-gold-full-modular-850w-cp-9020296-na',
'Công suất: 850 W;Hiệu suất: 80 Plus Gold;Kiểu dây: Tháo rời toàn bộ;Điện áp vào: 100–240 V;Chuẩn nguồn: ATX 3.1;Dòng sản phẩm: RMe;Loại thiết bị: Nguồn máy bàn',
'Corsair RM850e 850W cấp công suất 850 W cho máy bàn và đạt chứng nhận 80 Plus Gold. Dải điện áp đầu vào là 100–240 V. Thiết kế cáp rời giúp bạn chỉ lắp những dây cần thiết cho cấu hình hiện tại.' FROM brands WHERE name='Corsair';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 440,'MSI MAG A750BNL PCIE5 III','AK-440',208,id,1690000,'/catalog/440-1.webp','/catalog/440-2.webp,/catalog/440-3.webp','https://gearvn.com/products/nguon-may-tinh-msi-mag-a750bnl-pcie5-iii-80-plus-bronze-750w',
'Công suất: 750 W;Hiệu suất: 80 Plus Bronze;Kiểu dây: Gắn liền;Điện áp vào: 100–240 V;Chuẩn nguồn: ATX;Dòng sản phẩm: MAG A750BNL;Loại thiết bị: Nguồn máy bàn',
'MSI MAG A750BNL PCIE5 III cấp công suất 750 W cho máy bàn và đạt chứng nhận 80 Plus Bronze. Dải điện áp đầu vào là 100–240 V. Dây gắn liền cần khoảng trống phía sau khay bo mạch để đi dây gọn gàng.' FROM brands WHERE name='MSI';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 441,'DeepCool CG540 4F','AK-441',209,id,1290000,'/catalog/441-1.webp','/catalog/441-2.webp,/catalog/441-3.webp','https://gearvn.com/products/case-deepcool-cg540-4f-tempered-glass',
'Màu: Đen;Bo mạch hỗ trợ: ATX, Micro ATX, Mini ITX;Kiểu nguồn: ATX;Mặt bên: Kính cường lực;Khung: Thép;Dòng máy: CG540;Vị trí nguồn: Phía dưới',
'DeepCool CG540 4F có mặt bên bằng kính cường lực để quan sát linh kiện và hệ thống đèn bên trong. Vỏ hỗ trợ bo mạch ATX, Micro ATX, Mini ITX và dùng bộ nguồn chuẩn ATX.' FROM brands WHERE name='DeepCool';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 442,'ASUS ROG Hyperion GR701','AK-442',209,id,10990000,'/catalog/442-1.webp','/catalog/442-2.webp,/catalog/442-3.webp','https://gearvn.com/products/case-asus-rog-hyperion-gr701',
'Màu: Đen;Bo mạch hỗ trợ: E-ATX, ATX, Micro ATX, Mini ITX;Kiểu nguồn: ATX;Mặt bên: Kính cường lực;Khung: Thép và nhôm;Dòng máy: ROG Hyperion;Vị trí nguồn: Phía dưới',
'ASUS ROG Hyperion GR701 có mặt bên bằng kính cường lực để quan sát linh kiện và hệ thống đèn bên trong. Vỏ hỗ trợ bo mạch E-ATX, ATX, Micro ATX, Mini ITX và dùng bộ nguồn chuẩn ATX.' FROM brands WHERE name='ASUS';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 443,'Thermaltake View 300 MX Snow','AK-443',209,id,1890000,'/catalog/443-1.webp','/catalog/443-2.webp,/catalog/443-3.webp','https://gearvn.com/products/case-thermaltake-view-300-mx-snow',
'Màu: Trắng;Bo mạch hỗ trợ: E-ATX, ATX, Micro ATX, Mini ITX;Kiểu nguồn: ATX;Mặt bên: Kính cường lực;Khung: Thép;Dòng máy: View 300 MX;Vị trí nguồn: Phía dưới',
'Thermaltake View 300 MX Snow có mặt bên bằng kính cường lực để quan sát linh kiện và hệ thống đèn bên trong. Vỏ hỗ trợ bo mạch E-ATX, ATX, Micro ATX, Mini ITX và dùng bộ nguồn chuẩn ATX.' FROM brands WHERE name='Thermaltake';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 444,'Corsair 7000D Airflow Black','AK-444',209,id,5390000,'/catalog/444-1.webp','/catalog/444-2.webp,/catalog/444-3.webp','https://gearvn.com/products/case-corsair-7000d-airflow-tg-black',
'Màu: Đen;Bo mạch hỗ trợ: E-ATX, ATX, Micro ATX, Mini ITX;Kiểu nguồn: ATX;Mặt bên: Kính cường lực;Khung: Thép;Dòng máy: 7000D Airflow;Vị trí nguồn: Phía dưới',
'Corsair 7000D Airflow Black có mặt bên bằng kính cường lực để quan sát linh kiện và hệ thống đèn bên trong. Vỏ hỗ trợ bo mạch E-ATX, ATX, Micro ATX, Mini ITX và dùng bộ nguồn chuẩn ATX.' FROM brands WHERE name='Corsair';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 445,'NZXT H5 Flow Black H51','AK-445',209,id,1990000,'/catalog/445-1.webp','/catalog/445-2.webp,/catalog/445-3.webp','https://gearvn.com/products/case-nzxt-h5-flow-black',
'Màu: Đen;Bo mạch hỗ trợ: ATX, Micro ATX, Mini ITX;Kiểu nguồn: ATX;Mặt bên: Kính cường lực;Khung: Thép;Dòng máy: H5 Flow;Vị trí nguồn: Phía dưới',
'NZXT H5 Flow Black H51 có mặt bên bằng kính cường lực để quan sát linh kiện và hệ thống đèn bên trong. Vỏ hỗ trợ bo mạch ATX, Micro ATX, Mini ITX và dùng bộ nguồn chuẩn ATX.' FROM brands WHERE name='NZXT';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 446,'Lian Li O11 Dynamic Mini Snow','AK-446',209,id,2250000,'/catalog/446-1.webp','/catalog/446-2.webp,/catalog/446-3.webp','https://gearvn.com/products/case-lian-li-pc-o11-dynamic-mini-snow-white',
'Màu: Trắng;Bo mạch hỗ trợ: ATX, Micro ATX, Mini ITX;Kiểu nguồn: SFX hoặc SFX-L;Mặt bên: Kính cường lực;Khung: Thép;Dòng máy: O11 Dynamic Mini;Vị trí nguồn: Khoang sau',
'Lian Li O11 Dynamic Mini Snow có mặt bên bằng kính cường lực để quan sát linh kiện và hệ thống đèn bên trong. Vỏ hỗ trợ bo mạch ATX, Micro ATX, Mini ITX và dùng bộ nguồn chuẩn SFX hoặc SFX-L.' FROM brands WHERE name='Lian Li';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 447,'iPhone 16 Pro Max 256GB','AK-447',210,id,33990000,'/catalog/447-1.webp','/catalog/447-2.webp,/catalog/447-3.webp','https://www.thegioididong.com/dtdd/iphone-16-pro-max',
'Vi xử lý: Apple A18 Pro 6 nhân;RAM: 8 GB;Bộ nhớ: 256 GB;Công nghệ màn hình: OLED;Màn hình rộng: 6.9" - Tần số quét 120 Hz;Độ phân giải màn hình: Super Retina XDR (1320 x 2868 Pixels);Camera sau: Chính 48 MP & Phụ 48 MP, 12 MP;Camera trước: 12 MP;Hỗ trợ sạc tối đa: 20 W;Kháng nước, bụi: IP68;Mạng di động: Hỗ trợ 5G;SIM: 1 Nano SIM & 1 eSIM;Bluetooth: v5.3;Kích thước, khối lượng: Khối lượng 227g - Dày 8.25 mm - Dài 163 mm - Ngang 77.6 mm',
'iPhone 16 Pro Max 256GB sử dụng chip Apple A18 Pro 6 nhân và 8 GB RAM để chuyển qua lại giữa camera, bản đồ và ứng dụng nhắn tin. Bộ nhớ 256 GB dành cho ứng dụng, video và album ảnh cá nhân.' FROM brands WHERE name='Apple';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 448,'iPhone 16 128GB','AK-448',210,id,24990000,'/catalog/448-1.webp','/catalog/448-2.webp,/catalog/448-3.webp','https://www.thegioididong.com/dtdd/iphone-16',
'Vi xử lý: Apple A18 6 nhân;RAM: 8 GB;Bộ nhớ: 128 GB;Công nghệ màn hình: OLED;Màn hình rộng: 6.1" - Tần số quét 60 Hz;Độ phân giải màn hình: Super Retina XDR (1179 x 2556 Pixels);Camera sau: Chính 48 MP & Phụ 12 MP;Camera trước: 12 MP;Hỗ trợ sạc tối đa: 20 W;Kháng nước, bụi: IP68;Mạng di động: Hỗ trợ 5G;SIM: 1 Nano SIM & 1 eSIM;Bluetooth: v5.3;Kích thước, khối lượng: Khối lượng 170g - Dày 7.8 mm - Dài 147.6 mm - Ngang 71.6 mm',
'iPhone 16 128GB sử dụng chip Apple A18 6 nhân và 8 GB RAM để chuyển qua lại giữa camera, bản đồ và ứng dụng nhắn tin. Bộ nhớ 128 GB dành cho ứng dụng, video và album ảnh cá nhân.' FROM brands WHERE name='Apple';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 449,'iPhone 15 Pro 128GB','AK-449',210,id,25490000,'/catalog/449-1.webp','/catalog/449-2.webp,/catalog/449-3.webp','https://www.thegioididong.com/dtdd/iphone-15-pro',
'Vi xử lý: Apple A17 Pro 6 nhân;RAM: 8 GB;Bộ nhớ: 128 GB;Công nghệ màn hình: OLED;Màn hình rộng: 6.1" - Tần số quét 120 Hz;Độ phân giải màn hình: Super Retina XDR (1179 x 2556 Pixels);Camera sau: Chính 48 MP & Phụ 12 MP, 12 MP;Camera trước: 12 MP;Hỗ trợ sạc tối đa: 20 W;Kháng nước, bụi: IP68;Mạng di động: Hỗ trợ 5G;SIM: 1 Nano SIM & 1 eSIM;Bluetooth: v5.3;Kích thước, khối lượng: Khối lượng 187g - Dày 8.25 mm - Dài 146.6 mm - Ngang 70.6 mm',
'iPhone 15 Pro 128GB sử dụng chip Apple A17 Pro 6 nhân và 8 GB RAM để chuyển qua lại giữa camera, bản đồ và ứng dụng nhắn tin. Bộ nhớ 128 GB dành cho ứng dụng, video và album ảnh cá nhân.' FROM brands WHERE name='Apple';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 450,'iPhone 15 Plus 128GB','AK-450',210,id,21990000,'/catalog/450-1.webp','/catalog/450-2.webp,/catalog/450-3.webp','https://www.thegioididong.com/dtdd/iphone-15-plus',
'Vi xử lý: Apple A16 Bionic 6 nhân;RAM: 6 GB;Bộ nhớ: 128 GB;Công nghệ màn hình: OLED;Màn hình rộng: 6.7" - Tần số quét 60 Hz;Độ phân giải màn hình: Super Retina XDR (1290 x 2796 Pixels);Camera sau: Chính 48 MP & Phụ 12 MP;Camera trước: 12 MP;Hỗ trợ sạc tối đa: 20 W;Kháng nước, bụi: IP68;Mạng di động: Hỗ trợ 5G;SIM: 1 Nano SIM & 1 eSIM;Bluetooth: v5.3;Kích thước, khối lượng: Khối lượng 201g - Dày 7 mm - Dài 160 mm - Ngang 77 mm',
'iPhone 15 Plus 128GB sử dụng chip Apple A16 Bionic 6 nhân và 6 GB RAM để chuyển qua lại giữa camera, bản đồ và ứng dụng nhắn tin. Bộ nhớ 128 GB dành cho ứng dụng, video và album ảnh cá nhân.' FROM brands WHERE name='Apple';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 451,'Samsung Galaxy Z Fold6 256GB','AK-451',210,id,33990000,'/catalog/451-1.webp','/catalog/451-2.webp,/catalog/451-3.webp','https://www.thegioididong.com/dtdd/samsung-galaxy-z-fold6',
'Vi xử lý: Snapdragon 8 Gen 3 for Galaxy;RAM: 12 GB;Bộ nhớ: 256 GB;Công nghệ màn hình: Dynamic AMOLED 2X;Màn hình rộng: Chính 7.6" & Phụ 6.3" - Tần số quét 120 Hz;Độ phân giải màn hình: Chính: QXGA+ (1856 x 2160 Pixels) & Phụ: HD+ (968 x 2376 Pixels);Camera sau: Chính 50 MP & Phụ 12 MP, 10 MP;Camera trước: 10 MP & 4 MP;Hỗ trợ sạc tối đa: 25 W;Kháng nước, bụi: IP48;Mạng di động: Hỗ trợ 5G;SIM: 2 Nano SIM hoặc 2 eSIM hoặc 1 Nano SIM + 1 eSIM;Bluetooth: v5.3',
'Samsung Galaxy Z Fold6 256GB sử dụng chip Snapdragon 8 Gen 3 for Galaxy và 12 GB RAM để chuyển qua lại giữa camera, bản đồ và ứng dụng nhắn tin. Bộ nhớ 256 GB dành cho ứng dụng, video và album ảnh cá nhân.' FROM brands WHERE name='Samsung';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 452,'iPhone 15 128GB','AK-452',210,id,21990000,'/catalog/452-1.webp','/catalog/452-2.webp,/catalog/452-3.webp','https://www.thegioididong.com/dtdd/iphone-15',
'Vi xử lý: Apple A16 Bionic 6 nhân;RAM: 6 GB;Bộ nhớ: 128 GB;Công nghệ màn hình: OLED;Màn hình rộng: 6.1" - Tần số quét 60 Hz;Độ phân giải màn hình: Super Retina XDR (1179 x 2556 Pixels);Camera sau: Chính 48 MP & Phụ 12 MP;Camera trước: 12 MP;Hỗ trợ sạc tối đa: 20 W;Kháng nước, bụi: IP68;Mạng di động: Hỗ trợ 5G;SIM: 1 Nano SIM & 1 eSIM;Bluetooth: v5.3;Kích thước, khối lượng: Khối lượng 171g - Dày 7.8 mm - Dài 147.6 mm - Ngang 71.6 mm',
'iPhone 15 128GB sử dụng chip Apple A16 Bionic 6 nhân và 6 GB RAM để chuyển qua lại giữa camera, bản đồ và ứng dụng nhắn tin. Bộ nhớ 128 GB dành cho ứng dụng, video và album ảnh cá nhân.' FROM brands WHERE name='Apple';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 453,'Samsung Galaxy A16 256GB','AK-453',211,id,5790000,'/catalog/453-1.webp','/catalog/453-2.webp,/catalog/453-3.webp','https://www.thegioididong.com/dtdd/samsung-galaxy-a16',
'Vi xử lý: MediaTek Helio G99 8 nhân;RAM: 8 GB;Bộ nhớ: 256 GB;Công nghệ màn hình: Super AMOLED;Màn hình rộng: 6.7" - Tần số quét 90 Hz;Độ phân giải màn hình: Full HD+ (1080 x 2340 Pixels);Camera sau: Chính 50 MP & Phụ 5 MP, 2 MP;Camera trước: 13 MP;Hỗ trợ sạc tối đa: 25 W;Kháng nước, bụi: IP54;Mạng di động: Hỗ trợ 4G;SIM: 2 Nano SIM;Bluetooth: v5.3;Kích thước, khối lượng: Khối lượng 192g - Dày 7.9 mm - Dài 164.4 mm - Ngang 77.9 mm',
'Samsung Galaxy A16 256GB phù hợp cho việc học trực tuyến, gọi video và đọc tin tức hằng ngày. Máy kết hợp vi xử lý MediaTek Helio G99 8 nhân, RAM 8 GB và bộ nhớ trong 256 GB cho ứng dụng cùng tài liệu tải về.' FROM brands WHERE name='Samsung';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 454,'Samsung Galaxy A15 8GB/128GB','AK-454',211,id,3990000,'/catalog/454-1.webp','/catalog/454-2.webp,/catalog/454-3.webp','https://www.thegioididong.com/dtdd/samsung-galaxy-a15',
'Vi xử lý: MediaTek Helio G99 8 nhân;RAM: 8 GB;Bộ nhớ: 128 GB;Công nghệ màn hình: Super AMOLED;Màn hình rộng: 6.5" - Tần số quét 90 Hz;Độ phân giải màn hình: Full HD+ (1080 x 2340 Pixels);Camera sau: Chính 50 MP & Phụ 5 MP, 2 MP;Camera trước: 13 MP;Hỗ trợ sạc tối đa: 25 W;Mạng di động: Hỗ trợ 4G;SIM: 2 Nano SIM;Bluetooth: v5.3;Kích thước, khối lượng: Khối lượng 200g - Dày 8.4 mm - Dài 160.1 mm - Ngang 76.8 mm',
'Samsung Galaxy A15 8GB/128GB phù hợp cho việc học trực tuyến, gọi video và đọc tin tức hằng ngày. Máy kết hợp vi xử lý MediaTek Helio G99 8 nhân, RAM 8 GB và bộ nhớ trong 128 GB cho ứng dụng cùng tài liệu tải về.' FROM brands WHERE name='Samsung';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 455,'vivo Y28 8GB/128GB','AK-455',211,id,4190000,'/catalog/455-1.webp','/catalog/455-2.webp,/catalog/455-3.webp','https://www.thegioididong.com/dtdd/vivo-y28',
'Vi xử lý: MediaTek Helio G85 8 nhân;RAM: 8 GB;Bộ nhớ: 128 GB;Công nghệ màn hình: IPS LCD;Màn hình rộng: 6.68 - Tần số quét 90 Hz;Độ phân giải màn hình: HD+ (720 x 1608 Pixels);Camera sau: Chính 50 MP & Phụ 2 MP;Camera trước: 8 MP;Hỗ trợ sạc tối đa: 44 W;Kháng nước, bụi: IP64;Mạng di động: Hỗ trợ 4G;SIM: 2 Nano SIM;Bluetooth: v5.0;Kích thước, khối lượng: Khối lượng 199g - Dày 7.99 mm (Xanh đen) ,  8.09 mm (Cam) - Dài 165.7 mm - Ngang 76 mm',
'vivo Y28 8GB/128GB phù hợp cho việc học trực tuyến, gọi video và đọc tin tức hằng ngày. Máy kết hợp vi xử lý MediaTek Helio G85 8 nhân, RAM 8 GB và bộ nhớ trong 128 GB cho ứng dụng cùng tài liệu tải về.' FROM brands WHERE name='vivo';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 456,'vivo Y03 128GB','AK-456',211,id,3240000,'/catalog/456-1.webp','/catalog/456-2.webp,/catalog/456-3.webp','https://www.thegioididong.com/dtdd/vivo-y03',
'Vi xử lý: MediaTek Helio G85 8 nhân;RAM: 4 GB;Bộ nhớ: 128 GB;Công nghệ màn hình: IPS LCD;Màn hình rộng: 6.56" - Tần số quét 90 Hz;Độ phân giải màn hình: HD+ (720 x 1612 Pixels);Camera sau: Chính 13 MP & Phụ 0.08 MP;Camera trước: 5 MP;Hỗ trợ sạc tối đa: 15 W;Kháng nước, bụi: IP54;Mạng di động: Hỗ trợ 4G;SIM: 2 Nano SIM;Bluetooth: v5.0;Kích thước, khối lượng: Khối lượng 185g - Dày 8.39 mm - Dài 163.63 mm - Ngang 75.58 mm',
'vivo Y03 128GB phù hợp cho việc học trực tuyến, gọi video và đọc tin tức hằng ngày. Máy kết hợp vi xử lý MediaTek Helio G85 8 nhân, RAM 4 GB và bộ nhớ trong 128 GB cho ứng dụng cùng tài liệu tải về.' FROM brands WHERE name='vivo';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 457,'realme Note 60 6GB/128GB','AK-457',211,id,2990000,'/catalog/457-1.webp','/catalog/457-2.webp,/catalog/457-3.webp','https://www.thegioididong.com/dtdd/realme-note-60',
'Vi xử lý: Unisoc Tiger T612;RAM: 6 GB;Bộ nhớ: 128 GB;Công nghệ màn hình: IPS LCD;Màn hình rộng: 6.745 - Tần số quét 90 Hz;Độ phân giải màn hình: HD+ (720 x 1600 Pixels);Camera sau: Chính 32 MP & Cảm biến Flicker;Camera trước: 5 MP;Hỗ trợ sạc tối đa: 10 W;Kháng nước, bụi: IP64;Mạng di động: Hỗ trợ 4G;SIM: 2 Nano SIM;Bluetooth: v5.0;Kích thước, khối lượng: Khối lượng 187g - Dày 7.84 mm - Dài 167.26 mm - Ngang 76.67 mm',
'realme Note 60 6GB/128GB phù hợp cho việc học trực tuyến, gọi video và đọc tin tức hằng ngày. Máy kết hợp vi xử lý Unisoc Tiger T612, RAM 6 GB và bộ nhớ trong 128 GB cho ứng dụng cùng tài liệu tải về.' FROM brands WHERE name='realme';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 458,'Xiaomi Redmi 13C 4GB/128GB','AK-458',211,id,2390000,'/catalog/458-1.webp','/catalog/458-2.webp,/catalog/458-3.webp','https://www.thegioididong.com/dtdd/xiaomi-redmi-13c',
'Vi xử lý: MediaTek Helio G85 8 nhân;RAM: 4 GB;Bộ nhớ: 128 GB;Công nghệ màn hình: IPS LCD;Màn hình rộng: 6.74" - Tần số quét 90 Hz;Độ phân giải màn hình: HD+ (720 x 1600 Pixels);Camera sau: Chính 50 MP & Phụ 2 MP;Camera trước: 8 MP;Hỗ trợ sạc tối đa: 18 W;Mạng di động: Hỗ trợ 4G;SIM: 2 Nano SIM;Bluetooth: v5.3;Kích thước, khối lượng: Khối lượng 192g - Dày 08.09 mm - Dài 168 mm - Ngang 78 mm',
'Xiaomi Redmi 13C 4GB/128GB phù hợp cho việc học trực tuyến, gọi video và đọc tin tức hằng ngày. Máy kết hợp vi xử lý MediaTek Helio G85 8 nhân, RAM 4 GB và bộ nhớ trong 128 GB cho ứng dụng cùng tài liệu tải về.' FROM brands WHERE name='Xiaomi';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 459,'HP 240R G10-C3RU7AT','AK-459',212,id,21290000,'/catalog/459-1.webp','/catalog/459-2.webp,/catalog/459-3.webp','https://www.thegioididong.com/laptop/hp-240r-g10-core-5-120u-c3ru7at',
'CPU: Intel Core 5 Raptor Lake - 120U;RAM: 16 GB;Ổ cứng: 512 GB SSD PCIe M.2 (2280) (Có thể tháo rời, lắp thanh khác tối đa 1 TB (2280));Card màn hình: Card tích hợp - Intel UHD Graphics;Kích thước màn hình: 14 inch;Độ phân giải: Full HD (1920 x 1080);Tấm nền: IPS;Số nhân: 10;Số luồng: 12;Loại RAM: DDR4 (1 khe 16 GB + 1 khe rời);Hỗ trợ RAM tối đa: 32 GB;Thông tin Pin: 3 cell, 41.04 Wh;Hệ điều hành: Windows 11 Home SL',
'HP 240R G10-C3RU7AT dùng Intel Core 5 Raptor Lake - 120U và RAM 16 GB để xử lý bảng tính, họp trực tuyến và mở nhiều tài liệu cùng lúc. Màn hình 14 inch cho phép làm việc ngay cả khi không có màn hình rời.' FROM brands WHERE name='HP';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 460,'Dell 15 DC15255-DC5R5973W1-2Y','AK-460',212,id,22790000,'/catalog/460-1.webp','/catalog/460-2.webp,/catalog/460-3.webp','https://www.thegioididong.com/laptop/dell-15-dc15255-r5-7530u-dc5r5973w1-2y',
'CPU: AMD Ryzen 5 - 7530U;RAM: 16 GB;Ổ cứng: 512 GB SSD M.2 NVMe PCIe 4.0 (Có thể tháo ra, lắp thanh khác tối đa 1 TB);Card màn hình: Card tích hợp - AMD Radeon Graphics;Kích thước màn hình: 15.6 inch;Độ phân giải: Full HD (1920 x 1200);Tấm nền: WVA;Tần số: 120 Hz;Số nhân: 6;Số luồng: 12;Loại RAM: DDR4 (1 khe 16 GB + 1 khe rời);Hỗ trợ RAM tối đa: 16 GB;Thông tin Pin: 3-cell Li-ion, 41 Wh;Hệ điều hành: Windows 11 Home + Office Home 2024 + Microsoft 365 Basic 1 năm',
'Dell 15 DC15255-DC5R5973W1-2Y dùng AMD Ryzen 5 - 7530U và RAM 16 GB để xử lý bảng tính, họp trực tuyến và mở nhiều tài liệu cùng lúc. Màn hình 15.6 inch cho phép làm việc ngay cả khi không có màn hình rời.' FROM brands WHERE name='Dell';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 461,'HP 15 fc0023AU-D0BH1PA','AK-461',212,id,19990000,'/catalog/461-1.webp','/catalog/461-2.webp,/catalog/461-3.webp','https://www.thegioididong.com/laptop/hp-15-fc0023au-r5-7520u-d0bh1pa',
'CPU: AMD Ryzen 5 - 7520U;RAM: 16 GB;Ổ cứng: 512 GB SSD M.2 NVMe PCIe;Card màn hình: Card tích hợp - AMD Radeon 610M Graphics;Kích thước màn hình: 15.6 inch;Độ phân giải: Full HD (1920 x 1080);Số nhân: 4;Số luồng: 8;Loại RAM: LPDDR5 (Onboard);Hỗ trợ RAM tối đa: 16 GB;Thông tin Pin: 3-cell Li-ion, 41 Wh;Hệ điều hành: Windows 11 Home SL',
'HP 15 fc0023AU-D0BH1PA dùng AMD Ryzen 5 - 7520U và RAM 16 GB để xử lý bảng tính, họp trực tuyến và mở nhiều tài liệu cùng lúc. Màn hình 15.6 inch cho phép làm việc ngay cả khi không có màn hình rời.' FROM brands WHERE name='HP';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 462,'MSI Modern 15 F1MG-1264VN','AK-462',212,id,20890000,'/catalog/462-1.webp','/catalog/462-2.webp,/catalog/462-3.webp','https://www.thegioididong.com/laptop/msi-modern-15-f1mg-1264vn-core-5-120u',
'CPU: Intel Core 5 120U;RAM: 16 GB;Ổ cứng: 512 GB SSD PCIe M.2 (2280);Card màn hình: Intel Graphics;Kích thước màn hình: 15.6 inch;Độ phân giải: Full HD (1920 x 1080);Tấm nền: IPS;Số luồng: 12;Loại RAM: DDR4 (1 khe 8 GB + 1 khe 8 GB);Hỗ trợ RAM tối đa: 64 GB;Thông tin Pin: 3-cell, 46.8 Wh;Hệ điều hành: Windows 11 Home SL',
'MSI Modern 15 F1MG-1264VN dùng Intel Core 5 120U và RAM 16 GB để xử lý bảng tính, họp trực tuyến và mở nhiều tài liệu cùng lúc. Màn hình 15.6 inch cho phép làm việc ngay cả khi không có màn hình rời.' FROM brands WHERE name='MSI';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 463,'Lenovo IdeaPad Slim 3 15IPH11-83UR00A4VN','AK-463',212,id,25990000,'/catalog/463-1.webp','/catalog/463-2.webp,/catalog/463-3.webp','https://www.thegioididong.com/laptop/lenovo-ideapad-slim-3-15iph11-ultra-5-322-83ur00a4vn',
'SSD: 512 GB;CPU: Intel Core Ultra 5 Panther Lake - 322;RAM: 16 GB;Card màn hình: Card tích hợp - Intel Graphics;Kích thước màn hình: 15.3 inch;Độ phân giải: WUXGA (1920 x 1200);Tấm nền: IPS;Tần số: 60 Hz;Số nhân: 6;Số luồng: 6;Loại RAM: DDR5 (1 khe RAM);Hỗ trợ RAM tối đa: 16 GB;Thông tin Pin: 3-cell Li-ion, 60 Wh;Hệ điều hành: Windows 11 Home SL',
'Lenovo IdeaPad Slim 3 15IPH11-83UR00A4VN dùng Intel Core Ultra 5 Panther Lake - 322 và RAM 16 GB để xử lý bảng tính, họp trực tuyến và mở nhiều tài liệu cùng lúc. Màn hình 15.3 inch cho phép làm việc ngay cả khi không có màn hình rời.' FROM brands WHERE name='Lenovo';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 464,'ASUS Zenbook 14 UX3405CA-ST629W','AK-464',212,id,33810000,'/catalog/464-1.webp','/catalog/464-2.webp,/catalog/464-3.webp','https://www.thegioididong.com/laptop/asus-zenbook-14-ux3405ca-ultra-7-255h-st629w',
'CPU: Intel Core Ultra 7 Arrow Lake - 255H;RAM: 32 GB;Ổ cứng: 512 GB SSD M.2 NVMe PCIe 4.0;Card màn hình: Card tích hợp - Intel Arc Graphics;Kích thước màn hình: 14 inch;Độ phân giải: 3K (2880 x 1800) OLED;Tấm nền: OLED;Tần số: 120 Hz;Số nhân: 16;Số luồng: 16;Loại RAM: LPDDR5X (Onboard);Hỗ trợ RAM tối đa: 32 GB;Thông tin Pin: 4-cell Li-ion, 75 Wh;Hệ điều hành: Windows 11 Home',
'ASUS Zenbook 14 UX3405CA-ST629W dùng Intel Core Ultra 7 Arrow Lake - 255H và RAM 32 GB để xử lý bảng tính, họp trực tuyến và mở nhiều tài liệu cùng lúc. Màn hình 14 inch cho phép làm việc ngay cả khi không có màn hình rời.' FROM brands WHERE name='ASUS';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 465,'ASUS TUF Gaming A15 FA506NCQ-HN005W','AK-465',213,id,26590000,'/catalog/465-1.webp','/catalog/465-2.webp,/catalog/465-3.webp','https://www.thegioididong.com/laptop/asus-tuf-gaming-fa506ncq-r7-170-hn005w',
'SSD: 512 GB;CPU: AMD Ryzen 7 - 170;RAM: 16 GB;Card màn hình: Card rời - NVIDIA GeForce RTX 3050, 4 GB;Kích thước màn hình: 15.6 inch;Độ phân giải: Full HD (1920 x 1080);Tấm nền: IPS;Tần số: 144 Hz;Số nhân: 8;Số luồng: 16;Loại RAM: DDR5 (1 khe 16 GB + 1 khe rời);Hỗ trợ RAM tối đa: 64 GB;Thông tin Pin: 3-cell Li-ion, 48 Wh;Hệ điều hành: Windows 11 Home',
'ASUS TUF Gaming A15 FA506NCQ-HN005W kết hợp AMD Ryzen 7 - 170 và RAM 16 GB cho nhu cầu chơi game lẫn biên tập video. Cấu hình đồ họa của phiên bản này là Card rời - NVIDIA GeForce RTX 3050, 4 GB, đảm nhận việc kết xuất hình ảnh trong game.' FROM brands WHERE name='ASUS';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 466,'HP Gaming VICTUS 15 fa2731TX-B85LNPA','AK-466',213,id,27990000,'/catalog/466-1.webp','/catalog/466-2.webp,/catalog/466-3.webp','https://www.thegioididong.com/laptop/hp-victus-15-fa2731tx-i5-b85lnpa',
'CPU: Intel Core i5 Raptor Lake - 13420H;RAM: 16 GB;Ổ cứng: 512 GB SSD NVMe PCIe (Có thể tháo ra, lắp thanh khác tối đa 2 TB);Card màn hình: Card rời - NVIDIA GeForce RTX 3050, 6 GB;Kích thước màn hình: 15.6 inch;Độ phân giải: Full HD (1920 x 1080);Tấm nền: IPS;Tần số: 144 Hz;Số nhân: 8;Số luồng: 12;Loại RAM: DDR4 (1 khe 16 GB + 1 khe rời);Hỗ trợ RAM tối đa: 32 GB;Thông tin Pin: 3-cell Li-ion, 52.5 Wh;Hệ điều hành: Windows 11 Home SL',
'HP Gaming VICTUS 15 fa2731TX-B85LNPA kết hợp Intel Core i5 Raptor Lake - 13420H và RAM 16 GB cho nhu cầu chơi game lẫn biên tập video. Cấu hình đồ họa của phiên bản này là Card rời - NVIDIA GeForce RTX 3050, 6 GB, đảm nhận việc kết xuất hình ảnh trong game.' FROM brands WHERE name='HP';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 467,'MSI Cyborg 15 Black Edition A13VEO-2608VN','AK-467',213,id,30990000,'/catalog/467-1.webp','/catalog/467-2.webp,/catalog/467-3.webp','https://www.thegioididong.com/laptop/msi-cyborg-15-black-edition-a13veo-i7-13620h-2608vn',
'CPU: Intel Core i7 Raptor Lake - 13620H;RAM: 16 GB;Ổ cứng: 512 GB SSD M.2 NVMe PCIe 4.0;Card màn hình: Card rời - NVIDIA GeForce RTX 4050, 6 GB;Kích thước màn hình: 15.6 inch;Độ phân giải: Full HD (1920 x 1080);Tấm nền: IPS;Tần số: 144 Hz;Số nhân: 10;Số luồng: 16;Loại RAM: DDR4 (1 khe 8 GB + 1 khe 8 GB);Hỗ trợ RAM tối đa: 64 GB;Thông tin Pin: 3 cell, 53.5 Wh;Hệ điều hành: Windows 11 Home SL',
'MSI Cyborg 15 Black Edition A13VEO-2608VN kết hợp Intel Core i7 Raptor Lake - 13620H và RAM 16 GB cho nhu cầu chơi game lẫn biên tập video. Cấu hình đồ họa của phiên bản này là Card rời - NVIDIA GeForce RTX 4050, 6 GB, đảm nhận việc kết xuất hình ảnh trong game.' FROM brands WHERE name='MSI';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 468,'Lenovo Gaming LOQ 15IRX9-83DV003CVN','AK-468',213,id,34990000,'/catalog/468-1.webp','/catalog/468-2.webp,/catalog/468-3.webp','https://www.thegioididong.com/laptop/lenovo-loq-15irx9-i5-83dv003cvn',
'CPU: Intel Core i5 Raptor Lake - 13450HX;RAM: 16 GB;Ổ cứng: 512 GB SSD NVMe PCIe 4.0 (Có thể tháo ra, lắp thanh khác tối đa 1 TB);Card màn hình: Card rời - NVIDIA GeForce RTX 3050, 6 GB;Kích thước màn hình: 15.6 inch;Độ phân giải: Full HD (1920 x 1080);Tần số: 144 Hz;Số nhân: 10;Số luồng: 16;Loại RAM: DDR5 (1 khe 16 GB + 1 khe rời);Hỗ trợ RAM tối đa: 32 GB;Thông tin Pin: 60 Wh;Hệ điều hành: Windows 11 Home SL',
'Lenovo Gaming LOQ 15IRX9-83DV003CVN kết hợp Intel Core i5 Raptor Lake - 13450HX và RAM 16 GB cho nhu cầu chơi game lẫn biên tập video. Cấu hình đồ họa của phiên bản này là Card rời - NVIDIA GeForce RTX 3050, 6 GB, đảm nhận việc kết xuất hình ảnh trong game.' FROM brands WHERE name='Lenovo';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 469,'GIGABYTE Gaming A16 GA6H-GAMING-A16-CMHI2VN893SH','AK-469',213,id,35590000,'/catalog/469-1.webp','/catalog/469-2.webp,/catalog/469-3.webp','https://www.thegioididong.com/laptop/gigabyte-a16-ga6h-i7-gaming-a16-cmhi2vn893sh',
'CPU: Intel Core i7 Raptor Lake - 13620H;RAM: 16 GB;Ổ cứng: 512 GB SSD NVMe PCIe (Có thể tháo ra, lắp thanh khác tối đa 4 TB);Card màn hình: Card rời - NVIDIA GeForce RTX 4050, 6 GB;Kích thước màn hình: 16 inch;Độ phân giải: WUXGA (1920 x 1200);Tấm nền: IPS;Tần số: 165 Hz;Số nhân: 10;Số luồng: 16;Loại RAM: DDR5 (1 khe 16 GB + 1 khe rời);Hỗ trợ RAM tối đa: 64 GB;Thông tin Pin: 76 Wh;Hệ điều hành: Windows 11 Home SL',
'GIGABYTE Gaming A16 GA6H-GAMING-A16-CMHI2VN893SH kết hợp Intel Core i7 Raptor Lake - 13620H và RAM 16 GB cho nhu cầu chơi game lẫn biên tập video. Cấu hình đồ họa của phiên bản này là Card rời - NVIDIA GeForce RTX 4050, 6 GB, đảm nhận việc kết xuất hình ảnh trong game.' FROM brands WHERE name='Gigabyte';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 470,'MSI Gaming Katana 15 HX B14WFK-025VN','AK-470',213,id,42590000,'/catalog/470-1.webp','/catalog/470-2.webp,/catalog/470-3.webp','https://www.thegioididong.com/laptop/msi-katana-15-hx-b14wfk-i7-14650hx-025vn',
'CPU: Intel Core i7 Raptor Lake - 14650HX;RAM: 16 GB;Ổ cứng: 512 GB SSD PCIe M.2 (2280) (Có thể tháo rời, lắp thanh khác tối đa 4 TB (2280));Card màn hình: Card rời - NVIDIA GeForce RTX 5060, 8 GB;Kích thước màn hình: 15.6 inch;Độ phân giải: QHD (2560 x 1440);Tấm nền: IPS;Tần số: 165 Hz;Số nhân: 16;Số luồng: 24;Loại RAM: DDR5 (1 khe 8 GB + 1 khe 8 GB);Hỗ trợ RAM tối đa: 96 GB;Thông tin Pin: 4-cell Li-Po, 75 Wh;Hệ điều hành: Windows 11 Home SL',
'MSI Gaming Katana 15 HX B14WFK-025VN kết hợp Intel Core i7 Raptor Lake - 14650HX và RAM 16 GB cho nhu cầu chơi game lẫn biên tập video. Cấu hình đồ họa của phiên bản này là Card rời - NVIDIA GeForce RTX 5060, 8 GB, đảm nhận việc kết xuất hình ảnh trong game.' FROM brands WHERE name='MSI';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 471,'ASUS ProArt PA247CV','AK-471',214,id,5050000,'/catalog/471-1.webp','/catalog/471-2.webp','https://gearvn.com/products/man-hinh-asus-proart-pa247cv-24-ips-75hz-usbc-chuyen-do-hoa',
'Kích thước màn hình: 24 inch;Tấm nền: IPS;Độ phân giải: Full HD (1920 x 1080);Tần số: 75 Hz;Thời gian phản hồi: 5 ms;Độ sáng: 300 cd/m²;Mục đích: Đồ họa;Tỷ lệ: 16:9',
'ASUS ProArt PA247CV trang bị tấm nền IPS kích thước 24 inch, độ phân giải Full HD (1920 x 1080). Khi xử lý ảnh hoặc dàn trang, bạn có thể đặt thanh công cụ cạnh vùng xem trước để theo dõi thay đổi ngay lúc chỉnh sửa.' FROM brands WHERE name='ASUS';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 472,'ASUS ProArt PA249CGV','AK-472',214,id,5190000,'/catalog/472-1.webp','/catalog/472-2.webp,/catalog/472-3.webp','https://gearvn.com/products/man-hinh-asus-proart-pa249cgv-24-ips-144hz-usbc-chuyen-do-hoa',
'Kích thước màn hình: 24 inch;Tấm nền: IPS;Độ phân giải: 1920 × 1200;Tần số: 144 Hz;Thời gian phản hồi: 5 ms;Độ sáng: 350 cd/m²;Mục đích: Đồ họa;Tỷ lệ: 16:10',
'ASUS ProArt PA249CGV trang bị tấm nền IPS kích thước 24 inch, độ phân giải 1920 × 1200. Khi xử lý ảnh hoặc dàn trang, bạn có thể đặt thanh công cụ cạnh vùng xem trước để theo dõi thay đổi ngay lúc chỉnh sửa.' FROM brands WHERE name='ASUS';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 473,'ASUS ProArt PA279CDV','AK-473',214,id,23990000,'/catalog/473-1.webp','/catalog/473-2.webp,/catalog/473-3.webp','https://gearvn.com/products/man-hinh-asus-proart-pa279cdv-27-qd-oled-4k-120hz-usb-c-hdr10-chuyen-do-hoa',
'Kích thước màn hình: 27 inch;Tấm nền: QD-OLED;Độ phân giải: 4K/UHD (3840 x 2160);Tần số: 120 Hz;Thời gian phản hồi: 0.1 ms;Độ sáng: SDR: 250,HDR: 1000 cd/m²;Mục đích: Đồ họa;Tỷ lệ: 16:9',
'ASUS ProArt PA279CDV trang bị tấm nền QD-OLED kích thước 27 inch, độ phân giải 4K/UHD (3840 x 2160). Khi xử lý ảnh hoặc dàn trang, bạn có thể đặt thanh công cụ cạnh vùng xem trước để theo dõi thay đổi ngay lúc chỉnh sửa.' FROM brands WHERE name='ASUS';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 474,'ViewSonic ColorPro VP2766-4K','AK-474',214,id,8990000,'/catalog/474-1.webp','/catalog/474-2.webp,/catalog/474-3.webp','https://gearvn.com/products/man-hinh-viewsonic-colorpro-vp2766-4k-27-ips-4k-120hz-usbc-chuyen-do-hoa',
'Kích thước màn hình: 27 inch;Tấm nền: IPS;Độ phân giải: 4K/UHD (3840 x 2160);Tần số: 120 Hz;Thời gian phản hồi: 5 ms;Độ sáng: 350 cd/m²;Mục đích: Đồ họa;Tỷ lệ: 16:9',
'ViewSonic ColorPro VP2766-4K trang bị tấm nền IPS kích thước 27 inch, độ phân giải 4K/UHD (3840 x 2160). Khi xử lý ảnh hoặc dàn trang, bạn có thể đặt thanh công cụ cạnh vùng xem trước để theo dõi thay đổi ngay lúc chỉnh sửa.' FROM brands WHERE name='ViewSonic';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 475,'LG 27UP850K-W','AK-475',214,id,8790000,'/catalog/475-1.webp','/catalog/475-2.webp,/catalog/475-3.webp','https://gearvn.com/products/man-hinh-lg-27up850k-w-27-ips-4k-hdr-usbc-chuyen-do-hoa',
'Kích thước màn hình: 27 inch;Tấm nền: IPS;Độ phân giải: 4K/UHD (3840 x 2160);Tần số: 60 Hz;Thời gian phản hồi: GTG 5 ms;Độ sáng: 320 cd/m²;Mục đích: Đồ họa;Tỷ lệ: 16:9',
'LG 27UP850K-W trang bị tấm nền IPS kích thước 27 inch, độ phân giải 4K/UHD (3840 x 2160). Khi xử lý ảnh hoặc dàn trang, bạn có thể đặt thanh công cụ cạnh vùng xem trước để theo dõi thay đổi ngay lúc chỉnh sửa.' FROM brands WHERE name='LG';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 476,'Dell UltraSharp U3225QE','AK-476',214,id,22490000,'/catalog/476-1.webp','/catalog/476-2.webp,/catalog/476-3.webp','https://gearvn.com/products/man-hinh-dell-ultrasharp-u3225qe-32-ips-4k-120hz-usbc-chuyen-do-hoa',
'Kích thước màn hình: 32 inch;Tấm nền: IPS;Độ phân giải: 4K/UHD (3840 x 2160);Tần số: 120 Hz;Thời gian phản hồi: 5 ms;Độ sáng: 600 cd/m²;Mục đích: Đồ họa;Tỷ lệ: 16:9',
'Dell UltraSharp U3225QE trang bị tấm nền IPS kích thước 32 inch, độ phân giải 4K/UHD (3840 x 2160). Khi xử lý ảnh hoặc dàn trang, bạn có thể đặt thanh công cụ cạnh vùng xem trước để theo dõi thay đổi ngay lúc chỉnh sửa.' FROM brands WHERE name='Dell';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 477,'ASUS TUF GAMING VG27AQM5A','AK-477',215,id,5790000,'/catalog/477-1.webp','/catalog/477-2.webp,/catalog/477-3.webp','https://gearvn.com/products/man-hinh-asus-tuf-gaming-vg27aqm5a-27-fast-ips-2k-300hz-chuyen-game',
'Kích thước màn hình: 27 inch;Tấm nền: Fast IPS;Độ phân giải: 2K/QHD (2560 x 1440);Tần số: 300 Hz;Thời gian phản hồi: 1 ms;Độ sáng: 300 cd/m²;Mục đích: Gaming;Tỷ lệ: 16:9',
'ASUS TUF GAMING VG27AQM5A sử dụng tấm nền Fast IPS kích thước 27 inch với độ phân giải 2K/QHD (2560 x 1440). Khi chơi game tốc độ cao, hãy chọn tần số quét tương ứng trong cài đặt hiển thị của máy tính.' FROM brands WHERE name='ASUS';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 478,'ASUS TUF GAMING VG27AQME5F','AK-478',215,id,4890000,'/catalog/478-1.webp','/catalog/478-2.webp,/catalog/478-3.webp','https://gearvn.com/products/man-hinh-asus-tuf-gaming-vg27aqme5f-27-fast-ips-2k-255hz-chuyen-game',
'Kích thước màn hình: 27 inch;Tấm nền: Fast IPS;Độ phân giải: 2K/QHD (2560 x 1440);Tần số: 255 Hz;Thời gian phản hồi: 0.3 ms;Mục đích: Gaming;Tỷ lệ: 16:9',
'ASUS TUF GAMING VG27AQME5F sử dụng tấm nền Fast IPS kích thước 27 inch với độ phân giải 2K/QHD (2560 x 1440). Khi chơi game tốc độ cao, hãy chọn tần số quét tương ứng trong cài đặt hiển thị của máy tính.' FROM brands WHERE name='ASUS';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 479,'ASUS TUF GAMING VG249QE5A-R','AK-479',215,id,2590000,'/catalog/479-1.webp','/catalog/479-2.webp,/catalog/479-3.webp','https://gearvn.com/products/man-hinh-asus-tuf-gaming-vg249qe5a-r-24-ips-146hz-chuyen-game',
'Kích thước màn hình: 24 inch;Tấm nền: IPS;Độ phân giải: Full HD (1920 x 1080);Tần số: 146 Hz;Thời gian phản hồi: 1 ms;Độ sáng: 300 cd/m²;Mục đích: Gaming;Tỷ lệ: 16:9',
'ASUS TUF GAMING VG249QE5A-R sử dụng tấm nền IPS kích thước 24 inch với độ phân giải Full HD (1920 x 1080). Khi chơi game tốc độ cao, hãy chọn tần số quét tương ứng trong cài đặt hiển thị của máy tính.' FROM brands WHERE name='ASUS';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 480,'ASUS TUF GAMING VG259QMR5A','AK-480',215,id,3850000,'/catalog/480-1.webp','/catalog/480-2.webp,/catalog/480-3.webp','https://gearvn.com/products/man-hinh-asus-tuf-gaming-vg259qmr5a-25-fast-ips-310hz-chuyen-game',
'Kích thước màn hình: 25 inch;Tấm nền: Fast IPS;Độ phân giải: Full HD (1920 x 1080);Tần số: 310 Hz;Thời gian phản hồi: 0.3 ms;Độ sáng: 300 cd/m²;Mục đích: Gaming;Tỷ lệ: 16:9',
'ASUS TUF GAMING VG259QMR5A sử dụng tấm nền Fast IPS kích thước 25 inch với độ phân giải Full HD (1920 x 1080). Khi chơi game tốc độ cao, hãy chọn tần số quét tương ứng trong cài đặt hiển thị của máy tính.' FROM brands WHERE name='ASUS';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 481,'ASUS TUF GAMING VG27UQEL5A','AK-481',215,id,7290000,'/catalog/481-1.webp','/catalog/481-2.webp,/catalog/481-3.webp','https://gearvn.com/products/man-hinh-asus-tuf-gaming-vg27uqel5a-27-fast-ips-4k-80hz-fhd-310hz-chuyen-game',
'Kích thước màn hình: 27 inch;Tấm nền: Fast IPS;Độ phân giải: 4K/UHD (3840 x 2160);Tần số: 80 Hz ở 4K, 310 Hz ở Full HD;Thời gian phản hồi: 1 ms;Độ sáng: 400 cd/m²;Mục đích: Gaming;Tỷ lệ: 16:9',
'ASUS TUF GAMING VG27UQEL5A sử dụng tấm nền Fast IPS kích thước 27 inch với độ phân giải 4K/UHD (3840 x 2160). Khi chơi game tốc độ cao, hãy chọn tần số quét tương ứng trong cài đặt hiển thị của máy tính.' FROM brands WHERE name='ASUS';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 482,'MSI MAG 272QP QD-OLED X24','AK-482',215,id,12790000,'/catalog/482-1.webp','/catalog/482-2.webp,/catalog/482-3.webp','https://gearvn.com/products/man-hinh-msi-mag-272qp-qd-oled-x24-27-qd-oled-2k-240hz',
'Kích thước màn hình: 27 inch;Tấm nền: QD-OLED;Độ phân giải: 2K/QHD (2560 x 1440);Tần số: 240 Hz;Thời gian phản hồi: 0.03 ms;Độ sáng: SDR: 200, HDR: 400 cd/m²;Mục đích: Gaming;Tỷ lệ: 16:9',
'MSI MAG 272QP QD-OLED X24 sử dụng tấm nền QD-OLED kích thước 27 inch với độ phân giải 2K/QHD (2560 x 1440). Khi chơi game tốc độ cao, hãy chọn tần số quét tương ứng trong cài đặt hiển thị của máy tính.' FROM brands WHERE name='MSI';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 483,'Apple AirPods Pro 3 Trắng MFHP4','AK-483',216,id,5490000,'/catalog/483-1.webp','/catalog/483-2.webp,/catalog/483-3.webp','https://www.thegioididong.com/tai-nghe/tai-nghe-bluetooth-apple-airpods-pro-3-trang-mfhp4',
'Thiết kế: Nhét tai;Kết nối: Bluetooth 5.3;Thời gian sử dụng: Khoảng 8 giờ (khi bật ANC);Thời gian sử dụng hộp sạc: 32 giờ;Cổng sạc: Sạc MagSafe, Type-C;Điều khiển: Cảm ứng chạm;Tương thích: iOS (iPhone), iPadOS (iPad), tvOS, visionOS, watchOS;Kết nối cùng lúc: 1 thiết bị;Kích thước, khối lượng: Dài 03.09 cm - Rộng 1.92 cm - Cao 2.7 cm - Nặng 5.55g',
'Apple AirPods Pro 3 Trắng MFHP4 có thiết kế nhét tai với kết nối Bluetooth 5.3. Chế độ chống ồn chủ động giúp tập trung vào giọng nói khi nghe podcast giữa nơi đông người.' FROM brands WHERE name='Apple';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 484,'ASUS ROG PELTA','AK-484',216,id,2990000,'/catalog/484-1.webp','/catalog/484-2.webp,/catalog/484-3.webp','https://www.thegioididong.com/tai-nghe/tai-nghe-bluetooth-chup-tai-gaming-asus-rog-pelta',
'Thiết kế: Chụp tai;Kết nối: 2.4 GHz;Thời gian sử dụng: Tối đa 70 giờ;Cổng sạc: Type-C;Jack cắm: Type C;Điều khiển: Bánh xe lăn, Phím nhấn;Phím điều khiển: Bật/Tắt Mic, Chuyển bài hát, Chỉnh đèn, Kết nối Bluetooth, Nhận/Ngắt cuộc gọi, Từ chối cuộc gọi;Tương thích: Android, iOS, Windows, MacOS, Nintendo Switch, PC, PlayStation 4, PlayStation 5;Kết nối cùng lúc: 2 thiết bị;Công nghệ âm thanh: Driver 50 mm, Âm thanh nổi;Kích thước, khối lượng: Dài 16.94 cm - Rộng 9.3 cm - Cao 22.32 cm - Nặng 309g;Sản xuất tại: Trung Quốc',
'ASUS ROG PELTA có thiết kế chụp tai với kết nối 2.4 GHz. Đầu thu không dây giúp bàn chơi game gọn hơn và để tay di chuyển tự do khi dùng chuột.' FROM brands WHERE name='ASUS';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 485,'ASUS ROG Cetra II Core','AK-485',216,id,790000,'/catalog/485-1.webp','/catalog/485-2.webp,/catalog/485-3.webp','https://www.thegioididong.com/tai-nghe/ep-gaming-asus-rog-cetra-ii-core-den',
'Thiết kế: Nhét tai;Jack cắm: 3.5 mm;Chiều dài dây: 130 cm;Điều khiển: Phím nhấn;Phím điều khiển: Phát/dừng chơi nhạc, Tăng/giảm âm lượng;Kết nối cùng lúc: 1 thiết bị;Công nghệ âm thanh: ASUS Essence;Kích thước, khối lượng: Nặng 18g;Sản xuất tại: Trung Quốc',
'ASUS ROG Cetra II Core có thiết kế nhét tai với kết nối 3.5 mm. Đầu cắm âm thanh tiêu chuẩn phù hợp với người cần nghe ngay mà không phải sạc pin tai nghe.' FROM brands WHERE name='ASUS';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 486,'Sony WH-CH530','AK-486',216,id,1090000,'/catalog/486-1.webp','/catalog/486-2.webp,/catalog/486-3.webp','https://www.thegioididong.com/tai-nghe/tai-nghe-bluetooth-chup-tai-sony-wh-ch530',
'Thiết kế: Chụp tai;Kết nối: Bluetooth 5.2;Thời gian sử dụng: Tối đa 50 giờ nghe nhạc;Kết nối cùng lúc: 2 thiết bị;Công nghệ âm thanh: DSEE, 360 Reality Audio;Kích thước, khối lượng: Dài 17.5 cm - Rộng 4.5 cm - Cao 20 cm - Nặng 147g;Sản xuất tại: Việt Nam;Ứng dụng kết nối: Sound connect',
'Sony WH-CH530 có thiết kế chụp tai với kết nối Bluetooth 5.2. Thời lượng nghe nhạc tối đa 50 giờ phù hợp với người thường xuyên di chuyển giữa nhà và văn phòng.' FROM brands WHERE name='Sony';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 487,'ASUS TUF H3','AK-487',216,id,972000,'/catalog/487-1.webp','/catalog/487-2.webp,/catalog/487-3.webp','https://www.thegioididong.com/tai-nghe/tai-nghe-chup-tai-gaming-asus-tuf-h3-den-do',
'Thiết kế: Chụp tai;Jack cắm: 3.5 mm;Chiều dài dây: 1.3 m;Điều khiển: Bánh xe lăn;Phím điều khiển: Tăng/giảm âm lượng;Tương thích: Android, MacOS, Máy chơi game Nintendo Switch, PS4, Windows, Xbox 1;Kết nối cùng lúc: 1 thiết bị;Công nghệ âm thanh: Driver 50 mm, Âm thanh vòm 7.1;Kích thước, khối lượng: Dài 10 cm - Rộng 8 cm - Cao 4 cm - Nặng 294g;Sản xuất tại: Trung Quốc',
'ASUS TUF H3 có thiết kế chụp tai với kết nối 3.5 mm. Kết nối analog phù hợp cho các buổi chơi game dài mà không phải theo dõi dung lượng pin.' FROM brands WHERE name='ASUS';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 488,'ASUS TUF H1 Gen II','AK-488',216,id,990000,'/catalog/488-1.webp','/catalog/488-2.webp,/catalog/488-3.webp','https://www.thegioididong.com/tai-nghe/tai-nghe-chup-tai-gaming-asus-tuf-h1-gen-ii',
'Thiết kế: Chụp tai;Jack cắm: USB-A;Chiều dài dây: 2 m;Điều khiển: Phím nhấn;Phím điều khiển: Bật/Tắt Mic, Chuyển chế độ, Chỉnh đèn, Tăng/giảm âm lượng;Tương thích: PC, PlayStation 4, PlayStation 5;Kết nối cùng lúc: 1 thiết bị;Công nghệ âm thanh: Driver 40 mm, Âm thanh vòm 7.1;Kích thước, khối lượng: Nặng 297g;Sản xuất tại: Trung Quốc',
'ASUS TUF H1 Gen II có thiết kế chụp tai với kết nối USB-A. Cáp dài 2 m giúp bạn dễ nối tai nghe với thùng máy đặt bên dưới bàn làm việc.' FROM brands WHERE name='ASUS';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 489,'Marshall Party Bromley 750','AK-489',217,id,29610000,'/catalog/489-1.webp','/catalog/489-2.webp,/catalog/489-3.webp','https://www.thegioididong.com/loa-laptop/loa-bluetooth-marshall-party-bromley-750',
'Kết nối: Bluetooth;Công suất: 500W;Thời gian sử dụng: Hơn 40 tiếng (Tùy âm lượng);Thời gian sạc: Sạc khoảng 3.5 tiếng;Nguồn: AC;Kết nối không dây: Auracast, Bluetooth 5.3 LE;Kích thước: Cao 65.2 cm - Ngang 41.3 cm - Sâu 35.5 cm - Nặng 23.9 kg;Chất liệu: Bọc da, Kim Loại, Nhựa;Sản xuất tại: Trung Quốc',
'Marshall Party Bromley 750 phát nhạc từ điện thoại qua Bluetooth với công suất 500W. Thời lượng phát tham khảo là hơn 40 tiếng (tùy âm lượng). Mức âm lượng và chế độ phát thực tế sẽ ảnh hưởng đến thời gian giữa hai lần sạc.' FROM brands WHERE name='Marshall';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 490,'Marshall Middleton II','AK-490',217,id,8090000,'/catalog/490-1.webp','/catalog/490-2.webp,/catalog/490-3.webp','https://www.thegioididong.com/loa-laptop/loa-bluetooth-marshall-middleton-ii',
'Kết nối: Bluetooth;Công suất: 80 W;Thời gian sử dụng: Dùng khoảng 30 tiếng;Thời gian sạc: Sạc khoảng 3 tiếng;Nguồn: Pin;Kết nối không dây: Bluetooth 5.3;Kích thước: Cao 9.8 cm - Ngang 23 cm - Sâu 11 cm - Nặng 1.8 kg;Chất liệu: Kim loại, Nhựa tái chế;Sản xuất tại: Trung Quốc',
'Marshall Middleton II phát nhạc từ điện thoại qua Bluetooth với công suất 80 W. Thời lượng phát tham khảo là dùng khoảng 30 tiếng. Mức âm lượng và chế độ phát thực tế sẽ ảnh hưởng đến thời gian giữa hai lần sạc.' FROM brands WHERE name='Marshall';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 491,'JBL Charge 6','AK-491',217,id,4790000,'/catalog/491-1.webp','/catalog/491-2.webp,/catalog/491-3.webp','https://www.thegioididong.com/loa-laptop/loa-bluetooth-jbl-charge-6',
'Kết nối: Bluetooth;Công suất: 45 W;Thời gian sử dụng: Dùng khoảng 28 tiếng;Thời gian sạc: Sạc khoảng 3 tiếng;Nguồn: Pin;Công suất liên tục: 40W;Kết nối không dây: Bluetooth 5.4;Kích thước: Cao 9.4 cm - Ngang 22 cm - Sâu 9.85 cm - Nặng 0.99 kg;Chất liệu: Lưới vải, Nhựa tái chế;Sản xuất tại: Trung Quốc',
'JBL Charge 6 phát nhạc từ điện thoại qua Bluetooth với công suất 45 W. Thời lượng phát tham khảo là dùng khoảng 28 tiếng. Mức âm lượng và chế độ phát thực tế sẽ ảnh hưởng đến thời gian giữa hai lần sạc.' FROM brands WHERE name='JBL';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 492,'JBL Partybox 720','AK-492',217,id,29900000,'/catalog/492-1.webp','/catalog/492-2.webp,/catalog/492-3.webp','https://www.thegioididong.com/loa-laptop/loa-bluetooth-jbl-partybox-720',
'Kết nối: Bluetooth;Công suất: 800 W;Thời gian sử dụng: Dùng khoảng 15 tiếng;Thời gian sạc: Sạc khoảng 3 tiếng;Nguồn: AC 100 - 240V ~ 50/60 Hz, Pin;Công suất liên tục: 800W;Kết nối không dây: Bluetooth 5.4;Kích thước: Cao 40.6 cm - Ngang 41.6 cm - Sâu 94.2 cm - Nặng 34.9 kg;Chất liệu: Lưới kim loại sơn tĩnh điện, Nhựa;Sản xuất tại: Trung Quốc',
'JBL Partybox 720 phát nhạc từ điện thoại qua Bluetooth với công suất 800 W. Thời lượng phát tham khảo là dùng khoảng 15 tiếng. Mức âm lượng và chế độ phát thực tế sẽ ảnh hưởng đến thời gian giữa hai lần sạc.' FROM brands WHERE name='JBL';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 493,'Soundcore Boom Go 3i','AK-493',217,id,1040000,'/catalog/493-1.webp','/catalog/493-2.webp,/catalog/493-3.webp','https://www.thegioididong.com/loa-laptop/loa-bluetooth-anker-soundcore-boom-go-3i',
'Kết nối: Bluetooth;Công suất: 15W;Thời gian sử dụng: Dùng khoảng 6 - 40 tiếng (tùy âm lượng/đèn/chế độ);Thời gian sạc: Sạc khoảng 4 tiếng;Nguồn: AC 110 – 240V ~ 50/60Hz;Kết nối không dây: Bluetooth 6.0;Kích thước: Cao 10.6 cm - Ngang 10.2 cm - Sâu 4.5 cm - Nặng 0.38 kg;Chất liệu: Nhựa;Sản xuất tại: Trung Quốc',
'Soundcore Boom Go 3i phát nhạc từ điện thoại qua Bluetooth với công suất 15W. Thời lượng phát tham khảo là dùng khoảng 6 - 40 tiếng (tùy âm lượng/đèn/chế độ). Mức âm lượng và chế độ phát thực tế sẽ ảnh hưởng đến thời gian giữa hai lần sạc.' FROM brands WHERE name='Soundcore';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 494,'Havit SQ146BT 1 Mic','AK-494',217,id,2090000,'/catalog/494-1.webp','/catalog/494-2.webp,/catalog/494-3.webp','https://www.thegioididong.com/loa-laptop/loa-bluetooth-havit-sq146bt',
'Kết nối: Bluetooth;Công suất: 60 W;Thời gian sử dụng: Dùng khoảng 10.5h (với 50% âm lượng);Thời gian sạc: Sạc khoảng 2.2 tiếng;Nguồn: Pin;Kết nối không dây: Bluetooth 5.3;Kích thước: Cao 30 cm - Ngang 25.5 cm - Sâu 24.5 cm - Nặng 3.1 kg;Chất liệu: ABS, Lưới sắt;Sản xuất tại: Trung Quốc',
'Havit SQ146BT 1 Mic phát nhạc từ điện thoại qua Bluetooth với công suất 60 W. Thời lượng phát tham khảo là dùng khoảng 10.5h (với 50% âm lượng). Mức âm lượng và chế độ phát thực tế sẽ ảnh hưởng đến thời gian giữa hai lần sạc.' FROM brands WHERE name='Havit';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 495,'Logitech Signature M650','AK-495',218,id,645000,'/catalog/495-1.webp','/catalog/495-2.webp,/catalog/495-3.webp','https://www.thegioididong.com/chuot-may-tinh/chuot-khong-day-logitech-silent-signature-m650-size-m',
'Cảm biến: High Precision Optical;Độ nhạy: 4000 DPI;Kết nối: Bluetooth, Đầu thu USB Receiver;Số nút bấm: 4;Khối lượng: 101.4 g;Ứng dụng điều khiển: Logitech Options+;Loại pin: 1 viên pin AA;Tương thích: Windows',
'Logitech Signature M650 hỗ trợ kết nối Bluetooth, Đầu thu USB Receiver và độ nhạy 4000 DPI. Khi làm việc với nhiều cửa sổ, bạn có thể chỉnh tốc độ con trỏ để giảm quãng đường di chuột trên bàn.' FROM brands WHERE name='Logitech';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 496,'Rapoo M590','AK-496',218,id,470000,'/catalog/496-1.webp','/catalog/496-2.webp,/catalog/496-3.webp','https://www.thegioididong.com/chuot-may-tinh/chuot-bluetooth-silent-rapoo-m590',
'Cảm biến: Quang học;Độ nhạy: 4800 DPI;Kết nối: Bluetooth, Đầu thu USB Receiver;Số nút bấm: 3;Khối lượng: 195 g;Switch: Switch (Silent/Low-Noise);Loại pin: 1 viên pin AA;Tương thích: ChromeOS, Windows, iOS, iPadOS, MacOS',
'Rapoo M590 hỗ trợ kết nối Bluetooth, Đầu thu USB Receiver và độ nhạy 4800 DPI. Khi làm việc với nhiều cửa sổ, bạn có thể chỉnh tốc độ con trỏ để giảm quãng đường di chuột trên bàn.' FROM brands WHERE name='Rapoo';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 497,'Philips SPK7438','AK-497',218,id,180000,'/catalog/497-1.webp','/catalog/497-2.webp,/catalog/497-3.webp','https://www.thegioididong.com/chuot-may-tinh/chuot-bluetooth-philips-spk7438',
'Độ nhạy: 1600 DPI;Kết nối: Bluetooth, Đầu thu USB Receiver;Khối lượng: 55 ± 5g;Loại pin: 1 viên pin AA;Tương thích: Android, Linux, Windows;Loại chuột: Bluetooth, Không dây;Độ dài dây/Khoảng cách kết nối: 10 - 15 m;Sản xuất tại: Trung Quốc',
'Philips SPK7438 hỗ trợ kết nối Bluetooth, Đầu thu USB Receiver và độ nhạy 1600 DPI. Khi làm việc với nhiều cửa sổ, bạn có thể chỉnh tốc độ con trỏ để giảm quãng đường di chuột trên bàn.' FROM brands WHERE name='Philips';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 498,'Logitech MX Anywhere 3s','AK-498',218,id,1550000,'/catalog/498-1.webp','/catalog/498-2.webp,/catalog/498-3.webp','https://www.thegioididong.com/chuot-may-tinh/chuot-bluetooth-silent-logitech-mx-anywhere-3s',
'Cảm biến: Darkfield (di chuyển trên mọi bề mặt);Độ nhạy: 8000 DPI;Kết nối: Bluetooth LE, Logi Bolt;Số nút bấm: 6;Khối lượng: 99 g;Ứng dụng điều khiển: Logitech Options+;Loại pin: Pin sạc;Tương thích: Android, ChromeOS, Linux, Windows, iPadOS',
'Logitech MX Anywhere 3s hỗ trợ kết nối Bluetooth LE, Logi Bolt và độ nhạy 8000 DPI. Khi làm việc với nhiều cửa sổ, bạn có thể chỉnh tốc độ con trỏ để giảm quãng đường di chuột trên bàn.' FROM brands WHERE name='Logitech';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 499,'Logitech M240','AK-499',218,id,320000,'/catalog/499-1.webp','/catalog/499-2.webp,/catalog/499-3.webp','https://www.thegioididong.com/chuot-may-tinh/chuot-bluetooth-silent-logitech-m240',
'Cảm biến: Advanced Optical;Độ nhạy: 4000 DPI;Kết nối: Bluetooth;Số nút bấm: 3;Khối lượng: 73.8 g (bao gồm hộp);Ứng dụng điều khiển: Logi Options+;Loại pin: 1 viên pin AA;Tương thích: Windows',
'Logitech M240 hỗ trợ kết nối Bluetooth và độ nhạy 4000 DPI. Khi làm việc với nhiều cửa sổ, bạn có thể chỉnh tốc độ con trỏ để giảm quãng đường di chuột trên bàn.' FROM brands WHERE name='Logitech';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 500,'Rapoo B2W','AK-500',218,id,180000,'/catalog/500-1.webp','/catalog/500-2.webp,/catalog/500-3.webp','https://www.thegioididong.com/chuot-may-tinh/chuot-bluetooth-silent-rapoo-b2w',
'Độ nhạy: 1200 - 2400 DPI;Kết nối: Bluetooth, Đầu thu USB Receiver;Số nút bấm: 5;Khối lượng: 60 g;Loại pin: 1 viên pin AA;Tương thích: Windows 7/8/10/11, macOS 10.4 trở lên;Loại chuột: Bluetooth, Không dây;Độ dài dây/Khoảng cách kết nối: 10 m',
'Rapoo B2W hỗ trợ kết nối Bluetooth, Đầu thu USB Receiver và độ nhạy 1200 - 2400 DPI. Khi làm việc với nhiều cửa sổ, bạn có thể chỉnh tốc độ con trỏ để giảm quãng đường di chuột trên bàn.' FROM brands WHERE name='Rapoo';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 501,'ASUS ROG Azoth X M704 Storm','AK-501',219,id,6490000,'/catalog/501-1.webp','/catalog/501-2.webp,/catalog/501-3.webp','https://www.thegioididong.com/ban-phim/ban-phim-co-bluetooth-asus-rog-azoth-x-m704-storm',
'Kiểu bàn phím: Cỡ 75%;Kết nối: Bluetooth 5.1, USB 2.0 (Type - C sang Type - A), USB Receiver (đầu thu USB);Số phím: 82;Loại switch: Storm Switch;Chất liệu keycaps: PBT;Tương thích: Windows 11, macOS 10.11 trở lên;Đèn LED: RGB;Cổng sạc: USB Type-C;Pin: Li-ion;Phần mềm hỗ trợ: Armoury Crate;Kích thước Khối lượng: Dài 32 cm - Rộng 13.62 cm - Cao 4 cm - Nặng 1.6 kg;Sản xuất tại: Trung Quốc',
'ASUS ROG Azoth X M704 Storm có 82 phím và hỗ trợ kết nối Bluetooth 5.1, USB 2.0 (Type - C sang Type - A), USB Receiver (đầu thu USB). Hãy cân đối khoảng trống cho chuột với nhu cầu sử dụng cụm phím số khi bố trí góc làm việc.' FROM brands WHERE name='ASUS';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 502,'Logitech Signature Slim Solar K980','AK-502',219,id,2390000,'/catalog/502-1.webp','/catalog/502-2.webp,/catalog/502-3.webp','https://www.thegioididong.com/ban-phim/ban-phim-bluetooth-logitech-slim-solar-k980',
'Kiểu bàn phím: Full size;Kết nối: Bluetooth;Số phím: 108;Chất liệu keycaps: 70% nhựa tái chế;Tương thích: Windows, iOS;Cổng sạc: Năng lượng mặt trời;Phần mềm hỗ trợ: Logi Options +;Kích thước Khối lượng: Dài 43 cm - Rộng 14.29 cm - Cao 02.02 cm - Nặng 700 g;Sản xuất tại: Trung Quốc',
'Logitech Signature Slim Solar K980 có 108 phím và hỗ trợ kết nối Bluetooth. Hãy cân đối khoảng trống cho chuột với nhu cầu sử dụng cụm phím số khi bố trí góc làm việc.' FROM brands WHERE name='Logitech';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 503,'ASUS TUF Gaming K3 Gen II','AK-503',219,id,1260000,'/catalog/503-1.webp','/catalog/503-2.webp,/catalog/503-3.webp','https://www.thegioididong.com/ban-phim/ban-phim-co-co-day-gaming-asus-ra07-tuf-k3-gen-ii',
'Kết nối: Dây cắm USB;Số phím: 97;Loại switch: Red Switch;Chất liệu keycaps: ABS;Tương thích: Chrome OS, Windows;Đèn LED: RGB;Kích thước Khối lượng: Dài 38 cm - Rộng 15.3 cm - Cao 3.8 cm - Nặng 1008g;Sản xuất tại: Trung Quốc',
'ASUS TUF Gaming K3 Gen II có 97 phím và hỗ trợ kết nối Dây cắm USB. Hãy cân đối khoảng trống cho chuột với nhu cầu sử dụng cụm phím số khi bố trí góc làm việc.' FROM brands WHERE name='ASUS';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 504,'ASUS TUF Gaming K1','AK-504',219,id,850000,'/catalog/504-1.webp','/catalog/504-2.webp,/catalog/504-3.webp','https://www.thegioididong.com/ban-phim/co-day-gaming-asus-tuf-k1',
'Kiểu bàn phím: Full size;Kết nối: Dây cắm USB;Số phím: 104;Tương thích: Windows;Đèn LED: RGB;Phần mềm hỗ trợ: Armoury Crate;Kích thước Khối lượng: Không - Không - Không - Nặng 810 g (bàn phím);Sản xuất tại: Trung Quốc',
'ASUS TUF Gaming K1 có 104 phím và hỗ trợ kết nối Dây cắm USB. Hãy cân đối khoảng trống cho chuột với nhu cầu sử dụng cụm phím số khi bố trí góc làm việc.' FROM brands WHERE name='ASUS';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 505,'Akko FUN60 Pro SP','AK-505',219,id,650000,'/catalog/505-1.webp','/catalog/505-2.webp,/catalog/505-3.webp','https://www.thegioididong.com/ban-phim/ban-phim-co-co-day-akko-fun60-pro-sp-white',
'Kiểu bàn phím: Cỡ 60%;Kết nối: Kết nối có dây qua cổng Type-C;Số phím: 61;Loại switch: Glare Magnetic;Chất liệu keycaps: PBT;Tương thích: Linux, Windows;Đèn LED: RGB;Phần mềm hỗ trợ: MonsGeek Driver;Kích thước Khối lượng: Dài 29 cm - Rộng 10.2 cm - Cao 5.2 cm - Nặng 850 g;Sản xuất tại: Trung Quốc',
'Akko FUN60 Pro SP có 61 phím và hỗ trợ kết nối Kết nối có dây qua cổng Type-C. Hãy cân đối khoảng trống cho chuột với nhu cầu sử dụng cụm phím số khi bố trí góc làm việc.' FROM brands WHERE name='Akko';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 506,'Razer BlackWidow V4 TKL HyperSpeed','AK-506',219,id,3740000,'/catalog/506-1.webp','/catalog/506-2.webp,/catalog/506-3.webp','https://www.thegioididong.com/ban-phim/ban-phim-razer-blackwidow-v4-tenkeyless-hyperspeed-orange-tactile-switch',
'Kiểu bàn phím: Tenkeyless (Rút gọn);Kết nối: Bluetooth, Kết nối có dây qua cổng Type-C, USB Receiver (đầu thu USB);Số phím: 87;Loại switch: Razer Mechanical Switches Gen-3 (Tactile);Chất liệu keycaps: ABS Doubleshot;Tương thích: Linux, Windows;Đèn LED: Razer Chroma RGB;Cổng sạc: USB Type-C;Phần mềm hỗ trợ: Razer Synapse;Kích thước Khối lượng: Dài 36 cm - Rộng 15.36 cm - Cao 4.35 cm - Nặng 974.3 g;Sản xuất tại: Trung Quốc',
'Razer BlackWidow V4 TKL HyperSpeed có 87 phím và hỗ trợ kết nối Bluetooth, Kết nối có dây qua cổng Type-C, USB Receiver (đầu thu USB). Hãy cân đối khoảng trống cho chuột với nhu cầu sử dụng cụm phím số khi bố trí góc làm việc.' FROM brands WHERE name='Razer';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 507,'Anker MagGo 2 Pro A110R 10000mAh 45W','AK-507',220,id,2650000,'/catalog/507-1.webp','/catalog/507-2.webp,/catalog/507-3.webp','https://www.thegioididong.com/sac-dtdd/anker-maggo-2-pro-45w-a110r',
'Công suất: 45W;Cổng: USB-C;Dung lượng pin: 10000 mAh;Thời gian sạc đầy pin: 3 - 4 giờ (dùng Adapter PD 30W);Nguồn ra: Sạc không dây: 25W Max, Type C: 5V - 3A, 9V - 3A, 15V - 3A, 20V - 2.25A (Max 45W);Nguồn vào: Type C: 5V - 3A, 9V - 3A, 12V - 3A, 15V - 3A, 20V - 2.25A (Max 45W);Kích thước: Dài 10.4 cm x Rộng 7.1 cm x Cao 1.8 cm;Khối lượng: 220g',
'Anker MagGo 2 Pro A110R 10000mAh 45W mang theo nguồn điện dự phòng 10000 mAh cho những ngày di chuyển dài. Cổng USB-C hỗ trợ sạc với công suất công bố 45W. Công suất thực tế còn phụ thuộc vào dây cáp và thiết bị nhận.' FROM brands WHERE name='Anker';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 508,'Ugreen PB610 10000mAh 45W','AK-508',220,id,1290000,'/catalog/508-1.webp','/catalog/508-2.webp,/catalog/508-3.webp','https://www.thegioididong.com/sac-dtdd/pin-sac-du-phong-10000mah-type-c-pd-qc-3-0-45w-ugreen-pb610-kem-cap-type-c',
'Công suất: 45W;Cổng: USB-C;Dung lượng pin: 10000 mAh;Hiệu suất sạc: 60%;Lõi pin: Li-Ion;Công nghệ/Tiện ích: Chứng nhận CE, Màn hình TFT hiển thị, Power Delivery, Quick Charge 3.0;Thời gian sạc đầy pin: Khoảng 3 - 4 giờ;Nguồn vào: Type C: 5V - 3A, 12V - 2.91A, 15V - 2.33A (Max 35W)',
'Ugreen PB610 10000mAh 45W mang theo nguồn điện dự phòng 10000 mAh cho những ngày di chuyển dài. Cổng USB-C hỗ trợ sạc với công suất công bố 45W. Công suất thực tế còn phụ thuộc vào dây cáp và thiết bị nhận.' FROM brands WHERE name='Ugreen';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 509,'Xmobile TFT PY015 10000mAh 20W','AK-509',220,id,790000,'/catalog/509-1.webp','/catalog/509-2.webp,/catalog/509-3.webp','https://www.thegioididong.com/sac-dtdd/sac-du-phong-polymer-10000mah-magnetic-type-c-pd-20w-xmobile-tft-py015',
'Công suất: 20W;Cổng: USB-C;Dung lượng pin: 10000 mAh;Hiệu suất sạc: 65 - 70%;Lõi pin: Li-Polymer;Công nghệ/Tiện ích: Power Delivery;Thời gian sạc đầy pin: Sạc khoảng 3 - 4 tiếng;Nguồn ra: Type-C output: 5V⎓3A 9V⎓2.22A 12V⎓1.67A (PD20W), Wireless charging output: 5W/7.5W/10W/15W',
'Xmobile TFT PY015 10000mAh 20W mang theo nguồn điện dự phòng 10000 mAh cho những ngày di chuyển dài. Cổng USB-C hỗ trợ sạc với công suất công bố 20W. Công suất thực tế còn phụ thuộc vào dây cáp và thiết bị nhận.' FROM brands WHERE name='Xmobile';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 510,'Baseus Qpow 3 Ultra 20000mAh 45W','AK-510',220,id,890000,'/catalog/510-1.webp','/catalog/510-2.webp,/catalog/510-3.webp','https://www.thegioididong.com/sac-dtdd/baseus-qpow-3-ultra-45w-ppfls-2045-kem-cap-lightning-va-type-c',
'Công suất: 45W;Cổng: USB-C;Dung lượng pin: 20000 mAh;Hiệu suất sạc: 60%;Lõi pin: Li-Ion;Thời gian sạc đầy pin: 5 giờ (dùng Adapter 3A);Kích thước: Dày 3 cm - Rộng 6.8 cm - Dài 12.2 cm;Khối lượng: 350g',
'Baseus Qpow 3 Ultra 20000mAh 45W mang theo nguồn điện dự phòng 20000 mAh cho những ngày di chuyển dài. Cổng USB-C hỗ trợ sạc với công suất công bố 45W. Công suất thực tế còn phụ thuộc vào dây cáp và thiết bị nhận.' FROM brands WHERE name='Baseus';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 511,'Ugreen PB727 10000mAh 55W','AK-511',220,id,790000,'/catalog/511-1.webp','/catalog/511-2.webp,/catalog/511-3.webp','https://www.thegioididong.com/sac-dtdd/pin-sac-du-phong-10000mah-type-c-pd-qc-3-0-55w-ugreen-pb727-kem-cap-type-c',
'Công suất: 55W;Cổng: USB-C;Dung lượng pin: 10000 mAh;Hiệu suất sạc: 56%;Lõi pin: Li-Ion;Thời gian sạc đầy pin: Khoảng 2 giờ (dùng Adapter 45W);Nguồn vào: Type C: 5V - 3A, 9V - 3A, 12V - 2.92A, 15V - 2.33A (Max 35W);Kích thước: Dày 3.35 cm - Rộng 5.05 cm - Dài 9.03 cm',
'Ugreen PB727 10000mAh 55W mang theo nguồn điện dự phòng 10000 mAh cho những ngày di chuyển dài. Cổng USB-C hỗ trợ sạc với công suất công bố 55W. Công suất thực tế còn phụ thuộc vào dây cáp và thiết bị nhận.' FROM brands WHERE name='Ugreen';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 512,'Anker Zolo A1695 25000mAh 165W','AK-512',220,id,1750000,'/catalog/512-1.webp','/catalog/512-2.webp,/catalog/512-3.webp','https://www.thegioididong.com/sac-dtdd/pin-sac-du-phong-25000mah-type-c-pd-qc-3-0-165w-anker-zolo-a1695-kem-cap',
'Công suất: 165W;Cổng: USB-C;Dung lượng pin: 25000 mAh;Hiệu suất sạc: 60%;Lõi pin: Li-Ion;Thời gian sạc đầy pin: 3 giờ (dùng Adapter 65W);Nguồn vào: Type C: 5V - 3A, 9V - 2.22A, 12V - 1.5A, 15V - 3A, 20V - 5A (Max 100W);Kích thước: Dày 4.9 cm - Rộng 5.4 cm - Dài 15.7 cm',
'Anker Zolo A1695 25000mAh 165W mang theo nguồn điện dự phòng 25000 mAh cho những ngày di chuyển dài. Cổng USB-C hỗ trợ sạc với công suất công bố 165W. Công suất thực tế còn phụ thuộc vào dây cáp và thiết bị nhận.' FROM brands WHERE name='Anker';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 513,'Canon PowerShot SX740 HS','AK-513',221,id,13490000,'/catalog/513-1.webp','/catalog/513-2.webp,/catalog/513-3.webp','https://vjshop.vn/may-anh-compact/canon-powershot-sx740-hs',
'Cảm biến: CMOS 1/2,3 inch;Độ phân giải: 20,3 MP;Tiêu cự tương đương: 24–960 mm;Khẩu độ: f/3.3–6.9;Video: 4K;Loại ống kính: Zoom quang 40×;Dòng máy: PowerShot',
'Canon PowerShot SX740 HS kết hợp cảm biến CMOS 1/2,3 inch với độ phân giải 20,3 MP. Tiêu cự tương đương 24–960 mm là cơ sở để bạn ước lượng góc nhìn khi chụp đường phố, chân dung hoặc phong cảnh.' FROM brands WHERE name='Canon';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 514,'OM System Tough TG-7','AK-514',221,id,12990000,'/catalog/514-1.webp','/catalog/514-2.webp,/catalog/514-3.webp','https://vjshop.vn/may-anh-compact/om-system-tough-tg-7',
'Cảm biến: CMOS 1/2,3 inch;Độ phân giải: 12 MP;Tiêu cự tương đương: 25–100 mm;Khẩu độ: f/2–4.9;Video: 4K;Loại ống kính: Zoom quang 4×;Dòng máy: Tough',
'OM System Tough TG-7 kết hợp cảm biến CMOS 1/2,3 inch với độ phân giải 12 MP. Tiêu cự tương đương 25–100 mm là cơ sở để bạn ước lượng góc nhìn khi chụp đường phố, chân dung hoặc phong cảnh.' FROM brands WHERE name='OM System';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 515,'Ricoh GR IV','AK-515',221,id,38990000,'/catalog/515-1.webp','/catalog/515-2.webp,/catalog/515-3.webp','https://vjshop.vn/may-anh-compact/ricoh-gr-iv',
'Cảm biến: CMOS APS-C;Độ phân giải: 25,74 MP;Tiêu cự tương đương: 28 mm;Khẩu độ: f/2.8;Video: Full HD;Loại ống kính: Tiêu cự cố định;Dòng máy: GR',
'Ricoh GR IV kết hợp cảm biến CMOS APS-C với độ phân giải 25,74 MP. Tiêu cự tương đương 28 mm là cơ sở để bạn ước lượng góc nhìn khi chụp đường phố, chân dung hoặc phong cảnh.' FROM brands WHERE name='Ricoh';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 516,'Canon PowerShot G7 X Mark III','AK-516',221,id,24990000,'/catalog/516-1.webp','/catalog/516-2.webp,/catalog/516-3.webp','https://vjshop.vn/may-anh-compact/powershot-g7-x-mark-iii-graphite',
'Cảm biến: CMOS 1 inch;Độ phân giải: 20,1 MP;Tiêu cự tương đương: 24–100 mm;Khẩu độ: f/1.8–2.8;Video: 4K;Loại ống kính: Zoom quang 4,2×;Dòng máy: PowerShot',
'Canon PowerShot G7 X Mark III kết hợp cảm biến CMOS 1 inch với độ phân giải 20,1 MP. Tiêu cự tương đương 24–100 mm là cơ sở để bạn ước lượng góc nhìn khi chụp đường phố, chân dung hoặc phong cảnh.' FROM brands WHERE name='Canon';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 517,'Sony Cyber-shot RX100 VII','AK-517',221,id,29990000,'/catalog/517-1.webp','/catalog/517-2.webp,/catalog/517-3.webp','https://vjshop.vn/may-anh-compact/sony-cyber-shot-dsc-rx100-mark-vii-chinh-hang',
'Cảm biến: Exmor RS 1 inch;Độ phân giải: 20,1 MP;Tiêu cự tương đương: 24–200 mm;Khẩu độ: f/2.8–4.5;Video: 4K;Loại ống kính: Zoom quang 8,3×;Dòng máy: RX100',
'Sony Cyber-shot RX100 VII kết hợp cảm biến Exmor RS 1 inch với độ phân giải 20,1 MP. Tiêu cự tương đương 24–200 mm là cơ sở để bạn ước lượng góc nhìn khi chụp đường phố, chân dung hoặc phong cảnh.' FROM brands WHERE name='Sony';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 518,'Fujifilm X half White','AK-518',221,id,18990000,'/catalog/518-1.webp','/catalog/518-2.webp,/catalog/518-3.webp','https://vjshop.vn/may-anh-compact/fujifilm-x-half-white',
'Cảm biến: CMOS 1 inch;Độ phân giải: 17,74 MP;Tiêu cự tương đương: 32 mm;Khẩu độ: f/2.8;Video: 1440 × 1080;Loại ống kính: Tiêu cự cố định;Dòng máy: X half',
'Fujifilm X half White kết hợp cảm biến CMOS 1 inch với độ phân giải 17,74 MP. Tiêu cự tương đương 32 mm là cơ sở để bạn ước lượng góc nhìn khi chụp đường phố, chân dung hoặc phong cảnh.' FROM brands WHERE name='Fujifilm';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 519,'DJI Osmo Pocket 3 Creator Combo','AK-519',222,id,14590000,'/catalog/519-1.webp','/catalog/519-2.webp,/catalog/519-3.webp','https://vjshop.vn/action-camera/dji-osmo-pocket-3',
'Cảm biến: CMOS 1 inch;Video: 4K 120 fps quay chậm;Ổn định hình ảnh: Gimbal 3 trục;Kiểu máy: Cầm tay;Gói sản phẩm: Creator Combo;Lưu trữ mở rộng: microSD;Cổng kết nối: USB-C',
'DJI Osmo Pocket 3 Creator Combo sử dụng cảm biến CMOS 1 inch để ghi video 4K 120 fps quay chậm. Hệ thống Gimbal 3 trục giúp kiểm soát rung khi quay trong lúc di chuyển, phù hợp cho các đoạn phim du lịch và nhật ký cá nhân.' FROM brands WHERE name='DJI';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 520,'DJI Osmo Action 3 Adventure Combo','AK-520',222,id,6990000,'/catalog/520-1.webp','/catalog/520-2.webp','https://vjshop.vn/action-camera/dji-osmo-action-3',
'Cảm biến: CMOS 1/1,7 inch;Video: 4K 120 fps;Ổn định hình ảnh: RockSteady;Kiểu máy: Camera hành động;Gói sản phẩm: Adventure Combo;Lưu trữ mở rộng: microSD;Cổng kết nối: USB-C',
'DJI Osmo Action 3 Adventure Combo sử dụng cảm biến CMOS 1/1,7 inch để ghi video 4K 120 fps. Hệ thống RockSteady giúp kiểm soát rung khi quay trong lúc di chuyển, phù hợp cho các đoạn phim du lịch và nhật ký cá nhân.' FROM brands WHERE name='DJI';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 521,'DJI Osmo 360 Standard Combo','AK-521',222,id,11990000,'/catalog/521-1.webp','/catalog/521-2.webp,/catalog/521-3.webp','https://vjshop.vn/action-camera/dji-osmo-360',
'Cảm biến: Hai cảm biến toàn cảnh;Video: 8K 50 fps toàn cảnh;Ổn định hình ảnh: HorizonSteady;Kiểu máy: Camera 360°;Gói sản phẩm: Standard Combo;Lưu trữ mở rộng: microSD;Cổng kết nối: USB-C',
'DJI Osmo 360 Standard Combo sử dụng cảm biến Hai cảm biến toàn cảnh để ghi video 8K 50 fps toàn cảnh. Hệ thống HorizonSteady giúp kiểm soát rung khi quay trong lúc di chuyển, phù hợp cho các đoạn phim du lịch và nhật ký cá nhân.' FROM brands WHERE name='DJI';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 522,'DJI Osmo Nano 64GB','AK-522',222,id,7290000,'/catalog/522-1.webp','/catalog/522-2.webp,/catalog/522-3.webp','https://vjshop.vn/action-camera/dji-osmo-nano-64gb',
'Cảm biến: CMOS 1/1,3 inch;Video: 4K 60 fps;Ổn định hình ảnh: RockSteady;Kiểu máy: Camera đeo người;Gói sản phẩm: Standard Combo 64 GB;Lưu trữ mở rộng: microSD qua dock;Cổng kết nối: USB-C',
'DJI Osmo Nano 64GB sử dụng cảm biến CMOS 1/1,3 inch để ghi video 4K 60 fps. Hệ thống RockSteady giúp kiểm soát rung khi quay trong lúc di chuyển, phù hợp cho các đoạn phim du lịch và nhật ký cá nhân.' FROM brands WHERE name='DJI';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 523,'DJI Osmo Action 6 Standard Combo','AK-523',222,id,9990000,'/catalog/523-1.webp','/catalog/523-2.webp,/catalog/523-3.webp','https://vjshop.vn/action-camera/dji-osmo-action-6',
'Cảm biến: CMOS 1/1,1 inch;Video: 4K 120 fps;Ổn định hình ảnh: RockSteady;Kiểu máy: Camera hành động;Gói sản phẩm: Standard Combo;Lưu trữ mở rộng: microSD;Cổng kết nối: USB-C',
'DJI Osmo Action 6 Standard Combo sử dụng cảm biến CMOS 1/1,1 inch để ghi video 4K 120 fps. Hệ thống RockSteady giúp kiểm soát rung khi quay trong lúc di chuyển, phù hợp cho các đoạn phim du lịch và nhật ký cá nhân.' FROM brands WHERE name='DJI';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 524,'DJI Osmo Pocket 4P Standard Combo','AK-524',222,id,16990000,'/catalog/524-1.webp','/catalog/524-2.webp','https://vjshop.vn/action-camera/dji-osmo-pocket-4p-standard-combo',
'Cảm biến: CMOS 1 inch góc rộng;Video: 4K;Ổn định hình ảnh: Gimbal 3 trục;Kiểu máy: Cầm tay hai camera;Gói sản phẩm: Standard Combo;Lưu trữ mở rộng: microSD;Cổng kết nối: USB-C',
'DJI Osmo Pocket 4P Standard Combo sử dụng cảm biến CMOS 1 inch góc rộng để ghi video 4K. Hệ thống Gimbal 3 trục giúp kiểm soát rung khi quay trong lúc di chuyển, phù hợp cho các đoạn phim du lịch và nhật ký cá nhân.' FROM brands WHERE name='DJI';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 525,'DJI Neo 2','AK-525',223,id,6290000,'/catalog/525-1.webp','/catalog/525-2.webp,/catalog/525-3.webp','https://vjshop.vn/dji-fpv/dji-neo-2',
'Camera: CMOS 1/2 inch;Video: 4K 60 fps;Thời gian bay tối đa: 19 phút;Góc quay: Góc rộng;Dòng máy: Neo 2;Kiểu sản phẩm: Drone quay cá nhân;Hãng: DJI',
'DJI Neo 2 ghi hình 4K 60 fps bằng hệ thống camera CMOS 1/2 inch. Thời gian bay tối đa theo công bố là 19 phút. Khi lên lịch quay ngoại cảnh, hãy dự trù thêm thời gian cho hành trình trở về.' FROM brands WHERE name='DJI';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 526,'DJI Mini 5 Pro','AK-526',223,id,23990000,'/catalog/526-1.webp','/catalog/526-2.webp,/catalog/526-3.webp','https://vjshop.vn/flycam/dji-mini-5-pro-base',
'Camera: CMOS 1 inch;Video: 4K 60 fps HDR;Thời gian bay tối đa: 36 phút với pin tiêu chuẩn;Góc quay: Góc rộng;Dòng máy: Mini 5 Pro;Kiểu sản phẩm: Drone gập gọn;Hãng: DJI',
'DJI Mini 5 Pro ghi hình 4K 60 fps HDR bằng hệ thống camera CMOS 1 inch. Thời gian bay tối đa theo công bố là 36 phút với pin tiêu chuẩn. Khi lên lịch quay ngoại cảnh, hãy dự trù thêm thời gian cho hành trình trở về.' FROM brands WHERE name='DJI';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 527,'DJI Mavic 4 Pro','AK-527',223,id,54990000,'/catalog/527-1.webp','/catalog/527-2.webp','https://vjshop.vn/flycam/dji-mavic-4-pro-base',
'Camera: Hasselblad CMOS 4/3;Video: 6K 60 fps HDR;Thời gian bay tối đa: 51 phút;Góc quay: Góc rộng và hai tele;Dòng máy: Mavic 4 Pro;Kiểu sản phẩm: Drone ba camera;Hãng: DJI',
'DJI Mavic 4 Pro ghi hình 6K 60 fps HDR bằng hệ thống camera Hasselblad CMOS 4/3. Thời gian bay tối đa theo công bố là 51 phút. Khi lên lịch quay ngoại cảnh, hãy dự trù thêm thời gian cho hành trình trở về.' FROM brands WHERE name='DJI';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 528,'DJI Mavic 3 Pro + DJI RC','AK-528',223,id,42990000,'/catalog/528-1.webp','/catalog/528-2.webp','https://vjshop.vn/flycam/dji-mavic-3-pro-dji-rc',
'Camera: Hasselblad CMOS 4/3;Video: 5.1K 50 fps;Thời gian bay tối đa: 43 phút;Góc quay: Góc rộng và hai tele;Dòng máy: Mavic 3 Pro;Kiểu sản phẩm: Drone ba camera;Hãng: DJI',
'DJI Mavic 3 Pro + DJI RC ghi hình 5.1K 50 fps bằng hệ thống camera Hasselblad CMOS 4/3. Thời gian bay tối đa theo công bố là 43 phút. Khi lên lịch quay ngoại cảnh, hãy dự trù thêm thời gian cho hành trình trở về.' FROM brands WHERE name='DJI';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 529,'DJI Avata 360 Fly More Combo','AK-529',223,id,24990000,'/catalog/529-1.webp','/catalog/529-2.webp','https://vjshop.vn/flycam/dji-avata-360',
'Camera: Hai ống kính;Video: 8K 60 fps HDR;Thời gian bay tối đa: 23 phút;Góc quay: Toàn cảnh 360°;Dòng máy: Avata 360;Kiểu sản phẩm: Drone FPV;Hãng: DJI',
'DJI Avata 360 Fly More Combo ghi hình 8K 60 fps HDR bằng hệ thống camera Hai ống kính. Thời gian bay tối đa theo công bố là 23 phút. Khi lên lịch quay ngoại cảnh, hãy dự trù thêm thời gian cho hành trình trở về.' FROM brands WHERE name='DJI';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 530,'DJI Lito X1 + RC-N3','AK-530',223,id,12990000,'/catalog/530-1.webp','/catalog/530-2.webp,/catalog/530-3.webp','https://vjshop.vn/flycam/dji-lito-x1',
'Camera: CMOS 1/1,3 inch;Video: 4K 60 fps HDR;Thời gian bay tối đa: 36 phút với pin tiêu chuẩn;Góc quay: Góc rộng;Dòng máy: Lito X1;Kiểu sản phẩm: Drone gập gọn;Hãng: DJI',
'DJI Lito X1 + RC-N3 ghi hình 4K 60 fps HDR bằng hệ thống camera CMOS 1/1,3 inch. Thời gian bay tối đa theo công bố là 36 phút với pin tiêu chuẩn. Khi lên lịch quay ngoại cảnh, hãy dự trù thêm thời gian cho hành trình trở về.' FROM brands WHERE name='DJI';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 531,'Razer Wolverine V3 Pro 8K PC','AK-531',224,id,5690000,'/catalog/531-1.webp','/catalog/531-2.webp,/catalog/531-3.webp','https://gearvn.com/products/tay-cam-choi-game-razer-wolverine-v3-pro-8k-pc',
'Màu: Đen;Loại thiết bị: Tay cầm chơi game;Kết nối: Có dây, Wireless 2.4GHz (USB Receiver);Cổng kết nối: USB Type-C (tay cầm), USB Type-A (receiver/đầu cáp);Tương thích: PC Windows 11 64-bit trở lên;Kiểu layout: Xbox-style, ABXY, 2 analog bất đối xứng, D-Pad 8 hướng;Tần số phản hồi: 8000 Hz',
'Razer Wolverine V3 Pro 8K PC là tay cầm màu đen với các kiểu kết nối Có dây, Wireless 2.4GHz (USB Receiver). Bạn có thể lựa chọn cách kết nối theo khoảng cách từ chỗ ngồi đến thiết bị chơi game. Hãy đối chiếu nền tảng hỗ trợ trước khi ghép nối.' FROM brands WHERE name='Razer';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 532,'Razer Raiju V3 Pro White','AK-532',224,id,5690000,'/catalog/532-1.webp','/catalog/532-2.webp,/catalog/532-3.webp','https://gearvn.com/products/tay-cam-choi-game-razer-raiju-v3-pro-white',
'Màu: Trắng;Loại thiết bị: Tay cầm chơi game;Kết nối: Có dây, Không dây 2.4GHz;Cổng kết nối: USB Type-C, USB-A Receiver, Audio 3.5mm;Tương thích: Windows, PC, PlayStation;Kiểu layout: PlayStation Layout, 2 analog đối xứng, D-Pad 8 hướng, 4 nút mặt trước;Tần số phản hồi: 2000 Hz;Thời lượng pin: 40 giờ',
'Razer Raiju V3 Pro White là tay cầm màu trắng với các kiểu kết nối Có dây, Không dây 2.4GHz. Bạn có thể lựa chọn cách kết nối theo khoảng cách từ chỗ ngồi đến thiết bị chơi game. Hãy đối chiếu nền tảng hỗ trợ trước khi ghép nối.' FROM brands WHERE name='Razer';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 533,'Flydigi Dune Fox White','AK-533',224,id,450000,'/catalog/533-1.webp','/catalog/533-2.webp,/catalog/533-3.webp','https://gearvn.com/products/tay-cam-flydigi-dune-fox-white',
'Màu: Trắng;Loại thiết bị: Tay cầm chơi game;Kết nối: Có dây, Bluetooth, Không dây 2.4GHz;Cổng kết nối: Type-C;Dung lượng pin: 600 mAh;Tương thích: Windows, Android, iOS, Nintendo Switch;Kiểu layout: Xbox;Tần số phản hồi: 500 Hz',
'Flydigi Dune Fox White là tay cầm màu trắng với các kiểu kết nối Có dây, Bluetooth, Không dây 2.4GHz. Bạn có thể lựa chọn cách kết nối theo khoảng cách từ chỗ ngồi đến thiết bị chơi game. Hãy đối chiếu nền tảng hỗ trợ trước khi ghép nối.' FROM brands WHERE name='Flydigi';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 534,'Flydigi Direwolf 4 White','AK-534',224,id,790000,'/catalog/534-1.webp','/catalog/534-2.webp','https://gearvn.com/products/tay-cam-flydigi-direwolf-4-white',
'Màu: Trắng;Loại thiết bị: Tay cầm chơi game;Kết nối: Có dây, Bluetooth, Không dây 2.4GHz;Cổng kết nối: USB-C;Tương thích: PC, Nintendo Switch, iOS, Android;Kiểu layout: Xbox;Tần số phản hồi: 1000 Hz;Tính năng rung: Rung phản hồi kép motor bất đối xứng',
'Flydigi Direwolf 4 White là tay cầm màu trắng với các kiểu kết nối Có dây, Bluetooth, Không dây 2.4GHz. Bạn có thể lựa chọn cách kết nối theo khoảng cách từ chỗ ngồi đến thiết bị chơi game. Hãy đối chiếu nền tảng hỗ trợ trước khi ghép nối.' FROM brands WHERE name='Flydigi';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 535,'Flydigi Apex 5 White','AK-535',224,id,2490000,'/catalog/535-1.webp','/catalog/535-2.webp,/catalog/535-3.webp','https://gearvn.com/products/tay-cam-flydigi-apex-5-white',
'Màu: Trắng;Loại thiết bị: Tay cầm chơi game;Kết nối: USB Receiver, Bluetooth, Có dây;Cổng kết nối: USB-C;Dung lượng pin: 1500 mAh;Tương thích: Android, iOS, PC, Nintendo Switch;Kiểu layout: Rotary D-Pad 2.0, ABXY micro switch 2.0, 6 nút phụ gán lại được;Tần số phản hồi: 1000 Hz',
'Flydigi Apex 5 White là tay cầm màu trắng với các kiểu kết nối USB Receiver, Bluetooth, Có dây. Bạn có thể lựa chọn cách kết nối theo khoảng cách từ chỗ ngồi đến thiết bị chơi game. Hãy đối chiếu nền tảng hỗ trợ trước khi ghép nối.' FROM brands WHERE name='Flydigi';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 536,'Flydigi Apex 6 Pro Haptics Elite White','AK-536',224,id,2890000,'/catalog/536-1.webp','/catalog/536-2.webp,/catalog/536-3.webp','https://gearvn.com/products/tay-cam-flydigi-apex-6-pro-haptics-elite-white',
'Màu: Trắng;Loại thiết bị: Tay cầm chơi game;Kết nối: USB Receiver, Bluetooth, Có dây;Cổng kết nối: USB-C;Dung lượng pin: 1560 mAh;Tương thích: Android, iOS, PC, MacOS, Nintendo Switch;Kiểu layout: Hybrid D-Pad 2.0, Mecha-Tactile ABXY 2.0, 6 nút sau gán lại được;Tần số phản hồi: 1000 Hz',
'Flydigi Apex 6 Pro Haptics Elite White là tay cầm màu trắng với các kiểu kết nối USB Receiver, Bluetooth, Có dây. Bạn có thể lựa chọn cách kết nối theo khoảng cách từ chỗ ngồi đến thiết bị chơi game. Hãy đối chiếu nền tảng hỗ trợ trước khi ghép nối.' FROM brands WHERE name='Flydigi';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 537,'ASUS ROG Strix Impact III','AK-537',225,id,990000,'/catalog/537-1.webp','/catalog/537-2.webp,/catalog/537-3.webp','https://www.thegioididong.com/chuot-may-tinh/chuot-gaming-khong-day-asus-rog-strix-impact-iii',
'Cảm biến: ROG AimPoint (optical);Độ nhạy: 36000 DPI;Kết nối: Bluetooth, Đầu thu USB Receiver;Số nút bấm: 2 nút trái phải + 2 nút bấm tiếp theo/quay lại;Khối lượng: 57 g;Tần số phản hồi: 1000 Hz;Đèn LED: RGB;Switch: ROG 70M Mechanical Switch;Ứng dụng điều khiển: Armoury Crate;Loại pin: Pin AA hoặc Pin AAA;Tương thích: Windows',
'ASUS ROG Strix Impact III hỗ trợ độ nhạy 36000 DPI và kết nối Bluetooth, Đầu thu USB Receiver. Với game cần ngắm chính xác, bạn có thể giảm độ nhạy trong trò chơi để kiểm soát từng chuyển động nhỏ.' FROM brands WHERE name='ASUS';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 538,'ASUS TUF M3 Gen II','AK-538',225,id,420000,'/catalog/538-1.webp','/catalog/538-2.webp,/catalog/538-3.webp','https://www.thegioididong.com/chuot-may-tinh/chuot-co-day-gaming-asus-tuf-m3-gen-ii',
'Cảm biến: PAW3318;Độ nhạy: 8000 DPI;Kết nối: Dây cắm USB;Số nút bấm: 2 nút trái phải + 6 nút bấm lập trình được;Khối lượng: 59 g;Tần số phản hồi: 1000 Hz;Đèn LED: RGB;Switch: TTC Gold switch;Ứng dụng điều khiển: Armoury Crate;Tương thích: Windows',
'ASUS TUF M3 Gen II hỗ trợ độ nhạy 8000 DPI và kết nối Dây cắm USB. Với game cần ngắm chính xác, bạn có thể giảm độ nhạy trong trò chơi để kiểm soát từng chuyển động nhỏ.' FROM brands WHERE name='ASUS';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 539,'Razer Basilisk V3','AK-539',225,id,940000,'/catalog/539-1.webp','/catalog/539-2.webp,/catalog/539-3.webp','https://www.thegioididong.com/chuot-may-tinh/chuot-co-day-gaming-razer-basilisk-v3',
'Cảm biến: Razer™ Focus+;Độ nhạy: 26000 DPI;Kết nối: Dây cắm USB;Số nút bấm: 1 + 10 nút;Khối lượng: 101 g;Tần số phản hồi: 125/500/1000 Hz (wired);Đèn LED: RGB 16.8 triệu màu;Switch: Optical Mouse Switch 2nd-gen;Ứng dụng điều khiển: Razer Synapse 3;Tương thích: Windows',
'Razer Basilisk V3 hỗ trợ độ nhạy 26000 DPI và kết nối Dây cắm USB. Với game cần ngắm chính xác, bạn có thể giảm độ nhạy trong trò chơi để kiểm soát từng chuyển động nhỏ.' FROM brands WHERE name='Razer';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 540,'Logitech G304','AK-540',225,id,725000,'/catalog/540-1.webp','/catalog/540-2.webp,/catalog/540-3.webp','https://www.thegioididong.com/chuot-may-tinh/chuot-khong-day-gaming-logitech-g304',
'Độ nhạy: 12000 DPI;Kết nối: Đầu thu USB Receiver;Số nút bấm: 6;Khối lượng: 99 g;Ứng dụng điều khiển: G HUB;Loại pin: 1 viên pin AA;Tương thích: ChromeOS, Windows;Loại chuột: Gaming, Không dây',
'Logitech G304 hỗ trợ độ nhạy 12000 DPI và kết nối Đầu thu USB Receiver. Với game cần ngắm chính xác, bạn có thể giảm độ nhạy trong trò chơi để kiểm soát từng chuyển động nhỏ.' FROM brands WHERE name='Logitech';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 541,'Corsair Katar PRO','AK-541',225,id,415000,'/catalog/541-1.webp','/catalog/541-2.webp,/catalog/541-3.webp','https://www.thegioididong.com/chuot-may-tinh/chuot-co-day-gaming-corsair-katar-pro',
'Độ nhạy: 12400 DPI;Kết nối: Dây cắm USB;Khối lượng: 69 g;Đèn LED: RGB;Ứng dụng điều khiển: iCUE;Tương thích: Windows;Loại chuột: Có dây, Gaming;Độ dài dây/Khoảng cách kết nối: Dây dài 180 cm',
'Corsair Katar PRO hỗ trợ độ nhạy 12400 DPI và kết nối Dây cắm USB. Với game cần ngắm chính xác, bạn có thể giảm độ nhạy trong trò chơi để kiểm soát từng chuyển động nhỏ.' FROM brands WHERE name='Corsair';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 542,'Corsair Harpoon RGB','AK-542',225,id,1220000,'/catalog/542-1.webp','/catalog/542-2.webp,/catalog/542-3.webp','https://www.thegioididong.com/chuot-may-tinh/chuot-bluetooth-gaming-corsair-harpoon-rgb-den',
'Độ nhạy: 10000 DPI;Kết nối: Bluetooth, Dây cắm USB, Đầu thu USB Receiver;Khối lượng: 99 g;Đèn LED: RGB;Ứng dụng điều khiển: iCUE;Loại pin: Pin sạc;Tương thích: Windows;Loại chuột: Bluetooth, Không dây',
'Corsair Harpoon RGB hỗ trợ độ nhạy 10000 DPI và kết nối Bluetooth, Dây cắm USB, Đầu thu USB Receiver. Với game cần ngắm chính xác, bạn có thể giảm độ nhạy trong trò chơi để kiểm soát từng chuyển động nhỏ.' FROM brands WHERE name='Corsair';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 543,'MSI Claw A8 BZ2EM-008VN','AK-543',226,id,32990000,'/catalog/543-1.webp','/catalog/543-2.webp,/catalog/543-3.webp','https://gearvn.com/products/may-choi-game-cam-tay-msi-claw-a8-bz2em-008vn',
'CPU: AMD Ryzen Z2 Extreme;Đồ họa: Radeon;RAM: 24 GB;Lưu trữ: 1 TB SSD;Màn hình hoặc đầu ra: 8 inch 1920 × 1200;Dạng máy: Cầm tay;Hệ điều hành: Windows 11',
'MSI Claw A8 BZ2EM-008VN sử dụng bộ xử lý AMD Ryzen Z2 Extreme cùng đồ họa Radeon và bộ nhớ 24 GB. Hãy đối chiếu thư viện trò chơi trên nền tảng này và dung lượng cài đặt trước khi chọn phiên bản máy.' FROM brands WHERE name='MSI';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 544,'MSI Claw A1M','AK-544',226,id,14990000,'/catalog/544-1.webp','/catalog/544-2.webp,/catalog/544-3.webp','https://gearvn.com/products/may-choi-game-msi-claw-a1m',
'CPU: Intel Core Ultra;Đồ họa: Intel Arc;RAM: 16 GB;Lưu trữ: SSD M.2;Màn hình hoặc đầu ra: 7 inch Full HD;Dạng máy: Cầm tay;Hệ điều hành: Windows 11',
'MSI Claw A1M sử dụng bộ xử lý Intel Core Ultra cùng đồ họa Intel Arc và bộ nhớ 16 GB. Hãy đối chiếu thư viện trò chơi trên nền tảng này và dung lượng cài đặt trước khi chọn phiên bản máy.' FROM brands WHERE name='MSI';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 545,'Lenovo Legion Go','AK-545',226,id,22990000,'/catalog/545-1.webp','/catalog/545-2.webp,/catalog/545-3.webp','https://gearvn.com/products/may-choi-game-cam-tay-lenovo-legion-go',
'CPU: AMD Ryzen Z1 Extreme;Đồ họa: Radeon;RAM: 16 GB;Lưu trữ: SSD M.2;Màn hình hoặc đầu ra: 8,8 inch 2560 × 1600;Dạng máy: Cầm tay;Hệ điều hành: Windows 11',
'Lenovo Legion Go sử dụng bộ xử lý AMD Ryzen Z1 Extreme cùng đồ họa Radeon và bộ nhớ 16 GB. Hãy đối chiếu thư viện trò chơi trên nền tảng này và dung lượng cài đặt trước khi chọn phiên bản máy.' FROM brands WHERE name='Lenovo';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 546,'Sony PlayStation 5 Slim CFI-2018A','AK-546',226,id,13300000,'/catalog/546-1.webp','/catalog/546-2.webp,/catalog/546-3.webp','https://gearvn.com/products/may-choi-game-sony-playstation-5-slim-cfi-2018a-01',
'CPU: AMD Zen 2, 8 nhân;Đồ họa: AMD RDNA 2;RAM: 16 GB GDDR6;Lưu trữ: 1 TB SSD;Màn hình hoặc đầu ra: HDMI;Dạng máy: Console có ổ đĩa;Hệ điều hành: PS5',
'Sony PlayStation 5 Slim CFI-2018A sử dụng bộ xử lý AMD Zen 2, 8 nhân cùng đồ họa AMD RDNA 2 và bộ nhớ 16 GB GDDR6. Hãy đối chiếu thư viện trò chơi trên nền tảng này và dung lượng cài đặt trước khi chọn phiên bản máy.' FROM brands WHERE name='Sony';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 547,'Sony PlayStation 5 Standard CFI-1018A','AK-547',226,id,16490000,'/catalog/547-1.webp','/catalog/547-2.webp','https://gearvn.com/products/may-choi-game-sony-playstion-5',
'CPU: AMD Zen 2, 8 nhân;Đồ họa: AMD RDNA 2;RAM: 16 GB GDDR6;Lưu trữ: 825 GB SSD;Màn hình hoặc đầu ra: HDMI;Dạng máy: Console có ổ đĩa;Hệ điều hành: PS5',
'Sony PlayStation 5 Standard CFI-1018A sử dụng bộ xử lý AMD Zen 2, 8 nhân cùng đồ họa AMD RDNA 2 và bộ nhớ 16 GB GDDR6. Hãy đối chiếu thư viện trò chơi trên nền tảng này và dung lượng cài đặt trước khi chọn phiên bản máy.' FROM brands WHERE name='Sony';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 548,'Valve Steam Deck OLED 512GB','AK-548',226,id,16990000,'/catalog/548-1.webp','/catalog/548-2.webp','https://www.steamdeck.com/en/tech',
'CPU: AMD Zen 2, 4 nhân;Đồ họa: AMD RDNA 2;RAM: 16 GB LPDDR5;Lưu trữ: 512 GB SSD;Màn hình hoặc đầu ra: OLED 7,4 inch 90 Hz;Dạng máy: Cầm tay;Hệ điều hành: SteamOS',
'Valve Steam Deck OLED 512GB sử dụng bộ xử lý AMD Zen 2, 4 nhân cùng đồ họa AMD RDNA 2 và bộ nhớ 16 GB LPDDR5. Hãy đối chiếu thư viện trò chơi trên nền tảng này và dung lượng cài đặt trước khi chọn phiên bản máy.' FROM brands WHERE name='Valve';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 549,'Dreame L10s Ultra Gen 2','AK-549',227,id,11990000,'/catalog/549-1.webp','/catalog/549-2.webp,/catalog/549-3.webp','https://www.thegioididong.com/robot-hut-bui/robot-hut-bui-lau-nha-dreame-l10s-ultra-gen-2-0',
'Lực hút tối đa: 10000 Pa;Diện tích sử dụng: Dưới 250m²;Pin: 5200 mAh;Công suất: 75W;Thời gian dùng - sạc: Dùng khoảng 150 phút - Sạc khoảng 4 giờ;Khả năng vượt vật cản: >20 mm;Loại giẻ lau: Giẻ lau xoay kép;Bộ lọc: HEPA 10;Ứng dụng kết nối: Dreamehome, Không giới hạn tài khoản kết nối, Wifi 2.4 GHz;Số bản đồ: 4;Dung tích khoang chứa bụi: 300 ml',
'Dreame L10s Ultra Gen 2 có lực hút tối đa 10000 Pa và pin 5200 mAh. Diện tích sử dụng tham khảo là dưới 250m². Khi lên lịch dọn từng phòng, bạn có thể ưu tiên khu vực có nhiều bụi như cửa ra vào.' FROM brands WHERE name='Dreame';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 550,'Ecovacs Deebot T90 Pro Omni','AK-550',227,id,17990000,'/catalog/550-1.webp','/catalog/550-2.webp,/catalog/550-3.webp','https://www.thegioididong.com/robot-hut-bui/robot-hut-bui-lau-nha-ecovacs-t90-pro-omni-den',
'Lực hút tối đa: 30000 Pa;Diện tích sử dụng: 400m²;Pin: 4000 mAh - Pin Lithium-ion;Công suất: 65W;Thời gian dùng - sạc: Dùng khoảng 120 - 140 phút - Sạc khoảng 2.5 giờ;Khả năng vượt vật cản: 24 mm;Loại giẻ lau: Cuộn lăn lau;Bộ lọc: M6;Ứng dụng kết nối: Ecovacs Home, Wifi 4.0, 2.4 GHz;Số bản đồ: 3;Dung tích khoang chứa bụi: 260 ml',
'Ecovacs Deebot T90 Pro Omni có lực hút tối đa 30000 Pa và pin 4000 mAh - Pin Lithium-ion. Diện tích sử dụng tham khảo là 400m². Khi lên lịch dọn từng phòng, bạn có thể ưu tiên khu vực có nhiều bụi như cửa ra vào.' FROM brands WHERE name='Ecovacs';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 551,'Dreame D20 Ultra','AK-551',227,id,8990000,'/catalog/551-1.webp','/catalog/551-2.webp,/catalog/551-3.webp','https://www.thegioididong.com/robot-hut-bui/robot-hut-bui-lau-nha-dreame-d20-ultra',
'Lực hút tối đa: 13000 Pa;Diện tích sử dụng: Dưới 250m²;Pin: 5200 mAh;Công suất: 75W;Thời gian dùng - sạc: Dùng khoảng 120 - 150 phút - Sạc khoảng 3.5 giờ;Khả năng vượt vật cản: >20 mm;Loại giẻ lau: Giẻ lau xoay kép;Bộ lọc: HEPA 10;Ứng dụng kết nối: Dreamehome, Không giới hạn tài khoản kết nối, Wifi 4.0, 2.4 GHz;Số bản đồ: 4;Dung tích khoang chứa bụi: 320 ml',
'Dreame D20 Ultra có lực hút tối đa 13000 Pa và pin 5200 mAh. Diện tích sử dụng tham khảo là dưới 250m². Khi lên lịch dọn từng phòng, bạn có thể ưu tiên khu vực có nhiều bụi như cửa ra vào.' FROM brands WHERE name='Dreame';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 552,'Dreame X50 Ultra','AK-552',227,id,20990000,'/catalog/552-1.webp','/catalog/552-2.webp,/catalog/552-3.webp','https://www.thegioididong.com/robot-hut-bui/robot-hut-bui-lau-nha-dreame-x50-ultra-den',
'Lực hút tối đa: 20000 Pa;Diện tích sử dụng: Dưới 250m²;Pin: 6400 mAh;Công suất: 75W;Thời gian dùng - sạc: Dùng khoảng 120 - 150 phút - Sạc khoảng 4 giờ;Khả năng vượt vật cản: Gờ đôi >60 mm (42 + 18 mm);Loại giẻ lau: Giẻ lau xoay kép;Bộ lọc: HEPA 10;Ứng dụng kết nối: Dreamehome, Không giới hạn tài khoản kết nối, Wifi 4.0, 2.4 GHz;Số bản đồ: 4;Dung tích khoang chứa bụi: 395 ml',
'Dreame X50 Ultra có lực hút tối đa 20000 Pa và pin 6400 mAh. Diện tích sử dụng tham khảo là dưới 250m². Khi lên lịch dọn từng phòng, bạn có thể ưu tiên khu vực có nhiều bụi như cửa ra vào.' FROM brands WHERE name='Dreame';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 553,'Xiaomi Robot Vacuum S40C','AK-553',227,id,4290000,'/catalog/553-1.webp','/catalog/553-2.webp,/catalog/553-3.webp','https://www.thegioididong.com/robot-hut-bui/robot-hut-bui-lau-nha-xiaomi-s40c',
'Lực hút tối đa: 5000 Pa;Diện tích sử dụng: 150m²;Pin: 2600 mAh - Pin Lithium-ion;Công suất: 55W;Thời gian dùng - sạc: Dùng khoảng 120 phút - Sạc khoảng 6 giờ;Khả năng vượt vật cản: 18 mm;Loại giẻ lau: Giẻ lau thường hình bán nguyệt;Bộ lọc: Bộ lọc HEPA;Ứng dụng kết nối: Kết nối tối đa 10 tài khoản, Wifi 4.0, 2.4 GHz, Xiaomi Home;Số bản đồ: 4;Dung tích khoang chứa bụi: 520 ml',
'Xiaomi Robot Vacuum S40C có lực hút tối đa 5000 Pa và pin 2600 mAh - Pin Lithium-ion. Diện tích sử dụng tham khảo là 150m². Khi lên lịch dọn từng phòng, bạn có thể ưu tiên khu vực có nhiều bụi như cửa ra vào.' FROM brands WHERE name='Xiaomi';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 554,'Xiaomi Robot Vacuum X20+','AK-554',227,id,7990000,'/catalog/554-1.webp','/catalog/554-2.webp,/catalog/554-3.webp','https://www.thegioididong.com/robot-hut-bui/robot-hut-bui-lau-nha-xiaomi-x20-plus',
'Lực hút tối đa: 6000 Pa;Diện tích sử dụng: 280m²;Pin: 5200 mAh - Pin Lithium-ion;Công suất: 75W;Thời gian dùng - sạc: Dùng khoảng 140 phút - Sạc khoảng 6.5 giờ;Khả năng vượt vật cản: 20 mm;Loại giẻ lau: Giẻ lau xoay kép;Bộ lọc: Bộ lọc HEPA;Ứng dụng kết nối: Kết nối tối đa 10 tài khoản, Wifi 4.0, 2.4 GHz, Xiaomi Home;Số bản đồ: 4;Dung tích khoang chứa bụi: 350',
'Xiaomi Robot Vacuum X20+ có lực hút tối đa 6000 Pa và pin 5200 mAh - Pin Lithium-ion. Diện tích sử dụng tham khảo là 280m². Khi lên lịch dọn từng phòng, bạn có thể ưu tiên khu vực có nhiều bụi như cửa ra vào.' FROM brands WHERE name='Xiaomi';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 555,'Xiaomi Smart Multifunctional Rice Cooker 3L','AK-555',228,id,1590000,'/catalog/555-1.webp','/catalog/555-2.webp','https://www.mi.com/vn/product/xiaomi-smart-multifunctional-rice-cooker/specs/',
'Loại thiết bị: Nồi cơm điện;Công suất: 595–710 W;Điện áp: 220–240 V;Tần số điện: 50–60 Hz;Model: MFB120A-1;Thông số chính: 1 lít gạo, 3 lít nước;Đặc điểm: Lòng nồi hợp kim nhôm',
'Xiaomi Smart Multifunctional Rice Cooker 3L là nồi cơm điện có công suất 595–710 W, dùng điện áp 220–240 V. Dung tích 3 lít cho phép chuẩn bị cơm cho nhiều người trong một lần nấu.' FROM brands WHERE name='Xiaomi';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 556,'Xiaomi Multifunctional Rice Cooker 1.5L','AK-556',228,id,990000,'/catalog/556-1.webp','/catalog/556-2.webp','https://www.mi.com/vn/product/xiaomi-multifunctional-rice-cooker/specs/',
'Loại thiết bị: Nồi cơm điện;Công suất: 320–380 W;Điện áp: 220–240 V;Tần số điện: 50–60 Hz;Model: MFB05M0-9;Thông số chính: 0,48 lít gạo, 1,5 lít nước;Đặc điểm: 196 × 221 × 181 mm',
'Xiaomi Multifunctional Rice Cooker 1.5L là nồi cơm điện có công suất 320–380 W, dùng điện áp 220–240 V. Lòng nồi 1,5 lít phù hợp với khẩu phần nhỏ hoặc căn bếp ít chỗ trống.' FROM brands WHERE name='Xiaomi';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 557,'Xiaomi Smart Blender','AK-557',228,id,2290000,'/catalog/557-1.webp','/catalog/557-2.webp,/catalog/557-3.webp','https://www.mi.com/vn/product/xiaomi-smart-blender/specs/',
'Loại thiết bị: Máy xay nấu;Công suất: 1000 W khi xay;Điện áp: 220–240 V;Tần số điện: 50–60 Hz;Model: MPBJ001ACM-1A;Thông số chính: 1,6 lít lạnh, 1,2 lít nóng;Đặc điểm: Gia nhiệt 800–950 W',
'Xiaomi Smart Blender là máy xay nấu có công suất 1000 W khi xay, dùng điện áp 220–240 V. Bạn có thể chuẩn bị sinh tố trái cây hoặc món súp xay ngay tại nhà.' FROM brands WHERE name='Xiaomi';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 558,'Xiaomi Microwave Oven 20L','AK-558',228,id,1690000,'/catalog/558-1.webp','/catalog/558-2.webp,/catalog/558-3.webp','https://www.mi.com/vn/product/xiaomi-microwave-oven/specs/',
'Loại thiết bị: Lò vi sóng;Công suất: 1100 W đầu vào;Điện áp: 220–230 V;Tần số điện: 50 Hz;Model: MWB010-2A;Thông số chính: 20 lít, 2450 MHz;Đặc điểm: 456 × 343 × 264 mm',
'Xiaomi Microwave Oven 20L là lò vi sóng có công suất 1100 W đầu vào, dùng điện áp 220–230 V. Khoang 20 lít phù hợp để hâm nóng thức ăn theo từng phần.' FROM brands WHERE name='Xiaomi';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 559,'Xiaomi Smart Kettle 2 Pro','AK-559',228,id,1190000,'/catalog/559-1.webp','/catalog/559-2.webp,/catalog/559-3.webp','https://www.mi.com/vn/product/xiaomi-smart-kettle-2-pro/specs/',
'Loại thiết bị: Ấm điện;Công suất: 1800 W;Điện áp: 220–240 V;Tần số điện: 50–60 Hz;Model: MJJYSH01-A;Thông số chính: 1,7 lít, 1,2 kg;Đặc điểm: Wi-Fi 2,4 GHz',
'Xiaomi Smart Kettle 2 Pro là ấm điện có công suất 1800 W, dùng điện áp 220–240 V. Có thể lựa chọn nhiệt độ nước phù hợp khi pha trà hoặc cà phê.' FROM brands WHERE name='Xiaomi';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 560,'Xiaomi Induction Cooker Lite','AK-560',228,id,890000,'/catalog/560-1.webp','/catalog/560-2.webp','https://www.mi.com/vn/product/xiaomi-induction-cooker-lite/specs/',
'Loại thiết bị: Bếp từ đơn;Công suất: 2100 W;Điện áp: 220–240 V;Tần số điện: 50–60 Hz;Model: DCL002CM-1;Thông số chính: 280 × 265 × 75 mm;Đặc điểm: Khối lượng tịnh 2,1 kg',
'Xiaomi Induction Cooker Lite là bếp từ đơn có công suất 2100 W, dùng điện áp 220–240 V. Bếp đơn gọn cho bàn ăn, sử dụng với nồi có đáy nhiễm từ.' FROM brands WHERE name='Xiaomi';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 561,'Huawei Watch Fit 5','AK-561',229,id,3290000,'/catalog/561-1.webp','/catalog/561-2.webp,/catalog/561-3.webp','https://www.thegioididong.com/dong-ho-thong-minh/huawei-watch-fit-5-42-9mm-day-fluoro',
'Công nghệ màn hình: AMOLED;Kích thước màn hình: 1.82 inch;Độ phân giải: 480 × 408 pixels;Chất liệu mặt: Kính cường lực;Chất liệu khung viền: Nhôm;Chất liệu dây: Fluoro;Chu vi cổ tay phù hợp: 12 -19;Chống nước / Kháng nước: Chống nước 5 ATM - ISO 22810:2010 (Tắm, bơi vùng nước nông);Ứng dụng quản lý: Huawei Health;Định vị: GPS, GLONASS, BDS, QZSS, Galileo;Kết nối: Bluetooth v5.2, WLAN 2.4 GHz',
'Huawei Watch Fit 5 trang bị màn hình AMOLED giúp đọc thông báo và theo dõi các chỉ số vận động ngay trên cổ tay. Khi tập luyện ngoài trời, bạn có thể chọn mặt đồng hồ ưu tiên thời gian và số bước.' FROM brands WHERE name='Huawei';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 562,'Huawei Watch Fit 5 Pro','AK-562',229,id,4990000,'/catalog/562-1.webp','/catalog/562-2.webp','https://www.thegioididong.com/dong-ho-thong-minh/huawei-watch-fit-5-pro-44-5mm-day-flour',
'Công nghệ màn hình: AMOLED;Kích thước màn hình: 1.92 inch;Độ phân giải: 480 × 408 pixels;Chất liệu mặt: Kính Sapphire;Chất liệu khung viền: Khung Nhôm - Viền Titanium;Chất liệu dây: Fluoro;Chu vi cổ tay phù hợp: 13 - 21 cm;Chống nước / Kháng nước: Chống nước 5 ATM - ISO 22810:2010 (Tắm, bơi vùng nước nông);Ứng dụng quản lý: Huawei Health;Định vị: Beidou, GPS, NAVIC, Galileo, GLONASS, QZSS, Băng tần kép (L1 và L5);Kết nối: Bluetooth v5.2, NFC',
'Huawei Watch Fit 5 Pro trang bị màn hình AMOLED giúp đọc thông báo và theo dõi các chỉ số vận động ngay trên cổ tay. Khi tập luyện ngoài trời, bạn có thể chọn mặt đồng hồ ưu tiên thời gian và số bước.' FROM brands WHERE name='Huawei';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 563,'Samsung Galaxy Watch8 LTE 40mm','AK-563',229,id,6290000,'/catalog/563-1.webp','/catalog/563-2.webp,/catalog/563-3.webp','https://www.thegioididong.com/dong-ho-thong-minh/samsung-galaxy-watch8-lte-40mm',
'Công nghệ màn hình: Super AMOLED;Kích thước màn hình: 1.34 inch;Độ phân giải: 438 x 438 pixels;Thời gian sử dụng pin: Khoảng 40 giờ (Khi tắt Always-On-Display);Chất liệu mặt: Kính Sapphire;Chất liệu khung viền: Nhôm nguyên khối;Chất liệu dây: Silicone;Chống nước / Kháng nước: Chống nước 5 ATM - ISO 22810:2010 (Tắm, bơi vùng nước nông);Ứng dụng quản lý: Galaxy Wearable, Samsung Health, Samsung Health Monitor;Định vị: Băng tần kép (L1 và L5), Beidou, GLONASS, Galileo, GPS;Kết nối: Wifi, Bluetooth v5.3, NFC',
'Samsung Galaxy Watch8 LTE 40mm trang bị màn hình Super AMOLED giúp đọc thông báo và theo dõi các chỉ số vận động ngay trên cổ tay. Khi tập luyện ngoài trời, bạn có thể chọn mặt đồng hồ ưu tiên thời gian và số bước.' FROM brands WHERE name='Samsung';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 564,'Huawei Watch GT Runner 2','AK-564',229,id,6290000,'/catalog/564-1.webp','/catalog/564-2.webp,/catalog/564-3.webp','https://www.thegioididong.com/dong-ho-thong-minh/huawei-watch-gt-runner-2-43-5mm-day-nylon',
'Công nghệ màn hình: AMOLED;Kích thước màn hình: 1.32 inch;Độ phân giải: 466 x 466 pixels;Thời gian sử dụng pin: Khoảng 7 ngày (khi sử dụng thường xuyên), Khoảng 14 ngày (ở chế độ cơ bản);Chất liệu mặt: Kính cường lực Kunlun;Chất liệu khung viền: Hợp kim Titanium;Chất liệu dây: Nylon;Chu vi cổ tay phù hợp: 12 - 19;Chống nước / Kháng nước: Kháng nước IP69;Ứng dụng quản lý: Huawei Health;Định vị: GNSS, GPS, GLONASS, Băng tần kép (L1 và L5), QZSS, NAVIC, Beidou, Galileo;Kết nối: Wi-Fi 6, WLAN, Bluetooth v6.0',
'Huawei Watch GT Runner 2 trang bị màn hình AMOLED giúp đọc thông báo và theo dõi các chỉ số vận động ngay trên cổ tay. Khi tập luyện ngoài trời, bạn có thể chọn mặt đồng hồ ưu tiên thời gian và số bước.' FROM brands WHERE name='Huawei';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 565,'Apple Watch SE 3 GPS 40mm','AK-565',229,id,5990000,'/catalog/565-1.webp','/catalog/565-2.webp,/catalog/565-3.webp','https://www.thegioididong.com/dong-ho-thong-minh/apple-watch-se-3-gps-40mm-vien-nhom-day-the-thao-2026',
'Công nghệ màn hình: OLED;Độ phân giải: 324 x 394 pixels;Thời gian sử dụng pin: Khoảng 32 giờ ở chế độ tiết kiệm pin, Khoảng 18 giờ (ở chế độ sử dụng thông thường);Chất liệu mặt: Ion-X strengthened glass;Chất liệu khung viền: Nhôm;Chất liệu dây: Silicone;Chu vi cổ tay phù hợp: 13 - 20 cm;Chống nước / Kháng nước: Chống nước 5 ATM - ISO 22810:2010 (Tắm, bơi vùng nước nông);Ứng dụng quản lý: Watch;Định vị: QZSS, GPS, Galileo, GLONASS;Kết nối: Wifi, GPS, Bluetooth v5.3',
'Apple Watch SE 3 GPS 40mm trang bị màn hình OLED giúp đọc thông báo và theo dõi các chỉ số vận động ngay trên cổ tay. Khi tập luyện ngoài trời, bạn có thể chọn mặt đồng hồ ưu tiên thời gian và số bước.' FROM brands WHERE name='Apple';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 566,'Huawei Watch Fit 4','AK-566',229,id,2540000,'/catalog/566-1.webp','/catalog/566-2.webp,/catalog/566-3.webp','https://www.thegioididong.com/dong-ho-thong-minh/huawei-watch-fit-4',
'Công nghệ màn hình: AMOLED;Kích thước màn hình: 1.82 inch;Độ phân giải: 480 × 408 pixels;Chất liệu mặt: Kính cường lực;Chất liệu khung viền: Hợp kim nhôm;Chất liệu dây: Silicone;Chu vi cổ tay phù hợp: Tím : 12 - 19 cm Xám - Trắng - Đen: 13 - 21 cm;Chống nước / Kháng nước: Chống nước 5 ATM - ISO 22810:2010 (Tắm, bơi vùng nước nông);Ứng dụng quản lý: Huawei Health;Định vị: QZSS, Beidou, GPS, Galileo, Băng tần kép (L1 và L5), GLONASS;Kết nối: Bluetooth v5.2',
'Huawei Watch Fit 4 trang bị màn hình AMOLED giúp đọc thông báo và theo dõi các chỉ số vận động ngay trên cổ tay. Khi tập luyện ngoài trời, bạn có thể chọn mặt đồng hồ ưu tiên thời gian và số bước.' FROM brands WHERE name='Huawei';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 567,'Huawei Band 11 Aluminium','AK-567',230,id,1190000,'/catalog/567-1.webp','/catalog/567-2.webp,/catalog/567-3.webp','https://www.thegioididong.com/dong-ho-thong-minh/vong-deo-tay-thong-minh-huawei-band-11-vien-nhom-day-cao-su',
'Công nghệ màn hình: AMOLED;Kích thước màn hình: 1.62 inch;Độ phân giải: 286 x 482 pixels;Thời gian sử dụng pin: Khoảng 3 ngày (khi bật Always On Display), Khoảng 8 ngày (ở chế độ cơ bản);Chất liệu mặt: Kính cường lực;Chất liệu khung viền: Hợp kim nhôm;Chất liệu dây: Cao su;Chu vi cổ tay phù hợp: 13 - 21 cm;Chống nước / Kháng nước: Kháng nước 5 ATM (Tắm, đi mưa thoải mái);Ứng dụng quản lý: Huawei Health;Kết nối: Bluetooth v6.0',
'Huawei Band 11 Aluminium sử dụng màn hình AMOLED để hiển thị thời gian, thông báo và tiến độ vận động. Bạn có thể theo dõi số bước trong ngày và xem lại các buổi tập trên điện thoại đã ghép nối.' FROM brands WHERE name='Huawei';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 568,'Xiaomi Smart Band 10 Pro','AK-568',230,id,1990000,'/catalog/568-1.webp','/catalog/568-2.webp,/catalog/568-3.webp','https://www.thegioididong.com/dong-ho-thong-minh/vong-deo-tay-thong-minh-mi-band-10-pro',
'Công nghệ màn hình: AMOLED;Kích thước màn hình: 1.74 inch;Độ phân giải: 480 x 336 pixels;Thời gian sử dụng pin: Khoảng 7 ngày (khi bật Always On Display), Khoảng 21 ngày (ở chế độ cơ bản);Chất liệu mặt: Kính cường lực 2.5D;Chất liệu khung viền: Hợp kim nhôm;Chất liệu dây: TPU;Chu vi cổ tay phù hợp: 13.5 - 20.5;Chống nước / Kháng nước: Kháng nước 5 ATM (Tắm, bơi vùng nước nông);Ứng dụng quản lý: Mi Fitness;Định vị: GPS, QZSS, Galileo, GLONASS, GNSS, BDS;Kết nối: Bluetooth v5.4',
'Xiaomi Smart Band 10 Pro sử dụng màn hình AMOLED để hiển thị thời gian, thông báo và tiến độ vận động. Bạn có thể theo dõi số bước trong ngày và xem lại các buổi tập trên điện thoại đã ghép nối.' FROM brands WHERE name='Xiaomi';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 569,'Huawei Band 11 Pro','AK-569',230,id,1440000,'/catalog/569-1.webp','/catalog/569-2.webp,/catalog/569-3.webp','https://www.thegioididong.com/dong-ho-thong-minh/vong-deo-tay-thong-minh-huawei-band-11-pro-day-cao-su',
'Công nghệ màn hình: AMOLED;Kích thước màn hình: 1.62 inch;Độ phân giải: 286 x 482 pixels;Thời gian sử dụng pin: Khoảng 3 ngày (khi bật Always On Display), Khoảng 8 ngày (ở chế độ cơ bản);Chất liệu mặt: Kính cường lực;Chất liệu khung viền: Hợp kim nhôm;Chất liệu dây: Cao su;Chu vi cổ tay phù hợp: 13 - 21 cm;Chống nước / Kháng nước: Kháng nước 5 ATM (Tắm, đi mưa thoải mái);Ứng dụng quản lý: Huawei Health;Định vị: GNSS;Kết nối: Bluetooth v6.0',
'Huawei Band 11 Pro sử dụng màn hình AMOLED để hiển thị thời gian, thông báo và tiến độ vận động. Bạn có thể theo dõi số bước trong ngày và xem lại các buổi tập trên điện thoại đã ghép nối.' FROM brands WHERE name='Huawei';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 570,'Samsung Galaxy Fit3','AK-570',230,id,1070000,'/catalog/570-1.webp','/catalog/570-2.webp,/catalog/570-3.webp','https://www.thegioididong.com/dong-ho-thong-minh/samsung-galaxy-fit3',
'Công nghệ màn hình: AMOLED;Kích thước màn hình: 1.6 inch;Độ phân giải: 256 x 402 pixels;Thời gian sử dụng pin: Khoảng 13 ngày;Chất liệu mặt: Kính thường;Chất liệu khung viền: Nhôm;Chất liệu dây: Silicone;Chống nước / Kháng nước: Kháng nước 5 ATM (Tắm, bơi vùng nước nông);Ứng dụng quản lý: Galaxy Wearable, Samsung Health;Kết nối: Bluetooth v5.3',
'Samsung Galaxy Fit3 sử dụng màn hình AMOLED để hiển thị thời gian, thông báo và tiến độ vận động. Bạn có thể theo dõi số bước trong ngày và xem lại các buổi tập trên điện thoại đã ghép nối.' FROM brands WHERE name='Samsung';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 571,'Huawei Band 9','AK-571',230,id,1070000,'/catalog/571-1.webp','/catalog/571-2.webp,/catalog/571-3.webp','https://www.thegioididong.com/dong-ho-thong-minh/huawei-band-9',
'Công nghệ màn hình: AMOLED;Kích thước màn hình: 1.47 inch;Độ phân giải: 194 x 368 pixels;Thời gian sử dụng pin: Khoảng 14 ngày (thời gian sử dụng tối đa), Khoảng 3 ngày (khi bật Always On Display);Chất liệu mặt: Kính cường lực;Chất liệu khung viền: Nhựa;Chất liệu dây: Cao su;Chu vi cổ tay phù hợp: 14 - 21 cm;Chống nước / Kháng nước: Chống nước 5 ATM - ISO 22810:2010 (Tắm, bơi vùng nước nông);Ứng dụng quản lý: Huawei Health;Kết nối: Bluetooth v5.0',
'Huawei Band 9 sử dụng màn hình AMOLED để hiển thị thời gian, thông báo và tiến độ vận động. Bạn có thể theo dõi số bước trong ngày và xem lại các buổi tập trên điện thoại đã ghép nối.' FROM brands WHERE name='Huawei';

INSERT INTO products(id,name,sku,category_id,brand_id,price,image,gallery,source_url,specs,description)
SELECT 572,'Xiaomi Smart Band 10','AK-572',230,id,990000,'/catalog/572-1.webp','/catalog/572-2.webp,/catalog/572-3.webp','https://www.mi.com/global/product/xiaomi-smart-band-10/specs/',
'Màn hình: AMOLED 1,72 inch;Độ phân giải: 212 × 520;Độ sáng HBM: 1500 nit;Pin: 233 mAh;Khối lượng thân: 15,95 g;Kích thước: 46,57 × 22,54 × 10,95 mm;Cảm biến: Gia tốc, con quay hồi chuyển, la bàn',
'Xiaomi Smart Band 10 sử dụng màn hình AMOLED 1,72 inch để hiển thị thời gian, thông báo và tiến độ vận động. Bạn có thể theo dõi số bước trong ngày và xem lại các buổi tập trên điện thoại đã ghép nối.' FROM brands WHERE name='Xiaomi';

SELECT setval('products_id_seq', greatest(572,(SELECT last_value FROM products_id_seq)));
INSERT INTO offers(product_id,percent,ends_at)
SELECT id,10,now()+interval '17 days' FROM products
WHERE id IN (401,408,415,426,447,460,479,486,498,513,540,567);
