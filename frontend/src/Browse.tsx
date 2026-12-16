import manufacturerData from "./manufacturers.json";
import { productTopics, parseFeatures } from "./productTopics";
import { useEffect, useRef, useState } from "react";
import {
  Link,
  useNavigate,
  useParams,
  useSearchParams,
} from "react-router-dom";
import {
  Banknote,
  Check,
  ChevronLeft,
  ChevronRight,
  LayoutGrid,
  Maximize2,
  SearchX,
  ShoppingCart,
  SlidersHorizontal,
  Star,
  Share2,
  List,
  ClipboardList,
  MessageSquare,
  BadgeCheck,
  Truck,
  X,
} from "lucide-react";
import { api, Photo, money, useData, useShop, type Product } from "./api";
import { Action, Card, Price, Qty, Related } from "./Store";

type Page = { items: Product[]; total: number; page: number; size: number };

type Facet = { kind: string; value: string; total: number };
const colors: Record<string, string> = {
  Đen: "#202128",
  Trắng: "#fff",
  Bạc: "#bfc2c9",
  Xanh: "#458bc9",
  Đỏ: "#e15252",
  Tím: "#956cc2",
  Kem: "#f8e7c7",
};
function Filters({ all, close }: { all?: Facet[]; close: () => void }) {
  const { categories, brands } = useShop();
  const [params, set] = useSearchParams();
  const collection = params.get("models") === "true" ? "&models=true" : "";
  const selected = categories.find(
    (c) => c.id === Number(params.get("category")),
  );
  const root = categories.find((c) => c.id === selected?.parent_id) || selected;
  const children = root
    ? categories.filter((x) => x.parent_id === root.id)
    : [];
  const groups = new Map<string, Facet[]>();
  for (const v of all || []) {
    if (v.kind !== "spec") continue;
    const key = v.value.split(":")[0];
    if (!groups.has(key)) groups.set(key, []);
    groups.get(key)!.push(v);
  }
  const maxPrice = Math.max(
    1000000,
    Number(all?.find((x) => x.kind === "max")?.value) || 0,
    Number(params.get("max")) || 0,
  );
  const limit = Math.ceil(maxPrice / 1000000) * 1000000;
  const [low, min] = useState(params.get("min") || ""),
    [high, max] = useState(params.get("max") || "");
  const lo = Number(low) || 0,
    hi = high ? Number(high) : limit;
  return (
    <form
      className="filterbox"
      onSubmit={(e) => {
        e.preventDefault();
        if (lo > hi) return;
        const next = new URLSearchParams(params);
        next.delete("page");
        for (const key of ["min", "max", "brand", "deals", "models"]) {
          const v = new FormData(e.currentTarget).get(key);
          if (v) next.set(key, String(v));
          else next.delete(key);
        }
        next.delete("spec");
        new FormData(e.currentTarget).getAll("spec").forEach((x) => {
          if (x) next.append("spec", String(x));
        });
        set(next);
        close();
      }}
    >
      <section>
        <h3>{children.length ? root?.name : "Danh mục"}</h3>
        <Link to="/shop" onClick={close}>
          Tất cả sản phẩm
        </Link>
        {children.length > 0 && (
          <Link
            to={"/shop?category=" + root?.id + collection}
            onClick={close}
            aria-current={selected === root ? "page" : undefined}
          >
            Tất cả {root?.name.toLowerCase()}
            <span>{collection ? root?.model_total : root?.total}</span>
          </Link>
        )}
        {(children.length
          ? children
          : categories.filter((c) => !c.parent_id)
        ).map((c) => (
          <Link
            key={c.id}
            to={"/shop?category=" + c.id + collection}
            onClick={close}
            aria-current={c === selected ? "page" : undefined}
          >
            {c.name}
            <span>{collection ? c.model_total : c.total}</span>
          </Link>
        ))}
      </section>
      <div className="filterfoot">
        <button className="btn" disabled={lo > hi}>
          Lọc
        </button>
        <Link
          to={selected ? "/shop?category=" + selected.id : "/shop"}
          onClick={close}
        >
          Xóa lọc
        </Link>
      </div>
      <section>
        <h3>Khoảng giá</h3>
        <div
          className="ranges"
          style={{
            background:
              "linear-gradient(to right,#dedee3 " +
              (lo * 100) / limit +
              "%,var(--blue) " +
              (lo * 100) / limit +
              "% " +
              (hi * 100) / limit +
              "%,#dedee3 " +
              (hi * 100) / limit +
              "%)",
          }}
        >
          <input
            type="range"
            aria-label="Giá thấp nhất"
            min={0}
            max={limit}
            step={100000}
            value={lo}
            onChange={(e) => min(String(Math.min(hi, +e.target.value)))}
          />
          <input
            type="range"
            aria-label="Giá cao nhất"
            min={0}
            max={limit}
            step={100000}
            value={hi}
            onChange={(e) => max(String(Math.max(lo, +e.target.value)))}
          />
        </div>
        <div className="rangevals">
          <label>
            Từ (₫)
            <input
              name="min"
              type="number"
              min="0"
              placeholder="0"
              value={low}
              onChange={(e) => min(e.target.value)}
            />
          </label>
          <label>
            Đến (₫)
            <input
              name="max"
              type="number"
              min="0"
              placeholder="Tất cả"
              value={high}
              onChange={(e) => max(e.target.value)}
            />
          </label>
        </div>
        {lo > hi && (
          <small role="alert">Giá thấp nhất vượt giá cao nhất.</small>
        )}
      </section>
      <section>
        <h3>Thương hiệu</h3>
        <div className="facet">
          {brands
            .filter(
              (b) =>
                all?.some(
                  (x) => x.kind === "brand" && x.value === String(b.id),
                ) || params.get("brand") === String(b.id),
            )
            .map((b) => (
              <label key={b.id}>
                <input
                  type="radio"
                  name="brand"
                  value={b.id}
                  defaultChecked={Number(params.get("brand")) === b.id}
                />
                {b.name}
                <small>
                  {all?.find(
                    (x) => x.kind === "brand" && x.value === String(b.id),
                  )?.total || 0}
                </small>
              </label>
            ))}
          <label>
            <input
              type="radio"
              name="brand"
              value=""
              defaultChecked={!params.has("brand")}
            />
            Tất cả thương hiệu
          </label>
        </div>
        <label className="dealcheck">
          <input
            type="checkbox"
            name="deals"
            value="true"
            defaultChecked={params.get("deals") === "true"}
          />{" "}
          Chỉ hiện sản phẩm giảm giá
        </label>
        <label className="dealcheck">
          <input
            type="checkbox"
            name="models"
            value="true"
            defaultChecked={params.get("models") === "true"}
          />
          Sản phẩm có nguồn tham khảo
        </label>
      </section>
      {selected &&
        [...groups]
          .filter(
            ([k, opts]) =>
              (opts.length > 1 &&
                (selected.parent_id ||
                  children.length < 4 ||
                  opts.reduce((sum, x) => sum + x.total, 0) > 2)) ||
              [
                "Socket",
                "Chất liệu",
                "Chipset",
                "Bộ nhớ",
                "Công suất",
              ].includes(k) ||
              opts.some((x) => params.getAll("spec").includes(x.value)),
          )
          .sort(([a], [b]) => Number(b === "Màu") - Number(a === "Màu"))
          .map(([k, opts], i) => (
            <section key={k}>
              <details
                open={
                  i < 3 ||
                  opts.some((x) => params.getAll("spec").includes(x.value))
                }
              >
                <summary>{k}</summary>
                <div className="facet">
                  {opts.map((x) => {
                    const val = x.value.slice(k.length + 1).trim();
                    return (
                      <label key={x.value}>
                        <input
                          name="spec"
                          type="checkbox"
                          value={x.value}
                          defaultChecked={params
                            .getAll("spec")
                            .includes(x.value)}
                        />
                        {k === "Màu" && (
                          <i style={{ background: colors[val] }} />
                        )}
                        {val}
                        <small>{x.total}</small>
                      </label>
                    );
                  })}
                </div>
              </details>
            </section>
          ))}
    </form>
  );
}

