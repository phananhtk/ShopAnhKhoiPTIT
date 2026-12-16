import { Invoice, AdminInvoice } from "./Invoice";
import { AddressBook, Settings } from "./Settings";
import { MapPin, Pencil } from "lucide-react";
import { useState, useEffect, type ReactNode } from "react";
import { Link, useLocation, useNavigate } from "react-router-dom";
import {
  ArrowRight,
  RotateCw,
  ArrowLeft,
  ChevronRight,
  Heart,
  Eye,
  EyeOff,
  Mail,
  LockKeyhole,
  UserRound,
  LogOut,
  LayoutDashboard,
  ShoppingBag,
  PackageCheck,
  Package,
  Truck,
  RefreshCw,
  Search,
  ShieldCheck,
  Store,
} from "lucide-react";
import { api, useShop, useData, money, status, type Order } from "./api";

export function Auth({ register = false }: { register?: boolean }) {
  const { login } = useShop(),
    nav = useNavigate(),
    { pathname, search } = useLocation();
  const [error, fail] = useState(""),
    [busy, wait] = useState(false),
    [show, reveal] = useState(false);
  const [pending, promptOtp] = useState<{
    name: string;
    email: string;
    password: string;
  }>();
  const [sentAt, mark] = useState(0),
    [remaining, count] = useState(0);
  const [code, setCode] = useState("");
  useEffect(() => {
    if (!sentAt) return;
    const timer = setInterval(() => {
      const seconds = Math.max(
        0,
        Math.ceil((sentAt + 60000 - Date.now()) / 1000),
      );
      count(seconds);
      if (!seconds) clearInterval(timer);
    }, 500);
    return () => clearInterval(timer);
  }, [sentAt]);
  async function requestOtp(data: {
    name: string;
    email: string;
    password: string;
  }) {
    wait(true);
    fail("");
    try {
      await api("auth/register/request", "POST", { email: data.email });
      promptOtp(data);
      mark(Date.now());
      count(60);
      setCode("");
      reveal(false);
    } catch (e) {
      fail((e as Error).message);
    } finally {
      wait(false);
    }
  }
  const params = new URLSearchParams(search);
  const next = /^[0-9]+$/.test(params.get("review") || "")
    ? "/p/" + params.get("review")
    : params.has("checkout")
      ? "/thanh-toan"
      : params.has("cart")
        ? "/gio"
        : pathname === "/dang-ky"
          ? params.has("orders")
            ? "/don-hang"
            : "/tai-khoan"
          : pathname;
  const suffix = pathname === "/don-hang" ? "?orders" : search;
  return (
    <div className={pending ? "entry recover" : "entry"} key={pathname}>
      <div className="entryart">
        <div>
          <span>
            <ShoppingBag size={17} /> Anh Khôi
          </span>
          <h2>
            {register
              ? "Một tài khoản cho mọi lần mua sắm"
              : "Chào mừng bạn trở lại!"}
          </h2>
          <p>
            Theo dõi đơn hàng, xem lại sản phẩm đã mua và chia sẻ đánh giá của
            bạn.
          </p>
        </div>
      </div>
      {register && pending ? (
        <form
          className="panel entryform"
          onSubmit={async (e) => {
            e.preventDefault();
            if (busy) return;
            wait(true);
            fail("");
            try {
              const session = await api("auth/register", "POST", {
                ...pending,
                otp: code,
              });
              login(session);
              nav(next, { replace: true });
            } catch (e) {
              fail((e as Error).message);
            } finally {
              wait(false);
            }
          }}
        >
          <ol className="recoverytrack">
            <li className="active">
              <b>1</b>Thông tin
            </li>
            <li className="active" aria-current="step">
              <b>2</b>Xác thực email
            </li>
          </ol>
          <div>
            <h1>Xác thực email</h1>
            <p role="status">
              Nhập mã gồm 6 chữ số gửi đến <b>{pending.email}</b> để hoàn tất
              đăng ký. Mã có hiệu lực trong 5 phút.
            </p>
          </div>
          <label>
            Mã OTP
            <input
              autoFocus
              className="otpinput"
              name="otp"
              type="text"
              inputMode="numeric"
              autoComplete="one-time-code"
              pattern="[0-9]{6}"
              maxLength={6}
              value={code}
              onChange={(e) => setCode(e.target.value.replace(/[^0-9]/g, ""))}
              required
              placeholder="••••••"
            />
          </label>
          {error && <p role="alert">{error}</p>}
          <button className="btn" disabled={busy}>
            {busy ? "Đang xử lý…" : "Xác nhận đăng ký"}
            <ArrowRight size={17} />
          </button>
          <div className="resend">
            <button
              className="link"
              disabled={busy || remaining > 0}
              type="button"
              onClick={() => requestOtp(pending)}
            >
              <RotateCw size={15} />
              {remaining ? "Gửi lại sau " + remaining + " giây" : "Gửi lại mã"}
            </button>
            <small>Kiểm tra cả thư rác. Tối đa 5 lần gửi trong một giờ.</small>
          </div>
          <button
            disabled={busy}
            className="link backauth"
            type="button"
            onClick={() => {
              promptOtp(undefined);
              fail("");
              setCode("");
              mark(0);
            }}
          >
            <ArrowLeft size={16} />
            Sửa thông tin đăng ký
          </button>
        </form>
      ) : (
        <form
          className="panel entryform"
          onSubmit={async (e) => {
            e.preventDefault();
            const f = new FormData(e.currentTarget);
            const name = String(f.get("name") || "").trim(),
              password = String(f.get("password"));
            if (register && !name) return fail("Vui lòng nhập họ tên.");
            if (register && password !== f.get("repeat"))
              return fail("Mật khẩu xác nhận chưa khớp.");
            if (register) {
              if (
                !password.trim() ||
                new TextEncoder().encode(password).length > 72
              )
                return fail(
                  "Mật khẩu không được chỉ chứa khoảng trắng hoặc dài quá 72 byte.",
                );
              return requestOtp({
                name,
                password,
                email: String(f.get("email")).trim(),
              });
            }
            wait(true);
            fail("");
            try {
              const s = await api("auth/login", "POST", {
                email: f.get("email"),
                password,
              });
              login(s);
              nav(next, { replace: true });
            } catch (e) {
              fail((e as Error).message);
            } finally {
              wait(false);
            }
          }}
        >
          <div>
            {params.has("changed") && (
              <div className="saved" role="status">
                Đã đổi mật khẩu. Vui lòng đăng nhập lại.
              </div>
            )}
            <h1>{register ? "Tạo tài khoản" : "Đăng nhập"}</h1>
            <p>
              {params.has("checkout")
                ? "Tiếp tục để hoàn tất đơn hàng của bạn."
                : register
                  ? "Đăng ký thành viên Anh Khôi."
                  : "Sử dụng email đã đăng ký tại Anh Khôi."}
            </p>
          </div>
          {register && (
            <label>
              Họ và tên
              <span>
                <UserRound />
                <input
                  name="name"
                  autoComplete="name"
                  maxLength={80}
                  required
                  placeholder="Nguyễn Minh Anh"
                />
              </span>
            </label>
          )}
          <label>
            Email
            <span>
              <Mail />
              <input
                type="email"
                name="email"
                autoComplete="email"
                maxLength={150}
                required
                placeholder="ban@example.com"
              />
            </span>
          </label>
          {(register ? ["password", "repeat"] : ["password"]).map((k, i) => (
            <div key={k}>
              <label htmlFor={k}>{i ? "Xác nhận mật khẩu" : "Mật khẩu"}</label>
              <span>
                <LockKeyhole />
                <input
                  id={k}
                  name={k}
                  type={show ? "text" : "password"}
                  minLength={8}
                  maxLength={72}
                  required
                  autoComplete={register ? "new-password" : "current-password"}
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
          {!register && (
            <Link
              className="link forgot"
              to="/quen-mat-khau"
              state={{ from: pathname, search }}
            >
              Quên mật khẩu?
            </Link>
          )}
          {error && <p role="alert">{error}</p>}
          <button className="btn" disabled={busy}>
            {busy ? "Đang xử lý…" : register ? "Gửi mã OTP" : "Đăng nhập"}
            <ArrowRight size={17} />
          </button>
          <div className="entryswitch">
            {register ? "Đã có tài khoản? " : "Chưa có tài khoản? "}
            <Link
              onClick={() => {
                fail("");
                reveal(false);
              }}
              to={
                (register
                  ? params.has("orders")
                    ? "/don-hang"
                    : "/tai-khoan"
                  : "/dang-ky") + suffix
              }
            >
              {register ? "Đăng nhập" : "Đăng ký"}
            </Link>
          </div>
        </form>
      )}
    </div>
  );
}
export function Workspace({
  title,
  nav,
  children,
}: {
  title: string;
  nav: ReactNode;
  children: ReactNode;
}) {
  const { session, login } = useShop(),
    user = session!.user;
  return (
    <div className="workspace">
      <div className="trail">
        <Link to="/">Trang chủ</Link> / <b>{title}</b>
      </div>
      <div className="desk">
        <aside className="rail">
          <div className="identity">
            <b>
              {user.name
                .trim()
                .split(/\s+/)
                .slice(-2)
                .map((x) => x[0])
                .join("")
                .toUpperCase()}
            </b>
            <div>
              <h3>{user.name}</h3>
              <small>
                {user.role === "ADMIN" ? "Quản trị viên" : "Thành viên"}
              </small>
            </div>
          </div>
          <nav>{nav}</nav>
          <button className="signout" onClick={() => login(null)}>
            <LogOut />
            Đăng xuất
          </button>
        </aside>
        <div className="workbody">{children}</div>
      </div>
    </div>
  );
}
export function Heading({
  title,
  reload,
}: {
  title: string;
  reload: () => void;
}) {
  return (
    <div className="worktitle">
      <h1>{title}</h1>
      <button className="link" onClick={reload}>
        <RefreshCw size={16} />
        Cập nhật
      </button>
    </div>
  );
}
type Summary = { resend_key?: string; history?: string } & Omit<Order, "items"> &
  Partial<Pick<Order, "items">>;
export function Metrics({
  orders,
  admin = false,
}: {
  orders: Summary[];
  admin?: boolean;
}) {
  return (
    <div className="metrics">
      {[ShoppingBag, Package, Truck, PackageCheck].map((Icon, i) => (
        <div key={i}>
          <Icon />
          <div>
            <small>
              {
                [
                  "Tổng đơn hàng",
                  admin ? "Chờ xác nhận" : "Đã đặt",
                  "Đã xác nhận",
                  "Hoàn tất",
                ][i]
              }
            </small>
            <b>
              {i
                ? orders.filter((o) => o.status === Object.keys(status)[i - 1])
                    .length
                : orders.length}
            </b>
          </div>
        </div>
      ))}
    </div>
  );
}
export function Finder({
  value,
  change,
  hint,
}: {
  value: string;
  change: (v: string) => void;
  hint: string;
}) {
  return (
    <label className="worksearch">
      <Search size={18} />
      <input
        type="search"
        aria-label={hint}
        placeholder={hint}
        value={value}
        onChange={(e) => change(e.target.value)}
      />
    </label>
  );
}
export function matches(source: string, q: string) {
  const norm = (v: string) =>
    v
      .toLowerCase()
      .normalize("NFD")
      .replace(/[\u0300-\u036f]/g, "")
      .replace(/đ/g, "d");
  return norm(source).includes(norm(q.trim()));
}
export function Orders({
  orders,
  send,
  recent = false,
  busy = false,
}: {
  orders: Summary[];
  send?: (path: string, body: unknown) => void;
  recent?: boolean;
  busy?: boolean;
}) {
  const [filter, set] = useState(""),
    [query, search] = useState(""),
    [limit, more] = useState(10);
  const rows = orders.filter(
    (o) =>
      (!filter || o.status === filter) &&
      matches(
        "#" +
          o.id +
          " " +
          o.recipient +
          " " +
          o.phone +
          " " +
          (o.items ?? []).map((i) => i.name + " " + i.sku).join(" "),
        query,
      ),
  );
  return (
    <div className="records">
      {recent ? (
        <div className="worktitle">
          <h3>Đơn hàng gần đây</h3>
          <Link className="link" to="/don-hang">
            Xem tất cả <ChevronRight size={16} />
          </Link>
        </div>
      ) : (
        <div className="recordtools">
          <Finder
            value={query}
            change={(v) => {
              search(v);
              more(10);
            }}
            hint={
              send
                ? "Mã đơn, khách hàng, SĐT, sản phẩm"
                : "Mã đơn, người nhận, SĐT"
            }
          />
          <select
            aria-label="Trạng thái đơn"
            value={filter}
            onChange={(e) => {
              set(e.target.value);
              more(10);
            }}
          >
            <option value="">Tất cả trạng thái</option>
            {Object.entries(status).map(([v, s]) => (
              <option key={v} value={v}>
                {s}
              </option>
            ))}
          </select>
        </div>
      )}
      {!rows.length && (
        <div className="workempty">
          <ShoppingBag />
          <h3>
            {orders.length ? "Không tìm thấy đơn phù hợp" : "Chưa có đơn hàng"}
          </h3>
          {orders.length ? (
            <button
              className="link"
              onClick={() => {
                search("");
                set("");
              }}
            >
              Xóa bộ lọc
            </button>
          ) : (
            !send && (
              <Link to="/shop" className="btn">
                Khám phá sản phẩm
              </Link>
            )
          )}
        </div>
      )}
      {rows.slice(0, recent ? 3 : limit).map((o) => {
        const date = new Date(o.created_at).toLocaleDateString("vi-VN", {
          day: "2-digit",
          month: "2-digit",
          year: "numeric",
        });
        const badge = (
          <span className={"orderbadge " + o.status}>{status[o.status]}</span>
        );
        return import.meta.env.MODE === "admin" && send ? (
          <div key={o.id} className="row management">
            <details>
              <summary>
                <b>
                  #{o.id} · {o.recipient}
                </b>
                <small>
                  {date} · {o.phone}
                </small>
              </summary>
              <p>{o.address}</p>
              {o.history && (
                <p>Nhật ký đơn hàng · {o.history.split(",").map(stage => status[stage]).join(" → ")}</p>
              )}
              {(o.items ?? []).map((i) => (
                <p key={i.sku}>
                  {i.sku} · {i.name} × {i.quantity} · {money(i.price)}
                </p>
              ))}
            </details>
            <strong>{money(o.total)}</strong>
            {badge}
            <div>
              {o.status !== "COMPLETED" && (
                <button
                  className="btn"
                  disabled={busy}
                  onClick={() =>
                    send("orders/" + o.id, {
                      status: o.status === "PLACED" ? "CONFIRMED" : "COMPLETED",
                    })
                  }
                >
                  {o.status === "PLACED" ? "Xác nhận" : "Hoàn tất"}
                </button>
              )}
            </div>
            <AdminInvoice
              id={o.id}
              stage={o.status}
              recipient={o.recipient}
              total={o.total}
              lastKey={o.resend_key}
            />
          </div>
        ) : (
          <div key={o.id} className="orderwithpdf">
            <Link className="orderlink" to={"/don/" + o.id}>
              <Package />
              <div>
                <b>
                  Đơn #{o.id} · {date}
                </b>
                <small>
                  {o.recipient} · {o.address}
                </small>
              </div>
              {badge}
              <strong>{money(o.total)}</strong>
              <ChevronRight size={17} />
            </Link>
            <Invoice id={o.id} />
          </div>
        );
      })}
      {!recent && rows.length > limit && (
        <button className="link showorders" onClick={() => more(limit + 10)}>
          Xem thêm đơn hàng
        </button>
      )}
    </div>
  );
}
export function Account({ history = false }: { history?: boolean }) {
  const { session } = useShop(),
    user = session!.user,
    { data, waiting, reload } = useData<Summary[]>("orders");
  const { search } = useLocation();
  const params = new URLSearchParams(search);
  const section = history ? "" : params.get("section");
  const book = section === "addresses",
    password = section === "password",
    editing = section === "edit";
  const profile = !history && !book && !password && !editing;
  const title = book
    ? "Sổ địa chỉ"
    : password
      ? "Đổi mật khẩu"
      : editing
        ? "Chỉnh sửa hồ sơ"
        : history
          ? "Đơn hàng của tôi"
          : "Tài khoản của tôi";
  return (
    <Workspace
      title={title}
      nav={
        <>
          <Link
            aria-current={profile || editing ? "page" : undefined}
            to="/tai-khoan"
          >
            <UserRound />
            Hồ sơ cá nhân
          </Link>
          <Link aria-current={history ? "page" : undefined} to="/don-hang">
            <ShoppingBag />
            Lịch sử đơn hàng
          </Link>
          <Link
            aria-current={book ? "page" : undefined}
            to="/tai-khoan?section=addresses"
          >
            <MapPin />
            Sổ địa chỉ
          </Link>
          <Link
            aria-current={password ? "page" : undefined}
            to="/tai-khoan?section=password"
          >
            <LockKeyhole />
            Đổi mật khẩu
          </Link>
          <Link to="/yeu-thich">
            <Heart />
            Yêu thích
          </Link>
          <Link to="/shop">
            <Store />
            Cửa hàng
          </Link>
        </>
      }
    >
      {book || editing || password ? (
        <>
          <div className="worktitle">
            <h1>{title}</h1>
          </div>
          {book ? (
            <AddressBook checkout={params.has("return")} />
          ) : (
            <Settings key={section} password={password} />
          )}
        </>
      ) : (
        <>
          <Heading title={title} reload={reload} />
          {profile && params.has("saved") && (
            <div role="status" className="saved">
              Đã cập nhật hồ sơ.
            </div>
          )}
          {!history && (
            <div className="bio">
              <div>
                <small>Họ và tên</small>
                <b>{user.name}</b>
              </div>
              <div>
                <small>Email</small>
                <b>{user.email}</b>
              </div>
              <div>
                <small>Điện thoại</small>
                <b>{user.phone || "Chưa cập nhật"}</b>
              </div>
              <div>
                <small>Loại tài khoản</small>
                <b>{user.role === "ADMIN" ? "Quản trị viên" : "Khách hàng"}</b>
              </div>
            </div>
          )}
          {profile && (
            <div className="profiletools">
              <Link className="btn" to="/tai-khoan?section=edit">
                <Pencil size={16} />
                Chỉnh sửa hồ sơ
              </Link>
              <Link className="link" to="/tai-khoan?section=addresses">
                <MapPin size={16} />
                Sổ địa chỉ
              </Link>
              <Link className="link" to="/tai-khoan?section=password">
                <LockKeyhole size={16} />
                Đổi mật khẩu
              </Link>
            </div>
          )}
          {waiting}
          {data && (
            <>
              <Metrics orders={data} />
              <Orders orders={data} recent={!history} />
            </>
          )}
        </>
      )}
    </Workspace>
  );
}
