#!/bin/sh
set -eu
change(){
 docker compose exec -T postgres psql -U postgres -d config_db -v ON_ERROR_STOP=1 -c "UPDATE services_config SET property_value='$1' WHERE application='catalog-service' AND profile='local' AND label='main' AND property_key='catalog.pagination.default-page-size'"
 docker compose restart catalog-service
}
check(){
 for i in $(seq 1 40); do
  if curl -fs http://127.0.0.1:8090/api/products | python3 -c "import json,sys; d=json.load(sys.stdin); assert d['size']==len(d['items'])==$1" 2>/dev/null;then echo "PASS $1";return;fi
  sleep 2
 done
 return 1
}
check 12
trap 'change 12' EXIT
change 8
check 8
trap - EXIT
change 12
check 12
