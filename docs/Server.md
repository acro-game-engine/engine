# Dedicated servers

> Since the repository split, `Editor` runs from [acro-game-engine/editor](https://github.com/acro-game-engine/editor), and `Demo`, `SampleGame`, `Projects/SampleGame` and the web player `WebPlayer` are in [acro-game-engine/samples](https://github.com/acro-game-engine/samples); both depend on this engine (by path, `../engine`). Commands below that use them run there.

A dedicated server runs a game's world with no window, GPU or audio, on a Linux machine (a
$20 VPS, a container) or a Mac, and serves it to clients over UDP and WebSocket (browsers) with
the engine's networking (docs/Networking.md): native and web clients join the same world. ACRO_NEEDS item 1, Roadmap 8B (the dedicated server, MMO instances
and matchmaking, and the rendezvous server for session-game lobbies, NAT punch-through and relays).

What there is:

| Piece | Where |
|---|---|
| Null graphics backend: a `RenderDevice` and window that need no GPU or display | `GraphicsBackend.null`, `NullRenderDevice`, `HeadlessWindow` (Sources/EngineBackends) |
| Headless engine builds: no Vulkan, GLFW or X11 linked | `ENGINE_HEADLESS=1 swift build` (Package.swift) |
| The server loop: fixed tick, typed messages, avatars, health endpoint, JSON logs, graceful shutdown, saves | `DedicatedServer`, `DedicatedServerOptions` (Sources/Engine/Server) |
| The exported server's `main` | `GameServer.main` |
| Server export (Linux x86_64 / arm64 in Docker, or macOS) with a Dockerfile | `Editor --build-server`, MCP `game.buildServer`, `GameServerExport` |
| Running a module as a server without exporting | `GameRunner <module> [scene] --server` |
| Test clients | `GameRunner <module> [scene] --connect host:port \| ws://host:7778 \| https://host:7779 --headless --bot` |
| Bot clients by the hundred and load tests with a report | `AcroBots load \| swarm \| run`, `Scripts/load-test.sh` (see "Load testing") |
| Prometheus metrics, GM tools over MCP with an audit log, crash reports, telemetry | `GET /metrics`, `--gm-port`, docs/LiveOps.md |
| Lobbies, NAT punch-through and the relay for session games | `GameRunner rendezvous` (`RendezvousHost`, `RendezvousServer`; see "Rendezvous and relay server") |
| Game clients: exported players and web builds | `--connect`, the web page's `?server=wss://host:7778` or `?server=https://host:7779` (WebTransport), or the project's `runtime.network.serverURL` (`NetPlayerGame`) |

## Running one

From source, on this machine:

```sh
swift run GameRunner SampleGame --server --avatars              # UDP 7777, WebSocket 7778, http://0.0.0.0:8080/healthz
swift run GameRunner SampleGame --connect 127.0.0.1:7777          # a client with a window
swift run GameRunner SampleGame --connect 127.0.0.1:7777 --headless --bot --duration 30
swift run GameRunner SampleGame --connect ws://127.0.0.1:7778 --headless --bot --duration 30   # over WebSocket
# WebTransport for browsers (needs ngtcp2: brew install libngtcp2) with a local self-signed certificate:
openssl req -x509 -newkey ec -pkeyopt ec_paramgen_curve:prime256v1 -nodes -keyout key.pem -out cert.pem -days 10 \
    -subj /CN=localhost -addext subjectAltName=DNS:localhost,IP:127.0.0.1
swift run GameRunner SampleGame --server --avatars --cert cert.pem --key key.pem --wt-port 7779   # logs wtCertHash=<hex>
# a web build: ?server=https://127.0.0.1:7779/%23sha256=<hex>,wss://localhost:7778/   (URL-encoded #)
```

Exported (see "Building the server" below), in its folder:

```sh
./run.sh [--port 7777] [--ws-port 7778 | --no-ws] [--wt-port 7779] [--cert chain.pem --key key.pem] [--tick-rate 20] [--max-clients 16] [--health-port 8080 | --no-health]
         [--log json|text] [--avatars] [--save-slot world] [--autosave 300] [--bandwidth 6000] [--relevance 100]
./SampleGameServer --check-health          # exit 0 when the local /healthz answers 200
```

Flags (`DedicatedServerOptions`, the same for GameRunner `--server` and an exported server):

| Flag | Default | |
|---|---|---|
| `--host`, `--port` | `::` (dual-stack IPv6 + IPv4), 7777 | The UDP address clients connect to |
| `--ws-port` / `--no-ws` | 7778 | The WebSocket port (TCP, on `--host`) for browsers and `ws://` / `wss://` clients; UDP and WebSocket clients join the same world (`MultiTransport`). 0 picks a free port |
| `--cert`, `--key` | none | A PEM certificate chain and its private key: the WebSocket port is then wss:// (TLS through the system's OpenSSL, loaded at run time). A web build served over https can only open wss:// |
| `--wt-port` | off | The WebTransport port (UDP, on `--host`; 7779 by convention): browsers get unreliable HTTP/3 datagrams instead of WebSocket's TCP (no head-of-line blocking). Needs `--cert` / `--key` and ngtcp2 with its OpenSSL 3.5+ or GnuTLS helper at run time (docs/Networking.md "WebTransport"); 0 picks a free port. The certificate's SHA-256 is logged (`wtCertHash`) and in `/healthz`, for browsers' `serverCertificateHashes` with a self-signed certificate (ECDSA, valid at most 14 days) |
| `--ws-ping` | 15 s | Seconds between WebSocket keep-alive pings; a connection silent for three intervals is closed. 0: no pings |
| `--tick-rate` | 20 | Simulation ticks per second (1-240). Each tick runs `world.update` with the tick's dt (the module's systems, physics in its fixed steps), the network, the health endpoint |
| `--snapshot-rate` | the tick rate | Snapshots per second to each client |
| `--max-clients` | 16 | Clients beyond it are denied (`serverFull`) |
| `--health-port` / `--no-health`, `--health-host` | 8080, 0.0.0.0 | The HTTP health endpoint |
| `--log` | json (exported), text (GameRunner) | One line per event |
| `--avatars` | off | A character for every client (see below) |
| `--no-gameplay` | gameplay on | Don't make the networked gameplay services (see "Gameplay services" below) |
| `--replicate` | auto | `auto`: the marked `Replicated` entities, or every entity with a Transform when none is marked; `all`; `marked` |
| `--save-slot`, `--autosave` | none, 300 s | Restore `Saveable` entities from the slot at start, save every interval and on shutdown. Every gameplay change (inventories, quest records) is committed to the stores at once. Without `--database`, the gameplay stores (inventories, quests, characters) are save game slots beside it (`<slot>.inventories`, `.quests`, `.characters`, `.social`) |
| `--database` | `ACRO_DATABASE_URL` | `postgres://user:password@host:5432/db[?sslmode=require]`: inventories, quests and characters persist in PostgreSQL (see "Database") |
| `--character-save` | 60 s | Seconds between periodic character saves (0: only on logout, handoff and shutdown) |
| `--bandwidth` | none | `NetServer.bandwidthLimit` (snapshot bytes per second per client); the priority accumulator decides what fits. About 6000 keeps a busy hub under 64 kbit/s per client with `--relevance` |
| `--relevance` | off | Interest management (`NetServer.relevance`, docs/Networking.md "Interest management"): each client gets the replicated entities within this many meters of its player (`messages.players`, set for `--avatars`), at 20 / 10 / 5 Hz by distance, plus `Replicated.alwaysRelevant` ones and those whose `relevanceRadius` reaches it. Off: everything to everyone. Owner-only components (`Attributes`, `Inventory`) go only to their owner either way |
| `--relevance-cell` | 32 | The relevance grid's cell size (meters; implies `--relevance` 100 when given alone) |
| `--stats-interval` | 60 s | How often `server.stats` is logged |
| `--gm-port`, `--gm-host`, `--gm-cert` / `--gm-key`, `--gm-login`, `--gm-allowed-host` | off, 127.0.0.1 | The GM tools' remote MCP endpoint (docs/LiveOps.md "The GM endpoint"): off unless a port is given; any address but loopback needs TLS; keys checked by the account service at `--gm-login` (or the `ACRO_GM_KEY` console key) |
| `--duration` | none | Stop after that many seconds (scripts, tests) |

Environment: `ENGINE_PACK` (the pack), `ENGINE_USER_DATA_DIR` (where saves go; `/data` in the
Docker image), `ENGINE_LOG` (the engine's own log filter; its messages arrive as `engine.log`
events).

### The tick

The loop ticks against the monotonic clock and sleeps between ticks (`usleep`), so an idle
server costs almost nothing (measured below). Simulation time is ticks / tick rate. When a tick
falls more than five ticks behind (the machine stalled), the loop skips ahead instead of
bursting, logs `server.overrun` and counts it in `/healthz`. Rendering is not involved: the
server never makes an `Engine`. A game whose `Game` needs an `Engine` (GPU resources in
`setup`) can still run headless on the null backend (`--backend null`), but the server path
runs scenes and module systems directly.

### Health endpoint

`GET /healthz` (also `/health` and `/`) answers JSON (`DedicatedServerHealth`):

```json
{"bytesInPerSecond":1452,"bytesOutPerSecond":4792,"clients":2,"clientsByTransport":{"udp":1,"websocket":1},
 "cpuPercent":2.18,"entities":11,"maxClients":16,"measuredTickRate":20.04,"memoryMB":16.6,"name":"SampleGame",
 "overruns":0,"port":7790,"replicatedEntities":8,"status":"ok","tickMsMax":1.093,"tickMsMean":0.946,"tickRate":20,
 "ticks":204,"uptimeSeconds":10.153,"version":"0.45.4","webSocketConnections":1,"webSocketPort":7791,
 "webSocketSecure":false}
```

`clientsByTransport` counts connected clients per transport (`udp`, `websocket`: ws:// and wss://,
`webtransport`); with `--wt-port`, `webTransportPort`, `webTransportConnections` (open QUIC connections)
and `webTransportCertificateHash` (hex SHA-256 of the certificate) are there too;
`webSocketConnections` counts the WebSocket port's open connections, including ones still
handshaking or closing. The `server.stats` log line has `udpClients`, `wsClients` and `wtClients`, and
`client.connected` says which `transport` the client came over.

HTTP 200 while running, 503 with `"status":"stopping"` during a shutdown (so a load balancer
drains). `cpuPercent` is the process's user + system CPU over the last stats window, in percent of
one core; `memoryMB` is the current resident size on Linux (/proc/self/statm) and the peak on
macOS. It is served from the tick (non-blocking accept and reads, at most 32 waiting connections,
4 KB requests, 2 s to send one), so it needs no thread; a check is answered within one tick.

### Profiling

`DedicatedServer.profiler` (`ServerProfiler`, EngineNet) keeps the last 200 ticks (10 s at 20 Hz)
of the tick's time, its phases and every system's, as mean / p95 / max milliseconds per tick:

- **Phases:** `simulation` (`world.update`: every system, physics in its fixed steps), then the
  network's `receive` (packets, timeouts), `capture` (the replicated state, once for everyone),
  `relevance` (each client's view), `encode` (each client's delta, bandwidth budget and encoding)
  and `send` (fragments to the transport), and `other` (typed messages, events, the rest).
  `NetServer.lastTimings` (`NetServerTimings`) has one update's.
- **Systems:** each `World.addSystem` name, from `World.systemTimer` (`WorldSystemTimer`, nil
  and free unless a profiler installed one).

`/healthz` carries a summary as `profile` (`tickMsMean`, `tickMsP95`, `tickMsMax`, `phasesMs`,
the five slowest systems in `slowestSystemsMs`, `threads`); `GET /profile` answers the whole
report (`ServerProfileReport`). `GET /metrics` answers Prometheus metrics (players, the tick-time
histogram, per-phase and per-system time, bandwidth, errors, security drops, the database, handoffs,
chat volume, GM actions; docs/LiveOps.md "Metrics"), and the world service answers its own. In the editor, network play has the same profiler: MCP
`server.profile {reset?}`.

```sh
curl -s localhost:8080/profile | jq '.phases[] | "\(.name) \(.meanMs) / \(.p95Ms)"'
```

### Logs

One JSON object per line on standard output:

