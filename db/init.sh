#!/bin/bash
set -eu
psql -v ON_ERROR_STOP=1 -U postgres <<'SQL'
REVOKE CONNECT ON DATABASE postgres FROM PUBLIC;
REVOKE CONNECT ON DATABASE template1 FROM PUBLIC;
\getenv pwd IDENTITY_PASSWORD
CREATE ROLE identity_app LOGIN PASSWORD :'pwd';
CREATE DATABASE identity_db OWNER identity_app;
REVOKE ALL ON DATABASE identity_db FROM PUBLIC;
GRANT CONNECT ON DATABASE identity_db TO identity_app;
\getenv pwd CATALOG_PASSWORD
CREATE ROLE catalog_app LOGIN PASSWORD :'pwd';
CREATE DATABASE catalog_db OWNER catalog_app;
REVOKE ALL ON DATABASE catalog_db FROM PUBLIC;
GRANT CONNECT ON DATABASE catalog_db TO catalog_app;
\getenv pwd ORDER_PASSWORD
CREATE ROLE order_app LOGIN PASSWORD :'pwd';
CREATE DATABASE order_db OWNER order_app;
REVOKE ALL ON DATABASE order_db FROM PUBLIC;
GRANT CONNECT ON DATABASE order_db TO order_app;
\getenv pwd CONFIG_PASSWORD
CREATE ROLE config_app LOGIN PASSWORD :'pwd';
CREATE DATABASE config_db;
REVOKE ALL ON DATABASE config_db FROM PUBLIC;
GRANT CONNECT ON DATABASE config_db TO config_app;
\connect config_db
REVOKE CREATE ON SCHEMA public FROM PUBLIC;
CREATE TABLE services_config(
 application text, profile text, label text, property_key text, property_value text NOT NULL,
 PRIMARY KEY(application,profile,label,property_key));
INSERT INTO services_config VALUES
 ('catalog-service','local','main','catalog.pagination.default-page-size','12'),
 ('order-service','local','main','order.checkout.max-items-per-order','20');
GRANT SELECT ON services_config TO config_app;
SQL
