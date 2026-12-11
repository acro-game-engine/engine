// End-to-end check that games use the WebSocket transport (docs/Server.md "Web and native game
// clients"): a dedicated server (`GameRunner <module> <scene> --server --avatars`: UDP and
// WebSocket in one world), the game's Web export in Playwright's Chromium joining it with
// `?server=ws://...&bot=1`, and a native `GameRunner ... --connect <udp> --headless --bot`. Each
// must see the other's avatar walk. Then the server is stopped (SIGTERM) and the browser must
// see a clean WebSocket close (the page reports the disconnect).
//
//   node Spikes/WebNetClient/game-check.mjs <web export folder> <GameRunner binary> <module> <scene file> [log file]
//
// TRANSPORT=webtransport runs the same with WebTransport (HTTP/3 datagrams, docs/Networking.md
// "WebTransport"): the server gets `--wt-port 0` and a throwaway self-signed ECDSA certificate
// (10 days: browsers accept such a certificate by its SHA-256, `serverCertificateHashes`), the page
// joins with `?server=https://127.0.0.1:<port>/#sha256=<hash>`, and after the walk a second tab joins
// through a UDP relay that drops LOSS (default 0.2) of the packets both ways: its snapshots must
// keep arriving (datagrams are never resent, so nothing waits for a lost one). Needs ngtcp2 with
// its OpenSSL helper (brew install libngtcp2) for the server.
//
// e.g. (after `Editor --build-game Projects/SampleGame --platform web --out <dir>`):
//   (cd ~/.acro-webtools && node <repo>/Spikes/WebNetClient/game-check.mjs <dir>/SampleGame <repo>/.build/debug/GameRunner \
//        SampleGame <repo>/Projects/SampleGame/Assets/Scenes/Main.scene)
//
// Environment: ACRO_WEBTOOLS (default ~/.acro-webtools) has playwright; WS_URL_HOST (default
// 127.0.0.1) is the host the page connects to; SECURE=1 runs the server with a throwaway
// self-signed certificate (wss://, needs the openssl command and an OpenSSL libssl).
import { createRequire } from 'node:module';
import { spawn, execFileSync } from 'node:child_process';
import http from 'node:http';
import dgram from 'node:dgram';
import fs from 'node:fs';
import path from 'node:path';
import os from 'node:os';

const tools = process.env.ACRO_WEBTOOLS ?? path.join(os.homedir(), '.acro-webtools');
const require = createRequire(path.join(tools, 'package.json'));
const { chromium } = require('playwright');
const [siteArg, runnerArg, module, sceneArg, logFile] = process.argv.slice(2);
if (!siteArg || !runnerArg || !module || !sceneArg) {
  console.error('usage: game-check.mjs <web export folder> <GameRunner binary> <module> <scene file> [log file]');
  process.exit(2);
}
const site = path.resolve(siteArg), runner = path.resolve(runnerArg), scene = path.resolve(sceneArg);
const host = process.env.WS_URL_HOST ?? '127.0.0.1';
const webTransport = process.env.TRANSPORT === 'webtransport';
const secure = process.env.SECURE === '1' || webTransport;
const loss = Number(process.env.LOSS ?? '0.2');

const lines = [];
let failures = 0;
function say(line) { console.log(line); lines.push(line); }
function check(ok, what) { say(`${ok ? 'PASS' : 'FAIL'} ${what}`); if (!ok) failures++; }
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));

const types = { '.html': 'text/html', '.js': 'text/javascript', '.mjs': 'text/javascript', '.wasm': 'application/wasm', '.json': 'application/json' };
const page = http.createServer((req, res) => {
  let url = decodeURIComponent(new URL(req.url, 'http://localhost').pathname);
  if (url === '/') url = '/index.html';
  const file = path.join(site, url);
  if (!file.startsWith(site)) { res.writeHead(403); res.end(); return; }
  fs.readFile(file, (err, data) => {
    if (err) { res.writeHead(404); res.end(); return; }
    res.writeHead(200, { 'content-type': types[path.extname(file)] ?? 'application/octet-stream', 'cache-control': 'no-store' });
    res.end(data);
  });
}).listen(0, '127.0.0.1');
await new Promise((r) => page.once('listening', r));
const pagePort = page.address().port;

