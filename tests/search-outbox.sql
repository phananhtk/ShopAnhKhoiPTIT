-- Exercise the trigger without publishing test data.
BEGIN;
DO $$
DECLARE
  first_rev bigint;
  second_rev bigint;
BEGIN
  UPDATE products SET name='Outbox test' WHERE id=317;
  SELECT revision INTO STRICT first_rev FROM search_outbox WHERE product_id=317;
  UPDATE products SET active=false WHERE id=317;
  SELECT revision INTO STRICT second_rev FROM search_outbox WHERE product_id=317;
  IF first_rev >= second_rev THEN RAISE EXCEPTION 'revision did not advance'; END IF;
  DELETE FROM search_outbox WHERE product_id=317 AND revision=first_rev;
  IF FOUND THEN RAISE EXCEPTION 'stale acknowledgement succeeded'; END IF;
END $$;
ROLLBACK;
