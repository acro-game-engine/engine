// Drives WebInputSmoke in Playwright's Chromium with phone emulation (hasTouch, isMobile) and checks
// the touches the engine saw: taps, several fingers, a finger leaving the canvas, focus loss, no
// doubled taps (no mouse presses from a touch), the primary touch's mouse emulation (?emulate=1),
// that a real mouse still works on the same page, and (?text=1) that a tap on a text field focuses the
// IME field during the tap and that an on-screen keyboard's text, Backspace and Enter reach the engine. Touches go through CDP's
// Input.dispatchTouchEvent, which can hold several fingers at once.
//
//   node Checks/WebInputSmoke/touch.mjs <PackageToJS output dir> [log file]
//
// Build and environment as smoke.mjs. Exits non-zero when a check fails.
import { createRequire } from 'node:module';
import http from 'node:http';
import fs from 'node:fs';
import path from 'node:path';
import os from 'node:os';
import { fileURLToPath } from 'node:url';

const here = path.dirname(fileURLToPath(import.meta.url));
const tools = process.env.ACRO_WEBTOOLS ?? path.join(os.homedir(), '.acro-webtools');
const require = createRequire(path.join(tools, 'package.json'));
const { chromium } = require('playwright');
const outputDir = path.resolve(process.argv[2] ?? '.build-wasm/plugins/PackageToJS/outputs/Package');
const logFile = process.argv[3];
const shimDir = process.env.WASI_SHIM_DIR ?? path.dirname(require.resolve('@bjorn3/browser_wasi_shim'));

const types = { '.html': 'text/html', '.js': 'text/javascript', '.mjs': 'text/javascript', '.wasm': 'application/wasm', '.json': 'application/json' };
const server = http.createServer((req, res) => {
  const url = new URL(req.url, 'http://localhost').pathname;
  let file;
  if (url === '/' || url === '/index.html') file = path.join(here, 'index.html');
  else if (url.startsWith('/wasi-shim/')) file = path.join(shimDir, url.slice('/wasi-shim/'.length));
  else file = path.join(outputDir, url);
  fs.readFile(file, (err, data) => {
    if (err) { res.writeHead(404); res.end(); return; }
    res.writeHead(200, { 'content-type': types[path.extname(file)] ?? 'application/octet-stream' });
    res.end(data);
  });
}).listen(0);
const port = server.address().port;

const lines = [];
let failures = 0;
process.on('exit', () => { if (logFile) fs.writeFileSync(logFile, lines.join('\n') + '\n'); });
function check(ok, what) {
  const line = `${ok ? 'PASS' : 'FAIL'} ${what}`;
  console.log(line);
  lines.push(line);
  if (!ok) failures++;
}
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));
// Positions go through the emulated device's scale: compare to a hundredth of a point.
const near = (a, b, eps = 0.01) => typeof a === 'number' && Math.abs(a - b) <= eps;
const at = (e, x, y) => !!e && near(e.x, x) && near(e.y, y);

const browser = await chromium.launch({ channel: 'chromium' });

/** A phone-sized page running the harness: `{ page, cdp, events, since, waitFor, touch }`. */
async function open(query = '') {
  const context = await browser.newContext({ viewport: { width: 400, height: 800 }, deviceScaleFactor: 2, hasTouch: true, isMobile: true });
  const page = await context.newPage();
  const events = [];
  page.on('console', (msg) => {
    const text = msg.text();
    lines.push(text);
    if (text.startsWith('[acro] {')) {
      try { events.push(JSON.parse(text.slice(7))); } catch { lines.push('(unparsed)'); }
    }
  });
  page.on('pageerror', (e) => lines.push(`pageerror: ${e.message}`));
  await page.goto(`http://localhost:${port}/${query}`);
  const since = (mark) => events.slice(mark);
  async function waitFor(mark, pred, ms = 3000) {
    const end = Date.now() + ms;
    while (Date.now() < end) {
      const hit = since(mark).find(pred);
      if (hit) return hit;
      await sleep(20);
    }
    return null;
  }
  check(!!(await waitFor(0, (e) => e.t === 'ready', 30000)), `harness started${query ? ` (${query})` : ''}`);
  // Mouse events that reach the page (compatibility events the engine must not see as presses).
  await page.evaluate(() => {
    window.__mouse = [];
    for (const type of ['mousedown', 'mouseup']) addEventListener(type, (e) => window.__mouse.push(type), true);
  });
  const cdp = await context.newCDPSession(page);
  // Each call is one touch event: `points` are the fingers down after it ({ x, y, id }).
  const touch = (type, points = []) => cdp.send('Input.dispatchTouchEvent', {
    type, touchPoints: points.map((p) => ({ x: p.x, y: p.y, id: p.id, radiusX: 5, radiusY: 5, force: p.force ?? 1 })),
  });
  return { context, page, cdp, events, since, waitFor, touch };
}