/** Starts a process and collects its output lines; `waitFor(regex)` resolves with the first match. */
function start(name, args) {
  const child = spawn(runner, args, { stdio: ['ignore', 'pipe', 'pipe'] });
  const output = [];
  const waiters = [];
  const onLine = (line) => {
    output.push(line);
    lines.push(`[${name}] ${line}`);
    for (const w of [...waiters]) { const m = line.match(w.regex); if (m) { waiters.splice(waiters.indexOf(w), 1); w.resolve(m); } }
  };
  for (const stream of [child.stdout, child.stderr]) {
    let buffer = '';
    stream.on('data', (chunk) => {
      buffer += chunk;
      let index;
      while ((index = buffer.indexOf('\n')) >= 0) { onLine(buffer.slice(0, index)); buffer = buffer.slice(index + 1); }
    });
  }
  const exited = new Promise((r) => child.on('exit', (code) => r(code)));
  return {
    child, output, exited,
    waitFor: (regex, ms = 120000) => new Promise((resolve) => {
      const hit = output.map((l) => l.match(regex)).find(Boolean);
      if (hit) return resolve(hit);
      waiters.push({ regex, resolve });
      setTimeout(() => resolve(null), ms);
    }),
  };
}

let tlsArgs = [];
let tmp;
if (secure) {
  tmp = fs.mkdtempSync(path.join(os.tmpdir(), 'acro-game-wss-'));
  const cert = path.join(tmp, 'cert.pem'), key = path.join(tmp, 'key.pem');
  execFileSync('openssl', ['req', '-x509', '-newkey', 'ec', '-pkeyopt', 'ec_paramgen_curve:prime256v1', '-nodes', '-keyout', key, '-out', cert,
    '-days', '10', '-subj', '/CN=localhost', '-addext', 'subjectAltName=DNS:localhost,IP:127.0.0.1,IP:::1'], { stdio: 'ignore' });
  tlsArgs = ['--cert', cert, '--key', key];
}

