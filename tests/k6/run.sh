#!/bin/sh
set -eu
cd "$(dirname "$0")/../.."
profile=${1:-smoke}
engine=${2:-opensearch}
case "$profile" in load|search|smoke) ;; *) exit 2 ;; esac
case "$engine" in opensearch|postgresql) ;; *) exit 2 ;; esac
docker run --rm -i --network mach-shop_public-edge --memory=128m --cpus=1 \
  -e PROFILE="$profile" -e ENGINE="$engine" grafana/k6:1.4.2 run -q - <tests/k6/store.js
