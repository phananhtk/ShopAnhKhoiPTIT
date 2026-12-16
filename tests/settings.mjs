import { signupCode } from "./mailpit.mjs";
// Creates a dedicated customer in the local demo. No orders are placed.
import { chromium } from "playwright-core";
import assert from "node:assert/strict";
import { randomUUID } from "node:crypto";
const b = await chromium.launch({ channel: "chrome" });
const base = "http://127.0.0.1:5173";
const p = await b.newPage({ viewport: { width: 390, height: 950 } });
const id = randomUUID().slice(0, 10),
  email = id + "@example.com",
  changed = "ak" + email;
const pass = randomUUID(),
  next = randomUUID();
const errors = [];
p.setDefaultTimeout(9000);
p.on("pageerror", (e) => errors.push(e.message));
const field = (name) => p.locator('main [name="' + name + '"]');
const btn = (name) => p.getByRole("button", { name, exact: true });
const page = (path) => p.goto(base + path);
async function shot(name) {
  for (const width of [1440, 320, 390]) {
    await p.setViewportSize({ width, height: 950 });
    await p.evaluate(() => document.fonts.ready);
    assert(
      await p.evaluate(
        () => document.documentElement.scrollWidth <= innerWidth,
      ),
      name + width,
    );
    if (process.env.SHOTS) {
      await p.evaluate(() => window.scrollTo(0, 0));
      await p.waitForTimeout(240);
      await p.screenshot({
        path: "/tmp/prefs-" + name + width + ".jpg",
        quality: 85,
      });
    }
  }
}
try {
  await page("/dang-ky");
  for (const [key, value] of Object.entries({
    name: "Khách thử",
    email,
    password: pass,
    repeat: pass,
  }))
    await field(key).fill(value);
  await p.locator(".entryform .btn").click();
  await field("otp").waitFor();
  await field("otp").fill(await signupCode(p, email));
  await p.locator(".entryform .btn").click();
  await p.locator(".bio").waitFor();
  await p.locator(".profiletools a").first().click();
  await field("phone").fill("0900000001");
  await field("name").fill("Nguyễn Phương Anh");
  await field("email").fill(changed);
  await field("currentPassword").fill(pass);
  await shot("edit");
  await btn("Lưu thay đổi").click();
  await p.locator(".bio").getByText(changed).waitFor();
  await p.locator(".profiletools a").nth(1).click();
  for (const [i, addr] of ["12 Đường Hoa", "36 Đường Mai"].entries()) {
    await btn("Thêm địa chỉ").click();
    assert.equal(await field("phone").inputValue(), "0900000001");
    await field("address").fill(addr);
    await field("ward").fill("Phường Mẫu");
    await field("city").fill("Hà Nội");
    if (i) await field("recipient").fill("Trần Minh");
    await btn("Lưu địa chỉ").click();
    await p.locator(".addresscard").nth(i).waitFor();
  }
  await btn("Đặt mặc định").click();
  await p.locator(".primary").getByText("Trần Minh").waitFor();
  await p.locator(".primary").getByText("Sửa").click();
  await field("phone").fill("0900000002");
  await btn("Lưu địa chỉ").click();
  await p.locator(".primary").getByText("0900000002").waitFor();
  await p.reload();
  await p.locator(".primary").waitFor();
  await shot("addresses");
  await page("/p/317");
  await btn("Mua ngay").click();
  const select = p.locator(".addresspick select");
  await select.waitFor();
  assert.equal(await field("address").inputValue(), "36 Đường Mai");
  await shot("checkout");
  await select.selectOption({ index: 1 });
  assert.equal(await field("phone").inputValue(), "0900000001");
  assert.equal(await field("address").inputValue(), "12 Đường Hoa");
  await field("address").fill("Địa chỉ tạm");
  await select.selectOption("0");
  assert.equal(await field("address").inputValue(), "");
  await select.selectOption({ index: 1 });
  assert.equal(await field("address").inputValue(), "12 Đường Hoa");
  // Inspect the checkout payload without placing an order or reducing demo stock.
  let payload;
  await p.route("**/api/orders", async (route) => {
    if (route.request().method() !== "POST") return route.continue();
    payload = route.request().postDataJSON();
    await route.fulfill({
      status: 409,
      json: { message: "Kiểm thử dữ liệu giao hàng" },
    });
  });
  await btn("Đặt hàng COD").click();
  await p
    .locator(".summary [role=alert]")
    .filter({ hasText: "Kiểm thử dữ liệu giao hàng" })
    .waitFor();
  assert.equal(payload.address, "12 Đường Hoa, Phường Mẫu, Hà Nội");
  assert.equal(payload.recipient, "Nguyễn Phương Anh");
  assert.equal(payload.phone, "0900000001");
  await p.unroute("**/api/orders");
  const addrId = await select.inputValue();
  const other = await (
    await p.request.post(base + "/api/auth/login", {
      data: { email: "customer@mach.vn", password: "Demo1234!" },
    })
  ).json();
  const headers = { Authorization: "Bearer " + other.token };
  const url = base + "/api/me/addresses/" + addrId;
  assert.equal(
    (await p.request.put(url + "/default", { headers })).status(),
    404,
  );
  assert.equal((await p.request.delete(url, { headers })).status(), 404);
  await p.locator(".addresspick a").click();
  await p.locator(".primary .removeaddr").click();
  await btn("Xác nhận xóa").click();
  await p.locator(".primary").getByText("Nguyễn Phương Anh").waitFor();
  await page("/tai-khoan?section=password");
  await shot("password");
  await field("currentPassword").fill("WrongPass123");
  await field("newPassword").fill(next);
  await field("repeat").fill(next);
  await btn("Đổi mật khẩu").click();
  await p.getByText("Mật khẩu hiện tại không đúng", { exact: true }).waitFor();
  await field("currentPassword").fill(pass);
  const old = (
    await (
      await p.request.post(base + "/api/auth/login", {
        data: { email: changed, password: pass },
      })
    ).json()
  ).token;
  const previous = { Authorization: "Bearer " + old };
  assert.equal(
    (await p.request.get(base + "/api/orders", { headers: previous })).status(),
    200,
  );
  await btn("Đổi mật khẩu").click();
  await p.locator(".entryform .saved").waitFor();
  assert.equal(
    (await p.request.get(base + "/api/orders", { headers: previous })).status(),
    401,
  );
  assert.equal(
    (
      await p.request.put(base + "/api/ratings/317", {
        headers: previous,
        data: { stars: 0 },
      })
    ).status(),
    401,
  );
  assert.equal(
    (
      await p.request.get(base + "/api/me/addresses", {
        headers: { Authorization: "Bearer " + old },
      })
    ).status(),
    401,
  );
  assert.equal(
    (
      await p.request.post(base + "/api/auth/login", {
        data: { email: changed, password: pass },
      })
    ).status(),
    401,
  );
  await field("email").fill(changed);
  await field("password").fill(next);
  await p.locator(".entryform .btn").click();
  await p.locator(".bio").waitFor();
  await page("/tai-khoan?section=addresses");
  await p.locator(".primary").getByText("Nguyễn Phương Anh").waitFor();
  await p.locator(".primary .removeaddr").click();
  await btn("Xác nhận xóa").click();
  await p.locator(".workempty").waitFor();
  assert.deepEqual(errors, []);
  console.log(
    "PASS profile, email, password, address CRUD, owner isolation and checkout",
  );
} finally {
  await b.close();
}
