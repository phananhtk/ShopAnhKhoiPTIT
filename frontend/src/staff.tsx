import Audit from "./Audit";
import { QRCodeSVG } from "qrcode.react";
import { useEffect, useState } from "react";
import { createRoot } from "react-dom/client";
import {
  BrowserRouter,
  Routes,
  Route,
  Link,
  useLocation,
  useNavigate,
} from "react-router-dom";
import {
  AudioLines,
  LockKeyhole,
  Mail,
  ShieldCheck,
  ArrowRight,
  ArrowLeft,
} from "lucide-react";
import "@fontsource/be-vietnam-pro/400.css";
import "@fontsource/be-vietnam-pro/600.css";
import "@fontsource/be-vietnam-pro/700.css";
import "./style.css";
import "./shopping.css";
import "./account.css";
import "./staff.css";
import { shop, api, useData, type Session, type Label } from "./api";
import Admin from "./Admin";
import { Workspace } from "./Account";
import { Settings } from "./Settings";

function Portal({ session, logout }: { session: Session; logout: () => void }) {
  const cats = useData<Label[]>("categories"),
    brands = useData<Label[]>("brands");
  return (
    <shop.Provider
      value={{
        session,
        login: logout,
        cart: [],
        save() {},
        add() {},
        categories: cats.data ?? [],
        brands: brands.data ?? [],
        refresh() {
          cats.reload();
          brands.reload();
        },
      }}
    >
      {cats.error && cats.waiting}
      {brands.error && brands.waiting}
      <Routes>
        <Route path="/nhat-ky" element={<Audit />} />
        <Route
          path="/mat-khau"
          element={
            <Workspace
              title="Đổi mật khẩu"
              nav={
                <Link to="/">
                  <ArrowLeft />
                  Quản trị cửa hàng
                </Link>
              }
            >
              <h1 className="text-2xl font-bold mb-5">Đổi mật khẩu</h1>
              <Settings password />
            </Workspace>
          }
        />
        <Route path="*" element={<Admin />} />
      </Routes>
    </shop.Provider>
  );
}

