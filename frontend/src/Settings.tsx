import { useState } from "react";
import { Link, useNavigate } from "react-router-dom";
import {
  MapPin,
  Plus,
  Pencil,
  Trash2,
  CheckCircle2,
  ArrowLeft,
  Eye,
  EyeOff,
  LockKeyhole,
} from "lucide-react";
import { api, useShop, useData } from "./api";
type Address = {
  id: number;
  recipient: string;
  phone: string;
  address: string;
  city: string;
  ward: string;
  is_default: boolean;
};
const endpoint = "me/addresses";
function ShippingFields({ item, busy }: { item?: Address; busy: boolean }) {
  const user = useShop().session!.user;
  return (
    <fieldset className="fields" disabled={busy}>
      <label>
        Họ và tên <i>*</i>
        <input
          name="recipient"
          required
          autoComplete="name"
          maxLength={100}
          defaultValue={item?.recipient ?? user.name}
          placeholder="Người nhận"
        />
      </label>
      <label>
        Số điện thoại <i>*</i>
        <input
          name="phone"
          defaultValue={item?.phone ?? user.phone}
          type="tel"
          autoComplete="tel"
          pattern="(0|[+]84)[0-9]{9,10}"
          title="Nhập số điện thoại Việt Nam bắt đầu bằng 0 hoặc +84, không có khoảng trắng"
          placeholder="0901234567"
          required
        />
      </label>
      <label>
        Tỉnh / Thành phố
        <input
          name="city"
          defaultValue={item?.city}
          maxLength={60}
          placeholder="Ví dụ, Hà Nội"
          autoComplete="address-level1"
        />
      </label>
      <label>
        Phường / Xã
        <input
          name="ward"
          defaultValue={item?.ward}
          maxLength={60}
          placeholder="Phường hoặc xã"
          autoComplete="address-level2"
        />
      </label>
      <label className="street">
        Địa chỉ nhận hàng <i>*</i>
        <textarea
          required
          name="address"
          defaultValue={item?.address}
          autoComplete="street-address"
          rows={3}
          maxLength={176}
          placeholder="Số nhà, tên đường, tòa nhà và thông tin chỉ dẫn"
        />
      </label>
    </fieldset>
  );
}
function locationText(a: Address) {
  return [a.address, a.ward, a.city].filter(Boolean).join(", ");
}
export function ShippingPicker({ busy }: { busy: boolean }) {
  const { data, waiting, error } = useData<Address[]>(endpoint);
  const [chosen, select] = useState<number>();
  const item = data?.find((a) =>
    chosen === undefined ? a.is_default : a.id === chosen,
  );
  return (
    <>
      <div className="addresspick">
        <div className="bookhead">
          <b>
            <MapPin size={17} />
            Địa chỉ giao hàng
          </b>
          <Link className="link" to="/tai-khoan?section=addresses&return">
            Sổ địa chỉ
          </Link>
        </div>
        {waiting}
        {!!data?.length && (
          <>
            <select
              aria-label="Địa chỉ đã lưu"
              value={item?.id ?? 0}
              disabled={busy}
              onChange={(e) => select(+e.target.value)}
            >
              {data.map((a) => (
                <option key={a.id} value={a.id}>
                  {a.is_default ? "Mặc định · " : ""}
                  {a.recipient} · {locationText(a)}
                </option>
              ))}
              <option value={0}>Nhập địa chỉ khác</option>
            </select>
            <small>
              {item
                ? "Thay đổi bên dưới chỉ áp dụng cho đơn này."
                : "Nhập thông tin giao hàng cho đơn này."}
            </small>
          </>
        )}
        {data?.length === 0 && (
          <small>Nhập địa chỉ bên dưới hoặc thêm vào sổ để dùng lại.</small>
        )}
      </div>
      {(data || error) && (
        <ShippingFields key={item?.id ?? 0} item={item} busy={busy} />
      )}
    </>
  );
}

