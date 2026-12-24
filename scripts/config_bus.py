#!/usr/bin/env python3
"""Đổi cấu hình khi hệ thống đang chạy, qua Config Server và Spring Cloud Bus.

  python3 scripts/config_bus.py show              Giá trị trong config_db và trên từng instance
  python3 scripts/config_bus.py set page-size 8   Chỉ sửa config_db, instance chưa đổi
  python3 scripts/config_bus.py refresh           Phát sự kiện làm mới tới mọi instance
  python3 scripts/config_bus.py demo              Đổi, kiểm tra mọi instance rồi khôi phục
"""
import json, os, re, subprocess, sys, time, uuid
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
# Tên ngắn: dịch vụ, khóa trong services_config, giá trị nhỏ nhất, lớn nhất, giá trị thử khi demo
KEYS = {
    "page-size": ("catalog-service", "catalog.pagination.default-page-size", 1, 100, (8, 12)),
    "max-items": ("order-service", "order.checkout.max-items-per-order", 1, 1000, (5, 20)),
}


def run(*args, env=None):
    try:
        done = subprocess.run(args, cwd=ROOT, env={**os.environ, **(env or {})}, text=True,
                              stdin=subprocess.DEVNULL, capture_output=True, timeout=20)
    except subprocess.TimeoutExpired:
        raise SystemExit(f"Quá 20 giây khi chạy {' '.join(args[:5])}")
    if done.returncode:
        raise SystemExit(f"Lỗi khi chạy {' '.join(args[:5])}\n{done.stderr.strip()}")
    return done.stdout.strip()


def compose(*args):
    return run("docker", "compose", *args)


def sql(statement):
    return compose("exec", "-T", "postgres", "psql", "-XAtq", "-v", "ON_ERROR_STOP=1",
                   "-U", "postgres", "-d", "config_db", "-c", statement)


def stored(name):
    service, key = KEYS[name][:2]
    return int(sql("SELECT property_value FROM services_config WHERE profile='local' "
                   f"AND label='main' AND application='{service}' AND property_key='{key}'"))


def store(name, value):
    service, key, low, high, _ = KEYS[name]
    if not low <= value <= high:
        raise SystemExit(f"{name} phải từ {low} đến {high}")
    changed = sql(f"UPDATE services_config SET property_value='{value}' WHERE profile='local' "
                  f"AND label='main' AND application='{service}' AND property_key='{key}' RETURNING 1")
    if changed != "1":
        raise SystemExit(f"Không tìm thấy {key} trong config_db")


def instances(service):
    ids = compose("ps", "-q", service).split()
    if not ids:
        raise SystemExit(f"{service} chưa chạy")
    rows = run("docker", "inspect", "-f", "{{.Name}} {{.State.StartedAt}} {{.Id}}", *ids).splitlines()
    return sorted((name.lstrip("/"), started, cid) for name, started, cid in map(str.split, rows))


def curl(container, url, config=""):
    """curl bên trong container, để gọi thẳng từng instance.

    Token đi qua biến môi trường nên không hiện trong danh sách tiến trình.
    Không dùng stdin vì docker exec -i đôi khi không báo kết thúc, làm curl chờ mãi.
    """
    return run("docker", "exec", "-e", "CURL_CONFIG", container, "sh", "-c",
               'printf %s "$CURL_CONFIG" | curl -sS --max-time 8 -K - "$0"', url,
               env={"CURL_CONFIG": config})


def login():
    body = json.dumps({"email": os.getenv("DEMO_EMAIL", "customer@mach.vn"),
                       "password": os.getenv("DEMO_PASSWORD", "Demo1234!")})
    reply = curl(instances("identity-service")[0][2], "http://localhost:8080/api/auth/login",
                 config=f'header = "Content-Type: application/json"\ndata = {json.dumps(body)}\n')
    token = json.loads(reply).get("token")
    if not token:
        raise SystemExit("Không đăng nhập được tài khoản khách. Đặt DEMO_EMAIL và DEMO_PASSWORD rồi thử lại.")
    return token


