import { staffToken, useStaff } from "./staff-session.mjs";
import { chromium } from "playwright-core";
import assert from "node:assert/strict";
const b = await chromium.launch({ channel: "chrome" });
const base = process.env.BASE || "http://127.0.0.1:5173";
try {
  await Promise.all(
    [1440, 390, 320, 768, 1024].map(async (width) => {
      const p = await b.newPage({ viewport: { width, height: 950 } });
      p.setDefaultTimeout(12000);
      const errors = [];
      p.on("pageerror", (e) => errors.push(e.message));
      const check = async (name, sel) => {
        await p.locator(sel).first().waitFor();
        await p.evaluate(() => document.fonts.ready);
        const spill = await p.evaluate(
          () => document.documentElement.scrollWidth - innerWidth,
        );
        if (spill) console.log(name, width, spill);
        if (process.env.SHOTS) await p.waitForTimeout(260);
        if (process.env.SHOTS && [390, 1440, 320].includes(width))
          await p.screenshot({
            path: "/tmp/panel-" + name + width + ".jpg",
            quality: 86,
          });
        assert(spill <= 1);
      };
      const login = async (who) => {
        await p.locator("main [name=email]").fill(who + "@mach.vn");
        await p.locator("main [name=password]").fill("Demo1234!");
        await p.locator("form.panel .btn").click();
      };
      await p.goto(base + "/tai-khoan");
      await check("login", ".entryform");
      await p.locator(".entryswitch a").click();
      await check("join", "[name=repeat]");
      await p.locator("[name=name]").fill("Đăng ký thử");
      await p.locator("[name=repeat]").fill("12345678");
      await login("customer");
      await p.locator("main [role=alert]").waitFor();
      await p.locator(".entryswitch a").click();
      await p.waitForURL("**/tai-khoan");
      await p.locator("[name=repeat]").waitFor({ state: "detached" });
      await login("customer");
      await check("profile", ".records");
      await p.locator('main a[href="/don-hang"]').first().click();
      await check("orders", ".recordtools");
      await p.locator(".worksearch input").fill("zzzzzzzzzzzz");
      await p.locator(".workempty").waitFor();
      await p.locator(".workempty button").click();
      await p.locator(".recordtools select").selectOption("COMPLETED");
      assert.equal(
        await p.locator(".orderlink .orderbadge:not(.COMPLETED)").count(),
        0,
      );
      await p.goto(process.env.STAFF_BASE || "http://127.0.0.1:5174");
      await check("staff-login", ".entryform");
      await useStaff(p, process.env.STAFF_BASE || "http://127.0.0.1:5174");

      await check("admin", ".recordtools");
      for (const [i, sel] of [
        ".prodname",
        "input[name=qty]",
        "input[name=name]",
        "input[name=name]",
        "input[name=percent]",
      ].entries()) {
        await p
          .locator(".rail nav button")
          .nth(i + 1)
          .click();
        await check("tab" + i, sel);
        if (i === 0) {
          await p.locator(".adminbox .row button").first().click();
          await check("editor", ".editor");
        }
      }
      assert.deepEqual(errors, []);
      console.log("PASS account", width);
      await p.close();
    }),
  );
} finally {
  await b.close();
}