```json
{"time":"2026-12-02T08:22:35.728Z","level":"info","event":"server.started","name":"SampleGame","version":"0.51.0","host":"0.0.0.0","port":7777,"tickRate":20.000,...}
{"time":"...","level":"info","event":"client.connected","client":1,"peer":"peer1","clients":1}
{"time":"...","level":"info","event":"server.stats","uptimeSeconds":60.0,"measuredTickRate":20.0,"tickMsMean":0.3,"cpuPercent":0.6,"memoryMB":21.4,...}
{"time":"...","level":"info","event":"client.stats","client":1,"rttMs":50.0,"lossPercent":0.0,"kbitOut":40.9,"kbitIn":11.6,"lastSnapshotBytes":224}
{"time":"...","level":"info","event":"client.disconnected","client":1,"reason":"requested","seconds":5.95,"clients":0}
{"time":"...","level":"info","event":"server.stopping","reason":"SIGTERM","clients":0,"tick":1200}
{"time":"...","level":"info","event":"server.stopped","reason":"SIGTERM","ticks":1200,"uptimeSeconds":60.1,"snapshots":1197}
```

Other events: `server.overrun`, `save.restored` / `save.written` / `save.failed`, `game.log` (the
module's `ScenePlayback` log lines), `game.systems` (system warnings), `engine.log` (`EngineLog`
messages), `server.failed` (startup errors, exit 1). `--log text` prints the same as
`time level event key=value…`.

### Shutdown

SIGTERM (`docker stop`) or SIGINT (Ctrl-C) ends the loop after the current tick, then:

1. New clients are refused (`NetServer.maxClients = 0`: they are told the server is full) and
   `/healthz` answers 503.
2. `DedicatedServer.onShutdown` hooks run (game code flushes its own state).
3. The gameplay stores are flushed: every tracked character, buyback list and vendor's stock is
   saved (`stores.flushed`; `flushStores`). With `--save-slot`, the `Saveable` entities are saved.
4. Every client is disconnected (the disconnect is sent three times) and logged. WebSocket
   clients then get a close frame (1001, "server shutting down") and the server waits up to 2 s
   for them to answer before closing the connections (`WebSocketServerTransport.closeAll` and `drain`).
5. The health endpoint closes; `server.stopped` is logged; the process exits 0.

A second SIGINT exits at once (status 130). Docker's default stop timeout (10 s) is plenty.

### Game code on the server

- The module's systems run as in play mode: the exported server loads the start scene from the
  pack through `ScenePlayback` (physics when it has colliders, behavior trees, visual scripts,
  gameplay, timelines, the module's systems; no audio, UI or rendering). Without cooked scenes
  it runs `GameModule.networkedWorld`.
- **Typed messages** (docs/Networking.md "Typed gameplay messages"): a module declares its
  protocol version and handlers once, and both the server and GameRunner clients use them:

  ```swift
  game.netMessages(protocolVersion: 2, server: { messages in
      messages.register(CastRequest.self)                       // a NetRequest handles itself
      messages.on(Emote.self) { emote, context in … }
  }, client: { messages in
      messages.on(CombatLog.self) { line in … }
  })
  ```

  (GameModule ABI 1.6.) The server makes one `NetServerMessages` with that version
  (`DedicatedServer.messages`); a client with another version is told to update and never
  shows as connected. Handlers get the sender's avatar as `context.player`.
- `DedicatedServer.current` is the running server: `onClientConnected`, `onClientDisconnected`,
  `onMessage` (raw byte messages), `onShutdown`, `net` (the `NetServer`), `messages`, `world`.
- **Dropped clients**: when the server drops or kicks a client (timeout, `net.disconnect`, a
  wrong protocol version, shutdown) a WebSocket client also gets a close frame with a code (4000
  timed out, 4001 kicked, 4002 update required, 1001 shutting down; docs/Networking.md "Closing")
  and its connection is closed and freed.
- **Interest management** (`--relevance <m>`): a game sets each client's player entity
  (`DedicatedServer.messages.players[client] = entity`, or `net.players`; `--avatars` does it) so
  the server knows where the client is and which entities it owns, and marks big or zone-wide
  entities with `Replicated.relevanceRadius` / `alwaysRelevant`. Typed events of the ability and
  target servers then go only to clients near the unit (`messages.send(_:toClientsRelevantTo:)`
  for the game's own). `client.stats` log lines carry `relevant` (entities in the client's view)
  and `droppedByBudget`; the start line `relevanceRadius` and `relevanceCell`.
- **Avatars** (`--avatars`): each client gets an entity with Transform, CharacterController,
  Name (the token's character name, else "Player N") and MeshRenderer (a cube), replicated with an exact Transform, at the entity
  named `PlayerSpawn` / `SpawnPoint` / `Spawn` (else the origin), 1.5 m apart. Its client learns
  the entity's `EntityID` from a 16-byte reliable message (high then low half, little-endian, as
  in the `netcharacter` demo) and moves it by sending `NetCharacterInput`s
  (`NetClient.sendInput`); the newest input each tick sets the controller, the world's fixed
  steps move it, and it stops when its client is silent for half a second. A scene without
  colliders gets characters with gravity off (they would fall forever). The avatar is despawned
  when its client leaves. Games with their own player logic leave `--avatars` off and spawn
  players in `onClientConnected` or a message handler (and set `messages.players[client]`).
- **Gameplay services**: after the module's handlers the server makes a `NetGameplayServer`
  (`DedicatedServer.gameplay`, EngineNet/Net/GameplayNet.swift): `NetAbilityServer`,
  `NetTargetServer`, `NetInventoryServer`, `NetLootServer`, `NetVendorServer`, `NetQuestServer`
  and `NetSocialServer` (chat, friends, groups, guilds, mail: docs/Gameplay.md "Social services",
  with a social hub of the server's own; several servers in one process can share one through
  `Configuration.socialBus`) on `messages`, updated every tick after the messages. A token's
  character name (`NetTokenIdentity.characterName`) is the name the character chats, groups and
  receives mail under. A world without the
  gameplay systems (a `networkedWorld`, a GameRunner scene file) gets them (`addGameplay`, reading
  tables from the pack when there is one). Each client is told its player entity
  (`NetPlayerAssignment`, from `messages.players`). With `--avatars`, each character also gets
  what the services need when it lacks it: an `Inventory` owned by the token's character owner key
  (`character-<id>`, from the account service: docs/Accounts.md), else `player-<token client id>`
  (with a connect token, stable across reconnects), else `client-<n>`, loaded from the store when
  it has one, `Attributes`, `Caster` (player), `Target`, `Health` (team "players"); Health and
  Target replicate with it. Stores (one selection, `GameplayStores`): with `--database`, PostgreSQL
  (see "Database"; quest turn-ins, sales and trades in one transaction); else with `--save-slot`,
  save game slots `<slot>.inventories`, `<slot>.quests`, `<slot>.characters` and `<slot>.social` (rewritten
  atomically on each commit); else memory (`MemoryGameStore`); a store the module already put on
  the world is kept. Each avatar's character is loaded on connect (`world.loadCharacter`: its saved
  position, stats, pools, cooldowns, inventory and buyback list; `character.loaded`), saved every
  `--character-save` seconds and saved and forgotten on disconnect (`world.logoutCharacter`). A module changes it with ABI 1.7:

  ```swift
  game.netGameplay(server: { config in
      config.services = [.inventory, .loot, .quests]       // [] opts out
      config.rateLimits.inventory = NetRateLimit(perSecond: 40, burst: 80)
      config.playerInventory = Inventory(backpackSize: 24, bagSlotCount: 4, money: 50)
      config.inventoryStore = MyDatabaseStore()             // instead of the save slot
      config.didCreate = { gameplay in gameplay.quests?.onResult = { … } }
  }, client: { config in config.services = [.inventory, .loot, .quests] })
  ```

  Modules built before 1.7 (or without the call) get every service with the defaults;
  `--no-gameplay` turns them off for any module.

### Connect tokens

A server requires connect tokens when it has a key, and only then (docs/Networking.md, "Encrypted,
authenticated connections"):

- **`ACRO_TOKEN_KEY=<64 hex digits>`** in the environment (preferred: the key stays off the command line
  and out of `ps`; in Docker `-e ACRO_TOKEN_KEY=…` or `--env-file`), or **`--token-key <hex>`**. Make one
  with `openssl rand -hex 32`. Only clients with a valid token, sealed with this key by the game's
  login service, connect; UDP and ws:// packets are then encrypted (ChaCha20-Poly1305) and wss:// is
  protected by TLS. `--token-protocol <id>` (default `0x454D4147_4F524341`, "ACROGAME") is the
  protocol id the tokens must carry; `--token-address host:port` (repeatable) makes the server accept
  only tokens that name one of its addresses.
- **The account service** (docs/Accounts.md, `AcroLoginServer`) holds the same key and issues the
  tokens when a player selects a character: client id = the account id, user data = a
  `NetTokenIdentity` whose owner key (`character-<id>`) the default wiring uses as the avatar's owner,
  so that character's record, inventory and quests load. Register the server as a realm there
  (`AcroLoginServer realm add <name> --address host:7777 --address wss://host:7778 --health
  http://host:8080/healthz`).
- **No key: insecure development mode.** A server without a key still runs, as before, but plaintext: anyone who can reach the ports connects and
  anyone on the path can read and forge packets. It logs `server.insecure` (a warning) at start;
  `server.started` and `/healthz` say `connectTokens: false`. `--insecure-dev` asks for this
  explicitly (and ignores `ACRO_TOKEN_KEY`). A malformed `ACRO_TOKEN_KEY` fails closed: an error is
  logged and no client can connect until it is fixed.
- `/healthz` reports `connectTokens` and `securityDropped` (packets the security layer dropped: bad
  or expired tokens, forged, replayed, rate-limited handshakes).

Clients pass the token they got from the login: `--token <hex>` (exported players, GameRunner
`--connect`) or the `ACRO_CONNECT_TOKEN` environment variable, and `?token=<hex>` on a web build's
page. Browsers have no packet encryption (the wasm build leaves swift-crypto out), so a web client
joins a token server over **wss://** only. Players normally get their token from the account service:
`--login https://login.example.com` (exported players, GameRunner) or `?login=` (web builds) shows the
login and character screens and joins with the selected character's token (docs/Accounts.md). For
testing without one, `swift run NetZone token --token-key <hex> --server <url>` prints a token (it
needs the server key, which real clients never hold).

## Web and native game clients

An exported game joins a dedicated server instead of playing alone when it is given a server:

- **Web builds** (`Editor --build-game <project> --platform web`): the page's `?server=ws://host:7778`
  (or `wss://`; a page served over https can only open wss://), or `?server=https://host:7779/`
  for WebTransport (the server's `--wt-port`; `#sha256=<hex>` for a self-signed certificate,
  `,wss://host:7778/` for a WebSocket fallback where the browser has no WebTransport, e.g. Safari, or
  UDP is blocked; docs/Networking.md "WebTransport"), else the project's
  `runtime.network.serverURL` (Project.json; MCP `settings.setProject`). `?offline=1` plays alone,
  `?bot=1` walks the avatar on its own. Browsers can't send UDP, so web builds need the server's
  WebSocket or WebTransport port.
- **Native exported players**: `--connect ws://host:7778`, `wss://…` or `host:7777` (UDP), else the
  same project setting; `--offline`, `--bot`, `--insecure` (self-signed wss:// certificates),
  `--token <hex>` for a server that requires connect tokens.
- **GameRunner**: `--connect host:port | ws://… | wss://… | https://…` (`--insecure`, `--token <hex>`), as above.
- Web builds take `?token=<hex>` (wss:// or WebTransport, see "Connect tokens").

The client (`NetPlayerGame`) loads the pack's start scene into a world numbered like the server's,
so scene entities are matched by id, and shows the server's replicated state (no gameplay systems
run on it). It runs the module's typed-message handlers (`GameModule.netMessages`), so the version
check passes, and a `NetGameplayClient` (`NetPlayerGame.gameplay`; GameRunner `--connect` makes
one too) whose ability, target, inventory, loot, vendor and quest clients act for the player
entity the server assigns. With `--avatars` on the server it moves the character it was given with WASD / the
arrow keys / the left stick, Space to jump. The page's `acro.net` has its state as JSON (`state`,
`client`, `avatar`, `walked`, `players` with positions, `snapshots`, `rttMs`); a disconnect shows
on the page as an error. The client is the stock avatar viewer: a game with its own client logic
(camera, prediction, UI) builds on `NetClient` itself.

Checked (macOS, loopback): `Checks/WebNetClient/game-check.mjs` runs a GameRunner `--server
--avatars` with the SampleGame scene, the SampleGame Web export in Playwright's Chromium
(`?server=ws://127.0.0.1:<port>&bot=1`) and a native `GameRunner --connect … --headless --bot`
over UDP; each must see the other's avatar walk, and after the server's SIGTERM the page must report
the WebSocket close (1001). Result (SampleGame release Web export, 19.4 MB wasm, WebGPU): the browser
joined over ws:// as client 1, walked 8.7 m in its first seconds and saw the UDP client's avatar walk;
the UDP client saw the browser's avatar walk 89 m in its 30 s; the stop showed "closed (1001 server
shutting down)" on the page. The same with `SECURE=1` (wss:// with a self-signed certificate) passed.

With `TRANSPORT=webtransport` the check runs the server with `--wt-port 0` and a throwaway ECDSA
certificate, and the page joins with `?server=https://127.0.0.1:<port>/#sha256=<hash>` (no
`--ignore-certificate-errors`: the hash must do). Result: the browser joined over WebTransport,
walked 10-15 m and saw the UDP bot walk; the bot saw it walk 89 m; a second tab through a UDP relay
dropping 20% of the packets both ways kept getting 14.5-17 of the 20 snapshots per second with its
avatar walking (lost datagrams are never resent, so nothing waits for them); a third tab without
`WebTransport` (deleted, as in Safari) joined over the `,wss://` fallback; the stop showed "closed (1001
server shutting down)" on the page.

