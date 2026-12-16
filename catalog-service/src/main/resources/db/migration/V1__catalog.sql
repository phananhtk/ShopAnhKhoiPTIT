CREATE TABLE categories(id bigserial PRIMARY KEY,name text UNIQUE NOT NULL);
CREATE TABLE brands(id bigserial PRIMARY KEY,name text UNIQUE NOT NULL);
CREATE TABLE products(
 id bigserial PRIMARY KEY, name text NOT NULL,sku text UNIQUE NOT NULL,
 category_id bigint NOT NULL REFERENCES categories,brand_id bigint NOT NULL REFERENCES brands,
 price bigint NOT NULL CHECK(price>0), image text NOT NULL,specs text NOT NULL,active boolean NOT NULL DEFAULT true
);
INSERT INTO categories(name) VALUES ('Điện thoại'),('Laptop'),('Màn hình'),('Âm thanh'),('Phụ kiện');
INSERT INTO brands(name) VALUES ('Aster'),('Orion'),('Sonic'),('Vista'),('Forma');
INSERT INTO products(name,sku,category_id,brand_id,price,image,specs) VALUES
('Aster X Pro Max 256GB','AXP',1,1,28990000,'1','Màn hình: OLED 6.9 inch;RAM: 12 GB;Camera: 48 MP'),
('Orion Air 14 M4','OA14',2,2,23990000,'2','Màn hình: 14 inch;RAM: 16 GB;SSD: 512 GB'),
('Sonic Air Max','SAM',4,3,3490000,'3','Kết nối: Bluetooth 5.3;Thời lượng pin: 40 giờ;Chống ồn: Chủ động ANC'),
('Vista UltraView 27” 4K','VU27',3,4,6990000,'4','Tấm nền: IPS;Độ phân giải: 3840 × 2160;Tần số: 120 Hz'),
('Chuột Forma Mini','FM',5,5,490000,'5','Kết nối: Bluetooth;Độ nhạy: 1600 DPI'),
('Orion Nova S 128GB','ONS',1,2,9990000,'6','Màn hình: AMOLED 6.4 inch;RAM: 8 GB;Pin: 5000 mAh'),
('Sonic Buds Pro','SBP',4,3,1990000,'7','Chống ồn: ANC;Pin: 24 giờ kèm hộp'),
('Orion Blade 16','OB16',2,2,32990000,'8','RAM: 32 GB;SSD: 1 TB;Màn hình: 165 Hz'),
('Vista Studio 24”','VS24',3,4,3490000,'9','Tấm nền: IPS;Độ phân giải: Full HD'),
('Bàn phím Forma K68','FK68',5,5,1290000,'10','Số phím: 68;Switch: Linear'),
('Aster X 128GB','AX',1,1,15990000,'11','Màn hình: 6.1 inch;RAM: 8 GB'),
('Loa Sonic Beat','SB',4,3,1490000,'12','Công suất: 30 W;Pin: 12 giờ'),
('Aster Book Rose','ABR',2,1,18990000,'13','RAM: 16 GB;SSD: 256 GB'),
('Vista Fire 32”','VF32',3,4,8490000,'14','Tần số: 180 Hz;Độ phân giải: QHD'),
('Pin dự phòng Forma P20','FP20',5,5,690000,'15','Dung lượng: 20000 mAh;Công suất: 30 W'),
('Orion Nova Lite','ONL',1,2,6490000,'16','RAM: 6 GB;Pin: 4500 mAh');
