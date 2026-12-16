import { createInterface } from "node:readline/promises";
import assert from "node:assert/strict";

let active;
export function staffToken(origin) {
  return (active ??= authenticate(origin));
}
async function authenticate(origin) {
  if (process.env.TEST_STAFF_TOKEN) return process.env.TEST_STAFF_TOKEN;
  async function post(path, data) {
    const res = await fetch(origin + "/api/staff/" + path, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify(data),
    });
    assert.equal(res.status, 200, path);
    return res.json();
  }
  const { challenge, enroll } = await post("login", {
    email: "admin@mach.vn",
    password: "Demo1234!",
  });
  assert(!enroll, "Hãy ghép thiết bị trước khi chạy kiểm thử.");
  const reader = createInterface({
    input: process.stdin,
    output: process.stdout,
  });
  try {
    const code = await reader.question("Nhập mã Authenticator mới › ");
    return (await post("verify", { challenge, code })).token;
  } finally {
    reader.close();
  }
}

export async function useStaff(page, origin) {
  const token = await staffToken(origin);
  if (new URL(page.url()).origin !== origin) await page.goto(origin);
  await page.evaluate((t) => sessionStorage.setItem("staffToken", t), token);
  await page.reload();
  await page.locator(".signout").waitFor();
}