export function Settings({ password }: { password: boolean }) {
  const { session, login } = useShop(),
    user = session!.user,
    nav = useNavigate();
  const [email, change] = useState(user.email),
    [busy, wait] = useState(false),
    [error, fail] = useState(""),
    [show, reveal] = useState(false);
  const confirm = password || email.trim().toLowerCase() !== user.email;
  return (
    <form
      className="settingsbox"
      onSubmit={async (e) => {
        e.preventDefault();
        const form = new FormData(e.currentTarget);
        const currentPassword = form.get("currentPassword"),
          newPassword = form.get("newPassword");
        if (password && newPassword !== form.get("repeat"))
          return fail("Mật khẩu xác nhận chưa khớp.");
        if (password && newPassword === currentPassword)
          return fail("Mật khẩu mới phải khác mật khẩu hiện tại.");
        wait(true);
        fail("");
        try {
          if (password) {
            await api("me/password", "PUT", { currentPassword, newPassword });
            login(null);
            nav(
              import.meta.env.MODE === "admin"
                ? "/?changed"
                : "/tai-khoan?changed",
              { replace: true },
            );
          } else {
            const updated = await api("me", "PUT", {
              name: String(form.get("name")).trim(),
              phone: form.get("phone"),
              email: email.trim(),
              currentPassword,
            });
            login({ ...session!, user: updated });
            nav("/tai-khoan?saved", { replace: true });
          }
        } catch (e) {
          fail((e as Error).message);
        } finally {
          wait(false);
        }
      }}
    >
      <fieldset className="fields" disabled={busy}>
        {!password && (
          <>
            <label>
              Họ và tên <i>*</i>
              <input
                name="name"
                autoComplete="name"
                required
                maxLength={80}
                defaultValue={user.name}
              />
            </label>
            <label>
              Số điện thoại
              <input
                type="tel"
                name="phone"
                autoComplete="tel"
                pattern="(0|[+]84)[0-9]{9,10}"
                placeholder="0901234567"
                defaultValue={user.phone}
              />
            </label>
            <label className="street">
              Email đăng nhập <i>*</i>
              <input
                type="email"
                name="email"
                autoComplete="email"
                maxLength={150}
                required
                value={email}
                onChange={(e) => change(e.target.value)}
              />
            </label>
          </>
        )}
        {confirm && (
          <>
            <div className="bookhead street">
              <small>
                {password
                  ? "Dùng ít nhất 8 ký tự. Sau khi đổi, bạn cần đăng nhập lại."
                  : "Nhập mật khẩu hiện tại để xác nhận thay đổi email."}
              </small>
              <button
                type="button"
                className="link"
                onClick={() => reveal(!show)}
              >
                {show ? <EyeOff size={17} /> : <Eye size={17} />}
                {show ? "Ẩn" : "Hiện"} mật khẩu
              </button>
            </div>
            {(password
              ? ["currentPassword", "newPassword", "repeat"]
              : ["currentPassword"]
            ).map((name, i) => (
              <label key={name} className={i ? "" : "street"}>
                {
                  [
                    "Mật khẩu hiện tại",
                    "Mật khẩu mới",
                    "Nhập lại mật khẩu mới",
                  ][i]
                }{" "}
                <i>*</i>
                <input
                  type={show ? "text" : "password"}
                  autoComplete={i ? "new-password" : "current-password"}
                  name={name}
                  required
                  minLength={8}
                  maxLength={72}
                />
              </label>
            ))}
          </>
        )}
      </fieldset>
      {error && <p role="alert">{error}</p>}
      <div className="profiletools">
        <button className="btn" disabled={busy}>
          {password ? <LockKeyhole size={17} /> : <CheckCircle2 size={17} />}
          {password ? "Đổi mật khẩu" : "Lưu thay đổi"}
        </button>
        <Link to={import.meta.env.MODE === "admin" ? "/" : "/tai-khoan"}>
          Hủy
        </Link>
      </div>
    </form>
  );
}

