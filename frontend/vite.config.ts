import { defineConfig } from "vite";
import tailwindcss from "@tailwindcss/vite";
export default defineConfig(({ mode }) => ({
  plugins: [
    tailwindcss(),
    {
      name: "site-entry",
      transformIndexHtml: {
        order: "pre",
        handler: (html) =>
          mode === "admin"
            ? html
                .replace("/src/main.tsx", "/src/staff.tsx")
                .replace("Điện tử & công nghệ", "Quản trị nội bộ")
            : html,
      },
    },
  ],
  server: {
    proxy: {
      "/api":
        mode === "admin" ? "http://127.0.0.1:5174" : "http://127.0.0.1:8090",
    },
  },
}));
