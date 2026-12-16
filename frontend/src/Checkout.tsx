import { Invoice } from "./Invoice";
import { ShippingPicker } from "./Settings";
import { useEffect, useState, type FormEvent } from "react";
import { Link, useLocation, useNavigate, useParams } from "react-router-dom";
import {
  ArrowLeft,
  ArrowRight,
  Banknote,
  Check,
  CheckCircle2,
  LockKeyhole,
  MapPin,
  ShoppingCart,
  Truck,
  UserRound,
  X,
} from "lucide-react";
import {
  api,
  money,
  Photo,
  status,
  useData,
  useShop,
  type Line,
  type Order,
  type Product,
} from "./api";
import { Card, Qty } from "./Store";

function Steps({ step }: { step: number }) {
  return (
    <div className="steps" aria-label="Các bước mua hàng">
      {["Giỏ hàng", "Thanh toán", "Hoàn tất"].map((t, i) => (
        <span key={t} aria-current={i === step ? "step" : undefined}>
          {i > 0 && <ArrowRight />}
          {step === 1 && i === 0 ? <Link to="/gio">{t}</Link> : <b>{t}</b>}
        </span>
      ))}
    </div>
  );
}
function Suggestions() {
  const { cart } = useShop(),
    { data } = useData<{ items: Product[] }>("products?size=30");
  const items = data?.items
    .filter((p) => !cart.some((c) => c.id === p.id))
    .slice(0, 6);
  return items?.length ? (
    <section className="shelf">
      <h2 className="mb-6">Có thể bạn cũng thích</h2>
      <div className="goods">
        {items.map((p) => (
          <Card key={p.id} p={p} />
        ))}
      </div>
    </section>
  ) : null;
}
function Totals({ items }: { items: Line[] }) {
  const total = items.reduce((sum, i) => sum + i.quantity * i.price, 0);
  const discount = items.reduce(
    (sum, i) => sum + i.quantity * ((i.list_price || i.price) - i.price),
    0,
  );
  return (
    <div className="totals">
      <div>
        <b>Tạm tính</b>
        <span>{money(total + discount)}</span>
      </div>
      {discount > 0 && (
        <div>
          <b>Giảm giá sản phẩm</b>
          <strong>−{money(discount)}</strong>
        </div>
      )}
      <div>
        <b>Vận chuyển</b>
        <span>Miễn phí</span>
      </div>
      <div className="due">
        <b>Tổng thanh toán</b>
        <strong>{money(total)}</strong>
      </div>
    </div>
  );
}
function Lines({
  items,
  stock,
  compact = false,
  locked = false,
}: {
  items: Line[];
  stock: Record<number, number>;
  compact?: boolean;
  locked?: boolean;
}) {
  const { save } = useShop();
  function update(id: number, n: number) {
    save(
      items
        .map((p) => (p.id === id ? { ...p, quantity: n } : p))
        .filter((p) => p.quantity > 0),
    );
  }
  return (
    <div className={"orderlines" + (compact ? " compact" : "")}>
      <div className="basketrow labels">
        <span>Sản phẩm</span>
        {!compact && (
          <>
            <span>Đơn giá</span>
            <span>Số lượng</span>
          </>
        )}
        <span>Thành tiền</span>
      </div>
      {items.map((p) => (
        <div className="basketrow" key={p.id}>
          <button
            disabled={locked}
            type="button"
            aria-label={"Xóa " + p.name}
            onClick={() => update(p.id, 0)}
          >
            <X size={17} />
          </button>
          <Link to={"/p/" + p.id} className="lineimage">
            <Photo p={p} />
          </Link>
          <div className="linename">
            <Link to={"/p/" + p.id}>{p.name}</Link>
            <small>
              {p.brand} / {p.sku}
            </small>
            {p.quantity > stock[p.id] && (
              <small className="shortage">
                {stock[p.id]
                  ? "Chỉ còn " + stock[p.id] + " sản phẩm"
                  : "Không còn hàng"}
              </small>
            )}
          </div>
          {!compact && (
            <div className="unit">
              {!!p.percent && <del>{money(p.list_price)}</del>}
              {money(p.price)}
            </div>
          )}
          <fieldset disabled={locked}>
            <Qty
              n={p.quantity}
              max={Math.min(20, stock[p.id] ?? 20)}
              set={(n) => update(p.id, n)}
            />
          </fieldset>
          <strong>{money(p.price * p.quantity)}</strong>
        </div>
      ))}
    </div>
  );
}

async function currentItems(cart: Line[]) {
  return Promise.all(
    cart.map(async (item) => {
      const [p, s] = await Promise.all([
        api("products/" + item.id).catch((e) => {
          if (e.message === "Sản phẩm không còn bán") return null;
          throw e;
        }),
        api("stock/" + item.id),
      ]);
      return {
        item: { ...(p || item), quantity: item.quantity } as Line,
        available: p ? s.quantity : 0,
      };
    }),
  );
}

