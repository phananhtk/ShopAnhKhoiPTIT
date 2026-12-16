import {
  useState,
  useEffect,
  useRef,
  useContext,
  createContext,
  type ReactNode,
} from "react";
import { Link, useLocation, useNavigate } from "react-router-dom";
import {
  Heart,
  Scale,
  ShoppingCart,
  Search,
  UserRound,
  Menu,
  X,
  LayoutGrid,
  ChevronDown,
  ChevronRight,
  ChevronLeft,
  Flame,
  Eye,
  Star,
  Plus,
  Minus,
  ArrowUp,
  ShoppingBag,
  ArrowRight,
  AudioLines,
  Aperture,
  Orbit,
  Triangle,
  Hexagon,
  Layers,
  Sun,
  Atom,
  Package,
} from "lucide-react";
import { api, useData, useShop, Photo, money, type Product } from "./api";
import "./style.css";

type Kind = "wishlist" | "compare";
type Panel = "cart" | "menu" | Product | null;
type List = { items: Product[]; total: number };
const UI = createContext<{
  wishlist: number[];
  compare: number[];
  toggle: (k: Kind, id: number) => void;
  clear: (k: Kind) => void;
  open: (p: Panel) => void;
}>(null!);
function stored(k: string): number[] {
  return JSON.parse(localStorage.getItem(k) || "[]");
}
function Categories() {
  const { categories } = useShop();
  const [expanded, expand] = useState(0);
  return (
    <div
      className="categories"
      onMouseLeave={() => expand(0)}
      onKeyDown={(e) => {
        if (e.key === "Escape") expand(0);
      }}
    >
      {categories
        .filter((c) => !c.parent_id)
        .map((c) => {
          const children = categories.filter((x) => x.parent_id === c.id);
          return (
            <div
              className="branch"
              key={c.id}
              onMouseEnter={(e) => {
                if (
                  e.currentTarget.closest(".promos") &&
                  matchMedia("(hover:hover)").matches
                )
                  expand(c.id);
              }}
            >
              <Link to={"/shop?category=" + c.id}>
                <div className="thumb">
                  {c.image ? (
                    <Photo p={{ name: c.name, image: c.image }} />
                  ) : (
                    <Package />
                  )}
                </div>
                {c.name}
              </Link>
              {!!children.length && (
                <button
                  aria-label={"Danh mục con " + c.name}
                  aria-expanded={expanded === c.id}
                  onClick={(e) =>
                    expand(
                      expanded === c.id &&
                        !(
                          e.currentTarget.closest(".promos") &&
                          e.detail > 0 &&
                          matchMedia("(hover:hover)").matches
                        )
                        ? 0
                        : c.id,
                    )
                  }
                >
                  <ChevronRight size={16} />
                </button>
              )}
              {expanded === c.id && !!children.length && (
                <div className="branches">
                  <Link to={"/shop?category=" + c.id}>
                    Tất cả {c.name.toLowerCase()} <ChevronRight size={16} />
                  </Link>
                  {children.map((x) => (
                    <Link to={"/shop?category=" + x.id} key={x.id}>
                      {x.image && (
                        <div className="thumb">
                          <Photo p={{ name: x.name, image: x.image }} />
                        </div>
                      )}
                      {x.name}
                      <small>{x.total}</small>
                    </Link>
                  ))}
                </div>
              )}
            </div>
          );
        })}
    </div>
  );
}
function Logo() {
  return (
    <Link to="/" className="brand">
      <i>
        <AudioLines size={29} strokeWidth={3} />
      </i>
      Anh Khôi<span>.</span>
    </Link>
  );
}
function Finder() {
  const [term, set] = useState(""),
    [show, toggle] = useState(false),
    [query, search] = useState("");
  const nav = useNavigate();
  useEffect(() => {
    let t = setTimeout(() => search(term.trim()), 220);
    return () => clearTimeout(t);
  }, [term]);
  return (
    <form
      className="finder"
      onBlur={(e) => {
        if (!e.currentTarget.contains(e.relatedTarget)) toggle(false);
      }}
      onSubmit={(e) => {
        e.preventDefault();
        nav("/shop?q=" + encodeURIComponent(term.trim()));
        toggle(false);
      }}
    >
      <input
        type="search"
        aria-label="Tìm sản phẩm"
        placeholder="Tìm kiếm sản phẩm..."
        value={term}
        onChange={(e) => {
          set(e.target.value);
          toggle(true);
        }}
        onFocus={() => toggle(true)}
        onKeyDown={(e) => {
          if (e.key === "Escape") toggle(false);
        }}
      />
      <button aria-label="Tìm kiếm">
        <Search size={21} />
      </button>
      {show && query && <Suggestions query={query} />}
    </form>
  );
}
function Suggestions({ query }: { query: string }) {
  const { data, waiting } = useData<List>(
    "products?size=5&q=" + encodeURIComponent(query),
  );
  return (
    <div className="suggest">
      {waiting}
      {data?.items.map((p) => (
        <Link to={"/p/" + p.id} key={p.id}>
          <div className="w-12">
            <Photo p={p} />
          </div>
          {p.name}
          <strong>{money(p.price)}</strong>
        </Link>
      ))}
      {data?.total ? (
        <Link to={"/shop?q=" + encodeURIComponent(query)}>
          Xem {data.total} kết quả <ArrowRight size={16} />
        </Link>
      ) : (
        !waiting && "Không tìm thấy sản phẩm"
      )}
    </div>
  );
}
function Tools({ mobile = false }) {
  const { cart } = useShop(),
    u = useContext(UI);
  return (
    <div className={mobile ? "dock" : "tools"}>
      {mobile && (
        <button onClick={() => u.open("menu")}>
          <Menu />
          Menu
        </button>
      )}
      <Link aria-label="So sánh" to="/so-sanh">
        <Scale />
        <sup>{u.compare.length}</sup>
        {mobile && "So sánh"}
      </Link>
      <Link aria-label="Yêu thích" to="/yeu-thich">
        <Heart />
        <sup>{u.wishlist.length}</sup>
        {mobile && "Yêu thích"}
      </Link>
      <button aria-label="Giỏ hàng" onClick={() => u.open("cart")}>
        <ShoppingCart />
        <sup>{cart.reduce((a, p) => a + p.quantity, 0)}</sup>
        {mobile && "Giỏ hàng"}
      </button>
    </div>
  );
}
function CartPreview() {
  const { cart, save } = useShop();
  return (
    <>
      <h2>Giỏ hàng</h2>
      {!cart.length ? (
        <p>Chưa có sản phẩm trong giỏ.</p>
      ) : (
        <>
          {cart.map((p) => (
            <div key={p.id} className="cartline">
              <Link to={"/p/" + p.id}>
                <Photo p={p} />
              </Link>
              <div>
                <Link to={"/p/" + p.id}>{p.name}</Link>
                <strong>{money(p.price)}</strong>
                <Qty
                  n={p.quantity}
                  set={(n) =>
                    save(
                      cart.map((i) =>
                        i.id === p.id ? { ...i, quantity: n } : i,
                      ),
                    )
                  }
                />
              </div>
              <button
                aria-label="Xóa khỏi giỏ"
                onClick={() => save(cart.filter((i) => i.id !== p.id))}
              >
                <X size={18} />
              </button>
            </div>
          ))}
          <h3>
            Tạm tính　
            <strong>
              {money(cart.reduce((v, p) => v + p.price * p.quantity, 0))}
            </strong>
          </h3>
          <Link to="/gio" className="btn">
            Xem giỏ hàng
          </Link>
          <Link className="btn dark" to="/thanh-toan">
            Thanh toán
          </Link>
        </>
      )}
      <Link className="link" to="/shop">
        Tiếp tục mua sắm
      </Link>
    </>
  );
}
function Overlay({ panel }: { panel: NonNullable<Panel> }) {
  const { open } = useContext(UI),
    ref = useRef<HTMLDialogElement>(null);
  useEffect(() => {
    const d = ref.current!;
    d.showModal();
    document.body.style.overflow = "hidden";
    return () => {
      document.body.style.overflow = "";
      d.close();
    };
  }, []);
  return (
    <dialog
      aria-label={
        panel === "menu"
          ? "Danh mục"
          : panel === "cart"
            ? "Giỏ hàng"
            : "Xem nhanh"
      }
      ref={ref}
      className={typeof panel === "string" ? "drawer " + panel : "popup"}
      onCancel={() => open(null)}
      onClick={(e) => {
        if (e.target === ref.current) open(null);
      }}
    >
      <div className="inside stack">
        <button className="close" aria-label="Đóng" onClick={() => open(null)}>
          <X />
        </button>
        {panel === "menu" ? (
          <>
            <Logo />
            <Finder />
            <Link to="/shop">Tất cả sản phẩm</Link>
            <Categories />
            <Link to="/shop?deals=true">Khuyến mãi</Link>
            <Link to="/ho-tro">Hỗ trợ mua hàng</Link>
          </>
        ) : panel === "cart" ? (
          <CartPreview />
        ) : (
          <ProductPane p={panel} />
        )}
      </div>
    </dialog>
  );
}
export function Store({ children }: { children: ReactNode }) {
  const [panel, open] = useState<Panel>(null),
    [wishlist, wish] = useState(() => stored("wishlist")),
    [compare, comp] = useState(() => stored("compare"));
  const { session, categories } = useShop(),
    loc = useLocation();
  const [up, setUp] = useState(false);
  useEffect(() => {
    open(null);
  }, [loc]);
  useEffect(() => {
    function scroll() {
      setUp(window.scrollY > 480);
    }
    window.addEventListener("scroll", scroll);
    return () => window.removeEventListener("scroll", scroll);
  }, []);
  function toggle(k: Kind, id: number) {
    const old = k === "wishlist" ? wishlist : compare;
    if (k === "compare" && !old.includes(id) && old.length >= 4) {
      alert("Bạn có thể so sánh tối đa 4 sản phẩm. Hãy bỏ bớt một sản phẩm.");
      return;
    }
    const ids = old.includes(id) ? old.filter((x) => x !== id) : [...old, id];
    localStorage.setItem(k, JSON.stringify(ids));
    if (k === "wishlist") wish(ids);
    else comp(ids);
  }
  return (
    <UI.Provider
      value={{
        wishlist,
        compare,
        toggle,
        open,
        clear(k) {
          localStorage.removeItem(k);
          if (k === "wishlist") wish([]);
          else comp([]);
        },
      }}
    >
      <div className="utility">
        <div className="wrap">
          <span>MIỄN PHÍ GIAO HÀNG CHO MỌI ĐƠN COD</span>
          <Link to="/ho-tro#guide">Cẩm nang</Link>
          <Link to="/ho-tro#about">Về Anh Khôi</Link>
          <Link to="/don-hang">Đơn hàng</Link>
          <Link to="/ho-tro#faq">Hỏi đáp</Link>
        </div>
      </div>
      <header>
        <div className="wrap mast">
          <button
            className="hamb"
            aria-label="Mở menu"
            onClick={() => open("menu")}
          >
            <Menu />
          </button>
          <Logo />
          <button className="catbtn" onClick={() => open("menu")}>
            <LayoutGrid size={17} />
            Danh mục
            <ChevronDown size={14} />
          </button>
          <Finder key={loc.key} />
          <Link to="/shop?deals=true" className="offers">
            Khuyến mãi
          </Link>
          <Link className="profile" aria-label="Tài khoản" to="/tai-khoan">
            <UserRound />
            <span>{session?.user.name || "Đăng nhập"}</span>
          </Link>

          <Tools />
        </div>
      </header>
      {children}
      <footer>
        <div className="wrap">
          <div>
            <Logo />
            <p>Thiết bị điện tử và gia dụng</p>
          </div>
          <div>
            <h3>Mua sắm</h3>
            <Link to="/shop">Tất cả sản phẩm</Link>
            <Link to="/shop?deals=true">Khuyến mãi</Link>
            <Link to="/so-sanh">So sánh sản phẩm</Link>
          </div>
          <div>
            <h3>Danh mục</h3>
            {categories.slice(0, 5).map((c) => (
              <Link key={c.id} to={"/shop?category=" + c.id}>
                {c.name}
              </Link>
            ))}
          </div>
          <div>
            <h3>Hỗ trợ</h3>
            <Link to="/tai-khoan">Tài khoản và đơn hàng</Link>
            <Link to="/ho-tro#guide">Hướng dẫn mua hàng</Link>
            <Link to="/ho-tro#faq">Câu hỏi thường gặp</Link>
          </div>
        </div>
      </footer>
      <Tools mobile />
      {up && (
        <button
          className="scrollup"
          aria-label="Về đầu trang"
          onClick={() => window.scrollTo({ top: 0, behavior: "smooth" })}
        >
          <ArrowUp />
        </button>
      )}
      {panel && (
        <Overlay
          key={typeof panel === "string" ? panel : panel.id}
          panel={panel}
        />
      )}
    </UI.Provider>
  );
}
export function Price({ p }: { p: Product }) {
  return (
    <div className="prices">
      {!!p.percent && <del>{money(p.list_price)}</del>}
      <strong>{money(p.price)}</strong>
    </div>
  );
}
export function Action({
  p,
  kind,
  full = false,
}: {
  p: Product;
  kind: Kind;
  full?: boolean;
}) {
  const u = useContext(UI),
    active = u[kind].includes(p.id),
    Icon = kind === "wishlist" ? Heart : Scale;
  const label =
    (active ? "Bỏ " : "Thêm ") +
    (kind === "wishlist" ? "yêu thích" : "so sánh");
  return (
    <button
      aria-label={label}
      aria-pressed={active}
      title={label}
      onClick={() => u.toggle(kind, p.id)}
    >
      <Icon
        size={19}
        fill={active && kind === "wishlist" ? "currentColor" : "none"}
      />
      {full && (active ? label : kind === "wishlist" ? "Yêu thích" : "So sánh")}
    </button>
  );
}
export function Card({ p, list = false }: { p: Product; list?: boolean }) {
  const { open } = useContext(UI),
    { add } = useShop();
  return (
    <article>
      <div className="actions">
        <Action p={p} kind="wishlist" />
        <Action p={p} kind="compare" />
        <button
          title="Xem nhanh"
          aria-label="Xem nhanh"
          onClick={() => open(p)}
        >
          <Eye size={19} />
        </button>
      </div>
      <Link to={"/p/" + p.id}>
        {!!p.percent && <em>−{p.percent}%</em>}
        <Photo p={p} />
        <div className="meta">
          {p.category}
          {p.rating && (
            <span>
              {Number(p.rating).toFixed(1)} <Star size={15} />
            </span>
          )}
        </div>
        <h3>{p.name}</h3>
        <small>
          {list ? (
            <>
              {p.specs.split(";").slice(0, 4).join(" • ")}
              <br />
              SKU {p.sku}
            </>
          ) : (
            p.specs.split(";")[0]
          )}
        </small>
      </Link>
      <div className="buy">
        <Price p={p} />
        <button
          title="Thêm vào giỏ"
          aria-label={"Thêm " + p.name}
          onClick={() => {
            add(p);
            open("cart");
          }}
        >
          <ShoppingCart size={20} />
        </button>
      </div>
    </article>
  );
}
export function Qty({
  n,
  set,
  max = 20,
}: {
  n: number;
  set: (n: number) => void;
  max?: number;
}) {
  return (
    <div className="counter">
      <button
        type="button"
        disabled={n <= 1}
        aria-label="Giảm"
        onClick={() => set(n - 1)}
      >
        <Minus size={15} />
      </button>
      {n}
      <button
        type="button"
        disabled={n >= max}
        aria-label="Tăng"
        onClick={() => set(n + 1)}
      >
        <Plus size={15} />
      </button>
    </div>
  );
}
export function Stars({ p }: { p: Product }) {
  const { session } = useShop(),
    [msg, say] = useState(""),
    [vote, set] = useState(0);
  return (
    <div className="stars">
      {[1, 2, 3, 4, 5].map((i) => (
        <button
          key={i}
          aria-label={"Đánh giá " + i + " sao"}
          onClick={async () => {
            if (!session) return say("Hãy đăng nhập để đánh giá.");
            try {
              await api("ratings/" + p.id, "PUT", { stars: i });
              set(i);
              say("Đã lưu " + i + " sao");
            } catch (e) {
              say((e as Error).message);
            }
          }}
        >
          <Star
            size={20}
            fill={
              i <= Math.round(vote || p.rating || 0) ? "currentColor" : "none"
            }
          />
        </button>
      ))}
      <small>
        {msg || (p.rating ? p.rating + " / 5" : "Chưa có đánh giá")}
      </small>
    </div>
  );
}
function ProductPane({ p }: { p: Product }) {
  const { data, waiting } = useData<{ quantity: number }>("stock/" + p.id),
    { add } = useShop(),
    { open } = useContext(UI);
  const [n, set] = useState(1);
  return (
    <section className="panel detail grid md:grid-cols-2 gap-8 items-center">
      <Photo p={p} />
      <div className="stack">
        <small>
          {p.brand} / {p.sku}
        </small>
        <h2>{p.name}</h2>
        <Stars p={p} />
        <Price p={p} />
        {waiting || (
          <p>
            {data?.quantity
              ? "Còn " + data.quantity + " sản phẩm"
              : "Tạm hết hàng"}
          </p>
        )}
        <div className="flex flex-wrap gap-3">
          <Qty n={n} set={set} max={Math.min(data?.quantity || 0, 20)} />
          <button
            className="btn"
            disabled={!data?.quantity}
            onClick={() => {
              add(p, n);
              open("cart");
            }}
          >
            <ShoppingBag size={19} />
            Thêm vào giỏ
          </button>
        </div>
        <div className="inline-actions">
          <Action full kind="wishlist" p={p} />
          <Action full kind="compare" p={p} />
        </div>
        <Link className="link" to={"/p/" + p.id}>
          Xem chi tiết <ArrowRight size={17} />
        </Link>
      </div>
    </section>
  );
}
function Hero({ items }: { items: Product[] }) {
  const banners: Record<number, [string, string]> = {
    321: ["ASUS Vivobook S 14", "Màn hình OLED 14 inch"],
    317: ["Xiaomi 14T Pro", "Camera 50 MP · Sạc nhanh 120 W"],
    340: ["Sony ZV-E10", "Cảm biến APS-C · Quay phim 4K"],
  };
  const slides = [321, 317, 340]
    .map((id) => items.find((x) => x.id === id))
    .filter((x): x is Product => !!x);
  const [idx, select] = useState(0),
    start = useRef(0);
  const [paused, pause] = useState(false);
  useEffect(() => {
    if (
      paused ||
      slides.length < 2 ||
      matchMedia("(prefers-reduced-motion: reduce)").matches
    )
      return;
    const timer = setInterval(
      () => select((i) => (i + 1) % slides.length),
      8500,
    );
    return () => clearInterval(timer);
  }, [paused, slides.length]);
  const p = slides[idx] || slides[0] || items[0];
  if (!p) return null;
  function next(n: number) {
    if (slides.length) select((idx + n + slides.length) % slides.length);
  }
  return (
    <section
      onMouseEnter={() => pause(true)}
      onMouseLeave={() => pause(false)}
      onFocus={() => pause(true)}
      onBlur={() => pause(false)}
      className={"showcase modelsHero slide" + idx}
      onTouchStart={(e) => (start.current = e.touches[0].clientX)}
      onTouchEnd={(e) => {
        let d = e.changedTouches[0].clientX - start.current;
        if (Math.abs(d) > 55) next(d < 0 ? 1 : -1);
      }}
    >
      <h1>{banners[p.id]?.[0] || p.name}</h1>
      <p>{banners[p.id]?.[1] || p.brand}</p>
      <Link className="btn" to={"/p/" + p.id}>
        Mua ngay
      </Link>

      <Link className="featured-img" to={"/p/" + p.id}>
        <Photo p={p} />
      </Link>
      {slides.length > 1 && (
        <>
          <button
            className="prev"
            aria-label="Banner trước"
            onClick={() => next(-1)}
          >
            <ChevronLeft />
          </button>
          <button
            className="next"
            aria-label="Banner tiếp"
            onClick={() => next(1)}
          >
            <ChevronRight />
          </button>
          <div className="switches">
            {slides.map((x, i) => (
              <button
                key={x.id}
                aria-label={x.name}
                aria-pressed={x.id === p.id}
                onClick={() => select(i)}
              >
                {banners[x.id][0]}
              </button>
            ))}
          </div>
        </>
      )}
    </section>
  );
}
function Timer({ end, reload }: { end: string; reload: () => void }) {
  const [now, tick] = useState(Date.now());
  const left = Math.max(0, Math.ceil((Date.parse(end) - now) / 1000));
  useEffect(() => {
    const t = setInterval(() => tick(Date.now()), 1000);
    return () => clearInterval(t);
  }, []);
  useEffect(() => {
    if (!left) reload();
  }, [left]);
  return (
    <time title="Ngày, giờ, phút, giây">
      {[
        Math.floor(left / 86400),
        Math.floor(left / 3600) % 24,
        Math.floor(left / 60) % 60,
        left % 60,
      ]
        .map((n) => String(n).padStart(2, "0"))
        .join(" : ")}
    </time>
  );
}
function Deal({ p, reload }: { p: Product; reload: () => void }) {
  return (
    <aside className="deal">
      <div className="dealhead">
        <h3>
          <Flame fill="currentColor" />
          Ưu đãi hot
        </h3>
        {p.ends_at && <Timer end={p.ends_at} reload={reload} />}
      </div>
      <div className="promo">
        <span>{p.name}</span>
        <h3>{p.percent ? "Giảm ngay " + p.percent + "%" : "Gợi ý hôm nay"}</h3>
        <Link className="btn" to={"/p/" + p.id}>
          Mua ngay
        </Link>
        <Photo p={p} />
      </div>
      <Link className="offeritem" to={"/p/" + p.id}>
        <div>
          <Photo p={p} />
        </div>
        <div>
          <b>{p.name}</b>
          <div className="stars">
            {Array.from({ length: Math.round(p.rating || 0) }, (_, i) => (
              <Star size={16} fill="currentColor" key={i} />
            ))}
          </div>
          <Price p={p} />
        </div>
      </Link>
    </aside>
  );
}
const marks = [
  Atom,
  Orbit,
  AudioLines,
  Triangle,
  Layers,
  Aperture,
  Hexagon,
  Sun,
];
function Heading({ title, href }: { title: string; href: string }) {
  return (
    <div className="heading">
      <h2>{title}</h2>
      <Link to={href} className="link">
        Xem tất cả
        <ChevronRight size={16} />
      </Link>
    </div>
  );
}
function Grid({ items }: { items: Product[] }) {
  return (
    <div className="goods">
      {items.map((p) => (
        <Card key={p.id} p={p} />
      ))}
    </div>
  );
}
export function Home() {
  const { categories, brands } = useShop(),
    first = useData<List>("products?size=100"),
    second = useData<List>("products?size=100&page=1"),
    third = useData<List>("products?size=100&page=2");
  const [cat, pick] = useState(0);
  if (!first.data) return first.waiting;
  if (!second.data) return second.waiting;
  if (!third.data) return third.waiting;
  const items = [
    ...first.data.items,
    ...second.data.items,
    ...third.data.items,
  ];
  const reload = () => {
    first.reload();
    second.reload();
    third.reload();
  };
  const highlights = [317, 321, 340, 334, 351, 357]
    .map((id) => items.find((p) => p.id === id))
    .filter((p): p is Product => !!p);
  const deal =
    items.find((p) => p.id === 486 && p.percent) ||
    items.find((p) => p.percent) ||
    items[0];
  if (!items.length) return <p>Chưa có sản phẩm.</p>;
  const sale = items.filter((p) => p.percent);
  return (
    <>
      <div className="promos">
        <Categories />
        <Hero items={items} />
        <Deal p={deal} reload={reload} />
      </div>
      <div className="logos">
        {brands.slice(0, 8).map((b, i) => {
          const Mark = marks[i % marks.length];
          return (
            <Link key={b.id} to={"/shop?brand=" + b.id}>
              <Mark strokeWidth={2.5} />
              {b.name}
            </Link>
          );
        })}
      </div>
      {highlights.length > 0 && (
        <section className="shelf">
          <Heading title="Bộ sưu tập công nghệ" href="/shop?models=true" />
          <Grid items={highlights} />
        </section>
      )}
      <section className="shelf">
        <div className="heading">
          <h2>
            <span>Nổi bật</span> theo danh mục
          </h2>
          <div className="tabs">
            {[{ id: 0, name: "Tất cả" }, ...categories.slice(0, 4)].map((c) => (
              <button
                key={c.id}
                aria-pressed={cat === c.id}
                onClick={() => pick(c.id)}
              >
                {c.name}
              </button>
            ))}
          </div>
        </div>
        <Grid
          items={items
            .filter((i) =>
              cat
                ? (i.parent_id || i.category_id) === cat
                : !i.parent_id || i.parent_id !== 201,
            )
            .slice(0, 12)}
        />
        <Link className="more" to={"/shop" + (cat ? "?category=" + cat : "")}>
          Xem tất cả sản phẩm <ArrowRight size={17} />
        </Link>
      </section>
      {sale.length > 0 && (
        <section className="shelf">
          <Heading title="Ưu đãi có thời hạn" href="/shop?deals=true" />
          <Grid items={sale.slice(0, 6)} />
        </section>
      )}
      {items.some((p) => p.id === 331) && (
        <Link className="sound" to="/p/331">
          <h2>Xiaomi Sound Outdoor</h2>
          <p>Loa Bluetooth 30 W</p>
          <span className="btn">Khám phá ngay</span>
        </Link>
      )}
      {[201, 103, 102, 104].map((id) => {
        let group = items.filter((p) => (p.parent_id || p.category_id) === id);
        return (
          group.length > 0 && (
            <section key={id} className="shelf group">
              <Heading
                title={
                  categories.find((c) => c.id === id)?.name || group[0].category
                }
                href={"/shop?category=" + id}
              />
              <Grid items={group.slice(0, 4)} />
            </section>
          )
        );
      })}
      <section className="shelf">
        <Heading title="Góc tư vấn" href="/ho-tro" />
        <div className="guides">
          {tips.map(([title], i) => (
            <Link key={i} to={"/ho-tro#tip" + i}>
              <Photo
                p={items.find((p) => p.id === [321, 329, 340][i]) || items[0]}
              />
              <h3>{title}</h3>
              <span className="link">
                Đọc thêm <ArrowRight size={16} />
              </span>
            </Link>
          ))}
        </div>
      </section>
    </>
  );
}
export function Related({ p }: { p: Product }) {
  const { data } = useData<List>(
    "products?category=" + (p.parent_id || p.category_id) + "&size=100",
  );
  const items = data?.items
    .filter((i) => i.id !== p.id)
    .sort(
      (a, b) =>
        Number(b.category_id === p.category_id) -
        Number(a.category_id === p.category_id),
    )
    .slice(0, 6);
  return items?.length ? (
    <section className="shelf">
      <Heading
        title="Có thể bạn cũng thích"
        href={"/shop?category=" + (p.parent_id || p.category_id)}
      />
      <Grid items={items} />
    </section>
  ) : null;
}
export function Collection({ kind }: { kind: Kind }) {
  const u = useContext(UI),
    ids = u[kind],
    { add } = useShop();
  const [items, set] = useState<Product[]>(),
    [error, say] = useState("");
  useEffect(() => {
    let live = true;
    set(undefined);
    say("");
    Promise.all(
      ids.map((id) =>
        api("products/" + id).catch((e) => {
          if (e.message === "Sản phẩm không còn bán") return null;
          throw e;
        }),
      ),
    )
      .then((ps) => {
        if (live) set(ps.filter(Boolean));
      })
      .catch((e) => live && say(e.message));
    return () => {
      live = false;
    };
  }, [ids]);
  const specs =
    items?.map((p) =>
      Object.fromEntries(
        p.specs.split(";").map((v) => v.split(/:(.*)/s).map((t) => t.trim())),
      ),
    ) || [];
  const fields = Array.from(new Set(specs.flatMap((o) => Object.keys(o))));
  return (
    <>
      <Heading
        title={kind === "wishlist" ? "Sản phẩm yêu thích" : "So sánh sản phẩm"}
        href="/shop"
      />
      {ids.length > 0 && (
        <button
          className="link mb-5"
          onClick={() => {
            if (confirm("Xóa danh sách này?")) u.clear(kind);
          }}
        >
          Xóa danh sách
        </button>
      )}
      {error ? (
        <p role="alert">{error}</p>
      ) : !items ? (
        <p>Đang tải…</p>
      ) : !items.length ? (
        <p>
          Danh sách chưa có sản phẩm đang bán.{" "}
          <Link className="link" to="/shop">
            Chọn sản phẩm
          </Link>
        </p>
      ) : kind === "wishlist" ? (
        <Grid items={items} />
      ) : (
        <div className="overflow-auto">
          <table className="compare">
            <tbody>
              <tr>
                <th>Sản phẩm</th>
                {items.map((p) => (
                  <td key={p.id}>
                    <button
                      aria-label="Bỏ so sánh"
                      onClick={() => u.toggle(kind, p.id)}
                    >
                      <X size={17} />
                    </button>
                    <Link to={"/p/" + p.id}>
                      <Photo p={p} />
                      <b>{p.name}</b>
                    </Link>
                  </td>
                ))}
              </tr>
              <tr>
                <th>Giá</th>
                {items.map((p) => (
                  <td key={p.id}>
                    <Price p={p} />
                  </td>
                ))}
              </tr>
              {fields.map((f) => (
                <tr key={f}>
                  <th>{f}</th>
                  {items.map((p, i) => (
                    <td key={p.id}>{specs[i][f] || "—"}</td>
                  ))}
                </tr>
              ))}
              <tr>
                <th></th>
                {items.map((p) => (
                  <td key={p.id}>
                    <button
                      className="btn"
                      onClick={() => {
                        add(p);
                        u.open("cart");
                      }}
                    >
                      Thêm vào giỏ
                    </button>
                  </td>
                ))}
              </tr>
            </tbody>
          </table>
        </div>
      )}
    </>
  );
}

