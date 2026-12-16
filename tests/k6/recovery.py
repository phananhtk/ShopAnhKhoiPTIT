"""Local demo only. Briefly stop Search Service, never stop OpenSearch or PostgreSQL."""
import json
from pathlib import Path
import subprocess
import sys
import time
from urllib.request import urlopen

root = Path(__file__).resolve().parents[2]


def compose(*args):
    return subprocess.check_output(["docker","compose",*args],cwd=root,text=True)


def search():
    with urlopen("http://127.0.0.1:8090/api/products?q=xiaomi&size=5", timeout=6) as res:
        result = json.load(res)
    return result["engine"], [item["id"] for item in result["items"]], result["total"]


def benchmark(engine, directory):
    raw = subprocess.check_output([str(root/"tests/k6/run.sh"),"search",engine],text=True)
    data = json.loads(raw)
    assert data["metrics"]["http_req_failed"]["rate"] == 0
    assert data["metrics"]["checks"]["rate"] == 1
    (directory/(engine+".json")).write_text(raw)
    print(engine, data["metrics"]["http_reqs"]["count"], "requests", flush=True)


if __name__ == "__main__":
    if len(sys.argv)!=3 or sys.argv[1]!="--stop-local-search":
        sys.exit("Usage: python3 tests/k6/recovery.py --stop-local-search OUTPUT_DIRECTORY")
    out = Path(sys.argv[2])
    out.mkdir(parents=True,exist_ok=True)
    assert compose("ps","-q","search-service").strip()
    assert "mach-shop-search-service-1" in compose("ps","--format","{{.Name}}","search-service")
    first = search()
    assert first[0]=="opensearch" and first[1]
    benchmark("opensearch",out)
    since = str(int(time.time()))
    try:
        compose("stop","search-service")
        for _ in range(12):
            assert search()==("postgresql",*first[1:])
        benchmark("postgresql",out)
    finally:
        compose("start","search-service")
    for _ in range(60):
        current = search()
        assert current[1:]==first[1:]
        if current[0]=="opensearch" and search()==first:
            break
        time.sleep(1)
    else:
        raise AssertionError("OpenSearch did not recover")
    lines = compose("logs","--since",since,"catalog-service")
    transitions = [line.split("State transition from ")[1] for line in lines.splitlines()
                   if "Circuit search-read State transition from " in line]
    assert transitions[0]=="CLOSED to OPEN" and transitions[-2:]==["OPEN to HALF_OPEN","HALF_OPEN to CLOSED"], transitions
    print("PASS",transitions)
    (out/"transitions.json").write_text(json.dumps(transitions,indent=2)+"\n")
