# Tìm kiếm và đồng bộ danh mục Anh Khôi

[Trang tìm kiếm](http://localhost:5173/shop?q=xiaomii) và gợi ý trên thanh điều hướng đều gọi [GET /api/products](http://localhost:8090/api/products?q=xiaomii). Trường `engine` cho biết nơi xử lý từ khóa. Có thể chạy bản mới trên volume cũ bằng lệnh sau.

```sh
docker compose up -d --build catalog-service search-service opensearch
```

Flyway V9 tạo hai extension pg_trgm, unaccent và dựng GIN. Với kho lớn, cần lên lịch cho việc tạo chỉ mục và nạp dữ liệu lần đầu vì migration có thể chặn ghi. Trên Linux hãy kiểm tra vm.max_map_count đạt ít nhất 262144 theo [hướng dẫn Docker của OpenSearch](https://docs.opensearch.org/latest/install-and-configure/install-opensearch/docker/).

## Đường đi của một truy vấn

1. Catalog chuẩn hóa chữ thường và bỏ dấu bằng PostgreSQL. Các từ được kết hợp bằng AND, thứ tự tùy ý. Tìm trên tên và SKU. Giới hạn 160 ký tự và 20 từ khác nhau.
2. Khi mọi từ dài từ ba ký tự và đã đồng bộ, Search Service tìm chuỗi con bằng các cụm ba ký tự liên tiếp trên OpenSearch. Nếu không có kết quả, dịch vụ cho phép sai một ký tự với từ gồm ít nhất năm chữ cái a–z, giữ nguyên chữ đầu. Mã chứa số vẫn cần khớp. Sửa lỗi gõ áp dụng trước bộ lọc và chỉ có khi dùng OpenSearch.
3. Catalog lấy tối đa 2.000 ID để lọc theo danh mục, thương hiệu, thông số, giá hiện hành và tình trạng đang bán. PostgreSQL thực hiện sắp xếp, đếm và phân trang như trước. Không sao chép giá, tồn kho hay đánh giá vào OpenSearch.
4. Khi kết quả vượt ngưỡng, Catalog chạy lại toàn bộ truy vấn chính xác trên PostgreSQL để không cắt mất trang. Từ ngắn, outbox còn dữ liệu, sai UUID, timeout hoặc lỗi dịch vụ cũng dùng PostgreSQL. Nếu không nhập từ khóa, Catalog truy vấn danh mục trực tiếp. [pg_trgm](https://www.postgresql.org/docs/17/pgtrgm.html) hỗ trợ LIKE qua chỉ mục GIN, nhưng bộ lập kế hoạch có thể chọn quét bảng với từ ngắn hoặc ít chọn lọc.

## Khi quản trị viên đổi tên sản phẩm

```mermaid
sequenceDiagram
  participant C as Catalog
  participant D as PostgreSQL
  participant W as Worker trong Catalog
  participant S as Search Service
  participant O as OpenSearch
  C->>D: Cập nhật sản phẩm
  D->>D: Trigger ghi outbox trong cùng giao dịch
  D-->>C: Commit cả hai thay đổi
  W->>D: Đọc tối đa 200 phiên bản đến hạn
  W->>S: POST /publish
  S->>O: Bulk, external_gte và refresh
  alt Ghi thành công hoặc đã có phiên bản mới hơn
    S-->>W: Xác nhận
    W->>D: Xóa theo ID và đúng phiên bản
  else Lỗi hoặc mất phản hồi
    W->>D: Tăng attempts, hẹn gửi lại
  end
```

Rollback hủy cả thay đổi sản phẩm lẫn outbox. Mỗi sản phẩm có một dòng chờ, lần sửa tiếp theo thay phiên bản cũ. Worker đọc mỗi giây, không giữ khóa cơ sở dữ liệu khi gọi HTTP. Cách giao nhận ít nhất một lần cho phép gửi lặp. Search kiểm tra từng mục trong [Bulk API](https://docs.opensearch.org/latest/api-reference/document-apis/bulk/). Nếu có lỗi chưa xử lý, cả lô được thử lại sau 5, 10, 20, 40 rồi tối đa 80 giây mỗi lần. Sản phẩm ẩn hoặc đã xóa giữ tài liệu rỗng với active=false và phiên bản để ngăn bản tin cũ khôi phục sản phẩm.

Worker kiểm tra UUID khoảng 15 giây một lần khi hệ thống ổn định. Khi mất chỉ mục, worker yêu cầu tạo lại và xếp hàng toàn bộ sản phẩm. Có thể chủ động nạp lại dữ liệu hiện có bằng câu SQL dưới đây. Nếu thay quy tắc unaccent, cần dựng lại cả GIN bằng REINDEX INDEX products_search_gin.

```sql
SELECT enqueue_search(id) FROM products;
```

## Demo và kiểm tra

Chạy từ thư mục gốc với dữ liệu mẫu. Lệnh dừng OpenSearch chỉ dành cho môi trường demo. Chờ outbox trống sau khi khởi động lại rồi chạy bộ kiểm thử OpenSearch lần nữa.

```sh
python3 tests/search.py
docker compose exec -T postgres psql -v ON_ERROR_STOP=1 -U catalog_app -d catalog_db < tests/search-outbox.sql
docker compose stop opensearch
python3 tests/search.py postgresql
docker compose exec -T postgres psql -U catalog_app -d catalog_db -c "SELECT enqueue_search(317)"
# Chờ vài giây để xem lần gửi lỗi
docker compose exec -T postgres psql -U catalog_app -d catalog_db -c "SELECT count(*), min(queued_at), max(attempts), max(last_error) FROM search_outbox"
docker compose start opensearch
docker compose logs --tail=15 catalog-service search-service
docker compose exec -T opensearch curl -s 'localhost:9200/anh-khoi-v1/_count?q=active:true'
python3 tests/search.py
```

Trong lần thử trên máy đồ án, hai lần đồng bộ thất bại khi cụm dừng và đang khởi động. Sau đó tài liệu 317 lên phiên bản mới, hàng chờ trống và chỉ mục có 232 sản phẩm đang bán. 46 tài liệu còn lại đánh dấu ngừng bán.

## Đo và giải thích khi bảo vệ

```sh
docker compose exec -T postgres psql -U catalog_app -d catalog_db < scripts/search-plan.sql
```

Bảng tạm lặp tên mẫu với SKU riêng trên 100.000 dòng. Một lần chạy từ khóa 5600x trả 863 dòng ở cả hai lượt. Trước GIN, Seq Scan mất 316,492 ms. Sau GIN, Bitmap Index Scan kết hợp Bitmap Heap Scan mất 2,372 ms. Script rollback khi kết thúc. Xem thêm [phép đo ILIKE cũ trên tên](admin-search.md). Chưa đo p95 API đồng thời hay so sánh độ trễ OpenSearch với PostgreSQL dưới tải.

**Vì sao vẫn dùng PostgreSQL?** Với 232 mẫu, GIN có thể đủ cho nhu cầu tìm chuỗi con. OpenSearch cho phép thử sửa lỗi gõ và tách tải tìm từ khóa. Mỗi lần tìm qua dịch vụ có thêm chi phí mạng. Khi ghi liên tục hoặc một lô bị lỗi kéo dài, cơ chế dự phòng toàn danh mục có thể khiến phần lớn truy vấn về PostgreSQL. Cần theo dõi tuổi dòng chờ lâu nhất, số lần thử và tỷ lệ dự phòng trước khi tăng quy mô.

**Có thể triển khai công khai cụm này không?** Cấu hình demo chạy một nút, không replica, tắt plugin bảo mật OpenSearch. Hai mạng Docker nội bộ search-api và search-data tách Catalog khỏi cổng dữ liệu. Không có cổng tìm kiếm xuất ra máy chủ hay tuyến trực tiếp qua Gateway. Trước khi dùng thật cần bật xác thực, phân quyền, TLS giữa dịch vụ và triển khai dự phòng.
