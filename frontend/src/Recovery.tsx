import { useState, useEffect, useRef, type FormEvent } from "react";
import { Link, useLocation } from "react-router-dom";
import {
  ArrowLeft,
  ArrowRight,
  Check,
  CheckCircle2,
  Eye,
  EyeOff,
  LockKeyhole,
  Mail,
  RotateCw,
  ShieldCheck,
} from "lucide-react";
import { api, useShop } from "./api";

const titles = [
  "Quên mật khẩu?",
  "Xác thực email",
  "Đặt mật khẩu mới",
  "Đã đặt lại mật khẩu",
];
const actions = ["Gửi mã OTP", "Xác nhận mã", "Đặt lại mật khẩu"];
export function Recovery() {
  const { login } = useShop();
  const { state } = useLocation();
  const back = {
    pathname:
      ["/tai-khoan", "/don-hang"].includes(state?.from) ||
      /^\/don\/\d+$/.test(state?.from)
        ? state.from
        : "/tai-khoan",
    search: state?.search || "",
  };
  const [step, go] = useState(0),
    [email, write] = useState(""),
    [otp, code] = useState(""),
    [ticket, grant] = useState("");
  const [busy, wait] = useState(false),
    [error, fail] = useState(""),
    [show, reveal] = useState(false),
    [sent, setSent] = useState(0);
  const [now, tick] = useState(Date.now());
  const title = useRef<HTMLHeadingElement>(null);
  const seconds = Math.max(0, Math.ceil((sent + 60000 - now) / 1000));
  useEffect(() => {
    if (step !== 1 || !seconds) return;
    const timer = setInterval(() => tick(Date.now()), 1000);
    return () => clearInterval(timer);
  }, [step, sent, seconds > 0]);
  useEffect(() => {
    if (step) title.current?.focus();
  }, [step]);
  function start() {
    go(0);
    grant("");
    code("");
    fail("");
    reveal(false);
  }
  async function send() {
    if (busy) return;
    wait(true);
    fail("");
    try {
      await api("auth/recovery/request", "POST", { email: email.trim() });
      code("");
      tick(Date.now());
      setSent(Date.now());
      go(1);
    } catch (e) {
      fail((e as Error).message);
    } finally {
      wait(false);
    }
  }
  async function submit(e: FormEvent<HTMLFormElement>) {
    e.preventDefault();
    if (busy) return;
    if (step === 0) return send();
    const form = new FormData(e.currentTarget);
    wait(true);
    fail("");
    try {
      if (step === 1) {
        const result = await api("auth/recovery/verify", "POST", {
          email: email.trim(),
          otp,
        });
        grant(result.ticket);
        code("");
        go(2);
      } else if (step === 2) {
        const newPassword = String(form.get("newPassword"));
        if (newPassword !== form.get("repeat"))
          return fail("Mật khẩu xác nhận chưa khớp.");
        if (!newPassword.trim()) return fail("Vui lòng nhập mật khẩu mới.");
        await api("auth/recovery/reset", "POST", {
          email: email.trim(),
          ticket,
          newPassword,
        });
        grant("");
        reveal(false);
        login(null);
        go(3);
      }
    } catch (e) {
      fail((e as Error).message);
    } finally {
      wait(false);
    }
  }
  return (
    <div className="entry recover">
      <div className="entryart">
        <div>
          <span>
            <ShieldCheck size={19} />
            Anh Khôi
          </span>
          <h2>Khôi phục tài khoản</h2>
          <p>
            Để bảo vệ tài khoản, chỉ nhập mã xác thực tại đây. Đừng chia sẻ mã
            với bất kỳ ai.
          </p>
        </div>
      </div>
      <form className="panel entryform" onSubmit={submit}>
        <ol className="recoverytrack">
          {["Email", "Mã OTP", "Mật khẩu"].map((text, i) => (
            <li
              key={text}
              aria-current={step === i ? "step" : undefined}
              className={i <= step ? "active" : ""}
            >
              <b>{i < step ? <Check size={15} /> : i + 1}</b>
              {text}
            </li>
          ))}
        </ol>
        <div key={step}>
          {step === 3 && <CheckCircle2 className="recoverdone" size={47} />}
          <h1 ref={title} tabIndex={-1}>
            {titles[step]}
          </h1>
          {step === 0 && (
            <p>Nhập email bạn đã đăng ký tại Anh Khôi để nhận mã xác thực.</p>
          )}
          {step === 1 && (
            <p role="status">
              Nếu <b>{email}</b> đã đăng ký, bạn sẽ nhận được mã gồm 6 chữ số.
              Mã có hiệu lực trong 5 phút.
            </p>
          )}
          {step === 2 && (
            <p>
              Chọn mật khẩu mới từ 8 ký tự cho <b>{email}</b>.
            </p>
          )}
          {step === 3 && (
            <p>Hãy đăng nhập lại bằng mật khẩu mới để tiếp tục mua sắm.</p>
          )}
        </div>
        {step === 0 && (
          <label>
            Email đăng ký
            <span>
              <Mail />
              <input
                name="email"
                type="email"
                autoComplete="email"
                placeholder="ban@example.com"
                maxLength={150}
                value={email}
                onChange={(e) => write(e.target.value)}
                readOnly={busy}
                required
              />
            </span>
          </label>
        )}
        {step === 1 && (
          <label>
            Mã OTP
            <input
              className="otpinput"
              name="otp"
              type="text"
              inputMode="numeric"
              autoComplete="one-time-code"
              maxLength={6}
              pattern="[0-9]{6}"
              title="Nhập đủ 6 chữ số"
              value={otp}
              onChange={(e) => code(e.target.value.replace(/[^0-9]/g, ""))}
              readOnly={busy}
              placeholder="••••••"
              required
            />
          </label>
        )}
        {step === 2 &&
          ["newPassword", "repeat"].map((k, i) => (
            <div key={k}>
              <label htmlFor={k}>
                {i ? "Xác nhận mật khẩu" : "Mật khẩu mới"}
              </label>
              <span>
                <LockKeyhole />
                <input
                  name={k}
                  id={k}
                  type={show ? "text" : "password"}
                  autoComplete="new-password"
                  minLength={8}
                  maxLength={72}
                  readOnly={busy}
                  required
                  placeholder={i ? "Nhập lại mật khẩu" : "Từ 8 ký tự"}
                />
                {!i && (
                  <button
                    type="button"
                    aria-label={show ? "Ẩn mật khẩu" : "Hiện mật khẩu"}
                    onClick={() => reveal(!show)}
                  >
                    {show ? <EyeOff /> : <Eye />}
                  </button>
                )}
              </span>
            </div>
          ))}
        {error && <p role="alert">{error}</p>}
        {step < 3 ? (
          <button className="btn" disabled={busy}>
            {busy ? "Đang xử lý…" : actions[step]}
            <ArrowRight size={17} />
          </button>
        ) : (
          <Link className="btn" to={back} replace>
            Đăng nhập
            <ArrowRight size={17} />
          </Link>
        )}
        {step === 1 && (
          <div className="resend">
            <button
              className="link"
              disabled={busy || seconds > 0}
              type="button"
              onClick={send}
            >
              <RotateCw size={15} />
              {seconds ? "Gửi lại sau " + seconds + " giây" : "Gửi lại mã"}
            </button>
            <small>Kiểm tra cả thư rác. Tối đa 5 lần gửi trong một giờ.</small>
          </div>
        )}
        {step === 1 || step === 2 ? (
          <button
            type="button"
            className="link backauth"
            onClick={start}
            disabled={busy}
          >
            <ArrowLeft size={16} />
            {step === 1 ? "Đổi email" : "Yêu cầu mã mới"}
          </button>
        ) : (
          step === 0 && (
            <Link className="link backauth" to={back}>
              <ArrowLeft size={16} />
              Quay lại đăng nhập
            </Link>
          )
        )}
      </form>
    </div>
  );
}
