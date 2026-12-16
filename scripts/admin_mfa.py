"""Revoke admin sessions and clear a lost Authenticator after identity verification."""
import argparse
import subprocess
from pathlib import Path

def reset_mfa(email, compose=None):
    sql = r"""
BEGIN;
SELECT id AS uid FROM accounts WHERE role='ADMIN' AND email=lower(:'email') FOR UPDATE
\gset
INSERT INTO staff_mfa(account_id) VALUES (:uid) ON CONFLICT DO NOTHING;

UPDATE accounts SET password_version=password_version+1 WHERE id=:uid;
DELETE FROM staff_sessions WHERE account_id=:uid;
UPDATE staff_mfa SET secret=NULL, active=false, last_step=-1, challenge_hash=NULL,
 failures=0,locked_until=NULL,activation_hash=NULL,activation_until=NULL WHERE account_id=:uid;
INSERT INTO staff_audit(actor_id,actor,action,target,status)
 VALUES(NULL,'Docker host','RESET','ADMIN/'||:uid,200);
COMMIT;
"""
    cmd = (compose or ['docker','compose'])+['exec','-T','postgres','psql','-Xq',
        '-U','postgres','-d','identity_db','-v','ON_ERROR_STOP=1',
        '-v','email='+email]
    subprocess.run(cmd,input=sql,text=True,check=True,cwd=Path(__file__).resolve().parents[1])


if __name__ == '__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('email',nargs='?',default='admin@mach.vn')
    parser.add_argument('--reset',action='store_true',required=True,help='Revoke sessions and unpair device')
    args=parser.parse_args()
    if args.reset and input('Thu hồi phiên và xóa thiết bị cũ. Nhập lại email để xác nhận › ') != args.email:
        raise SystemExit('Đã hủy.')
    try:
        reset_mfa(args.email)
        print('Đã thu hồi phiên. Hãy đăng nhập lại và quét mã QR mới.')
    except subprocess.CalledProcessError:
        raise SystemExit('Không thể đặt lại MFA. Kiểm tra Docker và tài khoản quản trị.')
