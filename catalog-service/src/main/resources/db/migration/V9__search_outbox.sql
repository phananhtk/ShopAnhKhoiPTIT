CREATE EXTENSION IF NOT EXISTS pg_trgm;
CREATE EXTENSION IF NOT EXISTS unaccent;

-- Reindex and republish if the unaccent dictionary changes.
CREATE FUNCTION search_fold(text) RETURNS text
LANGUAGE sql IMMUTABLE STRICT PARALLEL SAFE AS $$
  SELECT lower(public.unaccent('public.unaccent'::regdictionary, $1))
$$;
CREATE INDEX products_search_gin ON products
  USING gin (search_fold(name || ' ' || sku) gin_trgm_ops) WHERE active;

CREATE SEQUENCE search_revision;
-- One pending snapshot per ID, including physically deleted products.
CREATE TABLE search_outbox (
  product_id bigint PRIMARY KEY,
  revision bigint NOT NULL DEFAULT nextval('search_revision'),
  queued_at timestamptz NOT NULL DEFAULT now(),
  retry_at timestamptz NOT NULL DEFAULT now(),
  attempts integer NOT NULL DEFAULT 0,
  last_error text
);
CREATE INDEX search_due ON search_outbox(retry_at, product_id);
CREATE TABLE search_state (
  singleton boolean PRIMARY KEY DEFAULT true CHECK (singleton),
  index_uuid text NOT NULL
);
INSERT INTO search_state(index_uuid) VALUES ('');

CREATE FUNCTION enqueue_search(pid bigint) RETURNS void LANGUAGE sql AS $$
  INSERT INTO search_outbox(product_id) VALUES (pid)
  ON CONFLICT (product_id) DO UPDATE SET
    revision=nextval('search_revision'), queued_at=now(), retry_at=now(),
    attempts=0, last_error=null
$$;

CREATE FUNCTION product_search_change() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF TG_OP = 'DELETE' THEN
    PERFORM enqueue_search(OLD.id);
  ELSE
    IF TG_OP = 'UPDATE' AND OLD.id <> NEW.id THEN
      PERFORM enqueue_search(OLD.id);
    END IF;
    PERFORM enqueue_search(NEW.id);
  END IF;
  RETURN NULL;
END $$;
CREATE TRIGGER product_search AFTER INSERT OR DELETE OR UPDATE OF id,name,sku,active
  ON products FOR EACH ROW EXECUTE FUNCTION product_search_change();
SELECT enqueue_search(id) FROM products;
