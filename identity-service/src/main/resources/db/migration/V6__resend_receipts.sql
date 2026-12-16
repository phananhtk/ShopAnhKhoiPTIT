ALTER TABLE order_mail_receipts DROP CONSTRAINT order_mail_receipts_pkey,
  ADD COLUMN delivery_key text NOT NULL DEFAULT 'auto',
  ADD PRIMARY KEY (order_id,stage,delivery_key);
