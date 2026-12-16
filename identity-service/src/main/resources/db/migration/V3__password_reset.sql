CREATE TABLE password_reset (
  account_id bigint PRIMARY KEY REFERENCES accounts(id) ON DELETE CASCADE,
  sent_at timestamptz NOT NULL DEFAULT now(),
  window_start timestamptz NOT NULL DEFAULT now(),
  sends smallint NOT NULL DEFAULT 1,
  attempts smallint NOT NULL DEFAULT 0,
  otp_hash bytea,
  ticket_hash bytea,
  expires_at timestamptz NOT NULL,
  CHECK (otp_hash IS NULL OR ticket_hash IS NULL)
);

-- Invalidate outstanding codes and tickets on any credential change.
CREATE FUNCTION clear_recovery() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  DELETE FROM password_reset WHERE account_id=NEW.id;
  RETURN NEW;
END;
$$;
CREATE TRIGGER credentials_changed AFTER UPDATE OF email,password ON accounts
  FOR EACH ROW WHEN (OLD.email IS DISTINCT FROM NEW.email OR OLD.password IS DISTINCT FROM NEW.password)
  EXECUTE FUNCTION clear_recovery();