export function Catalog() {
  const [params, set] = useSearchParams(),
    { categories, brands } = useShop();
  const [cols, grid] = useState(
    localStorage.columns === "3" ? 3 : localStorage.columns === "1" ? 1 : 4,
  );
  const [mobile, setMobile] = useState(
    () => matchMedia("(max-width:900px)").matches,
  );
  useEffect(() => {
    const query = matchMedia("(max-width:900px)");
    const sync = () => setMobile(query.matches);
    query.addEventListener("change", sync);
    return () => query.removeEventListener("change", sync);
  }, []);
  const dialog = useRef<HTMLDialogElement>(null);
  const { data, waiting } = useData<Page>("products?" + params);
  const collection = params.get("models") === "true" ? "&models=true" : "";
  const { data: all } = useData<Facet[]>(
    "products/facets?category=" +
      (Number(params.get("category")) || 0) +
      collection,
  );
  const active = categories.find(
    (x) => x.id === Number(params.get("category")),
  );
  const parent = categories.find((x) => x.id === active?.parent_id);
  const children = categories.filter((x) =>
    active ? x.parent_id === (parent || active).id : !x.parent_id,
  );
  const category = categories.find(
    (c) => String(c.id) === params.get("category"),
  )?.name;
  const brand = brands.find((c) => String(c.id) === params.get("brand"))?.name;
  const title = params.get("q")
    ? "Tìm kiếm “" + params.get("q") + "”"
    : category ||
      (params.has("models")
        ? "Bộ sưu tập công nghệ"
        : params.has("deals")
          ? "Khuyến mãi"
          : "Tất cả sản phẩm");
  function change(key: string, val: string) {
    const next = new URLSearchParams(params);
    next.delete("page");
    if (key === "category") next.delete("spec");
    if (val) next.set(key, val);
    else next.delete(key);
    set(next);
  }
  const filters = [
    ["category", category],
    ["brand", brand],
    ["deals", "Giảm giá"],
    ["models", "Có nguồn tham khảo"],
    ["min", "Từ " + money(Number(params.get("min")))],
    ["max", "Đến " + money(Number(params.get("max")))],
    ["q", params.get("q")],
  ].filter(([k, v]) => k && params.get(k) && v);
  const pages = data ? Math.ceil(data.total / data.size) : 0;
  const close = () => dialog.current?.close();
  const form = <Filters key={params.toString()} all={all} close={close} />;
  return (
    <div className="browse">
      <div className="trail">
        <Link to="/">Trang chủ</Link> / <Link to="/shop">Cửa hàng</Link>
        {parent && (
          <>
            {" "}
            /{" "}
            <Link to={"/shop?category=" + parent.id + collection}>
              {parent.name}
            </Link>
          </>
        )}
        {title !== "Tất cả sản phẩm" && (
          <>
            {" "}
            / <b>{title}</b>
          </>
        )}
      </div>
      {!params.has("q") && !params.has("deals") && !!children.length && (
        <nav className="subtiles" aria-label="Danh mục sản phẩm">
          {children.map((x) => (
            <Link
              key={x.id}
              to={"/shop?category=" + x.id + collection}
              aria-current={x === active ? "page" : undefined}
            >
              {x.image && <Photo p={{ name: x.name, image: x.image }} />}
              <span>
                {x.name}
                <small>{collection ? x.model_total : x.total} sản phẩm</small>
              </span>
            </Link>
          ))}
        </nav>
      )}
      <div className="listing">
        {!mobile ? (
          <aside className="sidefilters">{form}</aside>
        ) : (
          <dialog
            aria-label="Bộ lọc"
            className="drawer menu mobilefilters"
            ref={dialog}
            onClick={(e) => {
              if (e.target === dialog.current) close();
            }}
          >
            <div>
              <button className="close" onClick={close} aria-label="Đóng">
                <X />
              </button>
              {form}
            </div>
          </dialog>
        )}
        <section className="results">
          <div className="resultbar">
            <h1>
              {title} <small>{data?.total}</small>
            </h1>
            <button
              className="openfilters"
              onClick={() => dialog.current?.showModal()}
            >
              <SlidersHorizontal size={18} />
              Bộ lọc
            </button>
            <div className="perpage">
              Hiển thị{" "}
              {[9, 12, 18, 24].map((v) => (
                <button
                  key={v}
                  aria-pressed={data?.size === v}
                  onClick={() => change("size", String(v))}
                >
                  {v}
                </button>
              ))}
            </div>
            <div className="layoutbtns">
              {[1, 3, 4].map((v) => (
                <button
                  key={v}
                  title={v === 1 ? "Danh sách" : v + " cột"}
                  aria-label={v === 1 ? "Danh sách" : v + " cột"}
                  aria-pressed={v === cols}
                  onClick={() => {
                    grid(v);
                    localStorage.columns = String(v);
                  }}
                >
                  {v === 1 ? (
                    <List size={21} />
                  ) : (
                    <svg
                      viewBox="0 0 24 24"
                      width="20"
                      height="20"
                      fill="currentColor"
                      aria-hidden="true"
                    >
                      {Array.from({ length: v * v }, (_, j) => (
                        <rect
                          key={j}
                          width={24 / v - 2}
                          height={24 / v - 2}
                          x={1 + ((j % v) * 24) / v}
                          y={1 + (Math.floor(j / v) * 24) / v}
                          rx="1"
                        />
                      ))}
                    </svg>
                  )}
                </button>
              ))}
            </div>
            <select
              name="sort"
              aria-label="Sắp xếp"
              value={params.get("sort") || ""}
              onChange={(e) => change("sort", e.target.value)}
            >
              <option value="">Sắp xếp mặc định</option>
              <option value="rating">Đánh giá cao nhất</option>
              <option value="new">Mới nhất</option>
              <option value="asc">Giá tăng dần</option>
              <option value="desc">Giá giảm dần</option>
            </select>
          </div>
          {(!!filters.length || params.has("spec")) && (
            <div className="chips">
              {filters.map(([k, v]) => (
                <button key={k} onClick={() => change(k!, "")}>
                  {v}
                  <X size={14} />
                </button>
              ))}
              {params.getAll("spec").map((v) => (
                <button
                  key={v}
                  onClick={() => {
                    const next = new URLSearchParams(params);
                    next.delete("page");
                    next.delete("spec", v);
                    set(next);
                  }}
                >
                  {v}
                  <X size={14} />
                </button>
              ))}
              <Link to="/shop">Xóa tất cả</Link>
            </div>
          )}
          {waiting}
          {data && !data.items.length && (
            <div className="blank">
              <SearchX />
              <h2>Không tìm thấy sản phẩm</h2>
              <Link to="/shop" className="btn">
                Xem tất cả sản phẩm
              </Link>
            </div>
          )}
          <div className={"goods cols" + (mobile && cols === 1 ? 4 : cols)}>
            {data?.items.map((p) => (
              <Card key={p.id} p={p} list={cols === 1 && !mobile} />
            ))}
          </div>
          {data && pages > 1 && (
            <div className="pagination">
              <button
                disabled={!data.page}
                aria-label="Trang trước"
                onClick={() => change("page", String(data.page - 1))}
              >
                <ChevronLeft size={18} />
              </button>
              {Array.from({ length: pages }, (_, i) => (
                <button
                  key={i}
                  aria-current={data.page === i ? "page" : undefined}
                  onClick={() => change("page", String(i))}
                >
                  {i + 1}
                </button>
              ))}
              <button
                disabled={data.page + 1 >= pages}
                aria-label="Trang sau"
                onClick={() => change("page", String(data.page + 1))}
              >
                <ChevronRight size={18} />
              </button>
            </div>
          )}
        </section>
      </div>
    </div>
  );
}

