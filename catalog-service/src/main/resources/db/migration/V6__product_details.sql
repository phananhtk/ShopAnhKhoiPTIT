-- Update only seed content that has not been edited in the admin console.
-- Old image paths remain available to earlier saved carts.

UPDATE products SET
  image = CASE WHEN image='/catalog/301-1.webp' AND gallery='/catalog/301-2.webp' THEN '/catalog/301-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/301-1.webp' AND gallery='/catalog/301-2.webp' THEN '/catalog/301-2.webp,/catalog/views/301-3.webp,/catalog/views/301-4.webp,/catalog/views/301-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Socket: AM4;Kiến trúc: Zen 3;Số nhân: 6;Số luồng: 12;Xung cơ bản: 3,6 GHz;Boost tối đa: 4,6 GHz;Cache L3: 16 MB;Bộ nhớ: DDR4;TDP: 65 W;Đồ họa: Radeon tích hợp' THEN 'Socket: AM4;Kiến trúc: Zen 3;Số nhân: 6;Số luồng: 12;Xung cơ bản: 3,6 GHz;Boost tối đa: 4,6 GHz;Cache L3: 16 MB;Bộ nhớ: DDR4;TDP: 65 W;Đồ họa: Radeon tích hợp;Tiến trình: 7 nm;Cache L2: 3 MB;Kênh bộ nhớ: 2;PCI Express: 3.0;Tốc độ RAM tiêu chuẩn: DDR4-3200' ELSE specs END,
  description = CASE WHEN description='Đồ họa Radeon tích hợp giúp bạn dựng một bộ máy làm việc mà chưa cần mua card rời. Sáu nhân xử lý có thể chạy song song trình duyệt, cuộc họp video và bảng tính.

Chọn bo mạch AM4 có cổng xuất hình và BIOS hỗ trợ 5600GT. Hai thanh DDR4 chạy kênh đôi sẽ giúp đồ họa tích hợp có thêm băng thông.' THEN 'Đồ họa Radeon tích hợp giúp bạn dựng một bộ máy làm việc mà chưa cần mua card rời. Sáu nhân xử lý có thể chạy song song trình duyệt, cuộc họp video và bảng tính.

Chọn bo mạch AM4 có cổng xuất hình và BIOS hỗ trợ 5600GT. Hai thanh DDR4 chạy kênh đôi sẽ giúp đồ họa tích hợp có thêm băng thông.

Khi nâng cấp máy cũ, hãy tra danh sách CPU được hỗ trợ theo đúng phiên bản bo mạch và BIOS. Bộ nhớ đệm L3 giữ dữ liệu thường dùng gần các nhân xử lý, còn TDP là thông số cần đối chiếu khi chọn tản nhiệt.' ELSE description END
WHERE id=301 AND sku='AK-301';

UPDATE products SET
  image = CASE WHEN image='/catalog/302-1.webp' AND gallery='/catalog/302-2.webp' THEN '/catalog/302-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/302-1.webp' AND gallery='/catalog/302-2.webp' THEN '/catalog/views/302-2.webp,/catalog/views/302-3.webp,/catalog/views/302-4.webp,/catalog/views/302-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Socket: AM4;Kiến trúc: Zen 3;Số nhân: 8;Số luồng: 16;Xung cơ bản: 3 GHz;Boost tối đa: 4,1 GHz;Cache L3: 96 MB;Bộ nhớ: DDR4;TDP: 105 W;Đồ họa: Cần card rời' THEN 'Socket: AM4;Kiến trúc: Zen 3;Số nhân: 8;Số luồng: 16;Xung cơ bản: 3 GHz;Boost tối đa: 4,1 GHz;Cache L3: 96 MB;Bộ nhớ: DDR4;TDP: 105 W;Đồ họa: Cần card rời;Tiến trình: 7 nm;Cache L2: 4 MB;Kênh bộ nhớ: 2;PCI Express: 4.0;Tốc độ RAM tiêu chuẩn: DDR4-3200' ELSE specs END,
  description = CASE WHEN description='Bộ nhớ đệm L3 96 MB giúp CPU giữ lại nhiều dữ liệu của trò chơi, giảm số lần phải truy cập RAM. Đây là lựa chọn nâng cấp đáng cân nhắc cho máy AM4 đang có sẵn card đồ họa.

Kiểm tra danh sách CPU được bo mạch hỗ trợ và chuẩn bị tản nhiệt phù hợp với mức TDP 105 W.' THEN 'Bộ nhớ đệm L3 96 MB giúp CPU giữ lại nhiều dữ liệu của trò chơi, giảm số lần phải truy cập RAM. Đây là lựa chọn nâng cấp đáng cân nhắc cho máy AM4 đang có sẵn card đồ họa.

Kiểm tra danh sách CPU được bo mạch hỗ trợ và chuẩn bị tản nhiệt phù hợp với mức TDP 105 W.

Khi nâng cấp máy cũ, hãy tra danh sách CPU được hỗ trợ theo đúng phiên bản bo mạch và BIOS. Bộ nhớ đệm L3 giữ dữ liệu thường dùng gần các nhân xử lý, còn TDP là thông số cần đối chiếu khi chọn tản nhiệt.' ELSE description END
WHERE id=302 AND sku='AK-302';

UPDATE products SET
  image = CASE WHEN image='/catalog/303-1.webp' AND gallery='/catalog/303-2.webp,/catalog/303-3.webp' THEN '/catalog/303-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/303-1.webp' AND gallery='/catalog/303-2.webp,/catalog/303-3.webp' THEN '/catalog/303-2.webp,/catalog/303-3.webp,/catalog/views/303-4.webp,/catalog/views/303-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='GPU: RTX 5060 Ti;Bộ nhớ: 16 GB;Loại RAM: GDDR7;Bus bộ nhớ: 128 bit;Nhân CUDA: 4608;Kết nối: PCIe 5.0;Quạt: 3;Màu: Đen' THEN 'GPU: RTX 5060 Ti;Bộ nhớ: 16 GB;Loại RAM: GDDR7;Bus bộ nhớ: 128 bit;Nhân CUDA: 4608;Kết nối: PCIe 5.0;Quạt: 3;Màu: Đen;API đồ họa: DirectX 12 Ultimate;Xung nhịp GPU Boost: 2535 Mhz;Tốc độ bộ nhớ: 28 Gbps' ELSE specs END,
  description = CASE WHEN description='Bộ nhớ GDDR7 16 GB dành không gian cho bộ vân bề mặt độ phân giải cao và cảnh 3D phức tạp. Ba quạt trải dọc thân card để đẩy khí qua cụm lá tản nhiệt.

Đo khoảng trống từ khe PCIe đến quạt mặt trước, đặc biệt khi thùng máy đã lắp két nước.' THEN 'Bộ nhớ GDDR7 16 GB dành không gian cho bộ vân bề mặt độ phân giải cao và cảnh 3D phức tạp. Ba quạt trải dọc thân card để đẩy khí qua cụm lá tản nhiệt.

Đo khoảng trống từ khe PCIe đến quạt mặt trước, đặc biệt khi thùng máy đã lắp két nước.

Kết cấu có độ chi tiết cao chiếm nhiều VRAM. Nếu trò chơi bị khựng khi chuyển cảnh, hãy thử giảm chất lượng kết cấu trước khi giảm độ phân giải. Khi lắp card, cần chừa khoảng trống cho dây cấp nguồn và quạt hút gió.' ELSE description END
WHERE id=303 AND sku='AK-303';

UPDATE products SET
  image = CASE WHEN image='/catalog/304-1.webp' AND gallery='/catalog/304-2.webp' THEN '/catalog/304-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/304-1.webp' AND gallery='/catalog/304-2.webp' THEN '/catalog/304-2.webp,/catalog/views/304-3.webp,/catalog/views/304-4.webp,/catalog/views/304-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='GPU: RTX 5060 Ti;Bộ nhớ: 16 GB;Loại RAM: GDDR7;Bus bộ nhớ: 128 bit;Nhân CUDA: 4608;Quạt: 2;Công suất: 180 W;Màu: Đen' THEN 'GPU: RTX 5060 Ti;Bộ nhớ: 16 GB;Loại RAM: GDDR7;Bus bộ nhớ: 128 bit;Nhân CUDA: 4608;Quạt: 2;Công suất: 180 W;Màu: Đen;API đồ họa: DirectX 12 Ultimate;Xung nhịp GPU Boost: 2602 Mhz' ELSE specs END,
  description = CASE WHEN description='Thiết kế hai quạt dành cho người cần card gọn mà vẫn muốn giữ dung lượng bộ nhớ 16 GB. Mặt sau có tấm che bảo vệ bảng mạch.

Khi chọn nguồn, hãy cộng cả mức tiêu thụ của CPU và các linh kiện khác vào công suất của card.' THEN 'Thiết kế hai quạt dành cho người cần card gọn mà vẫn muốn giữ dung lượng bộ nhớ 16 GB. Mặt sau có tấm che bảo vệ bảng mạch.

Khi chọn nguồn, hãy cộng cả mức tiêu thụ của CPU và các linh kiện khác vào công suất của card.

Kết cấu có độ chi tiết cao chiếm nhiều VRAM. Nếu trò chơi bị khựng khi chuyển cảnh, hãy thử giảm chất lượng kết cấu trước khi giảm độ phân giải. Khi lắp card, cần chừa khoảng trống cho dây cấp nguồn và quạt hút gió.' ELSE description END
WHERE id=304 AND sku='AK-304';

UPDATE products SET
  image = CASE WHEN image='/catalog/305-1.webp' AND gallery='/catalog/305-2.webp' THEN '/catalog/305-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/305-1.webp' AND gallery='/catalog/305-2.webp' THEN '/catalog/305-2.webp,/catalog/views/305-3.webp,/catalog/views/305-4.webp,/catalog/views/305-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Socket: AM4;Chipset: B550;Kích thước: Micro ATX;Bộ nhớ: DDR4;Khe RAM: 4;Khe M.2: 2;Mạng không dây: Wi-Fi;Màu: Đen' THEN 'Socket: AM4;Chipset: B550;Kích thước: Micro ATX;Bộ nhớ: DDR4;Khe RAM: 4;Khe M.2: 2;Mạng không dây: Wi-Fi;Màu: Đen;Kiểu bộ nhớ: DIMM máy bàn;Số khe M.2: 2 khe;Khe RAM tối đa: 4 khe' ELSE specs END,
  description = CASE WHEN description='Bo mạch Micro ATX có Wi-Fi tích hợp, thuận tiện khi góc làm việc xa bộ phát mạng. Hai khe M.2 cho phép tách ổ hệ điều hành và ổ dữ liệu.

Bạn có thể bắt đầu với hai thanh DDR4 và dành hai khe còn lại để mở rộng sau này.' THEN 'Bo mạch Micro ATX có Wi-Fi tích hợp, thuận tiện khi góc làm việc xa bộ phát mạng. Hai khe M.2 cho phép tách ổ hệ điều hành và ổ dữ liệu.

Bạn có thể bắt đầu với hai thanh DDR4 và dành hai khe còn lại để mở rộng sau này.

Socket quyết định dòng CPU có thể lắp, còn chuẩn bộ nhớ quyết định loại thanh RAM. Nếu dự định bổ sung ổ SSD, hãy kiểm tra số khe M.2 còn trống sau khi lắp card đồ họa và tản nhiệt.' ELSE description END
WHERE id=305 AND sku='AK-305';

UPDATE products SET
  image = CASE WHEN image='/catalog/306-1.webp' AND gallery='/catalog/306-2.webp,/catalog/306-3.webp' THEN '/catalog/306-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/306-1.webp' AND gallery='/catalog/306-2.webp,/catalog/306-3.webp' THEN '/catalog/306-2.webp,/catalog/306-3.webp,/catalog/views/306-4.webp,/catalog/views/306-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Socket: AM4;Chipset: B550;Kích thước: Micro ATX;Bộ nhớ: DDR4;Khe RAM: 4;Khe M.2: 2;Dòng CPU: AMD Ryzen;Màu: Đen' THEN 'Socket: AM4;Chipset: B550;Kích thước: Micro ATX;Bộ nhớ: DDR4;Khe RAM: 4;Khe M.2: 2;Dòng CPU: AMD Ryzen;Màu: Đen;Kiểu bộ nhớ: DIMM máy bàn;Số khe M.2: 2 khe;Khe RAM tối đa: 4 khe' ELSE specs END,
  description = CASE WHEN description='Bốn khe RAM và hai vị trí gắn SSD M.2 nằm trên một bo mạch nhỏ gọn. Cấu hình này phù hợp cho máy bàn Ryzen vừa dùng học tập vừa xử lý ảnh.

Đối chiếu đời Ryzen với phiên bản BIOS. Để dùng cổng hình trên bo mạch, CPU phải có đồ họa tích hợp.' THEN 'Bốn khe RAM và hai vị trí gắn SSD M.2 nằm trên một bo mạch nhỏ gọn. Cấu hình này phù hợp cho máy bàn Ryzen vừa dùng học tập vừa xử lý ảnh.

Đối chiếu đời Ryzen với phiên bản BIOS. Để dùng cổng hình trên bo mạch, CPU phải có đồ họa tích hợp.

Socket quyết định dòng CPU có thể lắp, còn chuẩn bộ nhớ quyết định loại thanh RAM. Nếu dự định bổ sung ổ SSD, hãy kiểm tra số khe M.2 còn trống sau khi lắp card đồ họa và tản nhiệt.' ELSE description END
WHERE id=306 AND sku='AK-306';

UPDATE products SET
  image = CASE WHEN image='/catalog/307-1.webp' AND gallery='/catalog/307-2.webp,/catalog/307-3.webp' THEN '/catalog/307-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/307-1.webp' AND gallery='/catalog/307-2.webp,/catalog/307-3.webp' THEN '/catalog/307-2.webp,/catalog/307-3.webp,/catalog/views/307-4.webp,/catalog/views/307-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Dung lượng: 16 GB;Bộ nhớ: DDR4;Tốc độ: 3200 MT/s;Cấu hình: 1 × 16 GB;Độ trễ: CL16;Điện áp XMP: 1,35 V;Mã linh kiện: CMK16GX4M1E3200C16;Màu: Đen' THEN 'Dung lượng: 16 GB;Bộ nhớ: DDR4;Tốc độ: 3200 MT/s;Cấu hình: 1 × 16 GB;Độ trễ: CL16;Điện áp XMP: 1,35 V;Mã linh kiện: CMK16GX4M1E3200C16;Màu: Đen;Số chân: 288;Thiết bị: Máy tính để bàn;Số lượng thanh: 1 thanh' ELSE specs END,
  description = CASE WHEN description='Thanh RAM có tản nhiệt thấp, thuận tiện khi lắp cạnh bộ tản CPU lớn. Dung lượng 16 GB trên một khe giúp giữ lại vị trí trống để nâng cấp.

Để đạt tốc độ công bố, kiểm tra khả năng hỗ trợ cấu hình XMP của CPU và bo mạch.' THEN 'Thanh RAM có tản nhiệt thấp, thuận tiện khi lắp cạnh bộ tản CPU lớn. Dung lượng 16 GB trên một khe giúp giữ lại vị trí trống để nâng cấp.

Để đạt tốc độ công bố, kiểm tra khả năng hỗ trợ cấu hình XMP của CPU và bo mạch.

Với hai thanh RAM, hãy ưu tiên cặp khe được chỉ định trong sách hướng dẫn bo mạch để chạy hai kênh. Nếu lắp thêm RAM vào máy cũ, nên đối chiếu cả độ trễ và điện áp của hai bộ.' ELSE description END
WHERE id=307 AND sku='AK-307';

UPDATE products SET
  image = CASE WHEN image='/catalog/308-1.webp' AND gallery='/catalog/308-2.webp,/catalog/308-3.webp' THEN '/catalog/308-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/308-1.webp' AND gallery='/catalog/308-2.webp,/catalog/308-3.webp' THEN '/catalog/308-2.webp,/catalog/308-3.webp,/catalog/views/308-4.webp,/catalog/views/308-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Dung lượng: 32 GB;Bộ nhớ: DDR5;Tốc độ: 5200 MT/s;Cấu hình: 2 × 16 GB;Độ trễ: CL40;Đèn: RGB;Màu: Trắng;Mã linh kiện: F5-5200J4040A16GX2-RM5RW' THEN 'Dung lượng: 32 GB;Bộ nhớ: DDR5;Tốc độ: 5200 MT/s;Cấu hình: 2 × 16 GB;Độ trễ: CL40;Đèn: RGB;Màu: Trắng;Mã linh kiện: F5-5200J4040A16GX2-RM5RW;Số chân: 288;Thiết bị: Máy tính để bàn' ELSE specs END,
  description = CASE WHEN description='Hai thanh RAM màu trắng có dải sáng RGB trên cạnh trên. Bộ nhớ 32 GB phù hợp cho dự án chỉnh ảnh nhiều lớp và chạy máy ảo.

Bộ này chỉ lắp được trên bo mạch DDR5. Dùng cặp khe được chỉ định trong hướng dẫn bo mạch để chạy hai kênh.' THEN 'Hai thanh RAM màu trắng có dải sáng RGB trên cạnh trên. Bộ nhớ 32 GB phù hợp cho dự án chỉnh ảnh nhiều lớp và chạy máy ảo.

Bộ này chỉ lắp được trên bo mạch DDR5. Dùng cặp khe được chỉ định trong hướng dẫn bo mạch để chạy hai kênh.

Với hai thanh RAM, hãy ưu tiên cặp khe được chỉ định trong sách hướng dẫn bo mạch để chạy hai kênh. Nếu lắp thêm RAM vào máy cũ, nên đối chiếu cả độ trễ và điện áp của hai bộ.' ELSE description END
WHERE id=308 AND sku='AK-308';

UPDATE products SET
  image = CASE WHEN image='/catalog/309-1.webp' AND gallery='/catalog/309-2.webp,/catalog/309-3.webp' THEN '/catalog/309-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/309-1.webp' AND gallery='/catalog/309-2.webp,/catalog/309-3.webp' THEN '/catalog/309-2.webp,/catalog/309-3.webp,/catalog/views/309-4.webp,/catalog/views/309-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Dung lượng: 2 TB;Kết nối: PCIe 4.0 x4;Giao thức: NVMe;Kích thước: M.2 2280;Đọc tuần tự: 7450 MB/s;Ghi tuần tự: 6900 MB/s;NAND: TLC;Mã linh kiện: MZ-V9P2T0BW' THEN 'Dung lượng: 2 TB;Kết nối: PCIe 4.0 x4;Giao thức: NVMe;Kích thước: M.2 2280;Đọc tuần tự: 7450 MB/s;Ghi tuần tự: 6900 MB/s;NAND: TLC;Mã linh kiện: MZ-V9P2T0BW;Loại ổ: SSD;Loại chip nhớ: TLC (Triple-Level Cell)' ELSE specs END,
  description = CASE WHEN description='Ổ SSD 2 TB có thể chứa cả thư viện trò chơi lẫn các dự án video. Tốc độ đọc tuần tự cao hữu ích khi di chuyển các tệp nguồn lớn.

Khe M.2 cần hỗ trợ PCIe Gen 4 x4 để khai thác tốc độ tối đa. Hiệu năng thực tế thay đổi theo nhiệt độ và dung lượng trống.' THEN 'Ổ SSD 2 TB có thể chứa cả thư viện trò chơi lẫn các dự án video. Tốc độ đọc tuần tự cao hữu ích khi di chuyển các tệp nguồn lớn.

Khe M.2 cần hỗ trợ PCIe Gen 4 x4 để khai thác tốc độ tối đa. Hiệu năng thực tế thay đổi theo nhiệt độ và dung lượng trống.

Tốc độ tuần tự có ý nghĩa rõ nhất khi sao chép tệp lớn như video. Tốc độ mở phần mềm còn tùy vào khả năng đọc nhiều tệp nhỏ. Nên giữ lại một phần dung lượng trống cho bộ nhớ đệm và các bản cập nhật.' ELSE description END
WHERE id=309 AND sku='AK-309';

UPDATE products SET
  image = CASE WHEN image='/catalog/310-1.webp' AND gallery='/catalog/310-2.webp,/catalog/310-3.webp' THEN '/catalog/310-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/310-1.webp' AND gallery='/catalog/310-2.webp,/catalog/310-3.webp' THEN '/catalog/310-2.webp,/catalog/310-3.webp,/catalog/views/310-4.webp,/catalog/views/310-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Dung lượng: 1 TB;Kết nối: PCIe 4.0 x4;Giao thức: NVMe;Kích thước: M.2 2280;Đọc tuần tự: 6000 MB/s;Ghi tuần tự: 4000 MB/s;NAND: 3D;Loại ổ: SSD' THEN 'Dung lượng: 1 TB;Kết nối: PCIe 4.0 x4;Giao thức: NVMe;Kích thước: M.2 2280;Đọc tuần tự: 6000 MB/s;Ghi tuần tự: 4000 MB/s;NAND: 3D;Loại ổ: SSD;Loại chip nhớ: 3D NAND;Trọng lượng: 7 g (Tất cả các mức dung lượng)' ELSE specs END,
  description = CASE WHEN description='NV3 gắn trực tiếp vào khe M.2 mà không cần dây nguồn hay dây dữ liệu. Dung lượng 1 TB phù hợp cho hệ điều hành, ứng dụng và thư mục làm việc.

Kiểm tra máy có khe NVMe dài 80 mm. Một số khe M.2 đời cũ chỉ nhận ổ SATA.' THEN 'NV3 gắn trực tiếp vào khe M.2 mà không cần dây nguồn hay dây dữ liệu. Dung lượng 1 TB phù hợp cho hệ điều hành, ứng dụng và thư mục làm việc.

Kiểm tra máy có khe NVMe dài 80 mm. Một số khe M.2 đời cũ chỉ nhận ổ SATA.

Tốc độ tuần tự có ý nghĩa rõ nhất khi sao chép tệp lớn như video. Tốc độ mở phần mềm còn tùy vào khả năng đọc nhiều tệp nhỏ. Nên giữ lại một phần dung lượng trống cho bộ nhớ đệm và các bản cập nhật.' ELSE description END
WHERE id=310 AND sku='AK-310';

UPDATE products SET
  image = CASE WHEN image='/catalog/311-1.webp' AND gallery='/catalog/311-2.webp,/catalog/311-3.webp' THEN '/catalog/311-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/311-1.webp' AND gallery='/catalog/311-2.webp,/catalog/311-3.webp' THEN '/catalog/311-2.webp,/catalog/311-3.webp,/catalog/views/311-4.webp,/catalog/views/311-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Dung lượng: 2 TB;Kết nối: USB 3.0;Kích thước: 2,5 inch;Loại ổ: HDD di động;Nguồn điện: Qua USB;Mã linh kiện: STKM2000400;Màu: Đen' THEN 'Dung lượng: 2 TB;Kết nối: USB 3.0;Kích thước: 2,5 inch;Loại ổ: HDD di động;Nguồn điện: Qua USB;Mã linh kiện: STKM2000400;Màu: Đen;Giao tiếp dữ liệu: USB;Kiểu lắp đặt: Ngoài máy' ELSE specs END,
  description = CASE WHEN description='Ổ cứng di động nhận nguồn từ cổng USB, tiện mang theo khi sao lưu máy tính ở nhiều địa điểm. Bề mặt vỏ có các đường vân chéo.

Đợi quá trình sao chép hoàn tất và ngắt kết nối an toàn trước khi cất ổ vào túi.' THEN 'Ổ cứng di động nhận nguồn từ cổng USB, tiện mang theo khi sao lưu máy tính ở nhiều địa điểm. Bề mặt vỏ có các đường vân chéo.

Đợi quá trình sao chép hoàn tất và ngắt kết nối an toàn trước khi cất ổ vào túi.

Với ảnh và video, bạn có thể chia thư mục theo năm hoặc dự án để tìm lại nhanh hơn. Hãy duy trì thêm một bản sao riêng cho những dữ liệu quan trọng và định kỳ kiểm tra khả năng mở tệp.' ELSE description END
WHERE id=311 AND sku='AK-311';

UPDATE products SET
  image = CASE WHEN image='/catalog/312-1.webp' AND gallery='/catalog/312-2.webp' THEN '/catalog/312-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/312-1.webp' AND gallery='/catalog/312-2.webp' THEN '/catalog/312-2.webp,/catalog/views/312-3.webp,/catalog/views/312-4.webp,/catalog/views/312-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Dung lượng: 4 TB;Kết nối: SATA III;Kích thước: 3,5 inch;Tốc độ quay: 7200 vòng/phút;Bộ đệm: 256 MB;Mã linh kiện: ST4000DX005;Loại ổ: HDD gắn trong' THEN 'Dung lượng: 4 TB;Kết nối: SATA III;Kích thước: 3,5 inch;Tốc độ quay: 7200 vòng/phút;Bộ đệm: 256 MB;Mã linh kiện: ST4000DX005;Loại ổ: HDD gắn trong;Giao tiếp dữ liệu: SATA 6 Gb/s;Kiểu lắp đặt: Trong máy' ELSE specs END,
  description = CASE WHEN description='FireCuda dành cho máy bàn cần lưu nhiều bản cài trò chơi và video. Ổ quay 7200 vòng mỗi phút có thể dùng song song với SSD khởi động.

Cần một khay 3,5 inch, một cổng SATA trên bo mạch và đầu nguồn SATA còn trống.' THEN 'FireCuda dành cho máy bàn cần lưu nhiều bản cài trò chơi và video. Ổ quay 7200 vòng mỗi phút có thể dùng song song với SSD khởi động.

Cần một khay 3,5 inch, một cổng SATA trên bo mạch và đầu nguồn SATA còn trống.

Với ảnh và video, bạn có thể chia thư mục theo năm hoặc dự án để tìm lại nhanh hơn. Hãy duy trì thêm một bản sao riêng cho những dữ liệu quan trọng và định kỳ kiểm tra khả năng mở tệp.' ELSE description END
WHERE id=312 AND sku='AK-312';

UPDATE products SET
  image = CASE WHEN image='/catalog/313-1.webp' AND gallery='/catalog/313-2.webp,/catalog/313-3.webp' THEN '/catalog/313-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/313-1.webp' AND gallery='/catalog/313-2.webp,/catalog/313-3.webp' THEN '/catalog/313-2.webp,/catalog/313-3.webp,/catalog/views/313-4.webp,/catalog/views/313-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Công suất: 650 W;Hiệu suất: 80 Plus Bronze;Kích thước: ATX;Dây nguồn: Gắn liền;Đầu vào: 100–240 V;Quạt: 120 mm;Màu: Đen' THEN 'Công suất: 650 W;Hiệu suất: 80 Plus Bronze;Kích thước: ATX;Dây nguồn: Gắn liền;Đầu vào: 100–240 V;Quạt: 120 mm;Màu: Đen;Kiểu lắp: ATX;Làm mát: Quạt chủ động' ELSE specs END,
  description = CASE WHEN description='Bộ nguồn ATX cấp điện cho dàn máy có card đồ họa rời. Dây gắn liền giúp bạn nhận biết ngay các đầu cấp điện có sẵn khi lắp máy.

Hãy chừa chỗ phía sau khay bo mạch để bó gọn các dây chưa dùng và giữ lối gió thông thoáng.' THEN 'Bộ nguồn ATX cấp điện cho dàn máy có card đồ họa rời. Dây gắn liền giúp bạn nhận biết ngay các đầu cấp điện có sẵn khi lắp máy.

Hãy chừa chỗ phía sau khay bo mạch để bó gọn các dây chưa dùng và giữ lối gió thông thoáng.

Khi chọn nguồn, hãy tính cả CPU, card đồ họa, ổ đĩa và quạt. Chứng nhận hiệu suất cho biết mức chuyển đổi điện năng ở các mức tải, còn số đầu cắm quyết định thiết bị nào có thể kết nối.' ELSE description END
WHERE id=313 AND sku='AK-313';

UPDATE products SET
  image = CASE WHEN image='/catalog/314-1.webp' AND gallery='/catalog/314-2.webp,/catalog/314-3.webp' THEN '/catalog/314-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/314-1.webp' AND gallery='/catalog/314-2.webp,/catalog/314-3.webp' THEN '/catalog/314-2.webp,/catalog/314-3.webp,/catalog/views/314-4.webp,/catalog/views/314-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Công suất: 650 W;Hiệu suất: 80 Plus Bronze;Kích thước: ATX;Dây nguồn: Gắn liền;Quạt: 120 mm;Đầu vào: 100–240 V;Mã linh kiện: CP-9020278-NA;Màu: Đen' THEN 'Công suất: 650 W;Hiệu suất: 80 Plus Bronze;Kích thước: ATX;Dây nguồn: Gắn liền;Quạt: 120 mm;Đầu vào: 100–240 V;Mã linh kiện: CP-9020278-NA;Màu: Đen;Kiểu lắp: ATX;Làm mát: Quạt chủ động;Phiên bản ATX12V: V2.31' ELSE specs END,
  description = CASE WHEN description='CX650 có quạt 120 mm và cáp bọc lưới màu đen. Công suất liên tục 650 W là mốc để tính nhu cầu cấp điện của cả hệ thống.

Đối chiếu số đầu EPS và PCIe với yêu cầu của bo mạch và card màn hình trước khi đặt mua.' THEN 'CX650 có quạt 120 mm và cáp bọc lưới màu đen. Công suất liên tục 650 W là mốc để tính nhu cầu cấp điện của cả hệ thống.

Đối chiếu số đầu EPS và PCIe với yêu cầu của bo mạch và card màn hình trước khi đặt mua.

Khi chọn nguồn, hãy tính cả CPU, card đồ họa, ổ đĩa và quạt. Chứng nhận hiệu suất cho biết mức chuyển đổi điện năng ở các mức tải, còn số đầu cắm quyết định thiết bị nào có thể kết nối.' ELSE description END
WHERE id=314 AND sku='AK-314';

UPDATE products SET
  image = CASE WHEN image='/catalog/315-1.webp' AND gallery='/catalog/315-2.webp,/catalog/315-3.webp' THEN '/catalog/315-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/315-1.webp' AND gallery='/catalog/315-2.webp,/catalog/315-3.webp' THEN '/catalog/315-2.webp,/catalog/315-3.webp,/catalog/views/315-4.webp,/catalog/views/315-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Kiểu dáng: Mid Tower;Bo mạch: ATX, Micro ATX, Mini ITX;Chất liệu: Thép và kính;Khoang máy: Hai khoang;Nguồn: ATX;Khối lượng: 13,1 kg;Màu: Trắng' THEN 'Kiểu dáng: Mid Tower;Bo mạch: ATX, Micro ATX, Mini ITX;Chất liệu: Thép và kính;Khoang máy: Hai khoang;Nguồn: ATX;Khối lượng: 13,1 kg;Màu: Trắng;Kích thước: 495 × 290 × 466 mm;Chiều dài GPU tối đa: 435 mm' ELSE specs END,
  description = CASE WHEN description='Mặt kính phía trước nối liền với mặt bên để bạn quan sát linh kiện từ hai phía. Khoang sau dành cho nguồn và dây cáp giữ phần trưng bày gọn gàng.

Tính cả chiều dày quạt khi bố trí két nước để tránh vướng đầu cấp điện và thanh RAM.' THEN 'Mặt kính phía trước nối liền với mặt bên để bạn quan sát linh kiện từ hai phía. Khoang sau dành cho nguồn và dây cáp giữ phần trưng bày gọn gàng.

Tính cả chiều dày quạt khi bố trí két nước để tránh vướng đầu cấp điện và thanh RAM.

Trước khi lắp, hãy đo chiều dài card đồ họa và chiều cao bộ tản nhiệt. Nếu đặt két nước ở mặt trước, cần tính cả độ dày của két và quạt vào khoảng trống dành cho card.' ELSE description END
WHERE id=315 AND sku='AK-315';

UPDATE products SET
  image = CASE WHEN image='/catalog/316-1.webp' AND gallery='/catalog/316-2.webp,/catalog/316-3.webp' THEN '/catalog/316-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/316-1.webp' AND gallery='/catalog/316-2.webp,/catalog/316-3.webp' THEN '/catalog/316-2.webp,/catalog/views/316-3.webp,/catalog/views/316-4.webp,/catalog/views/316-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Kiểu dáng: Mid Tower;Chất liệu: Thép và kính;Chiều dài GPU tối đa: 420 mm;Nguồn: ATX;Mặt trước: Lưới thoáng;Mã linh kiện: CC-9011211-WW;Màu: Trắng' THEN 'Kiểu dáng: Mid Tower;Chất liệu: Thép và kính;Chiều dài GPU tối đa: 420 mm;Nguồn: ATX;Mặt trước: Lưới thoáng;Mã linh kiện: CC-9011211-WW;Màu: Trắng;Kích thước case: 520 x 230 x 505 mm;Chiều cao tản CPU tối đa: 170 mm' ELSE specs END,
  description = CASE WHEN description='Mặt trước dạng lưới giúp đưa khí mát đến card đồ họa. Cửa kính bên hông cho phép quan sát linh kiện và đường đi dây.

Nếu gắn bộ tản nhiệt phía trước, hãy trừ phần không gian mà két và quạt chiếm khi chọn chiều dài card.' THEN 'Mặt trước dạng lưới giúp đưa khí mát đến card đồ họa. Cửa kính bên hông cho phép quan sát linh kiện và đường đi dây.

Nếu gắn bộ tản nhiệt phía trước, hãy trừ phần không gian mà két và quạt chiếm khi chọn chiều dài card.

Trước khi lắp, hãy đo chiều dài card đồ họa và chiều cao bộ tản nhiệt. Nếu đặt két nước ở mặt trước, cần tính cả độ dày của két và quạt vào khoảng trống dành cho card.' ELSE description END
WHERE id=316 AND sku='AK-316';

UPDATE products SET
  image = CASE WHEN image='/catalog/317-1.webp' AND gallery='/catalog/317-2.webp,/catalog/317-3.webp' THEN '/catalog/317-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/317-1.webp' AND gallery='/catalog/317-2.webp,/catalog/317-3.webp' THEN '/catalog/317-2.webp,/catalog/317-3.webp,/catalog/views/317-4.webp,/catalog/views/317-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Vi xử lý: Dimensity 9300+;RAM: 12 GB;Bộ nhớ: 512 GB;Màn hình: AMOLED 6,67 inch;Tần số: 144 Hz;Camera sau: 50 + 50 + 12 MP;Pin: 5000 mAh;Sạc có dây: 120 W;Sạc không dây: 50 W' THEN 'Vi xử lý: Dimensity 9300+;RAM: 12 GB;Bộ nhớ: 512 GB;Màn hình: AMOLED 6,67 inch;Tần số: 144 Hz;Camera sau: 50 + 50 + 12 MP;Pin: 5000 mAh;Sạc có dây: 120 W;Sạc không dây: 50 W;Độ phân giải: 2712 × 1220;Camera trước: 32 MP;Bluetooth: 5.4;Kháng bụi và nước: IP68' ELSE specs END,
  description = CASE WHEN description='Ba tiêu cự Leica cho phép chuyển từ cảnh phố rộng sang chân dung mà không cần di chuyển nhiều. Bộ nhớ 512 GB hữu ích khi quay nhiều đoạn video trong một chuyến đi.

Tần số làm mới tối đa 144 Hz phụ thuộc ứng dụng. Để sạc ở công suất cao nhất, cần dùng bộ sạc và cáp tương thích.' THEN 'Ba tiêu cự Leica cho phép chuyển từ cảnh phố rộng sang chân dung mà không cần di chuyển nhiều. Bộ nhớ 512 GB hữu ích khi quay nhiều đoạn video trong một chuyến đi.

Tần số làm mới tối đa 144 Hz phụ thuộc ứng dụng. Để sạc ở công suất cao nhất, cần dùng bộ sạc và cáp tương thích.

Khi chụp liên tục hoặc quay video độ phân giải cao, bộ nhớ trong sẽ đầy nhanh hơn khi chỉ dùng ứng dụng nhắn tin. Bạn có thể chuyển video gốc sang máy tính và giữ bản nhẹ hơn trên điện thoại.' ELSE description END
WHERE id=317 AND sku='AK-317';

UPDATE products SET
  image = CASE WHEN image='/catalog/318-1.webp' AND gallery='/catalog/318-2.webp' THEN '/catalog/318-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/318-1.webp' AND gallery='/catalog/318-2.webp' THEN '/catalog/318-2.webp,/catalog/views/318-3.webp,/catalog/views/318-4.webp,/catalog/views/318-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Vi xử lý: Snapdragon 8 Elite;RAM: 12 GB;Bộ nhớ: 512 GB;Màn hình: AMOLED 6,36 inch;Tần số: 1–120 Hz;Pin: 5240 mAh;Sạc có dây: 90 W;Sạc không dây: 50 W;Lưu trữ: UFS 4.0' THEN 'Vi xử lý: Snapdragon 8 Elite;RAM: 12 GB;Bộ nhớ: 512 GB;Màn hình: AMOLED 6,36 inch;Tần số: 1–120 Hz;Pin: 5240 mAh;Sạc có dây: 90 W;Sạc không dây: 50 W;Lưu trữ: UFS 4.0;Độ phân giải: 2670 × 1200;Camera sau: 50 + 50 + 50 MP;Camera trước: 32 MP;Kháng bụi và nước: IP68' ELSE specs END,
  description = CASE WHEN description='Màn hình 6,36 inch phù hợp với người thích thao tác bằng một tay. Tấm nền có thể giảm tần số quét khi đọc văn bản và tăng khi cuộn xem ảnh.

Máy hỗ trợ cả sạc có dây và sạc không dây. Phiên bản này dùng RAM LPDDR5X và bộ nhớ UFS 4.0.' THEN 'Màn hình 6,36 inch phù hợp với người thích thao tác bằng một tay. Tấm nền có thể giảm tần số quét khi đọc văn bản và tăng khi cuộn xem ảnh.

Máy hỗ trợ cả sạc có dây và sạc không dây. Phiên bản này dùng RAM LPDDR5X và bộ nhớ UFS 4.0.

Khi chụp liên tục hoặc quay video độ phân giải cao, bộ nhớ trong sẽ đầy nhanh hơn khi chỉ dùng ứng dụng nhắn tin. Bạn có thể chuyển video gốc sang máy tính và giữ bản nhẹ hơn trên điện thoại.' ELSE description END
WHERE id=318 AND sku='AK-318';

UPDATE products SET
  image = CASE WHEN image='/catalog/319-1.webp' AND gallery='/catalog/319-2.webp,/catalog/319-3.webp' THEN '/catalog/319-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/319-1.webp' AND gallery='/catalog/319-2.webp,/catalog/319-3.webp' THEN '/catalog/319-2.webp,/catalog/319-3.webp,/catalog/views/319-4.webp,/catalog/views/319-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Vi xử lý: Helio G99-Ultra;RAM: 8 GB;Bộ nhớ: 256 GB;Màn hình: AMOLED 6,67 inch;Độ phân giải: 2400 × 1080;Tần số: 120 Hz;Camera chính: 108 MP;Pin: 5500 mAh;Sạc có dây: 33 W' THEN 'Vi xử lý: Helio G99-Ultra;RAM: 8 GB;Bộ nhớ: 256 GB;Màn hình: AMOLED 6,67 inch;Độ phân giải: 2400 × 1080;Tần số: 120 Hz;Camera chính: 108 MP;Pin: 5500 mAh;Sạc có dây: 33 W;Camera trước: 20 MP;Kháng bụi và nước: IP54;Mạng di động: 4G' ELSE specs END,
  description = CASE WHEN description='Màn hình AMOLED Full HD+ hiển thị rõ chữ khi đọc tài liệu. Camera chính 108 MP cho phép cắt lại khung hình từ ảnh chụp đủ sáng.

Đây là bản 4G dùng Helio G99-Ultra. Bộ nhớ 256 GB dành cho ứng dụng, video và ảnh cá nhân.' THEN 'Màn hình AMOLED Full HD+ hiển thị rõ chữ khi đọc tài liệu. Camera chính 108 MP cho phép cắt lại khung hình từ ảnh chụp đủ sáng.

Đây là bản 4G dùng Helio G99-Ultra. Bộ nhớ 256 GB dành cho ứng dụng, video và ảnh cá nhân.

Khi đọc tài liệu, hãy thử tăng cỡ chữ và bật độ sáng tự động. Với cuộc gọi video kéo dài, chuyển sang Wi-Fi ổn định thường giúp hạn chế gián đoạn khi di chuyển giữa các vùng phủ sóng.' ELSE description END
WHERE id=319 AND sku='AK-319';

UPDATE products SET
  image = CASE WHEN image='/catalog/320-1.webp' AND gallery='/catalog/320-2.webp,/catalog/320-3.webp' THEN '/catalog/320-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/320-1.webp' AND gallery='/catalog/320-2.webp,/catalog/320-3.webp' THEN '/catalog/320-2.webp,/catalog/320-3.webp,/catalog/views/320-4.webp,/catalog/views/320-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Vi xử lý: Helio G81-Ultra;RAM: 6 GB;Bộ nhớ: 128 GB;Màn hình: 6,9 inch;Độ phân giải: 1600 × 720;Tần số: 120 Hz;Camera chính: 50 MP;Pin: 6000 mAh;Sạc có dây: 33 W' THEN 'Vi xử lý: Helio G81-Ultra;RAM: 6 GB;Bộ nhớ: 128 GB;Màn hình: 6,9 inch;Độ phân giải: 1600 × 720;Tần số: 120 Hz;Camera chính: 50 MP;Pin: 6000 mAh;Sạc có dây: 33 W;Camera trước: 8 MP;Kháng bụi và nước: IP64;Mạng di động: 4G' ELSE specs END,
  description = CASE WHEN description='Màn hình lớn giúp nhìn rõ phụ đề và bản đồ khi di chuyển. Pin 6000 mAh phù hợp với lịch học hoặc làm việc dài ngày.

Máy nặng khoảng 205 g và có cổng 3,5 mm để sử dụng tai nghe có dây.' THEN 'Màn hình lớn giúp nhìn rõ phụ đề và bản đồ khi di chuyển. Pin 6000 mAh phù hợp với lịch học hoặc làm việc dài ngày.

Máy nặng khoảng 205 g và có cổng 3,5 mm để sử dụng tai nghe có dây.

Khi đọc tài liệu, hãy thử tăng cỡ chữ và bật độ sáng tự động. Với cuộc gọi video kéo dài, chuyển sang Wi-Fi ổn định thường giúp hạn chế gián đoạn khi di chuyển giữa các vùng phủ sóng.' ELSE description END
WHERE id=320 AND sku='AK-320';

UPDATE products SET
  image = CASE WHEN image='/catalog/321-1.webp' AND gallery='/catalog/321-2.webp,/catalog/321-3.webp' THEN '/catalog/321-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/321-1.webp' AND gallery='/catalog/321-2.webp,/catalog/321-3.webp' THEN '/catalog/321-2.webp,/catalog/321-3.webp,/catalog/views/321-4.webp,/catalog/views/321-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='CPU: Ryzen AI 5 330;RAM: 16 GB;SSD: 512 GB;Màn hình: 14 inch;Tấm nền: OLED;Độ phân giải: 1920 × 1200;Đồ họa: AMD Radeon;Tỷ lệ: 16:10' THEN 'CPU: Ryzen AI 5 330;RAM: 16 GB;SSD: 512 GB;Màn hình: 14 inch;Tấm nền: OLED;Độ phân giải: 1920 × 1200;Đồ họa: AMD Radeon;Tỷ lệ: 16:10;Card đồ họa: AMD Radeon Graphics;Dòng CPU: Ryzen AI 5' ELSE specs END,
  description = CASE WHEN description='Màn hình OLED 14 inch có độ tương phản cao, phù hợp khi xem ảnh hoặc trình chiếu. Khung hình 16:10 cho thêm chiều cao khi soạn văn bản.

Đồ họa tích hợp phục vụ công việc văn phòng và chỉnh sửa ảnh cơ bản. Ổ SSD có dung lượng 512 GB.' THEN 'Màn hình OLED 14 inch có độ tương phản cao, phù hợp khi xem ảnh hoặc trình chiếu. Khung hình 16:10 cho thêm chiều cao khi soạn văn bản.

Đồ họa tích hợp phục vụ công việc văn phòng và chỉnh sửa ảnh cơ bản. Ổ SSD có dung lượng 512 GB.

RAM ảnh hưởng đến số tài liệu và thẻ trình duyệt có thể mở cùng lúc. Khi làm việc với bảng tính lớn, hãy thử đặt cửa sổ dữ liệu cạnh báo cáo và điều chỉnh tỷ lệ hiển thị để đọc rõ các cột.' ELSE description END
WHERE id=321 AND sku='AK-321';

UPDATE products SET
  image = CASE WHEN image='/catalog/322-1.webp' AND gallery='/catalog/322-2.webp,/catalog/322-3.webp' THEN '/catalog/322-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/322-1.webp' AND gallery='/catalog/322-2.webp,/catalog/322-3.webp' THEN '/catalog/322-2.webp,/catalog/322-3.webp,/catalog/views/322-4.webp,/catalog/views/322-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='CPU: Core Ultra 7 255H;RAM: 16 GB;SSD: 512 GB;Màn hình: 16 inch;Tấm nền: IPS;Độ phân giải: 1920 × 1200;Đồ họa: Intel Graphics;Tỷ lệ: 16:10' THEN 'CPU: Core Ultra 7 255H;RAM: 16 GB;SSD: 512 GB;Màn hình: 16 inch;Tấm nền: IPS;Độ phân giải: 1920 × 1200;Đồ họa: Intel Graphics;Tỷ lệ: 16:10;Dòng CPU: Core Ultra 7;Số nhân: 16;Số luồng: 16' ELSE specs END,
  description = CASE WHEN description='Không gian hiển thị 16 inch thuận tiện khi mở bảng tính cạnh tài liệu tham khảo. Tấm nền IPS giúp người ngồi bên cạnh theo dõi nội dung.

Core Ultra 7 đi kèm 16 GB RAM, phù hợp cho công việc cần chuyển đổi liên tục giữa nhiều ứng dụng.' THEN 'Không gian hiển thị 16 inch thuận tiện khi mở bảng tính cạnh tài liệu tham khảo. Tấm nền IPS giúp người ngồi bên cạnh theo dõi nội dung.

Core Ultra 7 đi kèm 16 GB RAM, phù hợp cho công việc cần chuyển đổi liên tục giữa nhiều ứng dụng.

RAM ảnh hưởng đến số tài liệu và thẻ trình duyệt có thể mở cùng lúc. Khi làm việc với bảng tính lớn, hãy thử đặt cửa sổ dữ liệu cạnh báo cáo và điều chỉnh tỷ lệ hiển thị để đọc rõ các cột.' ELSE description END
WHERE id=322 AND sku='AK-322';

UPDATE products SET
  image = CASE WHEN image='/catalog/323-1.webp' AND gallery='/catalog/323-2.webp,/catalog/323-3.webp' THEN '/catalog/323-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/323-1.webp' AND gallery='/catalog/323-2.webp,/catalog/323-3.webp' THEN '/catalog/323-2.webp,/catalog/323-3.webp,/catalog/views/323-4.webp,/catalog/views/323-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='CPU: Core 7 240H;RAM: 16 GB;SSD: 512 GB;Đồ họa: GeForce RTX 3050;Màn hình: 15,6 inch;Độ phân giải: 1920 × 1080;Tần số: 180 Hz;Hệ điều hành: Windows 11' THEN 'CPU: Core 7 240H;RAM: 16 GB;SSD: 512 GB;Đồ họa: GeForce RTX 3050;Màn hình: 15,6 inch;Độ phân giải: 1920 × 1080;Tần số: 180 Hz;Hệ điều hành: Windows 11;Dòng CPU: Core 7;Dòng GPU: RTX 3050;Kích thước màn hình: 15.6 inch' ELSE specs END,
  description = CASE WHEN description='Tấm nền 180 Hz giúp theo dõi chuyển động trong các trò chơi có nhịp độ nhanh. RTX 3050 cũng hỗ trợ tăng tốc trong ứng dụng đồ họa tương thích.

Chọn mức thiết lập hình ảnh theo từng trò chơi để cân bằng độ chi tiết và tốc độ khung hình.' THEN 'Tấm nền 180 Hz giúp theo dõi chuyển động trong các trò chơi có nhịp độ nhanh. RTX 3050 cũng hỗ trợ tăng tốc trong ứng dụng đồ họa tương thích.

Chọn mức thiết lập hình ảnh theo từng trò chơi để cân bằng độ chi tiết và tốc độ khung hình.

Với game thi đấu, ưu tiên tốc độ khung hình và độ trễ. Với game thế giới mở, hãy thử tăng chất lượng kết cấu từng mức và theo dõi mức sử dụng bộ nhớ đồ họa trước khi bật thêm hiệu ứng.' ELSE description END
WHERE id=323 AND sku='AK-323';

UPDATE products SET
  image = CASE WHEN image='/catalog/324-1.webp' AND gallery='/catalog/324-2.webp,/catalog/324-3.webp' THEN '/catalog/324-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/324-1.webp' AND gallery='/catalog/324-2.webp,/catalog/324-3.webp' THEN '/catalog/324-2.webp,/catalog/324-3.webp,/catalog/views/324-4.webp,/catalog/views/324-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='CPU: Core 5 210H;RAM: 16 GB;SSD: 512 GB;Đồ họa: GeForce RTX 3050;VRAM: 4 GB;Màn hình: 15,6 inch;Độ phân giải: 1920 × 1080;Tần số: 144 Hz;Hệ điều hành: Windows 11' THEN 'CPU: Core 5 210H;RAM: 16 GB;SSD: 512 GB;Đồ họa: GeForce RTX 3050;VRAM: 4 GB;Màn hình: 15,6 inch;Độ phân giải: 1920 × 1080;Tần số: 144 Hz;Hệ điều hành: Windows 11;Dòng CPU: Core 5;Dòng GPU: RTX 3050;Kích thước màn hình: 15.6 inch' ELSE specs END,
  description = CASE WHEN description='Aspire 7 kết hợp màn hình Full HD với card rời 4 GB, phù hợp cho học tập, dựng video ngắn và chơi game sau giờ học.

Với các trò chơi cần nhiều bộ nhớ đồ họa, giảm chất lượng vân bề mặt sẽ giúp hạn chế tình trạng giật hình.' THEN 'Aspire 7 kết hợp màn hình Full HD với card rời 4 GB, phù hợp cho học tập, dựng video ngắn và chơi game sau giờ học.

Với các trò chơi cần nhiều bộ nhớ đồ họa, giảm chất lượng vân bề mặt sẽ giúp hạn chế tình trạng giật hình.

Với game thi đấu, ưu tiên tốc độ khung hình và độ trễ. Với game thế giới mở, hãy thử tăng chất lượng kết cấu từng mức và theo dõi mức sử dụng bộ nhớ đồ họa trước khi bật thêm hiệu ứng.' ELSE description END
WHERE id=324 AND sku='AK-324';

UPDATE products SET
  image = CASE WHEN image='/catalog/325-1.webp' AND gallery='/catalog/325-2.webp,/catalog/325-3.webp' THEN '/catalog/325-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/325-1.webp' AND gallery='/catalog/325-2.webp,/catalog/325-3.webp' THEN '/catalog/325-2.webp,/catalog/325-3.webp,/catalog/views/325-4.webp,/catalog/views/325-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Màn hình: 27 inch;Tấm nền: IPS;Độ phân giải: 3840 × 2160;Tần số: 60 Hz;Tỷ lệ: 16:9;Dòng: ProArt;Kết nối: USB-C, HDMI, DisplayPort' THEN 'Màn hình: 27 inch;Tấm nền: IPS;Độ phân giải: 3840 × 2160;Tần số: 60 Hz;Tỷ lệ: 16:9;Dòng: ProArt;Kết nối: USB-C, HDMI, DisplayPort;Loại màn hình: Phẳng;Đèn nền: LED' ELSE specs END,
  description = CASE WHEN description='Độ phân giải 4K giúp quan sát chi tiết ảnh và nét chữ trên cùng một màn hình 27 inch. Chân đế cho phép xoay dọc khi dàn trang.

Khi nối laptop bằng USB-C, hãy kiểm tra cổng của máy có hỗ trợ xuất hình DisplayPort.' THEN 'Độ phân giải 4K giúp quan sát chi tiết ảnh và nét chữ trên cùng một màn hình 27 inch. Chân đế cho phép xoay dọc khi dàn trang.

Khi nối laptop bằng USB-C, hãy kiểm tra cổng của máy có hỗ trợ xuất hình DisplayPort.

Độ phân giải quyết định lượng chi tiết có thể hiển thị. Khi chỉnh ảnh, nên đặt màn hình ở nơi ít ánh sáng phản chiếu và chọn cấu hình màu phù hợp với nơi xuất bản, chẳng hạn sRGB cho nội dung web.' ELSE description END
WHERE id=325 AND sku='AK-325';

UPDATE products SET
  image = CASE WHEN image='/catalog/326-1.webp' AND gallery='/catalog/326-2.webp,/catalog/326-3.webp' THEN '/catalog/326-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/326-1.webp' AND gallery='/catalog/326-2.webp,/catalog/326-3.webp' THEN '/catalog/326-2.webp,/catalog/326-3.webp,/catalog/views/326-4.webp,/catalog/views/326-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Màn hình: 27 inch;Tấm nền: IPS;Độ phân giải: 2560 × 1440;Tần số: 75 Hz;Tỷ lệ: 16:9;Dòng: ProArt;Chuẩn hình ảnh: QHD' THEN 'Màn hình: 27 inch;Tấm nền: IPS;Độ phân giải: 2560 × 1440;Tần số: 75 Hz;Tỷ lệ: 16:9;Dòng: ProArt;Chuẩn hình ảnh: QHD;Loại màn hình: Phẳng;Đèn nền: LED;Góc nhìn: 178 (H) / 178 (V)' ELSE specs END,
  description = CASE WHEN description='Tấm nền IPS 27 inch cho góc nhìn rộng khi cùng xem bản thiết kế. Độ phân giải QHD đủ chỗ đặt thanh công cụ hai bên vùng chỉnh sửa.

Bạn có thể dùng tư thế dọc khi đọc tài liệu dài hoặc thiết kế giao diện điện thoại.' THEN 'Tấm nền IPS 27 inch cho góc nhìn rộng khi cùng xem bản thiết kế. Độ phân giải QHD đủ chỗ đặt thanh công cụ hai bên vùng chỉnh sửa.

Bạn có thể dùng tư thế dọc khi đọc tài liệu dài hoặc thiết kế giao diện điện thoại.

Độ phân giải quyết định lượng chi tiết có thể hiển thị. Khi chỉnh ảnh, nên đặt màn hình ở nơi ít ánh sáng phản chiếu và chọn cấu hình màu phù hợp với nơi xuất bản, chẳng hạn sRGB cho nội dung web.' ELSE description END
WHERE id=326 AND sku='AK-326';

UPDATE products SET
  image = CASE WHEN image='/catalog/327-1.webp' AND gallery='/catalog/327-2.webp,/catalog/327-3.webp' THEN '/catalog/327-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/327-1.webp' AND gallery='/catalog/327-2.webp,/catalog/327-3.webp' THEN '/catalog/327-2.webp,/catalog/327-3.webp,/catalog/views/327-4.webp,/catalog/views/327-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Màn hình: 27 inch;Tấm nền: Fast IPS;Độ phân giải: 2560 × 1440;Tần số: 220 Hz;Phản hồi tối thiểu: 0,3 ms;Tỷ lệ: 16:9;Dòng: TUF Gaming' THEN 'Màn hình: 27 inch;Tấm nền: Fast IPS;Độ phân giải: 2560 × 1440;Tần số: 220 Hz;Phản hồi tối thiểu: 0,3 ms;Tỷ lệ: 16:9;Dòng: TUF Gaming;Loại màn hình: Phẳng;Đèn nền: LED;Màu sắc hiển thị: 16,7 triệu màu' ELSE specs END,
  description = CASE WHEN description='Độ phân giải QHD tạo không gian rộng để quan sát bản đồ và giao diện trò chơi. Tấm nền Fast IPS hỗ trợ tần số quét tối đa 220 Hz.

Kiểm tra cổng kết nối và chọn tần số quét trong cài đặt màn hình sau khi lắp.' THEN 'Độ phân giải QHD tạo không gian rộng để quan sát bản đồ và giao diện trò chơi. Tấm nền Fast IPS hỗ trợ tần số quét tối đa 220 Hz.

Kiểm tra cổng kết nối và chọn tần số quét trong cài đặt màn hình sau khi lắp.

Tần số quét cho biết màn hình có thể cập nhật hình ảnh bao nhiêu lần mỗi giây. Hãy kiểm tra chuẩn cáp và đầu ra của card đồ họa để đạt đúng độ phân giải và tần số mong muốn.' ELSE description END
WHERE id=327 AND sku='AK-327';

UPDATE products SET
  image = CASE WHEN image='/catalog/328-1.webp' AND gallery='/catalog/328-2.webp,/catalog/328-3.webp' THEN '/catalog/328-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/328-1.webp' AND gallery='/catalog/328-2.webp,/catalog/328-3.webp' THEN '/catalog/328-2.webp,/catalog/328-3.webp,/catalog/views/328-4.webp,/catalog/views/328-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Tấm nền: Fast IPS;Độ phân giải: 1920 × 1080;Tần số: 200 Hz;Phản hồi tối thiểu: 0,3 ms;Độ sáng: 300 cd/m²;Tỷ lệ: 16:9;Dòng: TUF Gaming' THEN 'Tấm nền: Fast IPS;Độ phân giải: 1920 × 1080;Tần số: 200 Hz;Phản hồi tối thiểu: 0,3 ms;Độ sáng: 300 cd/m²;Tỷ lệ: 16:9;Dòng: TUF Gaming;Loại màn hình: Phẳng;Đèn nền: LED;Đường chéo: 24,5 inch' ELSE specs END,
  description = CASE WHEN description='Khung hình Full HD giảm lượng điểm ảnh mà card đồ họa phải xử lý so với màn hình QHD. Điều này hữu ích khi ưu tiên tốc độ khung hình.

Tần số quét tối đa 200 Hz phù hợp cho các trò chơi cần phản xạ nhanh và theo dõi mục tiêu liên tục.' THEN 'Khung hình Full HD giảm lượng điểm ảnh mà card đồ họa phải xử lý so với màn hình QHD. Điều này hữu ích khi ưu tiên tốc độ khung hình.

Tần số quét tối đa 200 Hz phù hợp cho các trò chơi cần phản xạ nhanh và theo dõi mục tiêu liên tục.

Tần số quét cho biết màn hình có thể cập nhật hình ảnh bao nhiêu lần mỗi giây. Hãy kiểm tra chuẩn cáp và đầu ra của card đồ họa để đạt đúng độ phân giải và tần số mong muốn.' ELSE description END
WHERE id=328 AND sku='AK-328';

UPDATE products SET
  image = CASE WHEN image='/catalog/329-1.webp' AND gallery='/catalog/329-2.webp,/catalog/329-3.webp' THEN '/catalog/329-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/329-1.webp' AND gallery='/catalog/329-2.webp,/catalog/329-3.webp' THEN '/catalog/329-2.webp,/catalog/329-3.webp,/catalog/views/329-4.webp,/catalog/views/329-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Kết nối: Bluetooth 5.4;Pin mỗi bên: 54 mAh;Pin hộp: 475 mAh;Cổng sạc: USB-C;Khối lượng mỗi bên: 5 g;Tổng khối lượng: 43,2 g;Phạm vi: 10 m trong không gian mở;Model: M2429E1' THEN 'Kết nối: Bluetooth 5.4;Pin mỗi bên: 54 mAh;Pin hộp: 475 mAh;Cổng sạc: USB-C;Khối lượng mỗi bên: 5 g;Tổng khối lượng: 43,2 g;Phạm vi: 10 m trong không gian mở;Model: M2429E1;Thiết kế: Nhét tai;Chống ồn chủ động: Có' ELSE specs END,
  description = CASE WHEN description='Mỗi bên tai nghe nặng khoảng 5 g. Hộp sạc nhỏ gọn giúp cất tai nghe giữa các cuộc gọi và nạp lại pin khi di chuyển.

Bluetooth 5.4 hỗ trợ kết nối không dây. Khoảng cách hoạt động thực tế thay đổi theo tường ngăn và môi trường sử dụng.' THEN 'Mỗi bên tai nghe nặng khoảng 5 g. Hộp sạc nhỏ gọn giúp cất tai nghe giữa các cuộc gọi và nạp lại pin khi di chuyển.

Bluetooth 5.4 hỗ trợ kết nối không dây. Khoảng cách hoạt động thực tế thay đổi theo tường ngăn và môi trường sử dụng.

Độ kín giữa tai nghe và tai ảnh hưởng đến âm trầm lẫn lượng tiếng ồn bên ngoài. Hãy chỉnh vị trí đeo trước khi thay đổi bộ cân bằng âm thanh và thử lại bằng một bản nhạc quen thuộc.' ELSE description END
WHERE id=329 AND sku='AK-329';

UPDATE products SET
  image = CASE WHEN image='/catalog/330-1.webp' AND gallery='/catalog/330-2.webp,/catalog/330-3.webp' THEN '/catalog/330-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/330-1.webp' AND gallery='/catalog/330-2.webp,/catalog/330-3.webp' THEN '/catalog/330-2.webp,/catalog/330-3.webp,/catalog/views/330-4.webp,/catalog/views/330-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Dải tần: 20 Hz–20 kHz;Pin mỗi bên: 45 mAh;Pin hộp: 480 mAh;Cổng sạc: USB-C;Khối lượng mỗi bên: 4,2 g;Thời gian nghe: Tối đa 7 giờ;Kèm hộp sạc: Tối đa 38 giờ' THEN 'Dải tần: 20 Hz–20 kHz;Pin mỗi bên: 45 mAh;Pin hộp: 480 mAh;Cổng sạc: USB-C;Khối lượng mỗi bên: 4,2 g;Thời gian nghe: Tối đa 7 giờ;Kèm hộp sạc: Tối đa 38 giờ;Thiết kế: Nhét tai;Kết nối: Bluetooth 5.3;Chống ồn chủ động: Có' ELSE specs END,
  description = CASE WHEN description='Buds 6 Lite có thân tai nhẹ và hộp sạc USB-C. Một lần sạc hỗ trợ nghe nhạc tối đa 7 giờ trong điều kiện thử nghiệm của hãng.

Chọn nút tai vừa vặn để giữ tai nghe ổn định. Âm lượng và chế độ chống ồn có thể làm thay đổi thời lượng pin.' THEN 'Buds 6 Lite có thân tai nhẹ và hộp sạc USB-C. Một lần sạc hỗ trợ nghe nhạc tối đa 7 giờ trong điều kiện thử nghiệm của hãng.

Chọn nút tai vừa vặn để giữ tai nghe ổn định. Âm lượng và chế độ chống ồn có thể làm thay đổi thời lượng pin.

Độ kín giữa tai nghe và tai ảnh hưởng đến âm trầm lẫn lượng tiếng ồn bên ngoài. Hãy chỉnh vị trí đeo trước khi thay đổi bộ cân bằng âm thanh và thử lại bằng một bản nhạc quen thuộc.' ELSE description END
WHERE id=330 AND sku='AK-330';

UPDATE products SET
  image = CASE WHEN image='/catalog/331-1.webp' AND gallery='/catalog/331-2.webp' THEN '/catalog/331-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/331-1.webp' AND gallery='/catalog/331-2.webp' THEN '/catalog/331-2.webp,/catalog/views/331-3.webp,/catalog/views/331-4.webp,/catalog/views/331-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Công suất: 30 W;Kết nối: Bluetooth 5.4;Dải tần: 60 Hz–20 kHz;Pin: 2600 mAh;Thời gian phát: Khoảng 12 giờ;Khối lượng: 597 g;Kích thước: 196,6 × 68 × 66 mm;Model: MDZ-38-DB' THEN 'Công suất: 30 W;Kết nối: Bluetooth 5.4;Dải tần: 60 Hz–20 kHz;Pin: 2600 mAh;Thời gian phát: Khoảng 12 giờ;Khối lượng: 597 g;Kích thước: 196,6 × 68 × 66 mm;Model: MDZ-38-DB;Kháng bụi và nước: IP67;Cổng sạc: USB-C' ELSE specs END,
  description = CASE WHEN description='Hai củ loa có công suất lần lượt 20 W và 10 W trong thân loa dài gần 20 cm. Dây đeo ở cạnh giúp mang loa từ phòng làm việc ra ngoài.

Thời gian sạc khoảng 2,5 giờ với nguồn 5 V/3 A. Thời gian phát thay đổi theo âm lượng.' THEN 'Hai củ loa có công suất lần lượt 20 W và 10 W trong thân loa dài gần 20 cm. Dây đeo ở cạnh giúp mang loa từ phòng làm việc ra ngoài.

Thời gian sạc khoảng 2,5 giờ với nguồn 5 V/3 A. Thời gian phát thay đổi theo âm lượng.

Đặt loa trên mặt phẳng chắc chắn và hướng về khu vực nghe. Nếu tiếng trầm lấn át giọng hát, hãy dịch loa ra xa tường hoặc góc phòng rồi thử lại với cùng mức âm lượng.' ELSE description END
WHERE id=331 AND sku='AK-331';

UPDATE products SET
  image = CASE WHEN image='/catalog/332-1.webp' AND gallery='/catalog/332-2.webp' THEN '/catalog/332-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/332-1.webp' AND gallery='/catalog/332-2.webp' THEN '/catalog/332-2.webp,/catalog/views/332-3.webp,/catalog/views/332-4.webp,/catalog/views/332-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Công suất: 5 W;Kết nối: Bluetooth 5.4;Dải tần: 100 Hz–20 kHz;Pin: 1000 mAh;Thời gian phát: Khoảng 10 giờ;Khối lượng: 200 g;Kích thước: 90,8 × 74,4 × 42,6 mm;Model: MDZ-37-DB' THEN 'Công suất: 5 W;Kết nối: Bluetooth 5.4;Dải tần: 100 Hz–20 kHz;Pin: 1000 mAh;Thời gian phát: Khoảng 10 giờ;Khối lượng: 200 g;Kích thước: 90,8 × 74,4 × 42,6 mm;Model: MDZ-37-DB;Kháng bụi và nước: IP67;Cổng sạc: USB-C' ELSE specs END,
  description = CASE WHEN description='Thân loa chỉ rộng khoảng 9 cm và nặng 200 g, dễ bỏ vào túi khi đi học hoặc du lịch. Công suất 5 W phù hợp nghe nhạc ở khoảng cách gần.

Loa nhận nguồn sạc 5 V/1 A và cần khoảng ba giờ để nạp đầy theo công bố của hãng.' THEN 'Thân loa chỉ rộng khoảng 9 cm và nặng 200 g, dễ bỏ vào túi khi đi học hoặc du lịch. Công suất 5 W phù hợp nghe nhạc ở khoảng cách gần.

Loa nhận nguồn sạc 5 V/1 A và cần khoảng ba giờ để nạp đầy theo công bố của hãng.

Đặt loa trên mặt phẳng chắc chắn và hướng về khu vực nghe. Nếu tiếng trầm lấn át giọng hát, hãy dịch loa ra xa tường hoặc góc phòng rồi thử lại với cùng mức âm lượng.' ELSE description END
WHERE id=332 AND sku='AK-332';

UPDATE products SET
  image = CASE WHEN image='/catalog/333-1.webp' AND gallery='/catalog/333-2.webp,/catalog/333-3.webp' THEN '/catalog/333-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/333-1.webp' AND gallery='/catalog/333-2.webp,/catalog/333-3.webp' THEN '/catalog/333-2.webp,/catalog/333-3.webp,/catalog/views/333-4.webp,/catalog/views/333-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Kết nối: Không dây 2,4 GHz;Cảm biến: Quang học;Độ nhạy: 1000 DPI;Tần số phản hồi: 125 Hz;Số nút: 3;Pin: AA;Khối lượng: 91 g;Màu: Đen' THEN 'Kết nối: Không dây 2,4 GHz;Cảm biến: Quang học;Độ nhạy: 1000 DPI;Tần số phản hồi: 125 Hz;Số nút: 3;Pin: AA;Khối lượng: 91 g;Màu: Đen;Độ phân giải (DPI): 1000 - 1000 DPI;Loại pin: Pin AA;Model: Logitech M331 Silent;Kiểu kết nối: Không dây 2.4 GHz;Tích hợp Unifying: Có;DPI tối thiểu: 1000±;Phạm vi không dây: 10 mét;Thời gian sử dụng pin: 24 tháng (tùy vào các yếu tố khác);Kích thước: 105,4 x 67,9 x 38,4 mm;Tương thích: Windows 7, 8, 10 trở lên MacOS 10.5 trở lên Linux Kernel 2.6+;Phụ kiện: 1 pin AA Đầu thu nano' ELSE specs END,
  description = CASE WHEN description='Cơ chế bấm êm thích hợp với thư viện và văn phòng chung. Thân chuột có phần lõm để đặt ngón cái khi dùng tay phải.

Chuột kết nối qua đầu thu USB. Hãy dành một cổng phù hợp trên máy hoặc bộ chia cổng.' THEN 'Cơ chế bấm êm thích hợp với thư viện và văn phòng chung. Thân chuột có phần lõm để đặt ngón cái khi dùng tay phải.

Chuột kết nối qua đầu thu USB. Hãy dành một cổng phù hợp trên máy hoặc bộ chia cổng.

Độ nhạy cao giúp đi hết chiều ngang màn hình với ít chuyển động tay hơn. Khi chỉnh ảnh hoặc chọn các ô nhỏ trong bảng tính, bạn có thể hạ tốc độ con trỏ để tăng độ chính xác.' ELSE description END
WHERE id=333 AND sku='AK-333';

UPDATE products SET
  image = CASE WHEN image='/catalog/334-1.webp' AND gallery='/catalog/334-2.webp,/catalog/334-3.webp' THEN '/catalog/334-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/334-1.webp' AND gallery='/catalog/334-2.webp,/catalog/334-3.webp' THEN '/catalog/334-2.webp,/catalog/334-3.webp,/catalog/views/334-4.webp,/catalog/views/334-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Cảm biến: Darkfield;Độ nhạy: 200–8000 DPI;Kết nối: Bluetooth và đầu thu;Pin: Li-ion sạc lại;Khối lượng: 150 g;Dáng chuột: Tay phải;Màu: Xám' THEN 'Cảm biến: Darkfield;Độ nhạy: 200–8000 DPI;Kết nối: Bluetooth và đầu thu;Pin: Li-ion sạc lại;Khối lượng: 150 g;Dáng chuột: Tay phải;Màu: Xám;Cảm biến (Sensor): Cảm biến Darkfield 8K DPI;Độ phân giải (DPI): 200 - 8000 DPI;Loại pin: Pin sạc Li-ion' ELSE specs END,
  description = CASE WHEN description='Con lăn cạnh ngón cái hỗ trợ cuộn ngang trong bảng tính và trên dòng thời gian dựng phim. Cảm biến Darkfield có thể điều chỉnh đến 8000 DPI.

Thân chuột cao và nặng 150 g phù hợp cho người thích đặt cả lòng bàn tay lên chuột khi làm việc.' THEN 'Con lăn cạnh ngón cái hỗ trợ cuộn ngang trong bảng tính và trên dòng thời gian dựng phim. Cảm biến Darkfield có thể điều chỉnh đến 8000 DPI.

Thân chuột cao và nặng 150 g phù hợp cho người thích đặt cả lòng bàn tay lên chuột khi làm việc.

Độ nhạy cao giúp đi hết chiều ngang màn hình với ít chuyển động tay hơn. Khi chỉnh ảnh hoặc chọn các ô nhỏ trong bảng tính, bạn có thể hạ tốc độ con trỏ để tăng độ chính xác.' ELSE description END
WHERE id=334 AND sku='AK-334';

UPDATE products SET
  image = CASE WHEN image='/catalog/335-1.webp' AND gallery='/catalog/335-2.webp,/catalog/335-3.webp' THEN '/catalog/335-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/335-1.webp' AND gallery='/catalog/335-2.webp,/catalog/335-3.webp' THEN '/catalog/335-2.webp,/catalog/335-3.webp,/catalog/views/335-4.webp,/catalog/views/335-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Kết nối: Bluetooth;Chuyển thiết bị: 3 kênh;Pin: 2 × AAA;Dạng phím: Tròn, thấp;Chất liệu: Nhựa;Màu: Hồng;Đèn báo: Pin và kênh Bluetooth' THEN 'Kết nối: Bluetooth;Chuyển thiết bị: 3 kênh;Pin: 2 × AAA;Dạng phím: Tròn, thấp;Chất liệu: Nhựa;Màu: Hồng;Đèn báo: Pin và kênh Bluetooth;Kích thước/Layout: 1800 Compact (96%);Đèn LED: LED pin, 3 LED kênh Bluetooth;Model: Bàn Phím Bluetooth Logitech K380S;Loại kết nối: Không dây - Bluetooth Ghép cặp với nhiều thiết bị (lên tới 3 thiết bị);Phạm vi không dây: 10m;Loại bàn phím: TKL;Tuổi thọ pin: 36 tháng;Kết nối / Nguồn: Công tắc bật/tắt;Trọng lượng: 415 g' ELSE specs END,
  description = CASE WHEN description='Bàn phím mỏng có các phím tròn, phù hợp để gõ văn bản trên máy tính bảng hoặc laptop đặt trên giá đỡ. Ba phím chuyển kênh giúp đổi thiết bị mà không phải ghép nối lại.

Bố cục gọn không có cụm số riêng, dành nhiều diện tích hơn cho chuột và sổ tay.' THEN 'Bàn phím mỏng có các phím tròn, phù hợp để gõ văn bản trên máy tính bảng hoặc laptop đặt trên giá đỡ. Ba phím chuyển kênh giúp đổi thiết bị mà không phải ghép nối lại.

Bố cục gọn không có cụm số riêng, dành nhiều diện tích hơn cho chuột và sổ tay.

Hãy căn phần phím chữ theo tâm màn hình và chừa khoảng trống bên tay dùng chuột. Nếu thường xuyên nhập số liệu, kiểm tra vị trí cụm phím số và các phím điều hướng trước khi chọn.' ELSE description END
WHERE id=335 AND sku='AK-335';

UPDATE products SET
  image = CASE WHEN image='/catalog/336-1.webp' AND gallery='/catalog/336-2.webp,/catalog/336-3.webp' THEN '/catalog/336-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/336-1.webp' AND gallery='/catalog/336-2.webp,/catalog/336-3.webp' THEN '/catalog/336-2.webp,/catalog/336-3.webp,/catalog/views/336-4.webp,/catalog/views/336-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Bố cục: TKL;Số phím: 87;Switch: Tactile;Kết nối: LIGHTSPEED, Bluetooth, USB;Keycap: PBT double-shot;Đèn: RGB;Màu: Đen' THEN 'Bố cục: TKL;Số phím: 87;Switch: Tactile;Kết nối: LIGHTSPEED, Bluetooth, USB;Keycap: PBT double-shot;Đèn: RGB;Màu: Đen;Kích thước/Layout: TKL/Tenkeyless (80%);Số lượng phím: 87 phím;Phương thức kết nối: Wireless 2.4GHz, USB, Bluetooth;Chất liệu Keycap: PBT Double Shot;Chất liệu vỏ: Nhựa + Kim loại;Model: Logitech G Pro X TKL Light Speed;Kiểu dáng: Tenkeyless (TKL);Đèn led: RGB LIGHTSYNC;Thời lượng pin: Lên đến 50h;Phạm vị kết nối: Lên đến 10m' ELSE specs END,
  description = CASE WHEN description='Bố cục TKL loại bỏ cụm số bên phải nhưng giữ hàng phím chức năng và phím điều hướng. Switch tactile tạo một điểm phản hồi rõ khi nhấn.

Dùng đầu thu LIGHTSPEED cho máy chơi game, Bluetooth cho thiết bị thứ hai hoặc cáp USB khi cần sạc.' THEN 'Bố cục TKL loại bỏ cụm số bên phải nhưng giữ hàng phím chức năng và phím điều hướng. Switch tactile tạo một điểm phản hồi rõ khi nhấn.

Dùng đầu thu LIGHTSPEED cho máy chơi game, Bluetooth cho thiết bị thứ hai hoặc cáp USB khi cần sạc.

Hãy căn phần phím chữ theo tâm màn hình và chừa khoảng trống bên tay dùng chuột. Nếu thường xuyên nhập số liệu, kiểm tra vị trí cụm phím số và các phím điều hướng trước khi chọn.' ELSE description END
WHERE id=336 AND sku='AK-336';

UPDATE products SET
  image = CASE WHEN image='/catalog/337-1.webp' AND gallery='/catalog/337-2.webp,/catalog/337-3.webp' THEN '/catalog/337-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/337-1.webp' AND gallery='/catalog/337-2.webp,/catalog/337-3.webp' THEN '/catalog/337-2.webp,/catalog/337-3.webp,/catalog/views/337-4.webp,/catalog/views/337-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Dung lượng: 10000 mAh;Công suất: 33 W;Đầu vào: USB-C;Đầu ra: USB-A và USB-C;Loại pin: Li-ion;Dung lượng định mức: 5600 mAh ở 5 V/3 A;Kích thước: 105 × 55,8 × 25,5 mm;Model: PB1030ZM' THEN 'Dung lượng: 10000 mAh;Công suất: 33 W;Đầu vào: USB-C;Đầu ra: USB-A và USB-C;Loại pin: Li-ion;Dung lượng định mức: 5600 mAh ở 5 V/3 A;Kích thước: 105 × 55,8 × 25,5 mm;Model: PB1030ZM;Số cổng ra: 2;Sạc nhanh: Có' ELSE specs END,
  description = CASE WHEN description='Pin dự phòng dài 10,5 cm với hai chuẩn cổng ra cho điện thoại và phụ kiện. Cổng USB-C hỗ trợ công suất tối đa 33 W trên thiết bị tương thích.

Dung lượng cấp ra ở 5 V khác dung lượng của lõi pin do quá trình chuyển đổi điện áp.' THEN 'Pin dự phòng dài 10,5 cm với hai chuẩn cổng ra cho điện thoại và phụ kiện. Cổng USB-C hỗ trợ công suất tối đa 33 W trên thiết bị tương thích.

Dung lượng cấp ra ở 5 V khác dung lượng của lõi pin do quá trình chuyển đổi điện áp.

Dung lượng ghi trên pin được đo tại điện áp của lõi pin. Khi sạc điện thoại qua USB, quá trình chuyển đổi điện áp tiêu hao một phần năng lượng. Số lần sạc còn thay đổi theo mức sử dụng điện thoại trong lúc cắm dây.' ELSE description END
WHERE id=337 AND sku='AK-337';

UPDATE products SET
  image = CASE WHEN image='/catalog/338-1.webp' AND gallery='/catalog/338-2.webp' THEN '/catalog/338-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/338-1.webp' AND gallery='/catalog/338-2.webp' THEN '/catalog/338-2.webp,/catalog/views/338-3.webp,/catalog/views/338-4.webp,/catalog/views/338-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Dung lượng: 10000 mAh;Sạc có dây: 18 W;Sạc không dây: 10 W;Giao thức: Power Delivery;Chất liệu: ABS và PC;Model: SPX01W-T;Phiên bản: II' THEN 'Dung lượng: 10000 mAh;Sạc có dây: 18 W;Sạc không dây: 10 W;Giao thức: Power Delivery;Chất liệu: ABS và PC;Model: SPX01W-T;Phiên bản: II;Màu sắc: Đen;Cổng sạc: USB-C;Chuẩn sạc không dây: Qi' ELSE specs END,
  description = CASE WHEN description='Mặt sạc không dây giúp bạn đặt điện thoại lên pin khi ngồi tại bàn. Khi cần mang theo trong túi, kết nối có dây hỗ trợ Power Delivery tối đa 18 W.

Căn giữa cuộn sạc của điện thoại với mặt pin. Ốp lưng dày có thể làm giảm hiệu quả sạc không dây.' THEN 'Mặt sạc không dây giúp bạn đặt điện thoại lên pin khi ngồi tại bàn. Khi cần mang theo trong túi, kết nối có dây hỗ trợ Power Delivery tối đa 18 W.

Căn giữa cuộn sạc của điện thoại với mặt pin. Ốp lưng dày có thể làm giảm hiệu quả sạc không dây.

Dung lượng ghi trên pin được đo tại điện áp của lõi pin. Khi sạc điện thoại qua USB, quá trình chuyển đổi điện áp tiêu hao một phần năng lượng. Số lần sạc còn thay đổi theo mức sử dụng điện thoại trong lúc cắm dây.' ELSE description END
WHERE id=338 AND sku='AK-338';

UPDATE products SET
  image = CASE WHEN image='/catalog/339-1.webp' AND gallery='/catalog/339-2.webp' THEN '/catalog/339-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/339-1.webp' AND gallery='/catalog/339-2.webp' THEN '/catalog/339-2.webp,/catalog/views/339-3.webp,/catalog/views/339-4.webp,/catalog/views/339-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Cảm biến: CMOS APS-C;Độ phân giải: 24,2 MP;Ngàm: Canon RF;Video: 4K 30 fps;Chụp liên tiếp: Tối đa 15 fps điện tử;Lấy nét: Dual Pixel CMOS AF II;Màn hình: LCD xoay lật 3 inch;Màu: Đen' THEN 'Cảm biến: CMOS APS-C;Độ phân giải: 24,2 MP;Ngàm: Canon RF;Video: 4K 30 fps;Chụp liên tiếp: Tối đa 15 fps điện tử;Lấy nét: Dual Pixel CMOS AF II;Màn hình: LCD xoay lật 3 inch;Màu: Đen;Kết nối: Wi-Fi và Bluetooth' ELSE specs END,
  description = CASE WHEN description='Cảm biến APS-C kết hợp lấy nét theo chủ thể, phù hợp chụp chân dung và quay video cá nhân. Màn hình xoay lật cho phép tự kiểm tra khung hình khi đứng trước máy.

Phiên bản này chỉ có thân máy. Bạn cần chọn thêm ống kính ngàm RF hoặc RF-S phù hợp với góc chụp.' THEN 'Cảm biến APS-C kết hợp lấy nét theo chủ thể, phù hợp chụp chân dung và quay video cá nhân. Màn hình xoay lật cho phép tự kiểm tra khung hình khi đứng trước máy.

Phiên bản này chỉ có thân máy. Bạn cần chọn thêm ống kính ngàm RF hoặc RF-S phù hợp với góc chụp.

Khi chụp chân dung, hãy thử tăng khoảng cách với hậu cảnh để chủ thể nổi bật hơn. Với ảnh phong cảnh, kiểm tra cả bốn góc khung hình trước khi bấm máy để loại bỏ các chi tiết gây phân tâm.' ELSE description END
WHERE id=339 AND sku='AK-339';

UPDATE products SET
  image = CASE WHEN image='/catalog/340-1.webp' AND gallery='/catalog/340-2.webp,/catalog/340-3.webp' THEN '/catalog/340-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/340-1.webp' AND gallery='/catalog/340-2.webp,/catalog/340-3.webp' THEN '/catalog/340-2.webp,/catalog/views/340-3.webp,/catalog/views/340-4.webp,/catalog/views/340-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Cảm biến: Exmor CMOS APS-C;Độ phân giải: 24,2 MP;Ngàm: Sony E;Ống kính: 16–50 mm;Khẩu độ: f/3.5–5.6;Video: 4K 30 fps;Màn hình: LCD xoay lật 3 inch;Màu: Đen' THEN 'Cảm biến: Exmor CMOS APS-C;Độ phân giải: 24,2 MP;Ngàm: Sony E;Ống kính: 16–50 mm;Khẩu độ: f/3.5–5.6;Video: 4K 30 fps;Màn hình: LCD xoay lật 3 inch;Màu: Đen;Khối lượng: 343 g gồm pin và thẻ nhớ;Dải ISO ảnh tĩnh: 100–32000;Kết nối: Wi-Fi, Bluetooth' ELSE specs END,
  description = CASE WHEN description='Ống kính zoom điện đi kèm cho phép chuyển từ góc rộng khi tự quay sang khung hình hẹp khi giới thiệu đồ vật. Màn hình mở sang bên giúp quan sát bố cục khi gắn micro.

Ngàm Sony E cho phép đổi sang ống kính chân dung hoặc góc rộng hơn khi nhu cầu quay thay đổi.' THEN 'Ống kính zoom điện đi kèm cho phép chuyển từ góc rộng khi tự quay sang khung hình hẹp khi giới thiệu đồ vật. Màn hình mở sang bên giúp quan sát bố cục khi gắn micro.

Ngàm Sony E cho phép đổi sang ống kính chân dung hoặc góc rộng hơn khi nhu cầu quay thay đổi.

Khi chụp chân dung, hãy thử tăng khoảng cách với hậu cảnh để chủ thể nổi bật hơn. Với ảnh phong cảnh, kiểm tra cả bốn góc khung hình trước khi bấm máy để loại bỏ các chi tiết gây phân tâm.' ELSE description END
WHERE id=340 AND sku='AK-340';

UPDATE products SET
  image = CASE WHEN image='/catalog/341-1.webp' AND gallery='/catalog/341-2.webp,/catalog/341-3.webp' THEN '/catalog/341-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/341-1.webp' AND gallery='/catalog/341-2.webp,/catalog/341-3.webp' THEN '/catalog/341-2.webp,/catalog/341-3.webp,/catalog/views/341-4.webp,/catalog/views/341-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Cảm biến: CMOS 1/1,3 inch;Video: 4K 120 fps;Góc nhìn: 155°;Độ sâu không vỏ: 18 m;Khối lượng: 145 g;Màu video: D-Log M 10 bit;Gói: Adventure Combo' THEN 'Cảm biến: CMOS 1/1,3 inch;Video: 4K 120 fps;Góc nhìn: 155°;Độ sâu không vỏ: 18 m;Khối lượng: 145 g;Màu video: D-Log M 10 bit;Gói: Adventure Combo;Trọng lượng: 145g không có vỏ chống nước;Khối lượng thân: 145 g' ELSE specs END,
  description = CASE WHEN description='Chế độ 4K tốc độ cao cho phép làm chậm các pha chuyển động khi dựng phim. Góc nhìn rộng giữ cả người và cảnh trong khung khi đặt máy gần chủ thể.

Gói Adventure phù hợp với chuyến đi dài nhờ có thêm pin và phụ kiện cầm tay. Kiểm tra nắp cổng và ngăn pin trước khi quay dưới nước.' THEN 'Chế độ 4K tốc độ cao cho phép làm chậm các pha chuyển động khi dựng phim. Góc nhìn rộng giữ cả người và cảnh trong khung khi đặt máy gần chủ thể.

Gói Adventure phù hợp với chuyến đi dài nhờ có thêm pin và phụ kiện cầm tay. Kiểm tra nắp cổng và ngăn pin trước khi quay dưới nước.

Tốc độ khung hình cao hữu ích cho các đoạn cần phát chậm. Hãy quay thử một đoạn ngắn để kiểm tra góc nhìn, độ ổn định và âm thanh trước khi bắt đầu một cảnh quay dài.' ELSE description END
WHERE id=341 AND sku='AK-341';

UPDATE products SET
  image = CASE WHEN image='/catalog/342-1.webp' AND gallery='/catalog/342-2.webp' THEN '/catalog/342-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/342-1.webp' AND gallery='/catalog/342-2.webp' THEN '/catalog/342-2.webp,/catalog/views/342-3.webp,/catalog/views/342-4.webp,/catalog/views/342-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Cảm biến: CMOS 1/1,3 inch;Ảnh: 40 MP;Video: 4K 120 fps;Lưu trữ khả dụng tích hợp: 47 GB;Pin: 1950 mAh;Màn hình: OLED hai mặt;Gói: Standard Combo' THEN 'Cảm biến: CMOS 1/1,3 inch;Ảnh: 40 MP;Video: 4K 120 fps;Lưu trữ khả dụng tích hợp: 47 GB;Pin: 1950 mAh;Màn hình: OLED hai mặt;Gói: Standard Combo;Kháng nước không vỏ: 20 m;Khối lượng thân: 146 g' ELSE specs END,
  description = CASE WHEN description='Hai màn hình OLED hỗ trợ căn khung từ phía trước hoặc phía sau. Bộ nhớ tích hợp cho phép ghi hình ngay cả khi bạn quên mang theo thẻ nhớ.

Khi quay liên tục ở độ phân giải cao, nên chuẩn bị thêm thẻ microSD tương thích để có đủ không gian lưu trữ.' THEN 'Hai màn hình OLED hỗ trợ căn khung từ phía trước hoặc phía sau. Bộ nhớ tích hợp cho phép ghi hình ngay cả khi bạn quên mang theo thẻ nhớ.

Khi quay liên tục ở độ phân giải cao, nên chuẩn bị thêm thẻ microSD tương thích để có đủ không gian lưu trữ.

Tốc độ khung hình cao hữu ích cho các đoạn cần phát chậm. Hãy quay thử một đoạn ngắn để kiểm tra góc nhìn, độ ổn định và âm thanh trước khi bắt đầu một cảnh quay dài.' ELSE description END
WHERE id=342 AND sku='AK-342';

UPDATE products SET
  image = CASE WHEN image='/catalog/343-1.webp' AND gallery='/catalog/343-2.webp' THEN '/catalog/343-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/343-1.webp' AND gallery='/catalog/343-2.webp' THEN '/catalog/343-2.webp,/catalog/views/343-3.webp,/catalog/views/343-4.webp,/catalog/views/343-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Cảm biến: CMOS 1/1,3 inch;Video: 4K 60 fps HDR;Màu video: D-Log M 10 bit;Thời gian bay: Tối đa 31 phút;Khối lượng: Dưới 249 g;Tay điều khiển: RC-N3;Thiết kế: Gập gọn' THEN 'Cảm biến: CMOS 1/1,3 inch;Video: 4K 60 fps HDR;Màu video: D-Log M 10 bit;Thời gian bay: Tối đa 31 phút;Khối lượng: Dưới 249 g;Tay điều khiển: RC-N3;Thiết kế: Gập gọn;Trọng lượng: 249g;Gimbal: 3 trục' ELSE specs END,
  description = CASE WHEN description='Khung bảo vệ cánh quạt gập lại quanh thân để tiết kiệm chỗ trong túi. Camera hỗ trợ quay HDR cho cảnh có vùng sáng và bóng râm chênh lệch lớn.

RC-N3 sử dụng điện thoại làm màn hình. Mốc 31 phút là kết quả trong điều kiện thử nghiệm của hãng.' THEN 'Khung bảo vệ cánh quạt gập lại quanh thân để tiết kiệm chỗ trong túi. Camera hỗ trợ quay HDR cho cảnh có vùng sáng và bóng râm chênh lệch lớn.

RC-N3 sử dụng điện thoại làm màn hình. Mốc 31 phút là kết quả trong điều kiện thử nghiệm của hãng.

Thời lượng bay công bố được đo trong điều kiện thử nghiệm. Gió và các lần thay đổi tốc độ có thể làm giảm thời gian thực tế. Hãy lập danh sách góc quay và dành đủ pin cho hành trình trở về.' ELSE description END
WHERE id=343 AND sku='AK-343';

UPDATE products SET
  image = CASE WHEN image='/catalog/344-1.webp' AND gallery='/catalog/344-2.webp' THEN '/catalog/344-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/344-1.webp' AND gallery='/catalog/344-2.webp' THEN '/catalog/344-2.webp,/catalog/views/344-3.webp,/catalog/views/344-4.webp,/catalog/views/344-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Camera chính: CMOS 1 inch, 50 MP;Camera tele: CMOS 1/1,3 inch, 48 MP;Tiêu cự tele tương đương: 70 mm;Video: 4K 60 fps HDR;Thời gian bay: Tối đa 45 phút;Khối lượng: 724 g;Tay điều khiển: RC-N3' THEN 'Camera chính: CMOS 1 inch, 50 MP;Camera tele: CMOS 1/1,3 inch, 48 MP;Tiêu cự tele tương đương: 70 mm;Video: 4K 60 fps HDR;Thời gian bay: Tối đa 45 phút;Khối lượng: 724 g;Tay điều khiển: RC-N3;Tiêu cự góc rộng tương đương: 24 mm;Bộ nhớ trong: 42 GB' ELSE specs END,
  description = CASE WHEN description='Camera góc rộng ghi toàn cảnh, còn ống kính tele trung bình giúp tách chi tiết kiến trúc khỏi hậu cảnh. Hai góc nhìn tạo nhiều lựa chọn khi dựng cùng một phân đoạn.

Bản cơ bản đi kèm RC-N3 dùng màn hình điện thoại. Thời lượng mỗi chuyến bay thay đổi theo gió và chế độ ghi hình.' THEN 'Camera góc rộng ghi toàn cảnh, còn ống kính tele trung bình giúp tách chi tiết kiến trúc khỏi hậu cảnh. Hai góc nhìn tạo nhiều lựa chọn khi dựng cùng một phân đoạn.

Bản cơ bản đi kèm RC-N3 dùng màn hình điện thoại. Thời lượng mỗi chuyến bay thay đổi theo gió và chế độ ghi hình.

Thời lượng bay công bố được đo trong điều kiện thử nghiệm. Gió và các lần thay đổi tốc độ có thể làm giảm thời gian thực tế. Hãy lập danh sách góc quay và dành đủ pin cho hành trình trở về.' ELSE description END
WHERE id=344 AND sku='AK-344';

UPDATE products SET
  image = CASE WHEN image='/catalog/345-1.webp' AND gallery='/catalog/345-2.webp,/catalog/345-3.webp' THEN '/catalog/views/345-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/345-1.webp' AND gallery='/catalog/345-2.webp,/catalog/345-3.webp' THEN '/catalog/views/345-2.webp,/catalog/views/345-3.webp,/catalog/views/345-4.webp,/catalog/views/345-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Nền tảng: PlayStation 5;Kết nối: Bluetooth, USB-C;Phản hồi: Haptic Feedback;Cò bấm: Adaptive Triggers;Bàn di chuột: Đa điểm;Khối lượng: 280 g;Màu: Xanh;Model: CFI-ZCT1G 05' THEN 'Nền tảng: PlayStation 5;Kết nối: Bluetooth, USB-C;Phản hồi: Haptic Feedback;Cò bấm: Adaptive Triggers;Bàn di chuột: Đa điểm;Khối lượng: 280 g;Màu: Xanh;Model: CFI-ZCT1G 05;Kích thước: 160 x 66 x 106 mm;Màu sắc: Xanh dương;Phiên bản: DualSense;Số tay cầm đi kèm: 1 cái;Trọng lượng: 0.28 kg;Touchpad: 2 Point Touch Pad, Capacitive Type, Click Mechanism;Monitor: SIXAXIS motion sensing system (three-axis gyroscope + three-axis accelerometer);Audio: Built-in Microphone Array, Built-in Mono Speaker, Stereo Headset Jack' ELSE specs END,
  description = CASE WHEN description='Tay cầm DualSense truyền phản hồi rung và thay đổi lực cản ở cò bấm trong các trò chơi hỗ trợ. Bàn cảm ứng nằm giữa hai cụm phím chính.

Bạn có thể dùng cáp USB-C để sạc. Khả năng hỗ trợ từng tính năng khi chơi trên PC tùy thuộc trò chơi.' THEN 'Tay cầm DualSense truyền phản hồi rung và thay đổi lực cản ở cò bấm trong các trò chơi hỗ trợ. Bàn cảm ứng nằm giữa hai cụm phím chính.

Bạn có thể dùng cáp USB-C để sạc. Khả năng hỗ trợ từng tính năng khi chơi trên PC tùy thuộc trò chơi.

Hãy kiểm tra nền tảng tương thích và chọn chế độ kết nối phù hợp trước khi mở trò chơi. Trong phần cài đặt, bạn có thể điều chỉnh vùng chết của cần analog để nhân vật phản hồi đúng với thao tác tay.' ELSE description END
WHERE id=345 AND sku='AK-345';

UPDATE products SET
  image = CASE WHEN image='/catalog/346-1.webp' AND gallery='/catalog/346-2.webp,/catalog/346-3.webp' THEN '/catalog/346-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/346-1.webp' AND gallery='/catalog/346-2.webp,/catalog/346-3.webp' THEN '/catalog/346-2.webp,/catalog/346-3.webp,/catalog/views/346-4.webp,/catalog/views/346-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Nền tảng: Xbox Series X/S, PC;Kết nối: Có dây;Đầu cáp: USB-A sang USB-C;Bố cục: Xbox;Cần analog: Bất đối xứng;Tần số phản hồi PC: Tối đa 1000 Hz;Màu: Trắng' THEN 'Nền tảng: Xbox Series X/S, PC;Kết nối: Có dây;Đầu cáp: USB-A sang USB-C;Bố cục: Xbox;Cần analog: Bất đối xứng;Tần số phản hồi PC: Tối đa 1000 Hz;Màu: Trắng;Cổng kết nối: USB Type-C (tay cầm), USB Type-A (đầu cáp), Audio 3.5mm;Kiểu layout: Xbox Layout, ABXY, 2 analog bất đối xứng, D-Pad 8 hướng;Polling Rate: 1000 Hz;Tính năng rung: Có, hỗ trợ điều chỉnh cường độ rung' ELSE specs END,
  description = CASE WHEN description='Thiết kế có dây cho phép chơi lâu mà không phải theo dõi mức pin. Cần analog bố trí lệch theo kiểu tay cầm Xbox.

Chế độ phản hồi tốc độ cao dành cho PC. Hãy kiểm tra khoảng cách từ cổng USB đến vị trí ngồi trước khi bố trí góc chơi.' THEN 'Thiết kế có dây cho phép chơi lâu mà không phải theo dõi mức pin. Cần analog bố trí lệch theo kiểu tay cầm Xbox.

Chế độ phản hồi tốc độ cao dành cho PC. Hãy kiểm tra khoảng cách từ cổng USB đến vị trí ngồi trước khi bố trí góc chơi.

Hãy kiểm tra nền tảng tương thích và chọn chế độ kết nối phù hợp trước khi mở trò chơi. Trong phần cài đặt, bạn có thể điều chỉnh vùng chết của cần analog để nhân vật phản hồi đúng với thao tác tay.' ELSE description END
WHERE id=346 AND sku='AK-346';

UPDATE products SET
  image = CASE WHEN image='/catalog/347-1.webp' AND gallery='/catalog/347-2.webp,/catalog/347-3.webp' THEN '/catalog/347-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/347-1.webp' AND gallery='/catalog/347-2.webp,/catalog/347-3.webp' THEN '/catalog/347-2.webp,/catalog/347-3.webp,/catalog/views/347-4.webp,/catalog/views/347-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Cảm biến: HERO 25K;Độ nhạy: Tối đa 25600 DPI;Kết nối: LIGHTSPEED 2,4 GHz;Số nút lập trình: 11;Tần số phản hồi: 1000 Hz;Pin: Li-ion sạc lại;Màu: Đen' THEN 'Cảm biến: HERO 25K;Độ nhạy: Tối đa 25600 DPI;Kết nối: LIGHTSPEED 2,4 GHz;Số nút lập trình: 11;Tần số phản hồi: 1000 Hz;Pin: Li-ion sạc lại;Màu: Đen;Loại pin: Pin sạc Li-ion;Khối lượng: 114 g;Kích thước: 132 × 75 × 40 mm;Tạ điều chỉnh: Tối đa 16 g' ELSE specs END,
  description = CASE WHEN description='Các nút bổ sung gần ngón cái giúp gán thao tác thường dùng trong trò chơi và phần mềm sáng tạo. Con lăn có thể chuyển giữa cuộn từng nấc và cuộn tự do.

Cấu hình độ nhạy và chức năng nút trong Logitech G HUB để dùng các thiết lập khác nhau cho từng ứng dụng.' THEN 'Các nút bổ sung gần ngón cái giúp gán thao tác thường dùng trong trò chơi và phần mềm sáng tạo. Con lăn có thể chuyển giữa cuộn từng nấc và cuộn tự do.

Cấu hình độ nhạy và chức năng nút trong Logitech G HUB để dùng các thiết lập khác nhau cho từng ứng dụng.

DPI và độ nhạy trong game cùng quyết định quãng đường ngắm. Hãy thử một lần rê chuột ngang bàn di và chỉ thay đổi một thông số mỗi lần để tìm thiết lập phù hợp.' ELSE description END
WHERE id=347 AND sku='AK-347';

UPDATE products SET
  image = CASE WHEN image='/catalog/348-1.webp' AND gallery='/catalog/348-2.webp' THEN '/catalog/348-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/348-1.webp' AND gallery='/catalog/348-2.webp' THEN '/catalog/348-2.webp,/catalog/views/348-3.webp,/catalog/views/348-4.webp,/catalog/views/348-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Cảm biến: Quang học;Độ nhạy: 200–8000 DPI;Kết nối: USB có dây;Tần số phản hồi: 1000 Hz;Số nút: 6;Khối lượng: 85 g;Đèn: RGB;Màu: Đen' THEN 'Cảm biến: Quang học;Độ nhạy: 200–8000 DPI;Kết nối: USB có dây;Tần số phản hồi: 1000 Hz;Số nút: 6;Khối lượng: 85 g;Đèn: RGB;Màu: Đen;Độ phân giải (DPI): 200 - 8000 DPI;Đèn LED: RGB 16.8 triệu màu' ELSE specs END,
  description = CASE WHEN description='Thân chuột gọn với hai phím bên và nút đổi độ nhạy ngay sau con lăn. Kết nối USB có dây phù hợp cho máy cố định tại bàn.

Phần mềm G HUB cho phép lưu các mức DPI và đổi hiệu ứng ánh sáng theo sở thích.' THEN 'Thân chuột gọn với hai phím bên và nút đổi độ nhạy ngay sau con lăn. Kết nối USB có dây phù hợp cho máy cố định tại bàn.

Phần mềm G HUB cho phép lưu các mức DPI và đổi hiệu ứng ánh sáng theo sở thích.

DPI và độ nhạy trong game cùng quyết định quãng đường ngắm. Hãy thử một lần rê chuột ngang bàn di và chỉ thay đổi một thông số mỗi lần để tìm thiết lập phù hợp.' ELSE description END
WHERE id=348 AND sku='AK-348';

UPDATE products SET
  image = CASE WHEN image='/catalog/349-1.webp' AND gallery='/catalog/349-2.webp,/catalog/349-3.webp' THEN '/catalog/349-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/349-1.webp' AND gallery='/catalog/349-2.webp,/catalog/349-3.webp' THEN '/catalog/349-2.webp,/catalog/349-3.webp,/catalog/views/349-4.webp,/catalog/views/349-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='CPU: AMD Ryzen Z2 A;Đồ họa: AMD Radeon;RAM: 16 GB;Loại RAM: LPDDR5;SSD: 512 GB;Màn hình: 7 inch;Độ phân giải: 1920 × 1080;Độ sáng: 500 nit;Tỷ lệ: 16:9' THEN 'CPU: AMD Ryzen Z2 A;Đồ họa: AMD Radeon;RAM: 16 GB;Loại RAM: LPDDR5;SSD: 512 GB;Màn hình: 7 inch;Độ phân giải: 1920 × 1080;Độ sáng: 500 nit;Tỷ lệ: 16:9;GPU: AMD Radeon™ Graphics;Ổ cứng: 512GB PCIe® 4.0 NVMe™ M.2 SSD (1 slot 2280);AURA SYNC: Có;Wifi: Wi-Fi 6E(802.11ax) (Triple band) (2*2);Bluetooth: Bluetooth 5.2;Bảo mật: Fingerprint Sensor Microsoft Pluton security processor;Hệ điều hành: Windows 11 Home;Pin: 60WHrs, 4S1P, 4-cell Li-ion;Trọng lượng: 670 g (1.48 lbs);Màu sắc: White;Kích thước: 29.0 x 12.1 x 2.75 ~ 5.09 cm' ELSE specs END,
  description = CASE WHEN description='Màn hình Full HD nằm giữa hai cụm điều khiển, giúp chơi game PC mà không cần đặt máy trên bàn. Bộ nhớ LPDDR5 chạy ở chế độ kênh đôi.

Ổ SSD M.2 2280 có dung lượng 512 GB. Hãy kiểm tra dung lượng yêu cầu của các tựa game lớn trước khi cài.' THEN 'Màn hình Full HD nằm giữa hai cụm điều khiển, giúp chơi game PC mà không cần đặt máy trên bàn. Bộ nhớ LPDDR5 chạy ở chế độ kênh đôi.

Ổ SSD M.2 2280 có dung lượng 512 GB. Hãy kiểm tra dung lượng yêu cầu của các tựa game lớn trước khi cài.

Dung lượng khả dụng sau khi cài hệ thống sẽ thấp hơn bộ nhớ danh định. Hãy chừa chỗ cho bản cập nhật và kiểm tra cách đồng bộ dữ liệu lưu trước khi gỡ trò chơi để chuyển sang tựa khác.' ELSE description END
WHERE id=349 AND sku='AK-349';

UPDATE products SET
  image = CASE WHEN image='/catalog/350-1.webp' AND gallery='/catalog/350-2.webp,/catalog/350-3.webp' THEN '/catalog/350-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/350-1.webp' AND gallery='/catalog/350-2.webp,/catalog/350-3.webp' THEN '/catalog/350-2.webp,/catalog/350-3.webp,/catalog/views/350-4.webp,/catalog/views/350-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='CPU: Core Ultra 7 258V;Đồ họa: Intel Arc 140V;RAM: 32 GB;Loại RAM: LPDDR5X;SSD: 1 TB;Màn hình: 8 inch;Độ phân giải: 1920 × 1200;Tần số: 120 Hz;Độ sáng: 500 nit' THEN 'CPU: Core Ultra 7 258V;Đồ họa: Intel Arc 140V;RAM: 32 GB;Loại RAM: LPDDR5X;SSD: 1 TB;Màn hình: 8 inch;Độ phân giải: 1920 × 1200;Tần số: 120 Hz;Độ sáng: 500 nit;Ổ lưu trữ: 1TB M.2 2230 SSD slot (NVMe PCIe Gen4);Card đồ họa: Up to Intel® Arc™ 140V GPU;Cổng giao tiếp: 1x Micro SD Card Reader 2x Thunderbolt™ 4 (DisplayPort™/ Power Delivery 3.0);Audio: 2x 2W Speaker 1x Mic-in/Headphone-out Combo Jack;Wifi: Wi-Fi 7;Bluetooth: Bluetooth 5.4;Hệ điều hành: Windows 11 Home;Pin: 80 Battery (Whr) 6 Cell, 65W PD adapter;Trọng lượng: 795g;Màu sắc: Sandstorm;Kích thước: 299 x 126 x 24mm' ELSE specs END,
  description = CASE WHEN description='Màn hình cảm ứng tỷ lệ 16:10 dành thêm chiều cao cho bản đồ và bảng điều khiển. Bộ nhớ 32 GB được chia sẻ giữa các ứng dụng và đồ họa tích hợp.

SSD 1 TB cung cấp chỗ cho nhiều trò chơi. Bạn có thể điều chỉnh mức đồ họa để ưu tiên thời lượng sử dụng khi di chuyển.' THEN 'Màn hình cảm ứng tỷ lệ 16:10 dành thêm chiều cao cho bản đồ và bảng điều khiển. Bộ nhớ 32 GB được chia sẻ giữa các ứng dụng và đồ họa tích hợp.

SSD 1 TB cung cấp chỗ cho nhiều trò chơi. Bạn có thể điều chỉnh mức đồ họa để ưu tiên thời lượng sử dụng khi di chuyển.

Dung lượng khả dụng sau khi cài hệ thống sẽ thấp hơn bộ nhớ danh định. Hãy chừa chỗ cho bản cập nhật và kiểm tra cách đồng bộ dữ liệu lưu trước khi gỡ trò chơi để chuyển sang tựa khác.' ELSE description END
WHERE id=350 AND sku='AK-350';

UPDATE products SET
  image = CASE WHEN image='/catalog/351-1.webp' AND gallery='/catalog/351-2.webp,/catalog/351-3.webp' THEN '/catalog/351-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/351-1.webp' AND gallery='/catalog/351-2.webp,/catalog/351-3.webp' THEN '/catalog/351-2.webp,/catalog/351-3.webp,/catalog/views/351-4.webp,/catalog/views/351-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Diện tích: 25–43 m²;Lưu lượng CADR: 360 m³/giờ;Độ ồn: Tối đa 61 dB(A);Kích thước: 240 × 240 × 533,5 mm;Khối lượng: 4,8 kg;Model: AC-M17-SC;Bộ lọc: Thay thế được' THEN 'Diện tích: 25–43 m²;Lưu lượng CADR: 360 m³/giờ;Độ ồn: Tối đa 61 dB(A);Kích thước: 240 × 240 × 533,5 mm;Khối lượng: 4,8 kg;Model: AC-M17-SC;Bộ lọc: Thay thế được;Cảm biến: Bụi mịn PM2.5;Kết nối: Wi-Fi 2,4 GHz' ELSE specs END,
  description = CASE WHEN description='Thân máy có đáy vuông cạnh 24 cm, thuận tiện đặt cạnh bàn hoặc sát khu vực sinh hoạt. Lưu lượng lọc hạt 360 m³ mỗi giờ phù hợp với phòng cỡ vừa.

Chọn vị trí thoáng cho các mặt hút khí và theo dõi thời điểm thay lõi để duy trì lưu lượng.' THEN 'Thân máy có đáy vuông cạnh 24 cm, thuận tiện đặt cạnh bàn hoặc sát khu vực sinh hoạt. Lưu lượng lọc hạt 360 m³ mỗi giờ phù hợp với phòng cỡ vừa.

Chọn vị trí thoáng cho các mặt hút khí và theo dõi thời điểm thay lõi để duy trì lưu lượng.

Diện tích sử dụng trong thông số là mốc tham khảo khi chọn phòng. Đồ nội thất và cách chia phòng có thể ảnh hưởng đến hiệu quả thực tế. Hãy dành khoảng trống quanh thiết bị để dễ vệ sinh và bảo trì.' ELSE description END
WHERE id=351 AND sku='AK-351';

UPDATE products SET
  image = CASE WHEN image='/catalog/352-1.webp' AND gallery='/catalog/352-2.webp,/catalog/352-3.webp' THEN '/catalog/352-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/352-1.webp' AND gallery='/catalog/352-2.webp,/catalog/352-3.webp' THEN '/catalog/352-2.webp,/catalog/352-3.webp,/catalog/views/352-4.webp,/catalog/views/352-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Công suất: 45 W;Pin danh định: 3200 mAh;Pin định mức: 2900 mAh;Điện áp: 14,4 V;Đường kính: 325 mm;Chiều cao: 98 mm;Khối lượng: 3,5 kg;Model: D106' THEN 'Công suất: 45 W;Pin danh định: 3200 mAh;Pin định mức: 2900 mAh;Điện áp: 14,4 V;Đường kính: 325 mm;Chiều cao: 98 mm;Khối lượng: 3,5 kg;Model: D106;Điện áp sạc: 20 V;Điều hướng: Laser LDS' ELSE specs END,
  description = CASE WHEN description='Robot có thân tròn đường kính 32,5 cm để di chuyển quanh chân bàn ghế. Chức năng hút và lau giúp duy trì sàn sạch giữa các lần vệ sinh kỹ.

Đo khoảng hở dưới ghế và giường so với chiều cao 98 mm của máy, đồng thời chừa lối trống trước đế sạc.' THEN 'Robot có thân tròn đường kính 32,5 cm để di chuyển quanh chân bàn ghế. Chức năng hút và lau giúp duy trì sàn sạch giữa các lần vệ sinh kỹ.

Đo khoảng hở dưới ghế và giường so với chiều cao 98 mm của máy, đồng thời chừa lối trống trước đế sạc.

Diện tích sử dụng trong thông số là mốc tham khảo khi chọn phòng. Đồ nội thất và cách chia phòng có thể ảnh hưởng đến hiệu quả thực tế. Hãy dành khoảng trống quanh thiết bị để dễ vệ sinh và bảo trì.' ELSE description END
WHERE id=352 AND sku='AK-352';

UPDATE products SET
  image = CASE WHEN image='/catalog/353-1.webp' AND gallery='/catalog/353-2.webp,/catalog/353-3.webp' THEN '/catalog/353-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/353-1.webp' AND gallery='/catalog/353-2.webp,/catalog/353-3.webp' THEN '/catalog/353-2.webp,/catalog/views/353-3.webp,/catalog/views/353-4.webp,/catalog/views/353-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Dung tích: 6,5 lít;Công suất: 1800 W;Điện áp: 220–240 V;Tần số điện: 50–60 Hz;Kết nối: Wi-Fi 2,4 GHz;Khối lượng: 5,4 kg;Kích thước: 389 × 287 × 317 mm;Model: MAF10' THEN 'Dung tích: 6,5 lít;Công suất: 1800 W;Điện áp: 220–240 V;Tần số điện: 50–60 Hz;Kết nối: Wi-Fi 2,4 GHz;Khối lượng: 5,4 kg;Kích thước: 389 × 287 × 317 mm;Model: MAF10;Cả bao bì: 6,5 kg;Điều khiển: Xiaomi Home' ELSE specs END,
  description = CASE WHEN description='Giỏ chiên 6,5 lít có đủ diện tích để xếp nhiều phần thực phẩm trong một mẻ. Kết nối Wi-Fi giúp theo dõi quá trình nấu qua ứng dụng.

Khi bố trí trên kệ, hãy tính thêm khoảng kéo giỏ ra phía trước và khoảng trống cho luồng khí phía sau.' THEN 'Giỏ chiên 6,5 lít có đủ diện tích để xếp nhiều phần thực phẩm trong một mẻ. Kết nối Wi-Fi giúp theo dõi quá trình nấu qua ứng dụng.

Khi bố trí trên kệ, hãy tính thêm khoảng kéo giỏ ra phía trước và khoảng trống cho luồng khí phía sau.

Khi đo vị trí đặt máy, hãy tính thêm khoảng trống để mở nắp hoặc cửa và lấy thực phẩm ra ngoài. Các bộ phận thường xuyên tiếp xúc với thực phẩm cần được vệ sinh theo hướng dẫn đi kèm.' ELSE description END
WHERE id=353 AND sku='AK-353';

UPDATE products SET
  image = CASE WHEN image='/catalog/354-1.webp' AND gallery='/catalog/354-2.webp,/catalog/354-3.webp' THEN '/catalog/354-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/354-1.webp' AND gallery='/catalog/354-2.webp,/catalog/354-3.webp' THEN '/catalog/354-2.webp,/catalog/354-3.webp,/catalog/views/354-4.webp,/catalog/views/354-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Dung tích: 4 lít;Công suất: 1600 W;Điện áp: 220–240 V;Tần số điện: 50–60 Hz;Kết nối: Wi-Fi 2,4 GHz;Kích thước: 251 × 335 × 304 mm;Màu: Trắng' THEN 'Dung tích: 4 lít;Công suất: 1600 W;Điện áp: 220–240 V;Tần số điện: 50–60 Hz;Kết nối: Wi-Fi 2,4 GHz;Kích thước: 251 × 335 × 304 mm;Màu: Trắng;Khối lượng: 3,9 kg;Cả bao bì: 5,2 kg;Vật liệu rổ: Hợp kim' ELSE specs END,
  description = CASE WHEN description='Cửa sổ trên giỏ cho phép quan sát màu thực phẩm trong lúc nấu mà không phải kéo giỏ ra liên tục. Thân nồi rộng khoảng 25 cm phù hợp với quầy bếp nhỏ.

Kết nối nồi với mạng Wi-Fi 2,4 GHz để dùng các tính năng điều khiển trong ứng dụng Xiaomi Home.' THEN 'Cửa sổ trên giỏ cho phép quan sát màu thực phẩm trong lúc nấu mà không phải kéo giỏ ra liên tục. Thân nồi rộng khoảng 25 cm phù hợp với quầy bếp nhỏ.

Kết nối nồi với mạng Wi-Fi 2,4 GHz để dùng các tính năng điều khiển trong ứng dụng Xiaomi Home.

Khi đo vị trí đặt máy, hãy tính thêm khoảng trống để mở nắp hoặc cửa và lấy thực phẩm ra ngoài. Các bộ phận thường xuyên tiếp xúc với thực phẩm cần được vệ sinh theo hướng dẫn đi kèm.' ELSE description END
WHERE id=354 AND sku='AK-354';

UPDATE products SET
  image = CASE WHEN image='/catalog/355-1.webp' AND gallery='/catalog/355-2.webp' THEN '/catalog/355-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/355-1.webp' AND gallery='/catalog/355-2.webp' THEN '/catalog/355-2.webp,/catalog/views/355-3.webp,/catalog/views/355-4.webp,/catalog/views/355-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Màn hình: AMOLED 2,07 inch;Độ phân giải: 432 × 514;Tần số: 60 Hz;Độ sáng HBM: 1500 nit;Pin: 550 mAh;Thời gian dùng điển hình: 24 ngày;Khối lượng thân: 33,5 g;Khung: Hợp kim nhôm' THEN 'Màn hình: AMOLED 2,07 inch;Độ phân giải: 432 × 514;Tần số: 60 Hz;Độ sáng HBM: 1500 nit;Pin: 550 mAh;Thời gian dùng điển hình: 24 ngày;Khối lượng thân: 33,5 g;Khung: Hợp kim nhôm;Kháng nước: 5 ATM;Ứng dụng: Mi Fitness;Định vị: GNSS;Kết nối: Bluetooth 5.3' ELSE specs END,
  description = CASE WHEN description='Mặt chữ nhật hiển thị nhiều dòng thông báo cùng lúc. Khung nhôm và thân đồng hồ nặng khoảng 33,5 g khi chưa gắn dây.

Bạn có thể nghe gọi qua Bluetooth khi điện thoại ở gần. Thời lượng pin phụ thuộc vào độ sáng, cuộc gọi và tần suất tập luyện.' THEN 'Mặt chữ nhật hiển thị nhiều dòng thông báo cùng lúc. Khung nhôm và thân đồng hồ nặng khoảng 33,5 g khi chưa gắn dây.

Bạn có thể nghe gọi qua Bluetooth khi điện thoại ở gần. Thời lượng pin phụ thuộc vào độ sáng, cuộc gọi và tần suất tập luyện.

Độ sáng, số thông báo và thời gian bật màn hình ảnh hưởng đến số ngày sử dụng giữa hai lần sạc. Khi tập ngoài trời, hãy chọn mặt đồng hồ có độ tương phản cao để xem nhanh thời gian và tiến độ.' ELSE description END
WHERE id=355 AND sku='AK-355';

UPDATE products SET
  image = CASE WHEN image='/catalog/356-1.webp' AND gallery='/catalog/356-2.webp,/catalog/356-3.webp' THEN '/catalog/356-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/356-1.webp' AND gallery='/catalog/356-2.webp,/catalog/356-3.webp' THEN '/catalog/356-2.webp,/catalog/356-3.webp,/catalog/views/356-4.webp,/catalog/views/356-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Màn hình: AMOLED 1,43 inch;Độ phân giải: 466 × 466;Tần số: 60 Hz;Độ sáng HBM: 1500 nit;Pin: 486 mAh;Thời gian dùng điển hình: 15 ngày;Khối lượng thân: 44,5 g;Khung: Hợp kim nhôm' THEN 'Màn hình: AMOLED 1,43 inch;Độ phân giải: 466 × 466;Tần số: 60 Hz;Độ sáng HBM: 1500 nit;Pin: 486 mAh;Thời gian dùng điển hình: 15 ngày;Khối lượng thân: 44,5 g;Khung: Hợp kim nhôm;Kháng nước: 5 ATM;Ứng dụng: Mi Fitness;Định vị: GNSS;Kết nối: Bluetooth 5.3' ELSE specs END,
  description = CASE WHEN description='Mặt tròn 466 × 466 điểm ảnh phù hợp với giao diện kim truyền thống lẫn mặt số thể thao. Loa và micro cho phép nhận cuộc gọi khi kết nối điện thoại.

Thân đồng hồ rộng 47,3 mm. Nên đối chiếu với bề ngang cổ tay khi chọn giữa mặt tròn và vòng đeo nhỏ gọn.' THEN 'Mặt tròn 466 × 466 điểm ảnh phù hợp với giao diện kim truyền thống lẫn mặt số thể thao. Loa và micro cho phép nhận cuộc gọi khi kết nối điện thoại.

Thân đồng hồ rộng 47,3 mm. Nên đối chiếu với bề ngang cổ tay khi chọn giữa mặt tròn và vòng đeo nhỏ gọn.

Độ sáng, số thông báo và thời gian bật màn hình ảnh hưởng đến số ngày sử dụng giữa hai lần sạc. Khi tập ngoài trời, hãy chọn mặt đồng hồ có độ tương phản cao để xem nhanh thời gian và tiến độ.' ELSE description END
WHERE id=356 AND sku='AK-356';

UPDATE products SET
  image = CASE WHEN image='/catalog/357-1.webp' AND gallery='/catalog/357-2.webp' THEN '/catalog/357-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/357-1.webp' AND gallery='/catalog/357-2.webp' THEN '/catalog/357-2.webp,/catalog/views/357-3.webp,/catalog/views/357-4.webp,/catalog/views/357-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Màn hình: AMOLED 1,62 inch;Độ phân giải: 192 × 490;Độ sáng: 1200 nit;Pin: 233 mAh;Sạc: Từ tính;Thời gian sạc: Khoảng 1 giờ;Thời gian dùng điển hình: 21 ngày;Khối lượng thân: 15,8 g' THEN 'Màn hình: AMOLED 1,62 inch;Độ phân giải: 192 × 490;Độ sáng: 1200 nit;Pin: 233 mAh;Sạc: Từ tính;Thời gian sạc: Khoảng 1 giờ;Thời gian dùng điển hình: 21 ngày;Khối lượng thân: 15,8 g;Kháng nước: 5 ATM;Ứng dụng: Mi Fitness;Kết nối: Bluetooth 5.4' ELSE specs END,
  description = CASE WHEN description='Thân vòng hẹp và nhẹ giúp giảm vướng khi gõ phím hoặc vận động. Màn hình dọc dành cho thông báo ngắn và các chỉ số tập luyện.

Dây TPU đi kèm có thể điều chỉnh cho cổ tay khoảng 135–210 mm. Đầu sạc từ tính gắn vào mặt sau của vòng.' THEN 'Thân vòng hẹp và nhẹ giúp giảm vướng khi gõ phím hoặc vận động. Màn hình dọc dành cho thông báo ngắn và các chỉ số tập luyện.

Dây TPU đi kèm có thể điều chỉnh cho cổ tay khoảng 135–210 mm. Đầu sạc từ tính gắn vào mặt sau của vòng.

Đeo vòng vừa vặn để cảm biến tiếp xúc ổn định với cổ tay khi vận động. Đồng bộ với ứng dụng điện thoại sau buổi tập để xem lại các khoảng hoạt động và so sánh tiến độ giữa các ngày.' ELSE description END
WHERE id=357 AND sku='AK-357';

UPDATE products SET
  image = CASE WHEN image='/catalog/358-1.webp' AND gallery='/catalog/358-2.webp,/catalog/358-3.webp' THEN '/catalog/358-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/358-1.webp' AND gallery='/catalog/358-2.webp,/catalog/358-3.webp' THEN '/catalog/358-2.webp,/catalog/358-3.webp,/catalog/views/358-4.webp,/catalog/views/358-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Màn hình: AMOLED 1,74 inch;Độ phân giải: 336 × 480;Độ sáng: 1200 nit;Pin: 350 mAh;Kết nối: Bluetooth 5.4;Định vị: GNSS;Khối lượng thân: 24,5 g;Kích thước: 43,27 × 32,49 × 10,8 mm' THEN 'Màn hình: AMOLED 1,74 inch;Độ phân giải: 336 × 480;Độ sáng: 1200 nit;Pin: 350 mAh;Kết nối: Bluetooth 5.4;Định vị: GNSS;Khối lượng thân: 24,5 g;Kích thước: 43,27 × 32,49 × 10,8 mm;Kháng nước: 5 ATM;Ứng dụng: Mi Fitness;Sạc: Từ tính' ELSE specs END,
  description = CASE WHEN description='Màn hình rộng hơn bản Smart Band 9 giúp xem nhiều chỉ số trong cùng một buổi tập. Định vị GNSS tích hợp hỗ trợ ghi lại lộ trình ngoài trời.

Khi theo dõi quãng đường, hãy chờ vòng nhận tín hiệu định vị trước khi bắt đầu. Sử dụng GNSS thường xuyên sẽ làm pin giảm nhanh hơn.' THEN 'Màn hình rộng hơn bản Smart Band 9 giúp xem nhiều chỉ số trong cùng một buổi tập. Định vị GNSS tích hợp hỗ trợ ghi lại lộ trình ngoài trời.

Khi theo dõi quãng đường, hãy chờ vòng nhận tín hiệu định vị trước khi bắt đầu. Sử dụng GNSS thường xuyên sẽ làm pin giảm nhanh hơn.

Đeo vòng vừa vặn để cảm biến tiếp xúc ổn định với cổ tay khi vận động. Đồng bộ với ứng dụng điện thoại sau buổi tập để xem lại các khoảng hoạt động và so sánh tiến độ giữa các ngày.' ELSE description END
WHERE id=358 AND sku='AK-358';

UPDATE products SET
  image = CASE WHEN image='/catalog/201-1.webp' AND gallery='/catalog/201-2.webp,/catalog/201-3.webp' THEN '/catalog/201-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/201-1.webp' AND gallery='/catalog/201-2.webp,/catalog/201-3.webp' THEN '/catalog/201-2.webp,/catalog/201-3.webp,/catalog/views/201-4.webp,/catalog/views/201-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Socket: AM4;Kiến trúc: Zen 3;Số nhân: 6;Số luồng: 12;Xung cơ bản: 3,7 GHz;Boost tối đa: 4,6 GHz;Cache L3: 32 MB;TDP: 65 W;Bộ nhớ: DDR4-3200;Đồ họa: Cần card rời;Màu: Bạc' THEN 'Socket: AM4;Kiến trúc: Zen 3;Số nhân: 6;Số luồng: 12;Xung cơ bản: 3,7 GHz;Boost tối đa: 4,6 GHz;Cache L3: 32 MB;TDP: 65 W;Bộ nhớ: DDR4-3200;Đồ họa: Cần card rời;Màu: Bạc;Tiến trình: 7 nm;Cache L2: 3 MB;Kênh bộ nhớ: 2;PCI Express: 4.0;Tốc độ RAM tiêu chuẩn: DDR4-3200' ELSE specs END,
  description = CASE WHEN description='Ryzen 5 5600X sử dụng kiến trúc Zen 3 với 6 nhân và 12 luồng. Bộ nhớ đệm L3 32 MB giúp các nhân truy cập nhanh dữ liệu thường dùng khi chơi game hoặc xử lý ảnh.

Nếu nâng cấp máy AM4, hãy kiểm tra phiên bản BIOS của bo mạch chủ trước khi lắp. Bạn cần card đồ họa rời để xuất hình và bộ nhớ DDR4.' THEN 'Ryzen 5 5600X sử dụng kiến trúc Zen 3 với 6 nhân và 12 luồng. Bộ nhớ đệm L3 32 MB giúp các nhân truy cập nhanh dữ liệu thường dùng khi chơi game hoặc xử lý ảnh.

Nếu nâng cấp máy AM4, hãy kiểm tra phiên bản BIOS của bo mạch chủ trước khi lắp. Bạn cần card đồ họa rời để xuất hình và bộ nhớ DDR4.

Khi nâng cấp máy cũ, hãy tra danh sách CPU được hỗ trợ theo đúng phiên bản bo mạch và BIOS. Bộ nhớ đệm L3 giữ dữ liệu thường dùng gần các nhân xử lý, còn TDP là thông số cần đối chiếu khi chọn tản nhiệt.' ELSE description END
WHERE id=201 AND sku='R5-5600X';

UPDATE products SET
  image = CASE WHEN image='/catalog/202-1.webp' AND gallery='/catalog/202-2.webp,/catalog/202-3.webp' THEN '/catalog/202-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/202-1.webp' AND gallery='/catalog/202-2.webp,/catalog/202-3.webp' THEN '/catalog/202-2.webp,/catalog/202-3.webp,/catalog/views/202-4.webp,/catalog/views/202-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Socket: AM4;Kiến trúc: Zen 3;Số nhân: 8;Số luồng: 16;Xung cơ bản: 3,8 GHz;Boost tối đa: 4,7 GHz;Cache L3: 32 MB;TDP: 105 W;Bộ nhớ: DDR4-3200;Đồ họa: Cần card rời;Màu: Bạc' THEN 'Socket: AM4;Kiến trúc: Zen 3;Số nhân: 8;Số luồng: 16;Xung cơ bản: 3,8 GHz;Boost tối đa: 4,7 GHz;Cache L3: 32 MB;TDP: 105 W;Bộ nhớ: DDR4-3200;Đồ họa: Cần card rời;Màu: Bạc;Tiến trình: 7 nm;Cache L2: 4 MB;Kênh bộ nhớ: 2;PCI Express: 4.0;Tốc độ RAM tiêu chuẩn: DDR4-3200' ELSE specs END,
  description = CASE WHEN description='8 nhân và 16 luồng phù hợp với tác vụ dựng video và chạy nhiều ứng dụng. Chuẩn bị tản nhiệt tương thích AM4 và card đồ họa rời khi lắp máy.' THEN '8 nhân và 16 luồng phù hợp với tác vụ dựng video và chạy nhiều ứng dụng. Chuẩn bị tản nhiệt tương thích AM4 và card đồ họa rời khi lắp máy.

Khi nâng cấp máy cũ, hãy tra danh sách CPU được hỗ trợ theo đúng phiên bản bo mạch và BIOS. Bộ nhớ đệm L3 giữ dữ liệu thường dùng gần các nhân xử lý, còn TDP là thông số cần đối chiếu khi chọn tản nhiệt.' ELSE description END
WHERE id=202 AND sku='R7-5800X';

UPDATE products SET
  image = CASE WHEN image='/catalog/401-1.webp' AND gallery='/catalog/401-2.webp,/catalog/401-3.webp' THEN '/catalog/401-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/401-1.webp' AND gallery='/catalog/401-2.webp,/catalog/401-3.webp' THEN '/catalog/401-2.webp,/catalog/401-3.webp,/catalog/views/401-4.webp,/catalog/views/401-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Số nhân: 6;Số luồng: 12;Xung cơ bản: 3,6 GHz;Boost tối đa: 4,4 GHz;Cache L3: 16 MB;TDP: 65 W;Đồ họa: Radeon tích hợp;Socket: AM4;Bộ nhớ: DDR4' THEN 'Số nhân: 6;Số luồng: 12;Xung cơ bản: 3,6 GHz;Boost tối đa: 4,4 GHz;Cache L3: 16 MB;TDP: 65 W;Đồ họa: Radeon tích hợp;Socket: AM4;Bộ nhớ: DDR4;Kiến trúc: Zen 3;Tiến trình: 7 nm;Cache L2: 3 MB;Kênh bộ nhớ: 2;PCI Express: 3.0;Tốc độ RAM tiêu chuẩn: DDR4-3200' ELSE specs END,
  description = CASE WHEN description='AMD Ryzen 5 5500GT mang đến 6 nhân và 12 luồng cho máy tính dùng socket AM4. Xung cơ bản 3,6 GHz có thể tăng lên tới 4,4 GHz khi điều kiện nhiệt độ cho phép. Đồ họa tích hợp cho phép xuất hình qua cổng trên bo mạch chủ.' THEN 'AMD Ryzen 5 5500GT mang đến 6 nhân và 12 luồng cho máy tính dùng socket AM4. Xung cơ bản 3,6 GHz có thể tăng lên tới 4,4 GHz khi điều kiện nhiệt độ cho phép. Đồ họa tích hợp cho phép xuất hình qua cổng trên bo mạch chủ.

Khi nâng cấp máy cũ, hãy tra danh sách CPU được hỗ trợ theo đúng phiên bản bo mạch và BIOS. Bộ nhớ đệm L3 giữ dữ liệu thường dùng gần các nhân xử lý, còn TDP là thông số cần đối chiếu khi chọn tản nhiệt.' ELSE description END
WHERE id=401 AND sku='AK-401';

UPDATE products SET
  image = CASE WHEN image='/catalog/402-1.webp' AND gallery='/catalog/402-2.webp,/catalog/402-3.webp' THEN '/catalog/402-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/402-1.webp' AND gallery='/catalog/402-2.webp,/catalog/402-3.webp' THEN '/catalog/402-2.webp,/catalog/402-3.webp,/catalog/views/402-4.webp,/catalog/views/402-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Số nhân: 8;Số luồng: 16;Xung cơ bản: 3,7 GHz;Boost tối đa: 4,6 GHz;Cache L3: 16 MB;TDP: 65 W;Đồ họa: Cần card rời;Socket: AM4;Bộ nhớ: DDR4' THEN 'Số nhân: 8;Số luồng: 16;Xung cơ bản: 3,7 GHz;Boost tối đa: 4,6 GHz;Cache L3: 16 MB;TDP: 65 W;Đồ họa: Cần card rời;Socket: AM4;Bộ nhớ: DDR4;Kiến trúc: Zen 3;Tiến trình: 7 nm;Cache L2: 4 MB;Kênh bộ nhớ: 2;PCI Express: 3.0;Tốc độ RAM tiêu chuẩn: DDR4-3200' ELSE specs END,
  description = CASE WHEN description='AMD Ryzen 7 5700 mang đến 8 nhân và 16 luồng cho máy tính dùng socket AM4. Xung cơ bản 3,7 GHz có thể tăng lên tới 4,6 GHz khi điều kiện nhiệt độ cho phép. Bạn cần thêm card đồ họa rời để xuất hình ra màn hình.' THEN 'AMD Ryzen 7 5700 mang đến 8 nhân và 16 luồng cho máy tính dùng socket AM4. Xung cơ bản 3,7 GHz có thể tăng lên tới 4,6 GHz khi điều kiện nhiệt độ cho phép. Bạn cần thêm card đồ họa rời để xuất hình ra màn hình.

Khi nâng cấp máy cũ, hãy tra danh sách CPU được hỗ trợ theo đúng phiên bản bo mạch và BIOS. Bộ nhớ đệm L3 giữ dữ liệu thường dùng gần các nhân xử lý, còn TDP là thông số cần đối chiếu khi chọn tản nhiệt.' ELSE description END
WHERE id=402 AND sku='AK-402';

UPDATE products SET
  image = CASE WHEN image='/catalog/403-1.webp' AND gallery='/catalog/403-2.webp,/catalog/403-3.webp' THEN '/catalog/403-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/403-1.webp' AND gallery='/catalog/403-2.webp,/catalog/403-3.webp' THEN '/catalog/403-2.webp,/catalog/403-3.webp,/catalog/views/403-4.webp,/catalog/views/403-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Số nhân: 6;Số luồng: 12;Xung cơ bản: 3,3 GHz;Boost tối đa: 4,4 GHz;Cache L3: 96 MB;TDP: 105 W;Đồ họa: Cần card rời;Socket: AM4;Bộ nhớ: DDR4' THEN 'Số nhân: 6;Số luồng: 12;Xung cơ bản: 3,3 GHz;Boost tối đa: 4,4 GHz;Cache L3: 96 MB;TDP: 105 W;Đồ họa: Cần card rời;Socket: AM4;Bộ nhớ: DDR4;Kiến trúc: Zen 3;Tiến trình: 7 nm;Cache L2: 3 MB;Kênh bộ nhớ: 2;PCI Express: 4.0;Tốc độ RAM tiêu chuẩn: DDR4-3200' ELSE specs END,
  description = CASE WHEN description='AMD Ryzen 5 5600X3D mang đến 6 nhân và 12 luồng cho máy tính dùng socket AM4. Xung cơ bản 3,3 GHz có thể tăng lên tới 4,4 GHz khi điều kiện nhiệt độ cho phép. Bạn cần thêm card đồ họa rời để xuất hình ra màn hình.' THEN 'AMD Ryzen 5 5600X3D mang đến 6 nhân và 12 luồng cho máy tính dùng socket AM4. Xung cơ bản 3,3 GHz có thể tăng lên tới 4,4 GHz khi điều kiện nhiệt độ cho phép. Bạn cần thêm card đồ họa rời để xuất hình ra màn hình.

Khi nâng cấp máy cũ, hãy tra danh sách CPU được hỗ trợ theo đúng phiên bản bo mạch và BIOS. Bộ nhớ đệm L3 giữ dữ liệu thường dùng gần các nhân xử lý, còn TDP là thông số cần đối chiếu khi chọn tản nhiệt.' ELSE description END
WHERE id=403 AND sku='AK-403';

UPDATE products SET
  image = CASE WHEN image='/catalog/404-1.webp' AND gallery='/catalog/404-2.webp,/catalog/404-3.webp' THEN '/catalog/404-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/404-1.webp' AND gallery='/catalog/404-2.webp,/catalog/404-3.webp' THEN '/catalog/404-2.webp,/catalog/404-3.webp,/catalog/views/404-4.webp,/catalog/views/404-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Số nhân: 6;Số luồng: 12;Xung cơ bản: 3 GHz;Boost tối đa: 4 GHz;Cache L3: 96 MB;TDP: 105 W;Đồ họa: Cần card rời;Socket: AM4;Bộ nhớ: DDR4' THEN 'Số nhân: 6;Số luồng: 12;Xung cơ bản: 3 GHz;Boost tối đa: 4 GHz;Cache L3: 96 MB;TDP: 105 W;Đồ họa: Cần card rời;Socket: AM4;Bộ nhớ: DDR4;Kiến trúc: Zen 3;Tiến trình: 7 nm;Cache L2: 3 MB;Kênh bộ nhớ: 2;PCI Express: 4.0;Tốc độ RAM tiêu chuẩn: DDR4-3200' ELSE specs END,
  description = CASE WHEN description='AMD Ryzen 5 5500X3D mang đến 6 nhân và 12 luồng cho máy tính dùng socket AM4. Xung cơ bản 3 GHz có thể tăng lên tới 4 GHz khi điều kiện nhiệt độ cho phép. Bạn cần thêm card đồ họa rời để xuất hình ra màn hình.' THEN 'AMD Ryzen 5 5500X3D mang đến 6 nhân và 12 luồng cho máy tính dùng socket AM4. Xung cơ bản 3 GHz có thể tăng lên tới 4 GHz khi điều kiện nhiệt độ cho phép. Bạn cần thêm card đồ họa rời để xuất hình ra màn hình.

Khi nâng cấp máy cũ, hãy tra danh sách CPU được hỗ trợ theo đúng phiên bản bo mạch và BIOS. Bộ nhớ đệm L3 giữ dữ liệu thường dùng gần các nhân xử lý, còn TDP là thông số cần đối chiếu khi chọn tản nhiệt.' ELSE description END
WHERE id=404 AND sku='AK-404';

UPDATE products SET
  image = CASE WHEN image='/catalog/405-1.webp' AND gallery='/catalog/405-2.webp,/catalog/405-3.webp' THEN '/catalog/405-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/405-1.webp' AND gallery='/catalog/405-2.webp,/catalog/405-3.webp' THEN '/catalog/405-2.webp,/catalog/views/405-3.webp,/catalog/views/405-4.webp,/catalog/views/405-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='GPU: RTX 5090;Bộ nhớ: 32 GB;Loại RAM: GDDR7;Bus bộ nhớ: 512 bit;Nhân CUDA hoặc bộ xử lý luồng: 21760 CUDA;Kết nối: PCIe 5.0;Dòng sản phẩm: TUF Gaming OC' THEN 'GPU: RTX 5090;Bộ nhớ: 32 GB;Loại RAM: GDDR7;Bus bộ nhớ: 512 bit;Nhân CUDA hoặc bộ xử lý luồng: 21760 CUDA;Kết nối: PCIe 5.0;Dòng sản phẩm: TUF Gaming OC;API đồ họa: DirectX 12 Ultimate;Tốc độ bộ nhớ: 28 Gbps;OpenGL: OpenGL 4.6' ELSE specs END,
  description = CASE WHEN description='ASUS TUF Gaming GeForce RTX 5090 OC 32GB dùng GPU RTX 5090 với 32 GB bộ nhớ GDDR7 trên bus 512 bit. Dung lượng bộ nhớ này được dùng để lưu kết cấu và khung hình trong lúc chơi game hoặc dựng cảnh 3D.' THEN 'ASUS TUF Gaming GeForce RTX 5090 OC 32GB dùng GPU RTX 5090 với 32 GB bộ nhớ GDDR7 trên bus 512 bit. Dung lượng bộ nhớ này được dùng để lưu kết cấu và khung hình trong lúc chơi game hoặc dựng cảnh 3D.

Kết cấu có độ chi tiết cao chiếm nhiều VRAM. Nếu trò chơi bị khựng khi chuyển cảnh, hãy thử giảm chất lượng kết cấu trước khi giảm độ phân giải. Khi lắp card, cần chừa khoảng trống cho dây cấp nguồn và quạt hút gió.' ELSE description END
WHERE id=405 AND sku='AK-405';

UPDATE products SET
  image = CASE WHEN image='/catalog/406-1.webp' AND gallery='/catalog/406-2.webp,/catalog/406-3.webp' THEN '/catalog/406-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/406-1.webp' AND gallery='/catalog/406-2.webp,/catalog/406-3.webp' THEN '/catalog/406-2.webp,/catalog/406-3.webp,/catalog/views/406-4.webp,/catalog/views/406-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='GPU: RX 9060 XT;Bộ nhớ: 8 GB;Loại RAM: GDDR6;Bus bộ nhớ: 128 bit;Nhân CUDA hoặc bộ xử lý luồng: 2048 bộ xử lý luồng;Kết nối: PCIe 5.0;Dòng sản phẩm: Gaming OC' THEN 'GPU: RX 9060 XT;Bộ nhớ: 8 GB;Loại RAM: GDDR6;Bus bộ nhớ: 128 bit;Nhân CUDA hoặc bộ xử lý luồng: 2048 bộ xử lý luồng;Kết nối: PCIe 5.0;Dòng sản phẩm: Gaming OC;API đồ họa: DirectX 12 Ultimate;Xung nhịp GPU Boost: 3320 Mhz;OpenGL: OpenGL 4.6' ELSE specs END,
  description = CASE WHEN description='Gigabyte Radeon RX 9060 XT Gaming OC 8GB dùng GPU RX 9060 XT với 8 GB bộ nhớ GDDR6 trên bus 128 bit. Dung lượng bộ nhớ này được dùng để lưu kết cấu và khung hình trong lúc chơi game hoặc dựng cảnh 3D.' THEN 'Gigabyte Radeon RX 9060 XT Gaming OC 8GB dùng GPU RX 9060 XT với 8 GB bộ nhớ GDDR6 trên bus 128 bit. Dung lượng bộ nhớ này được dùng để lưu kết cấu và khung hình trong lúc chơi game hoặc dựng cảnh 3D.

Kết cấu có độ chi tiết cao chiếm nhiều VRAM. Nếu trò chơi bị khựng khi chuyển cảnh, hãy thử giảm chất lượng kết cấu trước khi giảm độ phân giải. Khi lắp card, cần chừa khoảng trống cho dây cấp nguồn và quạt hút gió.' ELSE description END
WHERE id=406 AND sku='AK-406';

UPDATE products SET
  image = CASE WHEN image='/catalog/407-1.webp' AND gallery='/catalog/407-2.webp,/catalog/407-3.webp' THEN '/catalog/407-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/407-1.webp' AND gallery='/catalog/407-2.webp,/catalog/407-3.webp' THEN '/catalog/407-2.webp,/catalog/407-3.webp,/catalog/views/407-4.webp,/catalog/views/407-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='GPU: RTX 3050;Bộ nhớ: 6 GB;Loại RAM: GDDR6;Bus bộ nhớ: 96 bit;Nhân CUDA hoặc bộ xử lý luồng: 2304 CUDA;Kết nối: PCIe 4.0;Dòng sản phẩm: Windforce OC' THEN 'GPU: RTX 3050;Bộ nhớ: 6 GB;Loại RAM: GDDR6;Bus bộ nhớ: 96 bit;Nhân CUDA hoặc bộ xử lý luồng: 2304 CUDA;Kết nối: PCIe 4.0;Dòng sản phẩm: Windforce OC;API đồ họa: DirectX 12 Ultimate;Xung nhịp GPU Boost: 1477 Mhz;OpenGL: 4.6' ELSE specs END,
  description = CASE WHEN description='Gigabyte GeForce RTX 3050 Windforce OC 6GB dùng GPU RTX 3050 với 6 GB bộ nhớ GDDR6 trên bus 96 bit. Dung lượng bộ nhớ này được dùng để lưu kết cấu và khung hình trong lúc chơi game hoặc dựng cảnh 3D.' THEN 'Gigabyte GeForce RTX 3050 Windforce OC 6GB dùng GPU RTX 3050 với 6 GB bộ nhớ GDDR6 trên bus 96 bit. Dung lượng bộ nhớ này được dùng để lưu kết cấu và khung hình trong lúc chơi game hoặc dựng cảnh 3D.

Kết cấu có độ chi tiết cao chiếm nhiều VRAM. Nếu trò chơi bị khựng khi chuyển cảnh, hãy thử giảm chất lượng kết cấu trước khi giảm độ phân giải. Khi lắp card, cần chừa khoảng trống cho dây cấp nguồn và quạt hút gió.' ELSE description END
WHERE id=407 AND sku='AK-407';

UPDATE products SET
  image = CASE WHEN image='/catalog/408-1.webp' AND gallery='/catalog/408-2.webp,/catalog/408-3.webp' THEN '/catalog/408-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/408-1.webp' AND gallery='/catalog/408-2.webp,/catalog/408-3.webp' THEN '/catalog/408-2.webp,/catalog/408-3.webp,/catalog/views/408-4.webp,/catalog/views/408-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='GPU: RTX 4060 Ti;Bộ nhớ: 8 GB;Loại RAM: GDDR6;Bus bộ nhớ: 128 bit;Nhân CUDA hoặc bộ xử lý luồng: 4352 CUDA;Kết nối: PCIe 4.0;Dòng sản phẩm: Prime OC' THEN 'GPU: RTX 4060 Ti;Bộ nhớ: 8 GB;Loại RAM: GDDR6;Bus bộ nhớ: 128 bit;Nhân CUDA hoặc bộ xử lý luồng: 4352 CUDA;Kết nối: PCIe 4.0;Dòng sản phẩm: Prime OC;API đồ họa: DirectX 12 Ultimate;Xung nhịp GPU Boost: 2535 Mhz;Tốc độ bộ nhớ: 18 Gbps;OpenGL: OpenGL®4.6' ELSE specs END,
  description = CASE WHEN description='ASUS Prime GeForce RTX 4060 Ti OC 8GB dùng GPU RTX 4060 Ti với 8 GB bộ nhớ GDDR6 trên bus 128 bit. Dung lượng bộ nhớ này được dùng để lưu kết cấu và khung hình trong lúc chơi game hoặc dựng cảnh 3D.' THEN 'ASUS Prime GeForce RTX 4060 Ti OC 8GB dùng GPU RTX 4060 Ti với 8 GB bộ nhớ GDDR6 trên bus 128 bit. Dung lượng bộ nhớ này được dùng để lưu kết cấu và khung hình trong lúc chơi game hoặc dựng cảnh 3D.

Kết cấu có độ chi tiết cao chiếm nhiều VRAM. Nếu trò chơi bị khựng khi chuyển cảnh, hãy thử giảm chất lượng kết cấu trước khi giảm độ phân giải. Khi lắp card, cần chừa khoảng trống cho dây cấp nguồn và quạt hút gió.' ELSE description END
WHERE id=408 AND sku='AK-408';

UPDATE products SET
  image = CASE WHEN image='/catalog/409-1.webp' AND gallery='/catalog/409-2.webp,/catalog/409-3.webp' THEN '/catalog/409-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/409-1.webp' AND gallery='/catalog/409-2.webp,/catalog/409-3.webp' THEN '/catalog/409-2.webp,/catalog/409-3.webp,/catalog/views/409-4.webp,/catalog/views/409-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='GPU: RTX 3060;Bộ nhớ: 12 GB;Loại RAM: GDDR6;Bus bộ nhớ: 192 bit;Nhân CUDA hoặc bộ xử lý luồng: 3584 CUDA;Kết nối: PCIe 4.0;Dòng sản phẩm: Windforce OC V2' THEN 'GPU: RTX 3060;Bộ nhớ: 12 GB;Loại RAM: GDDR6;Bus bộ nhớ: 192 bit;Nhân CUDA hoặc bộ xử lý luồng: 3584 CUDA;Kết nối: PCIe 4.0;Dòng sản phẩm: Windforce OC V2;API đồ họa: DirectX 12 Ultimate;Xung nhịp GPU Boost: 1792 Mhz;OpenGL: 4‎.6' ELSE specs END,
  description = CASE WHEN description='Gigabyte GeForce RTX 3060 Windforce OC V2 12GB dùng GPU RTX 3060 với 12 GB bộ nhớ GDDR6 trên bus 192 bit. Dung lượng bộ nhớ này được dùng để lưu kết cấu và khung hình trong lúc chơi game hoặc dựng cảnh 3D.' THEN 'Gigabyte GeForce RTX 3060 Windforce OC V2 12GB dùng GPU RTX 3060 với 12 GB bộ nhớ GDDR6 trên bus 192 bit. Dung lượng bộ nhớ này được dùng để lưu kết cấu và khung hình trong lúc chơi game hoặc dựng cảnh 3D.

Kết cấu có độ chi tiết cao chiếm nhiều VRAM. Nếu trò chơi bị khựng khi chuyển cảnh, hãy thử giảm chất lượng kết cấu trước khi giảm độ phân giải. Khi lắp card, cần chừa khoảng trống cho dây cấp nguồn và quạt hút gió.' ELSE description END
WHERE id=409 AND sku='AK-409';

UPDATE products SET
  image = CASE WHEN image='/catalog/410-1.webp' AND gallery='/catalog/410-2.webp,/catalog/410-3.webp' THEN '/catalog/410-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/410-1.webp' AND gallery='/catalog/410-2.webp,/catalog/410-3.webp' THEN '/catalog/410-2.webp,/catalog/410-3.webp,/catalog/views/410-4.webp,/catalog/views/410-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='GPU: RTX 5050;Bộ nhớ: 8 GB;Loại RAM: GDDR6;Bus bộ nhớ: 128 bit;Nhân CUDA hoặc bộ xử lý luồng: 2560 CUDA;Kết nối: PCIe 5.0;Dòng sản phẩm: Gaming OC' THEN 'GPU: RTX 5050;Bộ nhớ: 8 GB;Loại RAM: GDDR6;Bus bộ nhớ: 128 bit;Nhân CUDA hoặc bộ xử lý luồng: 2560 CUDA;Kết nối: PCIe 5.0;Dòng sản phẩm: Gaming OC;API đồ họa: DirectX 12 Ultimate;Công nghệ: NVIDIA Blackwell' ELSE specs END,
  description = CASE WHEN description='MSI GeForce RTX 5050 Gaming OC 8GB dùng GPU RTX 5050 với 8 GB bộ nhớ GDDR6 trên bus 128 bit. Dung lượng bộ nhớ này được dùng để lưu kết cấu và khung hình trong lúc chơi game hoặc dựng cảnh 3D.' THEN 'MSI GeForce RTX 5050 Gaming OC 8GB dùng GPU RTX 5050 với 8 GB bộ nhớ GDDR6 trên bus 128 bit. Dung lượng bộ nhớ này được dùng để lưu kết cấu và khung hình trong lúc chơi game hoặc dựng cảnh 3D.

Kết cấu có độ chi tiết cao chiếm nhiều VRAM. Nếu trò chơi bị khựng khi chuyển cảnh, hãy thử giảm chất lượng kết cấu trước khi giảm độ phân giải. Khi lắp card, cần chừa khoảng trống cho dây cấp nguồn và quạt hút gió.' ELSE description END
WHERE id=410 AND sku='AK-410';

UPDATE products SET
  image = CASE WHEN image='/catalog/411-1.webp' AND gallery='/catalog/411-2.webp,/catalog/411-3.webp' THEN '/catalog/411-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/411-1.webp' AND gallery='/catalog/411-2.webp,/catalog/411-3.webp' THEN '/catalog/411-2.webp,/catalog/411-3.webp,/catalog/views/411-4.webp,/catalog/views/411-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Socket: AM4;Chipset: B550;Bộ nhớ: DDR4;Kích thước: Micro ATX;Khe RAM: 4;Khe M.2: 2;Nền tảng: AMD Ryzen' THEN 'Socket: AM4;Chipset: B550;Bộ nhớ: DDR4;Kích thước: Micro ATX;Khe RAM: 4;Khe M.2: 2;Nền tảng: AMD Ryzen;Kiểu bộ nhớ: DIMM máy bàn;Số khe M.2: 2 khe;Khe RAM tối đa: 4 khe' ELSE specs END,
  description = CASE WHEN description='Gigabyte B550M Aorus Elite AX kết hợp chipset B550 với socket AM4 và khe RAM DDR4. Khi lắp máy, hãy chọn thùng hỗ trợ chuẩn Micro ATX và kiểm tra phiên bản BIOS cần cho CPU dự định dùng.' THEN 'Gigabyte B550M Aorus Elite AX kết hợp chipset B550 với socket AM4 và khe RAM DDR4. Khi lắp máy, hãy chọn thùng hỗ trợ chuẩn Micro ATX và kiểm tra phiên bản BIOS cần cho CPU dự định dùng.

Socket quyết định dòng CPU có thể lắp, còn chuẩn bộ nhớ quyết định loại thanh RAM. Nếu dự định bổ sung ổ SSD, hãy kiểm tra số khe M.2 còn trống sau khi lắp card đồ họa và tản nhiệt.' ELSE description END
WHERE id=411 AND sku='AK-411';

UPDATE products SET
  image = CASE WHEN image='/catalog/412-1.webp' AND gallery='/catalog/412-2.webp,/catalog/412-3.webp' THEN '/catalog/412-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/412-1.webp' AND gallery='/catalog/412-2.webp,/catalog/412-3.webp' THEN '/catalog/412-2.webp,/catalog/412-3.webp,/catalog/views/412-4.webp,/catalog/views/412-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Socket: AM4;Chipset: A520;Bộ nhớ: DDR4;Kích thước: Micro ATX;Khe RAM: 2;Khe M.2: 1;Nền tảng: AMD Ryzen' THEN 'Socket: AM4;Chipset: A520;Bộ nhớ: DDR4;Kích thước: Micro ATX;Khe RAM: 2;Khe M.2: 1;Nền tảng: AMD Ryzen;Kiểu bộ nhớ: DIMM máy bàn;Số khe M.2: 1 khe;Khe RAM tối đa: 2 khe' ELSE specs END,
  description = CASE WHEN description='MSI A520M-A PRO kết hợp chipset A520 với socket AM4 và khe RAM DDR4. Khi lắp máy, hãy chọn thùng hỗ trợ chuẩn Micro ATX và kiểm tra phiên bản BIOS cần cho CPU dự định dùng.' THEN 'MSI A520M-A PRO kết hợp chipset A520 với socket AM4 và khe RAM DDR4. Khi lắp máy, hãy chọn thùng hỗ trợ chuẩn Micro ATX và kiểm tra phiên bản BIOS cần cho CPU dự định dùng.

Socket quyết định dòng CPU có thể lắp, còn chuẩn bộ nhớ quyết định loại thanh RAM. Nếu dự định bổ sung ổ SSD, hãy kiểm tra số khe M.2 còn trống sau khi lắp card đồ họa và tản nhiệt.' ELSE description END
WHERE id=412 AND sku='AK-412';

UPDATE products SET
  image = CASE WHEN image='/catalog/413-1.webp' AND gallery='/catalog/413-2.webp,/catalog/413-3.webp' THEN '/catalog/413-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/413-1.webp' AND gallery='/catalog/413-2.webp,/catalog/413-3.webp' THEN '/catalog/413-2.webp,/catalog/413-3.webp,/catalog/views/413-4.webp,/catalog/views/413-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Socket: AM4;Chipset: B550;Bộ nhớ: DDR4;Kích thước: ATX;Khe RAM: 4;Khe M.2: 2;Nền tảng: AMD Ryzen' THEN 'Socket: AM4;Chipset: B550;Bộ nhớ: DDR4;Kích thước: ATX;Khe RAM: 4;Khe M.2: 2;Nền tảng: AMD Ryzen;Kiểu bộ nhớ: DIMM máy bàn;Số khe M.2: 2 khe;Khe RAM tối đa: 4 khe' ELSE specs END,
  description = CASE WHEN description='MSI MPG B550 Gaming Plus kết hợp chipset B550 với socket AM4 và khe RAM DDR4. Khi lắp máy, hãy chọn thùng hỗ trợ chuẩn ATX và kiểm tra phiên bản BIOS cần cho CPU dự định dùng.' THEN 'MSI MPG B550 Gaming Plus kết hợp chipset B550 với socket AM4 và khe RAM DDR4. Khi lắp máy, hãy chọn thùng hỗ trợ chuẩn ATX và kiểm tra phiên bản BIOS cần cho CPU dự định dùng.

Socket quyết định dòng CPU có thể lắp, còn chuẩn bộ nhớ quyết định loại thanh RAM. Nếu dự định bổ sung ổ SSD, hãy kiểm tra số khe M.2 còn trống sau khi lắp card đồ họa và tản nhiệt.' ELSE description END
WHERE id=413 AND sku='AK-413';

UPDATE products SET
  image = CASE WHEN image='/catalog/414-1.webp' AND gallery='/catalog/414-2.webp,/catalog/414-3.webp' THEN '/catalog/414-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/414-1.webp' AND gallery='/catalog/414-2.webp,/catalog/414-3.webp' THEN '/catalog/414-2.webp,/catalog/414-3.webp,/catalog/views/414-4.webp,/catalog/views/414-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Socket: AM4;Chipset: B550;Bộ nhớ: DDR4;Kích thước: Micro ATX;Khe RAM: 4;Khe M.2: 2;Nền tảng: AMD Ryzen' THEN 'Socket: AM4;Chipset: B550;Bộ nhớ: DDR4;Kích thước: Micro ATX;Khe RAM: 4;Khe M.2: 2;Nền tảng: AMD Ryzen;Kiểu bộ nhớ: DIMM máy bàn;Số khe M.2: 2 khe;Khe RAM tối đa: 4 khe' ELSE specs END,
  description = CASE WHEN description='MSI B550M PRO-VDH kết hợp chipset B550 với socket AM4 và khe RAM DDR4. Khi lắp máy, hãy chọn thùng hỗ trợ chuẩn Micro ATX và kiểm tra phiên bản BIOS cần cho CPU dự định dùng.' THEN 'MSI B550M PRO-VDH kết hợp chipset B550 với socket AM4 và khe RAM DDR4. Khi lắp máy, hãy chọn thùng hỗ trợ chuẩn Micro ATX và kiểm tra phiên bản BIOS cần cho CPU dự định dùng.

Socket quyết định dòng CPU có thể lắp, còn chuẩn bộ nhớ quyết định loại thanh RAM. Nếu dự định bổ sung ổ SSD, hãy kiểm tra số khe M.2 còn trống sau khi lắp card đồ họa và tản nhiệt.' ELSE description END
WHERE id=414 AND sku='AK-414';

UPDATE products SET
  image = CASE WHEN image='/catalog/415-1.webp' AND gallery='/catalog/415-2.webp,/catalog/415-3.webp' THEN '/catalog/415-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/415-1.webp' AND gallery='/catalog/415-2.webp,/catalog/415-3.webp' THEN '/catalog/415-2.webp,/catalog/415-3.webp,/catalog/views/415-4.webp,/catalog/views/415-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Socket: AM5;Chipset: B650;Bộ nhớ: DDR5;Kích thước: Micro ATX;Khe RAM: 2;Khe M.2: 2;Nền tảng: AMD Ryzen' THEN 'Socket: AM5;Chipset: B650;Bộ nhớ: DDR5;Kích thước: Micro ATX;Khe RAM: 2;Khe M.2: 2;Nền tảng: AMD Ryzen;Kiểu bộ nhớ: DIMM máy bàn;Chuẩn RAM: DIMM DDR5' ELSE specs END,
  description = CASE WHEN description='MSI B650M Gaming WiFi kết hợp chipset B650 với socket AM5 và khe RAM DDR5. Khi lắp máy, hãy chọn thùng hỗ trợ chuẩn Micro ATX và kiểm tra phiên bản BIOS cần cho CPU dự định dùng.' THEN 'MSI B650M Gaming WiFi kết hợp chipset B650 với socket AM5 và khe RAM DDR5. Khi lắp máy, hãy chọn thùng hỗ trợ chuẩn Micro ATX và kiểm tra phiên bản BIOS cần cho CPU dự định dùng.

Socket quyết định dòng CPU có thể lắp, còn chuẩn bộ nhớ quyết định loại thanh RAM. Nếu dự định bổ sung ổ SSD, hãy kiểm tra số khe M.2 còn trống sau khi lắp card đồ họa và tản nhiệt.' ELSE description END
WHERE id=415 AND sku='AK-415';

UPDATE products SET
  image = CASE WHEN image='/catalog/416-1.webp' AND gallery='/catalog/416-2.webp,/catalog/416-3.webp' THEN '/catalog/416-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/416-1.webp' AND gallery='/catalog/416-2.webp,/catalog/416-3.webp' THEN '/catalog/416-2.webp,/catalog/416-3.webp,/catalog/views/416-4.webp,/catalog/views/416-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Socket: AM5;Chipset: B650;Bộ nhớ: DDR5;Kích thước: Micro ATX;Khe RAM: 4;Khe M.2: 2;Nền tảng: AMD Ryzen' THEN 'Socket: AM5;Chipset: B650;Bộ nhớ: DDR5;Kích thước: Micro ATX;Khe RAM: 4;Khe M.2: 2;Nền tảng: AMD Ryzen;Kiểu bộ nhớ: DIMM máy bàn;Số khe M.2: 2 khe;Khe RAM tối đa: 4 khe' ELSE specs END,
  description = CASE WHEN description='ASUS TUF Gaming B650M-E WiFi kết hợp chipset B650 với socket AM5 và khe RAM DDR5. Khi lắp máy, hãy chọn thùng hỗ trợ chuẩn Micro ATX và kiểm tra phiên bản BIOS cần cho CPU dự định dùng.' THEN 'ASUS TUF Gaming B650M-E WiFi kết hợp chipset B650 với socket AM5 và khe RAM DDR5. Khi lắp máy, hãy chọn thùng hỗ trợ chuẩn Micro ATX và kiểm tra phiên bản BIOS cần cho CPU dự định dùng.

Socket quyết định dòng CPU có thể lắp, còn chuẩn bộ nhớ quyết định loại thanh RAM. Nếu dự định bổ sung ổ SSD, hãy kiểm tra số khe M.2 còn trống sau khi lắp card đồ họa và tản nhiệt.' ELSE description END
WHERE id=416 AND sku='AK-416';

UPDATE products SET
  image = CASE WHEN image='/catalog/417-1.webp' AND gallery='/catalog/417-2.webp,/catalog/417-3.webp' THEN '/catalog/417-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/417-1.webp' AND gallery='/catalog/417-2.webp,/catalog/417-3.webp' THEN '/catalog/417-2.webp,/catalog/417-3.webp,/catalog/views/417-4.webp,/catalog/views/417-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Dung lượng: 32 GB;Bộ nhớ: DDR5;Tốc độ: 6000 MT/s;Cấu hình: 2 × 16 GB;Độ trễ: CL36;Loại khe: DIMM;Dòng sản phẩm: Ripjaws M5' THEN 'Dung lượng: 32 GB;Bộ nhớ: DDR5;Tốc độ: 6000 MT/s;Cấu hình: 2 × 16 GB;Độ trễ: CL36;Loại khe: DIMM;Dòng sản phẩm: Ripjaws M5;Số chân: 288;Thiết bị: Máy tính để bàn;Số lượng thanh: 2 thanh' ELSE specs END,
  description = CASE WHEN description='G.Skill Ripjaws M5 RGB 32GB DDR5-6000 cung cấp 32 GB bộ nhớ DDR5 theo cấu hình 2 × 16 GB. Để đạt tốc độ 6000 MT/s, bộ điều khiển nhớ của CPU và bo mạch chủ cần hỗ trợ mức này.' THEN 'G.Skill Ripjaws M5 RGB 32GB DDR5-6000 cung cấp 32 GB bộ nhớ DDR5 theo cấu hình 2 × 16 GB. Để đạt tốc độ 6000 MT/s, bộ điều khiển nhớ của CPU và bo mạch chủ cần hỗ trợ mức này.

Với hai thanh RAM, hãy ưu tiên cặp khe được chỉ định trong sách hướng dẫn bo mạch để chạy hai kênh. Nếu lắp thêm RAM vào máy cũ, nên đối chiếu cả độ trễ và điện áp của hai bộ.' ELSE description END
WHERE id=417 AND sku='AK-417';

UPDATE products SET
  image = CASE WHEN image='/catalog/418-1.webp' AND gallery='/catalog/418-2.webp,/catalog/418-3.webp' THEN '/catalog/418-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/418-1.webp' AND gallery='/catalog/418-2.webp,/catalog/418-3.webp' THEN '/catalog/418-2.webp,/catalog/418-3.webp,/catalog/views/418-4.webp,/catalog/views/418-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Dung lượng: 64 GB;Bộ nhớ: DDR5;Tốc độ: 6600 MT/s;Cấu hình: 2 × 32 GB;Độ trễ: CL32;Loại khe: DIMM;Dòng sản phẩm: Dominator Titanium' THEN 'Dung lượng: 64 GB;Bộ nhớ: DDR5;Tốc độ: 6600 MT/s;Cấu hình: 2 × 32 GB;Độ trễ: CL32;Loại khe: DIMM;Dòng sản phẩm: Dominator Titanium;Số chân: 288;Thiết bị: Máy tính để bàn;Số lượng thanh: 2 thanh' ELSE specs END,
  description = CASE WHEN description='Corsair Dominator Titanium RGB 64GB DDR5-6600 cung cấp 64 GB bộ nhớ DDR5 theo cấu hình 2 × 32 GB. Để đạt tốc độ 6600 MT/s, bộ điều khiển nhớ của CPU và bo mạch chủ cần hỗ trợ mức này.' THEN 'Corsair Dominator Titanium RGB 64GB DDR5-6600 cung cấp 64 GB bộ nhớ DDR5 theo cấu hình 2 × 32 GB. Để đạt tốc độ 6600 MT/s, bộ điều khiển nhớ của CPU và bo mạch chủ cần hỗ trợ mức này.

Với hai thanh RAM, hãy ưu tiên cặp khe được chỉ định trong sách hướng dẫn bo mạch để chạy hai kênh. Nếu lắp thêm RAM vào máy cũ, nên đối chiếu cả độ trễ và điện áp của hai bộ.' ELSE description END
WHERE id=418 AND sku='AK-418';

UPDATE products SET
  image = CASE WHEN image='/catalog/419-1.webp' AND gallery='/catalog/419-2.webp,/catalog/419-3.webp' THEN '/catalog/419-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/419-1.webp' AND gallery='/catalog/419-2.webp,/catalog/419-3.webp' THEN '/catalog/419-2.webp,/catalog/419-3.webp,/catalog/views/419-4.webp,/catalog/views/419-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Dung lượng: 8 GB;Bộ nhớ: DDR4;Tốc độ: 3200 MT/s;Cấu hình: 1 × 8 GB;Độ trễ: CL22;Loại khe: DIMM;Dòng sản phẩm: U3200A' THEN 'Dung lượng: 8 GB;Bộ nhớ: DDR4;Tốc độ: 3200 MT/s;Cấu hình: 1 × 8 GB;Độ trễ: CL22;Loại khe: DIMM;Dòng sản phẩm: U3200A;Số chân: 288;Thiết bị: Máy tính để bàn;Số lượng thanh: 1 thanh' ELSE specs END,
  description = CASE WHEN description='SSTC U3200A 8GB DDR4-3200 cung cấp 8 GB bộ nhớ DDR4 theo cấu hình 1 × 8 GB. Để đạt tốc độ 3200 MT/s, bộ điều khiển nhớ của CPU và bo mạch chủ cần hỗ trợ mức này.' THEN 'SSTC U3200A 8GB DDR4-3200 cung cấp 8 GB bộ nhớ DDR4 theo cấu hình 1 × 8 GB. Để đạt tốc độ 3200 MT/s, bộ điều khiển nhớ của CPU và bo mạch chủ cần hỗ trợ mức này.

Với hai thanh RAM, hãy ưu tiên cặp khe được chỉ định trong sách hướng dẫn bo mạch để chạy hai kênh. Nếu lắp thêm RAM vào máy cũ, nên đối chiếu cả độ trễ và điện áp của hai bộ.' ELSE description END
WHERE id=419 AND sku='AK-419';

UPDATE products SET
  image = CASE WHEN image='/catalog/420-1.webp' AND gallery='/catalog/420-2.webp,/catalog/420-3.webp' THEN '/catalog/420-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/420-1.webp' AND gallery='/catalog/420-2.webp,/catalog/420-3.webp' THEN '/catalog/420-2.webp,/catalog/420-3.webp,/catalog/views/420-4.webp,/catalog/views/420-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Dung lượng: 96 GB;Bộ nhớ: DDR5;Tốc độ: 6000 MT/s;Cấu hình: 2 × 48 GB;Độ trễ: CL36;Loại khe: DIMM;Dòng sản phẩm: Vengeance' THEN 'Dung lượng: 96 GB;Bộ nhớ: DDR5;Tốc độ: 6000 MT/s;Cấu hình: 2 × 48 GB;Độ trễ: CL36;Loại khe: DIMM;Dòng sản phẩm: Vengeance;Số chân: 288;Thiết bị: Máy tính để bàn;Số lượng thanh: 2 thanh' ELSE specs END,
  description = CASE WHEN description='Corsair Vengeance 96GB DDR5-6000 cung cấp 96 GB bộ nhớ DDR5 theo cấu hình 2 × 48 GB. Để đạt tốc độ 6000 MT/s, bộ điều khiển nhớ của CPU và bo mạch chủ cần hỗ trợ mức này.' THEN 'Corsair Vengeance 96GB DDR5-6000 cung cấp 96 GB bộ nhớ DDR5 theo cấu hình 2 × 48 GB. Để đạt tốc độ 6000 MT/s, bộ điều khiển nhớ của CPU và bo mạch chủ cần hỗ trợ mức này.

Với hai thanh RAM, hãy ưu tiên cặp khe được chỉ định trong sách hướng dẫn bo mạch để chạy hai kênh. Nếu lắp thêm RAM vào máy cũ, nên đối chiếu cả độ trễ và điện áp của hai bộ.' ELSE description END
WHERE id=420 AND sku='AK-420';

UPDATE products SET
  image = CASE WHEN image='/catalog/421-1.webp' AND gallery='/catalog/421-2.webp,/catalog/421-3.webp' THEN '/catalog/421-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/421-1.webp' AND gallery='/catalog/421-2.webp,/catalog/421-3.webp' THEN '/catalog/421-2.webp,/catalog/421-3.webp,/catalog/views/421-4.webp,/catalog/views/421-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Dung lượng: 16 GB;Bộ nhớ: DDR5;Tốc độ: 6000 MT/s;Cấu hình: 1 × 16 GB;Độ trễ: CL36;Loại khe: DIMM;Dòng sản phẩm: Fury Beast' THEN 'Dung lượng: 16 GB;Bộ nhớ: DDR5;Tốc độ: 6000 MT/s;Cấu hình: 1 × 16 GB;Độ trễ: CL36;Loại khe: DIMM;Dòng sản phẩm: Fury Beast;Số chân: 288;Thiết bị: Máy tính để bàn;Số lượng thanh: 1 thanh' ELSE specs END,
  description = CASE WHEN description='Kingston Fury Beast RGB 16GB DDR5-6000 cung cấp 16 GB bộ nhớ DDR5 theo cấu hình 1 × 16 GB. Để đạt tốc độ 6000 MT/s, bộ điều khiển nhớ của CPU và bo mạch chủ cần hỗ trợ mức này.' THEN 'Kingston Fury Beast RGB 16GB DDR5-6000 cung cấp 16 GB bộ nhớ DDR5 theo cấu hình 1 × 16 GB. Để đạt tốc độ 6000 MT/s, bộ điều khiển nhớ của CPU và bo mạch chủ cần hỗ trợ mức này.

Với hai thanh RAM, hãy ưu tiên cặp khe được chỉ định trong sách hướng dẫn bo mạch để chạy hai kênh. Nếu lắp thêm RAM vào máy cũ, nên đối chiếu cả độ trễ và điện áp của hai bộ.' ELSE description END
WHERE id=421 AND sku='AK-421';

UPDATE products SET
  image = CASE WHEN image='/catalog/422-1.webp' AND gallery='/catalog/422-2.webp,/catalog/422-3.webp' THEN '/catalog/422-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/422-1.webp' AND gallery='/catalog/422-2.webp,/catalog/422-3.webp' THEN '/catalog/422-2.webp,/catalog/422-3.webp,/catalog/views/422-4.webp,/catalog/views/422-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Dung lượng: 32 GB;Bộ nhớ: DDR4;Tốc độ: 3200 MT/s;Cấu hình: 2 × 16 GB;Độ trễ: CL16;Loại khe: DIMM;Dòng sản phẩm: Trident Z' THEN 'Dung lượng: 32 GB;Bộ nhớ: DDR4;Tốc độ: 3200 MT/s;Cấu hình: 2 × 16 GB;Độ trễ: CL16;Loại khe: DIMM;Dòng sản phẩm: Trident Z;Số chân: 288;Thiết bị: Máy tính để bàn;Số lượng thanh: 2 thanh' ELSE specs END,
  description = CASE WHEN description='G.Skill Trident Z 32GB DDR4-3200 cung cấp 32 GB bộ nhớ DDR4 theo cấu hình 2 × 16 GB. Để đạt tốc độ 3200 MT/s, bộ điều khiển nhớ của CPU và bo mạch chủ cần hỗ trợ mức này.' THEN 'G.Skill Trident Z 32GB DDR4-3200 cung cấp 32 GB bộ nhớ DDR4 theo cấu hình 2 × 16 GB. Để đạt tốc độ 3200 MT/s, bộ điều khiển nhớ của CPU và bo mạch chủ cần hỗ trợ mức này.

Với hai thanh RAM, hãy ưu tiên cặp khe được chỉ định trong sách hướng dẫn bo mạch để chạy hai kênh. Nếu lắp thêm RAM vào máy cũ, nên đối chiếu cả độ trễ và điện áp của hai bộ.' ELSE description END
WHERE id=422 AND sku='AK-422';

UPDATE products SET
  image = CASE WHEN image='/catalog/423-1.webp' AND gallery='/catalog/423-2.webp,/catalog/423-3.webp' THEN '/catalog/423-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/423-1.webp' AND gallery='/catalog/423-2.webp,/catalog/423-3.webp' THEN '/catalog/423-2.webp,/catalog/423-3.webp,/catalog/views/423-4.webp,/catalog/views/423-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Dung lượng: 2 TB;Kết nối: PCIe 4.0 x4;Kích thước: M.2 2280;Giao thức: NVMe;Đọc tối đa: 7000 MB/s;Ghi tối đa: 7000 MB/s;Dòng ổ: KC3000' THEN 'Dung lượng: 2 TB;Kết nối: PCIe 4.0 x4;Kích thước: M.2 2280;Giao thức: NVMe;Đọc tối đa: 7000 MB/s;Ghi tối đa: 7000 MB/s;Dòng ổ: KC3000;Loại ổ: SSD;Loại chip nhớ: 3D TLC NAND;Bộ điều khiển: Phison E18;NAND: 3D TLC;Trọng lượng: 9,7g' ELSE specs END,
  description = CASE WHEN description='Kingston KC3000 NVMe 2TB có dung lượng 2 TB, thích hợp để lưu hệ điều hành, ứng dụng và các tệp dự án thường mở. Ổ dùng giao tiếp PCIe 4.0 x4, vì vậy hãy kiểm tra khe M.2 2280 trên máy trước khi nâng cấp.' THEN 'Kingston KC3000 NVMe 2TB có dung lượng 2 TB, thích hợp để lưu hệ điều hành, ứng dụng và các tệp dự án thường mở. Ổ dùng giao tiếp PCIe 4.0 x4, vì vậy hãy kiểm tra khe M.2 2280 trên máy trước khi nâng cấp.

Tốc độ tuần tự có ý nghĩa rõ nhất khi sao chép tệp lớn như video. Tốc độ mở phần mềm còn tùy vào khả năng đọc nhiều tệp nhỏ. Nên giữ lại một phần dung lượng trống cho bộ nhớ đệm và các bản cập nhật.' ELSE description END
WHERE id=423 AND sku='AK-423';

UPDATE products SET
  image = CASE WHEN image='/catalog/424-1.webp' AND gallery='/catalog/424-2.webp,/catalog/424-3.webp' THEN '/catalog/424-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/424-1.webp' AND gallery='/catalog/424-2.webp,/catalog/424-3.webp' THEN '/catalog/424-3.webp,/catalog/views/424-3.webp,/catalog/views/424-4.webp,/catalog/views/424-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Dung lượng: 1 TB;Kết nối: PCIe 5.0 x4;Kích thước: M.2 2280;Giao thức: NVMe;Đọc tối đa: 14700 MB/s;Ghi tối đa: 13300 MB/s;Dòng ổ: 9100 PRO' THEN 'Dung lượng: 1 TB;Kết nối: PCIe 5.0 x4;Kích thước: M.2 2280;Giao thức: NVMe;Đọc tối đa: 14700 MB/s;Ghi tối đa: 13300 MB/s;Dòng ổ: 9100 PRO;Loại ổ: SSD;Loại chip nhớ: 3D V-NAND' ELSE specs END,
  description = CASE WHEN description='Samsung 9100 PRO NVMe 1TB có dung lượng 1 TB, thích hợp để lưu hệ điều hành, ứng dụng và các tệp dự án thường mở. Ổ dùng giao tiếp PCIe 5.0 x4, vì vậy hãy kiểm tra khe M.2 2280 trên máy trước khi nâng cấp.' THEN 'Samsung 9100 PRO NVMe 1TB có dung lượng 1 TB, thích hợp để lưu hệ điều hành, ứng dụng và các tệp dự án thường mở. Ổ dùng giao tiếp PCIe 5.0 x4, vì vậy hãy kiểm tra khe M.2 2280 trên máy trước khi nâng cấp.

Tốc độ tuần tự có ý nghĩa rõ nhất khi sao chép tệp lớn như video. Tốc độ mở phần mềm còn tùy vào khả năng đọc nhiều tệp nhỏ. Nên giữ lại một phần dung lượng trống cho bộ nhớ đệm và các bản cập nhật.' ELSE description END
WHERE id=424 AND sku='AK-424';

UPDATE products SET
  image = CASE WHEN image='/catalog/425-1.webp' AND gallery='/catalog/425-2.webp,/catalog/425-3.webp' THEN '/catalog/425-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/425-1.webp' AND gallery='/catalog/425-2.webp,/catalog/425-3.webp' THEN '/catalog/425-2.webp,/catalog/425-3.webp,/catalog/views/425-4.webp,/catalog/views/425-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Dung lượng: 1 TB;Kết nối: PCIe 4.0 x4 hoặc 5.0 x2;Kích thước: M.2 2280;Giao thức: NVMe;Đọc tối đa: 7150 MB/s;Ghi tối đa: 6300 MB/s;Dòng ổ: 990 EVO Plus' THEN 'Dung lượng: 1 TB;Kết nối: PCIe 4.0 x4 hoặc 5.0 x2;Kích thước: M.2 2280;Giao thức: NVMe;Đọc tối đa: 7150 MB/s;Ghi tối đa: 6300 MB/s;Dòng ổ: 990 EVO Plus;Loại ổ: SSD;Loại chip nhớ: 3D TLC NAND' ELSE specs END,
  description = CASE WHEN description='Samsung 990 EVO Plus NVMe 1TB có dung lượng 1 TB, thích hợp để lưu hệ điều hành, ứng dụng và các tệp dự án thường mở. Ổ dùng giao tiếp PCIe 4.0 x4 hoặc 5.0 x2, vì vậy hãy kiểm tra khe M.2 2280 trên máy trước khi nâng cấp.' THEN 'Samsung 990 EVO Plus NVMe 1TB có dung lượng 1 TB, thích hợp để lưu hệ điều hành, ứng dụng và các tệp dự án thường mở. Ổ dùng giao tiếp PCIe 4.0 x4 hoặc 5.0 x2, vì vậy hãy kiểm tra khe M.2 2280 trên máy trước khi nâng cấp.

Tốc độ tuần tự có ý nghĩa rõ nhất khi sao chép tệp lớn như video. Tốc độ mở phần mềm còn tùy vào khả năng đọc nhiều tệp nhỏ. Nên giữ lại một phần dung lượng trống cho bộ nhớ đệm và các bản cập nhật.' ELSE description END
WHERE id=425 AND sku='AK-425';

UPDATE products SET
  image = CASE WHEN image='/catalog/426-1.webp' AND gallery='/catalog/426-2.webp' THEN '/catalog/426-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/426-1.webp' AND gallery='/catalog/426-2.webp' THEN '/catalog/426-2.webp,/catalog/views/426-3.webp,/catalog/views/426-4.webp,/catalog/views/426-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Dung lượng: 500 GB;Kết nối: PCIe 3.0 x4;Kích thước: M.2 2280;Giao thức: NVMe;Đọc tối đa: 3500 MB/s;Ghi tối đa: 3200 MB/s;Dòng ổ: 970 EVO Plus' THEN 'Dung lượng: 500 GB;Kết nối: PCIe 3.0 x4;Kích thước: M.2 2280;Giao thức: NVMe;Đọc tối đa: 3500 MB/s;Ghi tối đa: 3200 MB/s;Dòng ổ: 970 EVO Plus;Loại ổ: SSD;Loại chip nhớ: 3D TLC NAND' ELSE specs END,
  description = CASE WHEN description='Samsung 970 EVO Plus NVMe 500GB có dung lượng 500 GB, thích hợp để lưu hệ điều hành, ứng dụng và các tệp dự án thường mở. Ổ dùng giao tiếp PCIe 3.0 x4, vì vậy hãy kiểm tra khe M.2 2280 trên máy trước khi nâng cấp.' THEN 'Samsung 970 EVO Plus NVMe 500GB có dung lượng 500 GB, thích hợp để lưu hệ điều hành, ứng dụng và các tệp dự án thường mở. Ổ dùng giao tiếp PCIe 3.0 x4, vì vậy hãy kiểm tra khe M.2 2280 trên máy trước khi nâng cấp.

Tốc độ tuần tự có ý nghĩa rõ nhất khi sao chép tệp lớn như video. Tốc độ mở phần mềm còn tùy vào khả năng đọc nhiều tệp nhỏ. Nên giữ lại một phần dung lượng trống cho bộ nhớ đệm và các bản cập nhật.' ELSE description END
WHERE id=426 AND sku='AK-426';

UPDATE products SET
  image = CASE WHEN image='/catalog/427-1.webp' AND gallery='/catalog/427-2.webp,/catalog/427-3.webp' THEN '/catalog/427-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/427-1.webp' AND gallery='/catalog/427-2.webp,/catalog/427-3.webp' THEN '/catalog/427-2.webp,/catalog/427-3.webp,/catalog/views/427-4.webp,/catalog/views/427-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Dung lượng: 240 GB;Kết nối: SATA III;Kích thước: M.2 2280;Giao thức: SATA;Đọc tối đa: 500 MB/s;Ghi tối đa: 350 MB/s;Dòng ổ: A400' THEN 'Dung lượng: 240 GB;Kết nối: SATA III;Kích thước: M.2 2280;Giao thức: SATA;Đọc tối đa: 500 MB/s;Ghi tối đa: 350 MB/s;Dòng ổ: A400;Loại ổ: SSD;Loại chip nhớ: 3D NAND;NAND: 3D;Trọng lượng: 6,7g (240GB – M.2)' ELSE specs END,
  description = CASE WHEN description='Kingston A400 M.2 SATA 240GB có dung lượng 240 GB, thích hợp để lưu hệ điều hành, ứng dụng và các tệp dự án thường mở. Ổ dùng giao tiếp SATA III, vì vậy hãy kiểm tra khe M.2 2280 trên máy trước khi nâng cấp.' THEN 'Kingston A400 M.2 SATA 240GB có dung lượng 240 GB, thích hợp để lưu hệ điều hành, ứng dụng và các tệp dự án thường mở. Ổ dùng giao tiếp SATA III, vì vậy hãy kiểm tra khe M.2 2280 trên máy trước khi nâng cấp.

Tốc độ tuần tự có ý nghĩa rõ nhất khi sao chép tệp lớn như video. Tốc độ mở phần mềm còn tùy vào khả năng đọc nhiều tệp nhỏ. Nên giữ lại một phần dung lượng trống cho bộ nhớ đệm và các bản cập nhật.' ELSE description END
WHERE id=427 AND sku='AK-427';

UPDATE products SET
  image = CASE WHEN image='/catalog/428-1.webp' AND gallery='/catalog/428-2.webp,/catalog/428-3.webp' THEN '/catalog/428-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/428-1.webp' AND gallery='/catalog/428-2.webp,/catalog/428-3.webp' THEN '/catalog/428-2.webp,/catalog/views/428-3.webp,/catalog/views/428-4.webp,/catalog/views/428-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Dung lượng: 4 TB;Kết nối: SATA III;Kích thước: 2,5 inch;Giao thức: SATA;Đọc tối đa: 560 MB/s;Ghi tối đa: 530 MB/s;Dòng ổ: 870 QVO' THEN 'Dung lượng: 4 TB;Kết nối: SATA III;Kích thước: 2,5 inch;Giao thức: SATA;Đọc tối đa: 560 MB/s;Ghi tối đa: 530 MB/s;Dòng ổ: 870 QVO;Loại ổ: SSD;Loại chip nhớ: 3D TLC NAND' ELSE specs END,
  description = CASE WHEN description='Samsung 870 QVO SATA 4TB có dung lượng 4 TB, thích hợp để lưu hệ điều hành, ứng dụng và các tệp dự án thường mở. Ổ dùng giao tiếp SATA III, vì vậy hãy kiểm tra khe 2,5 inch trên máy trước khi nâng cấp.' THEN 'Samsung 870 QVO SATA 4TB có dung lượng 4 TB, thích hợp để lưu hệ điều hành, ứng dụng và các tệp dự án thường mở. Ổ dùng giao tiếp SATA III, vì vậy hãy kiểm tra khe 2,5 inch trên máy trước khi nâng cấp.

Tốc độ tuần tự có ý nghĩa rõ nhất khi sao chép tệp lớn như video. Tốc độ mở phần mềm còn tùy vào khả năng đọc nhiều tệp nhỏ. Nên giữ lại một phần dung lượng trống cho bộ nhớ đệm và các bản cập nhật.' ELSE description END
WHERE id=428 AND sku='AK-428';

UPDATE products SET
  image = CASE WHEN image='/catalog/429-1.webp' AND gallery='/catalog/429-2.webp,/catalog/429-3.webp' THEN '/catalog/429-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/429-1.webp' AND gallery='/catalog/429-2.webp,/catalog/429-3.webp' THEN '/catalog/429-2.webp,/catalog/429-3.webp,/catalog/views/429-4.webp,/catalog/views/429-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Dung lượng: 10 TB;Kết nối: SATA III;Kích thước: 3,5 inch;Kiểu lắp: Gắn trong;Dòng ổ: Exos;Mã linh kiện: ST10000NM017B;Công nghệ: HDD' THEN 'Dung lượng: 10 TB;Kết nối: SATA III;Kích thước: 3,5 inch;Kiểu lắp: Gắn trong;Dòng ổ: Exos;Mã linh kiện: ST10000NM017B;Công nghệ: HDD;Giao tiếp dữ liệu: SATA 6 Gb/s;Kiểu lắp đặt: Trong máy' ELSE specs END,
  description = CASE WHEN description='Seagate Exos 10TB dành 10 TB cho thư viện ảnh, phim hoặc bản sao lưu theo tuần. Ổ có kích thước 3,5 inch và dùng giao tiếp SATA III. Hãy kiểm tra cổng kết nối trên thiết bị nhận dữ liệu.' THEN 'Seagate Exos 10TB dành 10 TB cho thư viện ảnh, phim hoặc bản sao lưu theo tuần. Ổ có kích thước 3,5 inch và dùng giao tiếp SATA III. Hãy kiểm tra cổng kết nối trên thiết bị nhận dữ liệu.

Với ảnh và video, bạn có thể chia thư mục theo năm hoặc dự án để tìm lại nhanh hơn. Hãy duy trì thêm một bản sao riêng cho những dữ liệu quan trọng và định kỳ kiểm tra khả năng mở tệp.' ELSE description END
WHERE id=429 AND sku='AK-429';

UPDATE products SET
  image = CASE WHEN image='/catalog/430-1.webp' AND gallery='/catalog/430-2.webp,/catalog/430-3.webp' THEN '/catalog/430-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/430-1.webp' AND gallery='/catalog/430-2.webp,/catalog/430-3.webp' THEN '/catalog/430-2.webp,/catalog/430-3.webp,/catalog/views/430-4.webp,/catalog/views/430-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Dung lượng: 4 TB;Kết nối: USB 3.0;Kích thước: 2,5 inch;Kiểu lắp: Di động;Dòng ổ: Expansion Portable;Mã linh kiện: STKM4000400;Công nghệ: HDD' THEN 'Dung lượng: 4 TB;Kết nối: USB 3.0;Kích thước: 2,5 inch;Kiểu lắp: Di động;Dòng ổ: Expansion Portable;Mã linh kiện: STKM4000400;Công nghệ: HDD;Giao tiếp dữ liệu: USB;Kiểu lắp đặt: Ngoài máy;Nguồn điện: Qua USB' ELSE specs END,
  description = CASE WHEN description='Seagate Expansion Portable 4TB dành 4 TB cho thư viện ảnh, phim hoặc bản sao lưu theo tuần. Ổ có kích thước 2,5 inch và dùng giao tiếp USB 3.0. Hãy kiểm tra cổng kết nối trên thiết bị nhận dữ liệu.' THEN 'Seagate Expansion Portable 4TB dành 4 TB cho thư viện ảnh, phim hoặc bản sao lưu theo tuần. Ổ có kích thước 2,5 inch và dùng giao tiếp USB 3.0. Hãy kiểm tra cổng kết nối trên thiết bị nhận dữ liệu.

Với ảnh và video, bạn có thể chia thư mục theo năm hoặc dự án để tìm lại nhanh hơn. Hãy duy trì thêm một bản sao riêng cho những dữ liệu quan trọng và định kỳ kiểm tra khả năng mở tệp.' ELSE description END
WHERE id=430 AND sku='AK-430';

UPDATE products SET
  image = CASE WHEN image='/catalog/431-1.webp' AND gallery='/catalog/431-2.webp,/catalog/431-3.webp' THEN '/catalog/431-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/431-1.webp' AND gallery='/catalog/431-2.webp,/catalog/431-3.webp' THEN '/catalog/431-2.webp,/catalog/431-3.webp,/catalog/views/431-4.webp,/catalog/views/431-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Dung lượng: 5 TB;Kết nối: USB 3.0;Kích thước: 2,5 inch;Kiểu lắp: Di động;Dòng ổ: One Touch PW;Mã linh kiện: STKZ5000400;Công nghệ: HDD' THEN 'Dung lượng: 5 TB;Kết nối: USB 3.0;Kích thước: 2,5 inch;Kiểu lắp: Di động;Dòng ổ: One Touch PW;Mã linh kiện: STKZ5000400;Công nghệ: HDD;Giao tiếp dữ liệu: USB;Kiểu lắp đặt: Ngoài máy;Nguồn điện: Qua USB' ELSE specs END,
  description = CASE WHEN description='Seagate One Touch Password 5TB dành 5 TB cho thư viện ảnh, phim hoặc bản sao lưu theo tuần. Ổ có kích thước 2,5 inch và dùng giao tiếp USB 3.0. Hãy kiểm tra cổng kết nối trên thiết bị nhận dữ liệu.' THEN 'Seagate One Touch Password 5TB dành 5 TB cho thư viện ảnh, phim hoặc bản sao lưu theo tuần. Ổ có kích thước 2,5 inch và dùng giao tiếp USB 3.0. Hãy kiểm tra cổng kết nối trên thiết bị nhận dữ liệu.

Với ảnh và video, bạn có thể chia thư mục theo năm hoặc dự án để tìm lại nhanh hơn. Hãy duy trì thêm một bản sao riêng cho những dữ liệu quan trọng và định kỳ kiểm tra khả năng mở tệp.' ELSE description END
WHERE id=431 AND sku='AK-431';

UPDATE products SET
  image = CASE WHEN image='/catalog/432-1.webp' AND gallery='/catalog/432-2.webp,/catalog/432-3.webp' THEN '/catalog/432-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/432-1.webp' AND gallery='/catalog/432-2.webp,/catalog/432-3.webp' THEN '/catalog/432-2.webp,/catalog/432-3.webp,/catalog/views/432-4.webp,/catalog/views/432-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Dung lượng: 20 TB;Kết nối: USB 3.0;Kích thước: 3,5 inch;Kiểu lắp: Để bàn;Dòng ổ: Expansion Desktop;Mã linh kiện: STNP20000400;Công nghệ: HDD' THEN 'Dung lượng: 20 TB;Kết nối: USB 3.0;Kích thước: 3,5 inch;Kiểu lắp: Để bàn;Dòng ổ: Expansion Desktop;Mã linh kiện: STNP20000400;Công nghệ: HDD;Giao tiếp dữ liệu: USB;Kiểu lắp đặt: Ngoài máy;Nguồn điện: Adapter ngoài' ELSE specs END,
  description = CASE WHEN description='Seagate Expansion Desktop 20TB dành 20 TB cho thư viện ảnh, phim hoặc bản sao lưu theo tuần. Ổ có kích thước 3,5 inch và dùng giao tiếp USB 3.0. Hãy kiểm tra cổng kết nối trên thiết bị nhận dữ liệu.' THEN 'Seagate Expansion Desktop 20TB dành 20 TB cho thư viện ảnh, phim hoặc bản sao lưu theo tuần. Ổ có kích thước 3,5 inch và dùng giao tiếp USB 3.0. Hãy kiểm tra cổng kết nối trên thiết bị nhận dữ liệu.

Với ảnh và video, bạn có thể chia thư mục theo năm hoặc dự án để tìm lại nhanh hơn. Hãy duy trì thêm một bản sao riêng cho những dữ liệu quan trọng và định kỳ kiểm tra khả năng mở tệp.' ELSE description END
WHERE id=432 AND sku='AK-432';

UPDATE products SET
  image = CASE WHEN image='/catalog/433-1.webp' AND gallery='/catalog/433-2.webp,/catalog/433-3.webp' THEN '/catalog/433-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/433-1.webp' AND gallery='/catalog/433-2.webp,/catalog/433-3.webp' THEN '/catalog/433-2.webp,/catalog/433-3.webp,/catalog/views/433-4.webp,/catalog/views/433-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Dung lượng: 2 TB;Kết nối: USB-C;Kích thước: 2,5 inch;Kiểu lắp: Di động;Dòng ổ: Expansion Portable USB-C;Mã linh kiện: STNN2000400;Công nghệ: HDD' THEN 'Dung lượng: 2 TB;Kết nối: USB-C;Kích thước: 2,5 inch;Kiểu lắp: Di động;Dòng ổ: Expansion Portable USB-C;Mã linh kiện: STNN2000400;Công nghệ: HDD;Giao tiếp dữ liệu: USB;Kiểu lắp đặt: Ngoài máy;Nguồn điện: Qua USB' ELSE specs END,
  description = CASE WHEN description='Seagate Expansion Portable USB-C 2TB dành 2 TB cho thư viện ảnh, phim hoặc bản sao lưu theo tuần. Ổ có kích thước 2,5 inch và dùng giao tiếp USB-C. Hãy kiểm tra cổng kết nối trên thiết bị nhận dữ liệu.' THEN 'Seagate Expansion Portable USB-C 2TB dành 2 TB cho thư viện ảnh, phim hoặc bản sao lưu theo tuần. Ổ có kích thước 2,5 inch và dùng giao tiếp USB-C. Hãy kiểm tra cổng kết nối trên thiết bị nhận dữ liệu.

Với ảnh và video, bạn có thể chia thư mục theo năm hoặc dự án để tìm lại nhanh hơn. Hãy duy trì thêm một bản sao riêng cho những dữ liệu quan trọng và định kỳ kiểm tra khả năng mở tệp.' ELSE description END
WHERE id=433 AND sku='AK-433';

UPDATE products SET
  image = CASE WHEN image='/catalog/434-1.webp' AND gallery='/catalog/434-2.webp,/catalog/434-3.webp' THEN '/catalog/434-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/434-1.webp' AND gallery='/catalog/434-2.webp,/catalog/434-3.webp' THEN '/catalog/434-2.webp,/catalog/434-3.webp,/catalog/views/434-4.webp,/catalog/views/434-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Dung lượng: 8 TB;Kết nối: USB-C;Kích thước: 3,5 inch;Kiểu lắp: Để bàn;Dòng ổ: One Touch Desktop;Mã linh kiện: STNB8000400;Công nghệ: HDD' THEN 'Dung lượng: 8 TB;Kết nối: USB-C;Kích thước: 3,5 inch;Kiểu lắp: Để bàn;Dòng ổ: One Touch Desktop;Mã linh kiện: STNB8000400;Công nghệ: HDD;Giao tiếp dữ liệu: USB;Kiểu lắp đặt: Ngoài máy;Nguồn điện: Adapter ngoài' ELSE specs END,
  description = CASE WHEN description='Seagate One Touch Desktop USB-C 8TB dành 8 TB cho thư viện ảnh, phim hoặc bản sao lưu theo tuần. Ổ có kích thước 3,5 inch và dùng giao tiếp USB-C. Hãy kiểm tra cổng kết nối trên thiết bị nhận dữ liệu.' THEN 'Seagate One Touch Desktop USB-C 8TB dành 8 TB cho thư viện ảnh, phim hoặc bản sao lưu theo tuần. Ổ có kích thước 3,5 inch và dùng giao tiếp USB-C. Hãy kiểm tra cổng kết nối trên thiết bị nhận dữ liệu.

Với ảnh và video, bạn có thể chia thư mục theo năm hoặc dự án để tìm lại nhanh hơn. Hãy duy trì thêm một bản sao riêng cho những dữ liệu quan trọng và định kỳ kiểm tra khả năng mở tệp.' ELSE description END
WHERE id=434 AND sku='AK-434';

UPDATE products SET
  image = CASE WHEN image='/catalog/435-1.webp' AND gallery='/catalog/435-2.webp,/catalog/435-3.webp' THEN '/catalog/435-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/435-1.webp' AND gallery='/catalog/435-2.webp,/catalog/435-3.webp' THEN '/catalog/435-2.webp,/catalog/435-3.webp,/catalog/views/435-4.webp,/catalog/views/435-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Công suất: 1000 W;Hiệu suất: 80 Plus Gold;Kiểu dây: Tháo rời toàn bộ;Điện áp vào: 100–240 V;Chuẩn nguồn: ATX 3.1;Dòng sản phẩm: Pure Power 13 M;Loại thiết bị: Nguồn máy bàn' THEN 'Công suất: 1000 W;Hiệu suất: 80 Plus Gold;Kiểu dây: Tháo rời toàn bộ;Điện áp vào: 100–240 V;Chuẩn nguồn: ATX 3.1;Dòng sản phẩm: Pure Power 13 M;Loại thiết bị: Nguồn máy bàn;Kiểu lắp: ATX;Làm mát: Quạt chủ động' ELSE specs END,
  description = CASE WHEN description='be quiet! Pure Power 13 M 1000W cấp công suất 1000 W cho máy bàn và đạt chứng nhận 80 Plus Gold. Dải điện áp đầu vào là 100–240 V. Thiết kế cáp rời giúp bạn chỉ lắp những dây cần thiết cho cấu hình hiện tại.' THEN 'be quiet! Pure Power 13 M 1000W cấp công suất 1000 W cho máy bàn và đạt chứng nhận 80 Plus Gold. Dải điện áp đầu vào là 100–240 V. Thiết kế cáp rời giúp bạn chỉ lắp những dây cần thiết cho cấu hình hiện tại.

Khi chọn nguồn, hãy tính cả CPU, card đồ họa, ổ đĩa và quạt. Chứng nhận hiệu suất cho biết mức chuyển đổi điện năng ở các mức tải, còn số đầu cắm quyết định thiết bị nào có thể kết nối.' ELSE description END
WHERE id=435 AND sku='AK-435';

UPDATE products SET
  image = CASE WHEN image='/catalog/436-1.webp' AND gallery='/catalog/436-2.webp,/catalog/436-3.webp' THEN '/catalog/436-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/436-1.webp' AND gallery='/catalog/436-2.webp,/catalog/436-3.webp' THEN '/catalog/436-2.webp,/catalog/436-3.webp,/catalog/views/436-4.webp,/catalog/views/436-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Công suất: 1200 W;Hiệu suất: 80 Plus Gold;Kiểu dây: Tháo rời toàn bộ;Điện áp vào: 100–240 V;Chuẩn nguồn: ATX;Dòng sản phẩm: TUF Gaming EVO;Loại thiết bị: Nguồn máy bàn' THEN 'Công suất: 1200 W;Hiệu suất: 80 Plus Gold;Kiểu dây: Tháo rời toàn bộ;Điện áp vào: 100–240 V;Chuẩn nguồn: ATX;Dòng sản phẩm: TUF Gaming EVO;Loại thiết bị: Nguồn máy bàn;Kiểu lắp: ATX;Làm mát: Quạt chủ động' ELSE specs END,
  description = CASE WHEN description='ASUS TUF Gaming 1200W EVO cấp công suất 1200 W cho máy bàn và đạt chứng nhận 80 Plus Gold. Dải điện áp đầu vào là 100–240 V. Thiết kế cáp rời giúp bạn chỉ lắp những dây cần thiết cho cấu hình hiện tại.' THEN 'ASUS TUF Gaming 1200W EVO cấp công suất 1200 W cho máy bàn và đạt chứng nhận 80 Plus Gold. Dải điện áp đầu vào là 100–240 V. Thiết kế cáp rời giúp bạn chỉ lắp những dây cần thiết cho cấu hình hiện tại.

Khi chọn nguồn, hãy tính cả CPU, card đồ họa, ổ đĩa và quạt. Chứng nhận hiệu suất cho biết mức chuyển đổi điện năng ở các mức tải, còn số đầu cắm quyết định thiết bị nào có thể kết nối.' ELSE description END
WHERE id=436 AND sku='AK-436';

UPDATE products SET
  image = CASE WHEN image='/catalog/437-1.webp' AND gallery='/catalog/437-2.webp' THEN '/catalog/437-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/437-1.webp' AND gallery='/catalog/437-2.webp' THEN '/catalog/437-2.webp,/catalog/views/437-3.webp,/catalog/views/437-4.webp,/catalog/views/437-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Công suất: 850 W;Hiệu suất: 80 Plus Gold;Kiểu dây: Tháo rời toàn bộ;Điện áp vào: 100–240 V;Chuẩn nguồn: ATX 3.1;Dòng sản phẩm: Elite Gold;Loại thiết bị: Nguồn máy bàn' THEN 'Công suất: 850 W;Hiệu suất: 80 Plus Gold;Kiểu dây: Tháo rời toàn bộ;Điện áp vào: 100–240 V;Chuẩn nguồn: ATX 3.1;Dòng sản phẩm: Elite Gold;Loại thiết bị: Nguồn máy bàn;Kiểu lắp: ATX;Làm mát: Quạt chủ động' ELSE specs END,
  description = CASE WHEN description='Cooler Master Elite Gold 850W cấp công suất 850 W cho máy bàn và đạt chứng nhận 80 Plus Gold. Dải điện áp đầu vào là 100–240 V. Thiết kế cáp rời giúp bạn chỉ lắp những dây cần thiết cho cấu hình hiện tại.' THEN 'Cooler Master Elite Gold 850W cấp công suất 850 W cho máy bàn và đạt chứng nhận 80 Plus Gold. Dải điện áp đầu vào là 100–240 V. Thiết kế cáp rời giúp bạn chỉ lắp những dây cần thiết cho cấu hình hiện tại.

Khi chọn nguồn, hãy tính cả CPU, card đồ họa, ổ đĩa và quạt. Chứng nhận hiệu suất cho biết mức chuyển đổi điện năng ở các mức tải, còn số đầu cắm quyết định thiết bị nào có thể kết nối.' ELSE description END
WHERE id=437 AND sku='AK-437';

UPDATE products SET
  image = CASE WHEN image='/catalog/438-1.webp' AND gallery='/catalog/438-2.webp,/catalog/438-3.webp' THEN '/catalog/438-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/438-1.webp' AND gallery='/catalog/438-2.webp,/catalog/438-3.webp' THEN '/catalog/438-2.webp,/catalog/438-3.webp,/catalog/views/438-4.webp,/catalog/views/438-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Công suất: 750 W;Hiệu suất: 80 Plus Bronze;Kiểu dây: Gắn liền;Điện áp vào: 200–240 V;Chuẩn nguồn: ATX;Dòng sản phẩm: VIC BD;Loại thiết bị: Nguồn máy bàn' THEN 'Công suất: 750 W;Hiệu suất: 80 Plus Bronze;Kiểu dây: Gắn liền;Điện áp vào: 200–240 V;Chuẩn nguồn: ATX;Dòng sản phẩm: VIC BD;Loại thiết bị: Nguồn máy bàn;Kiểu lắp: ATX;Làm mát: Quạt chủ động' ELSE specs END,
  description = CASE WHEN description='FSP VIC BD 750W cấp công suất 750 W cho máy bàn và đạt chứng nhận 80 Plus Bronze. Dải điện áp đầu vào là 200–240 V. Dây gắn liền cần khoảng trống phía sau khay bo mạch để đi dây gọn gàng.' THEN 'FSP VIC BD 750W cấp công suất 750 W cho máy bàn và đạt chứng nhận 80 Plus Bronze. Dải điện áp đầu vào là 200–240 V. Dây gắn liền cần khoảng trống phía sau khay bo mạch để đi dây gọn gàng.

Khi chọn nguồn, hãy tính cả CPU, card đồ họa, ổ đĩa và quạt. Chứng nhận hiệu suất cho biết mức chuyển đổi điện năng ở các mức tải, còn số đầu cắm quyết định thiết bị nào có thể kết nối.' ELSE description END
WHERE id=438 AND sku='AK-438';

UPDATE products SET
  image = CASE WHEN image='/catalog/439-1.webp' AND gallery='/catalog/439-2.webp,/catalog/439-3.webp' THEN '/catalog/439-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/439-1.webp' AND gallery='/catalog/439-2.webp,/catalog/439-3.webp' THEN '/catalog/439-2.webp,/catalog/439-3.webp,/catalog/views/439-4.webp,/catalog/views/439-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Công suất: 850 W;Hiệu suất: 80 Plus Gold;Kiểu dây: Tháo rời toàn bộ;Điện áp vào: 100–240 V;Chuẩn nguồn: ATX 3.1;Dòng sản phẩm: RMe;Loại thiết bị: Nguồn máy bàn' THEN 'Công suất: 850 W;Hiệu suất: 80 Plus Gold;Kiểu dây: Tháo rời toàn bộ;Điện áp vào: 100–240 V;Chuẩn nguồn: ATX 3.1;Dòng sản phẩm: RMe;Loại thiết bị: Nguồn máy bàn;Kiểu lắp: ATX;Làm mát: Quạt chủ động' ELSE specs END,
  description = CASE WHEN description='Corsair RM850e 850W cấp công suất 850 W cho máy bàn và đạt chứng nhận 80 Plus Gold. Dải điện áp đầu vào là 100–240 V. Thiết kế cáp rời giúp bạn chỉ lắp những dây cần thiết cho cấu hình hiện tại.' THEN 'Corsair RM850e 850W cấp công suất 850 W cho máy bàn và đạt chứng nhận 80 Plus Gold. Dải điện áp đầu vào là 100–240 V. Thiết kế cáp rời giúp bạn chỉ lắp những dây cần thiết cho cấu hình hiện tại.

Khi chọn nguồn, hãy tính cả CPU, card đồ họa, ổ đĩa và quạt. Chứng nhận hiệu suất cho biết mức chuyển đổi điện năng ở các mức tải, còn số đầu cắm quyết định thiết bị nào có thể kết nối.' ELSE description END
WHERE id=439 AND sku='AK-439';

UPDATE products SET
  image = CASE WHEN image='/catalog/440-1.webp' AND gallery='/catalog/440-2.webp,/catalog/440-3.webp' THEN '/catalog/440-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/440-1.webp' AND gallery='/catalog/440-2.webp,/catalog/440-3.webp' THEN '/catalog/440-2.webp,/catalog/440-3.webp,/catalog/views/440-4.webp,/catalog/views/440-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Công suất: 750 W;Hiệu suất: 80 Plus Bronze;Kiểu dây: Gắn liền;Điện áp vào: 100–240 V;Chuẩn nguồn: ATX;Dòng sản phẩm: MAG A750BNL;Loại thiết bị: Nguồn máy bàn' THEN 'Công suất: 750 W;Hiệu suất: 80 Plus Bronze;Kiểu dây: Gắn liền;Điện áp vào: 100–240 V;Chuẩn nguồn: ATX;Dòng sản phẩm: MAG A750BNL;Loại thiết bị: Nguồn máy bàn;Kiểu lắp: ATX;Làm mát: Quạt chủ động' ELSE specs END,
  description = CASE WHEN description='MSI MAG A750BNL PCIE5 III cấp công suất 750 W cho máy bàn và đạt chứng nhận 80 Plus Bronze. Dải điện áp đầu vào là 100–240 V. Dây gắn liền cần khoảng trống phía sau khay bo mạch để đi dây gọn gàng.' THEN 'MSI MAG A750BNL PCIE5 III cấp công suất 750 W cho máy bàn và đạt chứng nhận 80 Plus Bronze. Dải điện áp đầu vào là 100–240 V. Dây gắn liền cần khoảng trống phía sau khay bo mạch để đi dây gọn gàng.

Khi chọn nguồn, hãy tính cả CPU, card đồ họa, ổ đĩa và quạt. Chứng nhận hiệu suất cho biết mức chuyển đổi điện năng ở các mức tải, còn số đầu cắm quyết định thiết bị nào có thể kết nối.' ELSE description END
WHERE id=440 AND sku='AK-440';

UPDATE products SET
  image = CASE WHEN image='/catalog/441-1.webp' AND gallery='/catalog/441-2.webp,/catalog/441-3.webp' THEN '/catalog/441-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/441-1.webp' AND gallery='/catalog/441-2.webp,/catalog/441-3.webp' THEN '/catalog/441-2.webp,/catalog/441-3.webp,/catalog/views/441-4.webp,/catalog/views/441-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Màu: Đen;Bo mạch hỗ trợ: ATX, Micro ATX, Mini ITX;Kiểu nguồn: ATX;Mặt bên: Kính cường lực;Khung: Thép;Dòng máy: CG540;Vị trí nguồn: Phía dưới' THEN 'Màu: Đen;Bo mạch hỗ trợ: ATX, Micro ATX, Mini ITX;Kiểu nguồn: ATX;Mặt bên: Kính cường lực;Khung: Thép;Dòng máy: CG540;Vị trí nguồn: Phía dưới;Kích thước case: 470 x 220 x 490 mm;Trọng lượng: 7.5Kg' ELSE specs END,
  description = CASE WHEN description='DeepCool CG540 4F có mặt bên bằng kính cường lực để quan sát linh kiện và hệ thống đèn bên trong. Vỏ hỗ trợ bo mạch ATX, Micro ATX, Mini ITX và dùng bộ nguồn chuẩn ATX.' THEN 'DeepCool CG540 4F có mặt bên bằng kính cường lực để quan sát linh kiện và hệ thống đèn bên trong. Vỏ hỗ trợ bo mạch ATX, Micro ATX, Mini ITX và dùng bộ nguồn chuẩn ATX.

Trước khi lắp, hãy đo chiều dài card đồ họa và chiều cao bộ tản nhiệt. Nếu đặt két nước ở mặt trước, cần tính cả độ dày của két và quạt vào khoảng trống dành cho card.' ELSE description END
WHERE id=441 AND sku='AK-441';

UPDATE products SET
  image = CASE WHEN image='/catalog/442-1.webp' AND gallery='/catalog/442-2.webp,/catalog/442-3.webp' THEN '/catalog/442-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/442-1.webp' AND gallery='/catalog/442-2.webp,/catalog/442-3.webp' THEN '/catalog/442-2.webp,/catalog/442-3.webp,/catalog/views/442-4.webp,/catalog/views/442-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Màu: Đen;Bo mạch hỗ trợ: E-ATX, ATX, Micro ATX, Mini ITX;Kiểu nguồn: ATX;Mặt bên: Kính cường lực;Khung: Thép và nhôm;Dòng máy: ROG Hyperion;Vị trí nguồn: Phía dưới' THEN 'Màu: Đen;Bo mạch hỗ trợ: E-ATX, ATX, Micro ATX, Mini ITX;Kiểu nguồn: ATX;Mặt bên: Kính cường lực;Khung: Thép và nhôm;Dòng máy: ROG Hyperion;Vị trí nguồn: Phía dưới;Kích thước case: 659 x 268 x 639 mm;Chiều dài GPU tối đa: 460 mm' ELSE specs END,
  description = CASE WHEN description='ASUS ROG Hyperion GR701 có mặt bên bằng kính cường lực để quan sát linh kiện và hệ thống đèn bên trong. Vỏ hỗ trợ bo mạch E-ATX, ATX, Micro ATX, Mini ITX và dùng bộ nguồn chuẩn ATX.' THEN 'ASUS ROG Hyperion GR701 có mặt bên bằng kính cường lực để quan sát linh kiện và hệ thống đèn bên trong. Vỏ hỗ trợ bo mạch E-ATX, ATX, Micro ATX, Mini ITX và dùng bộ nguồn chuẩn ATX.

Trước khi lắp, hãy đo chiều dài card đồ họa và chiều cao bộ tản nhiệt. Nếu đặt két nước ở mặt trước, cần tính cả độ dày của két và quạt vào khoảng trống dành cho card.' ELSE description END
WHERE id=442 AND sku='AK-442';

UPDATE products SET
  image = CASE WHEN image='/catalog/443-1.webp' AND gallery='/catalog/443-2.webp,/catalog/443-3.webp' THEN '/catalog/443-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/443-1.webp' AND gallery='/catalog/443-2.webp,/catalog/443-3.webp' THEN '/catalog/443-3.webp,/catalog/views/443-3.webp,/catalog/views/443-4.webp,/catalog/views/443-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Màu: Trắng;Bo mạch hỗ trợ: E-ATX, ATX, Micro ATX, Mini ITX;Kiểu nguồn: ATX;Mặt bên: Kính cường lực;Khung: Thép;Dòng máy: View 300 MX;Vị trí nguồn: Phía dưới' THEN 'Màu: Trắng;Bo mạch hỗ trợ: E-ATX, ATX, Micro ATX, Mini ITX;Kiểu nguồn: ATX;Mặt bên: Kính cường lực;Khung: Thép;Dòng máy: View 300 MX;Vị trí nguồn: Phía dưới;Kích thước case: 505 x 230 x 506 mm;Trọng lượng: 10.4 kg / 22.9 lbs.' ELSE specs END,
  description = CASE WHEN description='Thermaltake View 300 MX Snow có mặt bên bằng kính cường lực để quan sát linh kiện và hệ thống đèn bên trong. Vỏ hỗ trợ bo mạch E-ATX, ATX, Micro ATX, Mini ITX và dùng bộ nguồn chuẩn ATX.' THEN 'Thermaltake View 300 MX Snow có mặt bên bằng kính cường lực để quan sát linh kiện và hệ thống đèn bên trong. Vỏ hỗ trợ bo mạch E-ATX, ATX, Micro ATX, Mini ITX và dùng bộ nguồn chuẩn ATX.

Trước khi lắp, hãy đo chiều dài card đồ họa và chiều cao bộ tản nhiệt. Nếu đặt két nước ở mặt trước, cần tính cả độ dày của két và quạt vào khoảng trống dành cho card.' ELSE description END
WHERE id=443 AND sku='AK-443';

UPDATE products SET
  image = CASE WHEN image='/catalog/444-1.webp' AND gallery='/catalog/444-2.webp,/catalog/444-3.webp' THEN '/catalog/444-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/444-1.webp' AND gallery='/catalog/444-2.webp,/catalog/444-3.webp' THEN '/catalog/444-2.webp,/catalog/444-3.webp,/catalog/views/444-4.webp,/catalog/views/444-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Màu: Đen;Bo mạch hỗ trợ: E-ATX, ATX, Micro ATX, Mini ITX;Kiểu nguồn: ATX;Mặt bên: Kính cường lực;Khung: Thép;Dòng máy: 7000D Airflow;Vị trí nguồn: Phía dưới' THEN 'Màu: Đen;Bo mạch hỗ trợ: E-ATX, ATX, Micro ATX, Mini ITX;Kiểu nguồn: ATX;Mặt bên: Kính cường lực;Khung: Thép;Dòng máy: 7000D Airflow;Vị trí nguồn: Phía dưới;Kích thước case: 550 x 230 x 520 mm;Trọng lượng: 18.7kg' ELSE specs END,
  description = CASE WHEN description='Corsair 7000D Airflow Black có mặt bên bằng kính cường lực để quan sát linh kiện và hệ thống đèn bên trong. Vỏ hỗ trợ bo mạch E-ATX, ATX, Micro ATX, Mini ITX và dùng bộ nguồn chuẩn ATX.' THEN 'Corsair 7000D Airflow Black có mặt bên bằng kính cường lực để quan sát linh kiện và hệ thống đèn bên trong. Vỏ hỗ trợ bo mạch E-ATX, ATX, Micro ATX, Mini ITX và dùng bộ nguồn chuẩn ATX.

Trước khi lắp, hãy đo chiều dài card đồ họa và chiều cao bộ tản nhiệt. Nếu đặt két nước ở mặt trước, cần tính cả độ dày của két và quạt vào khoảng trống dành cho card.' ELSE description END
WHERE id=444 AND sku='AK-444';

UPDATE products SET
  image = CASE WHEN image='/catalog/445-1.webp' AND gallery='/catalog/445-2.webp,/catalog/445-3.webp' THEN '/catalog/445-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/445-1.webp' AND gallery='/catalog/445-2.webp,/catalog/445-3.webp' THEN '/catalog/445-2.webp,/catalog/445-3.webp,/catalog/views/445-4.webp,/catalog/views/445-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Màu: Đen;Bo mạch hỗ trợ: ATX, Micro ATX, Mini ITX;Kiểu nguồn: ATX;Mặt bên: Kính cường lực;Khung: Thép;Dòng máy: H5 Flow;Vị trí nguồn: Phía dưới' THEN 'Màu: Đen;Bo mạch hỗ trợ: ATX, Micro ATX, Mini ITX;Kiểu nguồn: ATX;Mặt bên: Kính cường lực;Khung: Thép;Dòng máy: H5 Flow;Vị trí nguồn: Phía dưới;Kích thước case: 464 x 227 x 448 mm;Trọng lượng: 7.01 kg' ELSE specs END,
  description = CASE WHEN description='NZXT H5 Flow Black H51 có mặt bên bằng kính cường lực để quan sát linh kiện và hệ thống đèn bên trong. Vỏ hỗ trợ bo mạch ATX, Micro ATX, Mini ITX và dùng bộ nguồn chuẩn ATX.' THEN 'NZXT H5 Flow Black H51 có mặt bên bằng kính cường lực để quan sát linh kiện và hệ thống đèn bên trong. Vỏ hỗ trợ bo mạch ATX, Micro ATX, Mini ITX và dùng bộ nguồn chuẩn ATX.

Trước khi lắp, hãy đo chiều dài card đồ họa và chiều cao bộ tản nhiệt. Nếu đặt két nước ở mặt trước, cần tính cả độ dày của két và quạt vào khoảng trống dành cho card.' ELSE description END
WHERE id=445 AND sku='AK-445';

UPDATE products SET
  image = CASE WHEN image='/catalog/446-1.webp' AND gallery='/catalog/446-2.webp,/catalog/446-3.webp' THEN '/catalog/446-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/446-1.webp' AND gallery='/catalog/446-2.webp,/catalog/446-3.webp' THEN '/catalog/446-2.webp,/catalog/446-3.webp,/catalog/views/446-4.webp,/catalog/views/446-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Màu: Trắng;Bo mạch hỗ trợ: ATX, Micro ATX, Mini ITX;Kiểu nguồn: SFX hoặc SFX-L;Mặt bên: Kính cường lực;Khung: Thép;Dòng máy: O11 Dynamic Mini;Vị trí nguồn: Khoang sau' THEN 'Màu: Trắng;Bo mạch hỗ trợ: ATX, Micro ATX, Mini ITX;Kiểu nguồn: SFX hoặc SFX-L;Mặt bên: Kính cường lực;Khung: Thép;Dòng máy: O11 Dynamic Mini;Vị trí nguồn: Khoang sau;Kích thước case: 200 x 380 x 400 mm;Chiều cao tản CPU tối đa: 170 mm' ELSE specs END,
  description = CASE WHEN description='Lian Li O11 Dynamic Mini Snow có mặt bên bằng kính cường lực để quan sát linh kiện và hệ thống đèn bên trong. Vỏ hỗ trợ bo mạch ATX, Micro ATX, Mini ITX và dùng bộ nguồn chuẩn SFX hoặc SFX-L.' THEN 'Lian Li O11 Dynamic Mini Snow có mặt bên bằng kính cường lực để quan sát linh kiện và hệ thống đèn bên trong. Vỏ hỗ trợ bo mạch ATX, Micro ATX, Mini ITX và dùng bộ nguồn chuẩn SFX hoặc SFX-L.

Trước khi lắp, hãy đo chiều dài card đồ họa và chiều cao bộ tản nhiệt. Nếu đặt két nước ở mặt trước, cần tính cả độ dày của két và quạt vào khoảng trống dành cho card.' ELSE description END
WHERE id=446 AND sku='AK-446';

UPDATE products SET
  image = CASE WHEN image='/catalog/447-1.webp' AND gallery='/catalog/447-2.webp,/catalog/447-3.webp' THEN '/catalog/447-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/447-1.webp' AND gallery='/catalog/447-2.webp,/catalog/447-3.webp' THEN '/catalog/447-2.webp,/catalog/views/447-3.webp,/catalog/views/447-4.webp,/catalog/views/447-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Vi xử lý: Apple A18 Pro 6 nhân;RAM: 8 GB;Bộ nhớ: 256 GB;Công nghệ màn hình: OLED;Màn hình rộng: 6.9" - Tần số quét 120 Hz;Độ phân giải màn hình: Super Retina XDR (1320 x 2868 Pixels);Camera sau: Chính 48 MP & Phụ 48 MP, 12 MP;Camera trước: 12 MP;Hỗ trợ sạc tối đa: 20 W;Kháng nước, bụi: IP68;Mạng di động: Hỗ trợ 5G;SIM: 1 Nano SIM & 1 eSIM;Bluetooth: v5.3;Kích thước, khối lượng: Khối lượng 227g - Dày 8.25 mm - Dài 163 mm - Ngang 77.6 mm' THEN 'Vi xử lý: Apple A18 Pro 6 nhân;RAM: 8 GB;Bộ nhớ: 256 GB;Công nghệ màn hình: OLED;Màn hình rộng: 6.9" - Tần số quét 120 Hz;Độ phân giải màn hình: Super Retina XDR (1320 x 2868 Pixels);Camera sau: Chính 48 MP & Phụ 48 MP, 12 MP;Camera trước: 12 MP;Hỗ trợ sạc tối đa: 20 W;Kháng nước, bụi: IP68;Mạng di động: Hỗ trợ 5G;SIM: 1 Nano SIM & 1 eSIM;Bluetooth: v5.3;Kích thước, khối lượng: Khối lượng 227g - Dày 8.25 mm - Dài 163 mm - Ngang 77.6 mm;Hệ điều hành: iOS 18;Chip đồ họa (GPU): Apple GPU 6 nhân;Danh bạ: Không giới hạn;Độ sáng tối đa: 2000 nits;Mặt kính cảm ứng: Kính cường lực Ceramic Shield;Dung lượng pin: 33 giờ' ELSE specs END,
  description = CASE WHEN description='iPhone 16 Pro Max 256GB sử dụng chip Apple A18 Pro 6 nhân và 8 GB RAM để chuyển qua lại giữa camera, bản đồ và ứng dụng nhắn tin. Bộ nhớ 256 GB dành cho ứng dụng, video và album ảnh cá nhân.' THEN 'iPhone 16 Pro Max 256GB sử dụng chip Apple A18 Pro 6 nhân và 8 GB RAM để chuyển qua lại giữa camera, bản đồ và ứng dụng nhắn tin. Bộ nhớ 256 GB dành cho ứng dụng, video và album ảnh cá nhân.

Khi chụp liên tục hoặc quay video độ phân giải cao, bộ nhớ trong sẽ đầy nhanh hơn khi chỉ dùng ứng dụng nhắn tin. Bạn có thể chuyển video gốc sang máy tính và giữ bản nhẹ hơn trên điện thoại.' ELSE description END
WHERE id=447 AND sku='AK-447';

UPDATE products SET
  image = CASE WHEN image='/catalog/448-1.webp' AND gallery='/catalog/448-2.webp,/catalog/448-3.webp' THEN '/catalog/448-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/448-1.webp' AND gallery='/catalog/448-2.webp,/catalog/448-3.webp' THEN '/catalog/448-3.webp,/catalog/views/448-3.webp,/catalog/views/448-4.webp,/catalog/views/448-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Vi xử lý: Apple A18 6 nhân;RAM: 8 GB;Bộ nhớ: 128 GB;Công nghệ màn hình: OLED;Màn hình rộng: 6.1" - Tần số quét 60 Hz;Độ phân giải màn hình: Super Retina XDR (1179 x 2556 Pixels);Camera sau: Chính 48 MP & Phụ 12 MP;Camera trước: 12 MP;Hỗ trợ sạc tối đa: 20 W;Kháng nước, bụi: IP68;Mạng di động: Hỗ trợ 5G;SIM: 1 Nano SIM & 1 eSIM;Bluetooth: v5.3;Kích thước, khối lượng: Khối lượng 170g - Dày 7.8 mm - Dài 147.6 mm - Ngang 71.6 mm' THEN 'Vi xử lý: Apple A18 6 nhân;RAM: 8 GB;Bộ nhớ: 128 GB;Công nghệ màn hình: OLED;Màn hình rộng: 6.1" - Tần số quét 60 Hz;Độ phân giải màn hình: Super Retina XDR (1179 x 2556 Pixels);Camera sau: Chính 48 MP & Phụ 12 MP;Camera trước: 12 MP;Hỗ trợ sạc tối đa: 20 W;Kháng nước, bụi: IP68;Mạng di động: Hỗ trợ 5G;SIM: 1 Nano SIM & 1 eSIM;Bluetooth: v5.3;Kích thước, khối lượng: Khối lượng 170g - Dày 7.8 mm - Dài 147.6 mm - Ngang 71.6 mm;Hệ điều hành: iOS 18;Chip đồ họa (GPU): Apple GPU 5 nhân;Danh bạ: Không giới hạn;Độ sáng tối đa: 2000 nits;Mặt kính cảm ứng: Kính cường lực Ceramic Shield' ELSE specs END,
  description = CASE WHEN description='iPhone 16 128GB sử dụng chip Apple A18 6 nhân và 8 GB RAM để chuyển qua lại giữa camera, bản đồ và ứng dụng nhắn tin. Bộ nhớ 128 GB dành cho ứng dụng, video và album ảnh cá nhân.' THEN 'iPhone 16 128GB sử dụng chip Apple A18 6 nhân và 8 GB RAM để chuyển qua lại giữa camera, bản đồ và ứng dụng nhắn tin. Bộ nhớ 128 GB dành cho ứng dụng, video và album ảnh cá nhân.

Khi chụp liên tục hoặc quay video độ phân giải cao, bộ nhớ trong sẽ đầy nhanh hơn khi chỉ dùng ứng dụng nhắn tin. Bạn có thể chuyển video gốc sang máy tính và giữ bản nhẹ hơn trên điện thoại.' ELSE description END
WHERE id=448 AND sku='AK-448';

UPDATE products SET
  image = CASE WHEN image='/catalog/449-1.webp' AND gallery='/catalog/449-2.webp,/catalog/449-3.webp' THEN '/catalog/449-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/449-1.webp' AND gallery='/catalog/449-2.webp,/catalog/449-3.webp' THEN '/catalog/449-2.webp,/catalog/449-3.webp,/catalog/views/449-4.webp,/catalog/views/449-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Vi xử lý: Apple A17 Pro 6 nhân;RAM: 8 GB;Bộ nhớ: 128 GB;Công nghệ màn hình: OLED;Màn hình rộng: 6.1" - Tần số quét 120 Hz;Độ phân giải màn hình: Super Retina XDR (1179 x 2556 Pixels);Camera sau: Chính 48 MP & Phụ 12 MP, 12 MP;Camera trước: 12 MP;Hỗ trợ sạc tối đa: 20 W;Kháng nước, bụi: IP68;Mạng di động: Hỗ trợ 5G;SIM: 1 Nano SIM & 1 eSIM;Bluetooth: v5.3;Kích thước, khối lượng: Khối lượng 187g - Dày 8.25 mm - Dài 146.6 mm - Ngang 70.6 mm' THEN 'Vi xử lý: Apple A17 Pro 6 nhân;RAM: 8 GB;Bộ nhớ: 128 GB;Công nghệ màn hình: OLED;Màn hình rộng: 6.1" - Tần số quét 120 Hz;Độ phân giải màn hình: Super Retina XDR (1179 x 2556 Pixels);Camera sau: Chính 48 MP & Phụ 12 MP, 12 MP;Camera trước: 12 MP;Hỗ trợ sạc tối đa: 20 W;Kháng nước, bụi: IP68;Mạng di động: Hỗ trợ 5G;SIM: 1 Nano SIM & 1 eSIM;Bluetooth: v5.3;Kích thước, khối lượng: Khối lượng 187g - Dày 8.25 mm - Dài 146.6 mm - Ngang 70.6 mm;Hệ điều hành: iOS 17;Tốc độ CPU: 3.78 GHz;Chip đồ họa (GPU): Apple GPU 6 nhân;Danh bạ: Không giới hạn;Độ sáng tối đa: 2000 nits;Mặt kính cảm ứng: Kính cường lực Ceramic Shield' ELSE specs END,
  description = CASE WHEN description='iPhone 15 Pro 128GB sử dụng chip Apple A17 Pro 6 nhân và 8 GB RAM để chuyển qua lại giữa camera, bản đồ và ứng dụng nhắn tin. Bộ nhớ 128 GB dành cho ứng dụng, video và album ảnh cá nhân.' THEN 'iPhone 15 Pro 128GB sử dụng chip Apple A17 Pro 6 nhân và 8 GB RAM để chuyển qua lại giữa camera, bản đồ và ứng dụng nhắn tin. Bộ nhớ 128 GB dành cho ứng dụng, video và album ảnh cá nhân.

Khi chụp liên tục hoặc quay video độ phân giải cao, bộ nhớ trong sẽ đầy nhanh hơn khi chỉ dùng ứng dụng nhắn tin. Bạn có thể chuyển video gốc sang máy tính và giữ bản nhẹ hơn trên điện thoại.' ELSE description END
WHERE id=449 AND sku='AK-449';

UPDATE products SET
  image = CASE WHEN image='/catalog/450-1.webp' AND gallery='/catalog/450-2.webp,/catalog/450-3.webp' THEN '/catalog/450-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/450-1.webp' AND gallery='/catalog/450-2.webp,/catalog/450-3.webp' THEN '/catalog/450-2.webp,/catalog/views/450-3.webp,/catalog/views/450-4.webp,/catalog/views/450-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Vi xử lý: Apple A16 Bionic 6 nhân;RAM: 6 GB;Bộ nhớ: 128 GB;Công nghệ màn hình: OLED;Màn hình rộng: 6.7" - Tần số quét 60 Hz;Độ phân giải màn hình: Super Retina XDR (1290 x 2796 Pixels);Camera sau: Chính 48 MP & Phụ 12 MP;Camera trước: 12 MP;Hỗ trợ sạc tối đa: 20 W;Kháng nước, bụi: IP68;Mạng di động: Hỗ trợ 5G;SIM: 1 Nano SIM & 1 eSIM;Bluetooth: v5.3;Kích thước, khối lượng: Khối lượng 201g - Dày 7 mm - Dài 160 mm - Ngang 77 mm' THEN 'Vi xử lý: Apple A16 Bionic 6 nhân;RAM: 6 GB;Bộ nhớ: 128 GB;Công nghệ màn hình: OLED;Màn hình rộng: 6.7" - Tần số quét 60 Hz;Độ phân giải màn hình: Super Retina XDR (1290 x 2796 Pixels);Camera sau: Chính 48 MP & Phụ 12 MP;Camera trước: 12 MP;Hỗ trợ sạc tối đa: 20 W;Kháng nước, bụi: IP68;Mạng di động: Hỗ trợ 5G;SIM: 1 Nano SIM & 1 eSIM;Bluetooth: v5.3;Kích thước, khối lượng: Khối lượng 201g - Dày 7 mm - Dài 160 mm - Ngang 77 mm;Hệ điều hành: iOS 17;Tốc độ CPU: 3.46 GHz;Chip đồ họa (GPU): Apple GPU 5 nhân;Danh bạ: Không giới hạn;Độ sáng tối đa: 2000 nits' ELSE specs END,
  description = CASE WHEN description='iPhone 15 Plus 128GB sử dụng chip Apple A16 Bionic 6 nhân và 6 GB RAM để chuyển qua lại giữa camera, bản đồ và ứng dụng nhắn tin. Bộ nhớ 128 GB dành cho ứng dụng, video và album ảnh cá nhân.' THEN 'iPhone 15 Plus 128GB sử dụng chip Apple A16 Bionic 6 nhân và 6 GB RAM để chuyển qua lại giữa camera, bản đồ và ứng dụng nhắn tin. Bộ nhớ 128 GB dành cho ứng dụng, video và album ảnh cá nhân.

Khi chụp liên tục hoặc quay video độ phân giải cao, bộ nhớ trong sẽ đầy nhanh hơn khi chỉ dùng ứng dụng nhắn tin. Bạn có thể chuyển video gốc sang máy tính và giữ bản nhẹ hơn trên điện thoại.' ELSE description END
WHERE id=450 AND sku='AK-450';

UPDATE products SET
  image = CASE WHEN image='/catalog/451-1.webp' AND gallery='/catalog/451-2.webp,/catalog/451-3.webp' THEN '/catalog/451-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/451-1.webp' AND gallery='/catalog/451-2.webp,/catalog/451-3.webp' THEN '/catalog/451-2.webp,/catalog/451-3.webp,/catalog/views/451-4.webp,/catalog/views/451-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Vi xử lý: Snapdragon 8 Gen 3 for Galaxy;RAM: 12 GB;Bộ nhớ: 256 GB;Công nghệ màn hình: Dynamic AMOLED 2X;Màn hình rộng: Chính 7.6" & Phụ 6.3" - Tần số quét 120 Hz;Độ phân giải màn hình: Chính: QXGA+ (1856 x 2160 Pixels) & Phụ: HD+ (968 x 2376 Pixels);Camera sau: Chính 50 MP & Phụ 12 MP, 10 MP;Camera trước: 10 MP & 4 MP;Hỗ trợ sạc tối đa: 25 W;Kháng nước, bụi: IP48;Mạng di động: Hỗ trợ 5G;SIM: 2 Nano SIM hoặc 2 eSIM hoặc 1 Nano SIM + 1 eSIM;Bluetooth: v5.3' THEN 'Vi xử lý: Snapdragon 8 Gen 3 for Galaxy;RAM: 12 GB;Bộ nhớ: 256 GB;Công nghệ màn hình: Dynamic AMOLED 2X;Màn hình rộng: Chính 7.6" & Phụ 6.3" - Tần số quét 120 Hz;Độ phân giải màn hình: Chính: QXGA+ (1856 x 2160 Pixels) & Phụ: HD+ (968 x 2376 Pixels);Camera sau: Chính 50 MP & Phụ 12 MP, 10 MP;Camera trước: 10 MP & 4 MP;Hỗ trợ sạc tối đa: 25 W;Kháng nước, bụi: IP48;Mạng di động: Hỗ trợ 5G;SIM: 2 Nano SIM hoặc 2 eSIM hoặc 1 Nano SIM + 1 eSIM;Bluetooth: v5.3;Hệ điều hành: Android 14;Tốc độ CPU: 3.39 GHz;Chip đồ họa (GPU): Adreno 750;Dung lượng còn lại (khả dụng) khoảng: 216.1;Danh bạ: Không giới hạn;Độ sáng tối đa: 2600 nits;Mặt kính cảm ứng: Kính cường lực Corning Gorilla Glass Victus 2' ELSE specs END,
  description = CASE WHEN description='Samsung Galaxy Z Fold6 256GB sử dụng chip Snapdragon 8 Gen 3 for Galaxy và 12 GB RAM để chuyển qua lại giữa camera, bản đồ và ứng dụng nhắn tin. Bộ nhớ 256 GB dành cho ứng dụng, video và album ảnh cá nhân.' THEN 'Samsung Galaxy Z Fold6 256GB sử dụng chip Snapdragon 8 Gen 3 for Galaxy và 12 GB RAM để chuyển qua lại giữa camera, bản đồ và ứng dụng nhắn tin. Bộ nhớ 256 GB dành cho ứng dụng, video và album ảnh cá nhân.

Khi chụp liên tục hoặc quay video độ phân giải cao, bộ nhớ trong sẽ đầy nhanh hơn khi chỉ dùng ứng dụng nhắn tin. Bạn có thể chuyển video gốc sang máy tính và giữ bản nhẹ hơn trên điện thoại.' ELSE description END
WHERE id=451 AND sku='AK-451';

UPDATE products SET
  image = CASE WHEN image='/catalog/452-1.webp' AND gallery='/catalog/452-2.webp,/catalog/452-3.webp' THEN '/catalog/452-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/452-1.webp' AND gallery='/catalog/452-2.webp,/catalog/452-3.webp' THEN '/catalog/452-3.webp,/catalog/views/452-3.webp,/catalog/views/452-4.webp,/catalog/views/452-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Vi xử lý: Apple A16 Bionic 6 nhân;RAM: 6 GB;Bộ nhớ: 128 GB;Công nghệ màn hình: OLED;Màn hình rộng: 6.1" - Tần số quét 60 Hz;Độ phân giải màn hình: Super Retina XDR (1179 x 2556 Pixels);Camera sau: Chính 48 MP & Phụ 12 MP;Camera trước: 12 MP;Hỗ trợ sạc tối đa: 20 W;Kháng nước, bụi: IP68;Mạng di động: Hỗ trợ 5G;SIM: 1 Nano SIM & 1 eSIM;Bluetooth: v5.3;Kích thước, khối lượng: Khối lượng 171g - Dày 7.8 mm - Dài 147.6 mm - Ngang 71.6 mm' THEN 'Vi xử lý: Apple A16 Bionic 6 nhân;RAM: 6 GB;Bộ nhớ: 128 GB;Công nghệ màn hình: OLED;Màn hình rộng: 6.1" - Tần số quét 60 Hz;Độ phân giải màn hình: Super Retina XDR (1179 x 2556 Pixels);Camera sau: Chính 48 MP & Phụ 12 MP;Camera trước: 12 MP;Hỗ trợ sạc tối đa: 20 W;Kháng nước, bụi: IP68;Mạng di động: Hỗ trợ 5G;SIM: 1 Nano SIM & 1 eSIM;Bluetooth: v5.3;Kích thước, khối lượng: Khối lượng 171g - Dày 7.8 mm - Dài 147.6 mm - Ngang 71.6 mm;Hệ điều hành: iOS 17;Tốc độ CPU: 3.46 GHz;Chip đồ họa (GPU): Apple GPU 5 nhân;Dung lượng còn lại (khả dụng) khoảng: 113 GB;Danh bạ: Không giới hạn;Độ sáng tối đa: 2000 nits' ELSE specs END,
  description = CASE WHEN description='iPhone 15 128GB sử dụng chip Apple A16 Bionic 6 nhân và 6 GB RAM để chuyển qua lại giữa camera, bản đồ và ứng dụng nhắn tin. Bộ nhớ 128 GB dành cho ứng dụng, video và album ảnh cá nhân.' THEN 'iPhone 15 128GB sử dụng chip Apple A16 Bionic 6 nhân và 6 GB RAM để chuyển qua lại giữa camera, bản đồ và ứng dụng nhắn tin. Bộ nhớ 128 GB dành cho ứng dụng, video và album ảnh cá nhân.

Khi chụp liên tục hoặc quay video độ phân giải cao, bộ nhớ trong sẽ đầy nhanh hơn khi chỉ dùng ứng dụng nhắn tin. Bạn có thể chuyển video gốc sang máy tính và giữ bản nhẹ hơn trên điện thoại.' ELSE description END
WHERE id=452 AND sku='AK-452';

UPDATE products SET
  image = CASE WHEN image='/catalog/453-1.webp' AND gallery='/catalog/453-2.webp,/catalog/453-3.webp' THEN '/catalog/453-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/453-1.webp' AND gallery='/catalog/453-2.webp,/catalog/453-3.webp' THEN '/catalog/453-2.webp,/catalog/453-3.webp,/catalog/views/453-4.webp,/catalog/views/453-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Vi xử lý: MediaTek Helio G99 8 nhân;RAM: 8 GB;Bộ nhớ: 256 GB;Công nghệ màn hình: Super AMOLED;Màn hình rộng: 6.7" - Tần số quét 90 Hz;Độ phân giải màn hình: Full HD+ (1080 x 2340 Pixels);Camera sau: Chính 50 MP & Phụ 5 MP, 2 MP;Camera trước: 13 MP;Hỗ trợ sạc tối đa: 25 W;Kháng nước, bụi: IP54;Mạng di động: Hỗ trợ 4G;SIM: 2 Nano SIM;Bluetooth: v5.3;Kích thước, khối lượng: Khối lượng 192g - Dày 7.9 mm - Dài 164.4 mm - Ngang 77.9 mm' THEN 'Vi xử lý: MediaTek Helio G99 8 nhân;RAM: 8 GB;Bộ nhớ: 256 GB;Công nghệ màn hình: Super AMOLED;Màn hình rộng: 6.7" - Tần số quét 90 Hz;Độ phân giải màn hình: Full HD+ (1080 x 2340 Pixels);Camera sau: Chính 50 MP & Phụ 5 MP, 2 MP;Camera trước: 13 MP;Hỗ trợ sạc tối đa: 25 W;Kháng nước, bụi: IP54;Mạng di động: Hỗ trợ 4G;SIM: 2 Nano SIM;Bluetooth: v5.3;Kích thước, khối lượng: Khối lượng 192g - Dày 7.9 mm - Dài 164.4 mm - Ngang 77.9 mm;Hệ điều hành: Android 14;Tốc độ CPU: 2.2 GHz;Chip đồ họa (GPU): Mali-G57;Dung lượng còn lại (khả dụng) khoảng: 237 GB;Danh bạ: Không giới hạn;Độ sáng tối đa: 800 nits' ELSE specs END,
  description = CASE WHEN description='Samsung Galaxy A16 256GB phù hợp cho việc học trực tuyến, gọi video và đọc tin tức hằng ngày. Máy kết hợp vi xử lý MediaTek Helio G99 8 nhân, RAM 8 GB và bộ nhớ trong 256 GB cho ứng dụng cùng tài liệu tải về.' THEN 'Samsung Galaxy A16 256GB phù hợp cho việc học trực tuyến, gọi video và đọc tin tức hằng ngày. Máy kết hợp vi xử lý MediaTek Helio G99 8 nhân, RAM 8 GB và bộ nhớ trong 256 GB cho ứng dụng cùng tài liệu tải về.

Khi đọc tài liệu, hãy thử tăng cỡ chữ và bật độ sáng tự động. Với cuộc gọi video kéo dài, chuyển sang Wi-Fi ổn định thường giúp hạn chế gián đoạn khi di chuyển giữa các vùng phủ sóng.' ELSE description END
WHERE id=453 AND sku='AK-453';

UPDATE products SET
  image = CASE WHEN image='/catalog/454-1.webp' AND gallery='/catalog/454-2.webp,/catalog/454-3.webp' THEN '/catalog/454-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/454-1.webp' AND gallery='/catalog/454-2.webp,/catalog/454-3.webp' THEN '/catalog/454-2.webp,/catalog/454-3.webp,/catalog/views/454-4.webp,/catalog/views/454-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Vi xử lý: MediaTek Helio G99 8 nhân;RAM: 8 GB;Bộ nhớ: 128 GB;Công nghệ màn hình: Super AMOLED;Màn hình rộng: 6.5" - Tần số quét 90 Hz;Độ phân giải màn hình: Full HD+ (1080 x 2340 Pixels);Camera sau: Chính 50 MP & Phụ 5 MP, 2 MP;Camera trước: 13 MP;Hỗ trợ sạc tối đa: 25 W;Mạng di động: Hỗ trợ 4G;SIM: 2 Nano SIM;Bluetooth: v5.3;Kích thước, khối lượng: Khối lượng 200g - Dày 8.4 mm - Dài 160.1 mm - Ngang 76.8 mm' THEN 'Vi xử lý: MediaTek Helio G99 8 nhân;RAM: 8 GB;Bộ nhớ: 128 GB;Công nghệ màn hình: Super AMOLED;Màn hình rộng: 6.5" - Tần số quét 90 Hz;Độ phân giải màn hình: Full HD+ (1080 x 2340 Pixels);Camera sau: Chính 50 MP & Phụ 5 MP, 2 MP;Camera trước: 13 MP;Hỗ trợ sạc tối đa: 25 W;Mạng di động: Hỗ trợ 4G;SIM: 2 Nano SIM;Bluetooth: v5.3;Kích thước, khối lượng: Khối lượng 200g - Dày 8.4 mm - Dài 160.1 mm - Ngang 76.8 mm;Hệ điều hành: Android 14;Tốc độ CPU: 2 GHz;Chip đồ họa (GPU): Mali-G57;Danh bạ: Không giới hạn;Độ sáng tối đa: 800 nits;Mặt kính cảm ứng: Kính thường' ELSE specs END,
  description = CASE WHEN description='Samsung Galaxy A15 8GB/128GB phù hợp cho việc học trực tuyến, gọi video và đọc tin tức hằng ngày. Máy kết hợp vi xử lý MediaTek Helio G99 8 nhân, RAM 8 GB và bộ nhớ trong 128 GB cho ứng dụng cùng tài liệu tải về.' THEN 'Samsung Galaxy A15 8GB/128GB phù hợp cho việc học trực tuyến, gọi video và đọc tin tức hằng ngày. Máy kết hợp vi xử lý MediaTek Helio G99 8 nhân, RAM 8 GB và bộ nhớ trong 128 GB cho ứng dụng cùng tài liệu tải về.

Khi đọc tài liệu, hãy thử tăng cỡ chữ và bật độ sáng tự động. Với cuộc gọi video kéo dài, chuyển sang Wi-Fi ổn định thường giúp hạn chế gián đoạn khi di chuyển giữa các vùng phủ sóng.' ELSE description END
WHERE id=454 AND sku='AK-454';

UPDATE products SET
  image = CASE WHEN image='/catalog/455-1.webp' AND gallery='/catalog/455-2.webp,/catalog/455-3.webp' THEN '/catalog/455-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/455-1.webp' AND gallery='/catalog/455-2.webp,/catalog/455-3.webp' THEN '/catalog/455-2.webp,/catalog/455-3.webp,/catalog/views/455-4.webp,/catalog/views/455-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Vi xử lý: MediaTek Helio G85 8 nhân;RAM: 8 GB;Bộ nhớ: 128 GB;Công nghệ màn hình: IPS LCD;Màn hình rộng: 6.68 - Tần số quét 90 Hz;Độ phân giải màn hình: HD+ (720 x 1608 Pixels);Camera sau: Chính 50 MP & Phụ 2 MP;Camera trước: 8 MP;Hỗ trợ sạc tối đa: 44 W;Kháng nước, bụi: IP64;Mạng di động: Hỗ trợ 4G;SIM: 2 Nano SIM;Bluetooth: v5.0;Kích thước, khối lượng: Khối lượng 199g - Dày 7.99 mm (Xanh đen) ,  8.09 mm (Cam) - Dài 165.7 mm - Ngang 76 mm' THEN 'Vi xử lý: MediaTek Helio G85 8 nhân;RAM: 8 GB;Bộ nhớ: 128 GB;Công nghệ màn hình: IPS LCD;Màn hình rộng: 6.68 - Tần số quét 90 Hz;Độ phân giải màn hình: HD+ (720 x 1608 Pixels);Camera sau: Chính 50 MP & Phụ 2 MP;Camera trước: 8 MP;Hỗ trợ sạc tối đa: 44 W;Kháng nước, bụi: IP64;Mạng di động: Hỗ trợ 4G;SIM: 2 Nano SIM;Bluetooth: v5.0;Kích thước, khối lượng: Khối lượng 199g - Dày 7.99 mm (Xanh đen) ,  8.09 mm (Cam) - Dài 165.7 mm - Ngang 76 mm;Hệ điều hành: Android 14;Tốc độ CPU: 2 nhân 2.0 GHz & 6 nhân 1.8 GHz;Chip đồ họa (GPU): Mali-G52;Danh bạ: Không giới hạn;Độ sáng tối đa: 1000 nits' ELSE specs END,
  description = CASE WHEN description='vivo Y28 8GB/128GB phù hợp cho việc học trực tuyến, gọi video và đọc tin tức hằng ngày. Máy kết hợp vi xử lý MediaTek Helio G85 8 nhân, RAM 8 GB và bộ nhớ trong 128 GB cho ứng dụng cùng tài liệu tải về.' THEN 'vivo Y28 8GB/128GB phù hợp cho việc học trực tuyến, gọi video và đọc tin tức hằng ngày. Máy kết hợp vi xử lý MediaTek Helio G85 8 nhân, RAM 8 GB và bộ nhớ trong 128 GB cho ứng dụng cùng tài liệu tải về.

Khi đọc tài liệu, hãy thử tăng cỡ chữ và bật độ sáng tự động. Với cuộc gọi video kéo dài, chuyển sang Wi-Fi ổn định thường giúp hạn chế gián đoạn khi di chuyển giữa các vùng phủ sóng.' ELSE description END
WHERE id=455 AND sku='AK-455';

UPDATE products SET
  image = CASE WHEN image='/catalog/456-1.webp' AND gallery='/catalog/456-2.webp,/catalog/456-3.webp' THEN '/catalog/456-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/456-1.webp' AND gallery='/catalog/456-2.webp,/catalog/456-3.webp' THEN '/catalog/456-2.webp,/catalog/456-3.webp,/catalog/views/456-4.webp,/catalog/views/456-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Vi xử lý: MediaTek Helio G85 8 nhân;RAM: 4 GB;Bộ nhớ: 128 GB;Công nghệ màn hình: IPS LCD;Màn hình rộng: 6.56" - Tần số quét 90 Hz;Độ phân giải màn hình: HD+ (720 x 1612 Pixels);Camera sau: Chính 13 MP & Phụ 0.08 MP;Camera trước: 5 MP;Hỗ trợ sạc tối đa: 15 W;Kháng nước, bụi: IP54;Mạng di động: Hỗ trợ 4G;SIM: 2 Nano SIM;Bluetooth: v5.0;Kích thước, khối lượng: Khối lượng 185g - Dày 8.39 mm - Dài 163.63 mm - Ngang 75.58 mm' THEN 'Vi xử lý: MediaTek Helio G85 8 nhân;RAM: 4 GB;Bộ nhớ: 128 GB;Công nghệ màn hình: IPS LCD;Màn hình rộng: 6.56" - Tần số quét 90 Hz;Độ phân giải màn hình: HD+ (720 x 1612 Pixels);Camera sau: Chính 13 MP & Phụ 0.08 MP;Camera trước: 5 MP;Hỗ trợ sạc tối đa: 15 W;Kháng nước, bụi: IP54;Mạng di động: Hỗ trợ 4G;SIM: 2 Nano SIM;Bluetooth: v5.0;Kích thước, khối lượng: Khối lượng 185g - Dày 8.39 mm - Dài 163.63 mm - Ngang 75.58 mm;Hệ điều hành: Android 14;Tốc độ CPU: 2 nhân 2.0 GHz & 6 nhân 1.8 GHz;Chip đồ họa (GPU): Mali-G52;Dung lượng còn lại (khả dụng) khoảng: 111 GB;Danh bạ: Không giới hạn;Độ sáng tối đa: 528 nits' ELSE specs END,
  description = CASE WHEN description='vivo Y03 128GB phù hợp cho việc học trực tuyến, gọi video và đọc tin tức hằng ngày. Máy kết hợp vi xử lý MediaTek Helio G85 8 nhân, RAM 4 GB và bộ nhớ trong 128 GB cho ứng dụng cùng tài liệu tải về.' THEN 'vivo Y03 128GB phù hợp cho việc học trực tuyến, gọi video và đọc tin tức hằng ngày. Máy kết hợp vi xử lý MediaTek Helio G85 8 nhân, RAM 4 GB và bộ nhớ trong 128 GB cho ứng dụng cùng tài liệu tải về.

Khi đọc tài liệu, hãy thử tăng cỡ chữ và bật độ sáng tự động. Với cuộc gọi video kéo dài, chuyển sang Wi-Fi ổn định thường giúp hạn chế gián đoạn khi di chuyển giữa các vùng phủ sóng.' ELSE description END
WHERE id=456 AND sku='AK-456';

UPDATE products SET
  image = CASE WHEN image='/catalog/457-1.webp' AND gallery='/catalog/457-2.webp,/catalog/457-3.webp' THEN '/catalog/457-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/457-1.webp' AND gallery='/catalog/457-2.webp,/catalog/457-3.webp' THEN '/catalog/457-2.webp,/catalog/457-3.webp,/catalog/views/457-4.webp,/catalog/views/457-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Vi xử lý: Unisoc Tiger T612;RAM: 6 GB;Bộ nhớ: 128 GB;Công nghệ màn hình: IPS LCD;Màn hình rộng: 6.745 - Tần số quét 90 Hz;Độ phân giải màn hình: HD+ (720 x 1600 Pixels);Camera sau: Chính 32 MP & Cảm biến Flicker;Camera trước: 5 MP;Hỗ trợ sạc tối đa: 10 W;Kháng nước, bụi: IP64;Mạng di động: Hỗ trợ 4G;SIM: 2 Nano SIM;Bluetooth: v5.0;Kích thước, khối lượng: Khối lượng 187g - Dày 7.84 mm - Dài 167.26 mm - Ngang 76.67 mm' THEN 'Vi xử lý: Unisoc Tiger T612;RAM: 6 GB;Bộ nhớ: 128 GB;Công nghệ màn hình: IPS LCD;Màn hình rộng: 6.745 - Tần số quét 90 Hz;Độ phân giải màn hình: HD+ (720 x 1600 Pixels);Camera sau: Chính 32 MP & Cảm biến Flicker;Camera trước: 5 MP;Hỗ trợ sạc tối đa: 10 W;Kháng nước, bụi: IP64;Mạng di động: Hỗ trợ 4G;SIM: 2 Nano SIM;Bluetooth: v5.0;Kích thước, khối lượng: Khối lượng 187g - Dày 7.84 mm - Dài 167.26 mm - Ngang 76.67 mm;Hệ điều hành: Android 14;Tốc độ CPU: 1.8 GHz;Chip đồ họa (GPU): Mali-G57;Danh bạ: Không giới hạn;Độ sáng tối đa: 560 nits' ELSE specs END,
  description = CASE WHEN description='realme Note 60 6GB/128GB phù hợp cho việc học trực tuyến, gọi video và đọc tin tức hằng ngày. Máy kết hợp vi xử lý Unisoc Tiger T612, RAM 6 GB và bộ nhớ trong 128 GB cho ứng dụng cùng tài liệu tải về.' THEN 'realme Note 60 6GB/128GB phù hợp cho việc học trực tuyến, gọi video và đọc tin tức hằng ngày. Máy kết hợp vi xử lý Unisoc Tiger T612, RAM 6 GB và bộ nhớ trong 128 GB cho ứng dụng cùng tài liệu tải về.

Khi đọc tài liệu, hãy thử tăng cỡ chữ và bật độ sáng tự động. Với cuộc gọi video kéo dài, chuyển sang Wi-Fi ổn định thường giúp hạn chế gián đoạn khi di chuyển giữa các vùng phủ sóng.' ELSE description END
WHERE id=457 AND sku='AK-457';

UPDATE products SET
  image = CASE WHEN image='/catalog/458-1.webp' AND gallery='/catalog/458-2.webp,/catalog/458-3.webp' THEN '/catalog/458-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/458-1.webp' AND gallery='/catalog/458-2.webp,/catalog/458-3.webp' THEN '/catalog/458-2.webp,/catalog/458-3.webp,/catalog/views/458-4.webp,/catalog/views/458-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Vi xử lý: MediaTek Helio G85 8 nhân;RAM: 4 GB;Bộ nhớ: 128 GB;Công nghệ màn hình: IPS LCD;Màn hình rộng: 6.74" - Tần số quét 90 Hz;Độ phân giải màn hình: HD+ (720 x 1600 Pixels);Camera sau: Chính 50 MP & Phụ 2 MP;Camera trước: 8 MP;Hỗ trợ sạc tối đa: 18 W;Mạng di động: Hỗ trợ 4G;SIM: 2 Nano SIM;Bluetooth: v5.3;Kích thước, khối lượng: Khối lượng 192g - Dày 08.09 mm - Dài 168 mm - Ngang 78 mm' THEN 'Vi xử lý: MediaTek Helio G85 8 nhân;RAM: 4 GB;Bộ nhớ: 128 GB;Công nghệ màn hình: IPS LCD;Màn hình rộng: 6.74" - Tần số quét 90 Hz;Độ phân giải màn hình: HD+ (720 x 1600 Pixels);Camera sau: Chính 50 MP & Phụ 2 MP;Camera trước: 8 MP;Hỗ trợ sạc tối đa: 18 W;Mạng di động: Hỗ trợ 4G;SIM: 2 Nano SIM;Bluetooth: v5.3;Kích thước, khối lượng: Khối lượng 192g - Dày 08.09 mm - Dài 168 mm - Ngang 78 mm;Hệ điều hành: Android 13;Tốc độ CPU: 2 nhân 2.0 GHz & 6 nhân 1.8 GHz;Chip đồ họa (GPU): Mali-G52 MC2;Danh bạ: Không giới hạn;Độ sáng tối đa: 600 nits;Mặt kính cảm ứng: Kính cường lực Corning Gorilla Glass' ELSE specs END,
  description = CASE WHEN description='Xiaomi Redmi 13C 4GB/128GB phù hợp cho việc học trực tuyến, gọi video và đọc tin tức hằng ngày. Máy kết hợp vi xử lý MediaTek Helio G85 8 nhân, RAM 4 GB và bộ nhớ trong 128 GB cho ứng dụng cùng tài liệu tải về.' THEN 'Xiaomi Redmi 13C 4GB/128GB phù hợp cho việc học trực tuyến, gọi video và đọc tin tức hằng ngày. Máy kết hợp vi xử lý MediaTek Helio G85 8 nhân, RAM 4 GB và bộ nhớ trong 128 GB cho ứng dụng cùng tài liệu tải về.

Khi đọc tài liệu, hãy thử tăng cỡ chữ và bật độ sáng tự động. Với cuộc gọi video kéo dài, chuyển sang Wi-Fi ổn định thường giúp hạn chế gián đoạn khi di chuyển giữa các vùng phủ sóng.' ELSE description END
WHERE id=458 AND sku='AK-458';

UPDATE products SET
  image = CASE WHEN image='/catalog/459-1.webp' AND gallery='/catalog/459-2.webp,/catalog/459-3.webp' THEN '/catalog/459-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/459-1.webp' AND gallery='/catalog/459-2.webp,/catalog/459-3.webp' THEN '/catalog/459-2.webp,/catalog/459-3.webp,/catalog/views/459-4.webp,/catalog/views/459-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='CPU: Intel Core 5 Raptor Lake - 120U;RAM: 16 GB;Ổ cứng: 512 GB SSD PCIe M.2 (2280) (Có thể tháo rời, lắp thanh khác tối đa 1 TB (2280));Card màn hình: Card tích hợp - Intel UHD Graphics;Kích thước màn hình: 14 inch;Độ phân giải: Full HD (1920 x 1080);Tấm nền: IPS;Số nhân: 10;Số luồng: 12;Loại RAM: DDR4 (1 khe 16 GB + 1 khe rời);Hỗ trợ RAM tối đa: 32 GB;Thông tin Pin: 3 cell, 41.04 Wh;Hệ điều hành: Windows 11 Home SL' THEN 'CPU: Intel Core 5 Raptor Lake - 120U;RAM: 16 GB;Ổ cứng: 512 GB SSD PCIe M.2 (2280) (Có thể tháo rời, lắp thanh khác tối đa 1 TB (2280));Card màn hình: Card tích hợp - Intel UHD Graphics;Kích thước màn hình: 14 inch;Độ phân giải: Full HD (1920 x 1080);Tấm nền: IPS;Số nhân: 10;Số luồng: 12;Loại RAM: DDR4 (1 khe 16 GB + 1 khe rời);Hỗ trợ RAM tối đa: 32 GB;Thông tin Pin: 3 cell, 41.04 Wh;Hệ điều hành: Windows 11 Home SL;Tốc độ CPU: 1.40 GHz (Lên đến 5.00 GHz khi tải nặng);Tốc độ Bus RAM: 3200 MHz;Độ phủ màu: 45% NTSC;Webcam: HD webcam;Đèn bàn phím: Không có đèn;Bảo mật: Công tắc khoá camera;Kích thước: Dài 323.7 mm - Rộng 215 mm - Dày 9.3 mm - Nặng 1.402 kg' ELSE specs END,
  description = CASE WHEN description='HP 240R G10-C3RU7AT dùng Intel Core 5 Raptor Lake - 120U và RAM 16 GB để xử lý bảng tính, họp trực tuyến và mở nhiều tài liệu cùng lúc. Màn hình 14 inch cho phép làm việc ngay cả khi không có màn hình rời.' THEN 'HP 240R G10-C3RU7AT dùng Intel Core 5 Raptor Lake - 120U và RAM 16 GB để xử lý bảng tính, họp trực tuyến và mở nhiều tài liệu cùng lúc. Màn hình 14 inch cho phép làm việc ngay cả khi không có màn hình rời.

RAM ảnh hưởng đến số tài liệu và thẻ trình duyệt có thể mở cùng lúc. Khi làm việc với bảng tính lớn, hãy thử đặt cửa sổ dữ liệu cạnh báo cáo và điều chỉnh tỷ lệ hiển thị để đọc rõ các cột.' ELSE description END
WHERE id=459 AND sku='AK-459';

UPDATE products SET
  image = CASE WHEN image='/catalog/460-1.webp' AND gallery='/catalog/460-2.webp,/catalog/460-3.webp' THEN '/catalog/460-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/460-1.webp' AND gallery='/catalog/460-2.webp,/catalog/460-3.webp' THEN '/catalog/460-2.webp,/catalog/460-3.webp,/catalog/views/460-4.webp,/catalog/views/460-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='CPU: AMD Ryzen 5 - 7530U;RAM: 16 GB;Ổ cứng: 512 GB SSD M.2 NVMe PCIe 4.0 (Có thể tháo ra, lắp thanh khác tối đa 1 TB);Card màn hình: Card tích hợp - AMD Radeon Graphics;Kích thước màn hình: 15.6 inch;Độ phân giải: Full HD (1920 x 1200);Tấm nền: WVA;Tần số: 120 Hz;Số nhân: 6;Số luồng: 12;Loại RAM: DDR4 (1 khe 16 GB + 1 khe rời);Hỗ trợ RAM tối đa: 16 GB;Thông tin Pin: 3-cell Li-ion, 41 Wh;Hệ điều hành: Windows 11 Home + Office Home 2024 + Microsoft 365 Basic 1 năm' THEN 'CPU: AMD Ryzen 5 - 7530U;RAM: 16 GB;Ổ cứng: 512 GB SSD M.2 NVMe PCIe 4.0 (Có thể tháo ra, lắp thanh khác tối đa 1 TB);Card màn hình: Card tích hợp - AMD Radeon Graphics;Kích thước màn hình: 15.6 inch;Độ phân giải: Full HD (1920 x 1200);Tấm nền: WVA;Tần số: 120 Hz;Số nhân: 6;Số luồng: 12;Loại RAM: DDR4 (1 khe 16 GB + 1 khe rời);Hỗ trợ RAM tối đa: 16 GB;Thông tin Pin: 3-cell Li-ion, 41 Wh;Hệ điều hành: Windows 11 Home + Office Home 2024 + Microsoft 365 Basic 1 năm;Tốc độ CPU: 2.00 GHz (Lên đến 4.50 GHz khi tải nặng);Hiệu năng xử lý AI (TOPS): 2,2;Tốc độ Bus RAM: 3200 MHz;Độ phủ màu: 45% NTSC;Khe đọc thẻ nhớ: SD;Webcam: HD webcam' ELSE specs END,
  description = CASE WHEN description='Dell 15 DC15255-DC5R5973W1-2Y dùng AMD Ryzen 5 - 7530U và RAM 16 GB để xử lý bảng tính, họp trực tuyến và mở nhiều tài liệu cùng lúc. Màn hình 15.6 inch cho phép làm việc ngay cả khi không có màn hình rời.' THEN 'Dell 15 DC15255-DC5R5973W1-2Y dùng AMD Ryzen 5 - 7530U và RAM 16 GB để xử lý bảng tính, họp trực tuyến và mở nhiều tài liệu cùng lúc. Màn hình 15.6 inch cho phép làm việc ngay cả khi không có màn hình rời.

RAM ảnh hưởng đến số tài liệu và thẻ trình duyệt có thể mở cùng lúc. Khi làm việc với bảng tính lớn, hãy thử đặt cửa sổ dữ liệu cạnh báo cáo và điều chỉnh tỷ lệ hiển thị để đọc rõ các cột.' ELSE description END
WHERE id=460 AND sku='AK-460';

UPDATE products SET
  image = CASE WHEN image='/catalog/461-1.webp' AND gallery='/catalog/461-2.webp,/catalog/461-3.webp' THEN '/catalog/461-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/461-1.webp' AND gallery='/catalog/461-2.webp,/catalog/461-3.webp' THEN '/catalog/461-2.webp,/catalog/461-3.webp,/catalog/views/461-4.webp,/catalog/views/461-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='CPU: AMD Ryzen 5 - 7520U;RAM: 16 GB;Ổ cứng: 512 GB SSD M.2 NVMe PCIe;Card màn hình: Card tích hợp - AMD Radeon 610M Graphics;Kích thước màn hình: 15.6 inch;Độ phân giải: Full HD (1920 x 1080);Số nhân: 4;Số luồng: 8;Loại RAM: LPDDR5 (Onboard);Hỗ trợ RAM tối đa: 16 GB;Thông tin Pin: 3-cell Li-ion, 41 Wh;Hệ điều hành: Windows 11 Home SL' THEN 'CPU: AMD Ryzen 5 - 7520U;RAM: 16 GB;Ổ cứng: 512 GB SSD M.2 NVMe PCIe;Card màn hình: Card tích hợp - AMD Radeon 610M Graphics;Kích thước màn hình: 15.6 inch;Độ phân giải: Full HD (1920 x 1080);Số nhân: 4;Số luồng: 8;Loại RAM: LPDDR5 (Onboard);Hỗ trợ RAM tối đa: 16 GB;Thông tin Pin: 3-cell Li-ion, 41 Wh;Hệ điều hành: Windows 11 Home SL;Tốc độ CPU: 2.80 GHz (Lên đến 4.30 GHz khi tải nặng);Tốc độ Bus RAM: 5500 MHz;Độ phủ màu: 45% NTSC;Webcam: HP True Vision 720p HD camera;Đèn bàn phím: Không có đèn;Công nghệ âm thanh: Dual speakers;Kích thước: Dài 359.8 mm - Rộng 236 mm - Dày 18.6 mm - Nặng 1.59 kg;Chất liệu: Vỏ nhựa' ELSE specs END,
  description = CASE WHEN description='HP 15 fc0023AU-D0BH1PA dùng AMD Ryzen 5 - 7520U và RAM 16 GB để xử lý bảng tính, họp trực tuyến và mở nhiều tài liệu cùng lúc. Màn hình 15.6 inch cho phép làm việc ngay cả khi không có màn hình rời.' THEN 'HP 15 fc0023AU-D0BH1PA dùng AMD Ryzen 5 - 7520U và RAM 16 GB để xử lý bảng tính, họp trực tuyến và mở nhiều tài liệu cùng lúc. Màn hình 15.6 inch cho phép làm việc ngay cả khi không có màn hình rời.

RAM ảnh hưởng đến số tài liệu và thẻ trình duyệt có thể mở cùng lúc. Khi làm việc với bảng tính lớn, hãy thử đặt cửa sổ dữ liệu cạnh báo cáo và điều chỉnh tỷ lệ hiển thị để đọc rõ các cột.' ELSE description END
WHERE id=461 AND sku='AK-461';

UPDATE products SET
  image = CASE WHEN image='/catalog/462-1.webp' AND gallery='/catalog/462-2.webp,/catalog/462-3.webp' THEN '/catalog/462-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/462-1.webp' AND gallery='/catalog/462-2.webp,/catalog/462-3.webp' THEN '/catalog/462-3.webp,/catalog/views/462-3.webp,/catalog/views/462-4.webp,/catalog/views/462-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='CPU: Intel Core 5 120U;RAM: 16 GB;Ổ cứng: 512 GB SSD PCIe M.2 (2280);Card màn hình: Intel Graphics;Kích thước màn hình: 15.6 inch;Độ phân giải: Full HD (1920 x 1080);Tấm nền: IPS;Số luồng: 12;Loại RAM: DDR4 (1 khe 8 GB + 1 khe 8 GB);Hỗ trợ RAM tối đa: 64 GB;Thông tin Pin: 3-cell, 46.8 Wh;Hệ điều hành: Windows 11 Home SL' THEN 'CPU: Intel Core 5 120U;RAM: 16 GB;Ổ cứng: 512 GB SSD PCIe M.2 (2280);Card màn hình: Intel Graphics;Kích thước màn hình: 15.6 inch;Độ phân giải: Full HD (1920 x 1080);Tấm nền: IPS;Số luồng: 12;Loại RAM: DDR4 (1 khe 8 GB + 1 khe 8 GB);Hỗ trợ RAM tối đa: 64 GB;Thông tin Pin: 3-cell, 46.8 Wh;Hệ điều hành: Windows 11 Home SL;Tốc độ CPU: 1.45 GHz;Tốc độ Bus RAM: 3200 MHz;Khe đọc thẻ nhớ: Micro SD;Webcam: HD webcam;Đèn bàn phím: Đơn sắc - Màu trắng;Công nghệ âm thanh: Hi-Res Audio;Chất liệu: Plastic (nhựa dẻo)' ELSE specs END,
  description = CASE WHEN description='MSI Modern 15 F1MG-1264VN dùng Intel Core 5 120U và RAM 16 GB để xử lý bảng tính, họp trực tuyến và mở nhiều tài liệu cùng lúc. Màn hình 15.6 inch cho phép làm việc ngay cả khi không có màn hình rời.' THEN 'MSI Modern 15 F1MG-1264VN dùng Intel Core 5 120U và RAM 16 GB để xử lý bảng tính, họp trực tuyến và mở nhiều tài liệu cùng lúc. Màn hình 15.6 inch cho phép làm việc ngay cả khi không có màn hình rời.

RAM ảnh hưởng đến số tài liệu và thẻ trình duyệt có thể mở cùng lúc. Khi làm việc với bảng tính lớn, hãy thử đặt cửa sổ dữ liệu cạnh báo cáo và điều chỉnh tỷ lệ hiển thị để đọc rõ các cột.' ELSE description END
WHERE id=462 AND sku='AK-462';

UPDATE products SET
  image = CASE WHEN image='/catalog/463-1.webp' AND gallery='/catalog/463-2.webp,/catalog/463-3.webp' THEN '/catalog/463-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/463-1.webp' AND gallery='/catalog/463-2.webp,/catalog/463-3.webp' THEN '/catalog/463-2.webp,/catalog/463-3.webp,/catalog/views/463-4.webp,/catalog/views/463-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='SSD: 512 GB;CPU: Intel Core Ultra 5 Panther Lake - 322;RAM: 16 GB;Card màn hình: Card tích hợp - Intel Graphics;Kích thước màn hình: 15.3 inch;Độ phân giải: WUXGA (1920 x 1200);Tấm nền: IPS;Tần số: 60 Hz;Số nhân: 6;Số luồng: 6;Loại RAM: DDR5 (1 khe RAM);Hỗ trợ RAM tối đa: 16 GB;Thông tin Pin: 3-cell Li-ion, 60 Wh;Hệ điều hành: Windows 11 Home SL' THEN 'SSD: 512 GB;CPU: Intel Core Ultra 5 Panther Lake - 322;RAM: 16 GB;Card màn hình: Card tích hợp - Intel Graphics;Kích thước màn hình: 15.3 inch;Độ phân giải: WUXGA (1920 x 1200);Tấm nền: IPS;Tần số: 60 Hz;Số nhân: 6;Số luồng: 6;Loại RAM: DDR5 (1 khe RAM);Hỗ trợ RAM tối đa: 16 GB;Thông tin Pin: 3-cell Li-ion, 60 Wh;Hệ điều hành: Windows 11 Home SL;Tốc độ CPU: 2.50 GHz (Lên đến 4.40 GHz khi tải nặng);Hiệu năng xử lý AI (TOPS): Lên đến 46 TOPS;Tốc độ Bus RAM: 5600 MHz;Độ phủ màu: 45% NTSC;Khe đọc thẻ nhớ: SD;Webcam: FHD Webcam, IR camera' ELSE specs END,
  description = CASE WHEN description='Lenovo IdeaPad Slim 3 15IPH11-83UR00A4VN dùng Intel Core Ultra 5 Panther Lake - 322 và RAM 16 GB để xử lý bảng tính, họp trực tuyến và mở nhiều tài liệu cùng lúc. Màn hình 15.3 inch cho phép làm việc ngay cả khi không có màn hình rời.' THEN 'Lenovo IdeaPad Slim 3 15IPH11-83UR00A4VN dùng Intel Core Ultra 5 Panther Lake - 322 và RAM 16 GB để xử lý bảng tính, họp trực tuyến và mở nhiều tài liệu cùng lúc. Màn hình 15.3 inch cho phép làm việc ngay cả khi không có màn hình rời.

RAM ảnh hưởng đến số tài liệu và thẻ trình duyệt có thể mở cùng lúc. Khi làm việc với bảng tính lớn, hãy thử đặt cửa sổ dữ liệu cạnh báo cáo và điều chỉnh tỷ lệ hiển thị để đọc rõ các cột.' ELSE description END
WHERE id=463 AND sku='AK-463';

UPDATE products SET
  image = CASE WHEN image='/catalog/464-1.webp' AND gallery='/catalog/464-2.webp,/catalog/464-3.webp' THEN '/catalog/464-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/464-1.webp' AND gallery='/catalog/464-2.webp,/catalog/464-3.webp' THEN '/catalog/464-2.webp,/catalog/464-3.webp,/catalog/views/464-4.webp,/catalog/views/464-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='CPU: Intel Core Ultra 7 Arrow Lake - 255H;RAM: 32 GB;Ổ cứng: 512 GB SSD M.2 NVMe PCIe 4.0;Card màn hình: Card tích hợp - Intel Arc Graphics;Kích thước màn hình: 14 inch;Độ phân giải: 3K (2880 x 1800) OLED;Tấm nền: OLED;Tần số: 120 Hz;Số nhân: 16;Số luồng: 16;Loại RAM: LPDDR5X (Onboard);Hỗ trợ RAM tối đa: 32 GB;Thông tin Pin: 4-cell Li-ion, 75 Wh;Hệ điều hành: Windows 11 Home' THEN 'CPU: Intel Core Ultra 7 Arrow Lake - 255H;RAM: 32 GB;Ổ cứng: 512 GB SSD M.2 NVMe PCIe 4.0;Card màn hình: Card tích hợp - Intel Arc Graphics;Kích thước màn hình: 14 inch;Độ phân giải: 3K (2880 x 1800) OLED;Tấm nền: OLED;Tần số: 120 Hz;Số nhân: 16;Số luồng: 16;Loại RAM: LPDDR5X (Onboard);Hỗ trợ RAM tối đa: 32 GB;Thông tin Pin: 4-cell Li-ion, 75 Wh;Hệ điều hành: Windows 11 Home;Tốc độ CPU: 2.00 GHz (Lên đến 5.10 GHz khi tải nặng);NPU: Intel AI Boost;Hiệu năng xử lý AI (TOPS): Lên đến 13 TOPS;Tốc độ Bus RAM: 7467 MHz;Độ phủ màu: 100% DCI-P3;Webcam: FHD Webcam, IR camera' ELSE specs END,
  description = CASE WHEN description='ASUS Zenbook 14 UX3405CA-ST629W dùng Intel Core Ultra 7 Arrow Lake - 255H và RAM 32 GB để xử lý bảng tính, họp trực tuyến và mở nhiều tài liệu cùng lúc. Màn hình 14 inch cho phép làm việc ngay cả khi không có màn hình rời.' THEN 'ASUS Zenbook 14 UX3405CA-ST629W dùng Intel Core Ultra 7 Arrow Lake - 255H và RAM 32 GB để xử lý bảng tính, họp trực tuyến và mở nhiều tài liệu cùng lúc. Màn hình 14 inch cho phép làm việc ngay cả khi không có màn hình rời.

RAM ảnh hưởng đến số tài liệu và thẻ trình duyệt có thể mở cùng lúc. Khi làm việc với bảng tính lớn, hãy thử đặt cửa sổ dữ liệu cạnh báo cáo và điều chỉnh tỷ lệ hiển thị để đọc rõ các cột.' ELSE description END
WHERE id=464 AND sku='AK-464';

UPDATE products SET
  image = CASE WHEN image='/catalog/465-1.webp' AND gallery='/catalog/465-2.webp,/catalog/465-3.webp' THEN '/catalog/465-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/465-1.webp' AND gallery='/catalog/465-2.webp,/catalog/465-3.webp' THEN '/catalog/465-2.webp,/catalog/465-3.webp,/catalog/views/465-4.webp,/catalog/views/465-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='SSD: 512 GB;CPU: AMD Ryzen 7 - 170;RAM: 16 GB;Card màn hình: Card rời - NVIDIA GeForce RTX 3050, 4 GB;Kích thước màn hình: 15.6 inch;Độ phân giải: Full HD (1920 x 1080);Tấm nền: IPS;Tần số: 144 Hz;Số nhân: 8;Số luồng: 16;Loại RAM: DDR5 (1 khe 16 GB + 1 khe rời);Hỗ trợ RAM tối đa: 64 GB;Thông tin Pin: 3-cell Li-ion, 48 Wh;Hệ điều hành: Windows 11 Home' THEN 'SSD: 512 GB;CPU: AMD Ryzen 7 - 170;RAM: 16 GB;Card màn hình: Card rời - NVIDIA GeForce RTX 3050, 4 GB;Kích thước màn hình: 15.6 inch;Độ phân giải: Full HD (1920 x 1080);Tấm nền: IPS;Tần số: 144 Hz;Số nhân: 8;Số luồng: 16;Loại RAM: DDR5 (1 khe 16 GB + 1 khe rời);Hỗ trợ RAM tối đa: 64 GB;Thông tin Pin: 3-cell Li-ion, 48 Wh;Hệ điều hành: Windows 11 Home;Tốc độ CPU: 3.20 GHz (Lên đến 4.75 GHz khi tải nặng);Hiệu năng xử lý AI (TOPS): Lên đến 110 TOPS;Số nhân GPU: 2048 CUDA Cores;Công suất đồ hoạ - TGP: 60 W - 75 W;Tốc độ Bus RAM: 4800 MHz;Webcam: HD webcam' ELSE specs END,
  description = CASE WHEN description='ASUS TUF Gaming A15 FA506NCQ-HN005W kết hợp AMD Ryzen 7 - 170 và RAM 16 GB cho nhu cầu chơi game lẫn biên tập video. Cấu hình đồ họa của phiên bản này là Card rời - NVIDIA GeForce RTX 3050, 4 GB, đảm nhận việc kết xuất hình ảnh trong game.' THEN 'ASUS TUF Gaming A15 FA506NCQ-HN005W kết hợp AMD Ryzen 7 - 170 và RAM 16 GB cho nhu cầu chơi game lẫn biên tập video. Cấu hình đồ họa của phiên bản này là Card rời - NVIDIA GeForce RTX 3050, 4 GB, đảm nhận việc kết xuất hình ảnh trong game.

Với game thi đấu, ưu tiên tốc độ khung hình và độ trễ. Với game thế giới mở, hãy thử tăng chất lượng kết cấu từng mức và theo dõi mức sử dụng bộ nhớ đồ họa trước khi bật thêm hiệu ứng.' ELSE description END
WHERE id=465 AND sku='AK-465';

UPDATE products SET
  image = CASE WHEN image='/catalog/466-1.webp' AND gallery='/catalog/466-2.webp,/catalog/466-3.webp' THEN '/catalog/466-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/466-1.webp' AND gallery='/catalog/466-2.webp,/catalog/466-3.webp' THEN '/catalog/466-2.webp,/catalog/466-3.webp,/catalog/views/466-4.webp,/catalog/views/466-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='CPU: Intel Core i5 Raptor Lake - 13420H;RAM: 16 GB;Ổ cứng: 512 GB SSD NVMe PCIe (Có thể tháo ra, lắp thanh khác tối đa 2 TB);Card màn hình: Card rời - NVIDIA GeForce RTX 3050, 6 GB;Kích thước màn hình: 15.6 inch;Độ phân giải: Full HD (1920 x 1080);Tấm nền: IPS;Tần số: 144 Hz;Số nhân: 8;Số luồng: 12;Loại RAM: DDR4 (1 khe 16 GB + 1 khe rời);Hỗ trợ RAM tối đa: 32 GB;Thông tin Pin: 3-cell Li-ion, 52.5 Wh;Hệ điều hành: Windows 11 Home SL' THEN 'CPU: Intel Core i5 Raptor Lake - 13420H;RAM: 16 GB;Ổ cứng: 512 GB SSD NVMe PCIe (Có thể tháo ra, lắp thanh khác tối đa 2 TB);Card màn hình: Card rời - NVIDIA GeForce RTX 3050, 6 GB;Kích thước màn hình: 15.6 inch;Độ phân giải: Full HD (1920 x 1080);Tấm nền: IPS;Tần số: 144 Hz;Số nhân: 8;Số luồng: 12;Loại RAM: DDR4 (1 khe 16 GB + 1 khe rời);Hỗ trợ RAM tối đa: 32 GB;Thông tin Pin: 3-cell Li-ion, 52.5 Wh;Hệ điều hành: Windows 11 Home SL;Tốc độ CPU: 2.10 GHz (Lên đến 4.60 GHz khi tải nặng);Số nhân GPU: 2304 CUDA Cores;Công suất đồ hoạ - TGP: 70 W;Tốc độ Bus RAM: 3200 MHz;Độ phủ màu: 62.5% sRGB;Webcam: HD webcam' ELSE specs END,
  description = CASE WHEN description='HP Gaming VICTUS 15 fa2731TX-B85LNPA kết hợp Intel Core i5 Raptor Lake - 13420H và RAM 16 GB cho nhu cầu chơi game lẫn biên tập video. Cấu hình đồ họa của phiên bản này là Card rời - NVIDIA GeForce RTX 3050, 6 GB, đảm nhận việc kết xuất hình ảnh trong game.' THEN 'HP Gaming VICTUS 15 fa2731TX-B85LNPA kết hợp Intel Core i5 Raptor Lake - 13420H và RAM 16 GB cho nhu cầu chơi game lẫn biên tập video. Cấu hình đồ họa của phiên bản này là Card rời - NVIDIA GeForce RTX 3050, 6 GB, đảm nhận việc kết xuất hình ảnh trong game.

Với game thi đấu, ưu tiên tốc độ khung hình và độ trễ. Với game thế giới mở, hãy thử tăng chất lượng kết cấu từng mức và theo dõi mức sử dụng bộ nhớ đồ họa trước khi bật thêm hiệu ứng.' ELSE description END
WHERE id=466 AND sku='AK-466';

UPDATE products SET
  image = CASE WHEN image='/catalog/467-1.webp' AND gallery='/catalog/467-2.webp,/catalog/467-3.webp' THEN '/catalog/467-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/467-1.webp' AND gallery='/catalog/467-2.webp,/catalog/467-3.webp' THEN '/catalog/467-2.webp,/catalog/467-3.webp,/catalog/views/467-4.webp,/catalog/views/467-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='CPU: Intel Core i7 Raptor Lake - 13620H;RAM: 16 GB;Ổ cứng: 512 GB SSD M.2 NVMe PCIe 4.0;Card màn hình: Card rời - NVIDIA GeForce RTX 4050, 6 GB;Kích thước màn hình: 15.6 inch;Độ phân giải: Full HD (1920 x 1080);Tấm nền: IPS;Tần số: 144 Hz;Số nhân: 10;Số luồng: 16;Loại RAM: DDR4 (1 khe 8 GB + 1 khe 8 GB);Hỗ trợ RAM tối đa: 64 GB;Thông tin Pin: 3 cell, 53.5 Wh;Hệ điều hành: Windows 11 Home SL' THEN 'CPU: Intel Core i7 Raptor Lake - 13620H;RAM: 16 GB;Ổ cứng: 512 GB SSD M.2 NVMe PCIe 4.0;Card màn hình: Card rời - NVIDIA GeForce RTX 4050, 6 GB;Kích thước màn hình: 15.6 inch;Độ phân giải: Full HD (1920 x 1080);Tấm nền: IPS;Tần số: 144 Hz;Số nhân: 10;Số luồng: 16;Loại RAM: DDR4 (1 khe 8 GB + 1 khe 8 GB);Hỗ trợ RAM tối đa: 64 GB;Thông tin Pin: 3 cell, 53.5 Wh;Hệ điều hành: Windows 11 Home SL;Tốc độ CPU: 1.8 GHz;Hiệu năng xử lý AI (TOPS): Lên đến 194 TOPS;Số nhân GPU: 2560 CUDA Cores;Công suất đồ hoạ - TGP: 45 W;Tốc độ Bus RAM: 3200 MHz;Công nghệ màn hình: 250 nits' ELSE specs END,
  description = CASE WHEN description='MSI Cyborg 15 Black Edition A13VEO-2608VN kết hợp Intel Core i7 Raptor Lake - 13620H và RAM 16 GB cho nhu cầu chơi game lẫn biên tập video. Cấu hình đồ họa của phiên bản này là Card rời - NVIDIA GeForce RTX 4050, 6 GB, đảm nhận việc kết xuất hình ảnh trong game.' THEN 'MSI Cyborg 15 Black Edition A13VEO-2608VN kết hợp Intel Core i7 Raptor Lake - 13620H và RAM 16 GB cho nhu cầu chơi game lẫn biên tập video. Cấu hình đồ họa của phiên bản này là Card rời - NVIDIA GeForce RTX 4050, 6 GB, đảm nhận việc kết xuất hình ảnh trong game.

Với game thi đấu, ưu tiên tốc độ khung hình và độ trễ. Với game thế giới mở, hãy thử tăng chất lượng kết cấu từng mức và theo dõi mức sử dụng bộ nhớ đồ họa trước khi bật thêm hiệu ứng.' ELSE description END
WHERE id=467 AND sku='AK-467';

UPDATE products SET
  image = CASE WHEN image='/catalog/468-1.webp' AND gallery='/catalog/468-2.webp,/catalog/468-3.webp' THEN '/catalog/468-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/468-1.webp' AND gallery='/catalog/468-2.webp,/catalog/468-3.webp' THEN '/catalog/468-2.webp,/catalog/468-3.webp,/catalog/views/468-4.webp,/catalog/views/468-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='CPU: Intel Core i5 Raptor Lake - 13450HX;RAM: 16 GB;Ổ cứng: 512 GB SSD NVMe PCIe 4.0 (Có thể tháo ra, lắp thanh khác tối đa 1 TB);Card màn hình: Card rời - NVIDIA GeForce RTX 3050, 6 GB;Kích thước màn hình: 15.6 inch;Độ phân giải: Full HD (1920 x 1080);Tần số: 144 Hz;Số nhân: 10;Số luồng: 16;Loại RAM: DDR5 (1 khe 16 GB + 1 khe rời);Hỗ trợ RAM tối đa: 32 GB;Thông tin Pin: 60 Wh;Hệ điều hành: Windows 11 Home SL' THEN 'CPU: Intel Core i5 Raptor Lake - 13450HX;RAM: 16 GB;Ổ cứng: 512 GB SSD NVMe PCIe 4.0 (Có thể tháo ra, lắp thanh khác tối đa 1 TB);Card màn hình: Card rời - NVIDIA GeForce RTX 3050, 6 GB;Kích thước màn hình: 15.6 inch;Độ phân giải: Full HD (1920 x 1080);Tần số: 144 Hz;Số nhân: 10;Số luồng: 16;Loại RAM: DDR5 (1 khe 16 GB + 1 khe rời);Hỗ trợ RAM tối đa: 32 GB;Thông tin Pin: 60 Wh;Hệ điều hành: Windows 11 Home SL;Tốc độ CPU: 2.40 GHz (Lên đến 4.60 GHz khi tải nặng);Hiệu năng xử lý AI (TOPS): Lên đến 142 TOPS;Số nhân GPU: 2040 CUDA Cores;Công suất đồ hoạ - TGP: 95 W;Tốc độ Bus RAM: 4800 MHz;Độ phủ màu: 100% sRGB;Webcam: HD webcam' ELSE specs END,
  description = CASE WHEN description='Lenovo Gaming LOQ 15IRX9-83DV003CVN kết hợp Intel Core i5 Raptor Lake - 13450HX và RAM 16 GB cho nhu cầu chơi game lẫn biên tập video. Cấu hình đồ họa của phiên bản này là Card rời - NVIDIA GeForce RTX 3050, 6 GB, đảm nhận việc kết xuất hình ảnh trong game.' THEN 'Lenovo Gaming LOQ 15IRX9-83DV003CVN kết hợp Intel Core i5 Raptor Lake - 13450HX và RAM 16 GB cho nhu cầu chơi game lẫn biên tập video. Cấu hình đồ họa của phiên bản này là Card rời - NVIDIA GeForce RTX 3050, 6 GB, đảm nhận việc kết xuất hình ảnh trong game.

Với game thi đấu, ưu tiên tốc độ khung hình và độ trễ. Với game thế giới mở, hãy thử tăng chất lượng kết cấu từng mức và theo dõi mức sử dụng bộ nhớ đồ họa trước khi bật thêm hiệu ứng.' ELSE description END
WHERE id=468 AND sku='AK-468';

UPDATE products SET
  image = CASE WHEN image='/catalog/469-1.webp' AND gallery='/catalog/469-2.webp,/catalog/469-3.webp' THEN '/catalog/469-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/469-1.webp' AND gallery='/catalog/469-2.webp,/catalog/469-3.webp' THEN '/catalog/469-2.webp,/catalog/469-3.webp,/catalog/views/469-4.webp,/catalog/views/469-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='CPU: Intel Core i7 Raptor Lake - 13620H;RAM: 16 GB;Ổ cứng: 512 GB SSD NVMe PCIe (Có thể tháo ra, lắp thanh khác tối đa 4 TB);Card màn hình: Card rời - NVIDIA GeForce RTX 4050, 6 GB;Kích thước màn hình: 16 inch;Độ phân giải: WUXGA (1920 x 1200);Tấm nền: IPS;Tần số: 165 Hz;Số nhân: 10;Số luồng: 16;Loại RAM: DDR5 (1 khe 16 GB + 1 khe rời);Hỗ trợ RAM tối đa: 64 GB;Thông tin Pin: 76 Wh;Hệ điều hành: Windows 11 Home SL' THEN 'CPU: Intel Core i7 Raptor Lake - 13620H;RAM: 16 GB;Ổ cứng: 512 GB SSD NVMe PCIe (Có thể tháo ra, lắp thanh khác tối đa 4 TB);Card màn hình: Card rời - NVIDIA GeForce RTX 4050, 6 GB;Kích thước màn hình: 16 inch;Độ phân giải: WUXGA (1920 x 1200);Tấm nền: IPS;Tần số: 165 Hz;Số nhân: 10;Số luồng: 16;Loại RAM: DDR5 (1 khe 16 GB + 1 khe rời);Hỗ trợ RAM tối đa: 64 GB;Thông tin Pin: 76 Wh;Hệ điều hành: Windows 11 Home SL;Tốc độ CPU: 2.40 GHz (Lên đến 4.90 GHz khi tải nặng);Hiệu năng xử lý AI (TOPS): Lên đến 194 TOPS;Số nhân GPU: 2560 CUDA Cores;Công suất đồ hoạ - TGP: 75 W;Tốc độ Bus RAM: 5200 MHz;Độ phủ màu: 45% NTSC' ELSE specs END,
  description = CASE WHEN description='GIGABYTE Gaming A16 GA6H-GAMING-A16-CMHI2VN893SH kết hợp Intel Core i7 Raptor Lake - 13620H và RAM 16 GB cho nhu cầu chơi game lẫn biên tập video. Cấu hình đồ họa của phiên bản này là Card rời - NVIDIA GeForce RTX 4050, 6 GB, đảm nhận việc kết xuất hình ảnh trong game.' THEN 'GIGABYTE Gaming A16 GA6H-GAMING-A16-CMHI2VN893SH kết hợp Intel Core i7 Raptor Lake - 13620H và RAM 16 GB cho nhu cầu chơi game lẫn biên tập video. Cấu hình đồ họa của phiên bản này là Card rời - NVIDIA GeForce RTX 4050, 6 GB, đảm nhận việc kết xuất hình ảnh trong game.

Với game thi đấu, ưu tiên tốc độ khung hình và độ trễ. Với game thế giới mở, hãy thử tăng chất lượng kết cấu từng mức và theo dõi mức sử dụng bộ nhớ đồ họa trước khi bật thêm hiệu ứng.' ELSE description END
WHERE id=469 AND sku='AK-469';

UPDATE products SET
  image = CASE WHEN image='/catalog/470-1.webp' AND gallery='/catalog/470-2.webp,/catalog/470-3.webp' THEN '/catalog/470-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/470-1.webp' AND gallery='/catalog/470-2.webp,/catalog/470-3.webp' THEN '/catalog/470-2.webp,/catalog/470-3.webp,/catalog/views/470-4.webp,/catalog/views/470-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='CPU: Intel Core i7 Raptor Lake - 14650HX;RAM: 16 GB;Ổ cứng: 512 GB SSD PCIe M.2 (2280) (Có thể tháo rời, lắp thanh khác tối đa 4 TB (2280));Card màn hình: Card rời - NVIDIA GeForce RTX 5060, 8 GB;Kích thước màn hình: 15.6 inch;Độ phân giải: QHD (2560 x 1440);Tấm nền: IPS;Tần số: 165 Hz;Số nhân: 16;Số luồng: 24;Loại RAM: DDR5 (1 khe 8 GB + 1 khe 8 GB);Hỗ trợ RAM tối đa: 96 GB;Thông tin Pin: 4-cell Li-Po, 75 Wh;Hệ điều hành: Windows 11 Home SL' THEN 'CPU: Intel Core i7 Raptor Lake - 14650HX;RAM: 16 GB;Ổ cứng: 512 GB SSD PCIe M.2 (2280) (Có thể tháo rời, lắp thanh khác tối đa 4 TB (2280));Card màn hình: Card rời - NVIDIA GeForce RTX 5060, 8 GB;Kích thước màn hình: 15.6 inch;Độ phân giải: QHD (2560 x 1440);Tấm nền: IPS;Tần số: 165 Hz;Số nhân: 16;Số luồng: 24;Loại RAM: DDR5 (1 khe 8 GB + 1 khe 8 GB);Hỗ trợ RAM tối đa: 96 GB;Thông tin Pin: 4-cell Li-Po, 75 Wh;Hệ điều hành: Windows 11 Home SL;Tốc độ CPU: 2.20 GHz (Lên đến 5.20 GHz khi tải nặng);Tốc độ Bus RAM: 5600 MHz;Độ phủ màu: 100% DCI-P3;Webcam: HD webcam;Đèn bàn phím: Đèn chuyển màu RGB - 4 vùng;Công nghệ âm thanh: Nahimic 3' ELSE specs END,
  description = CASE WHEN description='MSI Gaming Katana 15 HX B14WFK-025VN kết hợp Intel Core i7 Raptor Lake - 14650HX và RAM 16 GB cho nhu cầu chơi game lẫn biên tập video. Cấu hình đồ họa của phiên bản này là Card rời - NVIDIA GeForce RTX 5060, 8 GB, đảm nhận việc kết xuất hình ảnh trong game.' THEN 'MSI Gaming Katana 15 HX B14WFK-025VN kết hợp Intel Core i7 Raptor Lake - 14650HX và RAM 16 GB cho nhu cầu chơi game lẫn biên tập video. Cấu hình đồ họa của phiên bản này là Card rời - NVIDIA GeForce RTX 5060, 8 GB, đảm nhận việc kết xuất hình ảnh trong game.

Với game thi đấu, ưu tiên tốc độ khung hình và độ trễ. Với game thế giới mở, hãy thử tăng chất lượng kết cấu từng mức và theo dõi mức sử dụng bộ nhớ đồ họa trước khi bật thêm hiệu ứng.' ELSE description END
WHERE id=470 AND sku='AK-470';

UPDATE products SET
  image = CASE WHEN image='/catalog/471-1.webp' AND gallery='/catalog/471-2.webp' THEN '/catalog/471-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/471-1.webp' AND gallery='/catalog/471-2.webp' THEN '/catalog/views/471-2.webp,/catalog/views/471-3.webp,/catalog/views/471-4.webp,/catalog/views/471-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Kích thước màn hình: 24 inch;Tấm nền: IPS;Độ phân giải: Full HD (1920 x 1080);Tần số: 75 Hz;Thời gian phản hồi: 5 ms;Độ sáng: 300 cd/m²;Mục đích: Đồ họa;Tỷ lệ: 16:9' THEN 'Kích thước màn hình: 24 inch;Tấm nền: IPS;Độ phân giải: Full HD (1920 x 1080);Tần số: 75 Hz;Thời gian phản hồi: 5 ms;Độ sáng: 300 cd/m²;Mục đích: Đồ họa;Tỷ lệ: 16:9;Loại màn hình: Phẳng;Đèn nền: LED;Kích thước hiển thị: 23.8 inch;Góc nhìn: 178°' ELSE specs END,
  description = CASE WHEN description='ASUS ProArt PA247CV trang bị tấm nền IPS kích thước 24 inch, độ phân giải Full HD (1920 x 1080). Khi xử lý ảnh hoặc dàn trang, bạn có thể đặt thanh công cụ cạnh vùng xem trước để theo dõi thay đổi ngay lúc chỉnh sửa.' THEN 'ASUS ProArt PA247CV trang bị tấm nền IPS kích thước 24 inch, độ phân giải Full HD (1920 x 1080). Khi xử lý ảnh hoặc dàn trang, bạn có thể đặt thanh công cụ cạnh vùng xem trước để theo dõi thay đổi ngay lúc chỉnh sửa.

Độ phân giải quyết định lượng chi tiết có thể hiển thị. Khi chỉnh ảnh, nên đặt màn hình ở nơi ít ánh sáng phản chiếu và chọn cấu hình màu phù hợp với nơi xuất bản, chẳng hạn sRGB cho nội dung web.' ELSE description END
WHERE id=471 AND sku='AK-471';

UPDATE products SET
  image = CASE WHEN image='/catalog/472-1.webp' AND gallery='/catalog/472-2.webp,/catalog/472-3.webp' THEN '/catalog/472-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/472-1.webp' AND gallery='/catalog/472-2.webp,/catalog/472-3.webp' THEN '/catalog/472-2.webp,/catalog/472-3.webp,/catalog/views/472-4.webp,/catalog/views/472-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Kích thước màn hình: 24 inch;Tấm nền: IPS;Độ phân giải: 1920 × 1200;Tần số: 144 Hz;Thời gian phản hồi: 5 ms;Độ sáng: 350 cd/m²;Mục đích: Đồ họa;Tỷ lệ: 16:10' THEN 'Kích thước màn hình: 24 inch;Tấm nền: IPS;Độ phân giải: 1920 × 1200;Tần số: 144 Hz;Thời gian phản hồi: 5 ms;Độ sáng: 350 cd/m²;Mục đích: Đồ họa;Tỷ lệ: 16:10;Loại màn hình: Phẳng;Đèn nền: LED' ELSE specs END,
  description = CASE WHEN description='ASUS ProArt PA249CGV trang bị tấm nền IPS kích thước 24 inch, độ phân giải 1920 × 1200. Khi xử lý ảnh hoặc dàn trang, bạn có thể đặt thanh công cụ cạnh vùng xem trước để theo dõi thay đổi ngay lúc chỉnh sửa.' THEN 'ASUS ProArt PA249CGV trang bị tấm nền IPS kích thước 24 inch, độ phân giải 1920 × 1200. Khi xử lý ảnh hoặc dàn trang, bạn có thể đặt thanh công cụ cạnh vùng xem trước để theo dõi thay đổi ngay lúc chỉnh sửa.

Độ phân giải quyết định lượng chi tiết có thể hiển thị. Khi chỉnh ảnh, nên đặt màn hình ở nơi ít ánh sáng phản chiếu và chọn cấu hình màu phù hợp với nơi xuất bản, chẳng hạn sRGB cho nội dung web.' ELSE description END
WHERE id=472 AND sku='AK-472';

UPDATE products SET
  image = CASE WHEN image='/catalog/473-1.webp' AND gallery='/catalog/473-2.webp,/catalog/473-3.webp' THEN '/catalog/473-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/473-1.webp' AND gallery='/catalog/473-2.webp,/catalog/473-3.webp' THEN '/catalog/473-2.webp,/catalog/473-3.webp,/catalog/views/473-4.webp,/catalog/views/473-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Kích thước màn hình: 27 inch;Tấm nền: QD-OLED;Độ phân giải: 4K/UHD (3840 x 2160);Tần số: 120 Hz;Thời gian phản hồi: 0.1 ms;Độ sáng: SDR: 250,HDR: 1000 cd/m²;Mục đích: Đồ họa;Tỷ lệ: 16:9' THEN 'Kích thước màn hình: 27 inch;Tấm nền: QD-OLED;Độ phân giải: 4K/UHD (3840 x 2160);Tần số: 120 Hz;Thời gian phản hồi: 0.1 ms;Độ sáng: SDR: 250,HDR: 1000 cd/m²;Mục đích: Đồ họa;Tỷ lệ: 16:9;Loại màn hình: Phẳng;Đèn nền: Tự phát sáng' ELSE specs END,
  description = CASE WHEN description='ASUS ProArt PA279CDV trang bị tấm nền QD-OLED kích thước 27 inch, độ phân giải 4K/UHD (3840 x 2160). Khi xử lý ảnh hoặc dàn trang, bạn có thể đặt thanh công cụ cạnh vùng xem trước để theo dõi thay đổi ngay lúc chỉnh sửa.' THEN 'ASUS ProArt PA279CDV trang bị tấm nền QD-OLED kích thước 27 inch, độ phân giải 4K/UHD (3840 x 2160). Khi xử lý ảnh hoặc dàn trang, bạn có thể đặt thanh công cụ cạnh vùng xem trước để theo dõi thay đổi ngay lúc chỉnh sửa.

Độ phân giải quyết định lượng chi tiết có thể hiển thị. Khi chỉnh ảnh, nên đặt màn hình ở nơi ít ánh sáng phản chiếu và chọn cấu hình màu phù hợp với nơi xuất bản, chẳng hạn sRGB cho nội dung web.' ELSE description END
WHERE id=473 AND sku='AK-473';

UPDATE products SET
  image = CASE WHEN image='/catalog/474-1.webp' AND gallery='/catalog/474-2.webp,/catalog/474-3.webp' THEN '/catalog/474-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/474-1.webp' AND gallery='/catalog/474-2.webp,/catalog/474-3.webp' THEN '/catalog/474-3.webp,/catalog/views/474-3.webp,/catalog/views/474-4.webp,/catalog/views/474-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Kích thước màn hình: 27 inch;Tấm nền: IPS;Độ phân giải: 4K/UHD (3840 x 2160);Tần số: 120 Hz;Thời gian phản hồi: 5 ms;Độ sáng: 350 cd/m²;Mục đích: Đồ họa;Tỷ lệ: 16:9' THEN 'Kích thước màn hình: 27 inch;Tấm nền: IPS;Độ phân giải: 4K/UHD (3840 x 2160);Tần số: 120 Hz;Thời gian phản hồi: 5 ms;Độ sáng: 350 cd/m²;Mục đích: Đồ họa;Tỷ lệ: 16:9;Loại màn hình: Phẳng;Đèn nền: LED' ELSE specs END,
  description = CASE WHEN description='ViewSonic ColorPro VP2766-4K trang bị tấm nền IPS kích thước 27 inch, độ phân giải 4K/UHD (3840 x 2160). Khi xử lý ảnh hoặc dàn trang, bạn có thể đặt thanh công cụ cạnh vùng xem trước để theo dõi thay đổi ngay lúc chỉnh sửa.' THEN 'ViewSonic ColorPro VP2766-4K trang bị tấm nền IPS kích thước 27 inch, độ phân giải 4K/UHD (3840 x 2160). Khi xử lý ảnh hoặc dàn trang, bạn có thể đặt thanh công cụ cạnh vùng xem trước để theo dõi thay đổi ngay lúc chỉnh sửa.

Độ phân giải quyết định lượng chi tiết có thể hiển thị. Khi chỉnh ảnh, nên đặt màn hình ở nơi ít ánh sáng phản chiếu và chọn cấu hình màu phù hợp với nơi xuất bản, chẳng hạn sRGB cho nội dung web.' ELSE description END
WHERE id=474 AND sku='AK-474';

UPDATE products SET
  image = CASE WHEN image='/catalog/475-1.webp' AND gallery='/catalog/475-2.webp,/catalog/475-3.webp' THEN '/catalog/475-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/475-1.webp' AND gallery='/catalog/475-2.webp,/catalog/475-3.webp' THEN '/catalog/475-2.webp,/catalog/views/475-3.webp,/catalog/views/475-4.webp,/catalog/views/475-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Kích thước màn hình: 27 inch;Tấm nền: IPS;Độ phân giải: 4K/UHD (3840 x 2160);Tần số: 60 Hz;Thời gian phản hồi: GTG 5 ms;Độ sáng: 320 cd/m²;Mục đích: Đồ họa;Tỷ lệ: 16:9' THEN 'Kích thước màn hình: 27 inch;Tấm nền: IPS;Độ phân giải: 4K/UHD (3840 x 2160);Tần số: 60 Hz;Thời gian phản hồi: GTG 5 ms;Độ sáng: 320 cd/m²;Mục đích: Đồ họa;Tỷ lệ: 16:9;Loại màn hình: Phẳng;Đèn nền: LED' ELSE specs END,
  description = CASE WHEN description='LG 27UP850K-W trang bị tấm nền IPS kích thước 27 inch, độ phân giải 4K/UHD (3840 x 2160). Khi xử lý ảnh hoặc dàn trang, bạn có thể đặt thanh công cụ cạnh vùng xem trước để theo dõi thay đổi ngay lúc chỉnh sửa.' THEN 'LG 27UP850K-W trang bị tấm nền IPS kích thước 27 inch, độ phân giải 4K/UHD (3840 x 2160). Khi xử lý ảnh hoặc dàn trang, bạn có thể đặt thanh công cụ cạnh vùng xem trước để theo dõi thay đổi ngay lúc chỉnh sửa.

Độ phân giải quyết định lượng chi tiết có thể hiển thị. Khi chỉnh ảnh, nên đặt màn hình ở nơi ít ánh sáng phản chiếu và chọn cấu hình màu phù hợp với nơi xuất bản, chẳng hạn sRGB cho nội dung web.' ELSE description END
WHERE id=475 AND sku='AK-475';

UPDATE products SET
  image = CASE WHEN image='/catalog/476-1.webp' AND gallery='/catalog/476-2.webp,/catalog/476-3.webp' THEN '/catalog/476-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/476-1.webp' AND gallery='/catalog/476-2.webp,/catalog/476-3.webp' THEN '/catalog/476-2.webp,/catalog/476-3.webp,/catalog/views/476-4.webp,/catalog/views/476-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Kích thước màn hình: 32 inch;Tấm nền: IPS;Độ phân giải: 4K/UHD (3840 x 2160);Tần số: 120 Hz;Thời gian phản hồi: 5 ms;Độ sáng: 600 cd/m²;Mục đích: Đồ họa;Tỷ lệ: 16:9' THEN 'Kích thước màn hình: 32 inch;Tấm nền: IPS;Độ phân giải: 4K/UHD (3840 x 2160);Tần số: 120 Hz;Thời gian phản hồi: 5 ms;Độ sáng: 600 cd/m²;Mục đích: Đồ họa;Tỷ lệ: 16:9;Loại màn hình: Phẳng;Đèn nền: LED' ELSE specs END,
  description = CASE WHEN description='Dell UltraSharp U3225QE trang bị tấm nền IPS kích thước 32 inch, độ phân giải 4K/UHD (3840 x 2160). Khi xử lý ảnh hoặc dàn trang, bạn có thể đặt thanh công cụ cạnh vùng xem trước để theo dõi thay đổi ngay lúc chỉnh sửa.' THEN 'Dell UltraSharp U3225QE trang bị tấm nền IPS kích thước 32 inch, độ phân giải 4K/UHD (3840 x 2160). Khi xử lý ảnh hoặc dàn trang, bạn có thể đặt thanh công cụ cạnh vùng xem trước để theo dõi thay đổi ngay lúc chỉnh sửa.

Độ phân giải quyết định lượng chi tiết có thể hiển thị. Khi chỉnh ảnh, nên đặt màn hình ở nơi ít ánh sáng phản chiếu và chọn cấu hình màu phù hợp với nơi xuất bản, chẳng hạn sRGB cho nội dung web.' ELSE description END
WHERE id=476 AND sku='AK-476';

UPDATE products SET
  image = CASE WHEN image='/catalog/477-1.webp' AND gallery='/catalog/477-2.webp,/catalog/477-3.webp' THEN '/catalog/477-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/477-1.webp' AND gallery='/catalog/477-2.webp,/catalog/477-3.webp' THEN '/catalog/477-2.webp,/catalog/477-3.webp,/catalog/views/477-4.webp,/catalog/views/477-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Kích thước màn hình: 27 inch;Tấm nền: Fast IPS;Độ phân giải: 2K/QHD (2560 x 1440);Tần số: 300 Hz;Thời gian phản hồi: 1 ms;Độ sáng: 300 cd/m²;Mục đích: Gaming;Tỷ lệ: 16:9' THEN 'Kích thước màn hình: 27 inch;Tấm nền: Fast IPS;Độ phân giải: 2K/QHD (2560 x 1440);Tần số: 300 Hz;Thời gian phản hồi: 1 ms;Độ sáng: 300 cd/m²;Mục đích: Gaming;Tỷ lệ: 16:9;Loại màn hình: Phẳng;Đèn nền: LED' ELSE specs END,
  description = CASE WHEN description='ASUS TUF GAMING VG27AQM5A sử dụng tấm nền Fast IPS kích thước 27 inch với độ phân giải 2K/QHD (2560 x 1440). Khi chơi game tốc độ cao, hãy chọn tần số quét tương ứng trong cài đặt hiển thị của máy tính.' THEN 'ASUS TUF GAMING VG27AQM5A sử dụng tấm nền Fast IPS kích thước 27 inch với độ phân giải 2K/QHD (2560 x 1440). Khi chơi game tốc độ cao, hãy chọn tần số quét tương ứng trong cài đặt hiển thị của máy tính.

Tần số quét cho biết màn hình có thể cập nhật hình ảnh bao nhiêu lần mỗi giây. Hãy kiểm tra chuẩn cáp và đầu ra của card đồ họa để đạt đúng độ phân giải và tần số mong muốn.' ELSE description END
WHERE id=477 AND sku='AK-477';

UPDATE products SET
  image = CASE WHEN image='/catalog/478-1.webp' AND gallery='/catalog/478-2.webp,/catalog/478-3.webp' THEN '/catalog/478-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/478-1.webp' AND gallery='/catalog/478-2.webp,/catalog/478-3.webp' THEN '/catalog/478-2.webp,/catalog/478-3.webp,/catalog/views/478-4.webp,/catalog/views/478-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Kích thước màn hình: 27 inch;Tấm nền: Fast IPS;Độ phân giải: 2K/QHD (2560 x 1440);Tần số: 255 Hz;Thời gian phản hồi: 0.3 ms;Mục đích: Gaming;Tỷ lệ: 16:9' THEN 'Kích thước màn hình: 27 inch;Tấm nền: Fast IPS;Độ phân giải: 2K/QHD (2560 x 1440);Tần số: 255 Hz;Thời gian phản hồi: 0.3 ms;Mục đích: Gaming;Tỷ lệ: 16:9;Loại màn hình: Phẳng;Đèn nền: LED' ELSE specs END,
  description = CASE WHEN description='ASUS TUF GAMING VG27AQME5F sử dụng tấm nền Fast IPS kích thước 27 inch với độ phân giải 2K/QHD (2560 x 1440). Khi chơi game tốc độ cao, hãy chọn tần số quét tương ứng trong cài đặt hiển thị của máy tính.' THEN 'ASUS TUF GAMING VG27AQME5F sử dụng tấm nền Fast IPS kích thước 27 inch với độ phân giải 2K/QHD (2560 x 1440). Khi chơi game tốc độ cao, hãy chọn tần số quét tương ứng trong cài đặt hiển thị của máy tính.

Tần số quét cho biết màn hình có thể cập nhật hình ảnh bao nhiêu lần mỗi giây. Hãy kiểm tra chuẩn cáp và đầu ra của card đồ họa để đạt đúng độ phân giải và tần số mong muốn.' ELSE description END
WHERE id=478 AND sku='AK-478';

UPDATE products SET
  image = CASE WHEN image='/catalog/479-1.webp' AND gallery='/catalog/479-2.webp,/catalog/479-3.webp' THEN '/catalog/479-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/479-1.webp' AND gallery='/catalog/479-2.webp,/catalog/479-3.webp' THEN '/catalog/479-3.webp,/catalog/views/479-3.webp,/catalog/views/479-4.webp,/catalog/views/479-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Kích thước màn hình: 24 inch;Tấm nền: IPS;Độ phân giải: Full HD (1920 x 1080);Tần số: 146 Hz;Thời gian phản hồi: 1 ms;Độ sáng: 300 cd/m²;Mục đích: Gaming;Tỷ lệ: 16:9' THEN 'Kích thước màn hình: 24 inch;Tấm nền: IPS;Độ phân giải: Full HD (1920 x 1080);Tần số: 146 Hz;Thời gian phản hồi: 1 ms;Độ sáng: 300 cd/m²;Mục đích: Gaming;Tỷ lệ: 16:9;Loại màn hình: Phẳng;Đèn nền: LED' ELSE specs END,
  description = CASE WHEN description='ASUS TUF GAMING VG249QE5A-R sử dụng tấm nền IPS kích thước 24 inch với độ phân giải Full HD (1920 x 1080). Khi chơi game tốc độ cao, hãy chọn tần số quét tương ứng trong cài đặt hiển thị của máy tính.' THEN 'ASUS TUF GAMING VG249QE5A-R sử dụng tấm nền IPS kích thước 24 inch với độ phân giải Full HD (1920 x 1080). Khi chơi game tốc độ cao, hãy chọn tần số quét tương ứng trong cài đặt hiển thị của máy tính.

Tần số quét cho biết màn hình có thể cập nhật hình ảnh bao nhiêu lần mỗi giây. Hãy kiểm tra chuẩn cáp và đầu ra của card đồ họa để đạt đúng độ phân giải và tần số mong muốn.' ELSE description END
WHERE id=479 AND sku='AK-479';

UPDATE products SET
  image = CASE WHEN image='/catalog/480-1.webp' AND gallery='/catalog/480-2.webp,/catalog/480-3.webp' THEN '/catalog/480-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/480-1.webp' AND gallery='/catalog/480-2.webp,/catalog/480-3.webp' THEN '/catalog/480-2.webp,/catalog/480-3.webp,/catalog/views/480-4.webp,/catalog/views/480-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Kích thước màn hình: 25 inch;Tấm nền: Fast IPS;Độ phân giải: Full HD (1920 x 1080);Tần số: 310 Hz;Thời gian phản hồi: 0.3 ms;Độ sáng: 300 cd/m²;Mục đích: Gaming;Tỷ lệ: 16:9' THEN 'Kích thước màn hình: 25 inch;Tấm nền: Fast IPS;Độ phân giải: Full HD (1920 x 1080);Tần số: 310 Hz;Thời gian phản hồi: 0.3 ms;Độ sáng: 300 cd/m²;Mục đích: Gaming;Tỷ lệ: 16:9;Loại màn hình: Phẳng;Đèn nền: LED' ELSE specs END,
  description = CASE WHEN description='ASUS TUF GAMING VG259QMR5A sử dụng tấm nền Fast IPS kích thước 25 inch với độ phân giải Full HD (1920 x 1080). Khi chơi game tốc độ cao, hãy chọn tần số quét tương ứng trong cài đặt hiển thị của máy tính.' THEN 'ASUS TUF GAMING VG259QMR5A sử dụng tấm nền Fast IPS kích thước 25 inch với độ phân giải Full HD (1920 x 1080). Khi chơi game tốc độ cao, hãy chọn tần số quét tương ứng trong cài đặt hiển thị của máy tính.

Tần số quét cho biết màn hình có thể cập nhật hình ảnh bao nhiêu lần mỗi giây. Hãy kiểm tra chuẩn cáp và đầu ra của card đồ họa để đạt đúng độ phân giải và tần số mong muốn.' ELSE description END
WHERE id=480 AND sku='AK-480';

UPDATE products SET
  image = CASE WHEN image='/catalog/481-1.webp' AND gallery='/catalog/481-2.webp,/catalog/481-3.webp' THEN '/catalog/481-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/481-1.webp' AND gallery='/catalog/481-2.webp,/catalog/481-3.webp' THEN '/catalog/481-2.webp,/catalog/481-3.webp,/catalog/views/481-4.webp,/catalog/views/481-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Kích thước màn hình: 27 inch;Tấm nền: Fast IPS;Độ phân giải: 4K/UHD (3840 x 2160);Tần số: 80 Hz ở 4K, 310 Hz ở Full HD;Thời gian phản hồi: 1 ms;Độ sáng: 400 cd/m²;Mục đích: Gaming;Tỷ lệ: 16:9' THEN 'Kích thước màn hình: 27 inch;Tấm nền: Fast IPS;Độ phân giải: 4K/UHD (3840 x 2160);Tần số: 80 Hz ở 4K, 310 Hz ở Full HD;Thời gian phản hồi: 1 ms;Độ sáng: 400 cd/m²;Mục đích: Gaming;Tỷ lệ: 16:9;Loại màn hình: Phẳng;Đèn nền: LED' ELSE specs END,
  description = CASE WHEN description='ASUS TUF GAMING VG27UQEL5A sử dụng tấm nền Fast IPS kích thước 27 inch với độ phân giải 4K/UHD (3840 x 2160). Khi chơi game tốc độ cao, hãy chọn tần số quét tương ứng trong cài đặt hiển thị của máy tính.' THEN 'ASUS TUF GAMING VG27UQEL5A sử dụng tấm nền Fast IPS kích thước 27 inch với độ phân giải 4K/UHD (3840 x 2160). Khi chơi game tốc độ cao, hãy chọn tần số quét tương ứng trong cài đặt hiển thị của máy tính.

Tần số quét cho biết màn hình có thể cập nhật hình ảnh bao nhiêu lần mỗi giây. Hãy kiểm tra chuẩn cáp và đầu ra của card đồ họa để đạt đúng độ phân giải và tần số mong muốn.' ELSE description END
WHERE id=481 AND sku='AK-481';

UPDATE products SET
  image = CASE WHEN image='/catalog/482-1.webp' AND gallery='/catalog/482-2.webp,/catalog/482-3.webp' THEN '/catalog/482-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/482-1.webp' AND gallery='/catalog/482-2.webp,/catalog/482-3.webp' THEN '/catalog/482-2.webp,/catalog/482-3.webp,/catalog/views/482-4.webp,/catalog/views/482-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Kích thước màn hình: 27 inch;Tấm nền: QD-OLED;Độ phân giải: 2K/QHD (2560 x 1440);Tần số: 240 Hz;Thời gian phản hồi: 0.03 ms;Độ sáng: SDR: 200, HDR: 400 cd/m²;Mục đích: Gaming;Tỷ lệ: 16:9' THEN 'Kích thước màn hình: 27 inch;Tấm nền: QD-OLED;Độ phân giải: 2K/QHD (2560 x 1440);Tần số: 240 Hz;Thời gian phản hồi: 0.03 ms;Độ sáng: SDR: 200, HDR: 400 cd/m²;Mục đích: Gaming;Tỷ lệ: 16:9;Loại màn hình: Phẳng;Đèn nền: Tự phát sáng' ELSE specs END,
  description = CASE WHEN description='MSI MAG 272QP QD-OLED X24 sử dụng tấm nền QD-OLED kích thước 27 inch với độ phân giải 2K/QHD (2560 x 1440). Khi chơi game tốc độ cao, hãy chọn tần số quét tương ứng trong cài đặt hiển thị của máy tính.' THEN 'MSI MAG 272QP QD-OLED X24 sử dụng tấm nền QD-OLED kích thước 27 inch với độ phân giải 2K/QHD (2560 x 1440). Khi chơi game tốc độ cao, hãy chọn tần số quét tương ứng trong cài đặt hiển thị của máy tính.

Tần số quét cho biết màn hình có thể cập nhật hình ảnh bao nhiêu lần mỗi giây. Hãy kiểm tra chuẩn cáp và đầu ra của card đồ họa để đạt đúng độ phân giải và tần số mong muốn.' ELSE description END
WHERE id=482 AND sku='AK-482';

UPDATE products SET
  image = CASE WHEN image='/catalog/483-1.webp' AND gallery='/catalog/483-2.webp,/catalog/483-3.webp' THEN '/catalog/483-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/483-1.webp' AND gallery='/catalog/483-2.webp,/catalog/483-3.webp' THEN '/catalog/483-2.webp,/catalog/483-3.webp,/catalog/views/483-4.webp,/catalog/views/483-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Thiết kế: Nhét tai;Kết nối: Bluetooth 5.3;Thời gian sử dụng: Khoảng 8 giờ (khi bật ANC);Thời gian sử dụng hộp sạc: 32 giờ;Cổng sạc: Sạc MagSafe, Type-C;Điều khiển: Cảm ứng chạm;Tương thích: iOS (iPhone), iPadOS (iPad), tvOS, visionOS, watchOS;Kết nối cùng lúc: 1 thiết bị;Kích thước, khối lượng: Dài 03.09 cm - Rộng 1.92 cm - Cao 2.7 cm - Nặng 5.55g' THEN 'Thiết kế: Nhét tai;Kết nối: Bluetooth 5.3;Thời gian sử dụng: Khoảng 8 giờ (khi bật ANC);Thời gian sử dụng hộp sạc: 32 giờ;Cổng sạc: Sạc MagSafe, Type-C;Điều khiển: Cảm ứng chạm;Tương thích: iOS (iPhone), iPadOS (iPad), tvOS, visionOS, watchOS;Kết nối cùng lúc: 1 thiết bị;Kích thước, khối lượng: Dài 03.09 cm - Rộng 1.92 cm - Cao 2.7 cm - Nặng 5.55g' ELSE specs END,
  description = CASE WHEN description='Apple AirPods Pro 3 Trắng MFHP4 có thiết kế nhét tai với kết nối Bluetooth 5.3. Chế độ chống ồn chủ động giúp tập trung vào giọng nói khi nghe podcast giữa nơi đông người.' THEN 'Apple AirPods Pro 3 Trắng MFHP4 có thiết kế nhét tai với kết nối Bluetooth 5.3. Chế độ chống ồn chủ động giúp tập trung vào giọng nói khi nghe podcast giữa nơi đông người.

Độ kín giữa tai nghe và tai ảnh hưởng đến âm trầm lẫn lượng tiếng ồn bên ngoài. Hãy chỉnh vị trí đeo trước khi thay đổi bộ cân bằng âm thanh và thử lại bằng một bản nhạc quen thuộc.' ELSE description END
WHERE id=483 AND sku='AK-483';

UPDATE products SET
  image = CASE WHEN image='/catalog/484-1.webp' AND gallery='/catalog/484-2.webp,/catalog/484-3.webp' THEN '/catalog/484-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/484-1.webp' AND gallery='/catalog/484-2.webp,/catalog/484-3.webp' THEN '/catalog/484-3.webp,/catalog/views/484-3.webp,/catalog/views/484-4.webp,/catalog/views/484-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Thiết kế: Chụp tai;Kết nối: 2.4 GHz;Thời gian sử dụng: Tối đa 70 giờ;Cổng sạc: Type-C;Jack cắm: Type C;Điều khiển: Bánh xe lăn, Phím nhấn;Phím điều khiển: Bật/Tắt Mic, Chuyển bài hát, Chỉnh đèn, Kết nối Bluetooth, Nhận/Ngắt cuộc gọi, Từ chối cuộc gọi;Tương thích: Android, iOS, Windows, MacOS, Nintendo Switch, PC, PlayStation 4, PlayStation 5;Kết nối cùng lúc: 2 thiết bị;Công nghệ âm thanh: Driver 50 mm, Âm thanh nổi;Kích thước, khối lượng: Dài 16.94 cm - Rộng 9.3 cm - Cao 22.32 cm - Nặng 309g;Sản xuất tại: Trung Quốc' THEN 'Thiết kế: Chụp tai;Kết nối: 2.4 GHz;Thời gian sử dụng: Tối đa 70 giờ;Cổng sạc: Type-C;Jack cắm: Type C;Điều khiển: Bánh xe lăn, Phím nhấn;Phím điều khiển: Bật/Tắt Mic, Chuyển bài hát, Chỉnh đèn, Kết nối Bluetooth, Nhận/Ngắt cuộc gọi, Từ chối cuộc gọi;Tương thích: Android, iOS, Windows, MacOS, Nintendo Switch, PC, PlayStation 4, PlayStation 5;Kết nối cùng lúc: 2 thiết bị;Công nghệ âm thanh: Driver 50 mm, Âm thanh nổi;Kích thước, khối lượng: Dài 16.94 cm - Rộng 9.3 cm - Cao 22.32 cm - Nặng 309g;Sản xuất tại: Trung Quốc;Thời gian sạc tai nghe: 2 giờ' ELSE specs END,
  description = CASE WHEN description='ASUS ROG PELTA có thiết kế chụp tai với kết nối 2.4 GHz. Đầu thu không dây giúp bàn chơi game gọn hơn và để tay di chuyển tự do khi dùng chuột.' THEN 'ASUS ROG PELTA có thiết kế chụp tai với kết nối 2.4 GHz. Đầu thu không dây giúp bàn chơi game gọn hơn và để tay di chuyển tự do khi dùng chuột.

Độ kín giữa tai nghe và tai ảnh hưởng đến âm trầm lẫn lượng tiếng ồn bên ngoài. Hãy chỉnh vị trí đeo trước khi thay đổi bộ cân bằng âm thanh và thử lại bằng một bản nhạc quen thuộc.' ELSE description END
WHERE id=484 AND sku='AK-484';

UPDATE products SET
  image = CASE WHEN image='/catalog/485-1.webp' AND gallery='/catalog/485-2.webp,/catalog/485-3.webp' THEN '/catalog/485-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/485-1.webp' AND gallery='/catalog/485-2.webp,/catalog/485-3.webp' THEN '/catalog/485-2.webp,/catalog/485-3.webp,/catalog/views/485-4.webp,/catalog/views/485-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Thiết kế: Nhét tai;Jack cắm: 3.5 mm;Chiều dài dây: 130 cm;Điều khiển: Phím nhấn;Phím điều khiển: Phát/dừng chơi nhạc, Tăng/giảm âm lượng;Kết nối cùng lúc: 1 thiết bị;Công nghệ âm thanh: ASUS Essence;Kích thước, khối lượng: Nặng 18g;Sản xuất tại: Trung Quốc' THEN 'Thiết kế: Nhét tai;Jack cắm: 3.5 mm;Chiều dài dây: 130 cm;Điều khiển: Phím nhấn;Phím điều khiển: Phát/dừng chơi nhạc, Tăng/giảm âm lượng;Kết nối cùng lúc: 1 thiết bị;Công nghệ âm thanh: ASUS Essence;Kích thước, khối lượng: Nặng 18g;Sản xuất tại: Trung Quốc;Tiện ích: Có mic thoại' ELSE specs END,
  description = CASE WHEN description='ASUS ROG Cetra II Core có thiết kế nhét tai với kết nối 3.5 mm. Đầu cắm âm thanh tiêu chuẩn phù hợp với người cần nghe ngay mà không phải sạc pin tai nghe.' THEN 'ASUS ROG Cetra II Core có thiết kế nhét tai với kết nối 3.5 mm. Đầu cắm âm thanh tiêu chuẩn phù hợp với người cần nghe ngay mà không phải sạc pin tai nghe.

Độ kín giữa tai nghe và tai ảnh hưởng đến âm trầm lẫn lượng tiếng ồn bên ngoài. Hãy chỉnh vị trí đeo trước khi thay đổi bộ cân bằng âm thanh và thử lại bằng một bản nhạc quen thuộc.' ELSE description END
WHERE id=485 AND sku='AK-485';

UPDATE products SET
  image = CASE WHEN image='/catalog/486-1.webp' AND gallery='/catalog/486-2.webp,/catalog/486-3.webp' THEN '/catalog/486-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/486-1.webp' AND gallery='/catalog/486-2.webp,/catalog/486-3.webp' THEN '/catalog/486-2.webp,/catalog/views/486-3.webp,/catalog/views/486-4.webp,/catalog/views/486-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Thiết kế: Chụp tai;Kết nối: Bluetooth 5.2;Thời gian sử dụng: Tối đa 50 giờ nghe nhạc;Kết nối cùng lúc: 2 thiết bị;Công nghệ âm thanh: DSEE, 360 Reality Audio;Kích thước, khối lượng: Dài 17.5 cm - Rộng 4.5 cm - Cao 20 cm - Nặng 147g;Sản xuất tại: Việt Nam;Ứng dụng kết nối: Sound connect' THEN 'Thiết kế: Chụp tai;Kết nối: Bluetooth 5.2;Thời gian sử dụng: Tối đa 50 giờ nghe nhạc;Kết nối cùng lúc: 2 thiết bị;Công nghệ âm thanh: DSEE, 360 Reality Audio;Kích thước, khối lượng: Dài 17.5 cm - Rộng 4.5 cm - Cao 20 cm - Nặng 147g;Sản xuất tại: Việt Nam;Ứng dụng kết nối: Sound connect;Màng loa: 30 mm' ELSE specs END,
  description = CASE WHEN description='Sony WH-CH530 có thiết kế chụp tai với kết nối Bluetooth 5.2. Thời lượng nghe nhạc tối đa 50 giờ phù hợp với người thường xuyên di chuyển giữa nhà và văn phòng.' THEN 'Sony WH-CH530 có thiết kế chụp tai với kết nối Bluetooth 5.2. Thời lượng nghe nhạc tối đa 50 giờ phù hợp với người thường xuyên di chuyển giữa nhà và văn phòng.

Độ kín giữa tai nghe và tai ảnh hưởng đến âm trầm lẫn lượng tiếng ồn bên ngoài. Hãy chỉnh vị trí đeo trước khi thay đổi bộ cân bằng âm thanh và thử lại bằng một bản nhạc quen thuộc.' ELSE description END
WHERE id=486 AND sku='AK-486';

UPDATE products SET
  image = CASE WHEN image='/catalog/487-1.webp' AND gallery='/catalog/487-2.webp,/catalog/487-3.webp' THEN '/catalog/487-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/487-1.webp' AND gallery='/catalog/487-2.webp,/catalog/487-3.webp' THEN '/catalog/487-2.webp,/catalog/487-3.webp,/catalog/views/487-4.webp,/catalog/views/487-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Thiết kế: Chụp tai;Jack cắm: 3.5 mm;Chiều dài dây: 1.3 m;Điều khiển: Bánh xe lăn;Phím điều khiển: Tăng/giảm âm lượng;Tương thích: Android, MacOS, Máy chơi game Nintendo Switch, PS4, Windows, Xbox 1;Kết nối cùng lúc: 1 thiết bị;Công nghệ âm thanh: Driver 50 mm, Âm thanh vòm 7.1;Kích thước, khối lượng: Dài 10 cm - Rộng 8 cm - Cao 4 cm - Nặng 294g;Sản xuất tại: Trung Quốc' THEN 'Thiết kế: Chụp tai;Jack cắm: 3.5 mm;Chiều dài dây: 1.3 m;Điều khiển: Bánh xe lăn;Phím điều khiển: Tăng/giảm âm lượng;Tương thích: Android, MacOS, Máy chơi game Nintendo Switch, PS4, Windows, Xbox 1;Kết nối cùng lúc: 1 thiết bị;Công nghệ âm thanh: Driver 50 mm, Âm thanh vòm 7.1;Kích thước, khối lượng: Dài 10 cm - Rộng 8 cm - Cao 4 cm - Nặng 294g;Sản xuất tại: Trung Quốc;Tiện ích: Có mic thoại' ELSE specs END,
  description = CASE WHEN description='ASUS TUF H3 có thiết kế chụp tai với kết nối 3.5 mm. Kết nối analog phù hợp cho các buổi chơi game dài mà không phải theo dõi dung lượng pin.' THEN 'ASUS TUF H3 có thiết kế chụp tai với kết nối 3.5 mm. Kết nối analog phù hợp cho các buổi chơi game dài mà không phải theo dõi dung lượng pin.

Độ kín giữa tai nghe và tai ảnh hưởng đến âm trầm lẫn lượng tiếng ồn bên ngoài. Hãy chỉnh vị trí đeo trước khi thay đổi bộ cân bằng âm thanh và thử lại bằng một bản nhạc quen thuộc.' ELSE description END
WHERE id=487 AND sku='AK-487';

UPDATE products SET
  image = CASE WHEN image='/catalog/488-1.webp' AND gallery='/catalog/488-2.webp,/catalog/488-3.webp' THEN '/catalog/488-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/488-1.webp' AND gallery='/catalog/488-2.webp,/catalog/488-3.webp' THEN '/catalog/488-3.webp,/catalog/views/488-3.webp,/catalog/views/488-4.webp,/catalog/views/488-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Thiết kế: Chụp tai;Jack cắm: USB-A;Chiều dài dây: 2 m;Điều khiển: Phím nhấn;Phím điều khiển: Bật/Tắt Mic, Chuyển chế độ, Chỉnh đèn, Tăng/giảm âm lượng;Tương thích: PC, PlayStation 4, PlayStation 5;Kết nối cùng lúc: 1 thiết bị;Công nghệ âm thanh: Driver 40 mm, Âm thanh vòm 7.1;Kích thước, khối lượng: Nặng 297g;Sản xuất tại: Trung Quốc' THEN 'Thiết kế: Chụp tai;Jack cắm: USB-A;Chiều dài dây: 2 m;Điều khiển: Phím nhấn;Phím điều khiển: Bật/Tắt Mic, Chuyển chế độ, Chỉnh đèn, Tăng/giảm âm lượng;Tương thích: PC, PlayStation 4, PlayStation 5;Kết nối cùng lúc: 1 thiết bị;Công nghệ âm thanh: Driver 40 mm, Âm thanh vòm 7.1;Kích thước, khối lượng: Nặng 297g;Sản xuất tại: Trung Quốc' ELSE specs END,
  description = CASE WHEN description='ASUS TUF H1 Gen II có thiết kế chụp tai với kết nối USB-A. Cáp dài 2 m giúp bạn dễ nối tai nghe với thùng máy đặt bên dưới bàn làm việc.' THEN 'ASUS TUF H1 Gen II có thiết kế chụp tai với kết nối USB-A. Cáp dài 2 m giúp bạn dễ nối tai nghe với thùng máy đặt bên dưới bàn làm việc.

Độ kín giữa tai nghe và tai ảnh hưởng đến âm trầm lẫn lượng tiếng ồn bên ngoài. Hãy chỉnh vị trí đeo trước khi thay đổi bộ cân bằng âm thanh và thử lại bằng một bản nhạc quen thuộc.' ELSE description END
WHERE id=488 AND sku='AK-488';

UPDATE products SET
  image = CASE WHEN image='/catalog/489-1.webp' AND gallery='/catalog/489-2.webp,/catalog/489-3.webp' THEN '/catalog/489-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/489-1.webp' AND gallery='/catalog/489-2.webp,/catalog/489-3.webp' THEN '/catalog/views/489-2.webp,/catalog/views/489-3.webp,/catalog/views/489-4.webp,/catalog/views/489-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Kết nối: Bluetooth;Công suất: 500W;Thời gian sử dụng: Hơn 40 tiếng (Tùy âm lượng);Thời gian sạc: Sạc khoảng 3.5 tiếng;Nguồn: AC;Kết nối không dây: Auracast, Bluetooth 5.3 LE;Kích thước: Cao 65.2 cm - Ngang 41.3 cm - Sâu 35.5 cm - Nặng 23.9 kg;Chất liệu: Bọc da, Kim Loại, Nhựa;Sản xuất tại: Trung Quốc' THEN 'Kết nối: Bluetooth;Công suất: 500W;Thời gian sử dụng: Hơn 40 tiếng (Tùy âm lượng);Thời gian sạc: Sạc khoảng 3.5 tiếng;Nguồn: AC;Kết nối không dây: Auracast, Bluetooth 5.3 LE;Kích thước: Cao 65.2 cm - Ngang 41.3 cm - Sâu 35.5 cm - Nặng 23.9 kg;Chất liệu: Bọc da, Kim Loại, Nhựa;Sản xuất tại: Trung Quốc;Cổng sạc: Type-C;Cổng khác: XLR/6.3 mm;Điều khiển bằng điện thoại: Marshall Bluetooth;Tổng số lượng loa Woofer: 2 loa;Kích thước loa Woofer: 25.4' ELSE specs END,
  description = CASE WHEN description='Marshall Party Bromley 750 phát nhạc từ điện thoại qua Bluetooth với công suất 500W. Thời lượng phát tham khảo là hơn 40 tiếng (tùy âm lượng). Mức âm lượng và chế độ phát thực tế sẽ ảnh hưởng đến thời gian giữa hai lần sạc.' THEN 'Marshall Party Bromley 750 phát nhạc từ điện thoại qua Bluetooth với công suất 500W. Thời lượng phát tham khảo là hơn 40 tiếng (tùy âm lượng). Mức âm lượng và chế độ phát thực tế sẽ ảnh hưởng đến thời gian giữa hai lần sạc.

Đặt loa trên mặt phẳng chắc chắn và hướng về khu vực nghe. Nếu tiếng trầm lấn át giọng hát, hãy dịch loa ra xa tường hoặc góc phòng rồi thử lại với cùng mức âm lượng.' ELSE description END
WHERE id=489 AND sku='AK-489';

UPDATE products SET
  image = CASE WHEN image='/catalog/490-1.webp' AND gallery='/catalog/490-2.webp,/catalog/490-3.webp' THEN '/catalog/490-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/490-1.webp' AND gallery='/catalog/490-2.webp,/catalog/490-3.webp' THEN '/catalog/490-2.webp,/catalog/490-3.webp,/catalog/views/490-4.webp,/catalog/views/490-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Kết nối: Bluetooth;Công suất: 80 W;Thời gian sử dụng: Dùng khoảng 30 tiếng;Thời gian sạc: Sạc khoảng 3 tiếng;Nguồn: Pin;Kết nối không dây: Bluetooth 5.3;Kích thước: Cao 9.8 cm - Ngang 23 cm - Sâu 11 cm - Nặng 1.8 kg;Chất liệu: Kim loại, Nhựa tái chế;Sản xuất tại: Trung Quốc' THEN 'Kết nối: Bluetooth;Công suất: 80 W;Thời gian sử dụng: Dùng khoảng 30 tiếng;Thời gian sạc: Sạc khoảng 3 tiếng;Nguồn: Pin;Kết nối không dây: Bluetooth 5.3;Kích thước: Cao 9.8 cm - Ngang 23 cm - Sâu 11 cm - Nặng 1.8 kg;Chất liệu: Kim loại, Nhựa tái chế;Sản xuất tại: Trung Quốc;Cổng phát nhạc: AUX 3.5 mm;Cổng sạc: Type-C;Điều khiển bằng điện thoại: Marshall Bluetooth' ELSE specs END,
  description = CASE WHEN description='Marshall Middleton II phát nhạc từ điện thoại qua Bluetooth với công suất 80 W. Thời lượng phát tham khảo là dùng khoảng 30 tiếng. Mức âm lượng và chế độ phát thực tế sẽ ảnh hưởng đến thời gian giữa hai lần sạc.' THEN 'Marshall Middleton II phát nhạc từ điện thoại qua Bluetooth với công suất 80 W. Thời lượng phát tham khảo là dùng khoảng 30 tiếng. Mức âm lượng và chế độ phát thực tế sẽ ảnh hưởng đến thời gian giữa hai lần sạc.

Đặt loa trên mặt phẳng chắc chắn và hướng về khu vực nghe. Nếu tiếng trầm lấn át giọng hát, hãy dịch loa ra xa tường hoặc góc phòng rồi thử lại với cùng mức âm lượng.' ELSE description END
WHERE id=490 AND sku='AK-490';

UPDATE products SET
  image = CASE WHEN image='/catalog/491-1.webp' AND gallery='/catalog/491-2.webp,/catalog/491-3.webp' THEN '/catalog/491-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/491-1.webp' AND gallery='/catalog/491-2.webp,/catalog/491-3.webp' THEN '/catalog/491-2.webp,/catalog/views/491-3.webp,/catalog/views/491-4.webp,/catalog/views/491-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Kết nối: Bluetooth;Công suất: 45 W;Thời gian sử dụng: Dùng khoảng 28 tiếng;Thời gian sạc: Sạc khoảng 3 tiếng;Nguồn: Pin;Công suất liên tục: 40W;Kết nối không dây: Bluetooth 5.4;Kích thước: Cao 9.4 cm - Ngang 22 cm - Sâu 9.85 cm - Nặng 0.99 kg;Chất liệu: Lưới vải, Nhựa tái chế;Sản xuất tại: Trung Quốc' THEN 'Kết nối: Bluetooth;Công suất: 45 W;Thời gian sử dụng: Dùng khoảng 28 tiếng;Thời gian sạc: Sạc khoảng 3 tiếng;Nguồn: Pin;Công suất liên tục: 40W;Kết nối không dây: Bluetooth 5.4;Kích thước: Cao 9.4 cm - Ngang 22 cm - Sâu 9.85 cm - Nặng 0.99 kg;Chất liệu: Lưới vải, Nhựa tái chế;Sản xuất tại: Trung Quốc;Công suất cực đỉnh: 45W;Cổng sạc: Type-C;Điều khiển bằng điện thoại: JBL Portable' ELSE specs END,
  description = CASE WHEN description='JBL Charge 6 phát nhạc từ điện thoại qua Bluetooth với công suất 45 W. Thời lượng phát tham khảo là dùng khoảng 28 tiếng. Mức âm lượng và chế độ phát thực tế sẽ ảnh hưởng đến thời gian giữa hai lần sạc.' THEN 'JBL Charge 6 phát nhạc từ điện thoại qua Bluetooth với công suất 45 W. Thời lượng phát tham khảo là dùng khoảng 28 tiếng. Mức âm lượng và chế độ phát thực tế sẽ ảnh hưởng đến thời gian giữa hai lần sạc.

Đặt loa trên mặt phẳng chắc chắn và hướng về khu vực nghe. Nếu tiếng trầm lấn át giọng hát, hãy dịch loa ra xa tường hoặc góc phòng rồi thử lại với cùng mức âm lượng.' ELSE description END
WHERE id=491 AND sku='AK-491';

UPDATE products SET
  image = CASE WHEN image='/catalog/492-1.webp' AND gallery='/catalog/492-2.webp,/catalog/492-3.webp' THEN '/catalog/492-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/492-1.webp' AND gallery='/catalog/492-2.webp,/catalog/492-3.webp' THEN '/catalog/492-2.webp,/catalog/views/492-3.webp,/catalog/views/492-4.webp,/catalog/views/492-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Kết nối: Bluetooth;Công suất: 800 W;Thời gian sử dụng: Dùng khoảng 15 tiếng;Thời gian sạc: Sạc khoảng 3 tiếng;Nguồn: AC 100 - 240V ~ 50/60 Hz, Pin;Công suất liên tục: 800W;Kết nối không dây: Bluetooth 5.4;Kích thước: Cao 40.6 cm - Ngang 41.6 cm - Sâu 94.2 cm - Nặng 34.9 kg;Chất liệu: Lưới kim loại sơn tĩnh điện, Nhựa;Sản xuất tại: Trung Quốc' THEN 'Kết nối: Bluetooth;Công suất: 800 W;Thời gian sử dụng: Dùng khoảng 15 tiếng;Thời gian sạc: Sạc khoảng 3 tiếng;Nguồn: AC 100 - 240V ~ 50/60 Hz, Pin;Công suất liên tục: 800W;Kết nối không dây: Bluetooth 5.4;Kích thước: Cao 40.6 cm - Ngang 41.6 cm - Sâu 94.2 cm - Nặng 34.9 kg;Chất liệu: Lưới kim loại sơn tĩnh điện, Nhựa;Sản xuất tại: Trung Quốc;Số lượng kênh: 2 kênh;Số đường tiếng của loa: 2 đường tiếng;Công nghệ âm thanh: JBL Pro Sound;Cổng sạc: Type-C;Tổng số lượng loa Woofer: 2 loa' ELSE specs END,
  description = CASE WHEN description='JBL Partybox 720 phát nhạc từ điện thoại qua Bluetooth với công suất 800 W. Thời lượng phát tham khảo là dùng khoảng 15 tiếng. Mức âm lượng và chế độ phát thực tế sẽ ảnh hưởng đến thời gian giữa hai lần sạc.' THEN 'JBL Partybox 720 phát nhạc từ điện thoại qua Bluetooth với công suất 800 W. Thời lượng phát tham khảo là dùng khoảng 15 tiếng. Mức âm lượng và chế độ phát thực tế sẽ ảnh hưởng đến thời gian giữa hai lần sạc.

Đặt loa trên mặt phẳng chắc chắn và hướng về khu vực nghe. Nếu tiếng trầm lấn át giọng hát, hãy dịch loa ra xa tường hoặc góc phòng rồi thử lại với cùng mức âm lượng.' ELSE description END
WHERE id=492 AND sku='AK-492';

UPDATE products SET
  image = CASE WHEN image='/catalog/493-1.webp' AND gallery='/catalog/493-2.webp,/catalog/493-3.webp' THEN '/catalog/493-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/493-1.webp' AND gallery='/catalog/493-2.webp,/catalog/493-3.webp' THEN '/catalog/493-2.webp,/catalog/views/493-3.webp,/catalog/views/493-4.webp,/catalog/views/493-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Kết nối: Bluetooth;Công suất: 15W;Thời gian sử dụng: Dùng khoảng 6 - 40 tiếng (tùy âm lượng/đèn/chế độ);Thời gian sạc: Sạc khoảng 4 tiếng;Nguồn: AC 110 – 240V ~ 50/60Hz;Kết nối không dây: Bluetooth 6.0;Kích thước: Cao 10.6 cm - Ngang 10.2 cm - Sâu 4.5 cm - Nặng 0.38 kg;Chất liệu: Nhựa;Sản xuất tại: Trung Quốc' THEN 'Kết nối: Bluetooth;Công suất: 15W;Thời gian sử dụng: Dùng khoảng 6 - 40 tiếng (tùy âm lượng/đèn/chế độ);Thời gian sạc: Sạc khoảng 4 tiếng;Nguồn: AC 110 – 240V ~ 50/60Hz;Kết nối không dây: Bluetooth 6.0;Kích thước: Cao 10.6 cm - Ngang 10.2 cm - Sâu 4.5 cm - Nặng 0.38 kg;Chất liệu: Nhựa;Sản xuất tại: Trung Quốc;Công nghệ âm thanh: BassUp 2.0;Cổng sạc: Type-C;Điều khiển bằng điện thoại: Bằng ứng dụng Soundcore' ELSE specs END,
  description = CASE WHEN description='Soundcore Boom Go 3i phát nhạc từ điện thoại qua Bluetooth với công suất 15W. Thời lượng phát tham khảo là dùng khoảng 6 - 40 tiếng (tùy âm lượng/đèn/chế độ). Mức âm lượng và chế độ phát thực tế sẽ ảnh hưởng đến thời gian giữa hai lần sạc.' THEN 'Soundcore Boom Go 3i phát nhạc từ điện thoại qua Bluetooth với công suất 15W. Thời lượng phát tham khảo là dùng khoảng 6 - 40 tiếng (tùy âm lượng/đèn/chế độ). Mức âm lượng và chế độ phát thực tế sẽ ảnh hưởng đến thời gian giữa hai lần sạc.

Đặt loa trên mặt phẳng chắc chắn và hướng về khu vực nghe. Nếu tiếng trầm lấn át giọng hát, hãy dịch loa ra xa tường hoặc góc phòng rồi thử lại với cùng mức âm lượng.' ELSE description END
WHERE id=493 AND sku='AK-493';

UPDATE products SET
  image = CASE WHEN image='/catalog/494-1.webp' AND gallery='/catalog/494-2.webp,/catalog/494-3.webp' THEN '/catalog/494-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/494-1.webp' AND gallery='/catalog/494-2.webp,/catalog/494-3.webp' THEN '/catalog/494-2.webp,/catalog/views/494-3.webp,/catalog/views/494-4.webp,/catalog/views/494-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Kết nối: Bluetooth;Công suất: 60 W;Thời gian sử dụng: Dùng khoảng 10.5h (với 50% âm lượng);Thời gian sạc: Sạc khoảng 2.2 tiếng;Nguồn: Pin;Kết nối không dây: Bluetooth 5.3;Kích thước: Cao 30 cm - Ngang 25.5 cm - Sâu 24.5 cm - Nặng 3.1 kg;Chất liệu: ABS, Lưới sắt;Sản xuất tại: Trung Quốc' THEN 'Kết nối: Bluetooth;Công suất: 60 W;Thời gian sử dụng: Dùng khoảng 10.5h (với 50% âm lượng);Thời gian sạc: Sạc khoảng 2.2 tiếng;Nguồn: Pin;Kết nối không dây: Bluetooth 5.3;Kích thước: Cao 30 cm - Ngang 25.5 cm - Sâu 24.5 cm - Nặng 3.1 kg;Chất liệu: ABS, Lưới sắt;Sản xuất tại: Trung Quốc;Cổng sạc: Type-C' ELSE specs END,
  description = CASE WHEN description='Havit SQ146BT 1 Mic phát nhạc từ điện thoại qua Bluetooth với công suất 60 W. Thời lượng phát tham khảo là dùng khoảng 10.5h (với 50% âm lượng). Mức âm lượng và chế độ phát thực tế sẽ ảnh hưởng đến thời gian giữa hai lần sạc.' THEN 'Havit SQ146BT 1 Mic phát nhạc từ điện thoại qua Bluetooth với công suất 60 W. Thời lượng phát tham khảo là dùng khoảng 10.5h (với 50% âm lượng). Mức âm lượng và chế độ phát thực tế sẽ ảnh hưởng đến thời gian giữa hai lần sạc.

Đặt loa trên mặt phẳng chắc chắn và hướng về khu vực nghe. Nếu tiếng trầm lấn át giọng hát, hãy dịch loa ra xa tường hoặc góc phòng rồi thử lại với cùng mức âm lượng.' ELSE description END
WHERE id=494 AND sku='AK-494';

UPDATE products SET
  image = CASE WHEN image='/catalog/495-1.webp' AND gallery='/catalog/495-2.webp,/catalog/495-3.webp' THEN '/catalog/495-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/495-1.webp' AND gallery='/catalog/495-2.webp,/catalog/495-3.webp' THEN '/catalog/495-2.webp,/catalog/495-3.webp,/catalog/views/495-4.webp,/catalog/views/495-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Cảm biến: High Precision Optical;Độ nhạy: 4000 DPI;Kết nối: Bluetooth, Đầu thu USB Receiver;Số nút bấm: 4;Khối lượng: 101.4 g;Ứng dụng điều khiển: Logitech Options+;Loại pin: 1 viên pin AA;Tương thích: Windows' THEN 'Cảm biến: High Precision Optical;Độ nhạy: 4000 DPI;Kết nối: Bluetooth, Đầu thu USB Receiver;Số nút bấm: 4;Khối lượng: 101.4 g;Ứng dụng điều khiển: Logitech Options+;Loại pin: 1 viên pin AA;Tương thích: Windows;Thời gian: Dùng khoảng 24 tháng - Không;Tính năng đặc biệt: Silent;Sản xuất tại: Trung Quốc' ELSE specs END,
  description = CASE WHEN description='Logitech Signature M650 hỗ trợ kết nối Bluetooth, Đầu thu USB Receiver và độ nhạy 4000 DPI. Khi làm việc với nhiều cửa sổ, bạn có thể chỉnh tốc độ con trỏ để giảm quãng đường di chuột trên bàn.' THEN 'Logitech Signature M650 hỗ trợ kết nối Bluetooth, Đầu thu USB Receiver và độ nhạy 4000 DPI. Khi làm việc với nhiều cửa sổ, bạn có thể chỉnh tốc độ con trỏ để giảm quãng đường di chuột trên bàn.

Độ nhạy cao giúp đi hết chiều ngang màn hình với ít chuyển động tay hơn. Khi chỉnh ảnh hoặc chọn các ô nhỏ trong bảng tính, bạn có thể hạ tốc độ con trỏ để tăng độ chính xác.' ELSE description END
WHERE id=495 AND sku='AK-495';

UPDATE products SET
  image = CASE WHEN image='/catalog/496-1.webp' AND gallery='/catalog/496-2.webp,/catalog/496-3.webp' THEN '/catalog/496-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/496-1.webp' AND gallery='/catalog/496-2.webp,/catalog/496-3.webp' THEN '/catalog/496-2.webp,/catalog/496-3.webp,/catalog/views/496-4.webp,/catalog/views/496-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Cảm biến: Quang học;Độ nhạy: 4800 DPI;Kết nối: Bluetooth, Đầu thu USB Receiver;Số nút bấm: 3;Khối lượng: 195 g;Switch: Switch (Silent/Low-Noise);Loại pin: 1 viên pin AA;Tương thích: ChromeOS, Windows, iOS, iPadOS, MacOS' THEN 'Cảm biến: Quang học;Độ nhạy: 4800 DPI;Kết nối: Bluetooth, Đầu thu USB Receiver;Số nút bấm: 3;Khối lượng: 195 g;Switch: Switch (Silent/Low-Noise);Loại pin: 1 viên pin AA;Tương thích: ChromeOS, Windows, iOS, iPadOS, MacOS;Tính năng đặc biệt: Silent;Sản xuất tại: Trung Quốc' ELSE specs END,
  description = CASE WHEN description='Rapoo M590 hỗ trợ kết nối Bluetooth, Đầu thu USB Receiver và độ nhạy 4800 DPI. Khi làm việc với nhiều cửa sổ, bạn có thể chỉnh tốc độ con trỏ để giảm quãng đường di chuột trên bàn.' THEN 'Rapoo M590 hỗ trợ kết nối Bluetooth, Đầu thu USB Receiver và độ nhạy 4800 DPI. Khi làm việc với nhiều cửa sổ, bạn có thể chỉnh tốc độ con trỏ để giảm quãng đường di chuột trên bàn.

Độ nhạy cao giúp đi hết chiều ngang màn hình với ít chuyển động tay hơn. Khi chỉnh ảnh hoặc chọn các ô nhỏ trong bảng tính, bạn có thể hạ tốc độ con trỏ để tăng độ chính xác.' ELSE description END
WHERE id=496 AND sku='AK-496';

UPDATE products SET
  image = CASE WHEN image='/catalog/497-1.webp' AND gallery='/catalog/497-2.webp,/catalog/497-3.webp' THEN '/catalog/497-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/497-1.webp' AND gallery='/catalog/497-2.webp,/catalog/497-3.webp' THEN '/catalog/497-2.webp,/catalog/497-3.webp,/catalog/views/497-4.webp,/catalog/views/497-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Độ nhạy: 1600 DPI;Kết nối: Bluetooth, Đầu thu USB Receiver;Khối lượng: 55 ± 5g;Loại pin: 1 viên pin AA;Tương thích: Android, Linux, Windows;Loại chuột: Bluetooth, Không dây;Độ dài dây/Khoảng cách kết nối: 10 - 15 m;Sản xuất tại: Trung Quốc' THEN 'Độ nhạy: 1600 DPI;Kết nối: Bluetooth, Đầu thu USB Receiver;Khối lượng: 55 ± 5g;Loại pin: 1 viên pin AA;Tương thích: Android, Linux, Windows;Loại chuột: Bluetooth, Không dây;Độ dài dây/Khoảng cách kết nối: 10 - 15 m;Sản xuất tại: Trung Quốc;Nguồn điện: Pin thay thế' ELSE specs END,
  description = CASE WHEN description='Philips SPK7438 hỗ trợ kết nối Bluetooth, Đầu thu USB Receiver và độ nhạy 1600 DPI. Khi làm việc với nhiều cửa sổ, bạn có thể chỉnh tốc độ con trỏ để giảm quãng đường di chuột trên bàn.' THEN 'Philips SPK7438 hỗ trợ kết nối Bluetooth, Đầu thu USB Receiver và độ nhạy 1600 DPI. Khi làm việc với nhiều cửa sổ, bạn có thể chỉnh tốc độ con trỏ để giảm quãng đường di chuột trên bàn.

Độ nhạy cao giúp đi hết chiều ngang màn hình với ít chuyển động tay hơn. Khi chỉnh ảnh hoặc chọn các ô nhỏ trong bảng tính, bạn có thể hạ tốc độ con trỏ để tăng độ chính xác.' ELSE description END
WHERE id=497 AND sku='AK-497';

UPDATE products SET
  image = CASE WHEN image='/catalog/498-1.webp' AND gallery='/catalog/498-2.webp,/catalog/498-3.webp' THEN '/catalog/498-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/498-1.webp' AND gallery='/catalog/498-2.webp,/catalog/498-3.webp' THEN '/catalog/498-2.webp,/catalog/498-3.webp,/catalog/views/498-4.webp,/catalog/views/498-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Cảm biến: Darkfield (di chuyển trên mọi bề mặt);Độ nhạy: 8000 DPI;Kết nối: Bluetooth LE, Logi Bolt;Số nút bấm: 6;Khối lượng: 99 g;Ứng dụng điều khiển: Logitech Options+;Loại pin: Pin sạc;Tương thích: Android, ChromeOS, Linux, Windows, iPadOS' THEN 'Cảm biến: Darkfield (di chuyển trên mọi bề mặt);Độ nhạy: 8000 DPI;Kết nối: Bluetooth LE, Logi Bolt;Số nút bấm: 6;Khối lượng: 99 g;Ứng dụng điều khiển: Logitech Options+;Loại pin: Pin sạc;Tương thích: Android, ChromeOS, Linux, Windows, iPadOS;Cổng sạc: USB Type-C;Sản xuất tại: Trung Quốc' ELSE specs END,
  description = CASE WHEN description='Logitech MX Anywhere 3s hỗ trợ kết nối Bluetooth LE, Logi Bolt và độ nhạy 8000 DPI. Khi làm việc với nhiều cửa sổ, bạn có thể chỉnh tốc độ con trỏ để giảm quãng đường di chuột trên bàn.' THEN 'Logitech MX Anywhere 3s hỗ trợ kết nối Bluetooth LE, Logi Bolt và độ nhạy 8000 DPI. Khi làm việc với nhiều cửa sổ, bạn có thể chỉnh tốc độ con trỏ để giảm quãng đường di chuột trên bàn.

Độ nhạy cao giúp đi hết chiều ngang màn hình với ít chuyển động tay hơn. Khi chỉnh ảnh hoặc chọn các ô nhỏ trong bảng tính, bạn có thể hạ tốc độ con trỏ để tăng độ chính xác.' ELSE description END
WHERE id=498 AND sku='AK-498';

UPDATE products SET
  image = CASE WHEN image='/catalog/499-1.webp' AND gallery='/catalog/499-2.webp,/catalog/499-3.webp' THEN '/catalog/499-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/499-1.webp' AND gallery='/catalog/499-2.webp,/catalog/499-3.webp' THEN '/catalog/499-2.webp,/catalog/499-3.webp,/catalog/views/499-4.webp,/catalog/views/499-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Cảm biến: Advanced Optical;Độ nhạy: 4000 DPI;Kết nối: Bluetooth;Số nút bấm: 3;Khối lượng: 73.8 g (bao gồm hộp);Ứng dụng điều khiển: Logi Options+;Loại pin: 1 viên pin AA;Tương thích: Windows' THEN 'Cảm biến: Advanced Optical;Độ nhạy: 4000 DPI;Kết nối: Bluetooth;Số nút bấm: 3;Khối lượng: 73.8 g (bao gồm hộp);Ứng dụng điều khiển: Logi Options+;Loại pin: 1 viên pin AA;Tương thích: Windows;Tính năng đặc biệt: Silent;Sản xuất tại: Trung Quốc' ELSE specs END,
  description = CASE WHEN description='Logitech M240 hỗ trợ kết nối Bluetooth và độ nhạy 4000 DPI. Khi làm việc với nhiều cửa sổ, bạn có thể chỉnh tốc độ con trỏ để giảm quãng đường di chuột trên bàn.' THEN 'Logitech M240 hỗ trợ kết nối Bluetooth và độ nhạy 4000 DPI. Khi làm việc với nhiều cửa sổ, bạn có thể chỉnh tốc độ con trỏ để giảm quãng đường di chuột trên bàn.

Độ nhạy cao giúp đi hết chiều ngang màn hình với ít chuyển động tay hơn. Khi chỉnh ảnh hoặc chọn các ô nhỏ trong bảng tính, bạn có thể hạ tốc độ con trỏ để tăng độ chính xác.' ELSE description END
WHERE id=499 AND sku='AK-499';

UPDATE products SET
  image = CASE WHEN image='/catalog/500-1.webp' AND gallery='/catalog/500-2.webp,/catalog/500-3.webp' THEN '/catalog/500-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/500-1.webp' AND gallery='/catalog/500-2.webp,/catalog/500-3.webp' THEN '/catalog/500-2.webp,/catalog/500-3.webp,/catalog/views/500-4.webp,/catalog/views/500-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Độ nhạy: 1200 - 2400 DPI;Kết nối: Bluetooth, Đầu thu USB Receiver;Số nút bấm: 5;Khối lượng: 60 g;Loại pin: 1 viên pin AA;Tương thích: Windows 7/8/10/11, macOS 10.4 trở lên;Loại chuột: Bluetooth, Không dây;Độ dài dây/Khoảng cách kết nối: 10 m' THEN 'Độ nhạy: 1200 - 2400 DPI;Kết nối: Bluetooth, Đầu thu USB Receiver;Số nút bấm: 5;Khối lượng: 60 g;Loại pin: 1 viên pin AA;Tương thích: Windows 7/8/10/11, macOS 10.4 trở lên;Loại chuột: Bluetooth, Không dây;Độ dài dây/Khoảng cách kết nối: 10 m;Tính năng đặc biệt: Silent;Sản xuất tại: Trung Quốc' ELSE specs END,
  description = CASE WHEN description='Rapoo B2W hỗ trợ kết nối Bluetooth, Đầu thu USB Receiver và độ nhạy 1200 - 2400 DPI. Khi làm việc với nhiều cửa sổ, bạn có thể chỉnh tốc độ con trỏ để giảm quãng đường di chuột trên bàn.' THEN 'Rapoo B2W hỗ trợ kết nối Bluetooth, Đầu thu USB Receiver và độ nhạy 1200 - 2400 DPI. Khi làm việc với nhiều cửa sổ, bạn có thể chỉnh tốc độ con trỏ để giảm quãng đường di chuột trên bàn.

Độ nhạy cao giúp đi hết chiều ngang màn hình với ít chuyển động tay hơn. Khi chỉnh ảnh hoặc chọn các ô nhỏ trong bảng tính, bạn có thể hạ tốc độ con trỏ để tăng độ chính xác.' ELSE description END
WHERE id=500 AND sku='AK-500';

UPDATE products SET
  image = CASE WHEN image='/catalog/501-1.webp' AND gallery='/catalog/501-2.webp,/catalog/501-3.webp' THEN '/catalog/501-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/501-1.webp' AND gallery='/catalog/501-2.webp,/catalog/501-3.webp' THEN '/catalog/501-2.webp,/catalog/501-3.webp,/catalog/views/501-4.webp,/catalog/views/501-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Kiểu bàn phím: Cỡ 75%;Kết nối: Bluetooth 5.1, USB 2.0 (Type - C sang Type - A), USB Receiver (đầu thu USB);Số phím: 82;Loại switch: Storm Switch;Chất liệu keycaps: PBT;Tương thích: Windows 11, macOS 10.11 trở lên;Đèn LED: RGB;Cổng sạc: USB Type-C;Pin: Li-ion;Phần mềm hỗ trợ: Armoury Crate;Kích thước Khối lượng: Dài 32 cm - Rộng 13.62 cm - Cao 4 cm - Nặng 1.6 kg;Sản xuất tại: Trung Quốc' THEN 'Kiểu bàn phím: Cỡ 75%;Kết nối: Bluetooth 5.1, USB 2.0 (Type - C sang Type - A), USB Receiver (đầu thu USB);Số phím: 82;Loại switch: Storm Switch;Chất liệu keycaps: PBT;Tương thích: Windows 11, macOS 10.11 trở lên;Đèn LED: RGB;Cổng sạc: USB Type-C;Pin: Li-ion;Phần mềm hỗ trợ: Armoury Crate;Kích thước Khối lượng: Dài 32 cm - Rộng 13.62 cm - Cao 4 cm - Nặng 1.6 kg;Sản xuất tại: Trung Quốc;Các phím đặc biệt: Núm điều chỉnh 3 chiều;Thời gian sạc đầy: Khoảng 2 giờ;Thời gian sử dụng: Khoảng 200 giờ khi tắt đèn RGB và Khoảng 80–100 giờ khi bật RGB ở mức trung bình;Tính năng khác: Màn hình OLED hiển thị thông tin hệ thống hoặc tùy chỉnh' ELSE specs END,
  description = CASE WHEN description='ASUS ROG Azoth X M704 Storm có 82 phím và hỗ trợ kết nối Bluetooth 5.1, USB 2.0 (Type - C sang Type - A), USB Receiver (đầu thu USB). Hãy cân đối khoảng trống cho chuột với nhu cầu sử dụng cụm phím số khi bố trí góc làm việc.' THEN 'ASUS ROG Azoth X M704 Storm có 82 phím và hỗ trợ kết nối Bluetooth 5.1, USB 2.0 (Type - C sang Type - A), USB Receiver (đầu thu USB). Hãy cân đối khoảng trống cho chuột với nhu cầu sử dụng cụm phím số khi bố trí góc làm việc.

Hãy căn phần phím chữ theo tâm màn hình và chừa khoảng trống bên tay dùng chuột. Nếu thường xuyên nhập số liệu, kiểm tra vị trí cụm phím số và các phím điều hướng trước khi chọn.' ELSE description END
WHERE id=501 AND sku='AK-501';

UPDATE products SET
  image = CASE WHEN image='/catalog/502-1.webp' AND gallery='/catalog/502-2.webp,/catalog/502-3.webp' THEN '/catalog/502-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/502-1.webp' AND gallery='/catalog/502-2.webp,/catalog/502-3.webp' THEN '/catalog/502-3.webp,/catalog/views/502-3.webp,/catalog/views/502-4.webp,/catalog/views/502-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Kiểu bàn phím: Full size;Kết nối: Bluetooth;Số phím: 108;Chất liệu keycaps: 70% nhựa tái chế;Tương thích: Windows, iOS;Cổng sạc: Năng lượng mặt trời;Phần mềm hỗ trợ: Logi Options +;Kích thước Khối lượng: Dài 43 cm - Rộng 14.29 cm - Cao 02.02 cm - Nặng 700 g;Sản xuất tại: Trung Quốc' THEN 'Kiểu bàn phím: Full size;Kết nối: Bluetooth;Số phím: 108;Chất liệu keycaps: 70% nhựa tái chế;Tương thích: Windows, iOS;Cổng sạc: Năng lượng mặt trời;Phần mềm hỗ trợ: Logi Options +;Kích thước Khối lượng: Dài 43 cm - Rộng 14.29 cm - Cao 02.02 cm - Nặng 700 g;Sản xuất tại: Trung Quốc;Thời gian sử dụng: 4 tháng (điều kiện tối hoàn toàn);Tính năng khác: Tự sạc bằng năng lượng mặt trời tái tạo và ánh sáng nhân tạo có sẵn' ELSE specs END,
  description = CASE WHEN description='Logitech Signature Slim Solar K980 có 108 phím và hỗ trợ kết nối Bluetooth. Hãy cân đối khoảng trống cho chuột với nhu cầu sử dụng cụm phím số khi bố trí góc làm việc.' THEN 'Logitech Signature Slim Solar K980 có 108 phím và hỗ trợ kết nối Bluetooth. Hãy cân đối khoảng trống cho chuột với nhu cầu sử dụng cụm phím số khi bố trí góc làm việc.

Hãy căn phần phím chữ theo tâm màn hình và chừa khoảng trống bên tay dùng chuột. Nếu thường xuyên nhập số liệu, kiểm tra vị trí cụm phím số và các phím điều hướng trước khi chọn.' ELSE description END
WHERE id=502 AND sku='AK-502';

UPDATE products SET
  image = CASE WHEN image='/catalog/503-1.webp' AND gallery='/catalog/503-2.webp,/catalog/503-3.webp' THEN '/catalog/503-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/503-1.webp' AND gallery='/catalog/503-2.webp,/catalog/503-3.webp' THEN '/catalog/503-2.webp,/catalog/views/503-3.webp,/catalog/views/503-4.webp,/catalog/views/503-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Kết nối: Dây cắm USB;Số phím: 97;Loại switch: Red Switch;Chất liệu keycaps: ABS;Tương thích: Chrome OS, Windows;Đèn LED: RGB;Kích thước Khối lượng: Dài 38 cm - Rộng 15.3 cm - Cao 3.8 cm - Nặng 1008g;Sản xuất tại: Trung Quốc' THEN 'Kết nối: Dây cắm USB;Số phím: 97;Loại switch: Red Switch;Chất liệu keycaps: ABS;Tương thích: Chrome OS, Windows;Đèn LED: RGB;Kích thước Khối lượng: Dài 38 cm - Rộng 15.3 cm - Cao 3.8 cm - Nặng 1008g;Sản xuất tại: Trung Quốc;Định dạng: 97 phím có cụm số' ELSE specs END,
  description = CASE WHEN description='ASUS TUF Gaming K3 Gen II có 97 phím và hỗ trợ kết nối Dây cắm USB. Hãy cân đối khoảng trống cho chuột với nhu cầu sử dụng cụm phím số khi bố trí góc làm việc.' THEN 'ASUS TUF Gaming K3 Gen II có 97 phím và hỗ trợ kết nối Dây cắm USB. Hãy cân đối khoảng trống cho chuột với nhu cầu sử dụng cụm phím số khi bố trí góc làm việc.

Hãy căn phần phím chữ theo tâm màn hình và chừa khoảng trống bên tay dùng chuột. Nếu thường xuyên nhập số liệu, kiểm tra vị trí cụm phím số và các phím điều hướng trước khi chọn.' ELSE description END
WHERE id=503 AND sku='AK-503';

UPDATE products SET
  image = CASE WHEN image='/catalog/504-1.webp' AND gallery='/catalog/504-2.webp,/catalog/504-3.webp' THEN '/catalog/504-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/504-1.webp' AND gallery='/catalog/504-2.webp,/catalog/504-3.webp' THEN '/catalog/504-3.webp,/catalog/views/504-3.webp,/catalog/views/504-4.webp,/catalog/views/504-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Kiểu bàn phím: Full size;Kết nối: Dây cắm USB;Số phím: 104;Tương thích: Windows;Đèn LED: RGB;Phần mềm hỗ trợ: Armoury Crate;Kích thước Khối lượng: Không - Không - Không - Nặng 810 g (bàn phím);Sản xuất tại: Trung Quốc' THEN 'Kiểu bàn phím: Full size;Kết nối: Dây cắm USB;Số phím: 104;Tương thích: Windows;Đèn LED: RGB;Phần mềm hỗ trợ: Armoury Crate;Sản xuất tại: Trung Quốc;Khối lượng: 810 g;Điều chỉnh âm lượng: Núm xoay' ELSE specs END,
  description = CASE WHEN description='ASUS TUF Gaming K1 có 104 phím và hỗ trợ kết nối Dây cắm USB. Hãy cân đối khoảng trống cho chuột với nhu cầu sử dụng cụm phím số khi bố trí góc làm việc.' THEN 'ASUS TUF Gaming K1 có 104 phím và hỗ trợ kết nối Dây cắm USB. Hãy cân đối khoảng trống cho chuột với nhu cầu sử dụng cụm phím số khi bố trí góc làm việc.

Hãy căn phần phím chữ theo tâm màn hình và chừa khoảng trống bên tay dùng chuột. Nếu thường xuyên nhập số liệu, kiểm tra vị trí cụm phím số và các phím điều hướng trước khi chọn.' ELSE description END
WHERE id=504 AND sku='AK-504';

UPDATE products SET
  image = CASE WHEN image='/catalog/505-1.webp' AND gallery='/catalog/505-2.webp,/catalog/505-3.webp' THEN '/catalog/505-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/505-1.webp' AND gallery='/catalog/505-2.webp,/catalog/505-3.webp' THEN '/catalog/505-2.webp,/catalog/505-3.webp,/catalog/views/505-4.webp,/catalog/views/505-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Kiểu bàn phím: Cỡ 60%;Kết nối: Kết nối có dây qua cổng Type-C;Số phím: 61;Loại switch: Glare Magnetic;Chất liệu keycaps: PBT;Tương thích: Linux, Windows;Đèn LED: RGB;Phần mềm hỗ trợ: MonsGeek Driver;Kích thước Khối lượng: Dài 29 cm - Rộng 10.2 cm - Cao 5.2 cm - Nặng 850 g;Sản xuất tại: Trung Quốc' THEN 'Kiểu bàn phím: Cỡ 60%;Kết nối: Kết nối có dây qua cổng Type-C;Số phím: 61;Loại switch: Glare Magnetic;Chất liệu keycaps: PBT;Tương thích: Linux, Windows;Đèn LED: RGB;Phần mềm hỗ trợ: MonsGeek Driver;Kích thước Khối lượng: Dài 29 cm - Rộng 10.2 cm - Cao 5.2 cm - Nặng 850 g;Sản xuất tại: Trung Quốc' ELSE specs END,
  description = CASE WHEN description='Akko FUN60 Pro SP có 61 phím và hỗ trợ kết nối Kết nối có dây qua cổng Type-C. Hãy cân đối khoảng trống cho chuột với nhu cầu sử dụng cụm phím số khi bố trí góc làm việc.' THEN 'Akko FUN60 Pro SP có 61 phím và hỗ trợ kết nối Kết nối có dây qua cổng Type-C. Hãy cân đối khoảng trống cho chuột với nhu cầu sử dụng cụm phím số khi bố trí góc làm việc.

Hãy căn phần phím chữ theo tâm màn hình và chừa khoảng trống bên tay dùng chuột. Nếu thường xuyên nhập số liệu, kiểm tra vị trí cụm phím số và các phím điều hướng trước khi chọn.' ELSE description END
WHERE id=505 AND sku='AK-505';

UPDATE products SET
  image = CASE WHEN image='/catalog/506-1.webp' AND gallery='/catalog/506-2.webp,/catalog/506-3.webp' THEN '/catalog/506-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/506-1.webp' AND gallery='/catalog/506-2.webp,/catalog/506-3.webp' THEN '/catalog/506-2.webp,/catalog/views/506-3.webp,/catalog/views/506-4.webp,/catalog/views/506-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Kiểu bàn phím: Tenkeyless (Rút gọn);Kết nối: Bluetooth, Kết nối có dây qua cổng Type-C, USB Receiver (đầu thu USB);Số phím: 87;Loại switch: Razer Mechanical Switches Gen-3 (Tactile);Chất liệu keycaps: ABS Doubleshot;Tương thích: Linux, Windows;Đèn LED: Razer Chroma RGB;Cổng sạc: USB Type-C;Phần mềm hỗ trợ: Razer Synapse;Kích thước Khối lượng: Dài 36 cm - Rộng 15.36 cm - Cao 4.35 cm - Nặng 974.3 g;Sản xuất tại: Trung Quốc' THEN 'Kiểu bàn phím: Tenkeyless (Rút gọn);Kết nối: Bluetooth, Kết nối có dây qua cổng Type-C, USB Receiver (đầu thu USB);Số phím: 87;Loại switch: Razer Mechanical Switches Gen-3 (Tactile);Chất liệu keycaps: ABS Doubleshot;Tương thích: Linux, Windows;Đèn LED: Razer Chroma RGB;Cổng sạc: USB Type-C;Phần mềm hỗ trợ: Razer Synapse;Kích thước Khối lượng: Dài 36 cm - Rộng 15.36 cm - Cao 4.35 cm - Nặng 974.3 g;Sản xuất tại: Trung Quốc;Thời gian sạc đầy: 3 giờ;Thời gian sử dụng: Khoảng 60 ngày (Không bật đèn RGB)' ELSE specs END,
  description = CASE WHEN description='Razer BlackWidow V4 TKL HyperSpeed có 87 phím và hỗ trợ kết nối Bluetooth, Kết nối có dây qua cổng Type-C, USB Receiver (đầu thu USB). Hãy cân đối khoảng trống cho chuột với nhu cầu sử dụng cụm phím số khi bố trí góc làm việc.' THEN 'Razer BlackWidow V4 TKL HyperSpeed có 87 phím và hỗ trợ kết nối Bluetooth, Kết nối có dây qua cổng Type-C, USB Receiver (đầu thu USB). Hãy cân đối khoảng trống cho chuột với nhu cầu sử dụng cụm phím số khi bố trí góc làm việc.

Hãy căn phần phím chữ theo tâm màn hình và chừa khoảng trống bên tay dùng chuột. Nếu thường xuyên nhập số liệu, kiểm tra vị trí cụm phím số và các phím điều hướng trước khi chọn.' ELSE description END
WHERE id=506 AND sku='AK-506';

UPDATE products SET
  image = CASE WHEN image='/catalog/507-1.webp' AND gallery='/catalog/507-2.webp,/catalog/507-3.webp' THEN '/catalog/507-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/507-1.webp' AND gallery='/catalog/507-2.webp,/catalog/507-3.webp' THEN '/catalog/507-2.webp,/catalog/views/507-3.webp,/catalog/views/507-4.webp,/catalog/views/507-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Công suất: 45W;Cổng: USB-C;Dung lượng pin: 10000 mAh;Thời gian sạc đầy pin: 3 - 4 giờ (dùng Adapter PD 30W);Nguồn ra: Sạc không dây: 25W Max, Type C: 5V - 3A, 9V - 3A, 15V - 3A, 20V - 2.25A (Max 45W);Nguồn vào: Type C: 5V - 3A, 9V - 3A, 12V - 3A, 15V - 3A, 20V - 2.25A (Max 45W);Kích thước: Dài 10.4 cm x Rộng 7.1 cm x Cao 1.8 cm;Khối lượng: 220g' THEN 'Công suất: 45W;Cổng: USB-C;Dung lượng pin: 10000 mAh;Thời gian sạc đầy pin: 3 - 4 giờ (dùng Adapter PD 30W);Nguồn ra: Sạc không dây: 25W Max, Type C: 5V - 3A, 9V - 3A, 15V - 3A, 20V - 2.25A (Max 45W);Nguồn vào: Type C: 5V - 3A, 9V - 3A, 12V - 3A, 15V - 3A, 20V - 2.25A (Max 45W);Kích thước: Dài 10.4 cm x Rộng 7.1 cm x Cao 1.8 cm;Khối lượng: 220g;Sản xuất tại: Trung Quốc' ELSE specs END,
  description = CASE WHEN description='Anker MagGo 2 Pro A110R 10000mAh 45W mang theo nguồn điện dự phòng 10000 mAh cho những ngày di chuyển dài. Cổng USB-C hỗ trợ sạc với công suất công bố 45W. Công suất thực tế còn phụ thuộc vào dây cáp và thiết bị nhận.' THEN 'Anker MagGo 2 Pro A110R 10000mAh 45W mang theo nguồn điện dự phòng 10000 mAh cho những ngày di chuyển dài. Cổng USB-C hỗ trợ sạc với công suất công bố 45W. Công suất thực tế còn phụ thuộc vào dây cáp và thiết bị nhận.

Dung lượng ghi trên pin được đo tại điện áp của lõi pin. Khi sạc điện thoại qua USB, quá trình chuyển đổi điện áp tiêu hao một phần năng lượng. Số lần sạc còn thay đổi theo mức sử dụng điện thoại trong lúc cắm dây.' ELSE description END
WHERE id=507 AND sku='AK-507';

UPDATE products SET
  image = CASE WHEN image='/catalog/508-1.webp' AND gallery='/catalog/508-2.webp,/catalog/508-3.webp' THEN '/catalog/508-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/508-1.webp' AND gallery='/catalog/508-2.webp,/catalog/508-3.webp' THEN '/catalog/508-2.webp,/catalog/views/508-3.webp,/catalog/views/508-4.webp,/catalog/views/508-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Công suất: 45W;Cổng: USB-C;Dung lượng pin: 10000 mAh;Hiệu suất sạc: 60%;Lõi pin: Li-Ion;Công nghệ/Tiện ích: Chứng nhận CE, Màn hình TFT hiển thị, Power Delivery, Quick Charge 3.0;Thời gian sạc đầy pin: Khoảng 3 - 4 giờ;Nguồn vào: Type C: 5V - 3A, 12V - 2.91A, 15V - 2.33A (Max 35W)' THEN 'Công suất: 45W;Cổng: USB-C;Dung lượng pin: 10000 mAh;Hiệu suất sạc: 60%;Lõi pin: Li-Ion;Công nghệ/Tiện ích: Chứng nhận CE, Màn hình TFT hiển thị, Power Delivery, Quick Charge 3.0;Thời gian sạc đầy pin: Khoảng 3 - 4 giờ;Nguồn vào: Type C: 5V - 3A, 12V - 2.91A, 15V - 2.33A (Max 35W);Kích thước: Dài 10.9 cm - Rộng 5.58 cm - Dày 2.55 cm;Khối lượng: 250g;Sản xuất tại: Trung Quốc' ELSE specs END,
  description = CASE WHEN description='Ugreen PB610 10000mAh 45W mang theo nguồn điện dự phòng 10000 mAh cho những ngày di chuyển dài. Cổng USB-C hỗ trợ sạc với công suất công bố 45W. Công suất thực tế còn phụ thuộc vào dây cáp và thiết bị nhận.' THEN 'Ugreen PB610 10000mAh 45W mang theo nguồn điện dự phòng 10000 mAh cho những ngày di chuyển dài. Cổng USB-C hỗ trợ sạc với công suất công bố 45W. Công suất thực tế còn phụ thuộc vào dây cáp và thiết bị nhận.

Dung lượng ghi trên pin được đo tại điện áp của lõi pin. Khi sạc điện thoại qua USB, quá trình chuyển đổi điện áp tiêu hao một phần năng lượng. Số lần sạc còn thay đổi theo mức sử dụng điện thoại trong lúc cắm dây.' ELSE description END
WHERE id=508 AND sku='AK-508';

UPDATE products SET
  image = CASE WHEN image='/catalog/509-1.webp' AND gallery='/catalog/509-2.webp,/catalog/509-3.webp' THEN '/catalog/509-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/509-1.webp' AND gallery='/catalog/509-2.webp,/catalog/509-3.webp' THEN '/catalog/509-2.webp,/catalog/views/509-3.webp,/catalog/views/509-4.webp,/catalog/views/509-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Công suất: 20W;Cổng: USB-C;Dung lượng pin: 10000 mAh;Hiệu suất sạc: 65 - 70%;Lõi pin: Li-Polymer;Công nghệ/Tiện ích: Power Delivery;Thời gian sạc đầy pin: Sạc khoảng 3 - 4 tiếng;Nguồn ra: Type-C output: 5V⎓3A 9V⎓2.22A 12V⎓1.67A (PD20W), Wireless charging output: 5W/7.5W/10W/15W' THEN 'Công suất: 20W;Cổng: USB-C;Dung lượng pin: 10000 mAh;Hiệu suất sạc: 65 - 70%;Lõi pin: Li-Polymer;Công nghệ/Tiện ích: Power Delivery;Thời gian sạc đầy pin: Sạc khoảng 3 - 4 tiếng;Nguồn ra: Type-C output: 5V⎓3A 9V⎓2.22A 12V⎓1.67A (PD20W), Wireless charging output: 5W/7.5W/10W/15W;Kích thước: Dày 1.6 cm - Rộng 6.75 cm - Dài 10.35 cm;Sản xuất tại: Trung Quốc' ELSE specs END,
  description = CASE WHEN description='Xmobile TFT PY015 10000mAh 20W mang theo nguồn điện dự phòng 10000 mAh cho những ngày di chuyển dài. Cổng USB-C hỗ trợ sạc với công suất công bố 20W. Công suất thực tế còn phụ thuộc vào dây cáp và thiết bị nhận.' THEN 'Xmobile TFT PY015 10000mAh 20W mang theo nguồn điện dự phòng 10000 mAh cho những ngày di chuyển dài. Cổng USB-C hỗ trợ sạc với công suất công bố 20W. Công suất thực tế còn phụ thuộc vào dây cáp và thiết bị nhận.

Dung lượng ghi trên pin được đo tại điện áp của lõi pin. Khi sạc điện thoại qua USB, quá trình chuyển đổi điện áp tiêu hao một phần năng lượng. Số lần sạc còn thay đổi theo mức sử dụng điện thoại trong lúc cắm dây.' ELSE description END
WHERE id=509 AND sku='AK-509';

UPDATE products SET
  image = CASE WHEN image='/catalog/510-1.webp' AND gallery='/catalog/510-2.webp,/catalog/510-3.webp' THEN '/catalog/510-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/510-1.webp' AND gallery='/catalog/510-2.webp,/catalog/510-3.webp' THEN '/catalog/510-2.webp,/catalog/views/510-3.webp,/catalog/views/510-4.webp,/catalog/views/510-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Công suất: 45W;Cổng: USB-C;Dung lượng pin: 20000 mAh;Hiệu suất sạc: 60%;Lõi pin: Li-Ion;Thời gian sạc đầy pin: 5 giờ (dùng Adapter 3A);Kích thước: Dày 3 cm - Rộng 6.8 cm - Dài 12.2 cm;Khối lượng: 350g' THEN 'Công suất: 45W;Cổng: USB-C;Dung lượng pin: 20000 mAh;Hiệu suất sạc: 60%;Lõi pin: Li-Ion;Thời gian sạc đầy pin: 5 giờ (dùng Adapter 3A);Kích thước: Dày 3 cm - Rộng 6.8 cm - Dài 12.2 cm;Khối lượng: 350g;Sản xuất tại: Trung Quốc' ELSE specs END,
  description = CASE WHEN description='Baseus Qpow 3 Ultra 20000mAh 45W mang theo nguồn điện dự phòng 20000 mAh cho những ngày di chuyển dài. Cổng USB-C hỗ trợ sạc với công suất công bố 45W. Công suất thực tế còn phụ thuộc vào dây cáp và thiết bị nhận.' THEN 'Baseus Qpow 3 Ultra 20000mAh 45W mang theo nguồn điện dự phòng 20000 mAh cho những ngày di chuyển dài. Cổng USB-C hỗ trợ sạc với công suất công bố 45W. Công suất thực tế còn phụ thuộc vào dây cáp và thiết bị nhận.

Dung lượng ghi trên pin được đo tại điện áp của lõi pin. Khi sạc điện thoại qua USB, quá trình chuyển đổi điện áp tiêu hao một phần năng lượng. Số lần sạc còn thay đổi theo mức sử dụng điện thoại trong lúc cắm dây.' ELSE description END
WHERE id=510 AND sku='AK-510';

UPDATE products SET
  image = CASE WHEN image='/catalog/511-1.webp' AND gallery='/catalog/511-2.webp,/catalog/511-3.webp' THEN '/catalog/511-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/511-1.webp' AND gallery='/catalog/511-2.webp,/catalog/511-3.webp' THEN '/catalog/511-2.webp,/catalog/views/511-3.webp,/catalog/views/511-4.webp,/catalog/views/511-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Công suất: 55W;Cổng: USB-C;Dung lượng pin: 10000 mAh;Hiệu suất sạc: 56%;Lõi pin: Li-Ion;Thời gian sạc đầy pin: Khoảng 2 giờ (dùng Adapter 45W);Nguồn vào: Type C: 5V - 3A, 9V - 3A, 12V - 2.92A, 15V - 2.33A (Max 35W);Kích thước: Dày 3.35 cm - Rộng 5.05 cm - Dài 9.03 cm' THEN 'Công suất: 55W;Cổng: USB-C;Dung lượng pin: 10000 mAh;Hiệu suất sạc: 56%;Lõi pin: Li-Ion;Thời gian sạc đầy pin: Khoảng 2 giờ (dùng Adapter 45W);Nguồn vào: Type C: 5V - 3A, 9V - 3A, 12V - 2.92A, 15V - 2.33A (Max 35W);Kích thước: Dày 3.35 cm - Rộng 5.05 cm - Dài 9.03 cm;Khối lượng: 325g;Sản xuất tại: Trung Quốc' ELSE specs END,
  description = CASE WHEN description='Ugreen PB727 10000mAh 55W mang theo nguồn điện dự phòng 10000 mAh cho những ngày di chuyển dài. Cổng USB-C hỗ trợ sạc với công suất công bố 55W. Công suất thực tế còn phụ thuộc vào dây cáp và thiết bị nhận.' THEN 'Ugreen PB727 10000mAh 55W mang theo nguồn điện dự phòng 10000 mAh cho những ngày di chuyển dài. Cổng USB-C hỗ trợ sạc với công suất công bố 55W. Công suất thực tế còn phụ thuộc vào dây cáp và thiết bị nhận.

Dung lượng ghi trên pin được đo tại điện áp của lõi pin. Khi sạc điện thoại qua USB, quá trình chuyển đổi điện áp tiêu hao một phần năng lượng. Số lần sạc còn thay đổi theo mức sử dụng điện thoại trong lúc cắm dây.' ELSE description END
WHERE id=511 AND sku='AK-511';

UPDATE products SET
  image = CASE WHEN image='/catalog/512-1.webp' AND gallery='/catalog/512-2.webp,/catalog/512-3.webp' THEN '/catalog/512-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/512-1.webp' AND gallery='/catalog/512-2.webp,/catalog/512-3.webp' THEN '/catalog/512-2.webp,/catalog/512-3.webp,/catalog/views/512-4.webp,/catalog/views/512-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Công suất: 165W;Cổng: USB-C;Dung lượng pin: 25000 mAh;Hiệu suất sạc: 60%;Lõi pin: Li-Ion;Thời gian sạc đầy pin: 3 giờ (dùng Adapter 65W);Nguồn vào: Type C: 5V - 3A, 9V - 2.22A, 12V - 1.5A, 15V - 3A, 20V - 5A (Max 100W);Kích thước: Dày 4.9 cm - Rộng 5.4 cm - Dài 15.7 cm' THEN 'Công suất: 165W;Cổng: USB-C;Dung lượng pin: 25000 mAh;Hiệu suất sạc: 60%;Lõi pin: Li-Ion;Thời gian sạc đầy pin: 3 giờ (dùng Adapter 65W);Nguồn vào: Type C: 5V - 3A, 9V - 2.22A, 12V - 1.5A, 15V - 3A, 20V - 5A (Max 100W);Kích thước: Dày 4.9 cm - Rộng 5.4 cm - Dài 15.7 cm;Khối lượng: 555g;Sản xuất tại: Trung Quốc' ELSE specs END,
  description = CASE WHEN description='Anker Zolo A1695 25000mAh 165W mang theo nguồn điện dự phòng 25000 mAh cho những ngày di chuyển dài. Cổng USB-C hỗ trợ sạc với công suất công bố 165W. Công suất thực tế còn phụ thuộc vào dây cáp và thiết bị nhận.' THEN 'Anker Zolo A1695 25000mAh 165W mang theo nguồn điện dự phòng 25000 mAh cho những ngày di chuyển dài. Cổng USB-C hỗ trợ sạc với công suất công bố 165W. Công suất thực tế còn phụ thuộc vào dây cáp và thiết bị nhận.

Dung lượng ghi trên pin được đo tại điện áp của lõi pin. Khi sạc điện thoại qua USB, quá trình chuyển đổi điện áp tiêu hao một phần năng lượng. Số lần sạc còn thay đổi theo mức sử dụng điện thoại trong lúc cắm dây.' ELSE description END
WHERE id=512 AND sku='AK-512';

UPDATE products SET
  image = CASE WHEN image='/catalog/513-1.webp' AND gallery='/catalog/513-2.webp,/catalog/513-3.webp' THEN '/catalog/513-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/513-1.webp' AND gallery='/catalog/513-2.webp,/catalog/513-3.webp' THEN '/catalog/513-2.webp,/catalog/views/513-3.webp,/catalog/views/513-4.webp,/catalog/views/513-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Cảm biến: CMOS 1/2,3 inch;Độ phân giải: 20,3 MP;Tiêu cự tương đương: 24–960 mm;Khẩu độ: f/3.3–6.9;Video: 4K;Loại ống kính: Zoom quang 40×;Dòng máy: PowerShot' THEN 'Cảm biến: CMOS 1/2,3 inch;Độ phân giải: 20,3 MP;Tiêu cự tương đương: 24–960 mm;Khẩu độ: f/3.3–6.9;Video: 4K;Loại ống kính: Zoom quang 40×;Dòng máy: PowerShot;Màn hình: LCD 3 inch lật 180°;Kết nối: Wi-Fi, Bluetooth;Khối lượng: Khoảng 299 g' ELSE specs END,
  description = CASE WHEN description='Canon PowerShot SX740 HS kết hợp cảm biến CMOS 1/2,3 inch với độ phân giải 20,3 MP. Tiêu cự tương đương 24–960 mm là cơ sở để bạn ước lượng góc nhìn khi chụp đường phố, chân dung hoặc phong cảnh.' THEN 'Canon PowerShot SX740 HS kết hợp cảm biến CMOS 1/2,3 inch với độ phân giải 20,3 MP. Tiêu cự tương đương 24–960 mm là cơ sở để bạn ước lượng góc nhìn khi chụp đường phố, chân dung hoặc phong cảnh.

Khi chụp chân dung, hãy thử tăng khoảng cách với hậu cảnh để chủ thể nổi bật hơn. Với ảnh phong cảnh, kiểm tra cả bốn góc khung hình trước khi bấm máy để loại bỏ các chi tiết gây phân tâm.' ELSE description END
WHERE id=513 AND sku='AK-513';

UPDATE products SET
  image = CASE WHEN image='/catalog/514-1.webp' AND gallery='/catalog/514-2.webp,/catalog/514-3.webp' THEN '/catalog/514-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/514-1.webp' AND gallery='/catalog/514-2.webp,/catalog/514-3.webp' THEN '/catalog/514-3.webp,/catalog/views/514-3.webp,/catalog/views/514-4.webp,/catalog/views/514-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Cảm biến: CMOS 1/2,3 inch;Độ phân giải: 12 MP;Tiêu cự tương đương: 25–100 mm;Khẩu độ: f/2–4.9;Video: 4K;Loại ống kính: Zoom quang 4×;Dòng máy: Tough' THEN 'Cảm biến: CMOS 1/2,3 inch;Độ phân giải: 12 MP;Tiêu cự tương đương: 25–100 mm;Khẩu độ: f/2–4.9;Video: 4K;Loại ống kính: Zoom quang 4×;Dòng máy: Tough;Màn hình: LCD 3 inch;Chống nước: 15 m;Định vị: GPS' ELSE specs END,
  description = CASE WHEN description='OM System Tough TG-7 kết hợp cảm biến CMOS 1/2,3 inch với độ phân giải 12 MP. Tiêu cự tương đương 25–100 mm là cơ sở để bạn ước lượng góc nhìn khi chụp đường phố, chân dung hoặc phong cảnh.' THEN 'OM System Tough TG-7 kết hợp cảm biến CMOS 1/2,3 inch với độ phân giải 12 MP. Tiêu cự tương đương 25–100 mm là cơ sở để bạn ước lượng góc nhìn khi chụp đường phố, chân dung hoặc phong cảnh.

Khi chụp chân dung, hãy thử tăng khoảng cách với hậu cảnh để chủ thể nổi bật hơn. Với ảnh phong cảnh, kiểm tra cả bốn góc khung hình trước khi bấm máy để loại bỏ các chi tiết gây phân tâm.' ELSE description END
WHERE id=514 AND sku='AK-514';

UPDATE products SET
  image = CASE WHEN image='/catalog/515-1.webp' AND gallery='/catalog/515-2.webp,/catalog/515-3.webp' THEN '/catalog/515-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/515-1.webp' AND gallery='/catalog/515-2.webp,/catalog/515-3.webp' THEN '/catalog/515-2.webp,/catalog/515-3.webp,/catalog/views/515-4.webp,/catalog/views/515-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Cảm biến: CMOS APS-C;Độ phân giải: 25,74 MP;Tiêu cự tương đương: 28 mm;Khẩu độ: f/2.8;Video: Full HD;Loại ống kính: Tiêu cự cố định;Dòng máy: GR' THEN 'Cảm biến: CMOS APS-C;Độ phân giải: 25,74 MP;Tiêu cự tương đương: 28 mm;Khẩu độ: f/2.8;Video: Full HD;Loại ống kính: Tiêu cự cố định;Dòng máy: GR;Màn hình: LCD cảm ứng 3 inch;Tiêu cự thực: 18,3 mm;Bộ nhớ trong: Khoảng 53 GB' ELSE specs END,
  description = CASE WHEN description='Ricoh GR IV kết hợp cảm biến CMOS APS-C với độ phân giải 25,74 MP. Tiêu cự tương đương 28 mm là cơ sở để bạn ước lượng góc nhìn khi chụp đường phố, chân dung hoặc phong cảnh.' THEN 'Ricoh GR IV kết hợp cảm biến CMOS APS-C với độ phân giải 25,74 MP. Tiêu cự tương đương 28 mm là cơ sở để bạn ước lượng góc nhìn khi chụp đường phố, chân dung hoặc phong cảnh.

Khi chụp chân dung, hãy thử tăng khoảng cách với hậu cảnh để chủ thể nổi bật hơn. Với ảnh phong cảnh, kiểm tra cả bốn góc khung hình trước khi bấm máy để loại bỏ các chi tiết gây phân tâm.' ELSE description END
WHERE id=515 AND sku='AK-515';

UPDATE products SET
  image = CASE WHEN image='/catalog/516-1.webp' AND gallery='/catalog/516-2.webp,/catalog/516-3.webp' THEN '/catalog/516-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/516-1.webp' AND gallery='/catalog/516-2.webp,/catalog/516-3.webp' THEN '/catalog/516-2.webp,/catalog/516-3.webp,/catalog/views/516-4.webp,/catalog/views/516-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Cảm biến: CMOS 1 inch;Độ phân giải: 20,1 MP;Tiêu cự tương đương: 24–100 mm;Khẩu độ: f/1.8–2.8;Video: 4K;Loại ống kính: Zoom quang 4,2×;Dòng máy: PowerShot' THEN 'Cảm biến: CMOS 1 inch;Độ phân giải: 20,1 MP;Tiêu cự tương đương: 24–100 mm;Khẩu độ: f/1.8–2.8;Video: 4K;Loại ống kính: Zoom quang 4,2×;Dòng máy: PowerShot;Màn hình: LCD cảm ứng 3 inch;Kết nối: Wi-Fi, Bluetooth;Khối lượng: Khoảng 304 g' ELSE specs END,
  description = CASE WHEN description='Canon PowerShot G7 X Mark III kết hợp cảm biến CMOS 1 inch với độ phân giải 20,1 MP. Tiêu cự tương đương 24–100 mm là cơ sở để bạn ước lượng góc nhìn khi chụp đường phố, chân dung hoặc phong cảnh.' THEN 'Canon PowerShot G7 X Mark III kết hợp cảm biến CMOS 1 inch với độ phân giải 20,1 MP. Tiêu cự tương đương 24–100 mm là cơ sở để bạn ước lượng góc nhìn khi chụp đường phố, chân dung hoặc phong cảnh.

Khi chụp chân dung, hãy thử tăng khoảng cách với hậu cảnh để chủ thể nổi bật hơn. Với ảnh phong cảnh, kiểm tra cả bốn góc khung hình trước khi bấm máy để loại bỏ các chi tiết gây phân tâm.' ELSE description END
WHERE id=516 AND sku='AK-516';

UPDATE products SET
  image = CASE WHEN image='/catalog/517-1.webp' AND gallery='/catalog/517-2.webp,/catalog/517-3.webp' THEN '/catalog/517-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/517-1.webp' AND gallery='/catalog/517-2.webp,/catalog/517-3.webp' THEN '/catalog/517-3.webp,/catalog/views/517-3.webp,/catalog/views/517-4.webp,/catalog/views/517-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Cảm biến: Exmor RS 1 inch;Độ phân giải: 20,1 MP;Tiêu cự tương đương: 24–200 mm;Khẩu độ: f/2.8–4.5;Video: 4K;Loại ống kính: Zoom quang 8,3×;Dòng máy: RX100' THEN 'Cảm biến: Exmor RS 1 inch;Độ phân giải: 20,1 MP;Tiêu cự tương đương: 24–200 mm;Khẩu độ: f/2.8–4.5;Video: 4K;Loại ống kính: Zoom quang 8,3×;Dòng máy: RX100;Màn hình: LCD 3 inch;Kính ngắm: OLED;Khối lượng: Khoảng 302 g' ELSE specs END,
  description = CASE WHEN description='Sony Cyber-shot RX100 VII kết hợp cảm biến Exmor RS 1 inch với độ phân giải 20,1 MP. Tiêu cự tương đương 24–200 mm là cơ sở để bạn ước lượng góc nhìn khi chụp đường phố, chân dung hoặc phong cảnh.' THEN 'Sony Cyber-shot RX100 VII kết hợp cảm biến Exmor RS 1 inch với độ phân giải 20,1 MP. Tiêu cự tương đương 24–200 mm là cơ sở để bạn ước lượng góc nhìn khi chụp đường phố, chân dung hoặc phong cảnh.

Khi chụp chân dung, hãy thử tăng khoảng cách với hậu cảnh để chủ thể nổi bật hơn. Với ảnh phong cảnh, kiểm tra cả bốn góc khung hình trước khi bấm máy để loại bỏ các chi tiết gây phân tâm.' ELSE description END
WHERE id=517 AND sku='AK-517';

UPDATE products SET
  image = CASE WHEN image='/catalog/518-1.webp' AND gallery='/catalog/518-2.webp,/catalog/518-3.webp' THEN '/catalog/518-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/518-1.webp' AND gallery='/catalog/518-2.webp,/catalog/518-3.webp' THEN '/catalog/518-2.webp,/catalog/518-3.webp,/catalog/views/518-4.webp,/catalog/views/518-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Cảm biến: CMOS 1 inch;Độ phân giải: 17,74 MP;Tiêu cự tương đương: 32 mm;Khẩu độ: f/2.8;Video: 1440 × 1080;Loại ống kính: Tiêu cự cố định;Dòng máy: X half' THEN 'Cảm biến: CMOS 1 inch;Độ phân giải: 17,74 MP;Tiêu cự tương đương: 32 mm;Khẩu độ: f/2.8;Video: 1440 × 1080;Loại ống kính: Tiêu cự cố định;Dòng máy: X half;Màn hình: LCD 2,4 inch;Kính ngắm: Quang học;Khối lượng: Khoảng 240 g' ELSE specs END,
  description = CASE WHEN description='Fujifilm X half White kết hợp cảm biến CMOS 1 inch với độ phân giải 17,74 MP. Tiêu cự tương đương 32 mm là cơ sở để bạn ước lượng góc nhìn khi chụp đường phố, chân dung hoặc phong cảnh.' THEN 'Fujifilm X half White kết hợp cảm biến CMOS 1 inch với độ phân giải 17,74 MP. Tiêu cự tương đương 32 mm là cơ sở để bạn ước lượng góc nhìn khi chụp đường phố, chân dung hoặc phong cảnh.

Khi chụp chân dung, hãy thử tăng khoảng cách với hậu cảnh để chủ thể nổi bật hơn. Với ảnh phong cảnh, kiểm tra cả bốn góc khung hình trước khi bấm máy để loại bỏ các chi tiết gây phân tâm.' ELSE description END
WHERE id=518 AND sku='AK-518';

UPDATE products SET
  image = CASE WHEN image='/catalog/519-1.webp' AND gallery='/catalog/519-2.webp,/catalog/519-3.webp' THEN '/catalog/519-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/519-1.webp' AND gallery='/catalog/519-2.webp,/catalog/519-3.webp' THEN '/catalog/519-2.webp,/catalog/519-3.webp,/catalog/views/519-4.webp,/catalog/views/519-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Cảm biến: CMOS 1 inch;Video: 4K 120 fps quay chậm;Ổn định hình ảnh: Gimbal 3 trục;Kiểu máy: Cầm tay;Gói sản phẩm: Creator Combo;Lưu trữ mở rộng: microSD;Cổng kết nối: USB-C' THEN 'Cảm biến: CMOS 1 inch;Video: 4K 120 fps quay chậm;Ổn định hình ảnh: Gimbal 3 trục;Kiểu máy: Cầm tay;Gói sản phẩm: Creator Combo;Lưu trữ mở rộng: microSD;Cổng kết nối: USB-C;Trọng lượng: 179g;Khối lượng thân: 179 g' ELSE specs END,
  description = CASE WHEN description='DJI Osmo Pocket 3 Creator Combo sử dụng cảm biến CMOS 1 inch để ghi video 4K 120 fps quay chậm. Hệ thống Gimbal 3 trục giúp kiểm soát rung khi quay trong lúc di chuyển, phù hợp cho các đoạn phim du lịch và nhật ký cá nhân.' THEN 'DJI Osmo Pocket 3 Creator Combo sử dụng cảm biến CMOS 1 inch để ghi video 4K 120 fps quay chậm. Hệ thống Gimbal 3 trục giúp kiểm soát rung khi quay trong lúc di chuyển, phù hợp cho các đoạn phim du lịch và nhật ký cá nhân.

Tốc độ khung hình cao hữu ích cho các đoạn cần phát chậm. Hãy quay thử một đoạn ngắn để kiểm tra góc nhìn, độ ổn định và âm thanh trước khi bắt đầu một cảnh quay dài.' ELSE description END
WHERE id=519 AND sku='AK-519';

UPDATE products SET
  image = CASE WHEN image='/catalog/520-1.webp' AND gallery='/catalog/520-2.webp' THEN '/catalog/520-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/520-1.webp' AND gallery='/catalog/520-2.webp' THEN '/catalog/520-2.webp,/catalog/views/520-3.webp,/catalog/views/520-4.webp,/catalog/views/520-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Cảm biến: CMOS 1/1,7 inch;Video: 4K 120 fps;Ổn định hình ảnh: RockSteady;Kiểu máy: Camera hành động;Gói sản phẩm: Adventure Combo;Lưu trữ mở rộng: microSD;Cổng kết nối: USB-C' THEN 'Cảm biến: CMOS 1/1,7 inch;Video: 4K 120 fps;Ổn định hình ảnh: RockSteady;Kiểu máy: Camera hành động;Gói sản phẩm: Adventure Combo;Lưu trữ mở rộng: microSD;Cổng kết nối: USB-C;Khối lượng: 145g;Khẩu độ: f/2.8;Góc nhìn: 155°;Chống nước: 16m (không case bảo vệ)' ELSE specs END,
  description = CASE WHEN description='DJI Osmo Action 3 Adventure Combo sử dụng cảm biến CMOS 1/1,7 inch để ghi video 4K 120 fps. Hệ thống RockSteady giúp kiểm soát rung khi quay trong lúc di chuyển, phù hợp cho các đoạn phim du lịch và nhật ký cá nhân.' THEN 'DJI Osmo Action 3 Adventure Combo sử dụng cảm biến CMOS 1/1,7 inch để ghi video 4K 120 fps. Hệ thống RockSteady giúp kiểm soát rung khi quay trong lúc di chuyển, phù hợp cho các đoạn phim du lịch và nhật ký cá nhân.

Tốc độ khung hình cao hữu ích cho các đoạn cần phát chậm. Hãy quay thử một đoạn ngắn để kiểm tra góc nhìn, độ ổn định và âm thanh trước khi bắt đầu một cảnh quay dài.' ELSE description END
WHERE id=520 AND sku='AK-520';

UPDATE products SET
  image = CASE WHEN image='/catalog/521-1.webp' AND gallery='/catalog/521-2.webp,/catalog/521-3.webp' THEN '/catalog/521-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/521-1.webp' AND gallery='/catalog/521-2.webp,/catalog/521-3.webp' THEN '/catalog/521-2.webp,/catalog/views/521-3.webp,/catalog/views/521-4.webp,/catalog/views/521-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Cảm biến: Hai cảm biến toàn cảnh;Video: 8K 50 fps toàn cảnh;Ổn định hình ảnh: HorizonSteady;Kiểu máy: Camera 360°;Gói sản phẩm: Standard Combo;Lưu trữ mở rộng: microSD;Cổng kết nối: USB-C' THEN 'Cảm biến: Hai cảm biến toàn cảnh;Video: 8K 50 fps toàn cảnh;Ổn định hình ảnh: HorizonSteady;Kiểu máy: Camera 360°;Gói sản phẩm: Standard Combo;Lưu trữ mở rộng: microSD;Cổng kết nối: USB-C;Bộ nhớ khả dụng: 105 GB;Khối lượng: 183 g' ELSE specs END,
  description = CASE WHEN description='DJI Osmo 360 Standard Combo sử dụng cảm biến Hai cảm biến toàn cảnh để ghi video 8K 50 fps toàn cảnh. Hệ thống HorizonSteady giúp kiểm soát rung khi quay trong lúc di chuyển, phù hợp cho các đoạn phim du lịch và nhật ký cá nhân.' THEN 'DJI Osmo 360 Standard Combo sử dụng cảm biến Hai cảm biến toàn cảnh để ghi video 8K 50 fps toàn cảnh. Hệ thống HorizonSteady giúp kiểm soát rung khi quay trong lúc di chuyển, phù hợp cho các đoạn phim du lịch và nhật ký cá nhân.

Tốc độ khung hình cao hữu ích cho các đoạn cần phát chậm. Hãy quay thử một đoạn ngắn để kiểm tra góc nhìn, độ ổn định và âm thanh trước khi bắt đầu một cảnh quay dài.' ELSE description END
WHERE id=521 AND sku='AK-521';

UPDATE products SET
  image = CASE WHEN image='/catalog/522-1.webp' AND gallery='/catalog/522-2.webp,/catalog/522-3.webp' THEN '/catalog/522-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/522-1.webp' AND gallery='/catalog/522-2.webp,/catalog/522-3.webp' THEN '/catalog/522-3.webp,/catalog/views/522-3.webp,/catalog/views/522-4.webp,/catalog/views/522-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Cảm biến: CMOS 1/1,3 inch;Video: 4K 60 fps;Ổn định hình ảnh: RockSteady;Kiểu máy: Camera đeo người;Gói sản phẩm: Standard Combo 64 GB;Lưu trữ mở rộng: microSD qua dock;Cổng kết nối: USB-C' THEN 'Cảm biến: CMOS 1/1,3 inch;Video: 4K 60 fps;Ổn định hình ảnh: RockSteady;Kiểu máy: Camera đeo người;Gói sản phẩm: Standard Combo 64 GB;Lưu trữ mở rộng: microSD qua dock;Cổng kết nối: USB-C;Khẩu độ tối đa: f/2.8;Bộ nhớ trong: 64 GB;Trọng lượng: 52 g' ELSE specs END,
  description = CASE WHEN description='DJI Osmo Nano 64GB sử dụng cảm biến CMOS 1/1,3 inch để ghi video 4K 60 fps. Hệ thống RockSteady giúp kiểm soát rung khi quay trong lúc di chuyển, phù hợp cho các đoạn phim du lịch và nhật ký cá nhân.' THEN 'DJI Osmo Nano 64GB sử dụng cảm biến CMOS 1/1,3 inch để ghi video 4K 60 fps. Hệ thống RockSteady giúp kiểm soát rung khi quay trong lúc di chuyển, phù hợp cho các đoạn phim du lịch và nhật ký cá nhân.

Tốc độ khung hình cao hữu ích cho các đoạn cần phát chậm. Hãy quay thử một đoạn ngắn để kiểm tra góc nhìn, độ ổn định và âm thanh trước khi bắt đầu một cảnh quay dài.' ELSE description END
WHERE id=522 AND sku='AK-522';

UPDATE products SET
  image = CASE WHEN image='/catalog/523-1.webp' AND gallery='/catalog/523-2.webp,/catalog/523-3.webp' THEN '/catalog/523-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/523-1.webp' AND gallery='/catalog/523-2.webp,/catalog/523-3.webp' THEN '/catalog/523-2.webp,/catalog/523-3.webp,/catalog/views/523-4.webp,/catalog/views/523-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Cảm biến: CMOS 1/1,1 inch;Video: 4K 120 fps;Ổn định hình ảnh: RockSteady;Kiểu máy: Camera hành động;Gói sản phẩm: Standard Combo;Lưu trữ mở rộng: microSD;Cổng kết nối: USB-C' THEN 'Cảm biến: CMOS 1/1,1 inch;Video: 4K 120 fps;Ổn định hình ảnh: RockSteady;Kiểu máy: Camera hành động;Gói sản phẩm: Standard Combo;Lưu trữ mở rộng: microSD;Cổng kết nối: USB-C;Khẩu độ: f/2.0-f/4.0;Pin: 1950 mAh' ELSE specs END,
  description = CASE WHEN description='DJI Osmo Action 6 Standard Combo sử dụng cảm biến CMOS 1/1,1 inch để ghi video 4K 120 fps. Hệ thống RockSteady giúp kiểm soát rung khi quay trong lúc di chuyển, phù hợp cho các đoạn phim du lịch và nhật ký cá nhân.' THEN 'DJI Osmo Action 6 Standard Combo sử dụng cảm biến CMOS 1/1,1 inch để ghi video 4K 120 fps. Hệ thống RockSteady giúp kiểm soát rung khi quay trong lúc di chuyển, phù hợp cho các đoạn phim du lịch và nhật ký cá nhân.

Tốc độ khung hình cao hữu ích cho các đoạn cần phát chậm. Hãy quay thử một đoạn ngắn để kiểm tra góc nhìn, độ ổn định và âm thanh trước khi bắt đầu một cảnh quay dài.' ELSE description END
WHERE id=523 AND sku='AK-523';

UPDATE products SET
  image = CASE WHEN image='/catalog/524-1.webp' AND gallery='/catalog/524-2.webp' THEN '/catalog/524-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/524-1.webp' AND gallery='/catalog/524-2.webp' THEN '/catalog/524-2.webp,/catalog/views/524-3.webp,/catalog/views/524-4.webp,/catalog/views/524-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Cảm biến: CMOS 1 inch góc rộng;Video: 4K;Ổn định hình ảnh: Gimbal 3 trục;Kiểu máy: Cầm tay hai camera;Gói sản phẩm: Standard Combo;Lưu trữ mở rộng: microSD;Cổng kết nối: USB-C' THEN 'Cảm biến: CMOS 1 inch góc rộng;Video: 4K;Ổn định hình ảnh: Gimbal 3 trục;Kiểu máy: Cầm tay hai camera;Gói sản phẩm: Standard Combo;Lưu trữ mở rộng: microSD;Cổng kết nối: USB-C;Hồ sơ màu: D-Log 2/D-Log mới;Loại thiết bị: Camera gimbal' ELSE specs END,
  description = CASE WHEN description='DJI Osmo Pocket 4P Standard Combo sử dụng cảm biến CMOS 1 inch góc rộng để ghi video 4K. Hệ thống Gimbal 3 trục giúp kiểm soát rung khi quay trong lúc di chuyển, phù hợp cho các đoạn phim du lịch và nhật ký cá nhân.' THEN 'DJI Osmo Pocket 4P Standard Combo sử dụng cảm biến CMOS 1 inch góc rộng để ghi video 4K. Hệ thống Gimbal 3 trục giúp kiểm soát rung khi quay trong lúc di chuyển, phù hợp cho các đoạn phim du lịch và nhật ký cá nhân.

Tốc độ khung hình cao hữu ích cho các đoạn cần phát chậm. Hãy quay thử một đoạn ngắn để kiểm tra góc nhìn, độ ổn định và âm thanh trước khi bắt đầu một cảnh quay dài.' ELSE description END
WHERE id=524 AND sku='AK-524';

UPDATE products SET
  image = CASE WHEN image='/catalog/525-1.webp' AND gallery='/catalog/525-2.webp,/catalog/525-3.webp' THEN '/catalog/525-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/525-1.webp' AND gallery='/catalog/525-2.webp,/catalog/525-3.webp' THEN '/catalog/525-2.webp,/catalog/525-3.webp,/catalog/views/525-4.webp,/catalog/views/525-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Camera: CMOS 1/2 inch;Video: 4K 60 fps;Thời gian bay tối đa: 19 phút;Góc quay: Góc rộng;Dòng máy: Neo 2;Kiểu sản phẩm: Drone quay cá nhân;Hãng: DJI' THEN 'Camera: CMOS 1/2 inch;Video: 4K 60 fps;Thời gian bay tối đa: 19 phút;Góc quay: Góc rộng;Dòng máy: Neo 2;Kiểu sản phẩm: Drone quay cá nhân;Hãng: DJI;Trọng lượng: 151g;Gimbal: 2 trục;Bộ nhớ trong: 49GB' ELSE specs END,
  description = CASE WHEN description='DJI Neo 2 ghi hình 4K 60 fps bằng hệ thống camera CMOS 1/2 inch. Thời gian bay tối đa theo công bố là 19 phút. Khi lên lịch quay ngoại cảnh, hãy dự trù thêm thời gian cho hành trình trở về.' THEN 'DJI Neo 2 ghi hình 4K 60 fps bằng hệ thống camera CMOS 1/2 inch. Thời gian bay tối đa theo công bố là 19 phút. Khi lên lịch quay ngoại cảnh, hãy dự trù thêm thời gian cho hành trình trở về.

Thời lượng bay công bố được đo trong điều kiện thử nghiệm. Gió và các lần thay đổi tốc độ có thể làm giảm thời gian thực tế. Hãy lập danh sách góc quay và dành đủ pin cho hành trình trở về.' ELSE description END
WHERE id=525 AND sku='AK-525';

UPDATE products SET
  image = CASE WHEN image='/catalog/526-1.webp' AND gallery='/catalog/526-2.webp,/catalog/526-3.webp' THEN '/catalog/526-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/526-1.webp' AND gallery='/catalog/526-2.webp,/catalog/526-3.webp' THEN '/catalog/526-2.webp,/catalog/views/526-3.webp,/catalog/views/526-4.webp,/catalog/views/526-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Camera: CMOS 1 inch;Video: 4K 60 fps HDR;Thời gian bay tối đa: 36 phút với pin tiêu chuẩn;Góc quay: Góc rộng;Dòng máy: Mini 5 Pro;Kiểu sản phẩm: Drone gập gọn;Hãng: DJI' THEN 'Camera: CMOS 1 inch;Video: 4K 60 fps HDR;Thời gian bay tối đa: 36 phút với pin tiêu chuẩn;Góc quay: Góc rộng;Dòng máy: Mini 5 Pro;Kiểu sản phẩm: Drone gập gọn;Hãng: DJI;Truyền sóng: DJI O4+;Trọng lượng: 249,9 g;Bộ nhớ trong: 42GB' ELSE specs END,
  description = CASE WHEN description='DJI Mini 5 Pro ghi hình 4K 60 fps HDR bằng hệ thống camera CMOS 1 inch. Thời gian bay tối đa theo công bố là 36 phút với pin tiêu chuẩn. Khi lên lịch quay ngoại cảnh, hãy dự trù thêm thời gian cho hành trình trở về.' THEN 'DJI Mini 5 Pro ghi hình 4K 60 fps HDR bằng hệ thống camera CMOS 1 inch. Thời gian bay tối đa theo công bố là 36 phút với pin tiêu chuẩn. Khi lên lịch quay ngoại cảnh, hãy dự trù thêm thời gian cho hành trình trở về.

Thời lượng bay công bố được đo trong điều kiện thử nghiệm. Gió và các lần thay đổi tốc độ có thể làm giảm thời gian thực tế. Hãy lập danh sách góc quay và dành đủ pin cho hành trình trở về.' ELSE description END
WHERE id=526 AND sku='AK-526';

UPDATE products SET
  image = CASE WHEN image='/catalog/527-1.webp' AND gallery='/catalog/527-2.webp' THEN '/catalog/527-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/527-1.webp' AND gallery='/catalog/527-2.webp' THEN '/catalog/527-2.webp,/catalog/views/527-3.webp,/catalog/views/527-4.webp,/catalog/views/527-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Camera: Hasselblad CMOS 4/3;Video: 6K 60 fps HDR;Thời gian bay tối đa: 51 phút;Góc quay: Góc rộng và hai tele;Dòng máy: Mavic 4 Pro;Kiểu sản phẩm: Drone ba camera;Hãng: DJI' THEN 'Camera: Hasselblad CMOS 4/3;Video: 6K 60 fps HDR;Thời gian bay tối đa: 51 phút;Góc quay: Góc rộng và hai tele;Dòng máy: Mavic 4 Pro;Kiểu sản phẩm: Drone ba camera;Hãng: DJI;Trọng lượng: 1063g;Gimbal: Gimbal Infinity với khả năng xoay 360° Hỗ trợ chụp góc ngẩng lên 70°' ELSE specs END,
  description = CASE WHEN description='DJI Mavic 4 Pro ghi hình 6K 60 fps HDR bằng hệ thống camera Hasselblad CMOS 4/3. Thời gian bay tối đa theo công bố là 51 phút. Khi lên lịch quay ngoại cảnh, hãy dự trù thêm thời gian cho hành trình trở về.' THEN 'DJI Mavic 4 Pro ghi hình 6K 60 fps HDR bằng hệ thống camera Hasselblad CMOS 4/3. Thời gian bay tối đa theo công bố là 51 phút. Khi lên lịch quay ngoại cảnh, hãy dự trù thêm thời gian cho hành trình trở về.

Thời lượng bay công bố được đo trong điều kiện thử nghiệm. Gió và các lần thay đổi tốc độ có thể làm giảm thời gian thực tế. Hãy lập danh sách góc quay và dành đủ pin cho hành trình trở về.' ELSE description END
WHERE id=527 AND sku='AK-527';

UPDATE products SET
  image = CASE WHEN image='/catalog/528-1.webp' AND gallery='/catalog/528-2.webp' THEN '/catalog/528-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/528-1.webp' AND gallery='/catalog/528-2.webp' THEN '/catalog/528-2.webp,/catalog/views/528-3.webp,/catalog/views/528-4.webp,/catalog/views/528-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Camera: Hasselblad CMOS 4/3;Video: 5.1K 50 fps;Thời gian bay tối đa: 43 phút;Góc quay: Góc rộng và hai tele;Dòng máy: Mavic 3 Pro;Kiểu sản phẩm: Drone ba camera;Hãng: DJI' THEN 'Camera: Hasselblad CMOS 4/3;Video: 5.1K 50 fps;Thời gian bay tối đa: 43 phút;Góc quay: Góc rộng và hai tele;Dòng máy: Mavic 3 Pro;Kiểu sản phẩm: Drone ba camera;Hãng: DJI;Trọng lượng: 958g;Chống rung: Gimbal chống rung 3 trục;Hệ thống truyền video: O3+' ELSE specs END,
  description = CASE WHEN description='DJI Mavic 3 Pro + DJI RC ghi hình 5.1K 50 fps bằng hệ thống camera Hasselblad CMOS 4/3. Thời gian bay tối đa theo công bố là 43 phút. Khi lên lịch quay ngoại cảnh, hãy dự trù thêm thời gian cho hành trình trở về.' THEN 'DJI Mavic 3 Pro + DJI RC ghi hình 5.1K 50 fps bằng hệ thống camera Hasselblad CMOS 4/3. Thời gian bay tối đa theo công bố là 43 phút. Khi lên lịch quay ngoại cảnh, hãy dự trù thêm thời gian cho hành trình trở về.

Thời lượng bay công bố được đo trong điều kiện thử nghiệm. Gió và các lần thay đổi tốc độ có thể làm giảm thời gian thực tế. Hãy lập danh sách góc quay và dành đủ pin cho hành trình trở về.' ELSE description END
WHERE id=528 AND sku='AK-528';

UPDATE products SET
  image = CASE WHEN image='/catalog/529-1.webp' AND gallery='/catalog/529-2.webp' THEN '/catalog/529-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/529-1.webp' AND gallery='/catalog/529-2.webp' THEN '/catalog/views/529-2.webp,/catalog/views/529-3.webp,/catalog/views/529-4.webp,/catalog/views/529-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Camera: Hai ống kính;Video: 8K 60 fps HDR;Thời gian bay tối đa: 23 phút;Góc quay: Toàn cảnh 360°;Dòng máy: Avata 360;Kiểu sản phẩm: Drone FPV;Hãng: DJI' THEN 'Camera: Hai ống kính;Video: 8K 60 fps HDR;Thời gian bay tối đa: 23 phút;Góc quay: Toàn cảnh 360°;Dòng máy: Avata 360;Kiểu sản phẩm: Drone FPV;Hãng: DJI;Loại thiết bị: Flycam;Ghi hình: Ảnh tĩnh và video' ELSE specs END,
  description = CASE WHEN description='DJI Avata 360 Fly More Combo ghi hình 8K 60 fps HDR bằng hệ thống camera Hai ống kính. Thời gian bay tối đa theo công bố là 23 phút. Khi lên lịch quay ngoại cảnh, hãy dự trù thêm thời gian cho hành trình trở về.' THEN 'DJI Avata 360 Fly More Combo ghi hình 8K 60 fps HDR bằng hệ thống camera Hai ống kính. Thời gian bay tối đa theo công bố là 23 phút. Khi lên lịch quay ngoại cảnh, hãy dự trù thêm thời gian cho hành trình trở về.

Thời lượng bay công bố được đo trong điều kiện thử nghiệm. Gió và các lần thay đổi tốc độ có thể làm giảm thời gian thực tế. Hãy lập danh sách góc quay và dành đủ pin cho hành trình trở về.' ELSE description END
WHERE id=529 AND sku='AK-529';

UPDATE products SET
  image = CASE WHEN image='/catalog/530-1.webp' AND gallery='/catalog/530-2.webp,/catalog/530-3.webp' THEN '/catalog/530-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/530-1.webp' AND gallery='/catalog/530-2.webp,/catalog/530-3.webp' THEN '/catalog/530-2.webp,/catalog/530-3.webp,/catalog/views/530-4.webp,/catalog/views/530-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Camera: CMOS 1/1,3 inch;Video: 4K 60 fps HDR;Thời gian bay tối đa: 36 phút với pin tiêu chuẩn;Góc quay: Góc rộng;Dòng máy: Lito X1;Kiểu sản phẩm: Drone gập gọn;Hãng: DJI' THEN 'Camera: CMOS 1/1,3 inch;Video: 4K 60 fps HDR;Thời gian bay tối đa: 36 phút với pin tiêu chuẩn;Góc quay: Góc rộng;Dòng máy: Lito X1;Kiểu sản phẩm: Drone gập gọn;Hãng: DJI;Loại thiết bị: Flycam;Ghi hình: Ảnh tĩnh và video' ELSE specs END,
  description = CASE WHEN description='DJI Lito X1 + RC-N3 ghi hình 4K 60 fps HDR bằng hệ thống camera CMOS 1/1,3 inch. Thời gian bay tối đa theo công bố là 36 phút với pin tiêu chuẩn. Khi lên lịch quay ngoại cảnh, hãy dự trù thêm thời gian cho hành trình trở về.' THEN 'DJI Lito X1 + RC-N3 ghi hình 4K 60 fps HDR bằng hệ thống camera CMOS 1/1,3 inch. Thời gian bay tối đa theo công bố là 36 phút với pin tiêu chuẩn. Khi lên lịch quay ngoại cảnh, hãy dự trù thêm thời gian cho hành trình trở về.

Thời lượng bay công bố được đo trong điều kiện thử nghiệm. Gió và các lần thay đổi tốc độ có thể làm giảm thời gian thực tế. Hãy lập danh sách góc quay và dành đủ pin cho hành trình trở về.' ELSE description END
WHERE id=530 AND sku='AK-530';

UPDATE products SET
  image = CASE WHEN image='/catalog/531-1.webp' AND gallery='/catalog/531-2.webp,/catalog/531-3.webp' THEN '/catalog/531-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/531-1.webp' AND gallery='/catalog/531-2.webp,/catalog/531-3.webp' THEN '/catalog/531-2.webp,/catalog/531-3.webp,/catalog/views/531-4.webp,/catalog/views/531-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Màu: Đen;Loại thiết bị: Tay cầm chơi game;Kết nối: Có dây, Wireless 2.4GHz (USB Receiver);Cổng kết nối: USB Type-C (tay cầm), USB Type-A (receiver/đầu cáp);Tương thích: PC Windows 11 64-bit trở lên;Kiểu layout: Xbox-style, ABXY, 2 analog bất đối xứng, D-Pad 8 hướng;Tần số phản hồi: 8000 Hz' THEN 'Màu: Đen;Loại thiết bị: Tay cầm chơi game;Kết nối: Có dây, Wireless 2.4GHz (USB Receiver);Cổng kết nối: USB Type-C (tay cầm), USB Type-A (receiver/đầu cáp);Tương thích: PC Windows 11 64-bit trở lên;Kiểu layout: Xbox-style, ABXY, 2 analog bất đối xứng, D-Pad 8 hướng;Tần số phản hồi: Tối đa 8000 Hz;Cần điều khiển: TMR;Thiết kế: Cần analog lệch' ELSE specs END,
  description = CASE WHEN description='Razer Wolverine V3 Pro 8K PC là tay cầm màu đen với các kiểu kết nối Có dây, Wireless 2.4GHz (USB Receiver). Bạn có thể lựa chọn cách kết nối theo khoảng cách từ chỗ ngồi đến thiết bị chơi game. Hãy đối chiếu nền tảng hỗ trợ trước khi ghép nối.' THEN 'Razer Wolverine V3 Pro 8K PC là tay cầm màu đen với các kiểu kết nối Có dây, Wireless 2.4GHz (USB Receiver). Bạn có thể lựa chọn cách kết nối theo khoảng cách từ chỗ ngồi đến thiết bị chơi game. Hãy đối chiếu nền tảng hỗ trợ trước khi ghép nối.

Hãy kiểm tra nền tảng tương thích và chọn chế độ kết nối phù hợp trước khi mở trò chơi. Trong phần cài đặt, bạn có thể điều chỉnh vùng chết của cần analog để nhân vật phản hồi đúng với thao tác tay.' ELSE description END
WHERE id=531 AND sku='AK-531';

UPDATE products SET
  image = CASE WHEN image='/catalog/532-1.webp' AND gallery='/catalog/532-2.webp,/catalog/532-3.webp' THEN '/catalog/532-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/532-1.webp' AND gallery='/catalog/532-2.webp,/catalog/532-3.webp' THEN '/catalog/532-2.webp,/catalog/532-3.webp,/catalog/views/532-4.webp,/catalog/views/532-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Màu: Trắng;Loại thiết bị: Tay cầm chơi game;Kết nối: Có dây, Không dây 2.4GHz;Cổng kết nối: USB Type-C, USB-A Receiver, Audio 3.5mm;Tương thích: Windows, PC, PlayStation;Kiểu layout: PlayStation Layout, 2 analog đối xứng, D-Pad 8 hướng, 4 nút mặt trước;Tần số phản hồi: 2000 Hz;Thời lượng pin: 40 giờ' THEN 'Màu: Trắng;Loại thiết bị: Tay cầm chơi game;Kết nối: Có dây, Không dây 2.4GHz;Cổng kết nối: USB Type-C, USB-A Receiver, Audio 3.5mm;Tương thích: Windows, PC, PlayStation;Kiểu layout: PlayStation Layout, 2 analog đối xứng, D-Pad 8 hướng, 4 nút mặt trước;Tần số phản hồi: 2000 Hz;Thời lượng pin: 40 giờ;Cần điều khiển: TMR;Nền tảng console: PS5' ELSE specs END,
  description = CASE WHEN description='Razer Raiju V3 Pro White là tay cầm màu trắng với các kiểu kết nối Có dây, Không dây 2.4GHz. Bạn có thể lựa chọn cách kết nối theo khoảng cách từ chỗ ngồi đến thiết bị chơi game. Hãy đối chiếu nền tảng hỗ trợ trước khi ghép nối.' THEN 'Razer Raiju V3 Pro White là tay cầm màu trắng với các kiểu kết nối Có dây, Không dây 2.4GHz. Bạn có thể lựa chọn cách kết nối theo khoảng cách từ chỗ ngồi đến thiết bị chơi game. Hãy đối chiếu nền tảng hỗ trợ trước khi ghép nối.

Hãy kiểm tra nền tảng tương thích và chọn chế độ kết nối phù hợp trước khi mở trò chơi. Trong phần cài đặt, bạn có thể điều chỉnh vùng chết của cần analog để nhân vật phản hồi đúng với thao tác tay.' ELSE description END
WHERE id=532 AND sku='AK-532';

UPDATE products SET
  image = CASE WHEN image='/catalog/533-1.webp' AND gallery='/catalog/533-2.webp,/catalog/533-3.webp' THEN '/catalog/533-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/533-1.webp' AND gallery='/catalog/533-2.webp,/catalog/533-3.webp' THEN '/catalog/533-2.webp,/catalog/533-3.webp,/catalog/views/533-4.webp,/catalog/views/533-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Màu: Trắng;Loại thiết bị: Tay cầm chơi game;Kết nối: Có dây, Bluetooth, Không dây 2.4GHz;Cổng kết nối: Type-C;Dung lượng pin: 600 mAh;Tương thích: Windows, Android, iOS, Nintendo Switch;Kiểu layout: Xbox;Tần số phản hồi: 500 Hz' THEN 'Màu: Trắng;Loại thiết bị: Tay cầm chơi game;Kết nối: Có dây, Bluetooth, Không dây 2.4GHz;Cổng kết nối: Type-C;Dung lượng pin: 600 mAh;Tương thích: Windows, Android, iOS, Nintendo Switch;Kiểu layout: Xbox;Tần số phản hồi: 500 Hz;Thời lượng pin: 15 giờ;Tính năng rung: Dual Motor Vibration' ELSE specs END,
  description = CASE WHEN description='Flydigi Dune Fox White là tay cầm màu trắng với các kiểu kết nối Có dây, Bluetooth, Không dây 2.4GHz. Bạn có thể lựa chọn cách kết nối theo khoảng cách từ chỗ ngồi đến thiết bị chơi game. Hãy đối chiếu nền tảng hỗ trợ trước khi ghép nối.' THEN 'Flydigi Dune Fox White là tay cầm màu trắng với các kiểu kết nối Có dây, Bluetooth, Không dây 2.4GHz. Bạn có thể lựa chọn cách kết nối theo khoảng cách từ chỗ ngồi đến thiết bị chơi game. Hãy đối chiếu nền tảng hỗ trợ trước khi ghép nối.

Hãy kiểm tra nền tảng tương thích và chọn chế độ kết nối phù hợp trước khi mở trò chơi. Trong phần cài đặt, bạn có thể điều chỉnh vùng chết của cần analog để nhân vật phản hồi đúng với thao tác tay.' ELSE description END
WHERE id=533 AND sku='AK-533';

UPDATE products SET
  image = CASE WHEN image='/catalog/534-1.webp' AND gallery='/catalog/534-2.webp' THEN '/catalog/534-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/534-1.webp' AND gallery='/catalog/534-2.webp' THEN '/catalog/534-2.webp,/catalog/views/534-3.webp,/catalog/views/534-4.webp,/catalog/views/534-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Màu: Trắng;Loại thiết bị: Tay cầm chơi game;Kết nối: Có dây, Bluetooth, Không dây 2.4GHz;Cổng kết nối: USB-C;Tương thích: PC, Nintendo Switch, iOS, Android;Kiểu layout: Xbox;Tần số phản hồi: 1000 Hz;Tính năng rung: Rung phản hồi kép motor bất đối xứng' THEN 'Màu: Trắng;Loại thiết bị: Tay cầm chơi game;Kết nối: Có dây, Bluetooth, Không dây 2.4GHz;Cổng kết nối: USB-C;Tương thích: PC, Nintendo Switch, iOS, Android;Kiểu layout: Xbox;Tần số phản hồi: 1000 Hz;Tính năng rung: Rung phản hồi kép motor bất đối xứng;Bố cục nút: ABXY' ELSE specs END,
  description = CASE WHEN description='Flydigi Direwolf 4 White là tay cầm màu trắng với các kiểu kết nối Có dây, Bluetooth, Không dây 2.4GHz. Bạn có thể lựa chọn cách kết nối theo khoảng cách từ chỗ ngồi đến thiết bị chơi game. Hãy đối chiếu nền tảng hỗ trợ trước khi ghép nối.' THEN 'Flydigi Direwolf 4 White là tay cầm màu trắng với các kiểu kết nối Có dây, Bluetooth, Không dây 2.4GHz. Bạn có thể lựa chọn cách kết nối theo khoảng cách từ chỗ ngồi đến thiết bị chơi game. Hãy đối chiếu nền tảng hỗ trợ trước khi ghép nối.

Hãy kiểm tra nền tảng tương thích và chọn chế độ kết nối phù hợp trước khi mở trò chơi. Trong phần cài đặt, bạn có thể điều chỉnh vùng chết của cần analog để nhân vật phản hồi đúng với thao tác tay.' ELSE description END
WHERE id=534 AND sku='AK-534';

UPDATE products SET
  image = CASE WHEN image='/catalog/535-1.webp' AND gallery='/catalog/535-2.webp,/catalog/535-3.webp' THEN '/catalog/535-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/535-1.webp' AND gallery='/catalog/535-2.webp,/catalog/535-3.webp' THEN '/catalog/535-2.webp,/catalog/535-3.webp,/catalog/views/535-4.webp,/catalog/views/535-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Màu: Trắng;Loại thiết bị: Tay cầm chơi game;Kết nối: USB Receiver, Bluetooth, Có dây;Cổng kết nối: USB-C;Dung lượng pin: 1500 mAh;Tương thích: Android, iOS, PC, Nintendo Switch;Kiểu layout: Rotary D-Pad 2.0, ABXY micro switch 2.0, 6 nút phụ gán lại được;Tần số phản hồi: 1000 Hz' THEN 'Màu: Trắng;Loại thiết bị: Tay cầm chơi game;Kết nối: USB Receiver, Bluetooth, Có dây;Cổng kết nối: USB-C;Dung lượng pin: 1500 mAh;Tương thích: Android, iOS, PC, Nintendo Switch;Kiểu layout: Rotary D-Pad 2.0, ABXY micro switch 2.0, 6 nút phụ gán lại được;Tần số phản hồi: 1000 Hz;Thời lượng pin: 20 giờ;Tính năng rung: Rung cò và tay cầm' ELSE specs END,
  description = CASE WHEN description='Flydigi Apex 5 White là tay cầm màu trắng với các kiểu kết nối USB Receiver, Bluetooth, Có dây. Bạn có thể lựa chọn cách kết nối theo khoảng cách từ chỗ ngồi đến thiết bị chơi game. Hãy đối chiếu nền tảng hỗ trợ trước khi ghép nối.' THEN 'Flydigi Apex 5 White là tay cầm màu trắng với các kiểu kết nối USB Receiver, Bluetooth, Có dây. Bạn có thể lựa chọn cách kết nối theo khoảng cách từ chỗ ngồi đến thiết bị chơi game. Hãy đối chiếu nền tảng hỗ trợ trước khi ghép nối.

Hãy kiểm tra nền tảng tương thích và chọn chế độ kết nối phù hợp trước khi mở trò chơi. Trong phần cài đặt, bạn có thể điều chỉnh vùng chết của cần analog để nhân vật phản hồi đúng với thao tác tay.' ELSE description END
WHERE id=535 AND sku='AK-535';

UPDATE products SET
  image = CASE WHEN image='/catalog/536-1.webp' AND gallery='/catalog/536-2.webp,/catalog/536-3.webp' THEN '/catalog/536-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/536-1.webp' AND gallery='/catalog/536-2.webp,/catalog/536-3.webp' THEN '/catalog/536-2.webp,/catalog/536-3.webp,/catalog/views/536-4.webp,/catalog/views/536-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Màu: Trắng;Loại thiết bị: Tay cầm chơi game;Kết nối: USB Receiver, Bluetooth, Có dây;Cổng kết nối: USB-C;Dung lượng pin: 1560 mAh;Tương thích: Android, iOS, PC, MacOS, Nintendo Switch;Kiểu layout: Hybrid D-Pad 2.0, Mecha-Tactile ABXY 2.0, 6 nút sau gán lại được;Tần số phản hồi: 1000 Hz' THEN 'Màu: Trắng;Loại thiết bị: Tay cầm chơi game;Kết nối: USB Receiver, Bluetooth, Có dây;Cổng kết nối: USB-C;Dung lượng pin: 1560 mAh;Tương thích: Android, iOS, PC, MacOS, Nintendo Switch;Kiểu layout: Hybrid D-Pad 2.0, Mecha-Tactile ABXY 2.0, 6 nút sau gán lại được;Tần số phản hồi: 1000 Hz;Thời lượng pin: 25 giờ;Tính năng rung: Nhận diện âm thanh AI 4 luồng VCM' ELSE specs END,
  description = CASE WHEN description='Flydigi Apex 6 Pro Haptics Elite White là tay cầm màu trắng với các kiểu kết nối USB Receiver, Bluetooth, Có dây. Bạn có thể lựa chọn cách kết nối theo khoảng cách từ chỗ ngồi đến thiết bị chơi game. Hãy đối chiếu nền tảng hỗ trợ trước khi ghép nối.' THEN 'Flydigi Apex 6 Pro Haptics Elite White là tay cầm màu trắng với các kiểu kết nối USB Receiver, Bluetooth, Có dây. Bạn có thể lựa chọn cách kết nối theo khoảng cách từ chỗ ngồi đến thiết bị chơi game. Hãy đối chiếu nền tảng hỗ trợ trước khi ghép nối.

Hãy kiểm tra nền tảng tương thích và chọn chế độ kết nối phù hợp trước khi mở trò chơi. Trong phần cài đặt, bạn có thể điều chỉnh vùng chết của cần analog để nhân vật phản hồi đúng với thao tác tay.' ELSE description END
WHERE id=536 AND sku='AK-536';

UPDATE products SET
  image = CASE WHEN image='/catalog/537-1.webp' AND gallery='/catalog/537-2.webp,/catalog/537-3.webp' THEN '/catalog/537-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/537-1.webp' AND gallery='/catalog/537-2.webp,/catalog/537-3.webp' THEN '/catalog/537-3.webp,/catalog/views/537-3.webp,/catalog/views/537-4.webp,/catalog/views/537-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Cảm biến: ROG AimPoint (optical);Độ nhạy: 36000 DPI;Kết nối: Bluetooth, Đầu thu USB Receiver;Số nút bấm: 2 nút trái phải + 2 nút bấm tiếp theo/quay lại;Khối lượng: 57 g;Tần số phản hồi: 1000 Hz;Đèn LED: RGB;Switch: ROG 70M Mechanical Switch;Ứng dụng điều khiển: Armoury Crate;Loại pin: Pin AA hoặc Pin AAA;Tương thích: Windows' THEN 'Cảm biến: ROG AimPoint (optical);Độ nhạy: 36000 DPI;Kết nối: Bluetooth, không dây 2,4 GHz;Số nút bấm: 2 nút trái phải + 2 nút bấm tiếp theo/quay lại;Khối lượng: 57 g;Tần số phản hồi: 1000 Hz;Đèn LED: RGB;Switch: ROG 70M Mechanical Switch;Ứng dụng điều khiển: Armoury Crate;Loại pin: Pin AA hoặc Pin AAA;Tương thích: Windows;Feet: PTFE 100%;Sản xuất tại: Trung Quốc' ELSE specs END,
  description = CASE WHEN description='ASUS ROG Strix Impact III hỗ trợ độ nhạy 36000 DPI và kết nối Bluetooth, Đầu thu USB Receiver. Với game cần ngắm chính xác, bạn có thể giảm độ nhạy trong trò chơi để kiểm soát từng chuyển động nhỏ.' THEN 'ASUS ROG Strix Impact III hỗ trợ độ nhạy 36000 DPI và kết nối Bluetooth, Đầu thu USB Receiver. Với game cần ngắm chính xác, bạn có thể giảm độ nhạy trong trò chơi để kiểm soát từng chuyển động nhỏ.

DPI và độ nhạy trong game cùng quyết định quãng đường ngắm. Hãy thử một lần rê chuột ngang bàn di và chỉ thay đổi một thông số mỗi lần để tìm thiết lập phù hợp.' ELSE description END
WHERE id=537 AND sku='AK-537';

UPDATE products SET
  image = CASE WHEN image='/catalog/538-1.webp' AND gallery='/catalog/538-2.webp,/catalog/538-3.webp' THEN '/catalog/538-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/538-1.webp' AND gallery='/catalog/538-2.webp,/catalog/538-3.webp' THEN '/catalog/538-3.webp,/catalog/views/538-3.webp,/catalog/views/538-4.webp,/catalog/views/538-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Cảm biến: PAW3318;Độ nhạy: 8000 DPI;Kết nối: Dây cắm USB;Số nút bấm: 2 nút trái phải + 6 nút bấm lập trình được;Khối lượng: 59 g;Tần số phản hồi: 1000 Hz;Đèn LED: RGB;Switch: TTC Gold switch;Ứng dụng điều khiển: Armoury Crate;Tương thích: Windows' THEN 'Cảm biến: PAW3318;Độ nhạy: 8000 DPI;Kết nối: Dây cắm USB;Số nút bấm: 2 nút trái phải + 6 nút bấm lập trình được;Khối lượng: 59 g;Tần số phản hồi: 1000 Hz;Đèn LED: RGB;Switch: TTC Gold switch;Ứng dụng điều khiển: Armoury Crate;Tương thích: Windows;Feet: PTFE 100%;Sản xuất tại: Trung Quốc' ELSE specs END,
  description = CASE WHEN description='ASUS TUF M3 Gen II hỗ trợ độ nhạy 8000 DPI và kết nối Dây cắm USB. Với game cần ngắm chính xác, bạn có thể giảm độ nhạy trong trò chơi để kiểm soát từng chuyển động nhỏ.' THEN 'ASUS TUF M3 Gen II hỗ trợ độ nhạy 8000 DPI và kết nối Dây cắm USB. Với game cần ngắm chính xác, bạn có thể giảm độ nhạy trong trò chơi để kiểm soát từng chuyển động nhỏ.

DPI và độ nhạy trong game cùng quyết định quãng đường ngắm. Hãy thử một lần rê chuột ngang bàn di và chỉ thay đổi một thông số mỗi lần để tìm thiết lập phù hợp.' ELSE description END
WHERE id=538 AND sku='AK-538';

UPDATE products SET
  image = CASE WHEN image='/catalog/539-1.webp' AND gallery='/catalog/539-2.webp,/catalog/539-3.webp' THEN '/catalog/539-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/539-1.webp' AND gallery='/catalog/539-2.webp,/catalog/539-3.webp' THEN '/catalog/539-3.webp,/catalog/views/539-3.webp,/catalog/views/539-4.webp,/catalog/views/539-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Cảm biến: Razer™ Focus+;Độ nhạy: 26000 DPI;Kết nối: Dây cắm USB;Số nút bấm: 1 + 10 nút;Khối lượng: 101 g;Tần số phản hồi: 125/500/1000 Hz (wired);Đèn LED: RGB 16.8 triệu màu;Switch: Optical Mouse Switch 2nd-gen;Ứng dụng điều khiển: Razer Synapse 3;Tương thích: Windows' THEN 'Cảm biến: Razer™ Focus+;Độ nhạy: 26000 DPI;Kết nối: Dây cắm USB;Số nút bấm: 1 + 10 nút;Khối lượng: 101 g;Tần số phản hồi: 125/500/1000 Hz (wired);Đèn LED: RGB 16.8 triệu màu;Switch: Optical Mouse Switch 2nd-gen;Ứng dụng điều khiển: Razer Synapse 3;Tương thích: Windows;Feet: PTFE;Thiết kế & Công thái học: Công thái học tay phải;Tính năng đặc biệt: HyperScroll tilt wheel;Sản xuất tại: Trung Quốc' ELSE specs END,
  description = CASE WHEN description='Razer Basilisk V3 hỗ trợ độ nhạy 26000 DPI và kết nối Dây cắm USB. Với game cần ngắm chính xác, bạn có thể giảm độ nhạy trong trò chơi để kiểm soát từng chuyển động nhỏ.' THEN 'Razer Basilisk V3 hỗ trợ độ nhạy 26000 DPI và kết nối Dây cắm USB. Với game cần ngắm chính xác, bạn có thể giảm độ nhạy trong trò chơi để kiểm soát từng chuyển động nhỏ.

DPI và độ nhạy trong game cùng quyết định quãng đường ngắm. Hãy thử một lần rê chuột ngang bàn di và chỉ thay đổi một thông số mỗi lần để tìm thiết lập phù hợp.' ELSE description END
WHERE id=539 AND sku='AK-539';

UPDATE products SET
  image = CASE WHEN image='/catalog/540-1.webp' AND gallery='/catalog/540-2.webp,/catalog/540-3.webp' THEN '/catalog/540-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/540-1.webp' AND gallery='/catalog/540-2.webp,/catalog/540-3.webp' THEN '/catalog/540-2.webp,/catalog/540-3.webp,/catalog/views/540-4.webp,/catalog/views/540-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Độ nhạy: 12000 DPI;Kết nối: Đầu thu USB Receiver;Số nút bấm: 6;Khối lượng: 99 g;Ứng dụng điều khiển: G HUB;Loại pin: 1 viên pin AA;Tương thích: ChromeOS, Windows;Loại chuột: Gaming, Không dây' THEN 'Độ nhạy: 12000 DPI;Kết nối: Đầu thu USB Receiver;Số nút bấm: 6;Khối lượng: 99 g;Ứng dụng điều khiển: G HUB;Loại pin: 1 viên pin AA;Tương thích: ChromeOS, Windows;Loại chuột: Gaming, Không dây;Sản xuất tại: Việt Nam' ELSE specs END,
  description = CASE WHEN description='Logitech G304 hỗ trợ độ nhạy 12000 DPI và kết nối Đầu thu USB Receiver. Với game cần ngắm chính xác, bạn có thể giảm độ nhạy trong trò chơi để kiểm soát từng chuyển động nhỏ.' THEN 'Logitech G304 hỗ trợ độ nhạy 12000 DPI và kết nối Đầu thu USB Receiver. Với game cần ngắm chính xác, bạn có thể giảm độ nhạy trong trò chơi để kiểm soát từng chuyển động nhỏ.

DPI và độ nhạy trong game cùng quyết định quãng đường ngắm. Hãy thử một lần rê chuột ngang bàn di và chỉ thay đổi một thông số mỗi lần để tìm thiết lập phù hợp.' ELSE description END
WHERE id=540 AND sku='AK-540';

UPDATE products SET
  image = CASE WHEN image='/catalog/541-1.webp' AND gallery='/catalog/541-2.webp,/catalog/541-3.webp' THEN '/catalog/541-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/541-1.webp' AND gallery='/catalog/541-2.webp,/catalog/541-3.webp' THEN '/catalog/541-3.webp,/catalog/views/541-3.webp,/catalog/views/541-4.webp,/catalog/views/541-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Độ nhạy: 12400 DPI;Kết nối: Dây cắm USB;Khối lượng: 69 g;Đèn LED: RGB;Ứng dụng điều khiển: iCUE;Tương thích: Windows;Loại chuột: Có dây, Gaming;Độ dài dây/Khoảng cách kết nối: Dây dài 180 cm' THEN 'Độ nhạy: 12400 DPI;Kết nối: Dây cắm USB;Khối lượng: 69 g;Đèn LED: RGB;Ứng dụng điều khiển: iCUE;Tương thích: Windows;Loại chuột: Có dây, Gaming;Độ dài dây/Khoảng cách kết nối: Dây dài 180 cm;Sản xuất tại: Trung Quốc' ELSE specs END,
  description = CASE WHEN description='Corsair Katar PRO hỗ trợ độ nhạy 12400 DPI và kết nối Dây cắm USB. Với game cần ngắm chính xác, bạn có thể giảm độ nhạy trong trò chơi để kiểm soát từng chuyển động nhỏ.' THEN 'Corsair Katar PRO hỗ trợ độ nhạy 12400 DPI và kết nối Dây cắm USB. Với game cần ngắm chính xác, bạn có thể giảm độ nhạy trong trò chơi để kiểm soát từng chuyển động nhỏ.

DPI và độ nhạy trong game cùng quyết định quãng đường ngắm. Hãy thử một lần rê chuột ngang bàn di và chỉ thay đổi một thông số mỗi lần để tìm thiết lập phù hợp.' ELSE description END
WHERE id=541 AND sku='AK-541';

UPDATE products SET
  image = CASE WHEN image='/catalog/542-1.webp' AND gallery='/catalog/542-2.webp,/catalog/542-3.webp' THEN '/catalog/542-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/542-1.webp' AND gallery='/catalog/542-2.webp,/catalog/542-3.webp' THEN '/catalog/542-2.webp,/catalog/542-3.webp,/catalog/views/542-4.webp,/catalog/views/542-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Độ nhạy: 10000 DPI;Kết nối: Bluetooth, Dây cắm USB, Đầu thu USB Receiver;Khối lượng: 99 g;Đèn LED: RGB;Ứng dụng điều khiển: iCUE;Loại pin: Pin sạc;Tương thích: Windows;Loại chuột: Bluetooth, Không dây' THEN 'Độ nhạy: 10000 DPI;Kết nối: Bluetooth, Dây cắm USB, Đầu thu USB Receiver;Khối lượng: 99 g;Đèn LED: RGB;Ứng dụng điều khiển: iCUE;Loại pin: Pin sạc;Tương thích: Windows;Loại chuột: Bluetooth, Không dây;Cổng sạc: Micro USB;Sản xuất tại: Trung Quốc' ELSE specs END,
  description = CASE WHEN description='Corsair Harpoon RGB hỗ trợ độ nhạy 10000 DPI và kết nối Bluetooth, Dây cắm USB, Đầu thu USB Receiver. Với game cần ngắm chính xác, bạn có thể giảm độ nhạy trong trò chơi để kiểm soát từng chuyển động nhỏ.' THEN 'Corsair Harpoon RGB hỗ trợ độ nhạy 10000 DPI và kết nối Bluetooth, Dây cắm USB, Đầu thu USB Receiver. Với game cần ngắm chính xác, bạn có thể giảm độ nhạy trong trò chơi để kiểm soát từng chuyển động nhỏ.

DPI và độ nhạy trong game cùng quyết định quãng đường ngắm. Hãy thử một lần rê chuột ngang bàn di và chỉ thay đổi một thông số mỗi lần để tìm thiết lập phù hợp.' ELSE description END
WHERE id=542 AND sku='AK-542';

UPDATE products SET
  image = CASE WHEN image='/catalog/543-1.webp' AND gallery='/catalog/543-2.webp,/catalog/543-3.webp' THEN '/catalog/543-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/543-1.webp' AND gallery='/catalog/543-2.webp,/catalog/543-3.webp' THEN '/catalog/543-2.webp,/catalog/543-3.webp,/catalog/views/543-4.webp,/catalog/views/543-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='CPU: AMD Ryzen Z2 Extreme;Đồ họa: Radeon;RAM: 24 GB;Lưu trữ: 1 TB SSD;Màn hình hoặc đầu ra: 8 inch 1920 × 1200;Dạng máy: Cầm tay;Hệ điều hành: Windows 11' THEN 'CPU: AMD Ryzen Z2 Extreme;Đồ họa: Radeon;RAM: 24 GB;Lưu trữ: 1 TB SSD;Màn hình hoặc đầu ra: 8 inch 1920 × 1200;Dạng máy: Cầm tay;Hệ điều hành: Windows 11;Ổ lưu trữ: 1TB NVMe PCIe Gen4x4 SSD ( Tổng 1 khe);Card đồ họa: AMD Radeon™ 890M;Màn hình: 8" FHD+ (1920x1200), 120Hz, hỗ trợ VRR, IPS-level;Audio: 2x 2W Speaker 1x Mic-in/Headphone-out Combo Jack;Wifi: Wi-Fi 7;Bluetooth: Bluetooth 5.4;Pin: 4 cell / 80 Whr 65W chuẩn Power Delivery;Trọng lượng: 765g;Màu sắc: Trắng;Kích thước: 299.5 x 126.2 x 24.0mm' ELSE specs END,
  description = CASE WHEN description='MSI Claw A8 BZ2EM-008VN sử dụng bộ xử lý AMD Ryzen Z2 Extreme cùng đồ họa Radeon và bộ nhớ 24 GB. Hãy đối chiếu thư viện trò chơi trên nền tảng này và dung lượng cài đặt trước khi chọn phiên bản máy.' THEN 'MSI Claw A8 BZ2EM-008VN sử dụng bộ xử lý AMD Ryzen Z2 Extreme cùng đồ họa Radeon và bộ nhớ 24 GB. Hãy đối chiếu thư viện trò chơi trên nền tảng này và dung lượng cài đặt trước khi chọn phiên bản máy.

Dung lượng khả dụng sau khi cài hệ thống sẽ thấp hơn bộ nhớ danh định. Hãy chừa chỗ cho bản cập nhật và kiểm tra cách đồng bộ dữ liệu lưu trước khi gỡ trò chơi để chuyển sang tựa khác.' ELSE description END
WHERE id=543 AND sku='AK-543';

UPDATE products SET
  image = CASE WHEN image='/catalog/544-1.webp' AND gallery='/catalog/544-2.webp,/catalog/544-3.webp' THEN '/catalog/544-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/544-1.webp' AND gallery='/catalog/544-2.webp,/catalog/544-3.webp' THEN '/catalog/544-2.webp,/catalog/544-3.webp,/catalog/views/544-4.webp,/catalog/views/544-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='CPU: Intel Core Ultra;Đồ họa: Intel Arc;RAM: 16 GB;Lưu trữ: SSD M.2;Màn hình hoặc đầu ra: 7 inch Full HD;Dạng máy: Cầm tay;Hệ điều hành: Windows 11' THEN 'CPU: Intel Core Ultra;Đồ họa: Intel Arc;RAM: 16 GB;Lưu trữ: SSD M.2;Màn hình hoặc đầu ra: 7 inch Full HD;Dạng máy: Cầm tay;Hệ điều hành: Windows 11;Tần số quét: 120 Hz;Độ phân giải: 1920 × 1080;Pin: 53 Wh' ELSE specs END,
  description = CASE WHEN description='MSI Claw A1M sử dụng bộ xử lý Intel Core Ultra cùng đồ họa Intel Arc và bộ nhớ 16 GB. Hãy đối chiếu thư viện trò chơi trên nền tảng này và dung lượng cài đặt trước khi chọn phiên bản máy.' THEN 'MSI Claw A1M sử dụng bộ xử lý Intel Core Ultra cùng đồ họa Intel Arc và bộ nhớ 16 GB. Hãy đối chiếu thư viện trò chơi trên nền tảng này và dung lượng cài đặt trước khi chọn phiên bản máy.

Dung lượng khả dụng sau khi cài hệ thống sẽ thấp hơn bộ nhớ danh định. Hãy chừa chỗ cho bản cập nhật và kiểm tra cách đồng bộ dữ liệu lưu trước khi gỡ trò chơi để chuyển sang tựa khác.' ELSE description END
WHERE id=544 AND sku='AK-544';

UPDATE products SET
  image = CASE WHEN image='/catalog/545-1.webp' AND gallery='/catalog/545-2.webp,/catalog/545-3.webp' THEN '/catalog/545-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/545-1.webp' AND gallery='/catalog/545-2.webp,/catalog/545-3.webp' THEN '/catalog/545-2.webp,/catalog/545-3.webp,/catalog/views/545-4.webp,/catalog/views/545-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='CPU: AMD Ryzen Z1 Extreme;Đồ họa: Radeon;RAM: 16 GB;Lưu trữ: SSD M.2;Màn hình hoặc đầu ra: 8,8 inch 2560 × 1600;Dạng máy: Cầm tay;Hệ điều hành: Windows 11' THEN 'CPU: AMD Ryzen Z1 Extreme;Đồ họa: Radeon;RAM: 16 GB;Lưu trữ: SSD M.2;Màn hình hoặc đầu ra: 8,8 inch 2560 × 1600;Dạng máy: Cầm tay;Hệ điều hành: Windows 11;Ổ cứng: 512GB PCIe® 4.0 NVMe™ M.2 SSD (2242);Audio: Stereo speakers, 2W x2, High Definition (HD) Audio;Chuẩn WIFI: AMD Wi-Fi® 6E RZ616, 802.11ax (2x2);Bluetooth: v5.3;Pin: Integrated Li-Polymer 49.2Wh;Sạc: 65W USB-C® (3-pin) AC adapter, supports PD 3.0, 100-240V, 50-60Hz;Màu sắc: Shadow black' ELSE specs END,
  description = CASE WHEN description='Lenovo Legion Go sử dụng bộ xử lý AMD Ryzen Z1 Extreme cùng đồ họa Radeon và bộ nhớ 16 GB. Hãy đối chiếu thư viện trò chơi trên nền tảng này và dung lượng cài đặt trước khi chọn phiên bản máy.' THEN 'Lenovo Legion Go sử dụng bộ xử lý AMD Ryzen Z1 Extreme cùng đồ họa Radeon và bộ nhớ 16 GB. Hãy đối chiếu thư viện trò chơi trên nền tảng này và dung lượng cài đặt trước khi chọn phiên bản máy.

Dung lượng khả dụng sau khi cài hệ thống sẽ thấp hơn bộ nhớ danh định. Hãy chừa chỗ cho bản cập nhật và kiểm tra cách đồng bộ dữ liệu lưu trước khi gỡ trò chơi để chuyển sang tựa khác.' ELSE description END
WHERE id=545 AND sku='AK-545';

UPDATE products SET
  image = CASE WHEN image='/catalog/546-1.webp' AND gallery='/catalog/546-2.webp,/catalog/546-3.webp' THEN '/catalog/546-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/546-1.webp' AND gallery='/catalog/546-2.webp,/catalog/546-3.webp' THEN '/catalog/546-2.webp,/catalog/546-3.webp,/catalog/views/546-4.webp,/catalog/views/546-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='CPU: AMD Zen 2, 8 nhân;Đồ họa: AMD RDNA 2;RAM: 16 GB GDDR6;Lưu trữ: 1 TB SSD;Màn hình hoặc đầu ra: HDMI;Dạng máy: Console có ổ đĩa;Hệ điều hành: PS5' THEN 'CPU: AMD Zen 2, 8 nhân;Đồ họa: AMD RDNA 2;RAM: 16 GB GDDR6;Lưu trữ: 1 TB SSD;Màn hình hoặc đầu ra: HDMI;Dạng máy: Console có ổ đĩa;Hệ điều hành: PS5;Kích thước: 358 x 96 x 216 mm;Màu sắc: Trắng;Model: CFI-2018A 01;Phiên bản: Slim;Số tay cầm đi kèm: 1 cái;Tay cầm đi kèm: DualSense;Trọng lượng: 3.2 kg;Ổ cứng: 1TB;Card đồ họa: AMD Radeon RDNA 2;Ổ đĩa: Ultra HD Blu-ray;Audio: "Tempest” 3D AudioTech;Cổng kết nối: HDMI 2.1 USB-A USB-C;Kích thước: 35.8cm x 9,6cm x 21.6cm (Bản ổ đĩa)' ELSE specs END,
  description = CASE WHEN description='Sony PlayStation 5 Slim CFI-2018A sử dụng bộ xử lý AMD Zen 2, 8 nhân cùng đồ họa AMD RDNA 2 và bộ nhớ 16 GB GDDR6. Hãy đối chiếu thư viện trò chơi trên nền tảng này và dung lượng cài đặt trước khi chọn phiên bản máy.' THEN 'Sony PlayStation 5 Slim CFI-2018A sử dụng bộ xử lý AMD Zen 2, 8 nhân cùng đồ họa AMD RDNA 2 và bộ nhớ 16 GB GDDR6. Hãy đối chiếu thư viện trò chơi trên nền tảng này và dung lượng cài đặt trước khi chọn phiên bản máy.

Dung lượng khả dụng sau khi cài hệ thống sẽ thấp hơn bộ nhớ danh định. Hãy chừa chỗ cho bản cập nhật và kiểm tra cách đồng bộ dữ liệu lưu trước khi gỡ trò chơi để chuyển sang tựa khác.' ELSE description END
WHERE id=546 AND sku='AK-546';

UPDATE products SET
  image = CASE WHEN image='/catalog/547-1.webp' AND gallery='/catalog/547-2.webp' THEN '/catalog/547-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/547-1.webp' AND gallery='/catalog/547-2.webp' THEN '/catalog/547-2.webp,/catalog/views/547-3.webp,/catalog/views/547-4.webp,/catalog/views/547-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='CPU: AMD Zen 2, 8 nhân;Đồ họa: AMD RDNA 2;RAM: 16 GB GDDR6;Lưu trữ: 825 GB SSD;Màn hình hoặc đầu ra: HDMI;Dạng máy: Console có ổ đĩa;Hệ điều hành: PS5' THEN 'CPU: AMD Zen 2, 8 nhân;Đồ họa: AMD RDNA 2;RAM: 16 GB GDDR6;Lưu trữ: 825 GB SSD;Màn hình hoặc đầu ra: HDMI;Dạng máy: Console có ổ đĩa;Hệ điều hành: PS5;Bộ nhớ trong: 825GB;Hiệu năng GPU: 10.28 TFLOPS;Jack tai nghe: 3.5 mm;Phiên bản: Standard Edition;Tốc độ CPU: 3.5 Ghz;Độ phân giải hỗ trợ: 4K, 8K' ELSE specs END,
  description = CASE WHEN description='Sony PlayStation 5 Standard CFI-1018A sử dụng bộ xử lý AMD Zen 2, 8 nhân cùng đồ họa AMD RDNA 2 và bộ nhớ 16 GB GDDR6. Hãy đối chiếu thư viện trò chơi trên nền tảng này và dung lượng cài đặt trước khi chọn phiên bản máy.' THEN 'Sony PlayStation 5 Standard CFI-1018A sử dụng bộ xử lý AMD Zen 2, 8 nhân cùng đồ họa AMD RDNA 2 và bộ nhớ 16 GB GDDR6. Hãy đối chiếu thư viện trò chơi trên nền tảng này và dung lượng cài đặt trước khi chọn phiên bản máy.

Dung lượng khả dụng sau khi cài hệ thống sẽ thấp hơn bộ nhớ danh định. Hãy chừa chỗ cho bản cập nhật và kiểm tra cách đồng bộ dữ liệu lưu trước khi gỡ trò chơi để chuyển sang tựa khác.' ELSE description END
WHERE id=547 AND sku='AK-547';

UPDATE products SET
  image = CASE WHEN image='/catalog/548-1.webp' AND gallery='/catalog/548-2.webp' THEN '/catalog/548-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/548-1.webp' AND gallery='/catalog/548-2.webp' THEN '/catalog/548-2.webp,/catalog/views/548-3.webp,/catalog/views/548-4.webp,/catalog/views/548-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='CPU: AMD Zen 2, 4 nhân;Đồ họa: AMD RDNA 2;RAM: 16 GB LPDDR5;Lưu trữ: 512 GB SSD;Màn hình hoặc đầu ra: OLED 7,4 inch 90 Hz;Dạng máy: Cầm tay;Hệ điều hành: SteamOS' THEN 'CPU: AMD Zen 2, 4 nhân;Đồ họa: AMD RDNA 2;RAM: 16 GB LPDDR5;Lưu trữ: 512 GB SSD;Màn hình hoặc đầu ra: OLED 7,4 inch 90 Hz;Dạng máy: Cầm tay;Hệ điều hành: SteamOS;Độ phân giải: 1280 × 800;Pin: 50 Wh;Kết nối: Wi-Fi 6E, Bluetooth 5.3;Khối lượng: Khoảng 640 g' ELSE specs END,
  description = CASE WHEN description='Valve Steam Deck OLED 512GB sử dụng bộ xử lý AMD Zen 2, 4 nhân cùng đồ họa AMD RDNA 2 và bộ nhớ 16 GB LPDDR5. Hãy đối chiếu thư viện trò chơi trên nền tảng này và dung lượng cài đặt trước khi chọn phiên bản máy.' THEN 'Valve Steam Deck OLED 512GB sử dụng bộ xử lý AMD Zen 2, 4 nhân cùng đồ họa AMD RDNA 2 và bộ nhớ 16 GB LPDDR5. Hãy đối chiếu thư viện trò chơi trên nền tảng này và dung lượng cài đặt trước khi chọn phiên bản máy.

Dung lượng khả dụng sau khi cài hệ thống sẽ thấp hơn bộ nhớ danh định. Hãy chừa chỗ cho bản cập nhật và kiểm tra cách đồng bộ dữ liệu lưu trước khi gỡ trò chơi để chuyển sang tựa khác.' ELSE description END
WHERE id=548 AND sku='AK-548';

UPDATE products SET
  image = CASE WHEN image='/catalog/549-1.webp' AND gallery='/catalog/549-2.webp,/catalog/549-3.webp' THEN '/catalog/549-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/549-1.webp' AND gallery='/catalog/549-2.webp,/catalog/549-3.webp' THEN '/catalog/549-2.webp,/catalog/views/549-3.webp,/catalog/views/549-4.webp,/catalog/views/549-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Lực hút tối đa: 10000 Pa;Diện tích sử dụng: Dưới 250m²;Pin: 5200 mAh;Công suất: 75W;Thời gian dùng - sạc: Dùng khoảng 150 phút - Sạc khoảng 4 giờ;Khả năng vượt vật cản: >20 mm;Loại giẻ lau: Giẻ lau xoay kép;Bộ lọc: HEPA 10;Ứng dụng kết nối: Dreamehome, Không giới hạn tài khoản kết nối, Wifi 2.4 GHz;Số bản đồ: 4;Dung tích khoang chứa bụi: 300 ml' THEN 'Lực hút tối đa: 10000 Pa;Diện tích sử dụng: Dưới 250m²;Pin: 5200 mAh;Công suất: 75W;Thời gian dùng - sạc: Dùng khoảng 150 phút - Sạc khoảng 4 giờ;Khả năng vượt vật cản: >20 mm;Loại giẻ lau: Giẻ lau xoay kép;Bộ lọc: HEPA 10;Ứng dụng kết nối: Dreamehome, Không giới hạn tài khoản kết nối, Wifi 2.4 GHz;Số bản đồ: 4;Dung tích khoang chứa bụi: 300 ml;Độ ồn: 63 dB;Tự động nâng giẻ lau: 10.5 mm;Tốc độ xoay: 180 vòng/phút;Loại chổi chính: Chổi cao su đơn;Dung tích túi rác trạm: 3.2 lít;Dung tích khoang chứa nước: 4.5 lít chứa nước sạch, 4 lít chứa nước bẩn;Bộ cấp thoát nước tự động: Có hỗ trợ tương thích (không kèm theo máy);Kích thước - Khối lượng robot: Ngang 35 cm - Cao 9.72 cm - Sâu 35 cm - Nặng 4 kg;Kích thước - Khối lượng trạm sạc: Ngang 34 cm - Cao 59 cm - Sâu 45.5 cm - Nặng 9.4 kg' ELSE specs END,
  description = CASE WHEN description='Dreame L10s Ultra Gen 2 có lực hút tối đa 10000 Pa và pin 5200 mAh. Diện tích sử dụng tham khảo là dưới 250m². Khi lên lịch dọn từng phòng, bạn có thể ưu tiên khu vực có nhiều bụi như cửa ra vào.' THEN 'Dreame L10s Ultra Gen 2 có lực hút tối đa 10000 Pa và pin 5200 mAh. Diện tích sử dụng tham khảo là dưới 250m². Khi lên lịch dọn từng phòng, bạn có thể ưu tiên khu vực có nhiều bụi như cửa ra vào.

Diện tích sử dụng trong thông số là mốc tham khảo khi chọn phòng. Đồ nội thất và cách chia phòng có thể ảnh hưởng đến hiệu quả thực tế. Hãy dành khoảng trống quanh thiết bị để dễ vệ sinh và bảo trì.' ELSE description END
WHERE id=549 AND sku='AK-549';

UPDATE products SET
  image = CASE WHEN image='/catalog/550-1.webp' AND gallery='/catalog/550-2.webp,/catalog/550-3.webp' THEN '/catalog/550-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/550-1.webp' AND gallery='/catalog/550-2.webp,/catalog/550-3.webp' THEN '/catalog/550-2.webp,/catalog/550-3.webp,/catalog/views/550-4.webp,/catalog/views/550-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Lực hút tối đa: 30000 Pa;Diện tích sử dụng: 400m²;Pin: 4000 mAh - Pin Lithium-ion;Công suất: 65W;Thời gian dùng - sạc: Dùng khoảng 120 - 140 phút - Sạc khoảng 2.5 giờ;Khả năng vượt vật cản: 24 mm;Loại giẻ lau: Cuộn lăn lau;Bộ lọc: M6;Ứng dụng kết nối: Ecovacs Home, Wifi 4.0, 2.4 GHz;Số bản đồ: 3;Dung tích khoang chứa bụi: 260 ml' THEN 'Lực hút tối đa: 30000 Pa;Diện tích sử dụng: 400m²;Pin: 4000 mAh - Pin Lithium-ion;Công suất: 65W;Thời gian dùng - sạc: Dùng khoảng 120 - 140 phút - Sạc khoảng 2.5 giờ;Khả năng vượt vật cản: 24 mm;Loại giẻ lau: Cuộn lăn lau;Bộ lọc: M6;Ứng dụng kết nối: Ecovacs Home, Wifi 4.0, 2.4 GHz;Số bản đồ: 3;Dung tích khoang chứa bụi: 260 ml;Độ ồn: 71 dB;Tự động nâng giẻ lau: 15 mm;Tốc độ xoay: 200 vòng/phút;Loại chổi chính: Chổi cao su kép;Dung tích túi rác trạm: 3 lít;Dung tích khoang chứa nước: 4 lít chứa nước sạch, 2.2 lít chứa nước bẩn;Kích thước - Khối lượng robot: Ngang 35.5 cm - Cao 9.5 cm - Sâu 35.1 cm - Nặng 5.3 kg;Kích thước - Khối lượng trạm sạc: Ngang 34 cm - Cao 50 cm - Sâu 46 cm - Nặng 7.9 kg;Phiên bản: Quốc tế' ELSE specs END,
  description = CASE WHEN description='Ecovacs Deebot T90 Pro Omni có lực hút tối đa 30000 Pa và pin 4000 mAh - Pin Lithium-ion. Diện tích sử dụng tham khảo là 400m². Khi lên lịch dọn từng phòng, bạn có thể ưu tiên khu vực có nhiều bụi như cửa ra vào.' THEN 'Ecovacs Deebot T90 Pro Omni có lực hút tối đa 30000 Pa và pin 4000 mAh - Pin Lithium-ion. Diện tích sử dụng tham khảo là 400m². Khi lên lịch dọn từng phòng, bạn có thể ưu tiên khu vực có nhiều bụi như cửa ra vào.

Diện tích sử dụng trong thông số là mốc tham khảo khi chọn phòng. Đồ nội thất và cách chia phòng có thể ảnh hưởng đến hiệu quả thực tế. Hãy dành khoảng trống quanh thiết bị để dễ vệ sinh và bảo trì.' ELSE description END
WHERE id=550 AND sku='AK-550';

UPDATE products SET
  image = CASE WHEN image='/catalog/551-1.webp' AND gallery='/catalog/551-2.webp,/catalog/551-3.webp' THEN '/catalog/551-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/551-1.webp' AND gallery='/catalog/551-2.webp,/catalog/551-3.webp' THEN '/catalog/551-2.webp,/catalog/views/551-3.webp,/catalog/views/551-4.webp,/catalog/views/551-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Lực hút tối đa: 13000 Pa;Diện tích sử dụng: Dưới 250m²;Pin: 5200 mAh;Công suất: 75W;Thời gian dùng - sạc: Dùng khoảng 120 - 150 phút - Sạc khoảng 3.5 giờ;Khả năng vượt vật cản: >20 mm;Loại giẻ lau: Giẻ lau xoay kép;Bộ lọc: HEPA 10;Ứng dụng kết nối: Dreamehome, Không giới hạn tài khoản kết nối, Wifi 4.0, 2.4 GHz;Số bản đồ: 4;Dung tích khoang chứa bụi: 320 ml' THEN 'Lực hút tối đa: 13000 Pa;Diện tích sử dụng: Dưới 250m²;Pin: 5200 mAh;Công suất: 75W;Thời gian dùng - sạc: Dùng khoảng 120 - 150 phút - Sạc khoảng 3.5 giờ;Khả năng vượt vật cản: >20 mm;Loại giẻ lau: Giẻ lau xoay kép;Bộ lọc: HEPA 10;Ứng dụng kết nối: Dreamehome, Không giới hạn tài khoản kết nối, Wifi 4.0, 2.4 GHz;Số bản đồ: 4;Dung tích khoang chứa bụi: 320 ml;Độ ồn: 63 dB;Tự động nâng giẻ lau: 10.5 mm;Tốc độ xoay: 180 vòng/phút;Loại chổi chính: Chổi cao su đơn;Dung tích túi rác trạm: 3.2 lít;Dung tích khoang chứa nước: 4.5 lít chứa nước sạch, 4 lít chứa nước bẩn;Bộ cấp thoát nước tự động: Không hỗ trợ;Kích thước - Khối lượng robot: Ngang 35 cm - Cao 9.5 cm - Sâu 35 cm - Nặng 3.9 kg;Kích thước - Khối lượng trạm sạc: Ngang 34 cm - Cao 59 cm - Sâu 45.6 cm - Nặng 8.3 kg' ELSE specs END,
  description = CASE WHEN description='Dreame D20 Ultra có lực hút tối đa 13000 Pa và pin 5200 mAh. Diện tích sử dụng tham khảo là dưới 250m². Khi lên lịch dọn từng phòng, bạn có thể ưu tiên khu vực có nhiều bụi như cửa ra vào.' THEN 'Dreame D20 Ultra có lực hút tối đa 13000 Pa và pin 5200 mAh. Diện tích sử dụng tham khảo là dưới 250m². Khi lên lịch dọn từng phòng, bạn có thể ưu tiên khu vực có nhiều bụi như cửa ra vào.

Diện tích sử dụng trong thông số là mốc tham khảo khi chọn phòng. Đồ nội thất và cách chia phòng có thể ảnh hưởng đến hiệu quả thực tế. Hãy dành khoảng trống quanh thiết bị để dễ vệ sinh và bảo trì.' ELSE description END
WHERE id=551 AND sku='AK-551';

UPDATE products SET
  image = CASE WHEN image='/catalog/552-1.webp' AND gallery='/catalog/552-2.webp,/catalog/552-3.webp' THEN '/catalog/552-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/552-1.webp' AND gallery='/catalog/552-2.webp,/catalog/552-3.webp' THEN '/catalog/552-2.webp,/catalog/views/552-3.webp,/catalog/views/552-4.webp,/catalog/views/552-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Lực hút tối đa: 20000 Pa;Diện tích sử dụng: Dưới 250m²;Pin: 6400 mAh;Công suất: 75W;Thời gian dùng - sạc: Dùng khoảng 120 - 150 phút - Sạc khoảng 4 giờ;Khả năng vượt vật cản: Gờ đôi >60 mm (42 + 18 mm);Loại giẻ lau: Giẻ lau xoay kép;Bộ lọc: HEPA 10;Ứng dụng kết nối: Dreamehome, Không giới hạn tài khoản kết nối, Wifi 4.0, 2.4 GHz;Số bản đồ: 4;Dung tích khoang chứa bụi: 395 ml' THEN 'Lực hút tối đa: 20000 Pa;Diện tích sử dụng: Dưới 250m²;Pin: 6400 mAh;Công suất: 75W;Thời gian dùng - sạc: Dùng khoảng 120 - 150 phút - Sạc khoảng 4 giờ;Khả năng vượt vật cản: Gờ đôi >60 mm (42 + 18 mm);Loại giẻ lau: Giẻ lau xoay kép;Bộ lọc: HEPA 10;Ứng dụng kết nối: Dreamehome, Không giới hạn tài khoản kết nối, Wifi 4.0, 2.4 GHz;Số bản đồ: 4;Dung tích khoang chứa bụi: 395 ml;Độ ồn: 63 dB;Tự động nâng giẻ lau: 10.5 mm;Tốc độ xoay: 200 vòng/phút;Loại chổi chính: Chổi cao su kép;Dung tích túi rác trạm: 3.2 lít;Dung tích khoang chứa nước: 4.5 lít chứa nước sạch, 4 lít chứa nước bẩn;Bộ cấp thoát nước tự động: Có hỗ trợ tương thích (không kèm theo máy);Kích thước - Khối lượng robot: Ngang 35 cm - Cao 8.95 cm - Sâu 35 cm - Nặng 4.06 kg;Kích thước - Khối lượng trạm sạc: Ngang 34 cm - Cao 59 cm - Sâu 45.7 cm - Nặng 9.54 kg' ELSE specs END,
  description = CASE WHEN description='Dreame X50 Ultra có lực hút tối đa 20000 Pa và pin 6400 mAh. Diện tích sử dụng tham khảo là dưới 250m². Khi lên lịch dọn từng phòng, bạn có thể ưu tiên khu vực có nhiều bụi như cửa ra vào.' THEN 'Dreame X50 Ultra có lực hút tối đa 20000 Pa và pin 6400 mAh. Diện tích sử dụng tham khảo là dưới 250m². Khi lên lịch dọn từng phòng, bạn có thể ưu tiên khu vực có nhiều bụi như cửa ra vào.

Diện tích sử dụng trong thông số là mốc tham khảo khi chọn phòng. Đồ nội thất và cách chia phòng có thể ảnh hưởng đến hiệu quả thực tế. Hãy dành khoảng trống quanh thiết bị để dễ vệ sinh và bảo trì.' ELSE description END
WHERE id=552 AND sku='AK-552';

UPDATE products SET
  image = CASE WHEN image='/catalog/553-1.webp' AND gallery='/catalog/553-2.webp,/catalog/553-3.webp' THEN '/catalog/553-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/553-1.webp' AND gallery='/catalog/553-2.webp,/catalog/553-3.webp' THEN '/catalog/553-2.webp,/catalog/553-3.webp,/catalog/views/553-4.webp,/catalog/views/553-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Lực hút tối đa: 5000 Pa;Diện tích sử dụng: 150m²;Pin: 2600 mAh - Pin Lithium-ion;Công suất: 55W;Thời gian dùng - sạc: Dùng khoảng 120 phút - Sạc khoảng 6 giờ;Khả năng vượt vật cản: 18 mm;Loại giẻ lau: Giẻ lau thường hình bán nguyệt;Bộ lọc: Bộ lọc HEPA;Ứng dụng kết nối: Kết nối tối đa 10 tài khoản, Wifi 4.0, 2.4 GHz, Xiaomi Home;Số bản đồ: 4;Dung tích khoang chứa bụi: 520 ml' THEN 'Lực hút tối đa: 5000 Pa;Diện tích sử dụng: 150m²;Pin: 2600 mAh - Pin Lithium-ion;Công suất: 55W;Thời gian dùng - sạc: Dùng khoảng 120 phút - Sạc khoảng 6 giờ;Khả năng vượt vật cản: 18 mm;Loại giẻ lau: Giẻ lau thường hình bán nguyệt;Bộ lọc: Bộ lọc HEPA;Ứng dụng kết nối: Kết nối tối đa 10 tài khoản, Wifi 4.0, 2.4 GHz, Xiaomi Home;Số bản đồ: 4;Dung tích khoang chứa bụi: 520 ml;Độ ồn: 65 dB;Loại chổi chính: Chổi lông cao su;Dung tích khoang chứa nước: 260 ml;Kích thước - Khối lượng robot: Ngang 34 cm - Cao 9.7 cm - Sâu 34 cm - Nặng 3.81 kg;Kích thước - Khối lượng trạm sạc: Ngang 13 cm - Cao 9.5 cm - Sâu 12.1 cm - Nặng 2 kg;Phiên bản: Quốc tế;Sản xuất tại: Trung Quốc' ELSE specs END,
  description = CASE WHEN description='Xiaomi Robot Vacuum S40C có lực hút tối đa 5000 Pa và pin 2600 mAh - Pin Lithium-ion. Diện tích sử dụng tham khảo là 150m². Khi lên lịch dọn từng phòng, bạn có thể ưu tiên khu vực có nhiều bụi như cửa ra vào.' THEN 'Xiaomi Robot Vacuum S40C có lực hút tối đa 5000 Pa và pin 2600 mAh - Pin Lithium-ion. Diện tích sử dụng tham khảo là 150m². Khi lên lịch dọn từng phòng, bạn có thể ưu tiên khu vực có nhiều bụi như cửa ra vào.

Diện tích sử dụng trong thông số là mốc tham khảo khi chọn phòng. Đồ nội thất và cách chia phòng có thể ảnh hưởng đến hiệu quả thực tế. Hãy dành khoảng trống quanh thiết bị để dễ vệ sinh và bảo trì.' ELSE description END
WHERE id=553 AND sku='AK-553';

UPDATE products SET
  image = CASE WHEN image='/catalog/554-1.webp' AND gallery='/catalog/554-2.webp,/catalog/554-3.webp' THEN '/catalog/554-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/554-1.webp' AND gallery='/catalog/554-2.webp,/catalog/554-3.webp' THEN '/catalog/554-2.webp,/catalog/views/554-3.webp,/catalog/views/554-4.webp,/catalog/views/554-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Lực hút tối đa: 6000 Pa;Diện tích sử dụng: 280m²;Pin: 5200 mAh - Pin Lithium-ion;Công suất: 75W;Thời gian dùng - sạc: Dùng khoảng 140 phút - Sạc khoảng 6.5 giờ;Khả năng vượt vật cản: 20 mm;Loại giẻ lau: Giẻ lau xoay kép;Bộ lọc: Bộ lọc HEPA;Ứng dụng kết nối: Kết nối tối đa 10 tài khoản, Wifi 4.0, 2.4 GHz, Xiaomi Home;Số bản đồ: 4;Dung tích khoang chứa bụi: 350' THEN 'Lực hút tối đa: 6000 Pa;Diện tích sử dụng: 280m²;Pin: 5200 mAh - Pin Lithium-ion;Công suất: 75W;Thời gian dùng - sạc: Dùng khoảng 140 phút - Sạc khoảng 6.5 giờ;Khả năng vượt vật cản: 20 mm;Loại giẻ lau: Giẻ lau xoay kép;Bộ lọc: Bộ lọc HEPA;Ứng dụng kết nối: Kết nối tối đa 10 tài khoản, Wifi 4.0, 2.4 GHz, Xiaomi Home;Số bản đồ: 4;Dung tích khoang chứa bụi: 350;Tự động nâng giẻ lau: 7 mm;Tốc độ xoay: 180 vòng/phút;Loại chổi chính: Chổi lông cao su;Dung tích khoang chứa nước: 4 lít chứa nước sạch, 4 lít chứa nước bẩn;Bộ cấp thoát nước tự động: Không hỗ trợ;Kích thước - Khối lượng robot: Ngang 35 cm - Cao 9.7 cm - Sâu 35 cm - Nặng 3.67 kg;Kích thước - Khối lượng trạm sạc: Ngang 34 cm - Cao 58.6 cm - Sâu 42.7 cm - Nặng 12.3 kg;Phiên bản: Quốc tế;Sản xuất tại: Trung Quốc' ELSE specs END,
  description = CASE WHEN description='Xiaomi Robot Vacuum X20+ có lực hút tối đa 6000 Pa và pin 5200 mAh - Pin Lithium-ion. Diện tích sử dụng tham khảo là 280m². Khi lên lịch dọn từng phòng, bạn có thể ưu tiên khu vực có nhiều bụi như cửa ra vào.' THEN 'Xiaomi Robot Vacuum X20+ có lực hút tối đa 6000 Pa và pin 5200 mAh - Pin Lithium-ion. Diện tích sử dụng tham khảo là 280m². Khi lên lịch dọn từng phòng, bạn có thể ưu tiên khu vực có nhiều bụi như cửa ra vào.

Diện tích sử dụng trong thông số là mốc tham khảo khi chọn phòng. Đồ nội thất và cách chia phòng có thể ảnh hưởng đến hiệu quả thực tế. Hãy dành khoảng trống quanh thiết bị để dễ vệ sinh và bảo trì.' ELSE description END
WHERE id=554 AND sku='AK-554';

UPDATE products SET
  image = CASE WHEN image='/catalog/555-1.webp' AND gallery='/catalog/555-2.webp' THEN '/catalog/555-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/555-1.webp' AND gallery='/catalog/555-2.webp' THEN '/catalog/555-2.webp,/catalog/views/555-3.webp,/catalog/views/555-4.webp,/catalog/views/555-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Loại thiết bị: Nồi cơm điện;Công suất: 595–710 W;Điện áp: 220–240 V;Tần số điện: 50–60 Hz;Model: MFB120A-1;Thông số chính: 1 lít gạo, 3 lít nước;Đặc điểm: Lòng nồi hợp kim nhôm' THEN 'Loại thiết bị: Nồi cơm điện;Công suất: 595–710 W;Điện áp: 220–240 V;Tần số điện: 50–60 Hz;Model: MFB120A-1;Dung tích gạo: 1 lít;Dung tích nước: 3 lít;Vật liệu lòng nồi: Hợp kim nhôm;Kết nối: Wi-Fi 2,4 GHz' ELSE specs END,
  description = CASE WHEN description='Xiaomi Smart Multifunctional Rice Cooker 3L là nồi cơm điện có công suất 595–710 W, dùng điện áp 220–240 V. Dung tích 3 lít cho phép chuẩn bị cơm cho nhiều người trong một lần nấu.' THEN 'Xiaomi Smart Multifunctional Rice Cooker 3L là nồi cơm điện có công suất 595–710 W, dùng điện áp 220–240 V. Dung tích 3 lít cho phép chuẩn bị cơm cho nhiều người trong một lần nấu.

Khi đo vị trí đặt máy, hãy tính thêm khoảng trống để mở nắp hoặc cửa và lấy thực phẩm ra ngoài. Các bộ phận thường xuyên tiếp xúc với thực phẩm cần được vệ sinh theo hướng dẫn đi kèm.' ELSE description END
WHERE id=555 AND sku='AK-555';

UPDATE products SET
  image = CASE WHEN image='/catalog/556-1.webp' AND gallery='/catalog/556-2.webp' THEN '/catalog/556-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/556-1.webp' AND gallery='/catalog/556-2.webp' THEN '/catalog/556-2.webp,/catalog/views/556-3.webp,/catalog/views/556-4.webp,/catalog/views/556-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Loại thiết bị: Nồi cơm điện;Công suất: 320–380 W;Điện áp: 220–240 V;Tần số điện: 50–60 Hz;Model: MFB05M0-9;Thông số chính: 0,48 lít gạo, 1,5 lít nước;Đặc điểm: 196 × 221 × 181 mm' THEN 'Loại thiết bị: Nồi cơm điện;Công suất: 320–380 W;Điện áp: 220–240 V;Tần số điện: 50–60 Hz;Model: MFB05M0-9;Dung tích gạo: 0,48 lít;Dung tích nước: 1,5 lít;Vật liệu lòng nồi: Hợp kim nhôm;Kích thước: 196 × 221 × 181 mm' ELSE specs END,
  description = CASE WHEN description='Xiaomi Multifunctional Rice Cooker 1.5L là nồi cơm điện có công suất 320–380 W, dùng điện áp 220–240 V. Lòng nồi 1,5 lít phù hợp với khẩu phần nhỏ hoặc căn bếp ít chỗ trống.' THEN 'Xiaomi Multifunctional Rice Cooker 1.5L là nồi cơm điện có công suất 320–380 W, dùng điện áp 220–240 V. Lòng nồi 1,5 lít phù hợp với khẩu phần nhỏ hoặc căn bếp ít chỗ trống.

Khi đo vị trí đặt máy, hãy tính thêm khoảng trống để mở nắp hoặc cửa và lấy thực phẩm ra ngoài. Các bộ phận thường xuyên tiếp xúc với thực phẩm cần được vệ sinh theo hướng dẫn đi kèm.' ELSE description END
WHERE id=556 AND sku='AK-556';

UPDATE products SET
  image = CASE WHEN image='/catalog/557-1.webp' AND gallery='/catalog/557-2.webp,/catalog/557-3.webp' THEN '/catalog/557-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/557-1.webp' AND gallery='/catalog/557-2.webp,/catalog/557-3.webp' THEN '/catalog/557-2.webp,/catalog/557-3.webp,/catalog/views/557-4.webp,/catalog/views/557-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Loại thiết bị: Máy xay nấu;Công suất: 1000 W khi xay;Điện áp: 220–240 V;Tần số điện: 50–60 Hz;Model: MPBJ001ACM-1A;Thông số chính: 1,6 lít lạnh, 1,2 lít nóng;Đặc điểm: Gia nhiệt 800–950 W' THEN 'Loại thiết bị: Máy xay nấu;Công suất: 1000 W khi xay;Điện áp: 220–240 V;Tần số điện: 50–60 Hz;Model: MPBJ001ACM-1A;Đồ uống lạnh: 1,6 lít;Đồ uống nóng: 1,2 lít;Công suất gia nhiệt: 800–950 W;Kích thước: 188 × 222 × 436 mm;Kết nối: Wi-Fi 2,4 GHz' ELSE specs END,
  description = CASE WHEN description='Xiaomi Smart Blender là máy xay nấu có công suất 1000 W khi xay, dùng điện áp 220–240 V. Bạn có thể chuẩn bị sinh tố trái cây hoặc món súp xay ngay tại nhà.' THEN 'Xiaomi Smart Blender là máy xay nấu có công suất 1000 W khi xay, dùng điện áp 220–240 V. Bạn có thể chuẩn bị sinh tố trái cây hoặc món súp xay ngay tại nhà.

Khi đo vị trí đặt máy, hãy tính thêm khoảng trống để mở nắp hoặc cửa và lấy thực phẩm ra ngoài. Các bộ phận thường xuyên tiếp xúc với thực phẩm cần được vệ sinh theo hướng dẫn đi kèm.' ELSE description END
WHERE id=557 AND sku='AK-557';

UPDATE products SET
  image = CASE WHEN image='/catalog/558-1.webp' AND gallery='/catalog/558-2.webp,/catalog/558-3.webp' THEN '/catalog/558-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/558-1.webp' AND gallery='/catalog/558-2.webp,/catalog/558-3.webp' THEN '/catalog/558-2.webp,/catalog/558-3.webp,/catalog/views/558-4.webp,/catalog/views/558-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Loại thiết bị: Lò vi sóng;Công suất: 1100 W đầu vào;Điện áp: 220–230 V;Tần số điện: 50 Hz;Model: MWB010-2A;Thông số chính: 20 lít, 2450 MHz;Đặc điểm: 456 × 343 × 264 mm' THEN 'Loại thiết bị: Lò vi sóng;Công suất: 1100 W đầu vào;Điện áp: 220–230 V;Tần số điện: 50 Hz;Model: MWB010-2A;Dung tích: 20 lít;Tần số vi sóng: 2450 MHz;Kích thước: 456 × 343 × 264 mm;Cơ chế gia nhiệt: Vi sóng' ELSE specs END,
  description = CASE WHEN description='Xiaomi Microwave Oven 20L là lò vi sóng có công suất 1100 W đầu vào, dùng điện áp 220–230 V. Khoang 20 lít phù hợp để hâm nóng thức ăn theo từng phần.' THEN 'Xiaomi Microwave Oven 20L là lò vi sóng có công suất 1100 W đầu vào, dùng điện áp 220–230 V. Khoang 20 lít phù hợp để hâm nóng thức ăn theo từng phần.

Khi đo vị trí đặt máy, hãy tính thêm khoảng trống để mở nắp hoặc cửa và lấy thực phẩm ra ngoài. Các bộ phận thường xuyên tiếp xúc với thực phẩm cần được vệ sinh theo hướng dẫn đi kèm.' ELSE description END
WHERE id=558 AND sku='AK-558';

UPDATE products SET
  image = CASE WHEN image='/catalog/559-1.webp' AND gallery='/catalog/559-2.webp,/catalog/559-3.webp' THEN '/catalog/559-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/559-1.webp' AND gallery='/catalog/559-2.webp,/catalog/559-3.webp' THEN '/catalog/559-2.webp,/catalog/views/559-3.webp,/catalog/views/559-4.webp,/catalog/views/559-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Loại thiết bị: Ấm điện;Công suất: 1800 W;Điện áp: 220–240 V;Tần số điện: 50–60 Hz;Model: MJJYSH01-A;Thông số chính: 1,7 lít, 1,2 kg;Đặc điểm: Wi-Fi 2,4 GHz' THEN 'Loại thiết bị: Ấm điện;Công suất: 1800 W;Điện áp: 220–240 V;Tần số điện: 50–60 Hz;Model: MJJYSH01-A;Dung tích: 1,7 lít;Khối lượng: 1,2 kg;Kết nối: Wi-Fi 2,4 GHz;Kích thước: 273 × 155 × 242 mm' ELSE specs END,
  description = CASE WHEN description='Xiaomi Smart Kettle 2 Pro là ấm điện có công suất 1800 W, dùng điện áp 220–240 V. Có thể lựa chọn nhiệt độ nước phù hợp khi pha trà hoặc cà phê.' THEN 'Xiaomi Smart Kettle 2 Pro là ấm điện có công suất 1800 W, dùng điện áp 220–240 V. Có thể lựa chọn nhiệt độ nước phù hợp khi pha trà hoặc cà phê.

Khi đo vị trí đặt máy, hãy tính thêm khoảng trống để mở nắp hoặc cửa và lấy thực phẩm ra ngoài. Các bộ phận thường xuyên tiếp xúc với thực phẩm cần được vệ sinh theo hướng dẫn đi kèm.' ELSE description END
WHERE id=559 AND sku='AK-559';

UPDATE products SET
  image = CASE WHEN image='/catalog/560-1.webp' AND gallery='/catalog/560-2.webp' THEN '/catalog/560-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/560-1.webp' AND gallery='/catalog/560-2.webp' THEN '/catalog/560-2.webp,/catalog/views/560-3.webp,/catalog/views/560-4.webp,/catalog/views/560-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Loại thiết bị: Bếp từ đơn;Công suất: 2100 W;Điện áp: 220–240 V;Tần số điện: 50–60 Hz;Model: DCL002CM-1;Thông số chính: 280 × 265 × 75 mm;Đặc điểm: Khối lượng tịnh 2,1 kg' THEN 'Loại thiết bị: Bếp từ đơn;Công suất: 2100 W;Điện áp: 220–240 V;Tần số điện: 50–60 Hz;Model: DCL002CM-1;Kích thước: 280 × 265 × 75 mm;Khối lượng: 2,1 kg;Cả bao bì: 2,5 kg;Loại nồi: Đáy nhiễm từ' ELSE specs END,
  description = CASE WHEN description='Xiaomi Induction Cooker Lite là bếp từ đơn có công suất 2100 W, dùng điện áp 220–240 V. Bếp đơn gọn cho bàn ăn, sử dụng với nồi có đáy nhiễm từ.' THEN 'Xiaomi Induction Cooker Lite là bếp từ đơn có công suất 2100 W, dùng điện áp 220–240 V. Bếp đơn gọn cho bàn ăn, sử dụng với nồi có đáy nhiễm từ.

Khi đo vị trí đặt máy, hãy tính thêm khoảng trống để mở nắp hoặc cửa và lấy thực phẩm ra ngoài. Các bộ phận thường xuyên tiếp xúc với thực phẩm cần được vệ sinh theo hướng dẫn đi kèm.' ELSE description END
WHERE id=560 AND sku='AK-560';

UPDATE products SET
  image = CASE WHEN image='/catalog/561-1.webp' AND gallery='/catalog/561-2.webp,/catalog/561-3.webp' THEN '/catalog/561-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/561-1.webp' AND gallery='/catalog/561-2.webp,/catalog/561-3.webp' THEN '/catalog/561-3.webp,/catalog/views/561-3.webp,/catalog/views/561-4.webp,/catalog/views/561-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Công nghệ màn hình: AMOLED;Kích thước màn hình: 1.82 inch;Độ phân giải: 480 × 408 pixels;Chất liệu mặt: Kính cường lực;Chất liệu khung viền: Nhôm;Chất liệu dây: Fluoro;Chu vi cổ tay phù hợp: 12 -19;Chống nước / Kháng nước: Chống nước 5 ATM - ISO 22810:2010 (Tắm, bơi vùng nước nông);Ứng dụng quản lý: Huawei Health;Định vị: GPS, GLONASS, BDS, QZSS, Galileo;Kết nối: Bluetooth v5.2, WLAN 2.4 GHz' THEN 'Công nghệ màn hình: AMOLED;Kích thước màn hình: 1.82 inch;Độ phân giải: 480 × 408 pixels;Chất liệu mặt: Kính cường lực;Chất liệu khung viền: Nhôm;Chất liệu dây: Fluoro;Chu vi cổ tay phù hợp: 12 -19;Chống nước / Kháng nước: Chống nước 5 ATM - ISO 22810:2010 (Tắm, bơi vùng nước nông);Ứng dụng quản lý: Huawei Health;Định vị: GPS, GLONASS, BDS, QZSS, Galileo;Kết nối: Bluetooth v5.2, WLAN 2.4 GHz;Kích thước mặt: 42.9mm;Độ rộng dây: 2 cm;Khả năng thay dây: Có;Thời gian sạc: Khoảng 1.25 giờ;Cổng sạc: Đế sạc nam châm;Hỗ trợ nghe gọi: Nghe gọi ngay trên đồng hồ;Tiện ích đặc biệt: Màn hình luôn hiển thị;Hệ điều hành: Harmony OS;Sản xuất tại: Trung Quốc' ELSE specs END,
  description = CASE WHEN description='Huawei Watch Fit 5 trang bị màn hình AMOLED giúp đọc thông báo và theo dõi các chỉ số vận động ngay trên cổ tay. Khi tập luyện ngoài trời, bạn có thể chọn mặt đồng hồ ưu tiên thời gian và số bước.' THEN 'Huawei Watch Fit 5 trang bị màn hình AMOLED giúp đọc thông báo và theo dõi các chỉ số vận động ngay trên cổ tay. Khi tập luyện ngoài trời, bạn có thể chọn mặt đồng hồ ưu tiên thời gian và số bước.

Độ sáng, số thông báo và thời gian bật màn hình ảnh hưởng đến số ngày sử dụng giữa hai lần sạc. Khi tập ngoài trời, hãy chọn mặt đồng hồ có độ tương phản cao để xem nhanh thời gian và tiến độ.' ELSE description END
WHERE id=561 AND sku='AK-561';

UPDATE products SET
  image = CASE WHEN image='/catalog/562-1.webp' AND gallery='/catalog/562-2.webp' THEN '/catalog/562-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/562-1.webp' AND gallery='/catalog/562-2.webp' THEN '/catalog/views/562-2.webp,/catalog/views/562-3.webp,/catalog/views/562-4.webp,/catalog/views/562-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Công nghệ màn hình: AMOLED;Kích thước màn hình: 1.92 inch;Độ phân giải: 480 × 408 pixels;Chất liệu mặt: Kính Sapphire;Chất liệu khung viền: Khung Nhôm - Viền Titanium;Chất liệu dây: Fluoro;Chu vi cổ tay phù hợp: 13 - 21 cm;Chống nước / Kháng nước: Chống nước 5 ATM - ISO 22810:2010 (Tắm, bơi vùng nước nông);Ứng dụng quản lý: Huawei Health;Định vị: Beidou, GPS, NAVIC, Galileo, GLONASS, QZSS, Băng tần kép (L1 và L5);Kết nối: Bluetooth v5.2, NFC' THEN 'Công nghệ màn hình: AMOLED;Kích thước màn hình: 1.92 inch;Độ phân giải: 480 × 408 pixels;Chất liệu mặt: Kính Sapphire;Chất liệu khung viền: Khung Nhôm - Viền Titanium;Chất liệu dây: Fluoro;Chu vi cổ tay phù hợp: 13 - 21 cm;Chống nước / Kháng nước: Chống nước 5 ATM - ISO 22810:2010 (Tắm, bơi vùng nước nông);Ứng dụng quản lý: Huawei Health;Định vị: Beidou, GPS, NAVIC, Galileo, GLONASS, QZSS, Băng tần kép (L1 và L5);Kết nối: Bluetooth v5.2, NFC;Kích thước mặt: 44.5mm;Độ rộng dây: 2 cm;Khả năng thay dây: Có;Kích thước, khối lượng: Dài 44.5mm - Ngang 40.8mm - Dày 9.5mm - Nặng 30.4g;Thời gian sạc: Khoảng 1 giờ;Cổng sạc: Đế sạc nam châm;Hỗ trợ nghe gọi: Nghe gọi ngay trên đồng hồ;Hệ điều hành: Harmony OS;Sản xuất tại: Trung Quốc' ELSE specs END,
  description = CASE WHEN description='Huawei Watch Fit 5 Pro trang bị màn hình AMOLED giúp đọc thông báo và theo dõi các chỉ số vận động ngay trên cổ tay. Khi tập luyện ngoài trời, bạn có thể chọn mặt đồng hồ ưu tiên thời gian và số bước.' THEN 'Huawei Watch Fit 5 Pro trang bị màn hình AMOLED giúp đọc thông báo và theo dõi các chỉ số vận động ngay trên cổ tay. Khi tập luyện ngoài trời, bạn có thể chọn mặt đồng hồ ưu tiên thời gian và số bước.

Độ sáng, số thông báo và thời gian bật màn hình ảnh hưởng đến số ngày sử dụng giữa hai lần sạc. Khi tập ngoài trời, hãy chọn mặt đồng hồ có độ tương phản cao để xem nhanh thời gian và tiến độ.' ELSE description END
WHERE id=562 AND sku='AK-562';

UPDATE products SET
  image = CASE WHEN image='/catalog/563-1.webp' AND gallery='/catalog/563-2.webp,/catalog/563-3.webp' THEN '/catalog/563-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/563-1.webp' AND gallery='/catalog/563-2.webp,/catalog/563-3.webp' THEN '/catalog/563-2.webp,/catalog/563-3.webp,/catalog/views/563-4.webp,/catalog/views/563-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Công nghệ màn hình: Super AMOLED;Kích thước màn hình: 1.34 inch;Độ phân giải: 438 x 438 pixels;Thời gian sử dụng pin: Khoảng 40 giờ (Khi tắt Always-On-Display);Chất liệu mặt: Kính Sapphire;Chất liệu khung viền: Nhôm nguyên khối;Chất liệu dây: Silicone;Chống nước / Kháng nước: Chống nước 5 ATM - ISO 22810:2010 (Tắm, bơi vùng nước nông);Ứng dụng quản lý: Galaxy Wearable, Samsung Health, Samsung Health Monitor;Định vị: Băng tần kép (L1 và L5), Beidou, GLONASS, Galileo, GPS;Kết nối: Wifi, Bluetooth v5.3, NFC' THEN 'Công nghệ màn hình: Super AMOLED;Kích thước màn hình: 1.34 inch;Độ phân giải: 438 x 438 pixels;Thời gian sử dụng pin: Khoảng 40 giờ (Khi tắt Always-On-Display);Chất liệu mặt: Kính Sapphire;Chất liệu khung viền: Nhôm nguyên khối;Chất liệu dây: Silicone;Chống nước / Kháng nước: Chống nước 5 ATM - ISO 22810:2010 (Tắm, bơi vùng nước nông);Ứng dụng quản lý: Galaxy Wearable, Samsung Health, Samsung Health Monitor;Định vị: Băng tần kép (L1 và L5), Beidou, GLONASS, Galileo, GPS;Kết nối: Wifi, Bluetooth v5.3, NFC;Kích thước mặt: 40mm;Độ rộng dây: 2.69 cm;Khả năng thay dây: Có;Kích thước, khối lượng: Dài 42.7mm - Ngang 40.4mm - Dày 8.6mm - Nặng 30.1g;Thời gian sạc: Khoảng 1.1 giờ;Dung lượng pin: 325 mAh;Cổng sạc: Đế sạc nam châm;Sim: eSIM;Hỗ trợ nghe gọi: Nghe gọi độc lập' ELSE specs END,
  description = CASE WHEN description='Samsung Galaxy Watch8 LTE 40mm trang bị màn hình Super AMOLED giúp đọc thông báo và theo dõi các chỉ số vận động ngay trên cổ tay. Khi tập luyện ngoài trời, bạn có thể chọn mặt đồng hồ ưu tiên thời gian và số bước.' THEN 'Samsung Galaxy Watch8 LTE 40mm trang bị màn hình Super AMOLED giúp đọc thông báo và theo dõi các chỉ số vận động ngay trên cổ tay. Khi tập luyện ngoài trời, bạn có thể chọn mặt đồng hồ ưu tiên thời gian và số bước.

Độ sáng, số thông báo và thời gian bật màn hình ảnh hưởng đến số ngày sử dụng giữa hai lần sạc. Khi tập ngoài trời, hãy chọn mặt đồng hồ có độ tương phản cao để xem nhanh thời gian và tiến độ.' ELSE description END
WHERE id=563 AND sku='AK-563';

UPDATE products SET
  image = CASE WHEN image='/catalog/564-1.webp' AND gallery='/catalog/564-2.webp,/catalog/564-3.webp' THEN '/catalog/564-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/564-1.webp' AND gallery='/catalog/564-2.webp,/catalog/564-3.webp' THEN '/catalog/564-2.webp,/catalog/564-3.webp,/catalog/views/564-4.webp,/catalog/views/564-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Công nghệ màn hình: AMOLED;Kích thước màn hình: 1.32 inch;Độ phân giải: 466 x 466 pixels;Thời gian sử dụng pin: Khoảng 7 ngày (khi sử dụng thường xuyên), Khoảng 14 ngày (ở chế độ cơ bản);Chất liệu mặt: Kính cường lực Kunlun;Chất liệu khung viền: Hợp kim Titanium;Chất liệu dây: Nylon;Chu vi cổ tay phù hợp: 12 - 19;Chống nước / Kháng nước: Kháng nước IP69;Ứng dụng quản lý: Huawei Health;Định vị: GNSS, GPS, GLONASS, Băng tần kép (L1 và L5), QZSS, NAVIC, Beidou, Galileo;Kết nối: Wi-Fi 6, WLAN, Bluetooth v6.0' THEN 'Công nghệ màn hình: AMOLED;Kích thước màn hình: 1.32 inch;Độ phân giải: 466 x 466 pixels;Thời gian sử dụng pin: Khoảng 7 ngày (khi sử dụng thường xuyên), Khoảng 14 ngày (ở chế độ cơ bản);Chất liệu mặt: Kính cường lực Kunlun;Chất liệu khung viền: Hợp kim Titanium;Chất liệu dây: Nylon;Chu vi cổ tay phù hợp: 12 - 19;Chống nước / Kháng nước: Kháng nước IP69;Ứng dụng quản lý: Huawei Health;Định vị: GNSS, GPS, GLONASS, Băng tần kép (L1 và L5), QZSS, NAVIC, Beidou, Galileo;Kết nối: Wi-Fi 6, WLAN, Bluetooth v6.0;Kích thước mặt: 43.5mm;Độ rộng dây: 2.2 cm;Khả năng thay dây: Có;Thời gian sạc: Khoảng 45 phút;Cổng sạc: Sạc không dây;Hỗ trợ nghe gọi: Nghe gọi ngay trên đồng hồ;Tiện ích đặc biệt: Màn hình luôn hiển thị;Hệ điều hành: Harmony OS' ELSE specs END,
  description = CASE WHEN description='Huawei Watch GT Runner 2 trang bị màn hình AMOLED giúp đọc thông báo và theo dõi các chỉ số vận động ngay trên cổ tay. Khi tập luyện ngoài trời, bạn có thể chọn mặt đồng hồ ưu tiên thời gian và số bước.' THEN 'Huawei Watch GT Runner 2 trang bị màn hình AMOLED giúp đọc thông báo và theo dõi các chỉ số vận động ngay trên cổ tay. Khi tập luyện ngoài trời, bạn có thể chọn mặt đồng hồ ưu tiên thời gian và số bước.

Độ sáng, số thông báo và thời gian bật màn hình ảnh hưởng đến số ngày sử dụng giữa hai lần sạc. Khi tập ngoài trời, hãy chọn mặt đồng hồ có độ tương phản cao để xem nhanh thời gian và tiến độ.' ELSE description END
WHERE id=564 AND sku='AK-564';

UPDATE products SET
  image = CASE WHEN image='/catalog/565-1.webp' AND gallery='/catalog/565-2.webp,/catalog/565-3.webp' THEN '/catalog/565-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/565-1.webp' AND gallery='/catalog/565-2.webp,/catalog/565-3.webp' THEN '/catalog/565-2.webp,/catalog/565-3.webp,/catalog/views/565-4.webp,/catalog/views/565-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Công nghệ màn hình: OLED;Độ phân giải: 324 x 394 pixels;Thời gian sử dụng pin: Khoảng 32 giờ ở chế độ tiết kiệm pin, Khoảng 18 giờ (ở chế độ sử dụng thông thường);Chất liệu mặt: Ion-X strengthened glass;Chất liệu khung viền: Nhôm;Chất liệu dây: Silicone;Chu vi cổ tay phù hợp: 13 - 20 cm;Chống nước / Kháng nước: Chống nước 5 ATM - ISO 22810:2010 (Tắm, bơi vùng nước nông);Ứng dụng quản lý: Watch;Định vị: QZSS, GPS, Galileo, GLONASS;Kết nối: Wifi, GPS, Bluetooth v5.3' THEN 'Công nghệ màn hình: OLED;Độ phân giải: 324 x 394 pixels;Thời gian sử dụng pin: Khoảng 32 giờ ở chế độ tiết kiệm pin, Khoảng 18 giờ (ở chế độ sử dụng thông thường);Chất liệu mặt: Ion-X strengthened glass;Chất liệu khung viền: Nhôm;Chất liệu dây: Silicone;Chu vi cổ tay phù hợp: 13 - 20 cm;Chống nước / Kháng nước: Chống nước 5 ATM - ISO 22810:2010 (Tắm, bơi vùng nước nông);Ứng dụng quản lý: Watch;Định vị: QZSS, GPS, Galileo, GLONASS;Kết nối: Wifi, GPS, Bluetooth v5.3;Kích thước mặt: 40mm;Khả năng thay dây: Có;Kích thước, khối lượng: Dài 40mm - Ngang 34mm - Dày 10.7mm - Nặng 26.3g;Cổng sạc: Đế sạc nam châm;Hỗ trợ nghe gọi: Nghe gọi ngay trên đồng hồ;CPU: Apple S10;Bộ nhớ trong: 64 GB;Hệ điều hành: watchOS phiên bản mới nhất;Kết nối được với hệ điều hành: iPhone 11 trở lên, bao gồm iPhone SE (thế hệ thứ 2 trở lên), chạy iOS 27 trở lên' ELSE specs END,
  description = CASE WHEN description='Apple Watch SE 3 GPS 40mm trang bị màn hình OLED giúp đọc thông báo và theo dõi các chỉ số vận động ngay trên cổ tay. Khi tập luyện ngoài trời, bạn có thể chọn mặt đồng hồ ưu tiên thời gian và số bước.' THEN 'Apple Watch SE 3 GPS 40mm trang bị màn hình OLED giúp đọc thông báo và theo dõi các chỉ số vận động ngay trên cổ tay. Khi tập luyện ngoài trời, bạn có thể chọn mặt đồng hồ ưu tiên thời gian và số bước.

Độ sáng, số thông báo và thời gian bật màn hình ảnh hưởng đến số ngày sử dụng giữa hai lần sạc. Khi tập ngoài trời, hãy chọn mặt đồng hồ có độ tương phản cao để xem nhanh thời gian và tiến độ.' ELSE description END
WHERE id=565 AND sku='AK-565';

UPDATE products SET
  image = CASE WHEN image='/catalog/566-1.webp' AND gallery='/catalog/566-2.webp,/catalog/566-3.webp' THEN '/catalog/566-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/566-1.webp' AND gallery='/catalog/566-2.webp,/catalog/566-3.webp' THEN '/catalog/566-3.webp,/catalog/views/566-3.webp,/catalog/views/566-4.webp,/catalog/views/566-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Công nghệ màn hình: AMOLED;Kích thước màn hình: 1.82 inch;Độ phân giải: 480 × 408 pixels;Chất liệu mặt: Kính cường lực;Chất liệu khung viền: Hợp kim nhôm;Chất liệu dây: Silicone;Chu vi cổ tay phù hợp: Tím : 12 - 19 cm Xám - Trắng - Đen: 13 - 21 cm;Chống nước / Kháng nước: Chống nước 5 ATM - ISO 22810:2010 (Tắm, bơi vùng nước nông);Ứng dụng quản lý: Huawei Health;Định vị: QZSS, Beidou, GPS, Galileo, Băng tần kép (L1 và L5), GLONASS;Kết nối: Bluetooth v5.2' THEN 'Công nghệ màn hình: AMOLED;Kích thước màn hình: 1.82 inch;Độ phân giải: 480 × 408 pixels;Chất liệu mặt: Kính cường lực;Chất liệu khung viền: Hợp kim nhôm;Chất liệu dây: Silicone;Chu vi cổ tay phù hợp: Tím : 12 - 19 cm Xám - Trắng - Đen: 13 - 21 cm;Chống nước / Kháng nước: Chống nước 5 ATM - ISO 22810:2010 (Tắm, bơi vùng nước nông);Ứng dụng quản lý: Huawei Health;Định vị: QZSS, Beidou, GPS, Galileo, Băng tần kép (L1 và L5), GLONASS;Kết nối: Bluetooth v5.2;Kích thước mặt: 43mm;Độ rộng dây: 2 cm;Khả năng thay dây: Có;Kích thước, khối lượng: Dài 43mm - Ngang 38mm - Dày 9.5mm - Nặng 27g;Thời gian sạc: Khoảng 1.25 giờ;Cổng sạc: Đế sạc nam châm;Hỗ trợ nghe gọi: Nghe gọi ngay trên đồng hồ;Hệ điều hành: Harmony OS;Sản xuất tại: Trung Quốc' ELSE specs END,
  description = CASE WHEN description='Huawei Watch Fit 4 trang bị màn hình AMOLED giúp đọc thông báo và theo dõi các chỉ số vận động ngay trên cổ tay. Khi tập luyện ngoài trời, bạn có thể chọn mặt đồng hồ ưu tiên thời gian và số bước.' THEN 'Huawei Watch Fit 4 trang bị màn hình AMOLED giúp đọc thông báo và theo dõi các chỉ số vận động ngay trên cổ tay. Khi tập luyện ngoài trời, bạn có thể chọn mặt đồng hồ ưu tiên thời gian và số bước.

Độ sáng, số thông báo và thời gian bật màn hình ảnh hưởng đến số ngày sử dụng giữa hai lần sạc. Khi tập ngoài trời, hãy chọn mặt đồng hồ có độ tương phản cao để xem nhanh thời gian và tiến độ.' ELSE description END
WHERE id=566 AND sku='AK-566';

UPDATE products SET
  image = CASE WHEN image='/catalog/567-1.webp' AND gallery='/catalog/567-2.webp,/catalog/567-3.webp' THEN '/catalog/567-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/567-1.webp' AND gallery='/catalog/567-2.webp,/catalog/567-3.webp' THEN '/catalog/567-2.webp,/catalog/567-3.webp,/catalog/views/567-4.webp,/catalog/views/567-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Công nghệ màn hình: AMOLED;Kích thước màn hình: 1.62 inch;Độ phân giải: 286 x 482 pixels;Thời gian sử dụng pin: Khoảng 3 ngày (khi bật Always On Display), Khoảng 8 ngày (ở chế độ cơ bản);Chất liệu mặt: Kính cường lực;Chất liệu khung viền: Hợp kim nhôm;Chất liệu dây: Cao su;Chu vi cổ tay phù hợp: 13 - 21 cm;Chống nước / Kháng nước: Kháng nước 5 ATM (Tắm, đi mưa thoải mái);Ứng dụng quản lý: Huawei Health;Kết nối: Bluetooth v6.0' THEN 'Công nghệ màn hình: AMOLED;Kích thước màn hình: 1.62 inch;Độ phân giải: 286 x 482 pixels;Thời gian sử dụng pin: Khoảng 3 ngày (khi bật Always On Display), Khoảng 8 ngày (ở chế độ cơ bản);Chất liệu mặt: Kính cường lực;Chất liệu khung viền: Hợp kim nhôm;Chất liệu dây: Cao su;Chu vi cổ tay phù hợp: 13 - 21 cm;Chống nước / Kháng nước: Kháng nước 5 ATM (Tắm, đi mưa thoải mái);Ứng dụng quản lý: Huawei Health;Kết nối: Bluetooth v6.0;Kích thước mặt: 42.6mm;Độ rộng dây: 2.2 cm;Khả năng thay dây: Có;Thời gian sạc: Khoảng 45 phút;Dung lượng pin: 300 mAh;Cổng sạc: Đế sạc nam châm;Hệ điều hành: Harmony OS;Sản xuất tại: Trung Quốc;Thời gian ra mắt: 03/2026' ELSE specs END,
  description = CASE WHEN description='Huawei Band 11 Aluminium sử dụng màn hình AMOLED để hiển thị thời gian, thông báo và tiến độ vận động. Bạn có thể theo dõi số bước trong ngày và xem lại các buổi tập trên điện thoại đã ghép nối.' THEN 'Huawei Band 11 Aluminium sử dụng màn hình AMOLED để hiển thị thời gian, thông báo và tiến độ vận động. Bạn có thể theo dõi số bước trong ngày và xem lại các buổi tập trên điện thoại đã ghép nối.

Đeo vòng vừa vặn để cảm biến tiếp xúc ổn định với cổ tay khi vận động. Đồng bộ với ứng dụng điện thoại sau buổi tập để xem lại các khoảng hoạt động và so sánh tiến độ giữa các ngày.' ELSE description END
WHERE id=567 AND sku='AK-567';

UPDATE products SET
  image = CASE WHEN image='/catalog/568-1.webp' AND gallery='/catalog/568-2.webp,/catalog/568-3.webp' THEN '/catalog/568-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/568-1.webp' AND gallery='/catalog/568-2.webp,/catalog/568-3.webp' THEN '/catalog/568-3.webp,/catalog/views/568-3.webp,/catalog/views/568-4.webp,/catalog/views/568-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Công nghệ màn hình: AMOLED;Kích thước màn hình: 1.74 inch;Độ phân giải: 480 x 336 pixels;Thời gian sử dụng pin: Khoảng 7 ngày (khi bật Always On Display), Khoảng 21 ngày (ở chế độ cơ bản);Chất liệu mặt: Kính cường lực 2.5D;Chất liệu khung viền: Hợp kim nhôm;Chất liệu dây: TPU;Chu vi cổ tay phù hợp: 13.5 - 20.5;Chống nước / Kháng nước: Kháng nước 5 ATM (Tắm, bơi vùng nước nông);Ứng dụng quản lý: Mi Fitness;Định vị: GPS, QZSS, Galileo, GLONASS, GNSS, BDS;Kết nối: Bluetooth v5.4' THEN 'Công nghệ màn hình: AMOLED;Kích thước màn hình: 1.74 inch;Độ phân giải: 480 x 336 pixels;Thời gian sử dụng pin: Khoảng 7 ngày (khi bật Always On Display), Khoảng 21 ngày (ở chế độ cơ bản);Chất liệu mặt: Kính cường lực 2.5D;Chất liệu khung viền: Hợp kim nhôm;Chất liệu dây: TPU;Chu vi cổ tay phù hợp: 13.5 - 20.5;Chống nước / Kháng nước: Kháng nước 5 ATM (Tắm, bơi vùng nước nông);Ứng dụng quản lý: Mi Fitness;Định vị: GPS, QZSS, Galileo, GLONASS, GNSS, BDS;Kết nối: Bluetooth v5.4;Kích thước mặt: 46mm;Độ rộng dây: 2 cm;Khả năng thay dây: Có;Thời gian sạc: Khoảng 2 giờ;Dung lượng pin: 350 mAh;Cổng sạc: Dây sạc nam châm;Hệ điều hành: HyperOS;Sản xuất tại: Trung Quốc' ELSE specs END,
  description = CASE WHEN description='Xiaomi Smart Band 10 Pro sử dụng màn hình AMOLED để hiển thị thời gian, thông báo và tiến độ vận động. Bạn có thể theo dõi số bước trong ngày và xem lại các buổi tập trên điện thoại đã ghép nối.' THEN 'Xiaomi Smart Band 10 Pro sử dụng màn hình AMOLED để hiển thị thời gian, thông báo và tiến độ vận động. Bạn có thể theo dõi số bước trong ngày và xem lại các buổi tập trên điện thoại đã ghép nối.

Đeo vòng vừa vặn để cảm biến tiếp xúc ổn định với cổ tay khi vận động. Đồng bộ với ứng dụng điện thoại sau buổi tập để xem lại các khoảng hoạt động và so sánh tiến độ giữa các ngày.' ELSE description END
WHERE id=568 AND sku='AK-568';

UPDATE products SET
  image = CASE WHEN image='/catalog/569-1.webp' AND gallery='/catalog/569-2.webp,/catalog/569-3.webp' THEN '/catalog/569-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/569-1.webp' AND gallery='/catalog/569-2.webp,/catalog/569-3.webp' THEN '/catalog/569-2.webp,/catalog/views/569-3.webp,/catalog/views/569-4.webp,/catalog/views/569-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Công nghệ màn hình: AMOLED;Kích thước màn hình: 1.62 inch;Độ phân giải: 286 x 482 pixels;Thời gian sử dụng pin: Khoảng 3 ngày (khi bật Always On Display), Khoảng 8 ngày (ở chế độ cơ bản);Chất liệu mặt: Kính cường lực;Chất liệu khung viền: Hợp kim nhôm;Chất liệu dây: Cao su;Chu vi cổ tay phù hợp: 13 - 21 cm;Chống nước / Kháng nước: Kháng nước 5 ATM (Tắm, đi mưa thoải mái);Ứng dụng quản lý: Huawei Health;Định vị: GNSS;Kết nối: Bluetooth v6.0' THEN 'Công nghệ màn hình: AMOLED;Kích thước màn hình: 1.62 inch;Độ phân giải: 286 x 482 pixels;Thời gian sử dụng pin: Khoảng 3 ngày (khi bật Always On Display), Khoảng 8 ngày (ở chế độ cơ bản);Chất liệu mặt: Kính cường lực;Chất liệu khung viền: Hợp kim nhôm;Chất liệu dây: Cao su;Chu vi cổ tay phù hợp: 13 - 21 cm;Chống nước / Kháng nước: Kháng nước 5 ATM (Tắm, đi mưa thoải mái);Ứng dụng quản lý: Huawei Health;Định vị: GNSS;Kết nối: Bluetooth v6.0;Kích thước mặt: 42.6mm;Độ rộng dây: 2.2 cm;Khả năng thay dây: Có;Thời gian sạc: Khoảng 45 phút;Dung lượng pin: 300 mAh;Cổng sạc: Đế sạc nam châm;Hệ điều hành: Harmony OS;Sản xuất tại: Trung Quốc' ELSE specs END,
  description = CASE WHEN description='Huawei Band 11 Pro sử dụng màn hình AMOLED để hiển thị thời gian, thông báo và tiến độ vận động. Bạn có thể theo dõi số bước trong ngày và xem lại các buổi tập trên điện thoại đã ghép nối.' THEN 'Huawei Band 11 Pro sử dụng màn hình AMOLED để hiển thị thời gian, thông báo và tiến độ vận động. Bạn có thể theo dõi số bước trong ngày và xem lại các buổi tập trên điện thoại đã ghép nối.

Đeo vòng vừa vặn để cảm biến tiếp xúc ổn định với cổ tay khi vận động. Đồng bộ với ứng dụng điện thoại sau buổi tập để xem lại các khoảng hoạt động và so sánh tiến độ giữa các ngày.' ELSE description END
WHERE id=569 AND sku='AK-569';

UPDATE products SET
  image = CASE WHEN image='/catalog/570-1.webp' AND gallery='/catalog/570-2.webp,/catalog/570-3.webp' THEN '/catalog/570-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/570-1.webp' AND gallery='/catalog/570-2.webp,/catalog/570-3.webp' THEN '/catalog/570-3.webp,/catalog/views/570-3.webp,/catalog/views/570-4.webp,/catalog/views/570-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Công nghệ màn hình: AMOLED;Kích thước màn hình: 1.6 inch;Độ phân giải: 256 x 402 pixels;Thời gian sử dụng pin: Khoảng 13 ngày;Chất liệu mặt: Kính thường;Chất liệu khung viền: Nhôm;Chất liệu dây: Silicone;Chống nước / Kháng nước: Kháng nước 5 ATM (Tắm, bơi vùng nước nông);Ứng dụng quản lý: Galaxy Wearable, Samsung Health;Kết nối: Bluetooth v5.3' THEN 'Công nghệ màn hình: AMOLED;Kích thước màn hình: 1.6 inch;Độ phân giải: 256 x 402 pixels;Thời gian sử dụng pin: Khoảng 13 ngày;Chất liệu mặt: Kính thường;Chất liệu khung viền: Nhôm;Chất liệu dây: Silicone;Chống nước / Kháng nước: Kháng nước 5 ATM (Tắm, bơi vùng nước nông);Ứng dụng quản lý: Galaxy Wearable, Samsung Health;Kết nối: Bluetooth v5.3;Kích thước mặt: 40mm;Độ rộng dây: 2.4 cm;Khả năng thay dây: Có;Kích thước, khối lượng: Dài 42.9mm - Ngang 28.8mm - Dày 9.9mm - Nặng 36.8g;Thời gian sạc: Khoảng 1.5 giờ;Dung lượng pin: 208 mAh;Cổng sạc: Đế sạc nam châm;Bộ nhớ trong: 256 MB;Hệ điều hành: FreeRTOS;Kết nối được với hệ điều hành: Android 10.0 trở lên' ELSE specs END,
  description = CASE WHEN description='Samsung Galaxy Fit3 sử dụng màn hình AMOLED để hiển thị thời gian, thông báo và tiến độ vận động. Bạn có thể theo dõi số bước trong ngày và xem lại các buổi tập trên điện thoại đã ghép nối.' THEN 'Samsung Galaxy Fit3 sử dụng màn hình AMOLED để hiển thị thời gian, thông báo và tiến độ vận động. Bạn có thể theo dõi số bước trong ngày và xem lại các buổi tập trên điện thoại đã ghép nối.

Đeo vòng vừa vặn để cảm biến tiếp xúc ổn định với cổ tay khi vận động. Đồng bộ với ứng dụng điện thoại sau buổi tập để xem lại các khoảng hoạt động và so sánh tiến độ giữa các ngày.' ELSE description END
WHERE id=570 AND sku='AK-570';

UPDATE products SET
  image = CASE WHEN image='/catalog/571-1.webp' AND gallery='/catalog/571-2.webp,/catalog/571-3.webp' THEN '/catalog/571-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/571-1.webp' AND gallery='/catalog/571-2.webp,/catalog/571-3.webp' THEN '/catalog/571-2.webp,/catalog/views/571-3.webp,/catalog/views/571-4.webp,/catalog/views/571-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Công nghệ màn hình: AMOLED;Kích thước màn hình: 1.47 inch;Độ phân giải: 194 x 368 pixels;Thời gian sử dụng pin: Khoảng 14 ngày (thời gian sử dụng tối đa), Khoảng 3 ngày (khi bật Always On Display);Chất liệu mặt: Kính cường lực;Chất liệu khung viền: Nhựa;Chất liệu dây: Cao su;Chu vi cổ tay phù hợp: 14 - 21 cm;Chống nước / Kháng nước: Chống nước 5 ATM - ISO 22810:2010 (Tắm, bơi vùng nước nông);Ứng dụng quản lý: Huawei Health;Kết nối: Bluetooth v5.0' THEN 'Công nghệ màn hình: AMOLED;Kích thước màn hình: 1.47 inch;Độ phân giải: 194 x 368 pixels;Thời gian sử dụng pin: Khoảng 14 ngày (thời gian sử dụng tối đa), Khoảng 3 ngày (khi bật Always On Display);Chất liệu mặt: Kính cường lực;Chất liệu khung viền: Nhựa;Chất liệu dây: Cao su;Chu vi cổ tay phù hợp: 14 - 21 cm;Chống nước / Kháng nước: Chống nước 5 ATM - ISO 22810:2010 (Tắm, bơi vùng nước nông);Ứng dụng quản lý: Huawei Health;Kết nối: Bluetooth v5.0;Kích thước mặt: 43.45;Khả năng thay dây: Có;Kích thước, khối lượng: 43.45 - 24.86 - 8.99 - 14;Thời gian sạc: Khoảng 45 phút;Dung lượng pin: 189 mAh;Cổng sạc: Dây sạc nam châm;Tiện ích đặc biệt: Màn hình luôn hiển thị;Hệ điều hành: Harmony OS;Sản xuất tại: Trung Quốc' ELSE specs END,
  description = CASE WHEN description='Huawei Band 9 sử dụng màn hình AMOLED để hiển thị thời gian, thông báo và tiến độ vận động. Bạn có thể theo dõi số bước trong ngày và xem lại các buổi tập trên điện thoại đã ghép nối.' THEN 'Huawei Band 9 sử dụng màn hình AMOLED để hiển thị thời gian, thông báo và tiến độ vận động. Bạn có thể theo dõi số bước trong ngày và xem lại các buổi tập trên điện thoại đã ghép nối.

Đeo vòng vừa vặn để cảm biến tiếp xúc ổn định với cổ tay khi vận động. Đồng bộ với ứng dụng điện thoại sau buổi tập để xem lại các khoảng hoạt động và so sánh tiến độ giữa các ngày.' ELSE description END
WHERE id=571 AND sku='AK-571';

UPDATE products SET
  image = CASE WHEN image='/catalog/572-1.webp' AND gallery='/catalog/572-2.webp,/catalog/572-3.webp' THEN '/catalog/572-1.webp' ELSE image END,
  gallery = CASE WHEN image='/catalog/572-1.webp' AND gallery='/catalog/572-2.webp,/catalog/572-3.webp' THEN '/catalog/572-2.webp,/catalog/572-3.webp,/catalog/views/572-4.webp,/catalog/views/572-5.webp' ELSE gallery END,
  specs = CASE WHEN specs='Màn hình: AMOLED 1,72 inch;Độ phân giải: 212 × 520;Độ sáng HBM: 1500 nit;Pin: 233 mAh;Khối lượng thân: 15,95 g;Kích thước: 46,57 × 22,54 × 10,95 mm;Cảm biến: Gia tốc, con quay hồi chuyển, la bàn' THEN 'Màn hình: AMOLED 1,72 inch;Độ phân giải: 212 × 520;Độ sáng HBM: 1500 nit;Pin: 233 mAh;Khối lượng thân: 15,95 g;Kích thước: 46,57 × 22,54 × 10,95 mm;Cảm biến: Gia tốc, con quay hồi chuyển, la bàn;Kháng nước: 5 ATM;Ứng dụng: Mi Fitness;Sạc: Từ tính;Kết nối: Bluetooth 5.4' ELSE specs END,
  description = CASE WHEN description='Xiaomi Smart Band 10 sử dụng màn hình AMOLED 1,72 inch để hiển thị thời gian, thông báo và tiến độ vận động. Bạn có thể theo dõi số bước trong ngày và xem lại các buổi tập trên điện thoại đã ghép nối.' THEN 'Xiaomi Smart Band 10 sử dụng màn hình AMOLED 1,72 inch để hiển thị thời gian, thông báo và tiến độ vận động. Bạn có thể theo dõi số bước trong ngày và xem lại các buổi tập trên điện thoại đã ghép nối.

Đeo vòng vừa vặn để cảm biến tiếp xúc ổn định với cổ tay khi vận động. Đồng bộ với ứng dụng điện thoại sau buổi tập để xem lại các khoảng hoạt động và so sánh tiến độ giữa các ngày.' ELSE description END
WHERE id=572 AND sku='AK-572';
