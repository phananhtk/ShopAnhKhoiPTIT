import { Recovery } from "./Recovery";
import { useState, useEffect } from "react";
import { createRoot } from "react-dom/client";
import {
  BrowserRouter,
  Routes,
  Route,
  Link,
  useLocation,
} from "react-router-dom";
import { Auth, Account } from "./Account";
import {
  shop,
  useShop,
  useData,
  type Label,
  type Product,
  type Session,
  type Line,
} from "./api";
import "@fontsource/be-vietnam-pro/400.css";
import "@fontsource/be-vietnam-pro/600.css";
import "@fontsource/be-vietnam-pro/700.css";
import { Store, Home, Collection, Help } from "./Store";
import { Catalog, Detail } from "./Browse";
import { Basket, Receipt } from "./Checkout";
import "./shopping.css";
import "./account.css";
function App() {
  const [session, setSession] = useState<Session | null>(() => {
    const stored = JSON.parse(localStorage.sessionData || "null");
    if (stored?.user.role === "ADMIN") {
      localStorage.removeItem("sessionData");
      return null;
    }
    return stored;
  });
  const [cart, setCart] = useState<Line[]>(
    JSON.parse(localStorage.cart || "[]"),
  );
  const cats = useData<Label[]>("categories"),
    brands = useData<Label[]>("brands");
  const loc = useLocation();
  useEffect(() => {
    window.scrollTo(0, 0);
  }, [loc]);
  function login(s: Session | null) {
    localStorage.sessionData = JSON.stringify(s);
    setSession(s);
    cats.reload();
    brands.reload();
  }
  function save(items: Line[]) {
    localStorage.cart = JSON.stringify(items);
    setCart(items);
  }
  function add(p: Product, n = 1) {
    save(
      cart.some((i) => i.id === p.id)
        ? cart.map((i) =>
            i.id === p.id ? { ...p, quantity: i.quantity + n } : i,
          )
        : [...cart, { ...p, quantity: n }],
    );
  }
  return (
    <shop.Provider
      value={{
        session,
        login,
        cart,
        save,
        add,
        categories: cats.data || [],
        brands: brands.data || [],
        refresh() {
          cats.reload();
          brands.reload();
        },
      }}
    >
      <Store>
        <main className="wrap">
          {cats.error && cats.waiting}
          {brands.error && brands.waiting}
          <Routes>
            <Route path="/" element={<Home />} />
            <Route path="/yeu-thich" element={<Collection kind="wishlist" />} />
            <Route path="/so-sanh" element={<Collection kind="compare" />} />
            <Route path="/ho-tro" element={<Help />} />
            <Route path="/quen-mat-khau" element={<Recovery />} />
            <Route path="/shop" element={<Catalog />} />
            <Route path="/p/:id" element={<Detail />} />
            <Route path="/gio" element={<Basket key="cart" />} />
            <Route
              path="/thanh-toan"
              element={<Basket key="checkout" checkout />}
            />
            <Route
              path="/tai-khoan"
              element={session ? <Account /> : <Auth />}
            />
            <Route
              path="/dang-ky"
              element={session ? <Account /> : <Auth register />}
            />
            <Route
              path="/don-hang"
              element={session ? <Account history /> : <Auth />}
            />
            <Route path="/don/:id" element={session ? <Receipt /> : <Auth />} />
            <Route path="*" element={<Link to="/">Về trang chủ</Link>} />
          </Routes>
        </main>
      </Store>
    </shop.Provider>
  );
}
createRoot(document.getElementById("root")!).render(
  <BrowserRouter>
    <App />
  </BrowserRouter>,
);
import "./catalog.css";
