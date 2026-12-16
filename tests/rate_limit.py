"""Isolated gateways, temporary Redis and a static upstream. No accounts, mail or orders."""
import concurrent.futures
import json
import subprocess
import time
import uuid
from urllib.error import HTTPError, URLError
from urllib.request import Request, urlopen

network = "ak-limits-" + uuid.uuid4().hex[:10]
containers = []


def docker(*args):
    return subprocess.check_output(["docker", *args], text=True).strip()


def start(alias, *args):
    name = network + "-" + alias
    docker("run", "-d", "--name", name, "--network", network, "--network-alias", alias, *args)
    containers.append(name)
    return name


def gateway(alias, internal=False):
    props = {"eureka.client.enabled": False,
             "spring.cloud.discovery.client.simple.instances": {
                 s:[{"uri":"http://backend:80"}] for s in
                 ("catalog-service","order-service","identity-service")}}
    container = start(alias, "-p","127.0.0.1::8080",
        "-e","JAVA_TOOL_OPTIONS=-Xmx140m -XX:ActiveProcessorCount=2 -XX:+UseSerialGC -XX:TieredStopAtLevel=1",
        "-e","SPRING_APPLICATION_JSON="+json.dumps(props),
        "-e","SPRING_PROFILES_ACTIVE="+("internal" if internal else "local"),
        "-e","SHOP_LIMITS_SEARCH=6,10000","-e","SHOP_LIMITS_LOGIN=2,2000",
        "-e","SHOP_LIMITS_STAFF=2,30000","-e","SHOP_LIMITS_OTP=2,30000",
        "-e","SHOP_LIMITS_CHECKOUT=2,30000",
        "mach-shop-internal-api-gateway" if internal else "mach-shop-api-gateway")
    return "http://"+docker("port",container,"8080/tcp")+"/api/"


def request(base, path, method="GET", forwarded="203.0.113.10"):
    req = Request(base+path, method=method, headers={"X-Forwarded-For":forwarded})
    try:
        res = urlopen(req,timeout=6)
    except HTTPError as e:
        res = e
    with res:
        body = res.read()
        if res.status == 429:
            assert int(res.headers["Retry-After"]) > 0
            assert res.headers["X-RateLimit-Remaining"] == "0"
            assert json.loads(body)["status"] == 429
        return res.status, res.headers


def ready(base, internal=False):
    for _ in range(60):
        try:
            status,h = request(base, "admin/orders" if internal else "categories")
            if status == (401 if internal else 200) and h.get("X-RateLimit-Limit"):
                return
        except (URLError, ConnectionError, TimeoutError):
            pass
        time.sleep(.5)
    raise AssertionError("Gateway not ready")


if __name__ == "__main__":
    docker("network","create",network)
    try:
        redis = start("rate-redis","redis:7.4-alpine","redis-server","--save","","--appendonly","no")
        start("backend","nginx:alpine","sh","-ec",
              """echo 'server { listen 80; location / { return 200 "ok"; } }' >/etc/nginx/conf.d/default.conf; exec nginx -g 'daemon off;'""")
        a,b = gateway("a"),gateway("b")
        ready(a)
        ready(b)
        def read(i):
            return request([a,b][i%2],"products?q=test"+str(i),forwarded="192.0.2."+str(i))[0]
        with concurrent.futures.ThreadPoolExecutor(12) as pool:
            results = list(pool.map(read,range(24)))
        assert results.count(200)==6 and results.count(429)==18,results
        assert request(a,"products")[0]==200
        print("PASS concurrent budget across two replicas, query changes and untrusted headers",flush=True)
        for path,policy in [("auth/register/request","otp"),("orders","checkout"),("auth/login","login")]:
            for expected in (200,200,429):
                status,h=request(a,path,"POST")
                assert (status,h.get("X-RateLimit-Policy"))==(expected,policy),(path,status)
        assert request(a,"auth/recovery/request","POST")[0]==429
        time.sleep(2.1)
        assert request(a,"auth/login","POST")[0]==200
        assert docker("exec",redis,"redis-cli","--scan","--pattern","ak:rl:v1:public:LOGIN:*")
        print("PASS policy isolation, shared OTP quota, refill and Retry-After",flush=True)
        docker("rm","-fv",containers.pop())
        admin=gateway("admin",True)
        ready(admin,True)
        for path,expected in [("login",200),("verify",200),("login",429)]:
            assert request(admin,"staff/"+path,"POST")[0]==expected
        assert request(admin,"admin/orders")[0]==401
        docker("stop",redis)
        status,h=request(a,"categories")
        assert status==200 and h.get("X-RateLimit-Status")=="bypass"
        assert request(a,"orders","POST")[0]==503
        assert request(admin,"staff/login","POST")[0]==503
        docker("start",redis)
        ready(a)
        assert request(a,"orders","POST")[0]==200
        print("PASS staff quota, session checks, Redis outage and recovery")
    except Exception:
        for name in containers[2:]:
            subprocess.run(["docker","logs","--tail","5",name])
        raise
    finally:
        if containers:
            docker("rm","-fv",*containers)
        docker("network","rm",network)
