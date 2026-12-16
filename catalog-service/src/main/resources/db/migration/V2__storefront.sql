INSERT INTO categories(id,name) VALUES (101,'Máy ảnh'),(102,'Gaming'),(103,'Gia dụng'),(104,'Đồng hồ');
INSERT INTO brands(id,name) VALUES (101,'Optix'),(102,'Vega'),(103,'Lumo');
INSERT INTO products(id,name,sku,category_id,brand_id,price,image,specs) VALUES
(101,'Optix X7 Pro','OX7',101,101,25990000,'17','Cảm biến: Full Frame;Độ phân giải: 33 MP;Video: 4K'),
(102,'Optix Retro S','ORS',101,101,15490000,'18','Cảm biến: APS-C;Độ phân giải: 24 MP;Video: 4K'),
(103,'Optix Action 5','OA5',101,101,5490000,'19','Video: 4K;Chống nước: 10 m'),
(104,'Drone Optix Mini','ODM',101,101,8290000,'20','Video: 4K;Thời gian bay: 30 phút'),
(105,'Tay cầm Vega V5','VV5',102,102,1490000,'21','Kết nối: Bluetooth;Pin: 12 giờ'),
(106,'Chuột Vega RGB','VRG',102,102,690000,'22','Độ nhạy: 16000 DPI;Kết nối: USB'),
(107,'Tai nghe Sonic Play','SPL',102,3,1690000,'23','Kết nối: USB;Âm thanh: 7.1'),
(108,'Vega Pocket OLED','VP8',102,102,8990000,'24','Màn hình: OLED 7 inch;Bộ nhớ: 256 GB'),
(109,'Máy lọc khí Lumo Air','LAR',103,103,2890000,'25','Diện tích: 40 m²;Bộ lọc: HEPA'),
(110,'Nồi chiên Lumo 6L','L6L',103,103,1890000,'26','Công suất: 1800 W;Dung tích: 6 lít'),
(111,'Robot hút bụi Lumo R2','LR2',103,103,6490000,'27','Lực hút: 5000 Pa;Pin: 180 phút'),
(112,'Máy pha cà phê Lumo','LCF',103,103,5290000,'28','Áp suất: 15 bar;Dung tích: 1,5 lít'),
(113,'Aster Watch Sport','AWS',104,1,4490000,'29','Màn hình: AMOLED;Pin: 48 giờ;Màu: Xanh'),
(114,'Orion Watch Pro','OWP',104,2,5990000,'30','Màn hình: AMOLED;Pin: 72 giờ;Màu: Đen'),
(115,'Aster Watch Lite','AWL',104,1,2790000,'31','Màn hình: LCD;Pin: 36 giờ;Màu: Kem'),
(116,'Vòng tay Forma Fit','FFT',104,5,990000,'32','Màn hình: OLED;Pin: 14 ngày;Màu: Tím');
SELECT setval('products_id_seq',greatest((select max(id) from products),(select last_value from products_id_seq)));
SELECT setval('brands_id_seq',greatest((select max(id) from brands),(select last_value from brands_id_seq)));
SELECT setval('categories_id_seq',greatest((select max(id) from categories),(select last_value from categories_id_seq)));
CREATE TABLE offers(product_id bigint PRIMARY KEY REFERENCES products, percent int NOT NULL CHECK(percent between 1 and 90), ends_at timestamptz NOT NULL);
INSERT INTO offers SELECT id,CASE WHEN id=12 THEN 25 WHEN id IN (3,105,110) THEN 20 ELSE 10 END,now()+interval '17 days'
FROM products WHERE id IN (3,5,7,12,15,105,110,114);
CREATE TABLE ratings(product_id bigint REFERENCES products,customer_id bigint,stars int NOT NULL CHECK(stars BETWEEN 1 AND 5),PRIMARY KEY(product_id,customer_id));
-- Demo votes use negative identifiers, outside the real account sequence.
INSERT INTO ratings SELECT id,-n,CASE WHEN (id+n)%5=0 THEN 4 ELSE 5 END FROM products CROSS JOIN generate_series(1,5) n;
CREATE VIEW storefront AS
 SELECT p.id,p.name,p.sku,p.category_id,p.brand_id,p.image,p.specs,p.active,p.price AS list_price,
 round(p.price*(100-coalesce(o.percent,0))/100.0)::bigint AS price,o.percent,o.ends_at,
 (select round(avg(stars),1) from ratings r where r.product_id=p.id) AS rating
 FROM products p LEFT JOIN offers o ON o.product_id=p.id AND o.ends_at>now();
