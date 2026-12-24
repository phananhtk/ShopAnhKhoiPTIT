#!/bin/sh
# Đổi cấu hình cho mọi instance Catalog và Order qua Spring Cloud Bus, không khởi động lại.
set -eu
exec python3 "$(dirname "$0")/../scripts/config_bus.py" demo