export function Detail() {
  const { id } = useParams();
  const { data, waiting } = useData<Product>("products/" + id);
  if (!data || String(data.id) !== id) return waiting || <p>Đang tải…</p>;
  return <ProductView p={data} key={data.id} />;
}
const specSections: [string, RegExp][] = [
  [
    "Hiệu năng và bộ nhớ",
    /^(CPU|GPU|chipset|chip đồ họa|card màn hình|loại RAM|chuẩn RAM|tập lệnh|bus bộ nhớ|API đồ họa|loại ổ|dòng ổ|dung lượng$|RAM|SSD|vi xử lý|số nhân|số luồng|tốc độ|xung|boost|cache|kiến trúc|đồ họa|bộ nhớ|lưu trữ|dung lượng ổ|ổ cứng|tiến trình|kênh bộ nhớ|đọc|ghi|độ trễ)/i,
  ],
  [
    "Âm thanh",
    /âm thanh|^loa|số micro|^micro(?:phone)?$|chống ồn|driver|trở kháng|dải tần|codec/i,
  ],
  [
    "Camera và quay phim",
    /webcam|camera|ống kính|video|khẩu độ|tiêu cự|lấy nét|gimbal|kính ngắm|cảm biến ảnh|quay phim/i,
  ],
  [
    "Hiển thị và hình ảnh",
    /màn hình|tấm nền|độ phân giải|tỷ lệ|độ sáng|^tần số$|tần số quét|thời gian phản hồi|mặt kính cảm ứng|hiển thị|ảnh|góc nhìn/i,
  ],
  [
    "Kết nối và tương thích",
    /kết nối|^sim$|định vị|giao thức|ứng dụng quản lý|ứng dụng điều khiển|nền tảng|socket|bluetooth|wi-fi|tương thích|cổng|khe|hệ điều hành|giao tiếp|PCI|hỗ trợ|usb|ngàm|mạng di động/i,
  ],
  [
    "Nguồn điện và pin",
    /pin|sạc|thời gian (dùng|sử dụng|bay|phát)|nguồn|điện áp|công suất|hiệu suất|TDP|tần số điện/i,
  ],
  [
    "Cảm biến và điều khiển",
    /cảm biến|độ nhạy|tần số phản hồi|nút bấm|nút nhấn|phím chức năng|bảo mật/i,
  ],
  [
    "Thiết kế và kích thước",
    /kích thước|khối lượng|trọng lượng|màu|vật liệu|chất liệu|kiểu|thiết kế|chiều|đường kính|khung|dây đeo|chống nước|kháng nước|kháng bụi|thay dây|cổ tay|độ rộng dây|đèn bàn phím|đèn nền|đèn LED/i,
  ],
  ["Đặc tính khác", /.*/],
];

