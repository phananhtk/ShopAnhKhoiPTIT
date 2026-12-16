FROM prom/prometheus:v3.5.0 AS prometheus
COPY prometheus.yml alerts.yml /etc/prometheus/

FROM otel/opentelemetry-collector-contrib:0.142.0 AS collector
COPY collector.yml /etc/otelcol-contrib/config.yaml

FROM grafana/tempo:2.9.0 AS tempo
COPY tempo.yml /etc/tempo.yml
COPY --chown=10001:10001 tempo.yml /var/tempo/data/.seed

FROM grafana/grafana:12.3.2 AS grafana
COPY datasources.yml /etc/grafana/provisioning/datasources/anhkhoi.yaml
COPY dashboards.yml /etc/grafana/provisioning/dashboards/anhkhoi.yaml
COPY shop.json /etc/grafana/boards/shop.json

FROM grafana/loki:3.6.3 AS loki
COPY loki.yml /etc/loki/anhkhoi.yml
COPY --chown=10001:10001 loki.yml /loki/store/.seed

FROM grafana/alloy:v1.12.2 AS alloy
COPY config.alloy /etc/alloy/config.alloy

FROM prom/alertmanager:v0.29.0 AS alertmanager
COPY alerts.tmpl /etc/alertmanager/alerts.tmpl
COPY --chmod=755 start-alertmanager.sh /start-alertmanager.sh
ENTRYPOINT ["/start-alertmanager.sh"]
