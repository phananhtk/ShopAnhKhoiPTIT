CREATE TABLE staff_mfa (
  account_id bigint PRIMARY KEY REFERENCES accounts(id) ON DELETE CASCADE,
  secret bytea,
  active boolean NOT NULL DEFAULT false,
  last_step bigint NOT NULL DEFAULT -1,
  activation_hash text,
  activation_until timestamptz,
  challenge_hash text UNIQUE,
  challenge_until timestamptz,
  version bigint,
  failures integer NOT NULL DEFAULT 0,
  locked_until timestamptz,
  CHECK (NOT active OR secret IS NOT NULL)
);
CREATE TABLE staff_sessions (
  id uuid PRIMARY KEY,
  account_id bigint NOT NULL REFERENCES accounts(id) ON DELETE CASCADE,
  expires_at timestamptz NOT NULL
);
CREATE INDEX staff_expiry ON staff_sessions(expires_at);
CREATE TABLE staff_audit (
  id bigserial PRIMARY KEY,
  created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
  actor_id bigint,
  actor text NOT NULL,
  action text NOT NULL,
  target text NOT NULL,
  status integer CHECK (status BETWEEN 100 AND 599)
);
CREATE INDEX audit_by_actor ON staff_audit(actor_id,id DESC);
CREATE INDEX audit_by_action ON staff_audit(action,id DESC);
-- Only allow completion of pending events. No edits to completed rows via DML.
CREATE FUNCTION protect_staff_audit() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF TG_OP='UPDATE' AND OLD.status IS NULL AND NEW.status IS NOT NULL AND
     (to_jsonb(OLD)-'status')=(to_jsonb(NEW)-'status') THEN RETURN NEW; END IF;
  RAISE EXCEPTION 'Read-only audit event';
END $$;
CREATE TRIGGER protect_staff_audit BEFORE UPDATE OR DELETE ON staff_audit
FOR EACH ROW EXECUTE FUNCTION protect_staff_audit();