export function Basket({ checkout = false }: { checkout?: boolean }) {
  const { session, cart, save } = useShop(),
    nav = useNavigate();
  const [error, fail] = useState(""),
    [busy, wait] = useState(false),
    [rev, retry] = useState(0);
  const [stock, setStock] = useState<Record<number, number>>({}),
    [changed, notice] = useState(false);
  const ids = cart.map((i) => [i.id, i.quantity].join(":")).join(",");
  useEffect(() => {
    let live = true;
    fail("");
    currentItems(cart)
      .then((rows) => {
        if (!live) return;
        setStock(Object.fromEntries(rows.map((r) => [r.item.id, r.available])));
        const fresh = rows.map((r) => r.item);
        if (
          fresh.some(
            (p, i) =>
              p.price !== cart[i].price ||
              p.name !== cart[i].name ||
              p.list_price !== cart[i].list_price,
          )
        ) {
          notice(true);
          save(fresh);
        }
      })
      .catch((e) => live && fail(e.message));
    return () => {
      live = false;
    };
  }, [ids, rev]);
  const ready = cart.every((i) => stock[i.id] !== undefined);
  const shortage = cart.some((p) => stock[p.id] < p.quantity);
  async function submit(e: FormEvent<HTMLFormElement>) {
    e.preventDefault();
    if (!session || busy || shortage || !ready) return;
    const form = new FormData(e.currentTarget);
    if (!form.has("recipient")) {
      fail("Đang tải địa chỉ. Vui lòng đợi trong giây lát.");
      return;
    }
    const payload = {
      recipient: String(form.get("recipient")).trim(),
      phone: String(form.get("phone")).trim(),
      address: ["address", "ward", "city"]
        .map((k) => String(form.get(k)).trim())
        .filter(Boolean)
        .join(", "),
      items: cart.map((i) => ({ productId: i.id, quantity: i.quantity })),
    };
    if (
      !payload.recipient ||
      !String(form.get("address")).trim() ||
      payload.address.length > 300
    ) {
      fail("Kiểm tra họ tên và địa chỉ nhận hàng (tối đa 300 ký tự).");
      return;
    }
    const signature = JSON.stringify([session.user.id, payload]);
    const key =
      sessionStorage.signature === signature
        ? sessionStorage.keyCOD
        : crypto.randomUUID();
    wait(true);
    fail("");
    try {
      if (sessionStorage.signature !== signature) {
        const updated = await currentItems(cart);
        setStock(
          Object.fromEntries(updated.map((r) => [r.item.id, r.available])),
        );
        if (updated.some((r, i) => r.item.price !== cart[i].price)) {
          save(updated.map((r) => r.item));
          notice(true);
          fail("Giá đã thay đổi. Vui lòng kiểm tra tổng tiền và xác nhận lại.");
          return;
        }
        if (updated.some((r) => r.item.quantity > r.available)) return;
      }
      sessionStorage.keyCOD = key;
      sessionStorage.signature = signature;
      const order = await api("orders", "POST", payload, key);
      sessionStorage.removeItem("signature");
      sessionStorage.removeItem("keyCOD");
      save([]);
      nav("/don/" + order.id, { replace: true, state: { placed: true } });
    } catch (e) {
      fail((e as Error).message);
    } finally {
      wait(false);
    }
  }
  if (!cart.length)
    return (
      <>
        <div className="blank basketempty">
          <ShoppingCart strokeWidth={1.4} />
          <h1>Giỏ hàng của bạn đang trống</h1>
          <p>
            Khám phá các thiết bị tại Anh Khôi và thêm sản phẩm bạn thích vào
            giỏ.
          </p>
          <Link to="/shop" className="btn">
            Quay lại cửa hàng
          </Link>
        </div>
        <Suggestions />
      </>
    );
  const alerts = (
    <>
      {changed && (
        <p className="notice">
          Đã cập nhật giá và thông tin sản phẩm theo cửa hàng.
        </p>
      )}
      {shortage && (
        <p role="alert">
          Một số sản phẩm không đủ hàng. Hãy giảm số lượng hoặc xóa sản phẩm.
        </p>
      )}
      {error && (
        <p role="alert">
          {error}{" "}
          <button type="button" className="link" onClick={() => retry(rev + 1)}>
            Kiểm tra lại
          </button>
        </p>
      )}
    </>
  );
  const disabled = busy || !ready || shortage;
  return (
    <>
      <Steps step={checkout ? 1 : 0} />
      {checkout ? (
        <form className="orderlayout checkout" onSubmit={submit}>
          <div className="orderleft">
            <section className="sheet shipping">
              <h2>Thông tin giao hàng</h2>
              {session ? (
                <>
                  <div className="customer">
                    <UserRound size={18} />
                    {session.user.email}
                  </div>
                  <ShippingPicker busy={busy} />
                </>
              ) : (
                <div className="signin">
                  <p>
                    Đăng nhập để điền địa chỉ giao hàng và theo dõi đơn mua.
                  </p>
                  <Link to="/tai-khoan?checkout" className="btn">
                    Đăng nhập để đặt hàng
                  </Link>
                </div>
              )}
            </section>
            <section className="sheet">
              <h2>Phương thức thanh toán</h2>
              <div className="method">
                <Banknote />
                <div>
                  <b>Thanh toán khi nhận hàng (COD)</b>
                  <p>Trả tiền mặt cho nhân viên giao hàng khi nhận sản phẩm.</p>
                </div>
                <CheckCircle2 />
              </div>
            </section>
          </div>
          <section className="sheet summary">
            <h2>Đơn hàng của bạn</h2>
            <Lines items={cart} stock={stock} compact locked={busy} />
            <Totals items={cart} />
            {alerts}
            {session ? (
              <button type="submit" className="btn wide" disabled={disabled}>
                {busy ? "Đang đặt hàng…" : "Đặt hàng COD"}
                <ArrowRight size={18} />
              </button>
            ) : (
              <Link className="btn wide" to="/tai-khoan?checkout">
                Đăng nhập để tiếp tục
              </Link>
            )}
            <small className="fineprint">
              <LockKeyhole size={15} />
              Đơn hàng mô phỏng, không thu tiền thực tế.
            </small>
          </section>
        </form>
      ) : (
        <>
          <div className="orderlayout">
            <div className="orderleft">
              <div className="sheet shipped">
                <Truck />
                <div>
                  <b>Đơn hàng được miễn phí vận chuyển</b>
                  <div className="meter" />
                </div>
                <CheckCircle2 />
              </div>
              <section className="sheet">
                <Lines items={cart} stock={stock} />
                <div className="returnshop">
                  <Link to="/shop">
                    <ArrowLeft size={17} /> Tiếp tục mua sắm
                  </Link>
                  <Link to="/shop?deals=true">Xem khuyến mãi</Link>
                </div>
              </section>
            </div>
            <section className="sheet summary">
              <h2>Tổng giỏ hàng</h2>
              <Totals items={cart} />
              {alerts}
              <button
                className="btn wide"
                disabled={disabled}
                onClick={() => nav("/thanh-toan")}
              >
                Tiến hành thanh toán <ArrowRight size={18} />
              </button>
              <small className="fineprint">
                <Banknote size={17} />
                Thanh toán khi nhận hàng
              </small>
            </section>
          </div>
          <Suggestions />
        </>
      )}
    </>
  );
}
export function Receipt() {
  const { id } = useParams(),
    loc = useLocation(),
    { data: o, waiting, reload } = useData<Order>("orders/" + id);
  if (!o) return waiting;
  return (
    <>
      {loc.state?.placed && (
        <>
          <Steps step={2} />
          <div className="success">
            <CheckCircle2 />
            Cảm ơn bạn! Anh Khôi đã nhận đơn hàng.
          </div>
        </>
      )}
      <div className="orderlayout receipt">
        <section className="sheet">
          <div className="heading">
            <h2>Đơn hàng #{o.id}</h2>
            <button className="link" onClick={reload}>
              Cập nhật
            </button>
          </div>
          <div className="progress">
            {Object.entries(status).map(([code, label], i) => (
              <span
                key={code}
                className={
                  i <= Object.keys(status).indexOf(o.status) ? "done" : ""
                }
              >
                <Check size={16} />
                {label}
              </span>
            ))}
          </div>
          {o.items.map((i) => (
            <div key={i.sku} className="receiptline">
              <div>
                {i.name}
                <small>
                  {i.sku} · {money(i.price)} × {i.quantity}
                </small>
              </div>
              <b>{money(i.price * i.quantity)}</b>
            </div>
          ))}
          <div className="due">
            Tổng tiền COD <strong>{money(o.total)}</strong>
          </div>
        </section>
        <section className="sheet">
          <h2>Thông tin nhận hàng</h2>
          <h3>{o.recipient}</h3>
          <p>{o.phone}</p>
          <p className="destination">
            <MapPin size={18} />
            {o.address}
          </p>
          <small>{new Date(o.created_at).toLocaleString("vi-VN")}</small>
          <Invoice id={o.id} />
          <Link className="btn wide" to="/don-hang">
            Đơn hàng của tôi
          </Link>
        </section>
      </div>
    </>
  );
}
