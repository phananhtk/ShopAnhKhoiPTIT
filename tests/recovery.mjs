import { signupCode } from "./mailpit.mjs";
// Run with the local Mailpit profile only. Each run creates its own test account.
import { chromium } from "playwright-core";
import assert from "node:assert/strict";
import { randomUUID } from "node:crypto";
import { setTimeout as pause } from "node:timers/promises";
const base = "http://127.0.0.1:5173",
  mail = "http://127.0.0.1:8025/api/v1/";
const browser = await chromium.launch({ channel: "chrome" });
const p = await browser.newPage({ viewport: { width: 390, height: 930 } });
const email = "test-" + randomUUID().slice(0, 8) + "@example.com",
  password = randomUUID(),
  replacement = randomUUID();
const errors = [];
p.on("pageerror", (e) => errors.push(e.message));
p.setDefaultTimeout(9000);
const input = (k) => p.locator('main [name="' + k + '"]');
const submit = () => p.locator("form.panel button.btn").click();
async function post(path, data, expected = 200) {
  if (path === "register") {
    await post("register/request", { email: data.email });
    data.otp = await signupCode(p, data.email);
  }
  const res = await p.request.post(base + "/api/auth/" + path, { data });
  assert.equal(res.status(), expected, path);
  return res;
}
async function mailFor(recipient, subject) {
  for (let tries = 0; tries < 30; tries++) {
    const inbox = await (await p.request.get(mail + "messages")).json();
    const item = inbox.messages.find(
      (m) =>
        m.To.some((t) => t.Address === recipient) &&
        m.Subject.includes(subject),
    );
    if (item)
      return (await (await p.request.get(mail + "message/" + item.ID)).json())
        .Text;
    await pause(350);
  }
  throw Error("Missing Mailpit message: " + subject);
}
async function capture(name) {
  await p.evaluate(() => document.fonts.ready);
  for (const width of [1440, 768, 320, 390]) {
    await p.setViewportSize({ width, height: 930 });
    assert(
      await p.evaluate(
        () => document.documentElement.scrollWidth <= innerWidth,
      ),
      name + width,
    );
    if (process.env.SHOTS && width !== 768) {
      await p.evaluate(() => window.scrollTo(0, 0));
      await p.screenshot({
        path: "/tmp/mail-" + name + width + ".jpg",
        quality: 86,
      });
    }
  }
}
try {
  const { token } = await (
    await post("register", { name: "Khách thử OTP", email, password })
  ).json();
  await p.goto(base + "/tai-khoan?checkout");
  await p.locator(".forgot").click();
  await p.waitForURL("**/quen-mat-khau");
  await capture("request");
  await input("email").fill(email);
  await submit();
  await input("otp").waitFor();
  await capture("otp");
  const text = await mailFor(email, "Mã xác thực");
  const otp = text.match(/\b[0-9]{6}\b/)?.[0];
  assert(otp, "No OTP in email");
  await post("recovery/request", { email });
  await input("otp").fill(otp === "111111" ? "222222" : "111111");
  await submit();
  await p.locator("main [role=alert]").waitFor();
  await input("otp").fill(otp);
  const verified = p.waitForResponse((r) =>
    r.url().endsWith("/recovery/verify"),
  );
  await submit();
  const { ticket } = await (await verified).json();
  await input("newPassword").waitFor();
  await capture("reset");
  await post("recovery/verify", { email, otp }, 400);
  await input("newPassword").fill(replacement);
  await input("repeat").fill(password);
  await submit();
  await p.getByText("Mật khẩu xác nhận chưa khớp.").waitFor();
  await input("repeat").fill(replacement);
  await submit();
  await p.locator(".recoverdone").waitFor();
  await capture("done");
  await mailFor(email, "Đã đặt lại");
  await post(
    "recovery/reset",
    { email, ticket, newPassword: randomUUID() },
    400,
  );
  await post("login", { email, password }, 401);
  assert.equal(
    (
      await p.request.get(base + "/api/orders", {
        headers: { Authorization: "Bearer " + token },
      })
    ).status(),
    401,
  );
  await p.locator(".recover a.btn").click();
  await p.waitForURL("**/tai-khoan?checkout");
  await input("email").fill(email);
  await input("password").fill(replacement);
  await submit();
  await p.waitForURL("**/thanh-toan");
  const other = "limit-" + randomUUID().slice(0, 8) + "@example.com";
  await post("register", {
    email: other,
    password: randomUUID(),
    name: "Thử giới hạn",
  });
  await post("recovery/request", { email: other });
  const valid = (await mailFor(other, "Mã xác thực")).match(/\b[0-9]{6}\b/)[0];
  for (let i = 0; i < 5; i++)
    await post(
      "recovery/verify",
      { email: other, otp: valid === "000000" ? "000001" : "000000" },
      400,
    );
  await post("recovery/verify", { email: other, otp: valid }, 400);
  assert.deepEqual(errors, []);
  console.log(
    "PASS recovery SMTP, wrong OTP, one-time code & ticket, attempt limit, password, revocation, checkout",
  );
} finally {
  await browser.close();
}
