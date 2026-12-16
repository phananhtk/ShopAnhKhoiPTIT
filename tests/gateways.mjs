import { staffToken, useStaff } from "./staff-session.mjs";
// Read-only checks for the local demo. Never create orders or trigger mail.
import assert from "node:assert/strict";
import { chromium } from "playwright-core";
const shop = "http://127.0.0.1:5173",
  staff = "http://127.0.0.1:5174",
  gateway = "http://127.0.0.1:8090";
async function check(origin, path, expected, token, who) {
  const r = await fetch(origin + path, {
    method: who ? "POST" : "GET",
    headers: {
      "Content-Type": "application/json",
      ...(token ? { Authorization: "Bearer " + token } : {}),
    },
    body: who
      ? JSON.stringify({ email: who + "@mach.vn", password: "Demo1234!" })
      : undefined,
  });
  assert.equal(r.status, expected, origin + path);
  if (who && expected === 200) return (await r.json()).token;
  await r.body?.cancel();
}
const customer = await check(shop, "/api/auth/login", 200, null, "customer");
const admin = await staffToken(staff);
await check(shop, "/api/auth/login", 401, null, "admin");
await check(staff, "/api/staff/login", 401, null, "customer");
await check(shop, "/admin", 404);
for (const origin of [shop, gateway]) {
  await check(origin, "/api/staff/login", 404, null, "admin");
  await check(origin, "/api/staff/session", 404, admin);
  await check(origin, "/api/orders", 403, admin);
  await check(origin, "/api/orders", 200, customer);
  for (const suffix of [
    "products",
    "stock",
    "orders",
    "categories",
    "brands",
    "orders/1/invoice",
  ])
    await check(origin, "/api/admin/" + suffix, 404, admin);
}
await check(staff, "/api/auth/login", 404, null, "customer");
await check(staff, "/api/orders", 404, admin);
for (const route of [
  "staff/session",
  "admin/products",
  "admin/orders",
  "admin/stock",
  "admin/audit",
  "categories",
  "brands",
]) {
  await check(staff, "/api/" + route, 401);
  await check(staff, "/api/" + route, 403, customer);
  await check(staff, "/api/" + route, 200, admin);
}
console.log("PASS gateway routes and 401/403/404 role boundaries");
const browser = await chromium.launch({ channel: "chrome" });
try {
  const page = await browser.newPage();
  page.setDefaultTimeout(9000);
  await useStaff(page, staff);
  assert(
    await page.evaluate(
      () => !!sessionStorage.staffToken && !localStorage.sessionData,
    ),
  );
  await page.reload();
  await page.locator(".signout").waitFor();
  await page.locator('a[href="/mat-khau"]').click();
  await page.locator('[name="currentPassword"]').waitFor();
  await page.locator(".signout").click();
  await page.locator("form [name=email]").waitFor();
  assert(await page.evaluate(() => !sessionStorage.staffToken));
  await page.goto(shop);
  assert.equal(await page.locator('a[href="/admin"]').count(), 0);
  console.log(
    "PASS admin session refresh, password page, logout and shop navigation",
  );
} finally {
  await browser.close();
}
