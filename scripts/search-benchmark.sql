-- Run in a separate psql session on catalog_db. All test data is temporary.
\set ON_ERROR_STOP on
BEGIN;
CREATE EXTENSION IF NOT EXISTS pg_trgm;
CREATE TEMP TABLE sample AS
WITH src AS (
 SELECT row_number() OVER (ORDER BY id) AS n, name FROM products WHERE active
)
SELECT i AS id, src.name || ' ' || i AS name
FROM generate_series(1,100000) i
JOIN src ON src.n = 1+(i-1)%(SELECT count(*) FROM src);
ANALYZE sample;
CREATE TEMP TABLE timings (phase text, query text, hits int, elapsed_ms numeric);
CREATE FUNCTION pg_temp.measure(label text) RETURNS void LANGUAGE plpgsql AS $$
DECLARE
 q text;
 started timestamptz;
 hits int;
BEGIN
 FOREACH q IN ARRAY ARRAY['5600X','Xiaomi','Pro','iP'] LOOP
  FOR run IN 0..30 LOOP
   started := clock_timestamp();
   EXECUTE 'SELECT count(*) FROM sample WHERE name ILIKE $1' INTO hits USING '%'||q||'%';
   IF run > 0 THEN
    INSERT INTO timings VALUES(label,q,hits,extract(epoch FROM clock_timestamp()-started)*1000);
   END IF;
  END LOOP;
 END LOOP;
END $$;
SELECT pg_temp.measure('1. ILIKE');
CREATE INDEX search_sample ON sample USING gin(name gin_trgm_ops);
SELECT pg_size_pretty(pg_relation_size('search_sample')) AS index_size;
SELECT pg_temp.measure('2. GIN');
SELECT phase,query,hits,round(percentile_cont(.5) WITHIN GROUP (ORDER BY elapsed_ms)::numeric,2) AS p50_ms,
 round(percentile_cont(.95) WITHIN GROUP (ORDER BY elapsed_ms)::numeric,2) AS p95_ms
FROM timings GROUP BY phase,query,hits ORDER BY query,phase;
ROLLBACK;
