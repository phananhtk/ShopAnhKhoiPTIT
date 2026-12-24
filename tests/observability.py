"""Read-only smoke test via Grafana's authenticated datasource proxies."""
import base64, json, os, secrets, time
from pathlib import Path
from urllib.error import HTTPError
from urllib.parse import urlencode
from urllib.request import Request, urlopen


def grafana(path):
    password = os.getenv('GRAFANA_PASSWORD') or next(
        line.split('=',1)[1] for line in Path('.env').read_text().splitlines()
        if line.startswith('GRAFANA_PASSWORD='))
    auth = base64.b64encode(('admin:'+password).encode()).decode()
    req = Request('http://127.0.0.1:3000/api/'+path,
                  headers={'Authorization':'Basic '+auth,'Accept':'application/json'})
    with urlopen(req,timeout=10) as response:
        return json.load(response)


def proxy(uid,path):
    return grafana('datasources/proxy/uid/'+uid+'/'+path)


def query(expr):
    result = proxy('prom','api/v1/query?'+urlencode({'query':expr}))
    assert result['status']=='success', expr
    return result['data']['result']


def services(trace):
    return {a['value']['stringValue'] for batch in trace.get('batches',[])
            for a in batch['resource']['attributes'] if a['key']=='service.name'}


if __name__=='__main__':
    board = grafana('dashboards/uid/anh-khoi')['dashboard']
    print(board['title'],len(board['panels']),'panels')
    for panel in board['panels']:
        for target in panel['targets']:
            assert query(target['expr']), (panel['title'],target['expr'])
    targets = query('up')
    assert len(targets)>=10 and all(x['value'][1]=='1' for x in targets)
    assert len(query('count by(job)(jvm_cpu_count)'))==8
    operations = {s['metric']['operation'] for s in query('shop_circuit_state')}
    assert operations == {'redis','search-read','search-index','catalog-price','invoice-pdf','identity-mail'}
    print('PASS dashboard, scrape targets, JVMs and six circuit breakers')
    token = secrets.token_hex(16)
    request = Request('http://127.0.0.1:8090/api/products?q=xiaomi&size=1&probe=private-marker',
                      headers={'traceparent':'00-'+token+'-'+secrets.token_hex(8)+'-01'})
    with urlopen(request,timeout=10) as response:
        assert json.load(response)['engine']=='opensearch'
    for attempt in range(20):
        time.sleep(1)
        try:
            data = proxy('tempo','api/traces/'+token)
        except HTTPError as error:
            if error.code==404:
                continue
            raise
        if {'api-gateway','catalog-service','search-service'} <= services(data):
            break
    else:
        raise AssertionError('Missing cross-service trace')
    assert 'private-marker' not in json.dumps(data)
    print('PASS',token,sorted(services(data)))
    import re
    loki = grafana('datasources/uid/loki')['jsonData']['derivedFields'][0]
    assert loki['datasourceUid']=='tempo' and loki['url']=='${__value.raw}'
    assert grafana('datasources/uid/tempo')['jsonData']['tracesToLogsV2']['datasourceUid']=='loki'
    for _ in range(20):
        response = proxy('loki','loki/api/v1/query_range?'+urlencode({
            'query':'{source="request"} |= "'+token+'"', 'limit':100}))
        streams = response['data']['result']
        if services(data) <= {s['stream']['service_name'] for s in streams}:
            break
        time.sleep(1)
    else:
        raise AssertionError('Missing access logs in Loki')
    assert 'private-marker' not in json.dumps(streams)
    assert all(re.search(loki['matcherRegex'],line).group(1)==token
               for stream in streams for _,line,*_ in stream['values'])
    print('PASS Loki ↔ Tempo',token)
    destinations = proxy('prom','api/v1/alertmanagers')['data']['activeAlertmanagers']
    assert any(dest['url']=='http://alertmanager:9093/api/v2/alerts' for dest in destinations)
    assert proxy('am','api/v2/status')['cluster']['status'] in ('ready','disabled')
    print('PASS Prometheus → Alertmanager')
