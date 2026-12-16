import { setTimeout as pause } from "node:timers/promises";
const mail = "http://127.0.0.1:8025/api/v1/";
export async function signupCode(p, email) {
  for (let i = 0; i < 40; i++) {
    const { messages } = await (await p.request.get(mail + "messages")).json();
    const item = messages.find(
      (m) =>
        m.Subject.includes("Xác nhận đăng ký") &&
        m.To.some((t) => t.Address === email),
    );
    if (item) {
      const { Text } = await (
        await p.request.get(mail + "message/" + item.ID)
      ).json();
      const otp = Text.match(/\b[0-9]{6}\b/)?.[0];
      if (otp) return otp;
    }
    await pause(250);
  }
  throw new Error("Chưa nhận được OTP đăng ký trong Mailpit");
}
