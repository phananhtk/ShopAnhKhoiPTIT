CREATE TABLE accounts(
 id bigserial PRIMARY KEY, email text UNIQUE NOT NULL, name text NOT NULL,
 password text NOT NULL, role text NOT NULL CHECK(role IN ('ADMIN','CUSTOMER'))
);
