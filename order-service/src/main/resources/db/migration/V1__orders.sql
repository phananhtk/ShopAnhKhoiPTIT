CREATE TABLE stock(product_id bigint PRIMARY KEY CHECK(product_id>0), quantity integer NOT NULL CHECK(quantity>=0));
INSERT INTO stock SELECT i, 10+i FROM generate_series(1,16) i;
CREATE TABLE orders(
 id bigserial PRIMARY KEY, customer_id bigint NOT NULL, request_key varchar(128) NOT NULL,
 payload text NOT NULL, recipient text NOT NULL, phone text NOT NULL, address text NOT NULL,
 total bigint NOT NULL DEFAULT 0, created_at timestamptz DEFAULT now(),
 status text NOT NULL DEFAULT 'PLACED' CHECK(status IN ('PLACED','CONFIRMED','COMPLETED')),
 UNIQUE(customer_id,request_key)
);
CREATE TABLE lines(
 order_id bigint REFERENCES orders, product_id bigint, sku text NOT NULL, name text NOT NULL,
 price bigint NOT NULL CHECK(price>0), quantity integer NOT NULL CHECK(quantity>0),
 PRIMARY KEY(order_id,product_id)
);
