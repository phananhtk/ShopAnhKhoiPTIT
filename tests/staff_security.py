"""Only run on the disposable ak10test project, never on the shop."""
import base64, hashlib, hmac, os, struct, subprocess, sys, time, json
from pathlib import Path
from order_mail import call,staff
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/"scripts"))
from admin_mfa import reset_mfa

compose="docker compose -p ak10test --env-file .env.example -f docker-compose.yml -f tests/order-mail.compose.yml".split()
assert staff=='http://127.0.0.1:15174/api/'
assert subprocess.check_output(compose+['exec','-T','identity-service','printenv','SMTP_HOST'],text=True).strip()=='mailpit'
assert '15174' in subprocess.check_output(compose+['port','admin-frontend','80'],text=True)
email='admin@mach.vn'
def login(expected=200):
    return call('staff/login',data=dict(email=email,password='Demo1234!'),expected=expected)
def otp(secret):
    step=int(time.time())//30
    h=hmac.new(base64.b32decode(secret),struct.pack('>Q',step),hashlib.sha1).digest()
    off=h[-1]&15
    return f'{(int.from_bytes(h[off:off+4],"big")&0x7fffffff)%1000000:06d}'

reset_mfa(email,compose)
first=login()
assert 'token' not in first and first['enroll']
challenge=first['challenge']
secret=first['secret']
assert first['email']==email
proof=dict(challenge=challenge,code=otp(secret))
token=call('staff/verify',data=proof)['token']
call('staff/verify',data=proof,expected=401)
second=login()
assert 'secret' not in second and not second['enroll'] and 'token' not in second
proof.update(challenge=second['challenge'])
call('staff/verify',data=proof,expected=401)
for _ in range(4):
    call('staff/verify',data=dict(challenge=second['challenge'],code='invalid'),expected=401)
login(429)
call('admin/products',token)
call('admin/stock',token)
call('admin/orders',token)
audit=call('admin/audit',token)
assert any(e['target']=='orders' and e['status']==200 for e in audit['items'])
assert any(e['action']=='MFA' and e['status']==401 for e in audit['items'])
assert not any(x in json.dumps(audit) for x in [secret,token,challenge,'Demo1234!'])
print('PASS pairing, OTP, single-use challenges, replay prevention, lockout, audit')
call('staff/logout',token,{},'POST')
call('admin/orders',token,expected=401)
print('PASS logout revocation')
reset_mfa(email,compose)
subprocess.run(['node','tests/staff-mfa.mjs'],check=True)