let browser;
try {
  // The server: UDP and WebSocket on free ports, avatars for every client, no health endpoint.
  const server = start('server', [module, scene, '--server', '--avatars', '--port', '0', '--ws-port', '0', '--no-health', '--duration', '180', ...tlsArgs,
    ...(webTransport ? ['--wt-port', '0'] : [])]);
  const ready = await server.waitFor(webTransport ? /server\.started .* port=(\d+) .*wsPort=(\d+).* wtPort=(\d+) wtCertHash=([0-9a-f]{64})/
    : /server\.started .* port=(\d+) .*wsPort=(\d+)/);
  check(!!ready, `server started (${ready?.[0] ?? server.output.slice(-3).join(' | ')})`);
  if (!ready) throw new Error('no server');
  const [udpPort, wsPort, wtPort, certHash] = [ready[1], ready[2], ready[3], ready[4]];
  const wtURL = (port) => `https://127.0.0.1:${port}/#sha256=${certHash}`;
  const serverURL = webTransport ? wtURL(wtPort) : `${secure ? 'wss' : 'ws'}://${secure ? 'localhost' : host}:${wsPort}`;
  const transportName = webTransport ? 'webtransport' : 'websocket';

  // The browser: the game's Web export joining over WebSocket, walking on its own (?bot=1).
  // (WebTransport is checked without --ignore-certificate-errors: the hash must do.)
  browser = await chromium.launch({ channel: 'chromium', args: ['--enable-unsafe-webgpu', ...(secure && !webTransport ? ['--ignore-certificate-errors'] : [])] });
  const context = await browser.newContext({ ignoreHTTPSErrors: !webTransport, viewport: { width: 960, height: 540 } });
  const tab = await context.newPage();
  tab.on('console', (msg) => lines.push(`[browser] ${msg.text()}`));
  tab.on('pageerror', (error) => say(`[browser] page error: ${error}`));
  await tab.goto(`http://127.0.0.1:${pagePort}/?server=${encodeURIComponent(serverURL)}&bot=1`);

  // The native client: UDP, walking in a circle, printing how far it saw the others walk.
  const native = start('native', [module, scene, '--connect', `127.0.0.1:${udpPort}`, '--headless', '--bot', '--duration', '30']);

  // The browser's view: its own avatar walking, and the native client's ("Player N" other than its own).
  let net = null;
  const travelled = {};
  const last = {};
  const deadline = Date.now() + 150000;
  while (Date.now() < deadline) {
    const text = await tab.evaluate(() => globalThis.acro?.net ?? null);
    net = text ? JSON.parse(text) : null;
    for (const player of net?.players ?? []) {
      const p = player.position, q = last[player.name];
      if (q) travelled[player.name] = (travelled[player.name] ?? 0) + Math.hypot(p[0] - q[0], p[1] - q[1], p[2] - q[2]);
      last[player.name] = p;
    }
    const others = Object.entries(travelled).filter(([name]) => name !== `Player ${net?.client}`);
    if ((net?.walked ?? 0) >= 3 && others.some(([, m]) => m >= 3)) break;
    await sleep(250);
  }
  const mine = `Player ${net?.client}`;
  const others = Object.entries(travelled).filter(([name]) => name !== mine);
  check(!webTransport || net?.transport === 'webtransport', `browser's transport: ${net?.transport}`);
  check((net?.walked ?? 0) >= 3, `browser (${serverURL}) walked its avatar ${net?.walked ?? 0} m (client ${net?.client}, ${net?.snapshots} snapshots, rtt ${net?.rttMs} ms)`);
  check(others.some(([, m]) => m >= 3), `browser saw the native client's avatar walk: ${others.map(([n, m]) => `${n} ${m.toFixed(1)} m`).join(', ') || 'none'}`);
  const nativeExit = await native.exited;
  const seen = native.output.filter((l) => l.startsWith('Seen: '));
  const browserPlayer = seen.map((l) => l.match(/^Seen: (Player \d+) walked ([\d.]+) m/)).find((m) => m && m[1] === mine);
  check(!!browserPlayer && Number(browserPlayer[2]) >= 3, `native UDP client saw the browser's avatar (${mine}) walk: ${seen.join('; ') || native.output.slice(-3).join(' | ')}`);
  check(nativeExit === 0, `native client exited ${nativeExit}`);
  const joined = server.output.filter((l) => /client\.connected/.test(l));
  check(joined.some((l) => new RegExp(`transport=${transportName}`).test(l)) && joined.some((l) => /transport=udp/.test(l)),
    `server had a ${transportName} and a UDP client: ${joined.join('; ')}`);

  if (webTransport) {
    // Induced loss: a second tab through a UDP relay that drops `loss` of the datagrams both ways.
    const relay = dgram.createSocket('udp4');
    const upstream = dgram.createSocket('udp4');
    let browserEnd = null;
    const counts = { forwarded: 0, dropped: 0 };
    const drop = () => { if (Math.random() < loss) { counts.dropped++; return true; } counts.forwarded++; return false; };
    relay.on('message', (msg, rinfo) => { browserEnd = rinfo; if (!drop()) upstream.send(msg, Number(wtPort), '127.0.0.1'); });
    upstream.on('message', (msg) => { if (browserEnd && !drop()) relay.send(msg, browserEnd.port, browserEnd.address); });
    await new Promise((r) => relay.bind(0, '127.0.0.1', r));
    await new Promise((r) => upstream.bind(0, '127.0.0.1', r));
    const lossy = await context.newPage();
    lossy.on('console', (msg) => lines.push(`[lossy] ${msg.text()}`));
    await lossy.goto(`http://127.0.0.1:${pagePort}/?server=${encodeURIComponent(wtURL(relay.address().port))}&bot=1`);
    // Wait for it to connect, then sample its snapshot count every 100 ms for 8 s.
    const connectDeadline = Date.now() + 60000;
    let state = null;
    while (Date.now() < connectDeadline) {
      const text = await lossy.evaluate(() => globalThis.acro?.net ?? null);
      state = text ? JSON.parse(text) : null;
      if (state?.state === 'connected' && state.snapshots > 0) break;
      await sleep(200);
    }
    check(state?.state === 'connected', `lossy tab connected through ${Math.round(loss * 100)}% loss: ${state?.state ?? 'no state'}`);
    const samples = [];
    const start = Date.now();
    while (Date.now() - start < 8000) {
      const text = await lossy.evaluate(() => globalThis.acro?.net ?? null);
      const s = text ? JSON.parse(text) : null;
      samples.push({ t: Date.now(), snapshots: s?.snapshots ?? 0, walked: s?.walked ?? 0 });
      await sleep(100);
    }
    let longest = 0, since = samples[0]?.t ?? 0;
    for (let i = 1; i < samples.length; i++) {
      if (samples[i].snapshots > samples[i - 1].snapshots) { longest = Math.max(longest, samples[i].t - since); since = samples[i].t; }
    }
    longest = Math.max(longest, (samples.at(-1)?.t ?? 0) - since);
    const got = (samples.at(-1)?.snapshots ?? 0) - (samples[0]?.snapshots ?? 0);
    const seconds = ((samples.at(-1)?.t ?? 0) - (samples[0]?.t ?? 0)) / 1000;
    const rate = got / seconds;
    say(`lossy relay: forwarded ${counts.forwarded}, dropped ${counts.dropped} (${Math.round(100 * counts.dropped / Math.max(1, counts.forwarded + counts.dropped))}%)`);
    check(rate >= 20 * (1 - loss) * 0.6, `under ${Math.round(loss * 100)}% loss snapshots kept arriving: ${got} in ${seconds.toFixed(1)} s (${rate.toFixed(1)}/s of the server's 20/s)`);
    check(longest < 1000, `longest stretch without a new snapshot under loss: ${longest} ms (the page reports every 0.5 s; no stall waiting for resends)`);
    check((samples.at(-1)?.walked ?? 0) > (samples[0]?.walked ?? 0), `the lossy tab's avatar kept walking (${samples[0]?.walked} m to ${samples.at(-1)?.walked} m)`);
    await lossy.close();
    relay.close();
    upstream.close();

    // A browser without WebTransport (Safari 18): the address's wss:// fallback. (Its own context,
    // which ignores certificate errors for the self-signed wss:// port.)
    const fallbackContext = await browser.newContext({ ignoreHTTPSErrors: true, viewport: { width: 640, height: 360 } });
    const old = await fallbackContext.newPage();
    old.on('console', (msg) => lines.push(`[fallback] ${msg.text()}`));
    await old.addInitScript(() => { delete globalThis.WebTransport; });
    const both = `${wtURL(wtPort)},wss://localhost:${wsPort}/`;
    await old.goto(`http://127.0.0.1:${pagePort}/?server=${encodeURIComponent(both)}&bot=1`);
    let fallbackState = null;
    const fallbackDeadline = Date.now() + 60000;
    while (Date.now() < fallbackDeadline) {
      const text = await old.evaluate(() => globalThis.acro?.net ?? null);
      fallbackState = text ? JSON.parse(text) : null;
      if (fallbackState?.state === 'connected' && fallbackState.snapshots > 0) break;
      await sleep(250);
    }
    check(fallbackState?.state === 'connected' && fallbackState.transport === 'websocket',
      `a browser without WebTransport fell back to wss:// (${both}): ${fallbackState?.state}, transport ${fallbackState?.transport}`);
    await fallbackContext.close();
  }

  // A graceful stop closes the browser's WebSocket / WebTransport session (1001) and the page reports the disconnect.
  server.child.kill('SIGTERM');
  const serverExit = await server.exited;
  check(serverExit === 0, `server stopped with ${serverExit}`);
  let closed = null;
  const closeDeadline = Date.now() + 15000;
  while (Date.now() < closeDeadline) {
    const text = await tab.evaluate(() => globalThis.acro?.net ?? null);
    const state = text ? JSON.parse(text) : null;
    if (state?.state === 'disconnected') { closed = state; break; }
    await sleep(200);
  }
  const closeLine = lines.find((l) => l.startsWith('[browser]') && /closed \(1001/.test(l));
  check(!!closed, `browser saw the server go: ${closed?.reason ?? 'no'}${closeLine ? ` (${closeLine})` : ''}`);
  if (webTransport) check(/closed \(1001/.test(closed?.reason ?? ''), 'the WebTransport session closed with 1001 (server shutting down)');
  await tab.screenshot({ path: path.join(os.tmpdir(), 'acro-game-check.png') }).catch(() => {});
} catch (error) {
  say(`FAIL ${error}`);
  failures++;
} finally {
  await browser?.close();
  page.close();
  if (tmp) fs.rmSync(tmp, { recursive: true, force: true });
  if (logFile) fs.writeFileSync(logFile, lines.join('\n') + '\n');
}
const label = webTransport ? 'Game WebTransport check' : 'Game WebSocket check';
say(failures === 0 ? `${label} passed` : `${label}: ${failures} failure(s)`);
process.exit(failures === 0 ? 0 : 1);