const tips = [
  [
    "Chọn laptop cho việc học",
    "Nếu thường xuyên mang máy đến lớp, hãy so sánh kích thước màn hình và trọng lượng trước. Với nhu cầu lập trình và chạy Docker, nên ưu tiên RAM từ 16 GB và ổ SSD từ 512 GB.",
  ],
  [
    "Chọn tai nghe khi di chuyển",
    "Tai nghe chụp tai chống ồn phù hợp với những chuyến đi dài. Nếu thường xuyên đi bộ, hãy ưu tiên tai nghe nhỏ gọn và chế độ nghe âm thanh xung quanh. Khi so pin, phân biệt thời lượng mỗi lần nghe với tổng thời lượng kèm hộp sạc.",
  ],
  [
    "Chọn máy ảnh cho chuyến đi",
    "Máy ảnh APS-C nhỏ gọn phù hợp khi mang theo nhiều giờ. Nếu chủ yếu ghi hình khi vận động, hãy xem xét camera hành trình với khả năng chống rung và chống nước.",
  ],
];
export function Help() {
  const { hash } = useLocation();
  useEffect(() => {
    requestAnimationFrame(() =>
      document.getElementById(hash.slice(1))?.scrollIntoView(),
    );
  }, [hash]);
  return (
    <section className="panel stack help">
      <h2 id="about">Về Anh Khôi</h2>
      <p>
        Anh Khôi là cửa hàng điện tử mô phỏng. Bạn có thể so sánh thiết bị, lưu
        sản phẩm yêu thích và trải nghiệm đặt hàng COD. Đơn demo không phát sinh
        giao hàng thực tế.
      </p>
      <h2 id="guide">Cẩm nang mua sắm</h2>
      {tips.map(([q, a], i) => (
        <div key={i} id={"tip" + i}>
          <h3>{q}</h3>
          <p>{a}</p>
        </div>
      ))}
      <h2 id="faq">Câu hỏi thường gặp</h2>
      {[
        [
          "Đặt hàng như thế nào?",
          "Chọn sản phẩm, thêm vào giỏ, đăng nhập và nhập địa chỉ nhận hàng. Bấm Đặt hàng COD để xác nhận.",
        ],
        [
          "Theo dõi đơn hàng ở đâu?",
          "Vào Tài khoản, chọn mã đơn trong lịch sử rồi bấm Cập nhật.",
        ],
        [
          "Giá nào áp dụng khi hết ưu đãi?",
          "Đơn hàng dùng giá mà Catalog trả về lúc đặt hàng. Giá có thể thay đổi nếu ưu đãi kết thúc khi sản phẩm còn trong giỏ.",
        ],
        [
          "Làm sao so sánh sản phẩm?",
          "Bấm biểu tượng cân trên từng sản phẩm rồi mở mục So sánh. Bạn có thể chọn tối đa bốn sản phẩm cùng lúc.",
        ],
      ].map(([q, a]) => (
        <details key={q}>
          <summary>{q}</summary>
          <p>{a}</p>
        </details>
      ))}
    </section>
  );
}
