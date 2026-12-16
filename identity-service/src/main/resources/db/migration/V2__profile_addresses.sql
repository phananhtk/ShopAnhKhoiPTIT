ALTER TABLE accounts ADD COLUMN phone varchar(13) NOT NULL DEFAULT '',
                     ADD COLUMN password_version bigint NOT NULL DEFAULT 0;

CREATE TABLE shipping_addresses (
  id bigserial PRIMARY KEY,
  account_id bigint NOT NULL REFERENCES accounts(id) ON DELETE CASCADE,
  recipient varchar(100) NOT NULL,
  phone varchar(13) NOT NULL,
  address varchar(176) NOT NULL,
  ward varchar(60) NOT NULL DEFAULT '',
  city varchar(60) NOT NULL DEFAULT '',
  is_default boolean NOT NULL DEFAULT false
);
CREATE INDEX shipping_owner ON shipping_addresses(account_id, id);
CREATE UNIQUE INDEX shipping_default ON shipping_addresses(account_id) WHERE is_default;