function ProductView({ p: initial }: { p: Product }) {
  const [p, update] = useState(initial);
  const nav = useNavigate(),
    { add, cart, categories } = useShop();
  const parent = categories.find((c) => c.id === p.parent_id);
  const sections = ["Thông tin", "Mô tả", "Thông số kỹ thuật", "Đánh giá"];
  const info = p.specs
    .split(";")
    .filter(Boolean)
    .map((v) => v.trim().split(/:(.*)/s));
  const [shared, share] = useState("");
  function jump(i: number) {
    choose(i);
    document.getElementById("part" + i)?.scrollIntoView({ block: "start" });
  }
  const stock = useData<{ quantity: number }>("stock/" + p.id);
  const { data } = useData<Page>(
    "products?size=100&category=" + (p.parent_id || p.category_id),
  );
  const [n, set] = useState(1),
    [tab, choose] = useState(0);
  const zoom = useRef<HTMLDialogElement>(null);
  const photos = [
    ...new Set([
      p.image,
      ...(p.gallery || "")
        .split(",")
        .map((s) => s.trim())
        .filter(Boolean),
    ]),
  ];
  const features = parseFeatures(p.description || "", photos, p.id);
  const [featureIndex, setFeatureIndex] = useState<number | null>(null);
  const activeFeature =
    featureIndex === null ? undefined : features[featureIndex];
  const manufacturer =
    manufacturerData[String(p.id) as keyof typeof manufacturerData];
  const paragraphs = (p.description || p.specs.split(";").join(" • ")).split(
    /\n\s*\n/,
  );
  const advice = paragraphs.length > 1 ? paragraphs.pop() : undefined;
  const sectionsBySpec = specSections.map(([title]) => ({
    title,
    rows: [] as string[][],
  }));
  for (const row of info) {
    const section = specSections.findIndex(([, pattern]) =>
      pattern.test(row[0]),
    );
    sectionsBySpec[section].rows.push(row);
  }
  function preview(index: number) {
    show(index);
    zoom.current?.showModal();
  }
  function illustration(i: number, feature?: (typeof features)[number]) {
    const title = feature?.title || "Ảnh " + (i + 1);
    return (
      <button
        className="storyPhoto"
        aria-label={`Phóng to ảnh minh họa ${title}`}
        onClick={() => {
          if (!feature) return preview(i);
          setFeatureIndex(i);
          zoom.current?.showModal();
        }}
      >
        <Photo
          p={{ name: p.name + " – " + title, image: feature?.src || photos[i] }}
        />
        <Maximize2 size={17} />
      </button>
    );
  }
  const swipeStart = useRef({ x: 0, y: 0 });
  const swipe = {
    onTouchStart: (e: React.TouchEvent) => {
      swipeStart.current = { x: e.touches[0].clientX, y: e.touches[0].clientY };
    },
    onTouchEnd: (e: React.TouchEvent) => {
      const dx = e.changedTouches[0].clientX - swipeStart.current.x;
      if (
        Math.abs(e.changedTouches[0].clientY - swipeStart.current.y) >
        Math.abs(dx)
      )
        return;
      if (Math.abs(dx) > 55) move(dx < 0 ? 1 : -1);
    },
  };
  const [current, show] = useState(0);
  const image = <Photo p={{ name: p.name, image: photos[current] }} />;
  function move(by: number) {
    if (activeFeature) {
      setFeatureIndex(
        (i) => ((i ?? 0) + by + features.length) % features.length,
      );
      return;
    }
    show((i) => (i + by + photos.length) % photos.length);
  }
  const group = data?.items || [],
    pos = group.findIndex((x) => x.id === p.id);
  const link = "/shop?category=" + p.category_id;
  const count = stock.data?.quantity || 0,
    existing = cart.find((i) => i.id === p.id)?.quantity || 0;
  const max = Math.min(count - existing, 20);
  function buy(checkout: boolean) {
    add(initial, n);
    nav(checkout ? "/thanh-toan" : "/gio");
  }
  return (
    <>
      <div className="trail">
        <Link to="/">Trang chủ</Link> / <Link to="/shop">Cửa hàng</Link> /{" "}
        {parent && (
          <>
            <Link to={"/shop?category=" + parent.id}>{parent.name}</Link> /{" "}
          </>
        )}
        <Link to={link}>{p.category}</Link> / <b>{p.name}</b>
        <div className="browsearrows">
          {group.length > 1 && (
            <Link
              aria-label="Sản phẩm trước"
              to={"/p/" + group[(pos + group.length - 1) % group.length].id}
            >
              <ChevronLeft />
            </Link>
          )}
          <Link aria-label="Cùng danh mục" to={link}>
            <LayoutGrid />
          </Link>
          {group.length > 1 && (
            <Link
              aria-label="Sản phẩm sau"
              to={"/p/" + group[(pos + 1) % group.length].id}
            >
              <ChevronRight />
            </Link>
          )}
        </div>
      </div>
      <div className="pills">
        {sections.map((t, i) => (
          <button key={t} aria-pressed={tab === i} onClick={() => jump(i)}>
            {t}
          </button>
        ))}
      </div>
      <section id="part0" className="detail productview">
        <div className="gallery">
          {!!p.percent && <b className="sale">−{p.percent}%</b>}
          <button
            aria-label="Phóng to ảnh"
            className="bigimage"
            {...swipe}
            onClick={() => zoom.current?.showModal()}
          >
            {image}
            <span className="viewCount" aria-live="polite">
              {current + 1} / {photos.length}
            </span>
            <Maximize2 size={22} />
          </button>
          {photos.length > 1 && (
            <div className="thumbs">
              {photos.map((src, i) => (
                <button
                  key={src}
                  aria-label={"Xem ảnh " + (i + 1)}
                  aria-pressed={current === i}
                  onClick={() => show(i)}
                >
                  <Photo
                    p={{ image: src, name: p.name + " – ảnh " + (i + 1) }}
                  />
                </button>
              ))}
            </div>
          )}
          <dialog
            ref={zoom}
            className="popup zoom"
            onClose={() => setFeatureIndex(null)}
            {...swipe}
            onKeyDown={(e) => {
              if (e.key === "ArrowLeft") move(-1);
              if (e.key === "ArrowRight") move(1);
            }}
            onClick={() => zoom.current?.close()}
          >
            <button className="close" aria-label="Đóng ảnh">
              <X />
            </button>
            {activeFeature ? (
              <img
                className="w-full"
                src={activeFeature.src}
                alt={activeFeature.title}
              />
            ) : (
              image
            )}
            {(activeFeature ? features.length : photos.length) > 1 && (
              <div className="zoomnav" onClick={(e) => e.stopPropagation()}>
                <button aria-label="Ảnh trước" onClick={() => move(-1)}>
                  <ChevronLeft />
                </button>
                <span aria-live="polite">
                  {(featureIndex ?? current) + 1} /{" "}
                  {activeFeature ? features.length : photos.length}
                </span>
                <button aria-label="Ảnh sau" onClick={() => move(1)}>
                  <ChevronRight />
                </button>
              </div>
            )}
          </dialog>
        </div>
        <div className="productinfo">
          <h1>{p.name}</h1>
          <div className="productmeta">
            <span>
              SKU <b>{p.sku}</b>
            </span>
            <Link to={"/shop?brand=" + p.brand_id}>{p.brand}</Link>
            <button onClick={() => jump(3)}>
              <Star size={17} fill="#efb500" color="#efb500" />
              {p.rating ? p.rating + " / 5" : "Chưa có đánh giá"}
            </button>
          </div>
          <div className="quickfacts">
            {info.slice(0, 4).map(([key, val], i) => (
              <div key={i}>
                {key}
                <b>{val}</b>
              </div>
            ))}
          </div>
          {p.percent && (
            <div className="saving">
              Tiết kiệm {money(p.list_price - p.price)} · Đến{" "}
              {new Date(p.ends_at!).toLocaleDateString("vi-VN")}
            </div>
          )}
          <Price p={p} />
          {stock.waiting || (
            <div className={"availability " + (!count ? "out" : "")}>
              {count ? (
                <>
                  <Check size={17} /> Còn {count} sản phẩm
                  {existing > 0 && (
                    <Link to="/gio">Đã có {existing} trong giỏ</Link>
                  )}
                </>
              ) : (
                "Tạm hết hàng"
              )}
            </div>
          )}
          <div className="purchase">
            <Qty n={n} set={set} max={max} />
            <button
              className="btn"
              disabled={max < n}
              onClick={() => buy(false)}
            >
              <ShoppingCart size={17} />
              Thêm vào giỏ
            </button>
            <button
              className="btn dark"
              disabled={max < n}
              onClick={() => buy(true)}
            >
              Mua ngay
            </button>
          </div>
          <div className="inline-actions">
            <Action p={p} kind="compare" full />
            <Action p={p} kind="wishlist" full />
            <button
              onClick={async () => {
                try {
                  await navigator.clipboard.writeText(location.href);
                  share("Đã chép liên kết");
                } catch {
                  window.prompt("Sao chép liên kết", location.href);
                }
              }}
            >
              <Share2 size={17} />
              {shared || "Chia sẻ"}
            </button>
          </div>
          <div className="delivery">
            <div>
              <Truck />
              <b>Giao hàng tận nơi</b>
              <strong>Miễn phí</strong>
              <small>Giao đến địa chỉ bạn cung cấp khi đặt hàng</small>
            </div>
            <div>
              <Banknote />
              <b>Thanh toán khi nhận hàng</b>
              <strong>COD</strong>
              <small>Trả tiền mặt cho nhân viên giao hàng</small>
            </div>
          </div>
        </div>
      </section>
      <Extras p={p} />
      <div className="readmore">
        <section id="part1">
          <h2>Mô tả sản phẩm</h2>
          {features.length ? (
            <div className="story featureStory">
              {features.map(({ title, body }, index) => (
                <div className="storyCopy" key={index}>
                  <div>
                    {index === 0 && <small>{p.name}</small>}
                    <h3>{title}</h3>
                    <p>{body}</p>
                  </div>
                  {illustration(index, features[index])}
                </div>
              ))}
            </div>
          ) : (
            <div className="story">
              <div>
                <small>
                  {p.brand} &nbsp; / &nbsp; {p.category}
                </small>
                <h3>{p.name}</h3>
                <p>{paragraphs.join("\n\n")}</p>
              </div>
              {illustration(Math.min(2, photos.length - 1))}
              {advice && (
                <div className="storyCopy">
                  <h3>
                    {productTopics[p.category_id] || "Thông tin chi tiết"}
                  </h3>
                  <p>{advice}</p>
                </div>
              )}
              {photos.length >= 5 && (
                <div className="detailShots">
                  {illustration(3)}
                  {illustration(4)}
                </div>
              )}
            </div>
          )}
        </section>
        <section id="part2">
          <h2>Thông số kỹ thuật</h2>
          <table className="specs">
            <tbody>
              <tr>
                <th colSpan={2} scope="rowgroup">
                  <BadgeCheck size={18} /> Tổng quan
                </th>
              </tr>
              <tr>
                <th>Thương hiệu</th>
                <td>
                  <Link to={"/shop?brand=" + p.brand_id}>{p.brand}</Link>
                </td>
              </tr>
              <tr>
                <th>Danh mục</th>
                <td>
                  <Link to={link}>{p.category}</Link>
                </td>
              </tr>
              <tr>
                <th>Mã SKU</th>
                <td>{p.sku}</td>
              </tr>
            </tbody>
            {sectionsBySpec
              .filter((s) => s.rows.length)
              .map(({ title, rows }) => (
                <tbody key={title}>
                  <tr>
                    <th colSpan={2} scope="rowgroup">
                      <ClipboardList size={18} /> {title}
                    </th>
                  </tr>
                  {rows.map(([key, value], i) => (
                    <tr key={i}>
                      <th scope="row">{key}</th>
                      <td>{value}</td>
                    </tr>
                  ))}
                </tbody>
              ))}
          </table>
          {manufacturer?.name === p.name && (
            <div className="manufacturer">
              {manufacturer.url ? (
                <>
                  <a
                    href={manufacturer.url}
                    target="_blank"
                    rel="noopener noreferrer"
                  >
                    Tài liệu {manufacturer.family ? "dòng sản phẩm " : ""}từ
                    hãng ↗
                  </a>
                  <p>
                    {manufacturer.family
                      ? "Tài liệu có thể bao gồm nhiều phiên bản. "
                      : ""}
                    Một số thông số có thể khác theo thị trường và cấu hình.
                  </p>
                </>
              ) : (
                <p>
                  Chưa tìm được tài liệu chính hãng khớp với mã này. Thông số
                  tham khảo từ nhà bán lẻ.
                </p>
              )}
            </div>
          )}
          {p.source_url && (
            <a
              className="sourceLink"
              href={p.source_url}
              target="_blank"
              rel="noopener noreferrer"
            >
              Xem nguồn thông số và hình ảnh tại{" "}
              {new URL(p.source_url).hostname.replace(/^www\./, "")} ↗
            </a>
          )}
        </section>
      </div>
      <Feedback product={p} update={update} />
      <Related p={p} />
    </>
  );
}