const touchesOf = (list) => list.filter((e) => e.t === 'touch');
const presses = (list) => list.filter((e) => e.t === 'button' && e.down);

// --- Taps ---
let h = await open();
const size = await h.waitFor(0, (e) => e.t === 'size');
check(size && size.width === 800 && size.height === 1600, `phone-sized canvas: ${JSON.stringify(size)}`);
let mark = h.events.length;
await h.touch('touchStart', [{ x: 100, y: 200, id: 0 }]);
await h.touch('touchEnd', []);
await h.waitFor(mark, (e) => e.t === 'touch' && e.phase === 'ended');
await sleep(300);
let seen = touchesOf(h.since(mark));
check(seen.length === 2 && seen[0].phase === 'began' && seen[1].phase === 'ended' && seen[0].id === seen[1].id,
  `a tap is one touch, began then ended: ${JSON.stringify(seen)}`);
check(at(seen[0], 100, 200), `at (100, 200) points (CSS pixels): ${seen[0] && [seen[0].x, seen[0].y]}`);
check(presses(h.since(mark)).length === 0, `no mouse press from the tap: ${JSON.stringify(presses(h.since(mark)))}`);
const pageMouse = await h.page.evaluate(() => window.__mouse);
check(pageMouse.length === 0, `the browser sent no compatibility mouse events: ${JSON.stringify(pageMouse)}`);
let counts = await h.page.evaluate(() => acro.input);
check(counts && counts.touchesBegan === 1 && counts.touchesEnded === 1 && counts.mouseDowns === 0,
  `acro.input counts one tap: ${JSON.stringify(counts)}`);

// Playwright's own tap (touchscreen.tap) too.
mark = h.events.length;
await h.page.touchscreen.tap(50, 60);
await h.waitFor(mark, (e) => e.t === 'touch' && e.phase === 'ended');
await sleep(300);
seen = touchesOf(h.since(mark));
check(seen.length === 2 && at(seen[0], 50, 60) && presses(h.since(mark)).length === 0,
  `touchscreen.tap: one touch, no mouse press: ${JSON.stringify(seen)}`);

// --- Two fingers: pinch ---
mark = h.events.length;
await h.touch('touchStart', [{ x: 150, y: 400, id: 1 }]);
await h.touch('touchStart', [{ x: 150, y: 400, id: 1 }, { x: 250, y: 400, id: 2 }]);
for (let i = 1; i <= 5; i++) {
  await h.touch('touchMove', [{ x: 150 - i * 10, y: 400, id: 1 }, { x: 250 + i * 10, y: 400, id: 2 }]);
  await sleep(20);
}
await h.touch('touchEnd', [{ x: 100, y: 400, id: 1 }]);
await h.touch('touchEnd', []);
await h.waitFor(mark, (e) => e.t === 'touch' && e.phase === 'ended' && e.down === 0);
await sleep(200);
seen = touchesOf(h.since(mark));
const ids = [...new Set(seen.map((e) => e.id))];
check(ids.length === 2, `two fingers, two ids: ${JSON.stringify(ids)}`);
check(!!seen.find((e) => e.phase === 'began' && e.down === 2), 'both down at once');
const last = (id, phase) => seen.filter((e) => e.id === id && e.phase === phase).at(-1);
const a = last(ids[0], 'moved'), b = last(ids[1], 'moved');
check(a && b && near(a.x, 100) && near(b.x, 300), `they spread apart: ${a && a.x}, ${b && b.x}`);
check(ids.every((id) => !!last(id, 'ended')), 'both end');
check(seen.every((e) => e.pressure > 0 && e.pressure <= 1), `pressure in 0...1: ${[...new Set(seen.map((e) => e.pressure))]}`);
check(presses(h.since(mark)).length === 0, 'no mouse press from the pinch');
counts = await h.page.evaluate(() => acro.input);
check(counts.maxTouches === 2 && counts.touchesDown === 0, `acro.input: ${JSON.stringify(counts)}`);

