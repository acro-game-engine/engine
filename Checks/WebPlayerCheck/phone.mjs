// Starts an assembled web player (an export, or Scripts/web-player.sh --no-serve) as a phone and as
// a desktop in Playwright's Chromium with WebGPU, and checks the defaults each gets (docs/Web.md,
// "Phones and touch"): a phone (hasTouch, isMobile) is `acro.isPhone` and runs at Low with dynamic
// resolution, a desktop at High without; `?env=ENGINE_DEVICE=desktop` and `ENGINE_QUALITY` override
// the guess. On the phone it also drags and pinches on the canvas (CDP touches) and checks that the
// engine saw the touches and no mouse presses, and that the page didn't scroll or zoom.
//
//   node Checks/WebPlayerCheck/phone.mjs <site dir> [out dir]
//
// ACRO_WEBTOOLS (default ~/.acro-webtools) has playwright. Exits non-zero when a check fails.
import { createRequire } from 'node:module';
import http from 'node:http';
import fs from 'node:fs';
import path from 'node:path';
import os from 'node:os';

const tools = process.env.ACRO_WEBTOOLS ?? path.join(os.homedir(), '.acro-webtools');
const require = createRequire(path.join(tools, 'package.json'));
const { chromium } = require('playwright');

const [siteArg, outArg] = process.argv.slice(2);
if (!siteArg) { console.error('usage: phone.mjs <site dir> [out dir]'); process.exit(2); }
const site = path.resolve(siteArg), out = outArg ? path.resolve(outArg) : undefined;
if (out) fs.mkdirSync(out, { recursive: true });

const types = { '.html': 'text/html', '.js': 'text/javascript', '.mjs': 'text/javascript', '.wasm': 'application/wasm', '.json': 'application/json' };
const server = http.createServer((req, res) => {
  let url = decodeURIComponent(new URL(req.url, 'http://localhost').pathname);
  if (url.endsWith('/')) url += 'index.html';
  const file = path.join(site, url);
  if (!file.startsWith(site)) { res.writeHead(403); res.end(); return; }
  fs.readFile(file, (err, data) => {
    if (err) { res.writeHead(404); res.end(); return; }
    res.writeHead(200, { 'content-type': types[path.extname(file)] ?? 'application/octet-stream', 'cache-control': 'no-store' });
    res.end(data);
  });
}).listen(0, '127.0.0.1');
await new Promise((r) => server.once('listening', r));
const port = server.address().port;

let failures = 0;
const log = [];
function check(ok, what) {
  const line = `${ok ? 'PASS' : 'FAIL'} ${what}`;
  console.log(line);
  log.push(line);
  if (!ok) failures++;
}
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));
const browser = await chromium.launch({ channel: 'chromium', args: ['--enable-unsafe-webgpu'] });

/** Opens the player in a phone- or desktop-like page and waits for its stats. */
async function start(label, { phone, query = '' }) {
  const options = phone
    ? { viewport: { width: 412, height: 915 }, deviceScaleFactor: 2.625, hasTouch: true, isMobile: true,
        userAgent: 'Mozilla/5.0 (Linux; Android 14) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36' }
    : { viewport: { width: 1280, height: 720 }, deviceScaleFactor: 1 };
  const context = await browser.newContext(options);
  const page = await context.newPage();
  page.on('console', (message) => log.push(`[${label}] ${message.text()}`));
  page.on('pageerror', (error) => log.push(`[${label}] pageerror ${error}`));
  await page.goto(`http://127.0.0.1:${port}/${query}`);
  const end = Date.now() + 120_000;
  let stats;
  while (Date.now() < end) {
    stats = await page.evaluate(() => (globalThis.acro?.stats?.frames > 30 ? globalThis.acro.stats : null)).catch(() => null);
    if (stats) break;
    const error = await page.evaluate(() => document.querySelector('#status.error .splash-message')?.textContent).catch(() => null);
    if (error) { check(false, `${label}: the page shows an error: ${error}`); break; }
    await sleep(250);
  }
  const acro = await page.evaluate(() => ({ isPhone: acro.isPhone, isTouch: acro.isTouch, renderer: acro.renderer }));
  return { context, page, stats, acro };
}

