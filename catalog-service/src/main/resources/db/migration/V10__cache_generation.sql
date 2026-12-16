-- A key namespace changes atomically with the data, even during a Redis outage.
CREATE TABLE catalog_generation (
  singleton boolean PRIMARY KEY DEFAULT true CHECK (singleton),
  version uuid NOT NULL DEFAULT gen_random_uuid()
);
INSERT INTO catalog_generation DEFAULT VALUES;
CREATE INDEX offer_expiry ON offers(ends_at);

CREATE FUNCTION rotate_catalog_generation() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  UPDATE catalog_generation SET version=gen_random_uuid();
  RETURN NULL;
END $$;

DO $$
DECLARE t text;
BEGIN
  FOREACH t IN ARRAY ARRAY['products','categories','brands','offers','ratings'] LOOP
    EXECUTE format('CREATE TRIGGER invalidate_catalog AFTER INSERT OR DELETE OR UPDATE OR TRUNCATE
      ON %I FOR EACH STATEMENT EXECUTE FUNCTION rotate_catalog_generation()',t);
  END LOOP;
END $$;