// --- A finger that slides off the canvas still ends its touch ---
await h.page.addStyleTag({ content: '#game { width: 300px !important; height: 300px !important; margin: 50px; }' });
await sleep(200);
mark = h.events.length;
await h.touch('touchStart', [{ x: 100, y: 100, id: 3 }]);
await h.touch('touchMove', [{ x: 390, y: 700, id: 3 }]);
await h.touch('touchEnd', []);
await h.waitFor(mark, (e) => e.t === 'touch' && e.phase === 'ended');
await sleep(200);
seen = touchesOf(h.since(mark));
const outside = seen.find((e) => e.phase === 'moved');
check(at(seen[0], 50, 50), `positions are from the canvas's corner: ${seen[0] && [seen[0].x, seen[0].y]}`);
check(at(outside, 340, 650), `moves outside the canvas still arrive: ${JSON.stringify(outside)}`);
check(seen.at(-1)?.phase === 'ended', 'and it ends');

// --- Focus loss cancels the touches that are down ---
mark = h.events.length;
await h.touch('touchStart', [{ x: 100, y: 100, id: 4 }, { x: 150, y: 150, id: 5 }]);
await h.waitFor(mark, (e) => e.t === 'touch' && e.down === 2);
await h.page.evaluate(() => dispatchEvent(new Event('blur')));
await h.waitFor(mark, (e) => e.t === 'touch' && e.phase === 'cancelled' && e.down === 0);
seen = touchesOf(h.since(mark));
check(seen.filter((e) => e.phase === 'cancelled').length === 2, `blur cancels both: ${JSON.stringify(seen.map((e) => e.phase))}`);
await h.page.evaluate(() => dispatchEvent(new Event('focus')));
await h.touch('touchEnd', []);  // the lifted fingers' ends report nothing
await sleep(200);
check(touchesOf(h.since(mark)).filter((e) => e.phase === 'ended').length === 0, 'their late ends are ignored');

// --- A real mouse still clicks (after the compatibility window) ---
await sleep(1000);
mark = h.events.length;
await h.page.mouse.click(120, 130);
const click = await h.waitFor(mark, (e) => e.t === 'button' && e.button === 'left' && !e.down);
check(!!click && at(click, 70, 80) && presses(h.since(mark)).length === 1 && touchesOf(h.since(mark)).length === 0,
  `a mouse click at (120, 130) is one left press at (70, 80) in the canvas, no touch: ${JSON.stringify(h.since(mark).filter((e) => e.t === 'button'))}`);
const scroll = await h.page.evaluate(() => [scrollX, scrollY, visualViewport.scale]);
check(scroll[0] === 0 && scroll[1] === 0 && scroll[2] === 1, `the page didn't scroll or zoom: ${scroll}`);
await h.page.screenshot({ path: path.join(path.dirname(logFile ?? path.join(os.tmpdir(), 'x')), 'webinputsmoke-touch.png') });
await h.context.close();

