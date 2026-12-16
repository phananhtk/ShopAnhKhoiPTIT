"""Exercise Prometheus → Alertmanager → Mailpit in a temporary internal network."""
import json
import subprocess
import time
import uuid

prefix = "ak-alert-" + uuid.uuid4().hex[:10]
containers = []


def docker(*args, stdin=None):
    return subprocess.check_output(["docker", *args], input=stdin, text=True).strip()


def start(alias, *args):
    name = prefix + "-" + alias
    docker("run", "-d", "--network", prefix, "--network-alias", alias, "--name", name, *args)
    containers.append(name)
    return name


def wait_for(subject):
    for _ in range(50):
        raw = docker("exec", prom, "wget", "-qO-", "http://mailpit:8025/api/v1/messages")
        found = [m for m in json.loads(raw)["messages"] if subject in m["Subject"]]
        if found:
            assert found[0]["To"][0]["Address"] == "operations@anhkhoi.test"
            print("PASS", found[0]["Subject"], flush=True)
            return
        time.sleep(1)
    raise AssertionError(subject)


docker("network", "create", "--internal", prefix)
try:
    start("mailpit", "axllent/mailpit:v1.27.8")
    am = start("alertmanager", "-e", "SMTP_HOST=mailpit", "mach-shop-alertmanager")
    time.sleep(2)
    docker("exec", am, "sh", "-ec",
           "sed -i 's/group_wait: 30s/group_wait: 2s/;s/group_interval: 5m/group_interval: 4s/' /tmp/alerts.yml; kill -HUP 1")
    prom = start("prometheus", "--entrypoint", "/bin/sh", "prom/prometheus:v3.5.0",
                 "-ec", "until test -f /tmp/start; do sleep 1; done; exec /bin/prometheus --config.file=/tmp/test.yml --storage.tsdb.path=/tmp/tsdb --rules.alert.resend-delay=5s")
    docker("exec", "-i", prom, "sh", "-ec", "cat >/tmp/test.yml", stdin="""
global:
  evaluation_interval: 1s
rule_files: [/tmp/rule.yml]
alerting:
  alertmanagers:
    - static_configs:
        - targets: ['alertmanager:9093']
""")
    def rule(value):
        docker("exec","-i",prom,"sh","-ec","cat >/tmp/rule.yml",stdin=f"""
groups:
  - name: mail-test
    rules:
      - alert: DemoAnhKhoi
        expr: vector({value}) > 0
        annotations:
          summary: Kiểm tra sự cố mô phỏng
""")
    rule(1)
    docker("exec",prom,"touch","/tmp/start")
    time.sleep(2)
    wait_for("Cảnh báo · DemoAnhKhoi")
    rule(0)
    docker("kill","--signal=HUP",prom)
    wait_for("Đã khôi phục · DemoAnhKhoi")
finally:
    if containers:
        docker("rm","-fv",*containers)
    docker("network","rm",prefix)
