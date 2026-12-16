import {
  Workspace,
  Heading,
  Metrics,
  Orders,
  Finder,
  matches,
} from "./Account";
import {
  ShoppingBag,
  Boxes,
  Warehouse,
  LayoutGrid,
  Tags,
  Percent,
  History,
  UserRound,
  Plus,
  CheckCircle2,
} from "lucide-react";
import { Link } from "react-router-dom";
import { useState } from "react";
import {
  useData,
  useShop,
  api,
  money,
  Photo,
  type Product,
  type Order,
} from "./api";
type Stock = {
  product_id: number;
  quantity: number;
  low_stock: boolean;
  last_change: number | null;
};

function StockChange({ stock }: { stock?: Stock }) {
  if (stock?.last_change == null) return null;
  return (
    <small>
      Biến động gần nhất · {stock.last_change > 0 ? "+" : ""}{stock.last_change}
      {stock.low_stock && (
        <b className="text-amber-800"> · {stock.quantity ? "Sắp hết hàng" : "Hết hàng"}</b>
      )}
    </small>
  );
}

const sections = [
  "Đơn hàng",
  "Sản phẩm",
  "Tồn kho",
  "Danh mục",
  "Thương hiệu",
  "Khuyến mãi",
];
export default function Admin() {
  const [query, search] = useState(""),
    [busy, wait] = useState(false),
    [notice, notify] = useState("");
  const [tab, choose] = useState(0),
    [error, set] = useState(""),
    [editing, edit] = useState<Product | null>();
  const { categories, brands, refresh } = useShop();
  const orders = useData<Order[]>("admin/orders"),
    products = useData<Product[]>("admin/products"),
    stocks = useData<Stock[]>("admin/stock");
  function reload() {
    orders.reload();
    products.reload();
    stocks.reload();
    refresh();
  }
  async function send(path: string, body: unknown, method = "PUT") {
    if (busy) return false;
    set("");
    notify("");
    wait(true);
    try {
      await api("admin/" + path, method, body);
      edit(undefined);
      reload();
      if (path.startsWith("stock/")) window.setTimeout(stocks.reload, 1800);
      if (path.startsWith("orders/")) window.setTimeout(orders.reload, 1800);
      notify(method === "DELETE" ? "Đã xóa thành công." : "Đã lưu thay đổi.");
      return true;
    } catch (e) {
      set((e as Error).message);
      return false;
    } finally {
      wait(false);
    }
  }
  const table = tab === 3 ? "categories" : "brands";
  const fields = {
    name: "Tên sản phẩm",
    sku: "Mã SKU",
    price: "Giá niêm yết (₫)",
    image: "Ảnh (số 1–48 hoặc URL)",
    specs: "Thông số (Tên: giá trị;Tên: giá trị)",
  };
  const list = products.data?.filter((p) =>
    matches(p.sku + " " + p.name + " " + p.category + " " + p.brand, query),
  );
  const inventory = new Map(stocks.data?.map(row => [row.product_id, row]));
  const icons = [ShoppingBag, Boxes, Warehouse, LayoutGrid, Tags, Percent];
  return (
    <Workspace
      title="Quản trị cửa hàng"
      nav={
        <>
          {sections.map((s, i) => {
            const Icon = icons[i];
            return (
              <button
                key={s}
                disabled={busy}
                aria-current={tab === i ? "page" : undefined}
                onClick={() => {
                  choose(i);
                  edit(undefined);
                  search("");
                  notify("");
                  set("");
                }}
              >
                <Icon />
                {s}
              </button>
            );
          })}
          <Link to="/nhat-ky">
            <History />
            Nhật ký hoạt động
          </Link>
          <Link to="/mat-khau">
            <UserRound />
            Đổi mật khẩu
          </Link>
        </>
      }
    >
      <Heading
        title={
          tab ? "Quản lý " + sections[tab].toLowerCase() : "Quản trị cửa hàng"
        }
        reload={() => {
          set("");
          notify("");
          reload();
        }}
      />
      {error && <p role="alert">{error}</p>}
      {notice && (
        <p className="saved" role="status">
          <CheckCircle2 size={17} />
          {notice}
        </p>
      )}
      {tab === 0 && (
        <>
          {orders.waiting}
          {orders.data && <Metrics orders={orders.data} admin />}
          <div hidden={!orders.data}>
            <Orders orders={orders.data ?? []} send={send} busy={busy} />
          </div>
        </>
      )}
      {tab !== 0 && (
        <fieldset disabled={busy} className="adminbox" key={tab}>
          <div className="recordtools">
            <Finder
              value={query}
              change={search}
              hint={
                tab === 3 || tab === 4
                  ? "Tìm theo tên"
                  : "Tên sản phẩm, SKU, thương hiệu"
              }
            />
            {tab === 1 && editing === undefined && (
              <button className="btn" onClick={() => edit(null)}>
                <Plus size={17} />
                Thêm sản phẩm
              </button>
            )}
          </div>
          {list?.length === 0 && tab !== 3 && tab !== 4 && (
            <p>Không tìm thấy sản phẩm phù hợp.</p>
          )}
          {tab === 5 && (
            <>
              {products.waiting}
              <p>
                Nhập mức giảm từ 1 đến 90% và số ngày áp dụng kể từ lúc lưu.
                Nhập 0% để dừng ưu đãi.
              </p>
              {list?.map((p) => (
                <form
                  className="row promoedit"
                  key={p.id}
                  onSubmit={(e) => {
                    e.preventDefault();
                    send(
                      "products/" + p.id + "/offer",
                      Object.fromEntries(new FormData(e.currentTarget)),
                    );
                  }}
                >
                  <div className="thumb">
                    <Photo p={p} />
                  </div>
                  <div className="prodname">
                    <b>{p.name}</b>
                    <p>{money(p.price)}</p>
                    {p.ends_at && (
                      <small>
                        Hết hạn {new Date(p.ends_at).toLocaleString("vi-VN")}
                      </small>
                    )}
                  </div>
                  <label>
                    Giảm (%){" "}
                    <input
                      required
                      className="w-22"
                      name="percent"
                      type="number"
                      min="0"
                      max="90"
                      defaultValue={p.percent || 0}
                    />
                  </label>
                  <label>
                    Số ngày{" "}
                    <input
                      className="w-22"
                      required
                      name="days"
                      type="number"
                      min="1"
                      max="365"
                      defaultValue={7}
                    />
                  </label>
                  <button className="btn">Lưu</button>
                </form>
              ))}
            </>
          )}
          {tab === 1 && editing !== undefined && (
            <form
              className="editor"
              key={editing?.id || 0}
              onSubmit={(e) => {
                e.preventDefault();
                let values = Object.fromEntries(new FormData(e.currentTarget));
                send(
                  "products" + (editing ? "/" + editing.id : ""),
                  { ...values, active: !!values.active },
                  editing ? "PUT" : "POST",
                );
              }}
            >
              <h3>{editing ? "Chỉnh sửa sản phẩm" : "Thêm sản phẩm"}</h3>
              {Object.entries(fields).map(([k, v]) => (
                <label key={k}>
                  {v}
                  <input
                    className="w-full"
                    required
                    name={k}
                    type={k === "price" ? "number" : "text"}
                    min="1"
                    defaultValue={String(editing?.[k as keyof Product] ?? "")}
                  />
                </label>
              ))}
              <label>
                Ảnh bổ sung (các đường dẫn cách nhau bằng dấu phẩy)
                <textarea
                  className="w-full"
                  name="gallery"
                  rows={2}
                  maxLength={4096}
                  defaultValue={editing?.gallery}
                />
              </label>
              <label>
                Mô tả sản phẩm
                <textarea
                  className="w-full"
                  name="description"
                  rows={10}
                  maxLength={5000}
                  defaultValue={editing?.description}
                />
                <small>
                  Giữ các mã [F1], [F2], [F3] để dùng hình minh họa riêng đã có
                  của mẫu. Với sản phẩm mới, dùng “## [2] Tiêu đề” để chọn ảnh
                  thứ 2 trong thư viện. Viết nội dung ở dòng sau và cách các mục
                  một dòng trống.
                </small>
              </label>
              <label>
                Danh mục
                <select
                  className="w-full mt-1"
                  aria-label="Danh mục"
                  name="category_id"
                  defaultValue={editing?.category_id}
                >
                  {categories.map((c) => (
                    <option value={c.id} key={c.id}>
                      {c.parent_id
                        ? categories.find((x) => x.id === c.parent_id)?.name +
                          " / "
                        : ""}
                      {c.name}
                    </option>
                  ))}
                </select>
              </label>
              <label>
                Thương hiệu
                <select
                  className="w-full mt-1"
                  aria-label="Thương hiệu"
                  name="brand_id"
                  defaultValue={editing?.brand_id}
                >
                  {brands.map((c) => (
                    <option value={c.id} key={c.id}>
                      {c.name}
                    </option>
                  ))}
                </select>
              </label>
              <label>
                <input
                  type="checkbox"
                  name="active"
                  defaultChecked={editing?.active ?? true}
                />{" "}
                Đang bán
              </label>
              <button className="btn">Lưu sản phẩm</button>
              <button type="button" onClick={() => edit(undefined)}>
                Hủy
              </button>
            </form>
          )}
          {(tab === 1 || tab === 2) && (
            <>
              {products.waiting}
              {tab === 2 && stocks.waiting}
              {list?.map((p) => (
                <div className="row" key={p.id}>
                  <div className="thumb">
                    <Photo p={p} />
                  </div>
                  <span className="prodname">
                    <b>{p.name}</b>
                    <small>
                      {p.sku} · {p.active ? "Đang bán" : "Đã ẩn"}
                    </small>
                    {tab === 2 && <StockChange stock={inventory.get(p.id)} />}
                  </span>
                  {tab === 1 ? (
                    <>
                      <strong>{money(p.price)}</strong>
                      <button
                        className="link"
                        onClick={() => {
                          edit(p);
                          requestAnimationFrame(() =>
                            document
                              .querySelector(".editor")
                              ?.scrollIntoView({ block: "center" }),
                          );
                        }}
                      >
                        Sửa
                      </button>
                    </>
                  ) : (
                    stocks.data && (
                      <form
                        className="flex gap-3"
                        onSubmit={(e) => {
                          e.preventDefault();
                          send("stock/" + p.id, {
                            quantity: Number(
                              new FormData(e.currentTarget).get("qty"),
                            ),
                          });
                        }}
                      >
                        <input
                          className="w-24"
                          aria-label={p.name}
                          type="number"
                          min="0"
                          name="qty"
                          required
                          defaultValue={
                            inventory.get(p.id)?.quantity ?? 0
                          }
                        />
                        <button className="link">Lưu</button>
                      </form>
                    )
                  )}
                </div>
              ))}
            </>
          )}
          {(tab === 3 || tab === 4) && (
            <div key={tab}>
              {[
                { id: 0, name: "" },
                ...(tab === 3 ? categories : brands).filter((c) =>
                  matches(c.name, query),
                ),
              ].map((c) => (
                <form
                  className="row"
                  key={c.id + c.name}
                  onSubmit={async (e) => {
                    e.preventDefault();
                    const form = e.currentTarget;
                    const ok = await send(
                      table + (c.id ? "/" + c.id : ""),
                      Object.fromEntries(new FormData(e.currentTarget)),
                      c.id ? "PUT" : "POST",
                    );
                    if (ok && !c.id) form.reset();
                  }}
                >
                  {tab === 3 &&
                    (!c.id ? (
                      <select aria-label="Danh mục cha" name="parent_id">
                        <option value="">Danh mục gốc</option>
                        {categories
                          .filter((x) => !x.parent_id)
                          .map((x) => (
                            <option key={x.id} value={x.id}>
                              {x.name}
                            </option>
                          ))}
                      </select>
                    ) : (
                      c.parent_id && (
                        <small>
                          {categories.find((x) => x.id === c.parent_id)?.name} /
                        </small>
                      )
                    ))}
                  <input
                    name="name"
                    aria-label={c.name || sections[tab]}
                    placeholder={"Tên " + sections[tab].toLowerCase() + " mới"}
                    defaultValue={c.name}
                    required
                  />
                  <button className="link">{c.id ? "Lưu" : "Thêm"}</button>
                  {!!c.id && (
                    <button
                      type="button"
                      onClick={() => {
                        if (confirm("Xóa " + c.name + "?"))
                          send(table + "/" + c.id, undefined, "DELETE");
                      }}
                    >
                      Xóa
                    </button>
                  )}
                </form>
              ))}
            </div>
          )}
        </fieldset>
      )}
    </Workspace>
  );
}
