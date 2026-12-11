// Screenshots of the Grafana dashboard (Scripts/liveops-proof.sh): the whole page, and the top.
//   node Scripts/liveops/screenshot.mjs <grafana url> <out.png>
// Needs Playwright with Chromium (PLAYWRIGHT_DIR: a folder whose node_modules has it; default ~/.acro-webtools).
import { createRequire } from "node:module";
import { homedir } from "node:os";
import { join } from "node:path";

const require = createRequire(join(process.env.PLAYWRIGHT_DIR ?? join(homedir(), ".acro-webtools"), "package.json"));
const { chromium } = require("playwright");
const [url, out] = process.argv.slice(2);
const browser = await chromium.launch();
const page = await browser.newPage({ viewport: { width: 1680, height: 1050 }, deviceScaleFactor: 1 });
await page.goto(url, { waitUntil: "networkidle", timeout: 60000 });
// Panels load lazily as they scroll into view: scroll through the page, then wait for queries.
const height = await page.evaluate(() => document.querySelector(".scrollbar-view, main")?.scrollHeight ?? document.body.scrollHeight);
for (let y = 0; y < height; y += 600) {
  await page.evaluate((top) => { const el = document.querySelector(".scrollbar-view, main"); if (el) el.scrollTop = top; else window.scrollTo(0, top); }, y);
  await page.waitForTimeout(400);
}
await page.evaluate(() => { const el = document.querySelector(".scrollbar-view, main"); if (el) el.scrollTop = 0; else window.scrollTo(0, 0); });
await page.waitForTimeout(3000);
await page.screenshot({ path: out.replace(/\.png$/, "-top.png") });
// Kiosk mode lets the page grow to its full height for one tall picture.
await page.setViewportSize({ width: 1680, height: Math.max(1050, height + 120) });
await page.waitForTimeout(4000);
await page.screenshot({ path: out, fullPage: true });
await browser.close();
console.log(`saved ${out}`);
