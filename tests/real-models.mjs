import { createHash } from "node:crypto";
import { chromium } from "playwright-core";
import assert from "node:assert/strict";
const base = process.env.BASE_URL || "http://127.0.0.1:5173";
const get = async (path) => {
  const response = await fetch(base + "/api/" + path);
  assert(response.ok, path);
  return response.json();
};
const collection = await get("products?models=true&size=100");
assert.equal(collection.total, 232);
assert.equal((await get("products")).total, collection.total);
const graphics = new Set();
const bodies = new Set();
const images = new Set();
const sources = new Set();
const names = new Set();
for (let category = 202; category <= 230; category++) {
  const group = await get(
    "products?category=" + category + "&models=true&size=100",
  );
  assert.equal(group.total, 8);
  for (const item of group.items) {
    const p = await get("products/" + item.id);
    assert.equal(p.category_id, category);
    assert(!sources.has(p.source_url), p.source_url);
    assert(!names.has(p.name), p.name);
    sources.add(p.source_url);
    names.add(p.name);
    assert(
      p.description.length > 300 &&
        p.description.includes("\n\n") &&
        p.specs.split(";").length >= 10 &&
        p.source_url.startsWith("https://"),
    );
    assert(p.gallery && (await get("stock/" + p.id)).quantity >= 0);
    const files = [p.image, ...p.gallery.split(",")];
    assert(files.length >= 5, p.name);
    const features = p.description.split("\n\n");
    assert.equal(features.length, 3, p.name);
    const angles = new Set();
    for (const feature of features) {
      const match = feature.match(/^## \[F([1-3])\] (.+)\n(.+)$/);
      assert(match, p.name);
      assert(!bodies.has(match[3]), p.name);
      bodies.add(match[3]);
      const src = "/features/" + p.id + "-" + match[1] + ".svg";
      assert(!files.includes(src));
      const r = await fetch(base + src);
      assert(r.headers.get("content-type")?.includes("image/svg+xml"), src);
      const svg = await r.text();
      assert(!/<image|<script|href=|\/catalog\//i.test(svg));
      assert(svg.includes("<title>") && svg.includes("<path"));
      const hash = createHash("sha256").update(svg).digest("hex");
      assert(!graphics.has(hash), src);
      graphics.add(hash);
      angles.add(src);
    }
    assert.equal(angles.size, 3, p.name);
    for (const file of files) {
      const response = await fetch(base + file);
      assert.equal(response.headers.get("content-type"), "image/webp", file);
      const bytes = Buffer.from(await response.arrayBuffer());
      assert(
        bytes.byteLength > 1000 && bytes.toString("ascii", 8, 12) === "WEBP",
        file,
      );
      const hash = createHash("sha256").update(bytes).digest("hex");
      assert(!images.has(hash), file);
      images.add(hash);
    }
  }
}
assert.equal(graphics.size, 696);
console.log("PASS 696 feature illustrations");
console.log("PASS 29 categories, 232 models, " + images.size + " images");
const b = await chromium.launch({ channel: "chrome" });
try {
  for (const width of [1440, 390, 320, 768, 1024]) {
    const p = await b.newPage({ viewport: { width, height: 950 } });
    p.setDefaultTimeout(7000);
    const errors = [];
    p.on("pageerror", (e) => errors.push(e.message));
    async function check(key) {
      await p.evaluate(async () => {
        await document.fonts.ready;
        await Promise.all(
          [...document.images]
            .filter((i) => i.loading !== "lazy")
            .map((i) => i.decode()),
        );
      });
      assert(
        await p.evaluate(
          () => document.documentElement.scrollWidth <= innerWidth,
        ),
        key + " " + width,
      );
      if (process.env.SHOTS && [1440, 390].includes(width))
        await p.screenshot({
          path: process.env.SHOTS + key + width + ".jpg",
          quality: 83,
        });
    }
    await p.goto(base + "/shop?category=210");
    await p.locator("article a[href='/p/317']").waitFor();
    await check("list");
    await p.locator("article a[href='/p/317']").click();
    await p.locator(".pair").first().waitFor();
    await check("phone");
    assert(
      await p.evaluate(
        () =>
          document.querySelector(".viewCount").getBoundingClientRect().bottom <=
          document.querySelector(".thumbs").getBoundingClientRect().top,
      ),
    );
    assert((await p.locator(".specs tbody").count()) >= 4);
    assert(
      (await p.locator(".storyCopy p").first().innerText()).includes("video"),
    );
    assert.equal(await p.locator(".thumbs button").count(), 5);
    await p.locator(".thumbs button").nth(1).click();
    await p.locator(".bigimage").click();
    await p.keyboard.press("ArrowRight");
    await p.locator('dialog[open] img[src="/catalog/317-3.webp"]').waitFor();
    await p.keyboard.press("Escape");
    await p.locator(".storyPhoto").last().scrollIntoViewIfNeeded();
    assert.equal(await p.locator(".storyPhoto img").count(), 3);
    assert.equal(await p.locator(".storyCopy h3").count(), 3);
    for (const [i, src] of [
      "/features/317-1.svg",
      "/features/317-2.svg",
    ].entries()) {
      await p.locator(".storyPhoto").nth(i).click();
      await p.locator('dialog[open] img[src="' + src + '"]').waitFor();
      await p.keyboard.press("Escape");
    }
    await p.locator(".storyPhoto").last().click();
    await p.locator('dialog[open] img[src="/features/317-3.svg"]').waitFor();
    await p.keyboard.press("ArrowRight");
    await p.locator('dialog[open] img[src="/features/317-1.svg"]').waitFor();
    await p.keyboard.press("Escape");
    await p.locator("#part1").evaluate((e) => e.scrollIntoView());
    await check("story");
    await p.locator(".purchase .btn").first().click();
    await p.waitForURL("**/gio");
    await p.locator('.basketrow img[src="/catalog/317-1.webp"]').waitFor();
    await check("cart");
    await p.goto(base + "/p/304");
    await p.locator(".sourceLink").waitFor();
    await check("gpu");
    assert.deepEqual(errors, []);
    await p.close();
    console.log("PASS", width);
  }
} finally {
  await b.close();
}
