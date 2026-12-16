"""Read-only API checks on the demo catalog."""
import json, os
from urllib.request import Request, urlopen

api = os.getenv("CACHE_API", "http://localhost:8090/api/")


def get(path, fresh=False):
    req = Request(api + path, headers={"Cache-Control":"no-cache"} if fresh else {})
    with urlopen(req, timeout=10) as result:
        return result.headers.get("X-Catalog-Cache"), json.load(result)


if __name__ == "__main__":
    for path in ["products?size=100", "products?size=100&page=1", "categories",
                 "brands", "products?category=201&size=8", "products/facets?category=201",
                 "products/317"]:
        first, data = get(path)
        second, copy = get(path)
        assert second == "HIT" and data == copy, (path, first, second)
        print(path, first, second)
    assert get("products/317", True) == (None, get("products/317")[1])
    assert get("products?q=xiaomi")[0] is None
    assert get("products?size=100")[1] != get("products?size=100&page=1")[1]
