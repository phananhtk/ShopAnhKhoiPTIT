CREATE TABLE signup_otp (
  email_key bytea PRIMARY KEY,
  otp_hash bytea NOT NULL,
  sent_at timestamptz NOT NULL DEFAULT now(),
  window_start timestamptz NOT NULL DEFAULT now(),
  sends smallint NOT NULL DEFAULT 1,
  attempts smallint NOT NULL DEFAULT 0,
  expires_at timestamptz NOT NULL
);
CREATE INDEX signup_otp_cleanup ON signup_otp(sent_at);
