"""Compare alternating warm catalog reads via the public Gateway, demo data only."""
import json
from http.client import HTTPConnection
from statistics import median, quantiles
from time import perf_counter

conn = HTTPConnection("127.0.0.1", 8090, timeout=6)
for path in ("products?size=100", "categories", "products/facets?category=201", "products/317"):
    print(path)
    timings = {"PostgreSQL": [], "Redis": []}
    for i in range(33):
        bodies = []
        for name in timings:
            headers = {"Cache-Control":"no-cache"} if name == "PostgreSQL" else {}
            started = perf_counter()
            conn.request("GET", "/api/" + path, headers=headers)
            res = conn.getresponse()
            bodies.append(res.read())
            elapsed = (perf_counter()-started)*1000
            assert res.status == 200, res.status
            if i >= 3:
                expected = "HIT" if name == "Redis" else None
                assert res.getheader("X-Catalog-Cache") == expected
                timings[name].append(elapsed)
        assert json.loads(bodies[0]) == json.loads(bodies[1]), path
    for name, values in timings.items():
        p95 = quantiles(values, n=100, method="inclusive")[94]
        print(f"{name} n={len(values)} p50={median(values):.2f}ms p95={p95:.2f}ms")
conn.close()