export function AddressBook({ checkout }: { checkout: boolean }) {
  const { data, waiting } = useData<Address[]>(endpoint);
  const [rows, update] = useState<Address[]>(),
    [busy, wait] = useState(false),
    [error, fail] = useState(""),
    [notice, notify] = useState("");
  const [editing, edit] = useState<Address | null>(),
    [deleting, remove] = useState<number>();
  const list = rows ?? data ?? [];
  function reset() {
    edit(undefined);
    remove(undefined);
    fail("");
    notify("");
  }
  async function save(
    path: string,
    method: string,
    message: string,
    body?: unknown,
  ) {
    if (busy) return;
    wait(true);
    fail("");
    notify("");
    try {
      update(await api(endpoint + path, method, body));
      reset();
      notify(message);
    } catch (e) {
      fail((e as Error).message);
    } finally {
      wait(false);
    }
  }
  return (
    <>
      <div className="bookhead">
        {checkout ? (
          <Link to="/thanh-toan" className="link">
            <ArrowLeft size={17} />
            Quay lại thanh toán
          </Link>
        ) : (
          <small>{list.length} địa chỉ giao hàng</small>
        )}
        {editing === undefined && (
          <button
            className="btn"
            disabled={busy || !data}
            onClick={() => {
              reset();
              edit(null);
            }}
          >
            <Plus size={17} />
            Thêm địa chỉ
          </button>
        )}
      </div>
      {waiting}
      {notice && (
        <div role="status" className="saved">
          <CheckCircle2 size={18} />
          {notice}
        </div>
      )}
      {editing !== undefined ? (
        <form
          className="settingsbox"
          onSubmit={(e) => {
            e.preventDefault();
            const f = new FormData(e.currentTarget);
            save(
              editing ? "/" + editing.id : "",
              editing ? "PUT" : "POST",
              editing ? "Đã cập nhật địa chỉ." : "Đã thêm địa chỉ.",
              { ...Object.fromEntries(f), is_default: f.has("is_default") },
            );
          }}
        >
          <h3>{editing ? "Sửa địa chỉ" : "Địa chỉ mới"}</h3>
          <ShippingFields item={editing ?? undefined} busy={busy} />
          {!editing?.is_default && list.length > 0 ? (
            <label className="defaultcheck">
              <input type="checkbox" name="is_default" />
              Đặt làm địa chỉ mặc định
            </label>
          ) : (
            <small>Đây là địa chỉ mặc định khi thanh toán.</small>
          )}
          {error && <p role="alert">{error}</p>}
          <div className="profiletools">
            <button className="btn" disabled={busy}>
              Lưu địa chỉ
            </button>
            <button type="button" disabled={busy} onClick={reset}>
              Hủy
            </button>
          </div>
        </form>
      ) : (
        <>
          {error && <p role="alert">{error}</p>}
          {data && !list.length && (
            <div className="workempty records">
              <MapPin />
              <h3>Chưa có địa chỉ giao hàng</h3>
              <small>Thêm địa chỉ để tự điền thông tin khi thanh toán.</small>
            </div>
          )}
          <div className="addressgrid">
            {list.map((a) => (
              <section
                key={a.id}
                className={"addresscard " + (a.is_default ? "primary" : "")}
              >
                <div className="bookhead">
                  <b>
                    <MapPin size={18} />
                    {a.recipient}
                  </b>
                  {a.is_default && <span>Mặc định</span>}
                </div>
                <div>{a.phone}</div>
                <p>{locationText(a)}</p>
                {deleting === a.id ? (
                  <div className="confirmdelete">
                    <b>Xóa địa chỉ này?</b>
                    <button
                      className="removeaddr"
                      disabled={busy}
                      onClick={() =>
                        save("/" + a.id, "DELETE", "Đã xóa địa chỉ.")
                      }
                    >
                      Xác nhận xóa
                    </button>
                    <button disabled={busy} onClick={reset}>
                      Hủy
                    </button>
                  </div>
                ) : (
                  <div className="profiletools">
                    <button
                      className="link"
                      disabled={busy}
                      onClick={() => {
                        reset();
                        edit(a);
                      }}
                    >
                      <Pencil size={15} />
                      Sửa
                    </button>
                    <button
                      className="removeaddr"
                      disabled={busy}
                      onClick={() => {
                        reset();
                        remove(a.id);
                      }}
                    >
                      <Trash2 size={15} />
                      Xóa
                    </button>
                    {!a.is_default && (
                      <button
                        className="link"
                        disabled={busy}
                        onClick={() =>
                          save(
                            "/" + a.id + "/default",
                            "PUT",
                            "Đã đổi địa chỉ mặc định.",
                          )
                        }
                      >
                        Đặt mặc định
                      </button>
                    )}
                  </div>
                )}
              </section>
            ))}
          </div>
        </>
      )}
    </>
  );
}