## Building the server

```sh
swift run Editor --build-server Projects/SampleGame --arch arm64 --image     # or --arch x86_64, --arch all
```

or the MCP tool `game.buildServer` (`architectures`, `platform`, `configuration`, `scenes`,
`output`, `image`). For each architecture it cooks the project's scenes (textures as imported:
the server never samples them), writes a player package that calls `GameServer.main`, builds it
with `ENGINE_HEADLESS=1` (Engine without Vulkan, GLFW or a window system: the binary needs only
libc, libstdc++, zlib and libcurl, which static Foundation calls) and `--static-swift-stdlib`, in Docker unless this is a Linux machine
of that architecture, and lays out:

```
<project>/Build/linux-arm64-server/SampleGameServer/
    SampleGameServer          the server (Engine + game module, static Swift runtime)
    SampleGameServer.pack     the cooked scenes and what they use
    Acro_EngineCore.resources/
    run.sh  README.txt  Dockerfile
```

`--image` then runs `docker build` there, tagged `samplegame-server:arm64` / `:amd64`. The
Dockerfile is `ubuntu:24.04` plus libstdc++, zlib and libcurl, an unprivileged `game` user, saves in a
`/data` volume, `EXPOSE 7777/udp 7778/tcp 8080/tcp`, a `HEALTHCHECK` through `--check-health` and
`STOPSIGNAL SIGTERM`. The build warns about scenes where nothing is marked `Replicated` (every
entity with a Transform goes to every client), scenes without colliders (avatars float) and
projects without game code.

The first build of an architecture compiles Engine in release in the container (many minutes;
the architecture that isn't the machine's runs emulated, slower: 10 min for x86_64 on an M5 with
a partly warm cache). Later builds reuse the container's `.build` volume (73 s for arm64).

## Measured (local equivalent of the VPS run)

ACRO_NEEDS item 1's "done when" is a 24-hour run on a $20 VPS with 2 clients at under 5% idle
CPU. That run needs a VPS; what was measured instead, on an M5 Mac with Docker Desktop
(10 CPUs, 8 GB for the VM), with the arm64 export of SampleGame (`--avatars`, 20 Hz):

