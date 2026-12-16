import { signupCode } from "./mailpit.mjs";
import { chromium } from "playwright-core";
import { randomUUID } from "node:crypto";
import assert from "node:assert/strict";
const b = await chromium.launch({ channel: "chrome" });
const p = await b.newPage();
p.setDefaultTimeout(8500);
const base = "http://127.0.0.1:5173";
const email = "signup-" + randomUUID().slice(0, 7) + "@example.com",
  password = randomUUID();
const data = { name: "Người dùng thử", email, password };
const post = async (path, data, status) => {
  const r = await p.request.post(base + "/api/auth/" + path, { data });
  assert.equal(r.status(), status, path);
};
const submit = () => p.locator("form.panel .btn").click();
try {
  await p.goto(base + "/dang-ky?checkout");
  for (const [k, v] of Object.entries({ ...data, repeat: password }))
    await p.locator("main [name=" + k + "]").fill(v);
  await submit();
  const input = p.locator("main [name=otp]");
  await input.waitFor();
  const otp = await signupCode(p, email);
  await post("login", { email, password }, 401);
  await post("register", data, 400);
  await post("register", { ...data, email: "other-" + email, otp }, 400);
  for (const width of [1440, 768, 320, 390]) {
    await p.setViewportSize({ width, height: 950 });
    await p.evaluate(() => document.fonts.ready);
    assert(
      await p.evaluate(
        () => document.documentElement.scrollWidth <= innerWidth,
      ),
    );
    if (process.env.SHOTS)
      await p.screenshot({ path: "/tmp/signup" + width + ".jpg", quality: 87 });
  }
  await input.fill(otp === "000000" ? "111111" : "000000");
  await submit();
  await p.locator("main [role=alert]").waitFor();
  await input.fill(otp);
  await submit();
  await p.waitForURL("**/thanh-toan");
  await post("register", { ...data, otp }, 400);
  await post("login", { email, password }, 200);
  await post("register/request", { email }, 409);
  console.log(
    "PASS signup missing, wrong, cross-email, replay, checkout, login",
  );
} finally {
  await b.close();
}
