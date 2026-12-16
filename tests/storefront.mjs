import { chromium } from "playwright-core";
import assert from "node:assert/strict";
const b = await chromium.launch({ channel: "chrome" });
const url = "http://127.0.0.1:5173";
try {
  for (const width of [1440, 390, 768, 1024, 320]) {
    const p = await b.newPage({ viewport: { width, height: 960 } });
    p.setDefaultTimeout(5000);
    const errors = [];
    p.on("pageerror", (e) => errors.push(e.message));
    await p.goto(url);
    const el = (s) => p.locator(s).first();
    await el("article").waitFor();
    await p.evaluate(() => document.fonts.ready);
    await p.waitForTimeout(350);
    if (process.env.SHOTS)
      await p.screenshot({ path: process.env.SHOTS + width + ".jpg" });
    assert(
      await p.evaluate(
        () => document.documentElement.scrollWidth <= innerWidth,
      ),
      "overflow " + width,
    );
    if (width <= 720) {
      assert.equal(
        await el(".switches button").evaluate(
          (b) => getComputedStyle(b).fontSize,
        ),
        "0px",
      );
    }
    if (width <= 900) await el(".hamb").click();
    await el(
      width <= 900 ? "dialog .finder input" : ".mast .finder input",
    ).fill("Xiaomi");
    await el(".suggest a").click();
    await el(".detail").waitFor();
    await el("header .brand").click();
    await el(".next").click();
    await el(".slide1").waitFor();
    const card = p.locator("article");
    for (let i = 0; i < 2; i++) {
      await card.nth(i).hover();
      await card.nth(i).locator('[title="Thêm so sánh"]').click();
    }
    await card.first().hover();
    await card.first().locator('[title="Thêm yêu thích"]').click();
    await card.first().locator('[title="Xem nhanh"]').click();
    await el("dialog .counter button:last-child").click();
    await el("dialog .btn").click();
    assert.equal(await el(".cartline .counter").textContent(), "2");
    await el("dialog .close").click();
    const bar = width <= 900 ? ".dock" : ".tools";
    await el(bar + ' [aria-label="So sánh"]').click();
    await el(".compare").waitFor();
    assert.equal(await p.locator(".compare tr:first-child td").count(), 2);
    await el(bar + ' [aria-label="Yêu thích"]').click();
    await p.reload();
    await el("article").waitFor();
    assert.equal(await p.locator("article").count(), 1);
    assert.deepEqual(errors, []);
    console.log("PASS storefront", width);
    await p.close();
  }
} finally {
  await b.close();
}