| What | Result |
|---|---|
| Image | `samplegame-server:arm64`, 318 MB (ubuntu:24.04 + libstdc++, zlib, libcurl); executable 104 MB (static Swift runtime and Foundation, debug info stripped); `ldd` finds every library; no GPU, Vulkan, GLFW or X11 library in it |
| Build | `Editor --build-server Projects/SampleGame --arch arm64 --image`: 73 s with a warm container build cache; `--arch x86_64` (emulated) 10 min |
| 2 clients (`GameRunner … --connect 127.0.0.1:7791 --headless --bot` on the Mac, through Docker's UDP port mapping) | client 1 stayed 90 s (1,798 snapshots, walked 280 m); client 2 connected, walked ~60 m and disconnected three times (server ids 2, 3, 4); avatars spawned and despawned with them; the other client saw them come and go |
| With 2 clients | 20.02 ticks/s measured, tick 0.62 ms mean (18 ms worst, during a connect), 14.7 kB/s out, 3.0 kB/s in, server CPU 1.4% |
| 10-minute idle soak (`docker stats` every 10 s, 56 samples) | CPU 0.9% mean (0.29% min, 6.4% max: one sample), container memory 6.0-7.4 MiB (first 7.0, last 6.96: flat); the server's own `cpuPercent` 1.0%, `memoryMB` (RSS) 34.2 the whole run; 14,140 ticks in 707 s = 20.0 Hz, 0 overruns, tick 0.34 ms mean |
| Health | Docker `HEALTHCHECK` (`--check-health`) healthy throughout; `/healthz` 200 |
| `docker stop` | `server.stopping` / `server.stopped` (reason SIGTERM) logged, exit 0, under a second |
| amd64 (`--platform linux/amd64`, emulated on the Mac) | the same client test: 4 sessions walked 58-280 m, healthy, idle CPU 1.1%, exit 0 on stop |

So the done-when's numbers hold locally with a wide margin: idle CPU around 1% of one core
(the budget is 5%), memory flat. A $20 VPS has 2-4 vCPUs of similar or slower speed; expect a
few percent at worst. The local run is not the 24 hours on a VPS: run that with the commands below.

## Zone scale (ACRO_NEEDS item 6)

The "done when": one zone server holds 150 players and 800 NPCs (100 in combat) at a steady
20 Hz on 2 vCPUs. `ZoneBenchmark` (Sources/Engine/Server/ZoneBenchmark.swift) builds that in one
process on a `LoopbackNetwork` (30 ms latency):

```sh
swift run -c release GameRunner --zone-benchmark [--players 150] [--camps 40] [--per-camp 20] [--map 800]
                                [--seconds 30] [--warmup 10] [--physics] [--no-lod] [--json]
ENGINE_JOB_THREADS=2 .build/release/GameRunner --zone-benchmark      # the job system on 2 threads
```

- **Server:** the real gameplay systems (`addGameplay`: attributes, abilities, targeting and
  threat, mobs, items, loot, quests…), behavior trees with the LOD (`World.behaviorLOD`), hit
  stop off and poses for gameplay only (as `GameServer` sets them), a `NetServer` with interest
  management (100 m) and a 6,000 B/s budget, `NetAbilityServer` and `NetTargetServer`, the
  server profiler. `--physics`: a ground collider, a `PhysicsWorld`, a `CharacterController` on
  every player and mob, and the navmesh the behavior trees bake (paths for chases and returns).
- **Mobs:** 40 spawners of 20 wolves (250 hp, aggro 5 m, leash 40 m) on the stock MMO Mob tree, 20 s respawns,
  dynamic respawn within 40 m, on a grid over an 800 m map.
- **Players:** 150 bots, each a `NetClient` with its own world, `NetTargetClient` and
  `NetAbilityClient`, moving by `NetCharacterInput`s (7 m/s). 100 fighters walk to a camp,
  tab-target the nearest mob within 30 m and cast an instant bolt each global cooldown and an
  area nova (5 m) every 8 s; 50 travelers cross the map. About 140 mobs are in combat at any time
  (fighting, fleeing or evading; `--map 2000` gives ~100), ~56 casts a second are accepted.
- **Measured:** the server's tick (inputs, `world.update`, `NetServer.update`, typed messages
  and the ability and target servers' events), not the bots (they stand for 150 machines).

Results (M5 Mac, 30 s after 10 s of joining, load 3-4 from other agents' builds; the container
runs the same Linux arm64 release build in Docker Desktop's VM):

| Run | Tick mean | p95 | max | Ticks over 50 ms | simulation | network (capture / relevance / encode) |
|---|---|---|---|---|---|---|
| Mac, 2 threads | 10.1 ms | 10.9 ms | 31 ms | 0 / 600 | 4.2 ms | 1.9 / 0.4 / 2.6 ms |
| Mac, 1 thread | 12.5 ms | 17.4 ms | 34 ms | 0 / 600 | 4.5 ms | 2.0 / 0.4 / 4.4 ms |
| Mac, all 10 threads (before the event fan-out fix below) | 9.2 ms | 9.9 ms | 63 ms | 3 / 600 | 4.7 ms | 2.0 / 0.3 / 1.1 ms |
| Mac, 2 threads, `--physics` (navmesh, 950 character controllers; before the fan-out fix) | 12.3 ms | 13.2 ms | 68 ms | 3 / 600 | 6.1 ms | 2.0 / 0.3 / 2.6 ms |
| Linux container pinned to 2 CPUs (`--cpuset-cpus=0,1`), 2 threads | 12.8 ms | 15.6 ms | 37 ms | 0 / 600 | 5.6 ms | 2.6 / 0.4 / 2.8 ms |
| The same, `--physics` | 15.9 ms | 23.3 ms | 43 ms | 0 / 600 | 7.9 ms | 2.8 / 0.4 / 3.2 ms |
| Linux container `--cpus=2` (a CPU quota over 10 cores), 2 threads | 23.4 ms | 33.7 ms | 78 ms | 14 / 600 | 9.3 ms | 4.8 / 0.8 / 6.1 ms |

The bots run in the same process and CPU budget as the server (between its ticks), so the
container numbers are pessimistic; with `--cpus=2` the quota is spent by bots and server
together and the throttling shows as the late ticks. Slowest systems (Mac, 2 threads):
`behaviorTrees` 2.4 ms, `mobs` 1.4 ms, `targeting` 0.2 ms, the rest under 0.1 ms; with
`--physics` `character` adds 1.4-1.7 ms and the trees ask for ~7 paths a tick (0.07 ms).
Each client gets 41 kbit/s.

What it took, besides replication on the job system (docs/Networking.md "On the job system"):

- **Hit stop off on servers.** Every mob swing froze the whole world's game time for a moment
  (`World.hitStop`), so with 140 fights the zone ran at a fraction of real time: cooldowns and
  global cooldowns ran down too slowly and most casts were refused. `World.allowsHitStop` is
  false on `GameServer`, GameRunner `--server` and the benchmark.
- **The unit grid** (docs/Gameplay.md "At server scale") instead of scans of every unit; also for
  the typed-message handlers of one update (`NetServerMessages` handles them as one stage run),
  where 100 area casts in one tick rebuilt it 100 times.
- **Cheaper event fan-out:** `NetServerMessages.verifiedClients` is cached (it copied every
  peer's inbox per send), and instant casts' events go at `NetAbilityServer.update()` instead of
  with each request: the ticks where the benchmark's 100 novas land together went from 60 ms to
  about 30 ms.

## The real VPS run

On any x86_64 or arm64 Linux VPS with Docker (Ubuntu 24.04 `apt install docker.io`, or Docker's
own packages):

```sh
# On the Mac: build the image for the VPS's architecture and send it over.
swift run -c release Editor --build-server Projects/SampleGame --arch x86_64 --image
docker save samplegame-server:amd64 | gzip | ssh root@<vps> 'gunzip | docker load'
# (or docker tag + docker push to a registry and docker pull on the VPS)

# On the VPS: open the ports and run it.
ufw allow 7777/udp && ufw allow 7778/tcp && ufw allow 8080/tcp   # 8080 only if the health check is polled from outside
docker run -d --name samplegame-server --restart unless-stopped \
    -p 7777:7777/udp -p 7778:7778 -p 8080:8080 -v samplegame-data:/data \
    -e ACRO_TOKEN_KEY="$(cat /etc/samplegame/token.key)" \
    samplegame-server:amd64 --avatars --save-slot world
# (without ACRO_TOKEN_KEY the server runs in insecure development mode; clients then need
#  --token <hex> from a login service, see "Connect tokens")
# wss:// for web builds served over https: mount the certificate and pass it
#   -v /etc/letsencrypt:/certs:ro ... --cert /certs/live/<host>/fullchain.pem --key /certs/live/<host>/privkey.pem
docker logs -f samplegame-server                 # JSON lines
curl http://<vps>:8080/healthz

# From two machines (or two terminals on one), clients that connect, walk and leave, repeatedly:
for i in $(seq 1 1000); do
    swift run GameRunner SampleGame --connect <vps>:7777 --headless --bot --duration 600; sleep 30
done

# CPU and memory over the day:
docker stats --no-stream samplegame-server       # or the server.stats log lines (cpuPercent, memoryMB) every minute
docker stop samplegame-server                    # graceful: server.stopping … server.stopped, exit 0
```

Without Docker, copy the `linux-x86_64-server/SampleGameServer` folder and run `./run.sh`
under systemd (`ExecStart=/srv/SampleGameServer/run.sh --avatars`, `KillSignal=SIGTERM`,
`Environment=ENGINE_USER_DATA_DIR=/var/lib/samplegame`, `Restart=on-failure`).

Ports: 7777/udp (game, native clients), 7778/tcp (game over WebSocket: browsers), 8080/tcp (health).
With `ACRO_TOKEN_KEY` set, UDP and ws:// traffic is encrypted and only token holders connect;
without it the server is plaintext (see "Connect tokens").

## Database

With `--database postgres://…` (or `ACRO_DATABASE_URL`) a server keeps its players' inventories,
quest records and characters in PostgreSQL (ACRO_NEEDS 14). The client is PostgresNIO, in the
`EngineDB` module, which only server executables link (GameRunner, exported servers); Engine itself
and web builds never do, and it isn't built on Windows (where `DedicatedServer` doesn't run yet).

```sh
# PostgreSQL 16 in Docker for development:
docker run -d --name acro-db -e POSTGRES_USER=acro -e POSTGRES_PASSWORD=acro -e POSTGRES_DB=acro -p 5432:5432 \
    -v acro-db:/var/lib/postgresql/data postgres:16
export ACRO_DATABASE_URL=postgres://acro:acro@127.0.0.1:5432/acro
swift run GameRunner db migrate                  # apply the schema (the server also does it at start)
swift run GameRunner db status                   # {"schemaVersion":2,"latest":2,"pending":[],"rows":{...}}; exit 3 when migrations are pending
swift run GameRunner SampleGame --server --avatars             # picks up ACRO_DATABASE_URL (or --database <url>)
./SampleGameServer db migrate --database postgres://…          # the same commands in an exported server
```

A `docker compose` file for a server with its database:

```yaml
services:
  db:
    image: postgres:16
    environment: {POSTGRES_USER: acro, POSTGRES_PASSWORD_FILE: /run/secrets/db_password, POSTGRES_DB: acro}
    volumes: [db:/var/lib/postgresql/data]
    secrets: [db_password]
    healthcheck: {test: ["CMD", "pg_isready", "-U", "acro"], interval: 5s}
  game:
    image: samplegame-server:amd64
    depends_on: {db: {condition: service_healthy}}
    ports: ["7777:7777/udp", "7778:7778", "8080:8080"]
    environment:
      ACRO_DATABASE_URL: postgres://acro:${DB_PASSWORD}@db:5432/acro   # or sslmode=require for a remote database
      ACRO_TOKEN_KEY: ${ACRO_TOKEN_KEY}
    command: ["--avatars"]
volumes: {db: {}}
secrets: {db_password: {file: ./db_password.txt}}
```

What happens:

- **At start** the server connects (3 s timeout), applies pending migrations under a Postgres
  advisory lock (several servers starting at once apply each migration once) and refuses to start
  (exit 1, `server.failed`) when it can't reach the database or the schema is newer than it knows.
  `database.connected`, `database.migrated` and `stores.opened` are logged; the stores go into the
  world (`world.items.store`, `world.quests.store`, `world.characters.store` / `.records`) and the
  vendors' stock is restored.
- **Requests** are transactions. Every World request (an item move, a trade, a loot, a vendor sale
  with its buyback entry, a quest turn-in with its quest record, rewards and the character's
  experience and reputation) is one SQL transaction with revision checks: each row is written only
  if its stored revision is the one the server read (`UPDATE … WHERE revision = $expected`). Another
  server that changed it first makes the request fail (`storeFailed`, "moved on") instead of
  overwriting. Item instances are indexed in `acro_item_instances` whose primary key is the instance
  id, so a commit that would leave one instance in two places fails as a whole: duplication is
  refused by the database itself, not only by the game code. New instance ids come from a counter
  row bumped in its own transaction (never handed out twice). The calls block the tick for the round
  trips (a commit is about 6 statements; ~1 ms on a local network).
- **Characters** (`CharacterRecord`: scene, position, rotation, base stats, pools, health,
  reputation, cooldowns of 60 s or more as wall-clock ready times, the game's own `values`) are
  saved by a policy, not on every change: game code calls `world.loadCharacter(for:)` at login
  (record, inventory, buyback list), the server saves every tracked character every
  `--character-save` seconds (only the changed ones), `world.saveCharacter(_:now: true)` saves one
  at once (zone handoff, item 16), `world.logoutCharacter(_:)` saves and forgets one, and shutdown
  flushes all. What must not be lost isn't left to the policy: a quest turn-in's experience and
  reputation are in the turn-in's transaction.
- **Health**: `/healthz` has `database` (`backend` postgres, `status` ok or down, `schemaVersion`,
  `commits`, `failures`, `commitMsMean`, `lastError`); the connection is checked at most every 5 s.
  A database that goes away makes requests fail cleanly (refused, nothing changes in the world) and
  the next one reconnects; `/healthz` stays 200 with `database.status: "down"` so an orchestrator
  can alert without killing the zone.

Tables (migration 1): `acro_inventories` (owner, revision, money, data jsonb), `acro_item_instances`
(id, holder: `inventory/<owner>` or `buyback/<owner>`, item, count), `acro_quests`, `acro_characters`
(owner, revision, scene, data), `acro_records` (kind, key: buyback lists, vendor stock), `acro_counters`,
`acro_audit` (one row per stored change: kind, holder, revision, reason), `acro_schema_migrations`.
Migration 2 (social services, ACRO_NEEDS 18): `acro_social` (kind, key, index_key, revision,
expires_at, data jsonb): characters' social records (friends, ignores, channels, mutes, guild),
guilds, guild banks, mail letters and custom channels, each commit revision-checked like the other
rows; character, guild and channel names are unique (a partial unique index on `(kind, index_key)`),
letters are found by recipient (`index_key`) and swept by `expires_at`, and the items letters and
banks hold are in `acro_item_instances` (holder `social.mail/<id>`, `social.guildBank/<guild>`), so
mail attachments and bank deposits move in one transaction with the inventory they leave.
Migrations are numbered SQL in `GameDatabaseMigrations` (EngineDB); add new ones at the end and never
edit a shipped one.

**Backups**: the database is the game's state, so back it up like any production database:
`pg_dump -Fc` nightly (`docker exec acro-db pg_dump -U acro -Fc acro > acro-$(date +%F).dump`, restore
with `pg_restore -d acro`), plus WAL archiving or a managed database's point-in-time recovery for
anything public. Test a restore before you need one. The audit table grows with every change; prune
or partition it by `at` once it matters.

**Chaos test** (the item's "done when"): `Scripts/db-chaos.sh` starts PostgreSQL 16 in Docker,
seeds a closed economy for 8 players, then 200 times runs two `DBChaos work` processes against the
same players (trades of stacks and money, item moves and splits, quest accepts and turn-ins,
character saves, as fast as they go, competing for the same rows), kills each with SIGKILL after a
random 0.05-1.5 s, and runs `DBChaos verify`, which checks from the database alone that every item
is conserved (pelts, tokens and swords against the turn-ins recorded in the quest records; money),
instance ids are unique across all inventories, the instance index matches the inventories and
every character's experience equals 10 × its turn-ins. Result (M5 Mac, Docker
PostgreSQL 16, debug build, 2 workers, 8 players): 200 kills in 346 s, **200 of 200 verifies passed**;
102,058 transactions committed (39,805 trades, 10,374 quest turn-ins), at least 104,250 worker
requests, 20,137 times a worker found a row moved on by the other and reloaded, and PostgreSQL logged
251 connections killed inside an open transaction (rolled back, as they must be). For contrast,
`SEPARATE=1` (each store commits on its own, as with save game slots) failed every verify within 30
kills: characters' experience no longer matched their turn-ins. Items stayed conserved in that run
too (the window between the quest and inventory commits is small), which is why the transaction,
not luck, is what the check relies on. The harness and `GameRunner db status` were also built and run
on Linux arm64 (Docker, `swift:6.4-noble`, headless) against the same database.

## Multi-zone worlds (ACRO_NEEDS 16)

One world split over several zone server processes, each owning a region of the map, with a
world service per realm. A player walks across a border without a loading screen, keeps seeing
the people on the other side, and keeps its cast going.

| Piece | Where |
|---|---|
| The world file: realm, zones (rectangles of the XZ plane), addresses, border overlap | `ZoneWorldConfig`, `ZoneDefinition`, `ZoneRect` (EngineNet/Zone/ZoneWorld.swift) |
| A dedicated server's zone role: mirrors, presence, handoff | `--world world.json --zone <id>`, `ZoneServer` (Engine/Server/ZoneServer.swift), `DedicatedServer.zone` |
| The client side of a handoff | `NetZoneClient` (EngineNet/Zone/NetZoneClient.swift) |
| Which zone owns a character (the handoff's arbiter) | `ZonePresence`, `ZonePresenceStore`, `GameplayTransaction.presence` (EngineScene); migration 3 `acro_zone_presence` |
| In-flight state that moves with a player | `ZoneTransferState`, `World.captureZoneTransfer` / `applyZoneTransfer` / `forgetUnitState` |
| The social bus between processes | `PostgresSocialBus` (EngineDB: LISTEN/NOTIFY) |
| The world service: zone processes, crash recovery, the social hub, locate / reconnect | `WorldService`, `GameRunner world run` |
| Bots and the proof | `GameRunner … --zone-bot`, `Scripts/zone-proof.sh` |

### Topology: clients connect directly to zone servers

There is no gateway. A client holds one connection, to the zone server that owns its character,
with a connect token naming that server; at a border it gets a token for the next server from the
current one (zone servers share `ACRO_TOKEN_KEY`, like the login service) and switches. Why:

- Connect tokens already carry 1-8 server addresses and every server checks them alone, without
  calling anyone; a zone server issuing a token for its neighbor is the same operation as the login
  service issuing one for a realm.
- A gateway would terminate every connection's encryption, carry every snapshot (a second hop and
  a copy for all traffic), and be one process every player depends on. Interest management, the
  bandwidth budget and the per-client baselines are per server anyway; a gateway would only relay.
- The cost is on the client: it must hold a second connection for a moment and switch
  (`NetZoneClient`, below). Games using the stock client get that for free.

### The world file

```json
{
  "realm": "Doug",
  "overlap": 100,
  "handoffMargin": 2,
  "zones": [
    {"id": "west", "rects": [[-6000, -6000, 0, 6000]], "host": "zone1.example.com", "port": 7801, "webSocketPort": 7811, "healthPort": 8101},
    {"id": "east", "rects": [[0, -6000, 6000, 6000]], "host": "zone2.example.com", "port": 7802, "webSocketPort": 7812, "healthPort": 8102}
  ],
  "worldService": {"host": "0.0.0.0", "port": 9090, "restartDelay": 1, "loginURL": "https://login.example.com",
                   "serverCommand": ["/srv/game/GameServer", "--avatars", "--log", "json"]}
}
```

- `rects` are `[minX, minZ, maxX, maxZ]`, half-open (a point on a shared edge belongs to one
  zone); a zone may have several (one continent strip, a set of zones). Regions mustn't overlap
  (`validate`); a point outside every zone belongs to the nearest.
- `overlap` (meters): a zone mirrors its entities within this distance of a neighbor's region to
  that neighbor. Zones within `overlap` of each other are neighbors (they link).
- `handoffMargin`: a player is handed over once it is this far inside the next region, so walking
  along the line doesn't hand it back and forth.
- A zone server started with `--world <file> --zone <id>` takes its UDP port, WebSocket port,
  health port and token addresses (`addresses`: `host:port`, `ws://host:wsPort/`) from its entry,
  unless given on the command line, and turns interest management on (100 m) if it was off.
- `worldService.serverCommand`: how the world service starts a zone server; it appends
  `--world <file> --zone <id>` and the zone's `arguments`, and passes its environment
  (`ACRO_TOKEN_KEY`, `ACRO_DATABASE_URL`).

A zone server needs the token key (tokens carry players across servers) and the database (presence
rows and the bus); it refuses to start without them (`zone.failed`). At start it despawns the
scene's units (`Health`) and spawners outside its region (their zone simulates them; `culled` in
`zone.started`) and releases presence rows a previous run of the same zone left.

### Border mirroring

Each zone server keeps a **link** to every neighbor: a `NetClient` into its own world over the
neighbor's game port, with a token it sealed itself (`ZoneLinkIdentity`: owner
`zone-link:<id>`, so a player can't pose as one). The neighbor sends that link the replicated
entities it owns within `overlap` of this zone's region (`NetServer.relevantTo` for the link
client; nothing else passes `isVisible`): not its own mirrors (no echo), not scene entities both
servers loaded (the same uid), except units. They arrive with the neighbor's `EntityID`s and become
read-only `ZoneMirror`s here (a `Replicated` of the components that came, so this server's own
clients get them like any entity; `CharacterController` and `RigidBody` aren't applied). The link's
`NetClient.acceptsEntity` refuses ids this server owns, so a mirror promoted to a real entity in a
handoff is never touched again by the link. A link that drops takes its mirrors with it; it
reconnects every second.

What mirrors are for: seeing across the border (players, mobs, their health and names; group
frames come from the hub). What they are not:

- **Not targets of abilities**: casting at a mirror fails with `CastFailure.otherZone` ("That
  target is across the zone border; move closer"), and mirrors aren't in the unit grid, so mobs
  don't aggro on them, area effects and tab targeting skip them. A player can still select one
  (its target frame shows the mirrored health). Forwarding casts to the owning server is not done
  (see "Not done yet").
- Mobs don't cross: an NPC belongs to the zone it spawned in. A mob chasing a player over the
  border stays that zone's (and visible to the other as a mirror while within the overlap); when
  its target is handed off, the mob loses it from its threat table, as when a player leashes it.
- The partner's cast bars and auras across the border aren't shown (events go to the clients of
  the server where the unit is; a mirror carries only replicated components).

### Handoff

```
 client          west (source)                   database                  east (target)
   |  near the border: ZoneStandbyOffer (token for east, marked "standby") |
   |------------------- standby connection, receiving east's view -------->|  (no avatar; viewpoint at its mirror)
   |                     |-- link: "my player character-1 is your mirror X" ->|
   |                     |<--------- link: standbyReady ----------------------|
   |  crosses 2 m into east                                                    |
   |                     |-- one transaction: save the character,          |
   |                     |   presence active(west,e) -> transferring(east,e+1) + in-flight state
   |                     |   freeze the avatar (no inputs, requests or simulation)
   |                     |-- link: prepare(character-1, e+1) ---------------->|
   |                     |                         |<-- compare-and-set: transferring(e+1) -> active(east,e+2)  (the commit point)
   |                     |                         |    promote mirror X to the avatar, load the record,
   |                     |                         |    restore auras, cooldowns, the cast, threat
   |<---------------------------------- switchNow (on the standby connection) -|
   |  switch: the standby takes over the world and the typed messages          |
   |                     |<---------------- link: accepted --------------------|
   |                     |-- turn its avatar into a mirror of east's
```

1. **Save.** The source commits, in one store transaction, the character (`World.characterSave`:
   the record a logout would write, buyback list included) and the presence row `active(west, e) →
   transferring(east, e+1)` with the in-flight state (`ZoneTransferState`, JSON): auras with their
   remaining time, stacks and tick progress; cooldowns of any length, charges, global cooldowns,
   school lockouts; the cast or channel in progress (elapsed, ticks done, pushbacks, its target by
   id); diminishing returns; the combat timer; its threat entries. Group membership isn't in it:
   it stays at the social hub.
2. **Freeze.** The source stops simulating the player: inputs ignored, its in-flight state
   removed from the world (so a channel tick can't land on both servers), its requests refused (no
   player entity), its assignment held (`NetGameplayServer.heldAssignments`), its client still
   seeing what it saw (a viewpoint at the avatar, which it still owns), its social node forgets it
   without telling the hub (`NetSocialServer.handOff`).
3. **Commit.** The target's compare-and-set on the presence row is the commit point. It promotes its
   mirror of the player (same `EntityID`) to the avatar, loads the record the source saved,
   restores the in-flight state (`applyZoneTransfer`; a cast at a unit that stayed behind is
   dropped, threat on the other server's mobs too), sends `switchNow` on the client's standby
   connection, a catch-up of the player's auras and cast bar (`NetAbilityServer.catchUp`, and
   `adoptCast` so the cast's end is sent), and `accepted` to the source. The social node logs the
   character in at the hub, which moves its presence there (a late logout from the old node is
   ignored).
4. **Switch.** The client (`NetZoneClient`) switches when it reads `switchNow`: the standby
   connection takes over the world's replicated entities (`NetClient.takeOver`: entities both
   servers have keep their id, so the partner, the scene, the player don't despawn) and the typed
   messages (`NetClientMessages.rebind`: the gameplay clients and the HUD keep their state); the
   old connection is closed. The world keeps drawing what it has in between.
5. **Release.** On `accepted` the source turns its avatar into a mirror of the target's (strips
   it to its replicated components), so its other players keep seeing the player without a despawn.

Without a standby connection (an old client, a standby that failed), the source hands over anyway
after 3 s over the border and sends a `ZoneRedirect` (a fresh token): the client reconnects, a short
load instead of a switch.

**Failures.** The presence row's epoch makes every change a compare-and-set, so of any two servers
racing, one wins, and a character is simulated by at most one server:

| What dies, when | What happens |
|---|---|
| Source, before its transaction | Nothing changed; its players reconnect where they were saved (the last periodic save). |
| Source, after its transaction | The row says `transferring(east)` with the in-flight state. If the prepare reached east, east commits and the client switches on its standby; if not, the client times out, asks the world service, gets a token for east, and east completes the handoff from the row when it arrives. |
| Target, before its commit | The source gets no answer within 3 s (or the link drops), reads the row: still `transferring` at its epoch → compare-and-set back to `active(west)` (abort), restore the in-flight state, unfreeze; or `offline` (the world service released it) → claim it back. The player stays, cast and all, and crosses once the target is back. |
| Target, after its commit | The source sees `accepted`, or after the timeout reads `active(east)`, and lets go. The world service releases the row when east dies; the client reconnects where the character was saved. |
| Neither, but the row moved under them | The target refuses, the source reads the row and reclaims or lets go as above. |

Items never move in a handoff (inventories are committed with every change, revision-checked, and
the item index refuses an instance in two places), so a crash can't duplicate or lose them.

### Social bus and hub

The social services (docs/Gameplay.md "Social services") span the zone servers: each zone's
`SocialNode` (node `zone-<id>`) and the hub in the world service exchange envelopes over
`PostgresSocialBus`: LISTEN/NOTIFY on the gameplay database the servers already share, one channel
per node (`acro_bus_<node>`), a sender connection of its own; envelopes over 7,900 bytes go
through `acro_bus_messages` (the notification carries the id). Notifications are queued off the
main actor and delivered by `poll()` each tick. At most once: an envelope sent while a listener's
connection is down is lost (the listener reconnects within a second); presence and group frames
repeat, chat lines don't. Mail and guild bank operations commit against the shared store on the
zone server, then notify the hub (as before).

### The world service

```sh
GameRunner world run --world world.json [--database <url>] [--log-dir logs] [--dev-tokens] [--no-start]
```

- Starts every zone server (`serverCommand`), logs each to `<log-dir>/<zone>.log`, restarts one
  that exits after `restartDelay`; one that runs but doesn't answer `/healthz` for ~10 s is killed
  (SIGKILL) first, so nothing takes its players while it might still run them.
- When a zone exits it releases its characters (`releasePresences`: active there → offline,
  transferring to it → offline; transferring *from* it stays, for the target to complete) and logs
  them out at the hub (`SocialHub.dropNode`); groups keep them as offline members.
- Runs the social hub (one per realm), so groups and guild state survive any zone's restart.
- HTTP (GET): `/healthz` (zones with status, pid, restarts, crashes, players; the hub's online
  count per node), `/v1/status` (plus presence rows per zone), `/v1/locate?owner=&time=&sig=` (for
  the login service: the zone owning a character, HMAC-signed with the token key, 60 s window),
  `/v1/reconnect?token=<hex>` (a client whose zone server went away shows its last token, sealed
  with the shared key and up to 10 minutes old, and gets a fresh one for the zone owning its
  character now; 503 while that zone restarts), `/v1/dev/token?owner=&name=&account=` (only with
  `--dev-tokens`: bots and local tests without a login service).
- Sends realm heartbeats (population) to `loginURL` every 10 s, signed like a game server's.
- `GET /metrics` (Prometheus: zones up, players per zone, restarts, crashes, the hub's online count,
  GM actions) and, with `--gm-port` (and `--gm-host`, `--gm-cert` / `--gm-key`, `--gm-login`), the
  realm's GM tools as a remote MCP endpoint that routes each call to the zone server hosting the player
  (docs/LiveOps.md).

Which zone owns a character: its presence row (active → that zone, transferring → the target),
else the zone containing its saved position. A client that arrives at the wrong zone server gets a
`ZoneRedirect`. Zone servers' `/healthz` has `zone`: `owners` (characters simulated there now),
`handingOff`, standbys, mirrors, links up, handoff stats (`handoffsOut`, `handoffsIn`, `aborted`,
`refused`, `redirects`, `lastHandoffMs`, `worstHandoffMs`).

Logs: `zone.started`, `zone.login`, `zone.standby`, `zone.redirect`, `zone.linkUp` / `linkLost` /
`linkIn`, `zone.handoff.prepared` / `committed` / `arrived` / `accepted` (with `ms`) / `aborted` /
`refused` / `noArrival`, `zone.released`; the world service `world.zoneStarted`, `zoneExited`,
`released`, `hubDropped`, `zoneFenced`.

### Measured

`Scripts/zone-proof.sh` (M5 Mac, debug build, PostgreSQL 16 in Docker): the world service, two
zone servers (west x < 0, east x ≥ 0, overlap 100 m), the hub in the world service, two headless
bots (`GameRunner none World.scene --zone-bot`, the stock zone client) on the `ZoneProof` scene
(`Scripts/zone-proof/`: a channel `Meditate`, 10 s, 10 ticks, cast while moving; a buff `Inspire`,
60 s, 2 min cooldown). Bob stands at x = 14 (east), walking a 1.5 m circle; Alice logs in at
x = -24 (west), invites Bob (a group across servers), casts Inspire, walks east at 3 m/s from 5 s
and starts Meditate at 8 s; both whisper the other every second.

| What | Result |
|---|---|
| Handoff | one, at 13.8 s (2 m into east): prepared → committed → arrived on the standby → accepted, 86-92 ms from the source's prepare to its `accepted` (198 ms before the link and reply were flushed at once); no redirect, no reconnect |
| Alice seeing Bob (across the border, then on her server) | 0 frames missing in 30 s; longest gap between his position updates 16.7-66.7 ms, none over 100 ms within 3 s of the switch |
| Bob seeing Alice (a mirror from west, then east's own) | 0 frames missing; no gap over 100 ms within 3 s of her switch |
| The channel | started on west at 8.0 s, 5 ticks on west and 5 on east, succeeded on east at 18.15 s (10 s, as cast); Inspire's aura and cooldown arrived with her |
| Group | 2 members at the switch and at the end |
| Whispers between the processes (bot → zone → bus → hub → bus → zone → bot) | 28-29 delivered each way; mean 137-163 ms, p95 140-168 ms, worst 168 ms (target < 200) |

Most of a whisper's time is ticks: the sender's zone handles it on its next tick (≤ 50 ms at 20 Hz),
the hub at 100 Hz, the recipient's zone reads the bus on its next tick (≤ 50 ms) and its reply goes
out with the tick after (≤ 50 ms); NOTIFY itself is under a millisecond here.

Chaos (`CHAOS=1 KILLS=8 Scripts/zone-proof.sh`): both bots patrol between x = -12 and 12 at
4 m/s (each crossing hands them over) for 132 s, each with a kit of 5 tokens and 100 money; every
time a handoff is prepared the script SIGKILLs a zone server, alternately the source (just after
its transaction) and the target; the world service restarts it. A sampler reads both zones'
`/healthz` every 100 ms.

| What | Result |
|---|---|
| Kills | 8 (4 sources, 4 targets), each within ~20 ms of `zone.handoff.prepared` |
| Duplicate presence | 0 of 739 samples had a character simulated by both zones |
| Handoffs | 34 prepared, 28 committed, 27 arrived, 28 accepted, 6 aborted (a dead target) |
| Back in the world after a kill | 0.2-0.3 s when the source died (the target committed and the client switched on its standby), 4.8-6.1 s otherwise (the client's 5 s timeout, the restart, `/v1/reconnect`) |
| Bots | Alice 12 switches, 3 reconnects; Bob 14 switches, 3 reconnects; 0 redirects |
| Database after (`GameRunner world verify`) | both kits 5 tokens with 5 unique instance ids and 100 money, presence settled (offline after logout), records present: PASS |
| An earlier run, 6 kills | 0 duplicates in 618 samples, 25 prepared, 4 aborted, kits intact |

Tests: `ZoneHandoffTests` (two zone servers in one process on a loopback network with a shared
store and hub: the walk with a channel, buff and group, a whisper, the walk back; a target that
refuses (the row released under it) then a retry; a target that dies before committing; a source
that dies mid-handoff; the world service's locate, reconnect and dev token answers; the config
geometry; the transfer state round trip), `PostgresZoneTests` (the compare-and-set races and a
rolled-back transaction in PostgreSQL, the bus with a spilled envelope).

## Instances (ACRO_NEEDS 17)

On-demand copies of a scene (a dungeon, raid, battleground or arena), each its own `World` with
its own simulation, made for one group or one match: four groups walking into the same dungeon
portal get four copies. A realm's world file lists the instanced maps and the processes that host
them; the world service's **instance director** hands copies out, runs the queues and keeps the
raid lockouts.

| Piece | Where |
|---|---|
| Maps, hosts, the weekly reset (the world file's `instances`) | `InstanceWorldConfig`, `InstanceDefinition`, `InstanceHostDefinition` (EngineScene/Gameplay/Instances/InstanceDefinition.swift) |
| Lockouts, saved instance state, return points, ratings, deserter records; the messages | `PlayerLockouts`, `InstanceSavedState`, `InstanceReturn`, `PvPRating`, `DeserterRecord`, `InstanceEvent`, `InstanceBusMessage` (InstanceRecords.swift) |
| The registry, portals, lockouts, queues, ready checks, ratings | `InstanceDirector` (InstanceDirector.swift), beside the `SocialHub` |
| Matchmaking (dungeon finder, battlegrounds, rated arenas) | `Matchmaker`, `QueueEntry` (Matchmaker.swift) |
| Portals, capture points, PvP teams and score | `InstancePortal`, `CapturePoint`, `World.instance` (InstanceWorld.swift) |
| A process of instances | `InstanceHost` (Engine/Server/InstanceHost.swift), `--world <file> --instance-host <id>` |
| One instance's server | `InstanceServer` (Engine/Server/InstanceServer.swift), the role of a `DedicatedServer` |
| Into and out of instances on a zone server | `ZoneServer` (tickets, portals, `instance.return`) |
| The client side | `NetZoneClient` (a redirect into or out of an instance clears the world), `NetSocialClient.instance` and its queue / instance requests |
| Bots and the proof | `AcroBots instance-proof`, `InstanceProofContent`, `Scripts/instance-proof.sh` |

### Where an instance runs: shared or dedicated

`InstanceDefinition.placement` picks it per map; the default comes from the kind:

| Kind | Default | Why |
|---|---|---|
| dungeon (5) | **shared**: an instance host process runs many | small, short and numerous: a process each would cost a runtime, a database connection pool and a bus connection per five players |
| arena (2v2, 3v3) | **shared** | tiny and over in minutes |
| raid (10-40) | **dedicated**: the world service starts a process for it | heavy encounters for hours; a crash or a slow tick hits one raid, and the process can go to a bigger machine |
| battleground | **dedicated** | 20-80 players and area fights: a zone server's worth of load |

In a shared host every instance is a `World` with a `DedicatedServer` (its own UDP port from the
host's range, so clients connect straight to their instance, as to a zone server) and an
`InstanceServer` role; they share the host's store connection and its social bus connection (one
bus node per instance, `inst-<id>`). The host ticks them one after another on its main thread at
the tick rate: `World` is main-actor bound, so two worlds can't step at the same time on the job
system; inside each world the parallel queries and the network's per-client encode still run on
it (docs/Networking.md "On the job system"). A dedicated host is the same program with
`--instance-dedicated --instance-port <p>`, capacity 1, gone once its instance closes. With no
`instances.dedicated` section (or no free port) raids and battlegrounds go to a shared host.

### The world file

```json
"instances": {
  "maps": [
    {"map": "deadmines", "name": "The Deadmines", "kind": "dungeon", "scene": "Scenes/Deadmines.scene",
     "minLevel": 15, "maxLevel": 25, "roles": {"tank": 1, "healer": 1, "dps": 3}, "emptyTimeout": 300},
    {"map": "molten", "kind": "raid", "scene": "Scenes/Molten.scene", "maxPlayers": 40},
    {"map": "mill", "kind": "battleground", "scene": "Scenes/Mill.scene", "teamSize": 10, "scoreLimit": 1600, "timeLimit": 1500,
     "rewards": {"winHonor": 100, "lossHonor": 30}, "deserterMinutes": 15},
    {"map": "ring", "kind": "arena", "scene": "Scenes/Ring.scene", "teamSize": 2, "rewards": {"ratingK": 32}}
  ],
  "hosts": [{"id": "shared1", "host": "inst1.example.com", "ports": [7900, 7949], "healthPort": 8900, "capacity": 40}],
  "dedicated": {"host": "inst2.example.com", "ports": [7950, 7999]},
  "weeklyReset": {"weekday": 3, "hour": 15},
  "readyCheckTimeout": 30, "ratingWindow": 200, "ratingWindowGrowth": 50
}
```

- `scene` is relative to the world file; "code:<name>" is a world the game makes in code (the host's
  `worldFactory`; AcroBotKit's `InstanceProofContent` has "code:dungeon", "code:raid",
  "code:arena", "code:battleground").
- A host's `kinds` default to dungeon and arena. `capacity`: instances at once.
- `weeklyReset`: weekday 1 (Sunday) … 7 at `hour` UTC (Tuesday 15:00 by default).

### Instance ids, entering and leaving

An instance id is `<map>-<director stamp>-<n>` ("proofDungeon-k3x9-4"); in presence rows and
redirects its "zone" is `instance:<id>`. A group's copy of a map is remembered by the group (or the
solo player), so its members coming later join the same one.

```
 client         zone server                director (world service)         instance host
   | walks into an InstancePortal
   |              |-- instanceEnter(map) -->|  the group's copy, or a new one
   |              |                         |-- create(spec) ------------------->| a World + server on a free port
   |              |                         |<----------------- created(addresses)|
   |              |<-- transfer(ticket) ----|  to every online member of the group (their zone servers)
   |              | one transaction: the character, its presence transferring(instance:<id>), an instance.return record
   |<- ZoneRedirect(token for the instance) |
   |------------------------------------------------------------------------------>| presence → active(instance:<id>), the avatar at
   |                                                                               | InstanceEntrance (TeamSpawn<n> in PvP), in-flight state restored
```

- **Portals**: a zone server watches its players against the scene's `InstancePortal`s (enter
  ones); walking in sends `instanceEnter` for the map (once on entering, again every 15 s while in
  it). `bringsGroup` (default) takes the online members of the character's group who aren't in an
  instance, wherever they are. A refusal reaches the player as a system line and
  `InstanceEvent.denied`.
- **The handoff** is the zone handoff's redirect path (docs/Server.md "Handoff"): the source saves
  and marks the presence row `transferring` in one store transaction (with the auras, cooldowns
  and the cast in flight), the instance's compare-and-set to `active` is the commit point, and the
  client reconnects with a token the zone server issued for the instance's address. Because it is a
  new scene, `NetZoneClient` clears the client world first (`NetClient.forgetAppliedEntities`).
- **Leaving** (an exit `InstancePortal`, the `instanceLeave` request, a match's end, a reset, the
  host stopping): one transaction saves the character at its return position (the record's
  scene back to the open world), deletes the `instance.return` record and marks the presence
  `transferring` to the zone it came from; the client is redirected there and that zone server
  completes the handoff from the row. The return position is outside the portal it walked into.
- **A disconnect inside** saves the character at its return position and releases the presence:
  it logs back in outside. (A crash of the host: the world service releases its instances'
  characters; the zone server they reach moves a record saved inside an instance back to its
  `instance.return` point.)

**Reset rules.** An instance with nobody inside closes after its map's `emptyTimeout` (300 s by
default; a finished match as soon as it is empty); the host tells the director. The group leader's
`instanceReset` closes the group's dungeon copies when no member is inside (raids keep their saves:
see below). A host that stops reporting for 30 s is forgotten with its instances.

### Raid lockouts

When a raid boss dies (its `EncounterArea` won), the instance server commits, in one transaction,
every player in the fight's `instance.lockouts` record (map, the instance id, the bosses killed,
`resetsAt`: the next weekly reset) and the instance's `instance.state` (its dead bosses), then
tells the director, which sends the players their saves (`InstanceEvent.lockouts`).

- A saved player walking into the raid's portal gets its saved copy (made again if it closed:
  its dead bosses are despawned and their encounters won, `World.completeEncounter`), so a boss
  can't be killed twice in a week.
