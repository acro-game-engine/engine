// End-to-end transport check (ACRO_NEEDS item 4): a native NetZone server taking UDP and
// WebSocket clients, a native UDP client (IPv6 loopback) and the WebNetClient wasm in
// Playwright's Chromium must see each other walk. Runs twice: ws:// over IPv6 loopback, then
// wss:// with a throwaway self-signed certificate (needs the openssl command and an OpenSSL
// libssl the server can load; skipped otherwise).
//
//   node Spikes/WebNetClient/check.mjs <PackageToJS output dir> <NetZone binary> [log file]
//
// Environment: ACRO_WEBTOOLS (default ~/.acro-webtools) has playwright; WASI_SHIM_DIR is the
// dist/ folder of @bjorn3/browser_wasi_shim (default: resolved from ACRO_WEBTOOLS).
import { createRequire } from 'node:module';
import { spawn, execFileSync } from 'node:child_process';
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
const netZone = path.resolve(process.argv[3] ?? '.build/debug/NetZone');
const logFile = process.argv[4];
const shimDir = process.env.WASI_SHIM_DIR ?? path.dirname(require.resolve('@bjorn3/browser_wasi_shim'));

const lines = [];
let failures = 0;
function say(line) { console.log(line); lines.push(line); }
function check(ok, what) { say(`${ok ? 'PASS' : 'FAIL'} ${what}`); if (!ok) failures++; }
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));

const types = { '.html': 'text/html', '.js': 'text/javascript', '.mjs': 'text/javascript', '.wasm': 'application/wasm', '.json': 'application/json' };
const page = http.createServer((req, res) => {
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
}).listen(0, '127.0.0.1');
await new Promise((r) => page.once('listening', r));
const pagePort = page.address().port;

/** Starts a process and collects its output lines; `waitFor(regex)` resolves with the first match. */
function start(name, args) {
  const child = spawn(netZone, args, { stdio: ['ignore', 'pipe', 'pipe'] });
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
    waitFor: (regex, ms = 20000) => new Promise((resolve) => {
      const hit = output.map((l) => l.match(regex)).find(Boolean);
      if (hit) return resolve(hit);
      waiters.push({ regex, resolve });
      setTimeout(() => resolve(null), ms);
    }),
  };
}

async function round({ secure, cert, key }) {
  const scheme = secure ? 'wss' : 'ws';
  say(`--- ${scheme}:// round`);
  // ws:// in insecure development mode; wss:// with connect tokens (the browser build has no packet
  // encryption, so a secure server takes it over TLS only).
  const server = start('server', ['server', '--udp', '0', '--ws', '0', '--duration', '60', ...(secure ? ['--cert', cert, '--key', key] : ['--insecure-dev'])]);
  const ready = await server.waitFor(/UDP \[.*\]:(\d+), WebSocket wss?:\/\/\[.*\]:(\d+)\//, 10000);
  // The server made a random key and printed it; mint the browser's token with it (as a login would).
  const tokenKey = server.output.join('\n').match(/--token-key ([0-9a-f]{64})/)?.[1];
  check(!!tokenKey === secure, secure ? 'server requires connect tokens and printed its key' : 'server is in insecure development mode');
  check(!!ready, `server started (${ready?.[0] ?? server.output.join(' | ')})`);
  if (!ready) { server.child.kill(); return; }
  const [udpPort, wsPort] = [ready[1], ready[2]];

  // The browser: ws:// over IPv6 loopback, wss:// by name (the certificate is for localhost).
  const serverURL = secure ? `wss://localhost:${wsPort}/` : `ws://[::1]:${wsPort}/`;
  const token = secure ? execFileSync(netZone, ['token', '--token-key', tokenKey, '--server', serverURL]).toString().trim() : null;
  const browser = await chromium.launch({ channel: 'chromium', args: secure ? ['--ignore-certificate-errors'] : [] });
  const context = await browser.newContext({ ignoreHTTPSErrors: true });
  const tab = await context.newPage();
  tab.on('console', (msg) => lines.push(`[browser] ${msg.text()}`));
  tab.on('pageerror', (error) => say(`[browser] page error: ${error}`));
  await tab.goto(`http://127.0.0.1:${pagePort}/?server=${encodeURIComponent(serverURL)}&label=web${token ? `&token=${token}` : ''}`);

  // The native client: UDP over IPv6 loopback.
  const native = start('macOS', ['client', `udp://[::1]:${udpPort}`, '--label', os.platform() === 'darwin' ? 'macOS' : os.platform(), '--expect', '1', '--duration', '30', ...(secure ? ['--token-key', tokenKey] : ['--insecure-dev'])]);

  let report = null;
  const deadline = Date.now() + 30000;
  while (Date.now() < deadline) {
    const text = await tab.evaluate(() => globalThis.acroNet ?? null);
    report = text ? JSON.parse(text) : null;
    if (report?.others?.some((o) => o.travelled >= 2)) break;
    await sleep(250);
  }
  const nativeLabel = os.platform() === 'darwin' ? 'macOS' : os.platform();
  const seen = report?.others?.find((o) => o.name.startsWith(`${nativeLabel} #`));
  check(!!seen && seen.travelled >= 2, `browser (${scheme}://, ${serverURL}) saw ${nativeLabel} walk ${seen?.travelled ?? 0} m: ${JSON.stringify(report)}`);
  const pass = await native.waitFor(/^PASS .*saw (.*) walk/, 30000);
  check(!!pass && /web #/.test(pass[1]), `${nativeLabel} UDP client over [::1] saw the browser walk (${pass?.[0] ?? native.output.slice(-2).join(' | ')})`);
  const nativeExit = await native.exited;
  check(nativeExit === 0, `native client exited ${nativeExit}`);
  await browser.close();
  server.child.kill();
  await server.exited;
  const joined = server.output.filter((l) => / is (web|macOS|linux|win32)/.test(l));
  check(joined.length >= 2, `server had both in one zone: ${joined.join('; ')}`);
}

try {
  await round({ secure: false });
  // wss:// with a self-signed certificate for localhost.
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), 'acro-wss-'));
  const cert = path.join(dir, 'cert.pem'), key = path.join(dir, 'key.pem');
  let haveCert = false;
  try {
    execFileSync('openssl', ['req', '-x509', '-newkey', 'ec', '-pkeyopt', 'ec_paramgen_curve:prime256v1', '-nodes', '-keyout', key, '-out', cert,
      '-days', '2', '-subj', '/CN=localhost', '-addext', 'subjectAltName=DNS:localhost,IP:127.0.0.1,IP:::1'], { stdio: 'ignore' });
    haveCert = true;
  } catch { say('SKIP wss:// round (no openssl command)'); }
  if (haveCert) await round({ secure: true, cert, key });
  fs.rmSync(dir, { recursive: true, force: true });
} finally {
  page.close();
  if (logFile) fs.writeFileSync(logFile, lines.join('\n') + '\n');
}
say(failures === 0 ? 'WebNetClient check passed' : `WebNetClient check: ${failures} failure(s)`);
process.exit(failures === 0 ? 0 : 1);
