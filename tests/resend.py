"""Run after admin-invoice.mjs against the isolated Mailpit stack only."""
from email import policy
from email.parser import BytesParser
from urllib.request import Request, urlopen
from order_mail import api, staff, mail, login, call, messages, time, uuid

admin, customer = login('admin'), login('customer')
order = call('orders',customer)[0]
oid = order['id']
path = f'admin/orders/{oid}/invoice'

def verify_copy():
    copies = [m for m in messages(oid) if 'Bản sao xác nhận' in m['Subject']]
    assert len(copies)==1
    assert copies[0]['To'][0]['Address']=='customer@mach.vn'
    raw = urlopen(mail+'message/'+copies[0]['ID']+'/raw').read()
    msg = BytesParser(policy=policy.default).parsebytes(raw)
    files = [part for part in msg.walk() if part.get_content_disposition()=='attachment']
    assert len(files)==1 and files[0].get_content_type()=='application/pdf'
    for route,token in [(path+'?inline=true',admin),(path,admin),(f'orders/{oid}/invoice',customer)]:
        req = Request((staff if route.startswith('admin/') else api)+route,headers={'Authorization':'Bearer '+token})
        with urlopen(req) as res:
            assert res.headers.get_content_disposition()==('inline' if '?' in route else 'attachment')
            assert res.headers.get_filename()==files[0].get_filename()
            assert res.read()==files[0].get_payload(decode=True)
verify_copy()
print('PASS resend attachment, recipient, inline view and download')
