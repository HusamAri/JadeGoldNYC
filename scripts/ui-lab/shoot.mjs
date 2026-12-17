// ui-lab çıktısını masaüstü, koyu ve telefon genişliğinde çeker; yatay
// taşmayı ve küçük dokunma hedeflerini ölçer. Kullanım: README.md
import path from "node:path";
import fs from "node:fs";
const pw = await import(process.env.PLAYWRIGHT_PKG || "/opt/node-tools/node_modules/playwright/index.js");
const chromium = pw.chromium ?? pw.default.chromium;
const dir = path.dirname(new URL(import.meta.url).pathname);
const out = process.env.LAB_OUT || path.join(dir, "shots");
fs.mkdirSync(out, { recursive: true });
const browser = await chromium.launch();
const views = [
  ["desktop", { width: 1440, height: 900 }, false],
  ["dark", { width: 1440, height: 900 }, true],
  ["phone", { width: 390, height: 844 }, false],
];
for (const [name, viewport, dark] of views) {
  const ctx = await browser.newContext({ viewport, deviceScaleFactor: 1, colorScheme: dark ? "dark" : "light" });
  const page = await ctx.newPage();
  await page.goto("file://" + path.join(dir, "out.html"));
  if (dark) await page.evaluate(() => document.documentElement.classList.add("dark"));
  for (const id of ["siparisler", "maliyet", "reklam", "yeni"]) {
    const el = page.locator("#" + id);
    await el.screenshot({ path: path.join(out, `${name}-${id}.png`) });
    const m = await el.evaluate((sec) => {
      const vw = document.documentElement.clientWidth;
      const scrollers = [...sec.querySelectorAll("*")].filter((e) => e.scrollWidth > e.clientWidth + 2 && getComputedStyle(e).overflowX !== "visible");
      const spill = [...sec.querySelectorAll("*")].filter((e) => { const r = e.getBoundingClientRect(); return r.width > 0 && r.right > vw + 1 && !scrollers.some((s) => s.contains(e)); }).length;
      const small = [...sec.querySelectorAll("button, select, input, a")].filter((e) => { const r = e.getBoundingClientRect(); return r.width > 0 && r.height < 28; }).length;
      const tiny = [...sec.querySelectorAll("*")].filter((e) => e.children.length === 0 && e.textContent.trim() && parseFloat(getComputedStyle(e).fontSize) < 11).length;
      return { h: Math.round(sec.getBoundingClientRect().height), scrollers: scrollers.map((s) => `${s.clientWidth}/${s.scrollWidth}`), spill, small, tiny };
    });
    console.log(name, id, JSON.stringify(m));
  }
  await ctx.close();
}
await browser.close();
