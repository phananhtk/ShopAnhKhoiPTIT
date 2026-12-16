"""Run on the local demo stack only. Creates test orders and a customer."""
from urllib.request import Request, urlopen
from urllib.error import HTTPError
from concurrent.futures import ThreadPoolExecutor
import json, os, uuid
base = os.getenv('BASE','http://127.0.0.1:5173/api/')
staff=os.getenv('STAFF_API','http://127.0.0.1:5174/api/')
def call(path, token='', data=None, method=None, key='', expected=200):
    headers = {'Content-Type':'application/json'}
    if token: headers['Authorization']='Bearer '+token
    if key: headers['Idempotency-Key']=key
    req = Request((staff if path.startswith(('admin/','staff/')) else base)+path,None if data is None else json.dumps(data).encode(),headers,method=method)
    try: res=urlopen(req,timeout=15)
    except HTTPError as e: res=e
    body=res.read()
    if expected: assert res.status==expected, (path,res.status,body)
    return res.status,json.loads(body or 'null')
def login(name):
    if name=='admin' and os.getenv('TEST_STAFF_TOKEN'):
        return os.environ['TEST_STAFF_TOKEN']
    data=call('staff/login' if name=='admin' else 'auth/login',data=dict(email=name+'@mach.vn',password='Demo1234!'))[1]
    if name=='admin':
        assert not data['enroll'], 'Hãy ghép thiết bị trước khi chạy kiểm thử'
        import getpass
        data=call('staff/verify',data=dict(challenge=data['challenge'],code=getpass.getpass('Mã Authenticator mới › ')))[1]
    return data['token']
def stock(i):return call('stock/'+str(i))[1]['quantity']
def setstock(i,n):call('admin/stock/'+str(i),admin,dict(quantity=n),'PUT')
def buy(key,items,code=200,user=None):
    return call('orders',user or a,dict(recipient='Demo',phone='0909123456',address='Hà Nội',items=[dict(productId=i,quantity=n) for i,n in items]),key=key,expected=code)
def pair(f):
    with ThreadPoolExecutor(2) as pool:return list(pool.map(f,[0,1]))
def uid():return str(uuid.uuid4())
a,admin=login('customer'),login('admin')
import time, re
email=uid()+'@example.com'
mail=os.getenv('MAILPIT_API','http://127.0.0.1:8025/api/v1/')
call('auth/register/request',data=dict(email=email))
for _ in range(40):
    messages=json.load(urlopen(mail+'messages'))['messages']
    item=next((m for m in messages if 'Xác nhận đăng ký' in m['Subject'] and m['To'][0]['Address']==email),None)
    if item: break
    time.sleep(.25)
assert item, 'Chưa nhận được OTP trong Mailpit'
otp=re.search(r'\b[0-9]{6}\b',json.load(urlopen(mail+'message/'+item['ID']))['Text']).group()
b=call('auth/register',data=dict(email=email,name='Tester',password='Demo1234!',otp=otp))[1]['token']
call('admin/orders',a,expected=403)
assert call('products')[1]['size']==12
assert call('products?category=210&brand=211&min=1000000&max=30000000&q=xiaomi&sort=featured&size=1&page=1')[1]['items'][0]['id']==317
print('PASS login, register, role, filters')
saved={i:stock(i) for i in (317,318)}
try:
    setstock(317,5);setstock(318,0)
    before=len(call('orders',a)[1])
    buy(uid(),[(317,21)],400)
    buy(uid(),[(317,1),(318,1)],409)
    assert stock(317)==5 and len(call('orders',a)[1])==before
    print('PASS checkout limit, rollback')
    k=uid()
    replies=pair(lambda _:buy(k,[(317,2)])[1])
    order=replies[0]
    assert order==replies[1]==buy(k,[(317,2)])[1] and stock(317)==3
    assert order['total']==2*call('products/317')[1]['price']
    buy(k,[(317,1)],409)
    path='orders/'+str(order['id'])
    call(path,b,expected=404)
    buy(k,[(317,1)],user=b)
    print('PASS concurrent and sequential retry, conflict, ownership, per-user key')
    for state,code in [('COMPLETED',409),('CONFIRMED',200),('COMPLETED',200)]:
        call('admin/'+path,admin,dict(status=state),'PUT',expected=code)
        if code==200:assert call(path,a)[1]['status']==state
    setstock(318,1)
    codes=pair(lambda i:buy(uid(),[(318,1)],None,[a,b][i])[0])
    assert sorted(codes)==[200,409] and stock(318)==0,codes
    print('PASS status transitions, last item',codes)
finally:
    for i,n in saved.items():setstock(i,n)
