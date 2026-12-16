"""Use a separate local stack with Mailpit and disposable inventory only."""
import json, time, uuid, os, re
from urllib.request import Request, urlopen
from urllib.error import HTTPError
from pathlib import Path

api='http://127.0.0.1:18090/api/'
mail='http://127.0.0.1:18025/api/v1/'
staff=os.getenv('STAFF_API','http://127.0.0.1:15174/api/')
def call(path,token='',data=None,method=None,key='',expected=200):
    headers={'Content-Type':'application/json'}
    if token: headers['Authorization']='Bearer '+token
    if key: headers['Idempotency-Key']=key
    req=Request((staff if path.startswith(('admin/','staff/')) else api)+path,None if data is None else json.dumps(data).encode(),headers,method=method)
    try: res=urlopen(req,timeout=15)
    except HTTPError as err:res=err
    result=res.read()
    assert res.status==expected,(path,res.status,result[:200])
    return json.loads(result or 'null')
def login(name):
    if name=='admin' and os.getenv('TEST_STAFF_TOKEN'):
        return os.environ['TEST_STAFF_TOKEN']
    data=call('staff/login' if name=='admin' else 'auth/login',data=dict(email=name+'@mach.vn',password='Demo1234!'))
    if name=='admin':
        assert not data['enroll'], 'Hãy ghép thiết bị trước khi chạy kiểm thử'
        import getpass
        data=call('staff/verify',data=dict(challenge=data['challenge'],code=getpass.getpass('Mã Authenticator mới › ')))
    return data['token']
def messages(order):
    return [m for m in json.load(urlopen(mail+'messages'))['messages'] if m['Subject'].endswith(' #'+str(order))]
def wait_for(order,count):
    for _ in range(90):
        if len(messages(order))>=count: return
        time.sleep(.5)
    raise AssertionError('Missing email '+str(count))
if __name__=='__main__':
    customer,admin=login('customer'),login('admin')
    key=uuid.uuid4().hex
    payload=dict(recipient='Nguyễn Minh Anh',phone='0900000123',address='12 Đường Hoa, Phường Mẫu, Hà Nội',items=[dict(productId=317,quantity=1),dict(productId=401,quantity=2)])
    invalid={**payload,'items':[dict(productId=318,quantity=999)]}
    call('orders',customer,invalid,key=uuid.uuid4().hex,expected=400)
    order=call('orders',customer,payload,key=key)
    oid=order['id']
    assert call('orders',customer,payload,key=key)==order
    print('Created',oid,flush=True)
    for status in ['CONFIRMED','COMPLETED']:
        call('admin/orders/'+str(oid),admin,{'status':status},'PUT')
        call('admin/orders/'+str(oid),admin,{'status':status},'PUT',expected=409)
    wait_for(oid,3)
    time.sleep(2)
    inbox=messages(oid)
    assert len(inbox)==3
    for stage,subject,message in zip(['placed','confirmed','completed'],['Đã nhận đơn hàng','Đơn hàng đã được xác nhận','Đơn hàng đã hoàn tất'],reversed(inbox)):
        assert subject in message['Subject'],message['Subject']
        assert [t['Address'] for t in message['To']]==['customer@mach.vn']
        content=json.load(urlopen(mail+'message/'+message['ID']))
        for body in [content['HTML'],content['Text']]:
            for expected in ['Nguyễn Minh Anh',payload['address'],str(format(order['total'],',')).replace(',','.')+' ₫','/don/'+str(oid),*[p['name'] for p in order['items']]]:
                assert expected in body,expected
            assert payload['phone'] not in body
        if os.getenv('PREVIEW_DIR'):
            (Path(os.environ['PREVIEW_DIR'])/(stage+'.html')).write_text(content['HTML'])
    print('PASS placed, confirmed, completed, COD, links, recipients, multipart, retries')
