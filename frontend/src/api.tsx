import { useState, useEffect, createContext, useContext } from "react";
export type Label = {
  id: number;
  name: string;
  parent_id?: number;
  total?: number;
  model_total?: number;
  image?: string;
};
export type Product = Label & {
  price: number;
  list_price: number;
  percent: number | null;
  ends_at: string | null;
  rating: number | null;
  sku: string;
  category_id: number;
  brand_id: number;
  category: string;
  brand: string;
  image: string;
  specs: string;
  description?: string;
  gallery?: string;
  source_url?: string;
  votes?: { stars: number; votes: number }[];
  reviews?: { stars: number; comment: string; updated_at: string }[];
  active: boolean;
};
export type Line = Product & { quantity: number };
export type Order = {
  id: number;
  recipient: string;
  phone: string;
  address: string;
  total: number;
  status: string;
  created_at: string;
  items: Line[];
};
export type Session = {
  token: string;
  user: Label & { email: string; phone?: string; role: string };
};
export const shop = createContext<{
  session: Session | null;
  login: (s: Session | null) => void;
  cart: Line[];
  save: (l: Line[]) => void;
  categories: Label[];
  brands: Label[];
  refresh: () => void;
  add: (p: Product, n?: number) => void;
}>(null!);
export const useShop = () => useContext(shop);
export const money = (n: number) => n.toLocaleString("vi-VN") + " ₫";
export const status: Record<string, string> = {
  PLACED: "Đã đặt",
  CONFIRMED: "Đã xác nhận",
  COMPLETED: "Hoàn tất",
};
export async function api(
  path: string,
  method = "GET",
  data?: unknown,
  key?: string,
) {
  const internal = import.meta.env.MODE === "admin";
  const token = internal
    ? sessionStorage.getItem("staffToken")
    : JSON.parse(localStorage.sessionData || "null")?.token;
  const r = await fetch("/api/" + path, {
    method,
    headers: {
      "Content-Type": "application/json",
      ...(token && (internal || /^(admin|orders|me|ratings)(\/|$)/.test(path))
        ? { Authorization: "Bearer " + token }
        : {}),
      ...(key ? { "Idempotency-Key": key } : {}),
    },
    body: JSON.stringify(data),
  });
  if (
    internal &&
    token &&
    [401, 403].includes(r.status) &&
    sessionStorage.getItem("staffToken") === token
  ) {
    window.dispatchEvent(new Event("staff-expired"));
  }
  const body = await r.json().catch(() => null);
  if (!r.ok)
    throw Error(
      body?.message ||
        (
          {
            401: "Vui lòng đăng nhập lại",
            403: "Bạn không có quyền truy cập",
            503: "Dịch vụ chưa sẵn sàng",
          } as Record<number, string>
        )[r.status] ||
        "Không thể xử lý yêu cầu (" + r.status + ")",
    );
  return body;
}
export function useData<T>(path: string) {
  const [rev, update] = useState(0);
  const [state, set] = useState<{ data?: T; error?: string }>({});
  useEffect(() => {
    let live = true;
    set({});
    api(path)
      .then((data) => live && set({ data }))
      .catch((e) => live && set({ error: e.message }));
    return () => {
      live = false;
    };
  }, [path, rev]);
  const reload = () => update((x) => x + 1);
  return {
    ...state,
    reload,
    waiting: state.error ? (
      <div role="alert">
        {state.error}{" "}
        <button type="button" className="link" onClick={reload}>
          Thử lại
        </button>
      </div>
    ) : !state.data ? (
      <p>Đang tải…</p>
    ) : null,
  };
}
export function Photo({ p }: { p: Pick<Product, "name" | "image"> }) {
  const n = Number(p.image) - 1;
  return n >= 0 && n < 48 ? (
    <div
      role="img"
      aria-label={p.name}
      className="photo"
      style={{
        backgroundImage:
          n >= 32 ? "url(/pc.png)" : n >= 16 ? "url(/extra.png)" : undefined,
        backgroundPosition:
          ((n % 4) * 100) / 3 +
          "% " +
          (Math.floor((n % 16) / 4) * 100) / 3 +
          "%",
      }}
    />
  ) : (
    <img
      className="aspect-square object-contain w-full"
      src={p.image}
      alt={p.name}
    />
  );
}
