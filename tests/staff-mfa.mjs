// Pair only a disposable administrator in the isolated Mailpit stack.
import assert from "node:assert/strict";
import { chromium } from "playwright-core";
import { createHmac } from "node:crypto";
import { spawnSync } from "node:child_process";

function totp(secret) {
  const bits = [...secret]
    .map((c) =>
      "ABCDEFGHIJKLMNOPQRSTUVWXYZ234567"
        .indexOf(c)
        .toString(2)
        .padStart(5, "0"),
    )
    .join("");
  const bytes = Buffer.from(bits.match(/.{8}/g).map((s) => parseInt(s, 2)));
  const counter = Buffer.alloc(8);
  counter.writeBigUInt64BE(BigInt(Math.floor(Date.now() / 30000)));
  const digest = createHmac("sha1", bytes).update(counter).digest();
  return ((digest.readUInt32BE(digest[19] & 15) & 0x7fffffff) % 1000000)
    .toString()
    .padStart(6, "0");
}
const browser = await chromium.launch({ channel: "chrome" });
try {
  const p = await browser.newPage({ viewport: { width: 1440, height: 920 } });
  p.setDefaultTimeout(10000);
  const url = "http://127.0.0.1:15174";
  await p.goto(url);
  await p.locator("[name=email]").fill("admin@mach.vn");
  await p.locator("[name=password]").fill("Demo1234!");
  await p.locator("form button.btn").click();
  await p.locator(".staffQr svg").waitFor();
  const secret = await p.locator(".staffQr code").textContent();
  assert(/^[A-Z2-7]{32}$/.test(secret));
  await p.locator("[name=code]").fill(totp(secret));
  await p.locator("form button.btn").click();
  await p.locator(".recordtools").waitFor();
  await p.locator('a[href="/nhat-ky"]').click();
  await p.locator(".eventRow").first().waitFor();
  for (const width of [1440, 390, 320]) {
    await p.setViewportSize({ width, height: 920 });
    await p.evaluate(() => document.fonts.ready);
    assert(
      await p.evaluate(
        () => document.documentElement.scrollWidth <= innerWidth,
      ),
    );
    if (process.env.SHOTS)
      await p.screenshot({
        path: process.env.SHOTS + "audit" + width + ".jpg",
        quality: 88,
      });
  }
  await p.selectOption('[aria-label="Kết quả"]', "failed");
  await p.locator('[data-state="failed"]').first().waitFor();
  assert.equal(await p.locator('[data-state="ok"]').count(), 0);
  const token = await p.evaluate(() => sessionStorage.staffToken);
  assert(token);
  console.log("PASS MFA pairing and audit page, filters, 3 widths");
  if (process.env.REGRESSION) {
    const env = {
      ...process.env,
      TEST_STAFF_TOKEN: token,
      BASE: "http://127.0.0.1:15173/api/",
      STAFF_API: url + "/api/",
      MAILPIT_API: "http://127.0.0.1:18025/api/v1/",
    };
    for (const [cmd, file] of [
      ["python3", "order_mail.py"],
      ["python3", "invoice.py"],
      ["node", "admin-invoice.mjs"],
      ["python3", "resend.py"],
      ["python3", "acceptance.py"],
    ]) {
      const run = spawnSync(cmd, ["tests/" + file], { env, stdio: "inherit" });
      assert.equal(run.status, 0, file);
    }
  }
  await p.locator(".signout").click();
  await p.locator("[name=email]").waitFor();
  await p.locator("[name=email]").fill("admin@mach.vn");
  await p.locator("[name=password]").fill("Demo1234!");
  await p.locator("form button.btn").click();
  await p
    .locator('input[autocomplete="one-time-code"][maxlength="6"]')
    .waitFor();
  assert.equal(await p.locator(".staffQr").count(), 0);
  if (process.env.SHOTS)
    await p.screenshot({
      path: process.env.SHOTS + "challenge.jpg",
      quality: 88,
    });
} finally {
  await browser.close();
}