const summary = ({ stats, acro }) => JSON.stringify({ ...acro, quality: stats?.quality, isPhoneEngine: stats?.isPhone,
  dynamicResolution: stats?.dynamicResolution, render: stats && `${stats.renderWidth}x${stats.renderHeight}`, fps: stats?.fps });

// Phone.
const phone = await start('phone', { phone: true });
check(phone.acro.isPhone === true && phone.acro.isTouch === true, `phone: the page says phone and touch: ${summary(phone)}`);
check(phone.stats?.isPhone === true && phone.stats?.quality === 'low' && phone.stats?.dynamicResolution === true,
  'phone: the engine runs at Low with dynamic resolution');
const cdp = await phone.context.newCDPSession(phone.page);
const touch = (type, points = []) => cdp.send('Input.dispatchTouchEvent', {
  type, touchPoints: points.map(([x, y, id]) => ({ x, y, id, radiusX: 5, radiusY: 5, force: 1 })),
});
// A tap, a one-finger drag (orbits SampleGame's camera rig) and a pinch.
await touch('touchStart', [[200, 400, 0]]);
await sleep(50);
await touch('touchEnd');
await sleep(100);
await touch('touchStart', [[200, 400, 0]]);
for (let i = 1; i <= 10; i++) { await touch('touchMove', [[200 + i * 10, 400, 0]]); await sleep(16); }
await touch('touchEnd');
await sleep(100);
await touch('touchStart', [[180, 450, 1], [230, 450, 2]]);
for (let i = 1; i <= 10; i++) { await touch('touchMove', [[180 - i * 8, 450, 1], [230 + i * 8, 450, 2]]); await sleep(16); }
await touch('touchEnd');
await sleep(300);
const input = await phone.page.evaluate(() => acro.input);
check(input?.touchesBegan === 4 && input?.touchesEnded === 4 && input?.maxTouches === 2 && input?.mouseDowns === 0,
  `phone: the engine saw 4 touches, 2 at once, no mouse presses: ${JSON.stringify(input)}`);
const view = await phone.page.evaluate(() => [scrollX, scrollY, visualViewport.scale]);
check(view[0] === 0 && view[1] === 0 && view[2] === 1, `phone: the page didn't scroll or zoom: ${view}`);
const viewport = await phone.page.evaluate(() => document.querySelector('meta[name=viewport]').content);
check(/user-scalable=no/.test(viewport) && /viewport-fit=cover/.test(viewport), `phone: viewport ${viewport}`);
if (out) await phone.page.screenshot({ path: path.join(out, 'phone.png') });
await phone.context.close();

// Phone, told it's a desktop; phone with ENGINE_QUALITY.
const asDesktop = await start('phone-as-desktop', { phone: true, query: '?env=ENGINE_DEVICE=desktop' });
check(asDesktop.acro.isPhone === false && asDesktop.stats?.isPhone === false && asDesktop.stats?.quality === 'high'
  && asDesktop.stats?.dynamicResolution === false, `?env=ENGINE_DEVICE=desktop on a phone: desktop defaults: ${summary(asDesktop)}`);
await asDesktop.context.close();
const medium = await start('phone-medium', { phone: true, query: '?env=ENGINE_QUALITY=medium' });
check(medium.stats?.isPhone === true && medium.stats?.quality === 'medium', `?env=ENGINE_QUALITY=medium on a phone: ${summary(medium)}`);
await medium.context.close();

// Desktop.
const desktop = await start('desktop', { phone: false });
check(desktop.acro.isPhone === false && desktop.stats?.isPhone === false && desktop.stats?.quality === 'high'
  && desktop.stats?.dynamicResolution === false, `desktop: High, no dynamic resolution: ${summary(desktop)}`);
// A mouse click is still a click.
await desktop.page.mouse.click(640, 360);
await sleep(300);
const clicks = await desktop.page.evaluate(() => acro.input);
check(clicks?.mouseDowns === 1 && clicks?.touchesBegan === 0, `desktop: a mouse click is one press, no touch: ${JSON.stringify(clicks)}`);
await desktop.context.close();

if (out) fs.writeFileSync(path.join(out, 'phone.log'), log.join('\n') + '\n');
await browser.close();
server.close();
console.log(failures ? `${failures} check(s) failed` : 'all checks passed');
process.exit(failures ? 1 : 0);