- A saved player can't enter another copy of that raid: the group's other members go in, it
  stays out ("You are saved to another …"); entering alone it is refused (`SocialFailure.locked`).
- `lockoutExtend` (text the map, flag): an extended save rolls over the reset once (the kills stay
  a week longer) instead of ending. `lockoutList` sends the saves.
- Saves are read normalized (`PlayerLockouts.normalized(now:)`): expired ones are gone.

### Queues and matchmaking

The director runs the queues (`queueJoin`, `queueLeave`, `queueStatus`; Matchmaker.swift):

- **Dungeon finder** (`dungeon`, or `dungeon:<map>`): solo players or a group (the leader queues it,
  with each member's roles); roles tank (1), healer (2), dps (4) as a bit mask. A party fills the
  map's `roles` (1 / 1 / 3) in join order, each member in a role it offered (a small backtracking
  search); at most one premade per party (the solos join its group); every member's level within
  the map's range. The random finder takes any finder dungeon they all fit.
- **Battlegrounds** (`battleground:<map>`): two teams of `teamSize`. With `factionTeams` and both
  factions queued (the leader's `Health.team`), each team is one faction; otherwise entries go to
  the smaller team. At most one premade per team.
- **Arenas** (`arena:2`, `arena:3`): whole groups of the bracket size. A team's rating is its
  members' mean; two teams match when within the window (200, +50 per 10 s the longer one waited).
  Ratings are **Elo** (K from the map's `rewards.ratingK`, 32), per character and bracket, saved as
  `pvp.rating` records; a win against an equal team is +16, a loss −16.
- **The pop**: the director makes (or grows) the match's hub groups (`SocialHub.formGroup`: the
  solos into the premade's group, else a new group; a raid when it doesn't fit a party) and starts
  each group's **ready check** (the hub's own, `startReadyCheck`); players answer with the usual
  `groupReadyAnswer` and get `InstanceEvent.proposal` (map, role, team, the group). When every
  member is ready the instance is made and everyone gets a ticket (then the same handoff as a
  portal); the previous location is the `instance.return` point, so they come back where they
  queued. Anyone not ready (or no answer within `readyCheckTimeout`): their entries leave the
  queue, the others go back with their original place.