type Challenge = {
  challenge: string;
  secret?: string;
  email?: string;
};
function Staff() {
  const [proof, stage] = useState<Challenge | null>(null);
  useEffect(() => {
    if (!proof) return;
    const timer = setTimeout(() => {
      stage(null);
      notify("Đã hết 5 phút. Hãy đăng nhập lại.");
    }, 300000);
    return () => clearTimeout(timer);
  }, [proof?.challenge]);
  const [session, setSession] = useState<Session | null>(null),
    [busy, wait] = useState(!!sessionStorage.staffToken),
    [message, notify] = useState("");
  const nav = useNavigate(),
    location = useLocation();
  function logout() {
    if (sessionStorage.staffToken)
      void api("staff/logout", "POST").catch(() =>
        notify(
          "Đã xóa phiên trên máy. Chưa xác nhận được việc thu hồi ở máy chủ.",
        ),
      );
    sessionStorage.removeItem("staffToken");
    setSession(null);
    notify("");
    nav("/", { replace: true });
  }
  useEffect(() => {
    const expire = () => {
      sessionStorage.removeItem("staffToken");
      logout();
      notify("Phiên quản trị đã hết hạn. Vui lòng đăng nhập lại.");
    };
    window.addEventListener("staff-expired", expire);
    const token = sessionStorage.getItem("staffToken");
    if (token)
      api("staff/session")
        .then((user) => {
          if (sessionStorage.staffToken === token) setSession({ token, user });
        })
        .catch(() => {
          if (sessionStorage.staffToken === token) expire();
        })
        .finally(() => wait(false));
    return () => window.removeEventListener("staff-expired", expire);
  }, []);
  useEffect(() => {
    if (!session) return;
    const seconds = JSON.parse(
      atob(
        session.token.split(".")[1].replaceAll("-", "+").replaceAll("_", "/"),
      ),
    ).exp;
    const timer = setTimeout(
      () => window.dispatchEvent(new Event("staff-expired")),
      seconds * 1000 - Date.now(),
    );
    return () => clearTimeout(timer);
  }, [session]);
  return (
    <div className="staffSite">
      <div className="staffHead">
        <div className="wrap">
          <Link to="/" className="brand">
            <i>
              <AudioLines size={28} strokeWidth={3} />
            </i>
            Anh Khôi<span>.</span>
          </Link>
          <strong>
            <ShieldCheck size={18} />
            Nội bộ
          </strong>
        </div>
      </div>
      <main className="wrap">
        {session ? (
          <Portal session={session} logout={logout} />
        ) : (
          <div className="staffEntry">
            <form
              key={proof ? "verify" : "login"}
              className="entry entryform panel"
              onSubmit={async (e) => {
                e.preventDefault();
                const data = new FormData(e.currentTarget);
                wait(true);
                notify("");
                try {
                  if (!proof) {
                    stage(
                      await api("staff/login", "POST", {
                        email: data.get("email"),
                        password: data.get("password"),
                      }),
                    );
                    return;
                  }
                  const body = {
                    challenge: proof.challenge,
                    code: String(data.get("code")).trim(),
                  };
                  const next: Session = await api("staff/verify", "POST", body);
                  stage(null);
                  if (next.user.role !== "ADMIN")
                    throw Error("Tài khoản không có quyền quản trị.");
                  sessionStorage.setItem("staffToken", next.token);
                  setSession(next);
                  nav("/", { replace: true });
                } catch (err) {
                  notify((err as Error).message);
                } finally {
                  wait(false);
                }
              }}
            >
              <div>
                <div className="staffIcon">
                  <ShieldCheck size={34} />
                </div>
                <h1>
                  {proof ? "Xác thực hai bước" : "Đăng nhập quản trị"}
                </h1>
                <p>
                  {proof?.secret
                    ? "Quét mã QR bằng Google Authenticator hoặc Microsoft Authenticator, sau đó nhập mã 6 chữ số."
                    : proof
                      ? "Mở ứng dụng Authenticator và nhập mã hiện tại của Anh Khôi."
                      : "Dành cho nhân viên quản lý cửa hàng Anh Khôi."}
                </p>
              </div>
              {proof ? (
                <>
                  {proof.secret && (
                    <div className="staffQr">
                      <QRCodeSVG
                        size={182}
                        marginSize={4}
                        value={
                          "otpauth://totp/Anh%20Kh%C3%B4i:" +
                          encodeURIComponent(proof.email!) +
                          "?issuer=Anh%20Kh%C3%B4i&secret=" +
                          proof.secret +
                          "&algorithm=SHA1&digits=6&period=30"
                        }
                      />
                      <details>
                        <summary>Nhập khóa thủ công</summary>
                        <code>{proof.secret}</code>
                      </details>
                    </div>
                  )}
                  <label>
                    Mã xác thực
                    <span>
                      <LockKeyhole />
                      <input
                        autoFocus
                        name="code"
                        type="text"
                        inputMode="numeric"
                        autoComplete="one-time-code"
                        maxLength={6}
                        pattern="[0-9]{6}"
                        placeholder="000000"
                        required
                      />
                    </span>
                  </label>
                </>
              ) : (
                <>
                  <label>
                    Email quản trị
                    <span>
                      <Mail />
                      <input
                        autoComplete="username"
                        name="email"
                        type="email"
                        placeholder="Email của bạn"
                        required
                      />
                    </span>
                  </label>
                  <label>
                    Mật khẩu
                    <span>
                      <LockKeyhole />
                      <input
                        autoComplete="current-password"
                        name="password"
                        type="password"
                        minLength={8}
                        maxLength={72}
                        placeholder="Nhập mật khẩu"
                        required
                      />
                    </span>
                  </label>
                </>
              )}
              {!proof && location.search === "?changed" && (
                <p>Đã đổi mật khẩu. Hãy đăng nhập lại.</p>
              )}
              {message && <p role="alert">{message}</p>}
              <button className="btn" disabled={busy}>
                {busy
                  ? "Đang xác thực…"
                  : proof
                    ? "Xác nhận"
                    : "Đăng nhập"}
                <ArrowRight size={18} />
              </button>
              {proof && (
                <button
                  type="button"
                  disabled={busy}
                  className="link"
                  onClick={() => {
                    stage(null);
                    notify("");
                  }}
                >
                  Quay lại đăng nhập
                </button>
              )}
            </form>
          </div>
        )}
      </main>
    </div>
  );
}
createRoot(document.getElementById("root")!).render(
  <BrowserRouter>
    <Staff />
  </BrowserRouter>,
);
