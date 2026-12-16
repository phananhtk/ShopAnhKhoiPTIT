import http from 'k6/http';
import { check, sleep } from 'k6';
import { Trend, Rate } from 'k6/metrics';

const profile = __ENV.PROFILE || 'load';
const profiles = {
  smoke: { vus: 1, iterations: 14 },
  load: { stages: [
    { duration: '8s', target: 4 }, { duration: '12s', target: 4 },
    { duration: '8s', target: 10 }, { duration: '20s', target: 10 },
    { duration: '7s', target: 0 },
  ] },
  search: { vus: 4, duration: '15s' },
};
if (!profiles[profile]) throw new Error('Unknown profile');
const base = 'http://api-gateway:8080/api/';
const paths = {
  home: 'products?size=100',
  category: 'products?category=201&size=8',
  facets: 'products/facets?category=201',
  detail: 'products/317',
  stock: 'stock/317',
  search: 'products?q=xiaomi&size=5',
  direct: 'products/facets?category=201',
};
const keys = Object.keys(paths);
const trends = {};
for (const key of keys) trends[key] = new Trend('latency_' + key, true);
const hit = new Rate('cache_hit');
const openSearch = new Rate('opensearch_share');
const thresholds = {
  http_req_failed: ['rate<0.01'],
  checks: ['rate>0.99'],
  http_req_duration: ['p(95)<500', 'p(99)<1000'],
};
if (profile !== 'search') thresholds.cache_hit = ['rate>0.80'];
if (__ENV.ENGINE === 'postgresql') thresholds.opensearch_share = ['rate==0'];
else thresholds.opensearch_share = ['rate>0.95'];

export const options = {
  ...profiles[profile], thresholds,
  summaryTrendStats: ['avg', 'med', 'p(90)', 'p(95)', 'p(99)', 'max'],
  summaryTimeUnit: 'ms',
};

export function setup() {
  // Warm the shared cache before sampling. Do not change stock or place orders.
  for (const key of ['home','category','facets','detail','search']) {
    const r = http.get(base + paths[key], {timeout:'5s',tags:{name:'warmup'}});
    if (r.status !== 200) throw new Error('Catalog not ready: '+key);
  }
}

export default function () {
  const key = profile === 'search' ? 'search' : keys[(__ITER + __VU) % keys.length];
  const headers = key === 'direct' ? {'Cache-Control':'no-cache'} : {};
  const r = http.get(base + paths[key], {headers,timeout:'4s',tags:{name:key}});
  trends[key].add(r.timings.duration);
  const cache = r.headers['X-Catalog-Cache'];
  if (['home','category','facets','detail'].includes(key)) hit.add(cache === 'HIT');
  let value;
  try { value = r.json(); } catch (_) { value = null; }
  if (key === 'search') openSearch.add(value?.engine === 'opensearch');
  check(r, { [key + ' valid']: () => {
    if (r.status !== 200 || !value) return false;
    if (key === 'stock') return Number.isInteger(value.quantity) && value.quantity >= 0;
    if (key === 'detail') return value.id === 317 && value.price > 0;
    if (key === 'facets' || key === 'direct')
      return Array.isArray(value) && value.length > 0 && (key !== 'direct' || !cache);
    if (!value.items?.length) return false;
    if (key === 'search') return value.engine === (__ENV.ENGINE || 'opensearch') &&
      value.items.every(p => p.name.toLowerCase().includes('xiaomi'));
    return value.items.length <= (key === 'category' ? 8 : 100);
  }});
  sleep(0.20);
}

export function handleSummary(data) {
  const metrics = {};
  for (const [key,metric] of Object.entries(data.metrics)) metrics[key] = metric.values;
  return {stdout:JSON.stringify({profile, duration_ms:data.state.testRunDurationMs,metrics},null,2)+'\n'};
}
