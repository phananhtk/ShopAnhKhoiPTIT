"""Validate attachments against the isolated order-mail test stack."""
from email import policy
from email.parser import BytesParser
from urllib.request import Request, urlopen
from pathlib import Path
import os
from order_mail import api, mail, login, call, messages

customer = login('customer')
other = login('admin')
order = call('orders',customer)[0]
oid = order['id']
path = f'orders/{oid}/invoice'
call(path,expected=401)
call(path,other,expected=403)
req = Request(api + path, headers={'Authorization':'Bearer '+customer})
with urlopen(req) as response:
    assert response.headers.get_content_type()=='application/pdf'
    assert 'no-store' in response.headers['Cache-Control']
    assert response.headers.get_filename()==f'Anh-Khoi-{oid}.pdf'
    pdf = response.read()
assert pdf.startswith(b'%PDF-')
assert len(messages(oid))==3
count = 0
for message in messages(oid):
    raw = urlopen(mail+'message/'+message['ID']+'/raw').read()
    msg = BytesParser(policy=policy.default).parsebytes(raw)
    files = [part for part in msg.walk() if part.get_content_disposition()=='attachment']
    if 'đã được xác nhận' in message['Subject']:
        assert len(files)==1
        assert files[0].get_content_type()=='application/pdf'
        assert files[0].get_filename()==f'Anh-Khoi-{oid}.pdf'
        assert files[0].get_payload(decode=True)==pdf
        count += 1
    else:
        assert not files
assert count==1
if os.getenv('PREVIEW_DIR'):
    (Path(os.environ['PREVIEW_DIR'])/'Hoa-don-Anh-Khoi.pdf').write_bytes(pdf)
print('PASS identical PDF in confirmation and download, no other attachments, 401/403 access checks')
