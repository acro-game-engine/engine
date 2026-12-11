# Live operations: metrics, GM tools, crash reports, telemetry

ACRO_NEEDS item 35 and the basics of Roadmap 14B. What a running realm needs once players are in
it: numbers on a dashboard, game masters who can fix things while it runs (and a record of every
fix), crash reports from players' machines, and opt-in telemetry.

| Piece | Where |
|---|---|
| Prometheus metrics (`GET /metrics`) on zone servers, the world service and the login service | `MetricsRegistry` (Engine/LiveOps/Metrics.swift), `DedicatedServer.metrics`, `WorldService.metrics`, `AccountService.metrics` |
| Prometheus + Grafana + PostgreSQL, with the "Acro realm" dashboard | `Scripts/liveops/docker-compose.yml`, `Scripts/liveops/grafana/dashboards/acro-realm.json` |
| Account roles (player, moderator, gm, admin), sealed into connect tokens | `AcroRole`, `NetTokenIdentity.role` (EngineNet/Login), auth migration 3 |
| GM API keys | `AccountService.createAPIKey`, `AcroLoginServer gm key create`, `POST /v1/gm/keys`, `GET /v1/gm/whoami` |
| The GM tools (one implementation) | `GMTools` (the list), `GMService` (on a dedicated or zone server), `WorldService.routeGM` (the realm) |
| The remote MCP endpoint | `GMEndpoint` (`--gm-port`), `MCPHTTPTransport.start(inbox:port:access:)`, the TLS front (`NIOLiveOpsTLSFront`, EngineDB) |
| In-game GM chat commands | `GMService.chatCommand`, `NetSocialServer.commandInterceptor`, `GMTools.parseChat` |
| The audit log and the item history | `GMAuditStore`, `ItemHistoryStore`; PostgreSQL `acro_gm_audit` (append-only), `acro_item_history` (gameplay migration 4) |
| Crash reports | `CrashReporter` (EngineCore: the handler), `CrashReportUploader` (Engine/LiveOps), `Web/liveops.js`, `POST /v1/crash`, `acro_crash_reports` |
| Opt-in telemetry | `TelemetryConsent`, `TelemetryClient`, `TelemetryWorldWatcher`, `Web/liveops.js`, `POST /v1/telemetry`, `acro_telemetry_events` |
| The proof | `Scripts/liveops-proof.sh`, `Scripts/liveops/gm-client.py` |

## Running it

```sh
# The stack: PostgreSQL (127.0.0.1:55432), Prometheus (127.0.0.1:9091), Grafana (http://127.0.0.1:3001).
docker compose -f Scripts/liveops/docker-compose.yml up -d
export ACRO_DATABASE_URL=postgres://acro:acro@127.0.0.1:55432/acro ACRO_TOKEN_KEY=$(openssl rand -hex 32)

# The login service; a GM account and its key.
.build/debug/AcroLoginServer serve --host 0.0.0.0 --port 8443          # behind TLS for anything public (docs/Accounts.md "TLS")
.build/debug/AcroLoginServer role set gm@example.com gm
.build/debug/AcroLoginServer gm key create gm@example.com --name laptop --days 90     # prints {"key":"acro_gm_…"} once

# A realm with its GM endpoint: the world service (multi-zone) or one dedicated server.
GameRunner world run --world world.json --gm-port 9443 --gm-host 0.0.0.0 --gm-cert fullchain.pem --gm-key privkey.pem \
    --gm-login https://login.example.com
GameRunner MyGame --server --avatars --gm-port 9443 --gm-login https://login.example.com      # 127.0.0.1 only, without TLS

# A GM's MCP client (Claude Code; any MCP client that speaks Streamable HTTP):
claude mcp add --transport http acro-gm https://gm.example.com:9443/mcp --header "Authorization: Bearer acro_gm_…"
Scripts/liveops/gm-client.py --url https://gm.example.com:9443/mcp --key-file key.txt call gm.find '{"name": "Ilsa"}'

# Clients: crash reports and (opt-in) telemetry to the login service.
./MyGame --login https://login.example.com --telemetry on       # --report-url <url> when there is no --login
```