// --- Mouse emulation (?emulate=1): the primary touch drives the left button, the second doesn't ---
h = await open('?emulate=1');
mark = h.events.length;
// (A frame apart each, so the press and the release are logged where they happened.)
for (const [type, points] of [['touchStart', [{ x: 80, y: 90, id: 0 }]],
                              ['touchStart', [{ x: 80, y: 90, id: 0 }, { x: 200, y: 300, id: 1 }]],
                              ['touchMove', [{ x: 85, y: 95, id: 0 }, { x: 210, y: 310, id: 1 }]],
                              ['touchEnd', [{ x: 210, y: 310, id: 1 }]],
                              ['touchEnd', []]]) {
  await h.touch(type, points);
  await sleep(60);
}
await h.waitFor(mark, (e) => e.t === 'touch' && e.phase === 'ended' && e.down === 0);
await sleep(300);
const buttons = h.since(mark).filter((e) => e.t === 'button');
check(buttons.length === 2 && buttons[0].down && at(buttons[0], 80, 90) && !buttons[1].down && at(buttons[1], 85, 95),
  `emulation: one left press and release at the primary touch: ${JSON.stringify(buttons)}`);
await h.context.close();

// --- On-screen keyboard (?text=1): a tap on a text field focuses the hidden IME field during the tap
// (phone browsers open the keyboard only then); typing and its Backspace / Enter reach the engine ---
h = await open('?text=1');
await h.page.evaluate(() => {
  window.__imeAtPointerUp = [];
  // After the canvas's own listener: whether the IME field had focus while the tap was handled.
  addEventListener('pointerup', () => window.__imeAtPointerUp.push(document.activeElement?.dataset?.acroIme === '1'));
});
const imeFocused = () => h.page.evaluate(() => document.activeElement?.dataset?.acroIme === '1');
mark = h.events.length;
await h.touch('touchStart', [{ x: 300, y: 500, id: 0 }]);
await h.touch('touchEnd', []);
await h.waitFor(mark, (e) => e.t === 'touch' && e.phase === 'ended');
await sleep(200);
check(!(await imeFocused()), 'a tap elsewhere focuses no IME field (no keyboard)');
mark = h.events.length;
await h.touch('touchStart', [{ x: 50, y: 30, id: 0 }]);
await h.touch('touchEnd', []);
const started = await h.waitFor(mark, (e) => e.t === 'textInput' && e.active);
let atPointerUp = await h.page.evaluate(() => window.__imeAtPointerUp);
check(atPointerUp.length === 2 && atPointerUp[0] === false && atPointerUp[1] === true, `a tap on the text field focuses the IME field during the tap: ${JSON.stringify(atPointerUp)}`);
check(!!started, 'the engine starts text input a frame later');
await sleep(200);
check(await imeFocused(), 'the IME field keeps its focus once text input runs');
mark = h.events.length;
await h.cdp.send('Input.insertText', { text: 'hi' });
const typed = await h.waitFor(mark, (e) => e.t === 'text');
check(typed?.text === 'hi', `keyboard text reaches the engine: ${JSON.stringify(typed)}`);
mark = h.events.length;
await h.page.evaluate(() => document.execCommand('delete'));  // an on-screen Backspace: only an input event
const backspace = await h.waitFor(mark, (e) => e.t === 'press' && e.key === 'backspace');
check(!!backspace, `an on-screen keyboard's Backspace (deleteContentBackward) is a Backspace press: ${JSON.stringify(h.since(mark))}`);
mark = h.events.length;
await h.page.evaluate(() => document.execCommand('delete'));  // again: the field's resting text was put back
check(!!(await h.waitFor(mark, (e) => e.t === 'press' && e.key === 'backspace')), 'Backspace works again on the emptied field');
mark = h.events.length;
await h.page.evaluate(() => document.execCommand('insertLineBreak'));
check(!!(await h.waitFor(mark, (e) => e.t === 'press' && e.key === 'enter')), 'an on-screen Enter (insertLineBreak) is an Enter press');
mark = h.events.length;
await h.touch('touchStart', [{ x: 300, y: 500, id: 0 }]);
await h.touch('touchEnd', []);
check(!!(await h.waitFor(mark, (e) => e.t === 'textInput' && !e.active)), 'a tap elsewhere stops text input');
await sleep(200);
check(!(await imeFocused()), 'the IME field gives up its focus (the keyboard closes)');
await h.context.close();

await browser.close();
server.close();
console.log(failures ? `${failures} check(s) failed` : 'all checks passed');
process.exit(failures ? 1 : 0);
