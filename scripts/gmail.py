"""Configure Gmail SMTP locally, without passing credentials via command-line arguments."""
import getpass
import os
from pathlib import Path
import re
import smtplib
import ssl
import subprocess
import sys
import tempfile

root = Path(__file__).resolve().parents[1]
os.chdir(root)
env = root / ".env"
if not env.is_file() or not sys.stdin.isatty():
    sys.exit("Chạy trong Terminal tại máy có tệp .env của dự án.")
if not os.getenv("DOCKER_CONTEXT") and not os.getenv("DOCKER_HOST"):
    if subprocess.run(["docker","context","inspect","colima-mach"],stdout=subprocess.DEVNULL,stderr=subprocess.DEVNULL).returncode == 0:
        os.environ["DOCKER_CONTEXT"]="colima-mach"
config = {}
if sys.argv[1:] == ["--mailpit"]:
    config.update(HOST="mailpit", PORT="1025", AUTH="false", STARTTLS="false",
                  USERNAME="", PASSWORD="", FROM="no-reply@anhkhoi.test")
elif len(sys.argv) == 1:
    address = input("Email Gmail gửi OTP › ").strip()
    if not re.fullmatch(r"[a-zA-Z0-9._+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}", address):
        sys.exit("Email không hợp lệ.")
    secret = getpass.getpass("Mật khẩu ứng dụng Google (ẩn khi nhập) › ").replace(" ", "")
    if not re.fullmatch("[a-zA-Z0-9]{16}",secret):
        sys.exit("Cần mật khẩu ứng dụng gồm 16 ký tự.")
    try:
        with smtplib.SMTP("smtp.gmail.com",587,timeout=12) as smtp:
            smtp.starttls(context=ssl.create_default_context())
            smtp.login(address,secret)
    except (OSError,smtplib.SMTPException):
        sys.exit("Chưa đăng nhập được Gmail. Kiểm tra kết nối và mật khẩu ứng dụng. Cấu hình cũ vẫn giữ nguyên.")
    config.update(HOST="smtp.gmail.com",PORT="587",AUTH="true",STARTTLS="true",
                  USERNAME=address,PASSWORD=secret,FROM=address)
else:
    sys.exit("python3 scripts/gmail.py [--mailpit]")
values={"SMTP_"+k:v for k,v in config.items()}
if any(k in os.environ for k in values):
    sys.exit("Hãy bỏ các biến SMTP_* trùng trong Terminal trước khi chạy.")
original=env.read_text()
def save(text):
    with tempfile.NamedTemporaryFile("w",dir=root,prefix=".env.",delete=False) as f:
        f.write(text)
    os.replace(f.name,env)
lines=[s for s in original.splitlines() if s.split("=",1)[0].strip() not in values]
command=["docker","compose","up","-d","--no-deps","--force-recreate","identity-service","alertmanager"]
subprocess.run(["docker","compose","config","-q"],check=True)
save("\n".join(lines+[k+"="+v for k,v in values.items()])+"\n")
try:
    subprocess.run(command,check=True)
except (OSError, subprocess.CalledProcessError, KeyboardInterrupt):
    save(original)
    subprocess.run(command,check=False)
    sys.exit("Lỗi Docker. Đã khôi phục tệp .env.")
print("Đã cấu hình",config["HOST"],"cho dịch vụ tài khoản và Alertmanager.")