Everything is the realm's own: the PostgreSQL database the zone servers already share holds the
audit log and item history; the login service's (often the same database) holds roles, keys, crash
reports and telemetry.

## Metrics

`GET /metrics` answers the Prometheus text format (0.0.4). On a dedicated or zone server it is on the
health port (beside `/healthz` and `/profile`: keep that port on a private network); on the world
service, on its HTTP port; on the login service, on its API port, but only to requests from loopback
or private addresses, or with `Authorization: Bearer $ACRO_METRICS_TOKEN` when that is set.

Zone and dedicated servers (labels `server`, and `zone` on zone servers):

| Metric | Type | |
|---|---|---|
| `acro_players` | gauge | Characters playing here |
| `acro_clients{transport}` | gauge | Connections by transport (udp, websocket, webtransport) |
| `acro_client_connects_total`, `acro_client_disconnects_total{reason}` | counter | |
| `acro_tick_duration_seconds` | histogram | Each tick's wall time (1 ms … 1 s buckets; the budget at 20 Hz is 50 ms) |
| `acro_ticks_total`, `acro_tick_rate`, `acro_tick_overruns_total` | | |
| `acro_tick_phase_seconds_total{phase}` | counter | simulation, receive, capture, relevance, encode, send, other (`ServerProfiler`) |
| `acro_system_seconds_total{system}` | counter | Every world system's time (`rate()` = seconds per second) |
| `acro_network_bytes_per_second{direction}`, `acro_network_bytes_total{direction}` | gauge, counter | Bandwidth out / in over all clients |
| `acro_client_rtt_seconds{stat}` | gauge | Mean and max round-trip time |
| `acro_security_dropped_total` | counter | Packets the security layer dropped (bad tokens, forgeries, replays, rate limits) |
| `acro_log_problems_total{level,event}` | counter | Every warning and error the server logged, by event: the error rate |
| `acro_db_up{backend}`, `acro_db_commits_total`, `acro_db_failures_total`, `acro_db_commit_seconds` | | The gameplay store (`/healthz`'s `database`) |
| `acro_handoffs_total{direction}`, `acro_handoff_seconds{stat}`, `acro_zone_mirrors` | | Zone handoffs (out, in, aborted, refused, redirects), last and worst time |
| `acro_chat_lines_total{channel}`, `acro_social_refused_total` | counter | Chat volume, and lines and requests refused (mutes, spam, rate limits) |
| `acro_items_total{op}` | counter | Items granted, destroyed, looted, refused |
| `acro_gm_actions_total{action,result}`, `acro_gm_auth_total{result}` | counter | GM tool calls; the endpoint's authentications |
| `acro_entities`, `acro_replicated_entities`, `acro_cpu_percent`, `acro_memory_bytes`, `acro_server_info` | gauge | |

The world service (label `realm`): `acro_world_zone_up{zone}`, `acro_world_zone_players{zone}`,
`acro_world_zone_restarts_total{zone}`, `acro_world_zone_crashes_total{zone}`, `acro_world_players`,
`acro_world_hub_online{node}`, `acro_world_uptime_seconds`, `acro_gm_actions_total`, `acro_gm_auth_total`;
with instances (docs/Server.md "Instances"): `acro_world_instances{kind,state}`, `acro_world_instance_players{kind}`,
`acro_world_instance_hosts{type}` (shared, dedicated), `acro_world_queue_players{queue}`,
`acro_world_queue_wait_seconds{queue}` (the longest wait now), `acro_world_queue_pops_total{outcome}`,
`acro_world_instance_events_total{event}` (created, closed, failed, bossKill, lockoutRefusal, deserter, matchEnded).

The login service: `acro_auth_requests_total{route,status}` (logins, registrations, selects, refusals
by status), `acro_auth_request_seconds{route}` (histogram), `acro_auth_db_seconds` (histogram: every
database use, waiting for a connection included), `acro_auth_accounts`, `acro_auth_staff_accounts`,
`acro_auth_active_bans`, `acro_auth_active_sessions`, `acro_auth_crash_reports_total{platform,kind}`,
`acro_auth_telemetry_events_total{name}`.

**The dashboard** (`Scripts/liveops/grafana/dashboards/acro-realm.json`, provisioned by the compose
file, uid `acro-realm`): players (total, per zone, by transport), zone servers up, tick p50 / p95 / p99
per zone, tick rate and overruns, time per phase and the slowest systems, bandwidth, RTT, security
drops and disconnects, handoffs, chat lines per channel, items, store commits and their time, the
login service's database p95, request rate and latency, GM actions, CPU and memory; from PostgreSQL:
telemetry events per minute, the GM audit log and the newest crash reports as tables. Prometheus's
targets are in `Scripts/liveops/prometheus/prometheus.yml` (the proof's ports; list your servers).

## Roles

`acro_accounts.role` (auth migration 3): `player` (default), `moderator`, `gm`, `admin`. Each can do
what the ones below can. Set with `AcroLoginServer role set <email> <role>` (there is no API to change
roles: an admin with shell access does it). The account service seals the role into every connect
token's identity (`NetTokenIdentity.role`, an optional trailing byte after the name or the appearance, so older tokens read as
players), so a zone server knows a GM without asking anyone. The default wiring then:

- tells the social services: `world.social.isGameMaster` is true for gm and admin characters (and
  whatever a game's own closure says), so game masters skip the chat limits, may mute, and are understood
  by every faction. This replaces "GM is a flag the game sets" (a game can still add its own rule);
- lets moderators and up use the chat commands, and gates every GM tool by role.

| Role | GM tools |
|---|---|
| moderator | `gm.players`, `gm.find`, `gm.inspect`, `gm.kick`, `gm.mute`, `gm.unmute`, `gm.announce`, `gm.itemHistory`, `gm.audit`, `gm.crashes` |
| gm | all of the above, and `gm.teleport`, `gm.summon`, `gm.spawn`, `gm.despawn`, `gm.ban`, `gm.unban`, `gm.giveItem`, `gm.takeItem`, `gm.restoreItem`, `gm.setLevel`, `gm.setStat`, `gm.revive` |
| admin | everything; bans of other gm accounts |

A role change reaches the game with the player's next connect token (the next select or zone
handoff); API keys are checked against the current role every 30 s.

## The GM endpoint

A remote MCP server (Streamable HTTP, `POST /mcp`, protocol 2025-06-18 / 2025-03-26) on the world
service (one per realm: calls are routed to the right zone server) or on a single dedicated server.

- **Off unless configured**: `--gm-port <port>` turns it on (`GameRunner … --server`, exported servers'
  `run.sh`, `GameRunner world run`). `--gm-host` defaults to 127.0.0.1.
- **TLS for anything but loopback**: another `--gm-host` is refused without `--gm-cert` / `--gm-key`
  (PEM). TLS 1.2+ is terminated by a TLS front over swift-nio-ssl (in EngineDB, which every server
  executable links) that forwards the bytes to the MCP transport on loopback; at most 16 connections at
  once and 600 new ones a minute per address. A reverse proxy (Caddy, nginx) in front of a loopback
  endpoint works too.
- **Authentication on every request**: `Authorization: Bearer <key>`. A GM API key (`acro_gm_…`, 256
  random bits, only its SHA-256 stored, 90 days by default, revocable) is checked against the account
  service (`GET /v1/gm/whoami`, `--gm-login <url>` or `ACRO_LOGIN_URL`; cached 30 s, failures 10 s); the
  account must be a moderator or higher and not banned. `ACRO_GM_KEY` (at least 32 characters, from the
  environment only) is a console key that acts as admin, for a server without an account service. With
  neither the endpoint refuses to start. An MCP session belongs to the key that opened it.
- **Limits**: 120 tool calls a minute per principal; failed authentications are delayed 200 ms (and
  after 30 failures in a minute everyone waits); requests with a browser `Origin` are refused;
  `--gm-allowed-host <name>` restricts the `Host` header. Keys are never logged (`gm.action` lines
  carry the account, never the key).

### The tools

Every tool answers a message and structured content (`ok`, `message`, `data`, `target`, `before`,
`after`). Players are named by character name (case doesn't matter).

| Tool | Arguments | |
|---|---|---|
| `gm.players` | `limit?` | Everyone online: name, zone, position, account, role, transport, RTT |
| `gm.find` | `name` | Online or not, zone server, position, account, role |
| `gm.inspect` | `name` or `owner` | Inventory (items with locations and instance ids, money), quests (active with progress, completed counts), health, level and stats, mute, account; an offline character's stored record, inventory and quests by `owner` |
| `gm.teleport` | `name`, `x y z` or `to` | Moves a character to a position or next to another; a position in another zone hands it over as walking there would |
| `gm.summon` | `name`, `to` | Brings a character next to another (in chat: to you) |
| `gm.spawn` | `prefab`, `x y z` or `near`, `count?` (≤ 20) | A creature template (`world.mobs.templates`) or project prefab, as spawners name them; answers the entity ids |
| `gm.despawn` | `entity` | By id (not players) |
| `gm.kick` | `name`, `reason?` | Disconnects it |
| `gm.ban` / `gm.unban` | `name`, `reason`, `hours?` / `name` or `banID` | Through the account service (by the character's account; its sessions end; a GM can't ban staff of its rank), then kicked and refused by the zone server for the ban's length |
| `gm.mute` / `gm.unmute` | `name`, `minutes?` (10), `reason?` | Through the social hub, in every channel |
| `gm.giveItem` | `name`, `item`, `count?` | Into the bags, committed to the inventory store like any grant |
| `gm.takeItem` | `name`, `item`, `count?` | Removes an item (a duplicate, a wrong grant); it goes to the item history |
| `gm.itemHistory` / `gm.restoreItem` | `name` / `name`, `historyID` | Items the player destroyed or a GM took; a restore gives the same item, count and properties back (a new instance id), once |
| `gm.setLevel` / `gm.setStat` | `name`, `level` / `stat`, `value?` | The base `level` (or any base stat); saved with the character |
| `gm.revive` | `name` | Full health where it stands |
| `gm.announce` | `text` | A system line to everyone online on every zone server (through the hub: `SocialOp.announce`) |
| `gm.audit` | `actor? target? action? sinceMinutes? limit?` | The audit log, newest first |
| `gm.crashes` | `limit? app?` | The newest client crash reports |

**Routing** (the world service): a player inside an instance (ACRO_NEEDS 17) is answered by the
world service from the instance director: `gm.find` reports the instance (id, map, kind, host,
who is in it) and tools that change the player (`gm.teleport`, `gm.summon`, `gm.kick`…) or move
someone next to them are refused until they are back outside. Otherwise `gm.find` goes to every zone that is up; player tools run on the zone
hosting the player (else, for reads of stored state, on the first zone); `gm.teleport` and
`gm.summon` with `to` find that character first and move `name` to its position, so a character on
another zone server is handed over as if it had walked there; `gm.spawn` on the zone owning
the position (or the `near` player's); `gm.despawn` tries each zone; bans, crash reports and the audit
log are handled by the world service with the account service and the database; announcements go
through one zone's node to the hub. Calls to zone servers are `GET /v1/gm/call?call=<base64url
JSON>&time=&sig=` on their health port, signed with the token key (HMAC-SHA256, 60 s window), and run
with the caller's identity and role there. Calls to the account service (bans, crash lists) are signed
the same way (`X-Acro-Signature`), naming the acting account, whose role the account service checks.

### Chat commands

Moderators and up type commands in any chat channel; the line isn't sent, the command runs the same
tool (audited with `via: chat`) and the answer comes back as the chat request's reply. Players' lines
starting with "." are ordinary chat.

`.tele x y z` / `.tele x z` / `.tele Name` (yourself) / `.tele Name x y z`, `.summon Name`, `.find Name`,
`.inspect Name`, `.players`, `.spawn <prefab> [count]` (next to you), `.despawn <entity id>`,
`.kick Name [reason]`, `.ban Name [hours] reason`, `.unban Name | <ban id>`, `.mute Name [minutes] [reason]`,
`.unmute Name`, `.additem [Name] item [count]`, `.takeitem Name item [count]`, `.itemhistory [Name]`, `.restore Name <history id>`,
`.level [Name] n`, `.stat [Name] stat value`, `.revive [Name]`, `.announce text`. A chat command acts on
the zone server the GM is on (players elsewhere: use the endpoint).

### Audit log

Every GM action that changes something (and every refusal for lack of a role) is a row: when, who
(account id, name, role, which key or "chat"), how (mcp, chat), the tool, the target, the zone server
(or "world"), the arguments, what it was before and after (JSON), the result and the message. Reads
(`gm.find`, `gm.inspect`, …) are counted in metrics, not logged.

- PostgreSQL (`--database`): `acro_gm_audit` (gameplay migration 4). A trigger refuses UPDATE, DELETE
  and TRUNCATE, so the log can't be rewritten through the game's connection; a database superuser can
  still drop the trigger, so ship backups (or the table) off the machine for a stronger guarantee.
- Without a database: `<save slot>.gm-audit.jsonl` beside the save slot (appended, mode 0600), else memory.

**Item history**: when a player destroys an item (`world.destroyItem`, `ItemState.onDestroyed`) or a
GM takes one (`gm.takeItem`, reason `gm.take`), the server keeps the item, its count, durability, properties and old instance id in `acro_item_history`
(or `<slot>.item-history.jsonl`). `gm.restoreItem` marks the row restored (once; a second restore is
refused) and grants it back; if the bags are full the mark is undone.

## Crash reports

- **Native clients** (exported players, GameRunner clients): the engine's `CrashReporter` (EngineCore)
  catches SIGSEGV, SIGABRT, SIGILL, SIGBUS, SIGFPE, SIGTRAP (Swift's traps: `fatalError`, failed
  preconditions, out-of-range indexes, force-unwrapped nils) and `engineFatal` on macOS, Linux and
  Windows, and writes a text report (reason, date, OS, backtrace, engine and GPU info, the last 200 log
  lines). `CrashReportUploader.prepare` puts reports in `<user data>/<app>/crashes`, installs the
  handler for headless clients too, tags them with the app, version, platform and a random session id,
  and uploads what an earlier run left: `POST /v1/crash` to `--report-url`, else `--login`, else
  `ACRO_REPORT_URL`. A report is deleted once the service took it; older than 14 days, unsent.
  `--crash-test <seconds>` (or `ACRO_CRASH_TEST`) crashes on purpose.
- **Web builds**: `Web/liveops.js` reports `window` errors and unhandled promise rejections (a wasm
  trap shows up as one) to `?report=` (else `?login=`): at most 3 per page, each message once, sent as
  `text/plain` so no CORS preflight is needed. `?crashtest=<seconds>` throws on purpose.
- **The service** (`POST /v1/crash`, no authentication): 20 reports an hour per address; app, version,
  platform and OS capped at 16-128 characters, the message at 1 KB, the backtrace at 32 KB, the body at
  64 KB; no account, address or player data is stored. Listed by `gm.crashes`, `GET /v1/gm/crashes`
  (staff), `AcroLoginServer crash list`, and the dashboard's table.

The upload happens at the next start, not in the signal handler (sending over the network from a
crashed process isn't safe); a player who never starts the game again never sends the report.

## Telemetry

Opt-in client telemetry (Roadmap 14B's first part):

- **Off by default.** A player opts in once (`--telemetry on`, the web page's `?telemetry=on`, or the
  game's settings screen: `TelemetryConsent.set(true, app:)` / `acro.liveops.setTelemetry(true)`); the
  choice is stored in the user data folder (`telemetry.json`, mode 0600; `localStorage` in browsers).
  `--telemetry off` turns it off and forgets the install id. `ACRO_TELEMETRY=0` forces it off for a run
  whatever was chosen (`1` forces it on: tests and bots).
- **What is sent**: `session.start`, `session.end` (its length), `zone.change` (the zone id),
  `death` (the zone or scene), `quest.complete` (the quest id), `fps` every 10 s (the bucket's lower
  edge: 0, 15, 30, 45, 60, 90, 120, and the rounded average), and a game's own events
  (`TelemetryClient.shared?.record(name, value:, data:)`: at most 6 short entries, never text a player
  typed). Each batch carries a random install id, a per-run session id, the app, version and platform.
  No account, character, name, email, address or chat is sent, and the service stores no address.
- **Transport**: batches every 30 s (or 100 events) to `POST /v1/telemetry` on the report URL (the
  login service); 200 events per batch, 240 batches an hour per address; names capped at 48
  characters, data at 6 entries of 64.
- **Retention**: `AcroLoginServer serve --telemetry-retention <days>` (default 90) deletes older events
  daily; `AcroLoginServer telemetry purge --days <n>` by hand. A player's request to delete their data:
  delete the rows of their install id (shown in their `telemetry.json`).
- **Where it shows**: `acro_telemetry_events` (the dashboard's "Telemetry events per minute"), and
  `acro_auth_telemetry_events_total{name}` in the login service's metrics.

The stock clients wire it: exported players and GameRunner clients start a `TelemetryClient` when the
player opted in (`TelemetryClient.shared`), `NetPlayerGame` and cooked scenes record frame rates,
`NetPlayerGame` deaths and quest completions (`TelemetryWorldWatcher`); `AcroBots --telemetry <url>`
makes every bot send what a client would (session, zone changes, deaths, quest completions, frame rates).

## Checked

Tests (run with PostgreSQL in Docker, `ACRO_TEST_DATABASE_URL`):

- `LiveOpsTests` (EngineTests): roles in connect tokens and old tokens; the Prometheus text format; chat
  command parsing; on a dedicated server with token clients of each role: find, inspect, teleport,
  summon, give (and a refused give), revive, spawn and despawn (and a refused despawn of a player), a
  moderator refused a GM tool, kick, every change audited with before / after and reads not, `/metrics`;
  a destroyed item restored once, only by a GM, only to its owner; staff chat commands (a player's
  ".tele" is ordinary chat, a GM's moves it, audited as chat, the social services see the role);
  announcements and mutes through the hub; the world service's signed calls (a forged or stale
  signature refused, the caller's role still applies); the endpoint refusing insecure configurations;
  crash report parsing.
- `MCPRemoteAccessTests` (EngineMCPTests): no key, an unknown key and a browser refused; a session
  bound to its principal (another key can't use it).
- `LiveOpsAuthTests` (AcroAuthTests): the role sealed into select's token; API keys only for staff,
  whoami, revocation, never logged; bans by character name through a signed server call (another
  key's signature refused, a moderator refused, a GM can't ban a GM), unban; crash report caps and the
  per-address limit; telemetry caps and batch size, no address columns; the HTTP routes and `/metrics`.
- `PostgresLiveOpsTests` (EngineDBTests): the audit log filtered, UPDATE and DELETE refused by the
  trigger; the item history restored once.

The proof (`Scripts/liveops-proof.sh`, below) is the item's "done when".

### The proof (2026-12-02)

`Scripts/liveops-proof.sh` on one Mac (M5 MacBook Air, debug build, other agents' builds running):
PostgreSQL, Prometheus and Grafana in Docker; the login service with a realm whose world service is
local; the world service with two zone servers of the load-test world and its GM endpoint on
https://127.0.0.1:9443/mcp (a throwaway certificate, keys checked by the login service); 50 bots
logging in through the login service (registration, character, select, a token for the zone owning
the character) and sending telemetry; a GM account (role gm) with an API key. Results
(docs/reports/liveops-2026-12-02/):

- **GM session** (`gm-client.py proof`, over TLS): no key and a wrong key → 401; 22 tools listed;
  `gm.players` 50 online; find, inspect, teleport, summon, give (sword, pelts), spawn two wolves and
  despawn one, set level, revive, announce, mute, take the sword back, list the item history, restore
  it (a second restore refused), kick (the bot logged in again), ban (the account service banned the
  account for an hour; the zone server kicked it; its re-logins were refused for the rest of the run),
  the crash list, the audit log: all ok.
- **Audit log**: 17 rows in `acro_gm_audit` with who, role, how, the tool, target, zone server
  (`west`, `east`, `world` for the ban), result, message, before / after; `UPDATE acro_gm_audit …`
  answered `ERROR: acro_gm_audit is append-only`.
- **Crash**: `GameRunner … --crash-test 0` died of SIGSEGV (status 139); the next start uploaded the
  engine's report (app, version, platform, a backtrace from the signal handler); it shows in
  `gm.crashes`, `AcroLoginServer crash list` and the dashboard's table, and
  `acro_auth_crash_reports_total{kind="test",platform="macos"} 1`.
- **Grafana** (`grafana-top.png`, `grafana-liveops.png`): players per zone (≈40 west / 10 east),
  clients by transport, tick p50 / p95 / p99 per zone, tick rate and overruns, phases, slowest systems,
  bandwidth (3.2 Mbit/s out), login API requests by route and status, GM actions, telemetry events per
  minute (session.start, zone.change, fps, quest.complete), the GM audit log and the crash report.
- **Load** (the bots' report): 50 of 50 playing, 365 kills, 12 quests turned in, 53 zone switches;
  the zone servers' tick was slow in this debug build on a busy machine (mean 62-95 ms, p95 144-195 ms:
  the 300-bot numbers in docs/Server.md are a release build); the bots' 174 "reconnect" errors are the
  banned bot's refused logins.

## Not done yet

- GM tools act on online characters on the zone servers that host them; offline characters can be
  inspected (stored state) but not changed (no offline give, teleport or level change: mail an item),
  and a chat command reaches only players on the GM's own zone server.
- A ban kicks the player and the zone server refuses the account for the ban's length, but only that
  zone server (others learn it at the next connect token: the login service refuses to select).
- Restored items keep item, count and properties, not durability or soulbinding (`ItemGrant` has none).
- `gm.spawn` spawns templates and prefabs the server's world knows; spawned creatures aren't saved
  and don't respawn.
- The TLS front counts connections per address, not requests; there is no IP allowlist option (use a
  firewall); the endpoint has no mTLS.
- Metrics: no exemplars, no per-client histograms (RTT is a mean and max), `acro_network_bytes_total`
  is integrated from per-second rates at scrape time (approximate); a single dedicated server has no
  `zone` label; the login service's `/metrics` shares the API port (keep it private, or set
  `ACRO_METRICS_TOKEN`). No alerting rules ship with the dashboard.
- Crash reports: Windows clients write reports (the engine's handler) but the Windows build of the
  uploader isn't checked on a Windows machine; no symbolication service (backtraces are as the runtime
  prints them); a web report's stack is the browser's; no de-duplication by signature on the service.
- Telemetry: no heatmaps or paths in the Scene view yet, no `telemetry.*` MCP tools, no auto-balance
  (the rest of 14B); web telemetry sends session and frame-rate events only (no deaths or quests from
  the page); GameRunner's windowed `--connect` client doesn't record frame rates.
- Roles change only from the admin command line; there is no web admin page (the Grafana tables and
  `gm.audit` / `gm.crashes` are the views).