- Refused: queueing in an instance, twice, a group by a non-leader or with offline members, the
  wrong level or roles, and PvP with the **deserter** debuff.

### Battlegrounds and arenas

The instance server puts each player on its ticket's team (`World.setPvPTeam`: `Health.team`
becomes "pvp-team1" / "pvp-team2", so the teams are hostile to each other whatever their factions)
at `TeamSpawn1` / `TeamSpawn2`. The match starts when every ticketed player is in (or after 30 s).

- **Victory**: a `CapturePoint` turns toward the team with more living players on it over
  `captureTime` (contested: no change) and gives its holder `pointsPerSecond`; `scoreLimit` wins;
  at `timeLimit` the higher score wins (a tie is a draw); an arena ends when one team has nobody
  standing; a battleground team with nobody left for 15 s forfeits. `World.endMatch` is the hook
  for a game's own condition. `world.instance` has the teams, scores, capture state and result.
- **Rewards** (data, the map's `rewards`): `winHonor` / `lossHonor` added to the players' `honor`
  base stat (saved with the character); arena ratings (above). Everyone is revived and sent back
  after `endDelay`.
- **Deserter**: leaving before the end (the exit, `instanceLeave`, a disconnect) records
  `pvp.deserter` for `deserterMinutes` (15): no battleground or arena queue until then
  (`InstanceEvent.deserter`). It is a queue lock and a timestamp, not an aura.

### The world service

With an `instances` section the world service runs the `InstanceDirector` beside the hub, starts
the shared hosts (`serverCommand` + `--world <file> --instance-host <id>`, restarted like zones),
starts a dedicated host per raid or battleground on demand, and when a host exits releases its
instances' characters (`releasePresences` on `instance:<id>`) and logs them out at the hub.
`/healthz` and `/v1/status` list the hosts, instances (with players) and queues; more endpoints:

- `GET /v1/instances`: hosts (capacity, kinds, instances, players, seconds since the heartbeat),
  instances (id, map, kind, host, addresses, players, group, state, empty since), queues, pops
  waiting, the director's counters.
- `GET /v1/lockouts?owner=`: a character's raid saves; `GET /v1/rating?owner=&bracket=2`.
- `/v1/locate` and `/v1/reconnect` send a character in a running instance there (else to the zone
  it entered from).

`/metrics` has instances by kind and state, players inside, hosts, queue sizes and longest waits, pops and director events (docs/LiveOps.md); `gm.find` reports a player inside an instance (GM tools that move or change players refuse them there). An instance host's `/healthz` (its `healthPort`) lists its instances and players. Logs:
`instance.created` / `started` / `arrived` / `left` / `loggedOut` / `bossKilled` / `matchStarted` /
`matchEnded` / `closed`; zone servers `zone.portal`, `zone.instance.enter`, `zone.instanceReturn`;
the director `instance.creating`, `instance.ticket`, `instance.lockoutRefused`, `queue.joined`,
`queue.pop`, `queue.launched`, `queue.declined`, `pvp.matchEnded` (with the rating changes),
`pvp.deserter`.

### Requests and tools

Players use the social service's request (`SocialRequest`, docs/Gameplay.md "Social services")
with the instance ops: `queueJoin` (text the queue, value the roles, target "Name=roles,…" for the
group), `queueLeave`, `queueStatus`, `groupReadyAnswer` for a pop, `instanceLeave`,
`instanceReset`, `instanceInfo`, `lockoutList`, `lockoutExtend`; `NetSocialClient` has
`joinQueue`, `leaveQueue`, `readyCheck(ready:)`, `leaveInstance`, `resetInstances`,
`extendLockout`, `instanceInfo`, and mirrors the answers in `instance` (`InstancePlayerState`).
`instanceEnter` is the zone server's (a portal), not a client's. MCP: `instance.scene`,
`instance.list`, `instance.lockouts`, `instance.state`, `queue.join`, `queue.state`
([MCPTools.md](https://github.com/acro-game-engine/editor/blob/main/docs/MCPTools.md)).

### Measured

`Scripts/instance-proof.sh` (M5 Mac, debug build, PostgreSQL 16 in Docker): the world service
(hub and director), one zone server (the load-test world without wolves, with a dungeon and a raid
portal 25 m from the spawn), the shared host `shared1` (ports 7900-7949), dedicated hosts for raids
(7950-7969), and 38 bots in one `AcroBots instance-proof` process (the code-made maps of
`InstanceProofContent`; raid `emptyTimeout` 15 s for the run). 100 s from the first connection to PASS:

| What | Result |
|---|---|
| 4 groups of 5, leaders walking into the dungeon portal at once | 4 instances (`proofDungeon-…-1` … `-4`, ports 7900-7903 of the shared host), all 20 inside 4.3-5.4 s after the leaders started walking (the walk itself is ~3.6 s) |
| Isolation | each group saw none of the other 15 players and its own one boss at 450/450; group 1 killed its boss (6.4 s), the other three still saw theirs at 450/450 |
| Raid kill | 5 bots in `proofRaid-…-5` (a dedicated process, port 7950) killed the raid boss in 9.7 s: 5 `instance.lockouts` rows (resets Tuesday 15:00 UTC) and the copy's `instance.state` (`raidBoss` dead) in one transaction |
| The lockout | one saved player in a fresh group of 4: the four got `proofRaid-…-6` (another dedicated process, 7951), the saved one stayed outside with "You are saved to another The Proving Sanctum (…-5, raidBoss killed) until the reset." |
| Saved copy made again | after `…-5` closed (empty 15 s; its process exited), the saved group walked in: `proofRaid-…-5` again (a third dedicated process), 0 raid bosses alive in it |
| Dungeon finder | 5 solo bots (tank, healer, 3 dps): pop 0.4 s after queueing, ready check answered, all in one copy 1.4 s after queueing, roles tank / healer / dps / dps / dps |
| 2v2 arena | 2 groups queued: pop 1.5 s, team 1 won by elimination 6.1 s later, ratings 1500 → 1516 / 1516 / 1484 / 1484 saved as `pvp.rating` rows (games 1, wins 1 / 0), everyone back in the open world 5.6 s later (3 s `endDelay` + the handoff) |
| Director counters | 9 instances created, 4 closed, 42 tickets, 1 boss kill, 1 lockout refusal, 2 pops accepted, 1 match, 4 rating updates, 0 failures |

Tests: `InstanceTests` (EngineTests: the weekly reset, saves expiring and extending, the dungeon
finder's roles and one-premade rule and level ranges, faction battleground teams, the arena rating
window, Elo, enrage and its reset, capture points and score victory, arena elimination, the
director's portals, per-group copies and lockout refusal against a hub, queue rules and deserter,
the world file), `InstanceProofTests` (AcroBotTests: the whole bot proof in one process on a
loopback network with a memory store, ~210 s).

## Load testing (ACRO_NEEDS 34)

Headless network bots, run by the hundred from one machine, against a dedicated server or a
multi-zone world, with a report of the servers' tick time, bandwidth and errors.

| Piece | Where |
|---|---|
| The bot: a real client without rendering (an empty client `World`, `NetZoneClient`, `NetGameplayClient`) | `Bot` (Sources/AcroBotKit/Bot.swift) |
| How a bot gets in | `DirectAuthority` (tokens minted with the server's key, or insecure), `WorldServiceAuthority` (`/v1/dev/token`, `/v1/reconnect`), `LoginAuthority` (the account service: register, create, select) |
| What it does, as data | `BotProfile` (JSON), `BotProfileMix` ("fighter:3,social:1") |
| A playtest played over the network | `BotScript` (a profile's `script`) |
| Many bots in one process | `BotSwarm`, `SwarmMetrics`, `SwarmSample` |
| The runner and the report | `LoadTestRunner`, `LoadReport` (report.json / .md / .html) |
| The server side: content made in code | `LoadTestWorld`, `LoadTestContent`; `GameRunner none --server --avatars --load-world` |
| The executable | `AcroBots load \| swarm \| run \| profile` |
| The script | `Scripts/load-test.sh` (PostgreSQL in Docker, a two-zone world or one server, 300 bots) |

### Running one

```sh
# Everything on this machine (release build, Docker for PostgreSQL): 300 bots against a two-zone world.
Scripts/load-test.sh                                    # BOTS=300 RAMP=60 HOLD=120; MODE=single for one server
# By hand: a server with the load-test world, then the bots.
swift build -c release --product GameRunner && swift build -c release --product AcroBots
.build/release/GameRunner none --server --avatars --load-world --max-clients 400 --relevance 100 --bandwidth 6000
.build/release/AcroBots load --bots 300 --ramp 60 --hold 120 --server 127.0.0.1:7777 --out loadtest/
.build/release/AcroBots run --bots 20 --ramp 5 --hold 30 --server 127.0.0.1:7777     # one process, a summary at the end
.build/release/AcroBots profile fighter                                               # a built-in profile as JSON
```

Targets: `--server host:7777` (with `--token-key` or `ACRO_TOKEN_KEY` the bots mint their own
connect tokens with a `NetTokenIdentity`, as the login service would: development and load tests
only), `--world-service http://host:9090` (a multi-zone world started with `--dev-tokens`: each bot
asks for a token, connects to the zone owning its character and follows handoffs), `--login
https://login.example.com [--password p]` (registers `<name>@bots.invalid`, makes the character,
selects it; the login service must not require e-mail verification for them). `--protocol-version`
is the game's typed-message protocol (1 for `GameRunner none`). Bots are `Botaaa`, `Botaab`, … with
owner keys `character-100000`, … (`BotIdentity`).

### The bots

Each `Bot` holds an empty client `World` the server's replicated entities are applied to (no scene,
no systems; `MeshRenderer`, `CharacterController`, `Skin` and `Animator` aren't decoded:
`Bot.ignoredComponents`), keeps 24 snapshots of history instead of 64, and talks through the
stock gameplay clients, so every request is the typed request a game client sends. It plays
**activities** picked by weight when the last one ends:

- `wander` (random points around where it logged in), `patrol` (the profile's points), `idle`;
- `fight`: walk to a camp, select the nearest mob (`TargetRequest`), cast the profile's abilities
  on their own timers and the global cooldown (`CastRequest`), then **loot** the kill (walk to the
  corpse, `LootRequest.open`, take each item with `InventoryRequest.loot`, the money, close) and
  **equip** gear from the bags (`InventoryRequest.equip`), destroying junk when the backpack fills;
- `quest`: walk to the nearest giver, accept (`QuestRequest`), fight until it is ready, turn it in;
- `crossZone`: walk across `crossZoneX` (the border of a two-zone world: handoffs).

Beside them, **chat** at the profile's rates (say, whisper to another online bot, party, guild;
each line carries its send time so receivers measure delivery), **groups** (invite a bot in view,
accept or decline invites, leave now and then) and **guilds** (the first bot of each 25 founds one
and invites the others, who accept). Dead players get up after 3 s in the load-test world.

```json
{
  "name": "mixed",
  "weights": {"wander": 1, "patrol": 0.5, "fight": 4, "quest": 2, "crossZone": 1, "idle": 0.5},
  "chat": {"sayPerMinute": 1, "whisperPerMinute": 0.5, "groupPerMinute": 1, "guildPerMinute": 0.5},
  "groupChance": 0.3, "acceptGroupChance": 0.9, "guildChance": 0.5, "lootChance": 0.9, "equipChance": 1,
  "abilities": [{"key": "LoadTest/Bolt.ability", "every": 1.75}, {"key": "LoadTest/Nova.ability", "every": 8.25, "area": true}],
  "questID": "ltWolfCull", "questGiver": "Warden", "mobName": "Wolf", "gear": ["ltSword", "ltRing"], "junk": ["ltPelt"],
  "speed": 6, "wanderRadius": 40, "patrol": [[-40, 0], [40, 0]], "crossZoneX": [-150, 150],
  "thinkInterval": 0.25, "activityTimeout": 60
}
```

Missing keys keep these defaults (the load-test world's names); a game's own world needs its
ability keys, quest, giver and mob names. Built-ins: `mixed`, `fighter`, `social`, `explorer`, `idle`.

**Playtests as bot scripts**: a profile with `"script": "walk.playtest.json"` (relative to the
profile; `scriptRepeat`) plays the playtest's steps over the network instead of the activities:
`frames` wait, `action` forward / back / left / right / jump (and w a s d, the arrows) and the
gamepad's left stick move the avatar, `tool` steps that act as a network client in editor network
play (`ability.cast`, `target.set`, `quest.state`, `inventory.equip`, `inventory.move`, `chat.send`,
`group.state`) send the bot's typed requests, with `expect: {ok}` checked against the server's
reply, `assert` checks entity existence and positions in the bot's client world. Editor-only
`net.*` steps are skipped; other assertions are counted as skipped (`scriptFailures`).

### Many per machine

The networking clients are main-actor objects, so a swarm process runs its bots on its main thread
in one 20 Hz loop (`--tick-rate`), and the runner starts one swarm per 40 bots, at most the cores
less two (`--processes`). Per bot there is only its client world and connection state: histograms
live once per process (`SwarmMetrics`), chat keeps 16 lines, components bots don't read are skipped
before decoding (`NetClient.ignoredComponents`; that halved the bots' CPU). Each bot sends its
frame's inputs and requests at once (`NetClient.flush()`), so a reply takes the server's tick plus
one bot frame (~110-125 ms p50 at 20 Hz on both sides).

### The runner and the report

`AcroBots load` starts the swarms with one start time; bot i of n connects at `ramp × i / n`
seconds, everyone stays `hold` seconds after the ramp, then logs off. Every `--sample` seconds (2)
it polls each server's `/healthz` (the zone servers found through the world service's `/healthz`,
or `--health` URLs; `--server host:port` polls `http://host:8080`) and, while loaded, `GET /profile`,
and reads each swarm's sample line. `<out>/report.json` has everything (each server's samples:
clients, players, tick mean / p95 / max of the last 200 ticks, tick rate, overruns, CPU, memory,
bytes in and out, handoffs; the clients' samples: bots playing, bandwidth and snapshots per bot,
RTT and cast-reply p95, errors, disconnects, refusals, the swarms' CPU and memory, their loop time);
`report.md` the summary over the steady part (after the ramp): per server, then per bot, request
latency per message type (cast, target, loot, inventory, quest, chat, social, connect: count,
mean, p50, p95, p99, max, refused), chat delivery per channel, refusals by reason, gameplay counts,
and **what limited it** (ticks over the 50 ms budget, overruns, bots that never played, a swarm
loop falling behind, disconnects, errors); `report.html` the same with charts over time (inline
SVG: tick p95 / max / mean per zone, clients, bandwidth, CPU, latency, errors, the load machine).

### Measured: 300 bots on one Mac (2026-12-02)

`Scripts/load-test.sh` (release build, M5 MacBook Air: 10 cores, 24 GB, load average 10-20 from
other agents' builds at the time), two zones (west x < 0, east x ≥ 0, 1,000 m square), 24 camps of
10 wolves, PostgreSQL 16 in Docker, 300 `mixed` bots in 8 processes, 60 s ramp, 120 s hold. Servers,
bots and the database all on the one machine.

| Zone | Peak players / connections | Tick mean | p95 mean / worst | max | Tick rate | CPU (one core = 100%) | Memory | Out | In | Handoffs out / in |
|---|---|---|---|---|---|---|---|---|---|---|
| east | 172 / 238 | 23.5 ms | 34.5 / 52.5 ms | 112.6 ms | 19.3 | 95% (max 119%) | 265 MB | 14.2 Mbit/s | 1.8 Mbit/s | 264 / 428 |
| west | 179 / 246 | 28.4 ms | 44.0 / 68.9 ms | 113.3 ms | 19.6 | 117% (max 142%) | 294 MB | 13.1 Mbit/s | 2.2 Mbit/s | 428 / 264 |

Phases (east, mean / p95 ms): simulation 2.5 / 3.7, receive 2.0 / 3.0, capture 2.5 / 3.7, relevance
1.5 / 2.1, encode 4.9 / 7.1, send 3.8 / 5.3, other (typed messages, handoffs, the database, the bus)
7.2 / 17.6. Connections include standby connections near the border and the neighbor's link.

| Clients | |
|---|---|
| Bots playing | 300 of 300; 301 connects, 1 reconnect, 687 zone switches, 2 redirects |
| Errors / disconnects | 0 errors; 1 disconnect (kicked by a zone server; the bot reconnected through the world service's `/v1/reconnect`) |
| Per bot | 77.5 kbit/s down, 11.5 kbit/s up, 22.3 snapshots/s; RTT mean 65 ms, p95 82 ms |
| Request latency p50 / p95 / max | cast 125 / 190 / 590 ms (3,724), target 125 / 190 / 594 (2,542), loot 125 / 190 / 594 (2,140), inventory 125 / 190 / 586, quest 125 / 190 / 259, chat 190 / 218 / 598, connect 288 / 381 / 704 |
| Chat delivery mean / p95 | say 172 / 251 ms (733 sent, 15,176 heard), whisper 161 / 218 (400 / 364), party 168 / 240, guild 154 / 174 |
| Gameplay | 1,908 kills, 780 loot windows, 182 items looted, 29 equipped, 193 quests accepted, 18 turned in, 146 groups joined, 58 deaths |
| The load machine | the 8 swarms used 1.3 cores in all (0.44% of a core per bot) and 591 MB (1.9 MB per bot); loop p95 41 ms worst, 1 frame over 50 ms |

The same with one dedicated server (`MODE=single`: all 300 on it, the database, 90 s hold): 300 of
300 playing, 0 errors, 0 disconnects; tick mean 26.1 ms, p95 38.3 ms (worst 80.6 ms at the end of
the ramp, 3 overruns), 19.4 ticks/s, CPU 132% of a core (max 169%), 392 MB, 19.2 Mbit/s out; per
bot 63.7 kbit/s down, RTT p95 82 ms, every request p50 125 ms / p95 190 ms; the swarms 0.9 cores
and 471 MB (0.30% and 1.5 MB per bot). Phases (mean / p95): simulation 6.6 / 15.4, capture 7.4 /
17.4, encode 9.4 / 14.3, send 7.0 / 14.6, other 7.3 / 18.3 ms.

Reports of both runs: docs/reports/load-test-2026-12-02/ (`world-300.*`, `single-300.md`).

What limited it: **the zone servers' tick**, not the bots. Both zones held 20 Hz on average
(19.3-19.6 measured) but their p95 crossed the 50 ms budget at the end of the ramp, when ~180
players, their standbys and ~700 handoffs landed on each (east 52 ms, west 69 ms worst; 4 and 6
overruns), and settled at 25-40 ms during the hold. Each zone server runs one main thread plus the
job system for replication, on a machine where 600 bots' worth of the other zone, the bots, the
database and other agents' compiles competed for the cores; "other" (typed messages, handoffs,
store commits on the tick) is the biggest phase. The bots had headroom: by CPU and memory one load
machine like this could run 1,500-2,000 bots (0.44% of a core and 1.9 MB each) if the servers were
elsewhere.

### The VPS run (the "done when")

On the load machine (a Mac or Linux box), against zone servers and a world service on the VPS
(`--dev-tokens` on the world service, its port 9090 and the zones' health ports reachable from the
load machine; or a single server):

```sh
# On the VPS: the world (see "Multi-zone worlds"); serverCommand ends with
#   "--max-clients", "350", "--bandwidth", "6000", "--load-world", "--load-camps", "24", "--load-map", "800"
GameRunner world run --world world.json --dev-tokens --log-dir logs
# On the load machine:
swift build -c release --product AcroBots
.build/release/AcroBots load --bots 300 --ramp 60 --hold 300 --world-service http://<vps>:9090 --out vps-300/ --label "300 bots, VPS"
# Or one dedicated server on the VPS (ACRO_TOKEN_KEY shared with the load machine):
#   VPS:  GameRunner none --server --avatars --load-world --max-clients 350 --relevance 100 --bandwidth 6000 --health-port 8080
#   here: ACRO_TOKEN_KEY=<key> .build/release/AcroBots load --bots 300 --ramp 60 --hold 300 --server <vps>:7777 --health http://<vps>:8080 --out vps-300/
```

The zone addresses in the world file must be the VPS's public address (bots connect to what the
world service hands out). `vps-300/report.html` has the tick time, bandwidth and errors.

## Rendezvous and relay server (Roadmap 8B)

Session games hosted by a player (or on a dedicated server found through a lobby) need a server
everyone reaches: it holds the lobbies, introduces players for NAT punch-through and relays the
traffic of pairs that can't punch through. It is small, needs no game module, scene or GPU, and
one serves any number of games (a lobby is found by its join code). The protocol and the client
side are in docs/Networking.md, "Lobbies, NAT punch-through and relays".

```sh
GameRunner rendezvous                                # UDP 7790 on :: (IPv4 and IPv6), /healthz on 8091
GameRunner rendezvous --port 7790 --health-port 8091 --log json --relay-rate 524288 --member-timeout 6
curl -s localhost:8091/healthz
# {"hostMigrations":0,"introductions":4,"lobbies":2,"lobbyMembers":5,"port":7790,"registrations":5,
#  "relayDropped":0,"relayedBytes":18233,"relayedPackets":312,"status":"ok","uptimeSeconds":63.2,"version":"…"}
```

`RendezvousHost` (Engine/Server/RendezvousHost.swift) runs a `RendezvousServer` the way
`DedicatedServer` runs a game: `RendezvousHostOptions` from the command line, a poll about every
millisecond (relayed packets shouldn't wait for a tick), the same health endpoint (`GET /healthz`,
503 while stopping), JSON or text log lines (`rendezvous.started`, `rendezvous.stats` every 60 s,
`rendezvous.stopped`) and a graceful stop on SIGTERM / SIGINT. Open UDP 7790 to the internet; keep
the health port private. Relaying costs the server the bandwidth of every relayed pair, so the
relay rate per player (`--relay-rate`, bytes per second) is the knob to watch.

Games point their `PunchTransport` (or a plain `UDPTransport` with `NetLobbyBackend`) at it; the
samples' `lobby8b` demo does with `LOBBY8B_RENDEZVOUS=<host:port>`.

## Not done yet

- Load testing (see "Load testing"): bots of one process share one thread (the networking clients
  are main-actor objects; the runner uses processes for cores, not the job system), and snapshot
  decoding isn't shared between bots (each connection's deltas differ); bots don't predict, run no
  physics, and walk straight lines (no navmesh); the standby connection's traffic near a border
  isn't counted in the bots' bandwidth; the quest and social clients keep every reply by request
  number (grows over very long runs); the login path (`--login`) needs accounts without e-mail
  verification and wasn't run at 300; only UDP (no WebSocket / WebTransport bots); the 300-bot run
  was on one Mac with the servers, not against a VPS.
- Rendezvous server (above): lobbies are kept in memory (a restart drops them); one process, no
  regions or relay allocation; punch-through was tested on loopback only (docs/Networking.md lists
  the rest). The export (`--build-server`) doesn't package it: run `GameRunner rendezvous`.
- Instances (see "Instances"): a shared host ticks its instances one after another on its main
  thread; one UDP port per instance and no WebSocket ports (browsers can't enter instances yet);
  tickets ride the at-most-once bus; the director's registry is in memory (rebuilt from host
  heartbeats after a restart, pending pops lost); a logout inside comes back outside; lockouts per
  map without difficulties, last-write-wins records; greedy matchmaking, plain Elo, one premade per
  party or team; the deserter debuff is a queue lock, honor a base stat.
- Multi-zone worlds: casts at a unit across the border aren't forwarded to its server (refused with
  `otherZone`); NPCs don't hand off (a mob stays its spawn zone's); the partner's cast bars and auras
  aren't mirrored; the stock clients don't predict through the switch (the world keeps showing the
  last snapshots for the ~50-100 ms of a switch; a game's own `NetCharacterPrediction` keeps its
  predicted entities across `takeOver`, but its input sequence numbers start again on the new
  server); one world service per realm (not replicated: if it dies, zones keep running but crashed
  zones aren't restarted or released until it is back); the world service starts local processes
  only (no Docker or remote hosts yet); a zone server's world loads the whole scene (no streaming
  of other regions' static entities); a zone's region is fixed in the world file (no dynamic
  splitting of a crowded zone); the bus is at most once; a standby connection costs the client the
  neighbor's snapshots while it lingers near a border; tested with 2 zones and 2 bots only.
- Windows servers: the transports (`UDPTransport`, the WebSocket and punch-through transports,
  `RendezvousServer`) run on Winsock, but `DedicatedServer` and `RendezvousHost` (the tick loop,
  signals, the health endpoint's sockets, `ServerLog`) are still POSIX-only, so `--server` and
  `GameRunner rendezvous` are macOS and Linux only.
- WebTransport (`--wt-port`) needs ngtcp2 1.x installed on the server (Homebrew; Debian 13's GnuTLS
  build; on Ubuntu 24.04, which ships ngtcp2 0.12, built from source); the export's Dockerfile doesn't
  install it or expose a UDP port for it yet. WebSocket stays the default for browsers.
- Connect tokens are opt-in (a key turns them on) rather than always required; the account service
  (docs/Accounts.md) issues them. Key rotation (two keys at once) isn't supported.
- Scene switching on a server: `context.loadScene` isn't applied (clients would need to follow).
- Textures are still cooked into the server's pack (as imported, not compressed); the server
  just never loads them. A cook mode that leaves them out would make packs smaller.
- No log rotation (Docker's or journald's), no TLS on the health endpoint (which now also serves
  `/metrics` and the world service's signed GM calls: keep it on a private network). Metrics, the GM
  tools, crash reports and telemetry: docs/LiveOps.md.
- Avatars are a stock character (a cube with a `CharacterController`): no prediction on
  GameRunner clients (they show the server's replicated position), no game-defined avatar prefab.
- The stock clients (`NetPlayerGame`, GameRunner `--connect`) make the gameplay clients but have no
  UI for them (no action bar, bags, loot or quest windows): game code drives `gameplay` from its own
  input and UI. Owners without connect tokens (`client-<n>`) change on every reconnect.
- The 24-hour run on a real VPS (see above): only the local equivalent was run.
- Database: one connection per server, used synchronously on the tick (a slow database slows the
  tick; no connection pool or async commits). No read replicas or sharding. Migrations only go
  forward (no down migrations). `sslmode=require` verifies the database's certificate against the
  system's trust roots; there is no option for a private CA or client certificates yet. No backup tooling beyond the notes above. Items on
  the ground and corpse loot aren't stored (a restart loses them). Mail and the guild bank (item 18)
  use the same transactions; there is no auction house. The default wiring loads
  and saves `--avatars` characters; a game with its own player entities calls `world.loadCharacter` /
  `logoutCharacter` itself.
