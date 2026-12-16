import { chromium } from "playwright-core";
import assert from "node:assert/strict";
const b = await chromium.launch({ channel: "chrome" });
const base = process.env.BASE_URL || "http://127.0.0.1:5173";
try {
  for (const width of [1440, 390, 1024, 768, 320]) {
    const p = await b.newPage({ viewport: { width, height: 975 } });
    const errors = [];
    p.on("pageerror", (e) => errors.push(e.message));
    p.setDefaultTimeout(6000);
    const check = async (k) => {
      await p.evaluate(() => document.fonts.ready);
      await p.waitForTimeout(250);
      assert(
        await p.evaluate(
          () => document.documentElement.scrollWidth <= innerWidth,
        ),
        k + " overflow " + width,
      );
      if (process.env.SHOTS && [390, 1440].includes(width))
        await p.screenshot({
          path: process.env.SHOTS + k + width + ".jpg",
          fullPage: k !== "home",
        });
    };
    await p.goto(base);
    if (width > 1080)
      await p
        .locator(".promos .branch")
        .filter({ hasText: "Linh kiện PC" })
        .hover();
    else {
      await p.locator(width > 900 ? ".catbtn" : ".hamb").click();
      await p
        .locator('dialog [aria-label="Danh mục con Linh kiện PC"]')
        .click();
    }
    await p.locator(".branches:visible").waitFor();
    assert.equal(await p.locator(".branches:visible a").count(), 9);
    await check("home");
    await p.locator(".branches:visible a").first().click();
    await p.locator(".results article").first().waitFor();
    assert.equal(await p.locator(".subtiles a").count(), 8);
    await check("cat");
    const btn = (name) => p.getByRole("button", { name, exact: true });
    if (width <= 900) await btn("Bộ lọc").click();
    if (!(await p.locator('[value="Socket: AM4"]').isVisible()))
      await p.locator("summary").filter({ hasText: "Socket" }).click();
    await p.locator('[value="Socket: AM4"]').check();
    if (!(await p.locator('[value="Màu: Bạc"]').isVisible()))
      await p.locator("summary").filter({ hasText: /^Màu$/ }).click();
    await p.locator('[value="Màu: Bạc"]').check();
    await btn("Lọc").click();
    await p.waitForURL(/spec=/);
    await p.waitForFunction(
      () => document.querySelector(".resultbar small")?.textContent === "2",
    );
    await p.reload();
    await p.locator(".results article").first().waitFor();
    assert.equal(await p.locator(".results article").count(), 2);
    await p.locator(".subtiles a").first().click();
    await p.waitForFunction(
      () => document.querySelector(".resultbar small")?.textContent === "8",
    );
    await p.locator('article a[href="/p/201"]').click();
    await p.locator(".pair").first().waitFor();
    await check("item");
    await p.locator(".thumbs button").last().click();
    await p.locator(".bigimage img").waitFor();
    await btn("Thông số kỹ thuật").click();
    assert((await p.locator(".specs").innerText()).includes("4,6 GHz"));
    await btn("Đánh giá").click();
    await p.locator(".feedback textarea").waitFor();
    await p.locator(".pair button").first().click();
    await p.locator(".pair .link").waitFor();
    assert.deepEqual(errors, []);
    await p.close();
    console.log("PASS catalog", width);
  }
} finally {
  await b.close();
}
