-- Transaction-local setting, also visible to the stock and order triggers.
ALTER TABLE event_outbox ADD COLUMN traceparent varchar(55);
ALTER TABLE order_mail ADD COLUMN traceparent varchar(55);
ALTER TABLE event_outbox ALTER COLUMN traceparent SET DEFAULT nullif(current_setting('anhkhoi.traceparent',true),'');
ALTER TABLE order_mail ALTER COLUMN traceparent SET DEFAULT nullif(current_setting('anhkhoi.traceparent',true),'');
