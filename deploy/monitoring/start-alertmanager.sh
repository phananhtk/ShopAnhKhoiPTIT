#!/bin/sh
set -eu
umask 077
valid_email() {
  case "$1" in
    *[!a-zA-Z0-9_+@.-]* | "" ) return 1 ;;
  esac
  printf '%s\n' "$1" | grep -Eq '^[A-Za-z0-9_+.-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$'
}
case "$SMTP_HOST" in
  smtp.gmail.com)
    valid_email "$SMTP_USERNAME" && [ -n "$SMTP_PASSWORD" ] || exit 2
    printf '%s' "$SMTP_PASSWORD" > /tmp/smtp.secret
    sender="$SMTP_USERNAME"
    recipient="$ALERT_TO"
    [ -n "$recipient" ] || recipient="$sender"
    tls=true
    port=587
    ;;
  mailpit)
    sender=alerts@anhkhoi.test
    recipient=operations@anhkhoi.test
    tls=false
    port=1025
    ;;
  *) echo "Unsupported alert SMTP host" >&2; exit 2 ;;
esac
valid_email "$recipient" || exit 2
cat >/tmp/alerts.yml <<CFG
global:
  resolve_timeout: 5m
  smtp_smarthost: '$SMTP_HOST:$port'
  smtp_from: 'Anh Khoi Monitor <$sender>'
  smtp_require_tls: $tls
CFG
if [ "$tls" = true ]; then
  cat >>/tmp/alerts.yml <<CFG
  smtp_auth_username: '$sender'
  smtp_auth_password_file: /tmp/smtp.secret
CFG
fi
cat >>/tmp/alerts.yml <<CFG
templates: ['/etc/alertmanager/alerts.tmpl']
route:
  receiver: shop-ops
  group_by: [alertname, job]
  group_wait: 30s
  group_interval: 5m
  repeat_interval: 4h
receivers:
  - name: shop-ops
    email_configs:
      - to: '$recipient'
        send_resolved: true
        headers:
          Subject: '{{ template "ak.subject" . }}'
        html: '{{ template "ak.body" . }}'
CFG
unset SMTP_PASSWORD
/bin/amtool check-config /tmp/alerts.yml
exec /bin/alertmanager --config.file=/tmp/alerts.yml --storage.path=/alertmanager --cluster.listen-address= --data.retention=120h
