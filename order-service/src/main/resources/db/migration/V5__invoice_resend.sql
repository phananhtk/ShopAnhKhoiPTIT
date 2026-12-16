ALTER TABLE order_mail DROP CONSTRAINT order_mail_order_id_stage_key,
  ADD COLUMN resend_key uuid,
  ADD COLUMN requested_by bigint,
  ADD COLUMN requested_at timestamptz NOT NULL DEFAULT now(),
  ADD COLUMN recipient_hash text,
  ADD CONSTRAINT resend_confirmation_only CHECK (
    resend_key IS NULL OR (stage='CONFIRMED' AND requested_by IS NOT NULL AND recipient_hash IS NOT NULL)
  );
CREATE UNIQUE INDEX one_automatic_mail ON order_mail(order_id,stage) WHERE resend_key IS NULL;
CREATE UNIQUE INDEX unique_resend ON order_mail(order_id,resend_key) WHERE resend_key IS NOT NULL;
CREATE INDEX resend_lookup ON order_mail(order_id,id DESC) WHERE resend_key IS NOT NULL;
