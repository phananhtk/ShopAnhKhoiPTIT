"""Read-only smoke test against the Anh Khôi demo dataset."""
import json
import sys
from urllib.parse import urlencode
from urllib.request import urlopen

engine = sys.argv[1] if len(sys.argv) > 1 else 'opensearch'


def search(q, expected=engine, **filters):
    params = urlencode(dict(q=q, **filters))
    with urlopen('http://localhost:8090/api/products?' + params, timeout=6) as res:
        result = json.load(res)
    assert result['engine'] == expected, (q, result['engine'])
    return result


def ids(*args, **kwargs):
    return [p['id'] for p in search(*args, **kwargs)['items']]


assert ids('AK-317') == [317]
assert ids('14T XIAOMI') == [317]
assert ids('trắng') == ids('trang') == [483]
assert ids('xiaomi', category=210, brand=211, size=1, page=1) == [317]
assert ids('AK-317', max=10) == []
assert ids('ip', 'postgresql')
assert ids('%', 'postgresql') == []
assert ids('___') == []
assert ids('zzzzzzzzzz') == []
if engine == 'opensearch':
    assert ids('xiaomii') == ids('xiaomi')
print(engine, 'OK')