const pairs: Record<number, number[]> = {
  1: [220, 216],
  2: [218, 219],
  3: [1, 2],
  4: [1, 2],
  5: [1, 2],
  101: [220, 206],
  102: [215, 225],
  103: [227, 228],
  104: [1, 220],
  202: [204, 205],
  203: [208, 209],
  204: [202, 205],
  205: [204, 202],
  206: [204, 209],
  207: [209, 206],
  208: [209, 203],
  209: [208, 204],
};
function Extras({ p }: { p: Product }) {
  const ids =
    [204, 205].includes(p.category_id) && p.specs.includes("DDR5")
      ? [206, 208]
      : pairs[p.category_id] || pairs[p.parent_id || 0];
  if (!ids) return null;
  return (
    <section className="extras">
      <h2>Gợi ý mua kèm</h2>
      <div>
        {ids.map((id) => (
          <Pair key={id} id={id} exclude={p.id} />
        ))}
      </div>
    </section>
  );
}
function Pair({ id, exclude }: { id: number; exclude: number }) {
  const { data } = useData<Page>("products?size=8&category=" + id);
  const item = data?.items.find(
    (x) =>
      x.id !== exclude &&
      (id !== 204 || x.specs.includes("AM4")) &&
      (id !== 205 || x.specs.includes("DDR4")),
  );
  const { add, cart } = useShop();
  const count = cart.find((x) => x.id === item?.id)?.quantity || 0;
  if (!item) return null;
  return (
    <div className="pair">
      <Link to={"/p/" + item.id}>
        <Photo p={item} />
        <div>
          <small>{item.category}</small>
          <b>{item.name}</b>
          <Price p={item} />
        </div>
      </Link>
      {count ? (
        <Link className="link" to="/gio">
          Trong giỏ ({count})
        </Link>
      ) : (
        <button
          aria-label={"Thêm " + item.name + " vào giỏ"}
          onClick={() => add(item)}
        >
          <ShoppingCart size={19} />
        </button>
      )}
    </div>
  );
}
function Feedback({
  product,
  update,
}: {
  product: Product;
  update: (p: Product) => void;
}) {
  const { session } = useShop();
  const p = product;
  const [vote, set] = useState(0),
    [msg, say] = useState(""),
    [busy, pending] = useState(false);
  const total = product.votes?.reduce((n, v) => n + v.votes, 0) || 0;
  return (
    <section id="part3" className="feedback">
      <h2>Đánh giá sản phẩm</h2>
      <div className="reviews">
        <div>
          <strong>
            {product.rating || "–"}{" "}
            <Star size={24} fill="#efb500" color="#efb500" />
          </strong>
          <p>{total ? total + " lượt đánh giá" : "Chưa có đánh giá"}</p>
          {[5, 4, 3, 2, 1].map((i) => {
            const n = product.votes?.find((v) => v.stars === i)?.votes || 0;
            return (
              <div className="bar" key={i}>
                {i} sao <progress value={n} max={total || 1} />
                {n}
              </div>
            );
          })}
        </div>
        <form
          onSubmit={async (e) => {
            e.preventDefault();
            const form = e.currentTarget;
            const comment = String(new FormData(form).get("comment")).trim();
            pending(true);
            try {
              await api("ratings/" + p.id, "PUT", {
                stars: vote,
                comment: comment || undefined,
              });
              update(await api("products/" + p.id));
              form.reset();
              say("Đã lưu đánh giá của bạn.");
            } catch (e) {
              say((e as Error).message);
            } finally {
              pending(false);
            }
          }}
        >
          <h3>Chia sẻ trải nghiệm của bạn</h3>
          <div className="stars">
            {[1, 2, 3, 4, 5].map((i) => (
              <button
                key={i}
                type="button"
                aria-label={"Đánh giá " + i + " sao"}
                aria-pressed={i === vote}
                onClick={() => {
                  set(i);
                  say("");
                }}
              >
                <Star fill={i <= vote ? "currentColor" : "none"} />
              </button>
            ))}
          </div>
          <textarea
            name="comment"
            maxLength={1200}
            placeholder="Điều bạn thích và điều cần cải thiện…"
            aria-label="Nhận xét"
          />
          {session ? (
            <button className="btn" disabled={busy || !vote}>
              Gửi đánh giá
            </button>
          ) : (
            <Link className="link" to={"/tai-khoan?review=" + p.id}>
              Đăng nhập để đánh giá
            </Link>
          )}
          <p role="status">{msg}</p>
        </form>
      </div>
      {product.reviews?.map((r, i) => (
        <div className="opinion" key={i}>
          <MessageSquare size={18} /> <b>Khách hàng Anh Khôi</b>{" "}
          <span>{"★".repeat(r.stars)}</span>{" "}
          <small>{new Date(r.updated_at).toLocaleDateString("vi-VN")}</small>
          <p>{r.comment}</p>
        </div>
      ))}
    </section>
  );
}
