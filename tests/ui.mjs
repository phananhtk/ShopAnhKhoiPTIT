import { staffToken, useStaff } from "./staff-session.mjs";
import { chromium } from "playwright-core";
const b = await chromium.launch({ channel: "chrome", headless: true });
const base = "http://127.0.0.1:5173";
async function page(width = 1440) {
  const p = await b.newPage({ viewport: { width, height: 900 } });
  p.setDefaultTimeout(7000);
  p.on("pageerror", (e) => console.error(e));
  p.on("response", (r) => {
    if (r.status() >= 400) console.error(r.status(), r.url());
  });
  await p.goto(base);
  await p.locator("article").first().waitFor();
  await p.waitForTimeout(450);
  if (
    !(await p.evaluate(
      () => document.documentElement.scrollWidth <= innerWidth,
    ))
  )
    throw Error("overflow");

  return p;
}
const click = (p, name) => p.getByText(name, { exact: true }).first().click();
async function login(p, user) {
  await click(p, "Đăng nhập");
  await p.locator("[name=email]").fill(user + "@mach.vn");
  await p.locator("[name=password]").fill("Demo1234!");
  await p.locator("form.panel button.btn").click();
  await p.getByText("Đăng xuất").waitFor();
}
try {
  const p = await page(),
    a = await page(390);
  await login(p, "customer");
  await click(p, "Điện thoại");
  await p.locator("[name=brand]").selectOption("211");
  await click(p, "Lọc");
  await click(p, "Xiaomi 14T Pro 12GB/512GB");
  await click(p, "Thêm vào giỏ");
  await p.locator("[aria-label=Tăng]").click();
  await click(p, "Tiến hành thanh toán");
  await p.locator("[name=phone]").fill("0909123456");
  await p.locator("[name=address]").fill("Hà Nội");
  await click(p, "Đặt hàng COD");
  await p.getByText("Đã đặt", { exact: true }).waitFor();
  const id = p.url().split("/").at(-1);
  await click(p, "Đơn hàng của tôi");
  await p.locator('a[href="/don/' + id + '"]').click();
  await useStaff(a, "http://127.0.0.1:5174");
  const row = a.locator("div.row").filter({ hasText: "#" + id + " ·" });
  await row.getByText("Xác nhận", { exact: true }).click();
  await row.getByText("Hoàn tất", { exact: true }).waitFor();
  await click(p, "Cập nhật");
  await p.getByText("Đã xác nhận", { exact: true }).waitFor();
  await row.getByText("Hoàn tất", { exact: true }).click();
  await row.locator(".orderbadge.COMPLETED").waitFor();
  await click(p, "Cập nhật");
  await p.getByText("Hoàn tất", { exact: true }).waitFor();
  console.log("PASS Chrome", id);
} finally {
  await b.close();
}
