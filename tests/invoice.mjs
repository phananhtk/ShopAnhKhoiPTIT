import { chromium } from "playwright-core";
import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";
const b = await chromium.launch({ channel: "chrome" });
const base = process.env.BASE || "http://127.0.0.1:15173";
try {
  const p = await b.newPage();
  p.setDefaultTimeout(10000);
  await p.goto(base + "/don-hang");
  await p.locator("main [name=email]").fill("customer@mach.vn");
  await p.locator("main [name=password]").fill("Demo1234!");
  await p.locator("form.panel .btn").click();
  await p.locator(".orderwithpdf").first().waitFor();
  const errors = [];
  p.on("pageerror", (e) => errors.push(e.message));
  let first;
  for (const width of [1440, 1024, 768, 390, 320]) {
    await p.setViewportSize({ width, height: 960 });
    await p.evaluate(() => document.fonts.ready);
    assert(
      await p.evaluate(
        () => document.documentElement.scrollWidth <= innerWidth,
      ),
      "history " + width,
    );
    if (process.env.SHOTS)
      await p.screenshot({
        path: "tmp/pdfs/orders-" + width + ".jpg",
        quality: 88,
      });
    for (const detail of [false, true]) {
      if (detail) await p.locator(".orderlink").first().click();
      const btn = p.locator(".invoice button").first();
      await btn.waitFor();
      const downloading = p.waitForEvent("download");
      await btn.click();
      const file = await downloading;
      assert.match(file.suggestedFilename(), /^Anh-Khoi-\d+\.pdf$/);
      const pdf = await readFile(await file.path());
      assert.equal(pdf.subarray(0, 5).toString(), "%PDF-");
      if (!first) first = pdf;
      assert(first.equals(pdf));
      if (detail) {
        assert(
          await p.evaluate(
            () => document.documentElement.scrollWidth <= innerWidth,
          ),
          "detail " + width,
        );
        await p.locator('main a[href="/don-hang"]').first().click();
        await p.locator(".orderlink").first().waitFor();
      }
    }
    console.log("PASS PDF history and detail", width);
  }
  assert.deepEqual(errors, []);
} finally {
  await b.close();
}
