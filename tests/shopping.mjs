import { chromium } from "playwright-core";
import assert from "node:assert/strict";
const browser = await chromium.launch({ channel: "chrome" });
try {
  for (const width of [390, 1440]) {
    const p = await browser.newPage({ viewport: { width, height: 840 } });
    p.setDefaultTimeout(9000);
    const errors = [];
    p.on("pageerror", (e) => errors.push(e.message));
    p.on("request", (r) => {
      if (r.method() === "POST" && r.url().endsWith("/orders"))
        errors.push("Unexpected order");
    });
    const button = (name) => p.getByRole("button", { name, exact: true });
    await p.goto("http://127.0.0.1:5173/shop");
    if (width < 900) await button("Bộ lọc").click();
    else {
      await button("3 cột").click();
      await p.locator(".goods.cols3").waitFor();
    }
    await p.locator("[name=max]").fill("10000000");
    await button("Lọc").click();
    await p.waitForURL(/max=10000000/);
    await p.locator("[name=sort]").selectOption("asc");
    await p.waitForURL(/sort=asc/);
    await p.locator('article a[href^="/p/"]').first().waitFor();
    await p.goto("http://127.0.0.1:5173/p/317");
    await button("Thông số kỹ thuật").click();
    await p.locator(".specs").waitFor();
    await button("Đánh giá").click();
    await p.locator(".reviews").waitFor();
    await button("Phóng to ảnh").click();
    await button("Đóng ảnh").click();
    await button("Mua ngay").click();
    await p.getByText("Đăng nhập để đặt hàng", { exact: true }).click();
    await p.locator("[name=email]").fill("customer@mach.vn");
    await p.locator("[name=password]").fill("Demo1234!");
    await p.locator("form.panel .btn").click();
    await p.waitForURL("**/thanh-toan");
    await p.locator(".shipping").waitFor();
    const total = async () =>
      Number((await p.locator(".due strong").innerText()).replace(/\D/g, ""));
    const before = await total();
    assert(before > 0);
    await button("Tăng").click();
    assert.equal(await total(), 2 * before);
    await p.reload();
    await p.locator(".shipping").waitFor();
    assert.equal(await total(), 2 * before);
    await p.locator('.basketrow [aria-label^="Xóa"]').click();
    await p.locator(".basketempty").waitFor();
    assert.deepEqual(errors, []);
    console.log("PASS shopping", width);
    await p.close();
  }
} finally {
  await browser.close();
}
