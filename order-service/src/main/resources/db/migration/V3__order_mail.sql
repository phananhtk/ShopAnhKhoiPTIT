CREATE TABLE order_mail (
  id bigserial PRIMARY KEY,
  order_id bigint NOT NULL REFERENCES orders(id),
  stage text NOT NULL CHECK(stage IN ('PLACED','CONFIRMED','COMPLETED')),
  attempts int NOT NULL DEFAULT 0,
  available_at timestamptz NOT NULL DEFAULT now(),
  result text CHECK(result IN ('SENT','SKIPPED','FAILED')),
  finished_at timestamptz,
  UNIQUE(order_id,stage)
);
CREATE INDEX pending_mail ON order_mail(available_at,id) WHERE result IS NULL;
