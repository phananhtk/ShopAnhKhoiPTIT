import { useState } from "react";
import { Link } from "react-router-dom";
import {
  ArrowLeft,
  ChevronLeft,
  ChevronRight,
  History,
  Search,
} from "lucide-react";
import { useData } from "./api";
import { Workspace, Heading } from "./Account";

type EventRow = {
  id: number;
  created_at: string;
  actor: string;
  action: string;
  target: string;
  status: number | null;
};
const actions: Record<string, string> = {
  PASSWORD: "Kiểm tra mật khẩu",
  INVITE: "Cấp mã ghép thiết bị",
  ENROLL: "Yêu cầu ghép thiết bị",
  ACTIVATE: "Kích hoạt MFA",
  RESET: "Đặt lại MFA",
  CHALLENGE: "Kiểm tra phiên xác thực",
  MFA: "Xác thực MFA",
  LOGOUT: "Đăng xuất",
  GET: "Xem dữ liệu",
  POST: "Tạo hoặc gửi",
  PUT: "Cập nhật",
  DELETE: "Xóa",
};
const resources: Record<string, string> = {
  ADMIN: "Tài khoản quản trị",
  products: "Sản phẩm",
  stock: "Tồn kho",
  orders: "Đơn hàng",
  categories: "Danh mục",
  brands: "Thương hiệu",
  password: "Mật khẩu",
  offer: "Khuyến mãi",
  invoice: "Hóa đơn",
  recipient: "Người nhận",
  resend: "Gửi lại email",
};
function target(path: string) {
  return path
    .split("/")
    .map((k) => resources[k] || "#" + k)
    .join(" · ");
}
export default function Audit() {
  const [page, go] = useState(0),
    [result, filter] = useState(""),
    [action, choose] = useState(""),
    [q, search] = useState("");
  const { data, waiting, reload } = useData<{
    items: EventRow[];
    total: number;
  }>(
    "admin/audit?" +
      new URLSearchParams({ q, result, action, page: String(page) }),
  );
  return (
    <Workspace
      title="Nhật ký quản trị"
      nav={
        <>
          <Link to="/">
            <ArrowLeft />
            Quản trị cửa hàng
          </Link>
          <Link to="/nhat-ky" aria-current="page">
            <History />
            Nhật ký hoạt động
          </Link>
        </>
      }
    >
      <Heading title="Nhật ký hoạt động" reload={reload} />
      <form
        className="auditTools"
        onSubmit={(e) => {
          e.preventDefault();
          go(0);
          search(String(new FormData(e.currentTarget).get("q")).trim());
        }}
      >
        <label>
          <Search size={17} />
          <input
            name="q"
            type="search"
            maxLength={120}
            placeholder="Email, mã đơn, mã sản phẩm…"
            aria-label="Tìm trong nhật ký"
          />
        </label>
        <select
          aria-label="Thao tác"
          value={action}
          onChange={(e) => {
            go(0);
            choose(e.target.value);
          }}
        >
          <option value="">Mọi thao tác</option>
          {Object.entries(actions).map(([key, v]) => (
            <option key={key} value={key}>
              {v}
            </option>
          ))}
        </select>
        <select
          aria-label="Kết quả"
          value={result}
          onChange={(e) => {
            go(0);
            filter(e.target.value);
          }}
        >
          <option value="">Mọi kết quả</option>
          <option value="ok">Thành công</option>
          <option value="failed">Thất bại</option>
          <option value="pending">Chưa có kết quả</option>
        </select>
        <button className="btn">Tìm</button>
      </form>
      {waiting}
      {data && (
        <>
          <div className="auditPage">
            <b>{data.total} sự kiện</b>
            <button
              aria-label="Trang trước"
              disabled={!page}
              onClick={() => go(page - 1)}
            >
              <ChevronLeft />
            </button>
            {page + 1} / {Math.max(1, Math.ceil(data.total / 20))}
            <button
              aria-label="Trang sau"
              disabled={data.total <= (page + 1) * 20}
              onClick={() => go(page + 1)}
            >
              <ChevronRight />
            </button>
          </div>
          {!data.items.length && <p>Không có sự kiện phù hợp.</p>}
          {data.items.map((e) => (
            <div className="eventRow" key={e.id}>
              <div>
                <b>{actions[e.action] || e.action}</b>
                <small>{target(e.target)}</small>
              </div>
              <div>
                {e.actor}
                <small>
                  {new Date(e.created_at).toLocaleString("vi-VN")} · #{e.id}
                </small>
              </div>
              <strong
                data-state={
                  !e.status ? "pending" : e.status >= 400 ? "failed" : "ok"
                }
              >
                {!e.status
                  ? "Chưa có kết quả"
                  : (e.status >= 400 ? "Thất bại" : "Thành công") +
                    " · " +
                    e.status}
              </strong>
            </div>
          ))}
        </>
      )}
    </Workspace>
  );
}