def page_size(container, _):
    data = json.loads(curl(container, "http://localhost:8080/api/products"))
    if data["size"] != len(data["items"]):
        raise SystemExit("Trường size không khớp số phần tử trong items")
    return data["size"]


def max_items(container, token):
    # 2.000 sản phẩm luôn vượt giới hạn cao nhất, nên yêu cầu bị từ chối và không tạo đơn.
    line = {"productId": 1, "quantity": 1000}
    body = json.dumps({"recipient": "Demo", "phone": "0900000000", "address": "Demo", "items": [line, line]})
    reply = curl(container, "http://localhost:8080/api/orders", config=(
        f'header = "Authorization: Bearer {token}"\nheader = "Content-Type: application/json"\n'
        f'header = "Idempotency-Key: {uuid.uuid4()}"\ndata = {json.dumps(body)}\n'))
    found = re.search(r"Tối đa (\d+) sản phẩm", json.loads(reply).get("message") or "")
    if not found:
        raise SystemExit(f"Order trả lời không như mong đợi: {reply[:200]}")
    return int(found[1])


READERS = {"page-size": page_size, "max-items": max_items}


def running(fleet, token):
    """Hỏi song song mọi instance đang dùng giá trị nào."""
    jobs = [(name, label, cid) for name, group in fleet.items() for label, _, cid in group]
    with ThreadPoolExecutor(8) as pool:
        values = pool.map(lambda job: READERS[job[0]](job[2], token), jobs)
        return [(name, label, value) for (name, label, _), value in zip(jobs, values)]


def find_fleet():
    return {name: instances(KEYS[name][0]) for name in KEYS}


def refresh():
    status = compose("exec", "-T", "config-server", "curl", "-sS", "-o", "/dev/null", "-w", "%{http_code}",
                     "-X", "POST", "http://127.0.0.1:8889/actuator/busrefresh")
    if status != "204":
        raise SystemExit(f"busrefresh trả HTTP {status}. Kiểm tra RabbitMQ rồi chạy refresh lại.")


def show(token):
    for name in KEYS:
        print(f"config_db: {name} = {stored(name)}")
    for name, label, value in running(find_fleet(), token):
        print(f"  {label}: {name} = {value}")


def expect(targets, fleet, token, limit=30):
    """Chờ tới khi mọi instance của mọi dịch vụ dùng đúng giá trị."""
    deadline = time.monotonic() + limit
    while True:
        seen = running(fleet, token)
        if all(value == targets[name] for name, _, value in seen):
            break
        if time.monotonic() > deadline:
            raise SystemExit(f"FAIL sau {limit} giây: {seen}")
        time.sleep(.3)
    for name, label, value in seen:
        print(f"  {label}: {name} = {value}")
    print(f"PASS {targets['page-size']}", flush=True)


def demo(token):
    before = {name: stored(name) for name in KEYS}
    trial = {name: next(v for v in KEYS[name][4] if v != before[name]) for name in KEYS}
    fleet = find_fleet()
    print(f"{sum(map(len, fleet.values()))} instance đang chạy, giá trị ban đầu {before}")
    refresh()
    expect(before, fleet, token)
    try:
        for name, value in trial.items():
            store(name, value)
        print(f"Đã sửa config_db thành {trial}, gửi busrefresh một lần")
        refresh()
        expect(trial, fleet, token)
    finally:
        for name, value in before.items():
            store(name, value)
        refresh()
    print("Khôi phục giá trị ban đầu")
    expect(before, fleet, token)
    if fleet != find_fleet():
        raise SystemExit("FAIL có container đã khởi động lại hoặc bị thay thế")
    print("PASS không container nào khởi động lại")


def main(args):
    if args == ["show"]:
        show(login())
    elif args == ["demo"]:
        demo(login())
    elif args == ["refresh"]:
        refresh()
        print("Đã phát busrefresh qua RabbitMQ")
    elif len(args) == 3 and args[0] == "set" and args[1] in KEYS and args[2].isdecimal():
        store(args[1], int(args[2]))
        print(f"config_db đã lưu {args[1]} = {args[2]}. Chạy refresh để áp dụng.")
    else:
        raise SystemExit(__doc__)


if __name__ == "__main__":
    main(sys.argv[1:])
