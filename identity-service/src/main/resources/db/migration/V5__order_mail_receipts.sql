CREATE TABLE order_mail_receipts (
  order_id bigint NOT NULL,
  stage text NOT NULL,
  sent_at timestamptz NOT NULL DEFAULT now(),
  PRIMARY KEY(order_id, stage)
);
