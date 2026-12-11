// Live operations for web builds (ACRO_NEEDS 35, docs/LiveOps.md): crash reports and opt-in
// telemetry, sent to the account service (?report=<url>, else ?login=<url>).
//
// - Crash reports: window "error" and "unhandledrejection" (a wasm trap, a JavaScript exception)
//   go to POST /v1/crash, at most 3 per page and each message once. ?crashtest=<seconds> throws on
//   purpose (the end-to-end check).
// - Telemetry: off unless the player opted in (localStorage "acro.telemetry" = "on"; ?telemetry=on
//   or off sets it; a game's settings screen calls acro.liveops.setTelemetry(true)). Events:
//   session.start, fps buckets every 10 s, session.end; batched every 30 s to POST /v1/telemetry
//   with a random install id (forgotten when telemetry is turned off) and a per-page session id.
//   No account, character, address or typed text is sent.
//
// Requests use a text/plain body so the browser sends them without a CORS preflight.

const LIMITS = { crashes: 3, batch: 200 };
const FPS_BUCKETS = [0, 15, 30, 45, 60, 90, 120];

function randomID() {
  const bytes = new Uint8Array(16);
  crypto.getRandomValues(bytes);
  return Array.from(bytes, (b) => b.toString(16).padStart(2, "0")).join("");
}

function storage(key, value) {
  try {
    if (value === undefined) return localStorage.getItem(key);
    if (value === null) localStorage.removeItem(key); else localStorage.setItem(key, value);
  } catch { /* private mode: no consent is stored, so telemetry stays off */ }
  return null;
}

export function startLiveOps({ query, app = document.title || "web", version = "" } = {}) {
  query = query ?? new URLSearchParams(location.search);
  const base = (query.get("report") ?? query.get("login") ?? "").replace(/\/$/, "");
  const sessionID = randomID();
  const started = performance.now();
  const state = { reportURL: base, crashesSent: 0, telemetry: false, eventsSent: 0, lastError: null };
  const seen = new Set();

  function post(path, body, keepalive = false) {
    if (!base) return Promise.resolve(false);
    return fetch(base + path, { method: "POST", body: JSON.stringify(body), headers: { "Content-Type": "text/plain" }, keepalive })
      .then((r) => r.ok).catch(() => false);
  }

  function reportCrash(kind, message, stack) {
    const text = String(message ?? "error").slice(0, 1024);
    if (state.crashesSent >= LIMITS.crashes || seen.has(text)) return;
    seen.add(text);
    state.crashesSent += 1;
    state.lastError = text;
    post("/v1/crash", {
      app, version, platform: "web", os: navigator.userAgent.slice(0, 128), kind, message: text,
      backtrace: String(stack ?? "").slice(0, 32 * 1024), time: Date.now() / 1000, sessionID,
    });
  }

  addEventListener("error", (e) => reportCrash("js", e.message || "error", e.error?.stack ?? `${e.filename}:${e.lineno}:${e.colno}`));
  addEventListener("unhandledrejection", (e) => reportCrash("js", `unhandled rejection: ${e.reason?.message ?? e.reason}`, e.reason?.stack));
  const crashTest = Number(query.get("crashtest") ?? NaN);
  if (Number.isFinite(crashTest)) setTimeout(() => { throw new Error("acro crash test (?crashtest)"); }, crashTest * 1000);

  // Telemetry: consent first.
  let queue = [];
  let installID = storage("acro.telemetry.install");
  let telemetryStarted = false;

  function setTelemetry(on) {
    storage("acro.telemetry", on ? "on" : "off");
    if (!on) storage("acro.telemetry.install", null);
    state.telemetry = on && !!base;
    if (state.telemetry) startTelemetry();
  }

  function record(name, value, data) {
    if (!state.telemetry) return;
    queue.push({ name: String(name).slice(0, 48), t: (performance.now() - started) / 1000, value, data });
    if (queue.length >= 100) flush();
  }

  function flush(keepalive = false) {
    if (!state.telemetry || queue.length === 0) return;
    if (!installID) { installID = randomID(); storage("acro.telemetry.install", installID); }
    const events = queue.splice(0, LIMITS.batch);
    state.eventsSent += events.length;
    post("/v1/telemetry", { installID, sessionID, app, version, platform: "web", events }, keepalive);
  }

  // The FPS sampler, the 30 s flush and the pagehide flush: started once, when telemetry is
  // first on (at load, or later from setTelemetry(true)); they do nothing while it is off.
  function startTelemetry() {
    if (telemetryStarted) return;
    telemetryStarted = true;
    record("session.start");
    let frames = 0, since = performance.now();
    const tick = (now) => {
      frames += 1;
      if (now - since >= 10000) {
        const fps = frames / ((now - since) / 1000);
        record("fps", FPS_BUCKETS.filter((b) => fps >= b).pop() ?? 0, { avg: String(Math.round(fps)) });
        frames = 0;
        since = now;
      }
      requestAnimationFrame(tick);
    };
    requestAnimationFrame(tick);
    setInterval(() => flush(), 30000);
    addEventListener("pagehide", () => { record("session.end", (performance.now() - started) / 1000); flush(true); });
  }

  const choice = query.get("telemetry");
  if (choice === "on" || choice === "off") setTelemetry(choice === "on");
  else if (storage("acro.telemetry") === "on" && base) setTelemetry(true);

  const api = { state, reportCrash, record, flush, setTelemetry };
  globalThis.acro = Object.assign(globalThis.acro ?? {}, { liveops: api });
  return api;
}
