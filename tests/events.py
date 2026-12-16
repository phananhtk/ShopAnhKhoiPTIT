"""Disposable ak12test only. Uses Mailpit, alters its stock and pairs its demo admin."""
import base64, hashlib, hmac, os, struct, subprocess, sys, time, uuid
from pathlib import Path
from order_mail import call, login, messages, wait_for, staff, api, mail

sys.path.insert(0, str(Path(__file__).resolve().parents[1]/"scripts"))
from admin_mfa import reset_mfa

compose = "docker compose -p ak12test --env-file .env.example -f docker-compose.yml -f tests/order-mail.compose.yml".split()


def run(*args):
    return subprocess.check_output(compose+list(args), text=True).strip()


def sql(query):
    return run("exec","-T","postgres","psql","-XAtq","-v","ON_ERROR_STOP=1",
               "-U","order_app","-d","order_db","-c",query)


def pair():
    email = "admin@mach.vn"
    reset_mfa(email, compose)
    first = call("staff/login", data=dict(email=email, password="Demo1234!"))
    challenge, secret = first["challenge"], first["secret"]
    step = int(time.time())//30
    mac = hmac.new(base64.b32decode(secret), struct.pack(">Q",step), hashlib.sha1).digest()
    offset = mac[-1] & 15
    proof = int.from_bytes(mac[offset:offset+4],"big") & 0x7fffffff
    return call("staff/verify", data=dict(challenge=challenge,code=f"{proof%1000000:06d}"))["token"]


if __name__ == "__main__":
    assert staff == "http://127.0.0.1:15174/api/"
    for service, port, host in [("api-gateway",8080,api),("mailpit",8025,mail),("admin-frontend",80,staff)]:
        assert run("port",service,str(port)) in host
    assert run("exec","-T","identity-service","printenv","SMTP_HOST") == "mailpit"
    admin = pair()
    os.environ["TEST_STAFF_TOKEN"] = admin
    for script in ["tests/order_mail.py","tests/invoice.py"]:
        subprocess.run([sys.executable,script], check=True)
    order = call("admin/orders",admin)[0]
    assert order["history"] == "PLACED,CONFIRMED,COMPLETED", order.get("history")
    customer = login("customer")
    key = uuid.uuid4().hex
    body = dict(recipient="Test",phone="0900000001",address="Hà Nội",
                items=[dict(productId=318,quantity=1)])
    try:
        run("stop","rabbitmq")
        call("admin/stock/318",admin,{"quantity":6},"PUT")
        order = call("orders",customer,body,key=key)
        assert call("orders",customer,body,key=key) == order
        assert call("stock/318")["quantity"] == 5
        time.sleep(2)
        assert int(sql("select count(*) from event_outbox")) >= 2
        assert not messages(order["id"])
        print("PASS broker offline, durable outbox and single stock deduction",flush=True)
    finally:
        run("start","rabbitmq")
    wait_for(order["id"],1)
    for _ in range(60):
        if sql("select count(*) from event_outbox")=="0":
            break
        time.sleep(1)
    assert sql("select count(*) from event_outbox")=="0"
    stock = next(row for row in call("admin/stock",admin) if row["product_id"]==318)
    assert stock["low_stock"] and stock["quantity"]==5 and stock["last_change"]==-1
    assert call("admin/orders",admin)[0]["history"]=="PLACED"
    assert len(messages(order["id"]))==1
    print("PASS order history, low inventory, mail and recovery")
