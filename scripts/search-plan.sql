\set ON_ERROR_STOP on
BEGIN;
CREATE TEMP TABLE demo_products AS
WITH src AS (
 SELECT row_number() OVER (ORDER BY id) n, name FROM products WHERE active
)
SELECT i AS id, src.name, 'DEMO-'||i AS sku, true AS active
FROM generate_series(1,100000) i
JOIN src ON src.n = 1+(i-1)%(SELECT count(*) FROM src);
ANALYZE demo_products;
EXPLAIN (ANALYZE, BUFFERS)
SELECT id FROM demo_products WHERE active
  AND search_fold(name || ' ' || sku) LIKE '%5600x%' ESCAPE '!';
CREATE INDEX demo_products_gin ON demo_products USING gin
  (search_fold(name || ' ' || sku) gin_trgm_ops) WHERE active;
ANALYZE demo_products;
EXPLAIN (ANALYZE, BUFFERS)
SELECT id FROM demo_products WHERE active
  AND search_fold(name || ' ' || sku) LIKE '%5600x%' ESCAPE '!';
ROLLBACK;
