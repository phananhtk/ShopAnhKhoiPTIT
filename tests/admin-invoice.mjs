import { staffToken, useStaff } from "./staff-session.mjs";
// Only run against the separate Mailpit compose stack. No live Gmail recipients.
import { chromium } from "playwright-core";
import { readFile } from "node:fs/promises";
import { randomUUID } from "node:crypto";
import assert from "node:assert/strict";
const base = "http://127.0.0.1:15173";
const staff = "http://127.0.0.1:15174";
const b = await chromium.launch({ channel: "chrome" });
try {
  const p = await b.newPage({ viewport: { width: 1440, height: 960 } });
  const errors = [];
  p.on("pageerror", (e) => errors.push(e.message));
  p.on("console", (m) => {
    if (m.type() === "error") console.log(m.text().slice(0, 140));
  });
  p.setDefaultTimeout(14000);
  const login = async (who) =>
    (
      await (
        await p.request.post(base + "/api/auth/login", {
          data: { email: who + "@mach.vn", password: "Demo1234!" },
        })
      ).json()
    ).token;
  const customer = { Authorization: "Bearer " + (await login("customer")) },
    admin = { Authorization: "Bearer " + (await staffToken(staff)) };
  const post = async (path, headers, data, key = randomUUID()) =>
    p.request.post(
      (path.startsWith("admin/") ? staff : base) + "/api/" + path,
      {
        headers: { ...headers, "Idempotency-Key": key },
        data,
      },
    );
  const order = await (
    await post("orders", customer, {
      recipient: "Nguyễn Minh Anh",
      phone: "0900000123",
      address: "12 Đường Hoa, Hà Nội",
      items: [{ productId: 317, quantity: 1 }],
    })
  ).json();
  const path = "admin/orders/" + order.id + "/invoice";
  assert.equal((await post(path + "/resend", admin, {})).status(), 409);
  assert.equal(
    (
      await p.request.get(staff + "/api/" + path, { headers: customer })
    ).status(),
    403,
  );
  assert.equal(
    (
      await p.request.get(staff + "/api/" + path + "/recipient", {
        headers: customer,
      })
    ).status(),
    403,
  );
  assert.equal((await post(path + "/resend", customer, {})).status(), 403);
  assert.equal((await p.request.get(staff + "/api/" + path)).status(), 401);
  await useStaff(p, staff);
  const row = p
    .locator(".management")
    .filter({ hasText: "#" + order.id + " ·" })
    .first();
  const button = (t) => row.getByRole("button", { name: t, exact: true });
  assert(await button("Gửi lại email").isDisabled());
  const shot = async (name) => {
    await p.evaluate(() => document.fonts.ready);
    assert(
      await p.evaluate(
        () => document.documentElement.scrollWidth <= innerWidth,
      ),
    );
    if (process.env.SHOTS)
      await p.screenshot({
        path: "/tmp/ak-admin-" + name + ".jpg",
        quality: 88,
      });
  };
  const pdf = await (
    await p.request.get(base + "/api/orders/" + order.id + "/invoice", {
      headers: customer,
    })
  ).body();
  assert.equal(pdf.subarray(0, 5).toString(), "%PDF-");
  for (const width of [1440, 390, 320]) {
    await p.setViewportSize({ width, height: 960 });
    await shot("list" + width);
    await button("Xem hóa đơn").click();
    await p.waitForFunction(
      () => document.querySelector("dialog[open] canvas")?.width > 800,
    );
    await p.waitForTimeout(450);
    await shot("preview" + width);
    await row.locator('dialog[open] [aria-label="Phóng to"]').click();
    await p.keyboard.press("Escape");
    const downloading = p.waitForEvent("download");
    await button("Tải PDF").click();
    const file = await downloading;
    assert((await readFile(await file.path())).equals(pdf));
  }
  await p.setViewportSize({ width: 390, height: 960 });
  await button("Xác nhận").click();
  await row.locator(".CONFIRMED").waitFor();
  const messages = async () =>
    (
      await (
        await p.request.get("http://127.0.0.1:18025/api/v1/messages")
      ).json()
    ).messages.filter((m) => m.Subject.endsWith(" #" + order.id));
  for (let i = 0; i < 30 && (await messages()).length < 2; i++)
    await p.waitForTimeout(500);
  assert.equal((await messages()).length, 2);
  await button("Gửi lại email").click();
  await row.locator("dialog[open] .sendinfo").waitFor();
  await shot("resend");
  await button("Hủy").click();
  assert.equal((await messages()).length, 2);
  await button("Gửi lại email").click();
  const sent = p.waitForResponse(
    (r) => r.url().endsWith("/resend") && r.request().method() === "POST",
  );
  await button("Xác nhận gửi").click();
  const res = await sent;
  assert.equal(res.status(), 202);
  const result = await res.json();
  assert.equal(
    (
      await post(
        path + "/resend",
        admin,
        res.request().postDataJSON(),
        result.key,
      )
    ).status(),
    202,
  );
  assert.equal(
    (
      await post(path + "/resend", admin, res.request().postDataJSON())
    ).status(),
    429,
  );
  await row.locator(".delivery-SENT").waitFor();
  await p.reload();
  await row.locator(".delivery-SENT").waitFor();
  assert.equal((await messages()).length, 3);
  assert.equal((await messages())[0].To[0].Address, "customer@mach.vn");
  assert.equal(
    (
      await (
        await p.request.get(base + "/api/orders/" + order.id, {
          headers: customer,
        })
      ).json()
    ).status,
    "CONFIRMED",
  );
  assert.deepEqual(errors, []);
  console.log(
    "PASS admin view, download, role checks, confirmation, cancel, send once, readback",
    order.id,
  );
} finally {
  await b.close();
}
