CREATE TABLE order_invoices (
  order_id bigint PRIMARY KEY REFERENCES orders(id),
  pdf bytea NOT NULL,
  generated_at timestamptz NOT NULL DEFAULT now()
);
