-- No SMTP payload or personal information travels through the broker.
CREATE TABLE event_outbox (
  id bigserial PRIMARY KEY,
  kind text NOT NULL CHECK (kind IN ('order','stock')),
  entity_id bigint NOT NULL,
  stage text,
  before_qty int,
  after_qty int,
  occurred_at timestamptz NOT NULL DEFAULT now(),
  dispatch_at timestamptz NOT NULL DEFAULT now(),
  attempts int NOT NULL DEFAULT 0
);
CREATE INDEX event_due ON event_outbox(dispatch_at,id);
CREATE TABLE order_history (
  event_id bigint PRIMARY KEY, order_id bigint NOT NULL REFERENCES orders,
  stage text NOT NULL, occurred_at timestamptz NOT NULL,
  UNIQUE(order_id,stage)
);
CREATE TABLE stock_movements (
  event_id bigint PRIMARY KEY, product_id bigint NOT NULL,
  before_qty integer NOT NULL, after_qty integer NOT NULL, occurred_at timestamptz NOT NULL
);
CREATE INDEX stock_latest ON stock_movements(product_id,event_id DESC);
ALTER TABLE order_mail ADD COLUMN dispatch_at timestamptz NOT NULL DEFAULT now();
CREATE INDEX mail_dispatch ON order_mail(dispatch_at,id) WHERE result IS NULL;
CREATE INDEX mail_fifo ON order_mail(order_id,id) WHERE result IS NULL;

CREATE FUNCTION record_order_event() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF TG_OP='INSERT' OR OLD.status IS DISTINCT FROM NEW.status THEN
    INSERT INTO event_outbox(kind,entity_id,stage) VALUES ('order',NEW.id,NEW.status);
  END IF;
  RETURN NULL;
END $$;
CREATE TRIGGER order_event AFTER INSERT OR UPDATE OF status ON orders
  FOR EACH ROW EXECUTE FUNCTION record_order_event();

CREATE FUNCTION record_stock_event() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF TG_OP='INSERT' OR OLD.quantity IS DISTINCT FROM NEW.quantity THEN
    INSERT INTO event_outbox(kind,entity_id,before_qty,after_qty)
    VALUES ('stock',NEW.product_id,coalesce(OLD.quantity,0),NEW.quantity);
  END IF;
  RETURN NULL;
END $$;
CREATE TRIGGER stock_event AFTER INSERT OR UPDATE OF quantity ON stock
  FOR EACH ROW EXECUTE FUNCTION record_stock_event();

-- Recover historical stages without sending notifications again.
INSERT INTO order_history(event_id,order_id,stage,occurred_at)
SELECT -id,order_id,stage,requested_at FROM order_mail WHERE resend_key IS NULL;
