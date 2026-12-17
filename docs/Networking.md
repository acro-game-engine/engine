# Networking and multiplayer (cards 624, 662, 671, 672; Roadmap 4B)

> Since the repository split, `Editor` runs from [acro-game-engine/editor](https://github.com/acro-game-engine/editor), and `Demo`, `SampleGame`, `Projects/SampleGame` and the web player `WebPlayer` are in [acro-game-engine/samples](https://github.com/acro-game-engine/samples); both depend on this engine (by path, `../engine`). Commands below that use them run there.

Research notes, a recommendation and a phased plan, plus the implementation that backs the measurements
(`Sources/EngineNet/Net`; `NetworkingTests`, `NetConnectionTests`, `NetPredictionTests`, `NetHierarchyTests`, `NetBacklogTests`, `NetSecurityTests`, `EditorNetPlayTests`;
the `net` and `netcharacter` demo scenes; editor network play; `GameRunner --server` / `--connect`).

## What the engine's games need

The engine's demos and samples point at small-team 3D and 2D action games: a character controller
on rigid-body physics (`character`), physics toys and piles (`physics`, `crowd`, `physics2d`),
sprites and HUDs. The multiplayer those games plausibly want, in order of likelihood:

1. **Co-op and small-scale versus, 2-8 players**, over the internet, one player hosting or a
   dedicated server. Players run around a physics world; the shared state is tens to a few
   hundred moving entities.
2. **Couch / LAN play** with the same code path (latency near zero, NAT not an issue).
3. **Fighting- or sports-style games with few entities and frame-exact inputs**, where rollback is
   the genre standard. Possible, not the main target.

Not targets at first: MMOs (interest management at scale, sharding), competitive shooters needing lag
compensation on hit scans (a later layer on top of the same model). Browser clients joined later
over WebSocket (see "Transports: Windows, Web, IPv6" below).

Requirements that follow:

- **Server authority** for anything physical: clients can't be trusted with positions, and
  physics piles diverge as soon as two machines disagree on one contact.
- **Tolerate 50-150 ms latency and a few percent loss** without visible stalls.
- **Bandwidth**: comfortably under 256 kbit/s per client at 30 Hz for a few hundred entities
  (residential uplinks for player hosts).
- **Generic replication** from the ECS: any `Codable` component, opted in per entity, no per-type
  networking code required (hand-tuned encodings optional for hot types).
- **Testable without sockets**: deterministic simulated latency / loss, like the engine's other
  deterministic tests (input injection, fixed steps, job-system determinism).
- **Platforms**: macOS, Linux, Windows (the engine's targets). Consoles later would bring their own
  transport and identity services, which argues for a transport abstraction from day one.

## Models compared

### Client-server with snapshot interpolation (+ client prediction / reconciliation)

The server simulates; clients send inputs and receive snapshots (Quake 3, Source, Overwatch, most
Unity / Unreal games). Remote entities are shown slightly in the past, interpolated between two
received snapshots (`interpolationDelay`, typically 2-3 snapshot intervals). The local player is
*predicted*: the client runs its own character's movement immediately from local input, and when
a snapshot arrives with the server's result for input N, it rewinds the character to that state
and re-applies inputs N+1... (reconciliation).

- Works with any amount of nondeterminism: the server's state is the truth, clients only display.
- Late join and reconnect are free (a full snapshot), and cheating is limited to inputs.
- Cost: bandwidth scales with changed state; remote entities are ~latency + delay behind;
  prediction needs the predicted code (character movement) to be re-runnable from a state, and
  interactions between a predicted player and server-simulated physics (pushing a pile) show
  corrections.

### Deterministic lockstep and rollback

Every peer runs the whole simulation; only inputs are exchanged. *Lockstep* waits for every
input for tick N before simulating N (RTS games). *Rollback* (GGPO) predicts missing remote inputs,
simulates ahead, and when the real input arrives restores a snapshot of tick N and re-simulates
to the present.

- Tiny bandwidth (inputs only), any number of entities, perfect consistency.
- Requires **bit-exact determinism across every machine in a match**, or games silently desync.
- Rollback must re-simulate several ticks per frame: the full world step, physics included, has to
  run maybe 5-8x per frame. `World.snapshot()` / `restore` exist, which helps.
- Hidden information is visible to every client (all state is everywhere); late join needs a state
  transfer anyway.

### Determinism: what this engine has (measured)

The physics engine is bit-deterministic for any job thread count on one machine (`ParallelIslandsTests`,
`JobSystemDeterminismTests`). Across machines, `NetworkingTests/physicsDeterminismFingerprint` hashes
the final poses of 60 mixed bodies after 300 single-threaded steps, plus 16,000 libm results
(`sinf`, `cosf`, `tanf`, `atan2f`, `expf`, `logf`, `powf`, `acosf`):

| Machine | physics hash | libm hash |
|---|---|---|
| macOS 27, arm64 (M5), Swift 6.4.2 | `b322fb9bb60b3002` | `59e232f0651af5e8` |
| Linux arm64 (Ubuntu 24.04 container, glibc), Swift 6.4.2 | `b322fb9bb60b3002` | `7a61f0577e1d597c` |
| Linux x86_64 (same container image, `--platform linux/amd64` under Docker Desktop's emulation), Swift 6.4.2 | `b322fb9bb60b3002` | `dac1e5a4dfeb4cd7` |

What that says:

- The physics step itself is IEEE-reproducible across OSes on arm64: same compiler, same SIMD
  lowering, and the solver only uses `+ - * /` and `sqrt` (correctly rounded everywhere) on the
  hot path.
  It is also identical on x86_64: the same hash on Linux x86_64 as on both arm64 machines (x86_64
  Swift targets SSE2 without FMA, and LLVM doesn't contract `a * b + c` into FMAs on arm64 unless
  asked, so both round every operation the same way). Caveats: the x86_64 run was emulated (the
  emulator implements SSE arithmetic exactly, but a native run and macOS x86_64 weren't tried:
  this Mac has no Rosetta installed), the scene is one 300-step pile, and the hash only covers
  what this test exercises (no character controller, no joints, no 2D physics).
- **libm differs between platforms**: Apple's libm vs glibc on the same arm64 CPU, and glibc
  arm64 vs glibc x86_64 - three different hashes. Anything game code
  computes with `sinf` / `cosf` / `atan2f` / `powf` - rotations from angles (`Quat(angle:axis:)`),
  steering, animation - diverges after one ulp, and chaotic systems (piles) amplify it within
  seconds. Windows' UCRT would be a third implementation.
- The compiler is a third risk: a different Swift version (or optimizer flags, or fused
  multiply-add contraction) may reorder or fuse floating-point operations. Lockstep needs every
  peer on the same build.

So cross-platform lockstep / rollback would need: engine-owned implementations of every
transcendental used by simulation code (or fixed-point math), a pinned toolchain, FMA contraction
explicitly controlled, and a desync detector (hash the world state every N ticks and compare).
That is real work, and it constrains game code forever. Rollback for a fighting-style game *on
one platform* (all peers the same build and architecture) is built: see "Rollback netcode (Roadmap 10C)".

### Relay vs peer-to-peer

- **Dedicated server**: best experience, costs money to run; needs headless server builds (the
  engine runs a `World` without a window already: tests do it).
- **Player-hosted (listen server)**: one player's game is the server. Needs NAT traversal
  (UDP hole punching via a rendezvous server; works for ~80-90% of pairs) and a **relay fallback**
  (TURN-like; the rest), and the host's uplink is the bandwidth limit. Both are built: see
  "Lobbies, NAT punch-through and relays".
- **Pure P2P mesh** is only natural for lockstep / rollback with few players.
- Platform services (Steam Datagram Relay / Steam Networking Sockets, Epic Online Services P2P,
  console services) provide relays, NAT traversal and identity; a transport abstraction lets them
  plug in later without touching replication.

## Transport

All of the models above want **unreliable datagrams** for state plus a little reliable messaging
(chat, RPCs, join / leave):

| Option | Notes |
|---|---|
| UDP + own reliability layer | Universal (BSD sockets on macOS / Linux, Winsock on Windows). Acks, resend of reliable messages, fragmentation and congestion behaviour are ours to write (well-understood: Quake 3, ENet, Gaffer on Games). No encryption unless added (DTLS or a libsodium-style handshake). |
| QUIC with datagrams | Encryption, connection migration and reliable streams + unreliable datagrams (RFC 9221) in one protocol. Apple: Network.framework (`NWConnection` QUIC, datagram flows) on macOS 12+. Linux / Windows: no system QUIC; options are MsQuic (C, MIT; Windows' own QUIC, also builds on Linux / macOS) or quiche / ngtcp2. MsQuic as one vendored dependency on all three platforms is the most portable path. Needs certificates (self-signed per session for player hosts, pinned via the matchmaker). |
| ENet / yojimbo / GameNetworkingSockets | Proven C / C++ game transports with reliability channels; GameNetworkingSockets (BSD-3) adds encryption and Steam's relay protocol. A vendored C++ library like CTextureCodec's. |
| WebRTC data channels | Only if browser clients ever matter. Heavy. |

Recommendation: keep the engine's `NetTransport` protocol (unreliable datagrams, polled), ship
**plain UDP first** (done in the prototype, ~130 lines over POSIX sockets; Winsock is a small `#if`),
add a reliable-message channel and a connection handshake on top (done, card 662), then add an **encrypted transport**
behind the same protocol when anything ships over the internet: MsQuic datagrams or
GameNetworkingSockets, decided by whether Steam relays are wanted.

### Transports: Windows, Web, IPv6 (ACRO_NEEDS item 4)

Every transport is a `NetTransport` (unreliable datagrams, polled), so NetServer, NetClient,
replication and the reliable message channel are unchanged on all of them.

| Transport | Where | Notes |
|---|---|---|
| `UDPTransport` | macOS, Linux, Windows | Non-blocking UDP. `NetSocket.swift` is the only file with socket calls (BSD sockets or Winsock: `WSAStartup`, `ioctlsocket(FIONBIO)`, `SIO_UDP_CONNRESET` off so an ICMP "port unreachable" doesn't fail later receives). Bind `::` (`UDPTransport.dualStack`) for one socket serving IPv6 and IPv4 peers (IPV6_V6ONLY off; IPv4 peers show up unmapped), `::1` / `127.0.0.1` for one family. `peer(host:port:)` takes numeric addresses (`[::1]`, `fe80::1%4`) and host names (getaddrinfo). |
| `WebSocketServerTransport` | server (macOS, Linux, Windows) | A TCP listener in the server's process (dual-stack by default) that upgrades HTTP requests to WebSocket (RFC 6455) and treats each binary message as one datagram. ws://, or wss:// with a `NetTLSCertificate` (PEM chain + key). Caps: `maxConnections` (1024), `handshakeTimeout` (10 s), 1 MB of unsent data per connection (a slower reader is dropped), messages over 1200 bytes ignored, optional `path`. Non-upgrade requests get 400 / 404. Keep-alive pings every `pingInterval` (15 s), `idleTimeout` (45 s). |
| `WebSocketClientTransport` | browsers (WebAssembly), and natively | In a WebAssembly build it is the browser's `WebSocket` through JavaScriptKit (`WebSocketClientTransport+Web.swift`); natively the same protocol over a TCP / TLS socket (tests, tools, desktop clients behind UDP-blocking firewalls). Datagrams sent while connecting are queued (newest 64). `server` is the peer to give `NetClient`. |
| `MultiTransport` | server | Several transports as one, so one `NetServer` takes UDP and WebSocket clients into the same world. Peer ids pack the inner id and the transport index. |

```swift
let udp = try UDPTransport.dualStack(port: 7777)
let web = try WebSocketServerTransport(host: "::", port: 7778,
    certificate: NetTLSCertificate(certificateChainPath: "fullchain.pem", privateKeyPath: "privkey.pem")) // nil: ws://
let server = NetServer(world: world, transport: MultiTransport([udp, web]), security: .connectTokens(validator))
// browser (WebAssembly):
let transport = try WebSocketClientTransport(url: "wss://zone.example.com:7778/")
let client = NetClient(world: world, transport: transport, server: transport.server, security: .connectToken(token))
```

- **Addresses** (`NetAddress.swift`) are parsed, printed (RFC 5952) and turned into `sockaddr_in` /
  `sockaddr_in6` bytes in plain Swift for each platform's layout (`SockaddrLayout.bsd / .linux / .windows`:
  BSD's length byte, AF_INET6 = 30 / 10 / 23), so the Windows layout is unit-tested on macOS too.
- **TLS** (`NetTLS.swift`) uses the system's OpenSSL 1.1+ loaded at run time (`dlopen` / `LoadLibrary`), so
  nothing links it and ws:// servers don't need it: libssl.so.3 / .so.1.1 on Linux, Homebrew's or MacPorts'
  libssl on macOS (never /usr/lib/libssl.dylib, which aborts the process), libssl-3-x64.dll on Windows;
  `ACRO_OPENSSL=/path/to/libssl` overrides. The native client verifies certificates against the system's
  roots unless `verifyCertificate: false`. Browsers need a certificate they trust (Let's Encrypt for a real
  host); a page served over https can only open wss://.
- **WebSocket vs UDP**: WebSocket runs over TCP, so a lost segment stalls everything behind it
  (head-of-line blocking) instead of losing one snapshot; the replication layer's acks and resends
  still work, they just never find anything missing. Fine on good connections, worse than UDP under
  loss. **WebTransport** (HTTP/3 datagrams, unreliable, below) fixes that for browsers that have it. No
  permessage-deflate (snapshots are already zlib-compressed where it pays).
- **Closing** (`NetTransport.closePeer(_:reason:)`, a no-op for datagram transports): when NetServer drops
  a client (`remove`: timeout, kick, the client's goodbye) the WebSocket server sends a close frame with a
  `NetCloseReason` code, waits up to 2 s for the client's answer (or hang-up), closes the TCP / TLS
  connection and frees its state. Codes: 1000 `disconnected` (the client said goodbye), 1001 `server
  shutting down`, 1013 `server full`, 4000 `timed out`, 4001 `kicked`, 4002 `update required` (typed-message
  protocol version mismatch: `NetServer.disconnect(_:close:)`). A NetClient that disconnects or gives up
  closes its WebSocket the same way (`NetClient.disconnect(close:)`). `closeAll(reason:)` + `drain(timeout:)`
  close every connection before a server exits (DedicatedServer's shutdown does). The clients keep the code
  and reason (`closeCode`, `closeReason`).
- **Keep-alive**: the server pings every open connection every `pingInterval` (15 s) and closes one that
  sent nothing, pongs included, for `idleTimeout` (45 s) with 4000; the native client does the same towards
  the server. Browsers answer pings themselves and can't send any, so the web client's idle check is on data
  (`idleTimeout`, 45 s; NetServer sends a keep-alive packet every 0.1 s anyway). NetServer's own 5 s timeout
  still notices a silent client first; the pings find dead TCP connections that never became clients, and
  free the socket instead of holding it until the OS gives up.
- **Checks**: `NetTransportTests` (addresses and layouts, SHA-1 / base64 / handshake / frames, UDP over
  `::1`, a dual-stack server with IPv4 and IPv6 clients, one NetServer with a UDP and a WebSocket client,
  HTTP refusals, wss:// with a self-signed certificate including a rejected untrusted one and a plain client
  on the TLS port; close frames for kicked, timed-out and wrong-version clients, a client's own goodbye,
  `closeAll` + `drain`, keep-alive pings and idle timeouts both ways, `NetServerAddress` parsing). `swift run NetZone check`: a server on UDP + WebSocket and four clients (UDP and
  WebSocket over IPv4 and IPv6 loopback) that must each see the three others walk; Windows CI runs it.
  `Checks/WebNetClient/check.mjs`: the native `NetZone server`, a native UDP client over `[::1]` and the
  WebNetClient wasm in Playwright's Chromium (ws:// over `[::1]`, then wss:// with a self-signed
  certificate) see each other walk. `Checks/WebNetClient/game-check.mjs` does the same for games: a
  GameRunner `--server --avatars`, a game's Web export joining with `?server=` and a GameRunner UDP bot
  (docs/Server.md "Web and native game clients").
- **Tools**: `NetZone server [--udp 7777] [--ws 7778] [--cert chain.pem --key key.pem]`,
  `NetZone client udp://host:7777 | ws://host:7778/ | wss://host:7778/ [--label name] [--expect n] [--insecure]`;
  the web client page takes `?server=wss://...&label=...`. Games: `GameRunner --server` and exported servers
  bind `::` and take WebSocket clients on `--ws-port` (7778 by default; `--cert` / `--key` for wss://,
  `--no-ws` to turn it off) next to UDP in one world (docs/Server.md); `GameRunner --connect` takes
  `host:port` / `[::1]:7777` (UDP) or `ws://` / `wss://` URLs (`--insecure` for self-signed certificates),
  parsed by `NetServerAddress`, whose `clientTransport()` opens the right transport; exported players take
  the same `--connect`, and web builds `?server=wss://host:7778` or the project's
  `runtime.network.serverURL` (`NetPlayerGame`). GameRunner's networked runs are still POSIX-only.

Measured (macOS, loopback, debug builds; since item 3 every client uses a connect token): `NetZone check` converges in 0.6 s (each client sees the others
walk 2 m); the browser and the native client see each other within about a second of connecting, over
ws:// and wss://.

### WebTransport (browsers without head-of-line blocking)

WebTransport gives a browser QUIC DATAGRAM frames (RFC 9221) over an HTTP/3 session: encrypted and
congestion-controlled like the rest of QUIC, but never resent and never ordered, so a lost snapshot is
just lost (the replication layer's acks and baselines handle it, as on UDP) and nothing behind it waits.

| Transport | Where | Notes |
|---|---|---|
| `WebTransportServerTransport` | server (macOS, Linux; Windows untested) | Accepts sessions on a UDP port (`--wt-port`, 7779 by convention); each session is a peer whose datagrams are NetConnection packets. Needs a certificate (`NetTLSCertificate`, TLS 1.3); `certificateHash` is its SHA-256. `path` (nil: any), `maxConnections` (1024), `handshakeTimeout` (10 s), `idleTimeout` (45 s; QUIC's own is 30 s), `stats`, `closeAll` + `drain`. |
| `WebTransportClientTransport` | browsers (WebAssembly), and natively | In a WebAssembly build the browser's `WebTransport` through JavaScriptKit (`new WebTransport(url, {serverCertificateHashes})`, `datagrams.readable` / `.writable`), with a WebSocket fallback (below); natively the same protocol over ngtcp2 (tests, tools; `verifyCertificate` like the WebSocket client, no hash pinning). |

```swift
let wt = try WebTransportServerTransport(host: "::", port: 7779,
    certificate: NetTLSCertificate(certificateChainPath: "fullchain.pem", privateKeyPath: "privkey.pem"))
let server = NetServer(world: world, transport: MultiTransport([udp, web, wt]), security: .connectTokens(validator))
// browser (WebAssembly), falling back to wss:// where WebTransport is missing or blocked:
let (transport, peer) = try NetServerAddress("https://zone.example.com:7779/,wss://zone.example.com:7778/")!.clientTransport()
```

- **Library: ngtcp2 + a crypto helper, loaded at run time.** QUIC is ngtcp2 (C, MIT, the nghttp2
  project's QUIC stack, 1.x) with its TLS 1.3 helper: `libngtcp2_crypto_ossl` (OpenSSL 3.5+'s QUIC API;
  what Homebrew ships) or `libngtcp2_crypto_gnutls` (GnuTLS; what Debian / Ubuntu ship). `Sources/CQuic`
  is a small C layer (one file) that `dlopen`s the helper (`LoadLibrary` on Windows) and finds ngtcp2 and
  the TLS library through it, so nothing links them and the default build needs nothing: without the
  library the transports throw `WebTransportError.unavailable` and `WebTransport.isAvailable` /
  `.unavailableReason` say why (`.libraryDescription`: which one loaded). ngtcp2's headers are vendored
  (MIT, `Sources/CQuic/vendor/ngtcp2`) for the structure layouts only; every structure is passed as its
  first version (`NGTCP2_*_V1`), which every ngtcp2 1.x reads. Where it is looked for: `ACRO_NGTCP2_CRYPTO`
  (a path to either helper), then the OpenSSL helper (Homebrew's `libngtcp2` on macOS: `brew install
  libngtcp2`, which brings OpenSSL 4; MacPorts; `libngtcp2_crypto_ossl.so.0` on Linux;
  `ngtcp2_crypto_ossl.dll` on Windows), then the GnuTLS one (`libngtcp2_crypto_gnutls.so.8`: Debian 13
  `apt install libngtcp2-crypto-gnutls8`, ngtcp2 1.11). Ubuntu 24.04's package is ngtcp2 0.12 (before
  the stable 1.x ABI) and isn't supported: build ngtcp2 1.x there (`./configure --with-gnutls`, GnuTLS
  3.8 is in the distribution) or use Debian 13 / Ubuntu 25.04+. HTTP/3, QPACK and WebTransport are ours
  (`WebTransportProtocol.swift`, ~400 lines of plain Swift): only what a datagram session needs. Why
  this and not the others:
  - **MsQuic** (MIT, Windows' own) has no HTTP/3; it would need the same HTTP/3 layer, plus its own
    TLS backend builds (OpenSSL / quictls / Schannel) and a larger callback-driven API with its own
    threads, against our polled single-threaded transports. No Homebrew or common distribution package.
  - **quiche** (Cloudflare, Rust, BSD-2) has HTTP/3 and datagrams but no WebTransport settings in its C
    API and no distribution packages: everyone would build a Rust crate with BoringSSL.
  - **lsquic** (MIT) has HTTP/3 but only experimental WebTransport, built on BoringSSL; little packaging.
  - **ngtcp2**: packaged (Homebrew, Debian, Fedora, vcpkg), a small C API that fits a polled
    transport (feed packets in, take packets out, no threads), a versioned ABI, and two TLS backends
    we can load (OpenSSL, GnuTLS) depending on what the system packages. nghttp3 (its HTTP/3
    library) isn't used: it can't announce WebTransport's settings, and the session needs only a sliver
    of HTTP/3.
- **The session** (draft-ietf-webtrans-http3-02, what Chromium speaks): after the QUIC handshake (ALPN
  `h3`) each side opens a control stream with SETTINGS (`ENABLE_CONNECT_PROTOCOL`, `H3_DATAGRAM`,
  `ENABLE_WEBTRANSPORT`) and empty QPACK streams (no dynamic table, so header blocks are static-table
  references and literals; incoming Huffman strings are decoded). The browser sends an extended CONNECT
  (`:protocol webtransport`) on a bidirectional stream, the server answers `:status 200` with
  `sec-webtransport-http3-draft: draft02` (or 404 for another `path`, 400 for anything else, 429 for a
  second session on a connection). Datagrams carry the session's quarter stream id (RFC 9297), then the
  NetConnection packet. One session per QUIC connection; WebTransport streams aren't used.
- **Security**: `isChannelSecure` is true, so token rules match wss://: a secure NetServer requires the
  connect token but skips its challenge and second encryption on WebTransport peers (TLS 1.3 encrypts
  and authenticates; QUIC's handshake proves the address). Lost `accepted` packets are answered again
  (the handshake already handles that for UDP). Origins aren't checked; the token is the access control.
- **Closing**: `closePeer` sends WebTransport's WT_CLOSE_SESSION capsule with the `NetCloseReason` code and
  reason and ends the CONNECT stream; the browser's `transport.closed` resolves with `{closeCode, reason}`
  (4001 kicked, 1001 shutting down...), the client keeps them (`closeCode`, `closeReason`), and the QUIC
  connection closes after the peer answers or 1 s. DedicatedServer's shutdown closes every session (1001)
  and drains them like WebSocket connections.
- **Certificates**: browsers need one they trust (Let's Encrypt for a real host; the same files as wss://).
  For local tests a self-signed certificate works by hash, `serverCertificateHashes`, if it is **ECDSA
  (P-256) and valid for at most 14 days**:
  `openssl req -x509 -newkey ec -pkeyopt ec_paramgen_curve:prime256v1 -nodes -keyout key.pem -out cert.pem -days 10 -subj /CN=localhost -addext subjectAltName=DNS:localhost,IP:127.0.0.1`.
  Servers print the hash (`server.started` `wtCertHash`, `/healthz` `webTransportCertificateHash`).
- **URL scheme** (`NetServerAddress`, `--connect`, the web player's `?server=`):
  `https://host:port/path`, optionally `#sha256=<64 hex digits>` (the certificate hash a browser should
  accept; a fragment, so it is never sent) and `,wss://host:port/path` (a WebSocket fallback). E.g.
  `?server=https%3A%2F%2F127.0.0.1%3A7779%2F%23sha256%3D8e21...,wss%3A%2F%2Fhost%3A7778%2F` (URL-encoded).
  The browser client falls back to the WebSocket when the browser has no `WebTransport` (Safari 18 and
  older) or the session fails to open (UDP blocked on the way); natively it falls back only when ngtcp2
  isn't installed. The fallback should be wss:// for a secure server (both count as TLS channels).
- **Packet sizes**: QUIC packets are 1452 bytes from the start (path MTU discovery's ramp-up is off) so a
  full 1200-byte NetConnection packet fits one DATAGRAM frame right after the handshake; a path whose MTU
  is below about 1500 bytes (some tunnels, PPPoE) drops those packets. Chromium lets a page send
  datagrams of up to about 1024 bytes at first (`datagrams.maxDatagramSize`); client packets
  (inputs, acks, the 696-byte token request) are well under that, but a client reliable message near the
  1000-byte limit would be dropped until Chromium's MTU discovery raises it.
- **Checks**: `WebTransportTests` (varints, Huffman, QPACK including Chromium-style blocks, frames,
  capsules, datagrams, URLs and server addresses; then live over `::1` and `127.0.0.1`: sessions,
  datagrams both ways incl. a full 1200-byte packet, close codes both ways, a refused path, an untrusted
  certificate, a NetServer with connect tokens taking a UDP and a WebTransport client, and 300 datagrams
  through a relay dropping 30%: about 70% arrive, in order, the longest gap 45-130 ms). The C layer alone
  (handshake, a stream, 1200-byte datagrams both ways, the close) was also run on Linux in Docker
  (Debian 13, the distribution's ngtcp2 1.11 with GnuTLS) with a small C harness, the same as on macOS. `DedicatedServerTests`
  `webTransportAndUDPClientsShareTheWorld`: `--wt-port` with tokens, both clients see each other's avatar
  walk, `/healthz`, the shutdown close (1001). `Checks/WebNetClient/game-check.mjs` with
  `TRANSPORT=webtransport`: a game's Web export in Playwright's Chromium joins a `GameRunner --server
  --wt-port` over WebTransport by certificate hash (no `--ignore-certificate-errors`), a native UDP bot
  joins the same scene, each sees the other walk; then a second tab joins through a UDP relay dropping
  20% of the packets both ways and must keep getting snapshots (no stall waiting for resends); a SIGTERM
  closes the session with 1001; a tab whose `WebTransport` was deleted (Safari's case) joins over the
  address's `,wss://` fallback. Tests skip the live parts without ngtcp2 or the openssl command.

  Measured (macOS, loopback, debug GameRunner, SampleGame release Web export): the browser joined over
  WebTransport by hash and walked 10-15 m in its first seconds (RTT ~35 ms, as over ws://: the 20 Hz
  tick dominates), the UDP bot saw it walk 89 m in 30 s; through the 20% loss relay the second tab got
  14.5-17 snapshots per second of the server's 20 (every 0.5 s report had new ones) and its avatar kept
  walking; the stop showed "closed (1001 server shutting down)" on the page.

### Encrypted, authenticated connections (ACRO_NEEDS item 3)

`Sources/EngineNet/Net/NetSecurity.swift`, on top of the connection layer; any transport. Modelled
on netcode.io's connect tokens. The cryptography is **swift-crypto** (apple/swift-crypto, Apache-2.0:
CryptoKit on Apple platforms, its vendored BoringSSL elsewhere): ChaCha20-Poly1305, HKDF-SHA256,
HMAC-SHA256. Nothing here implements a primitive.

```swift
// The login service (ACRO_NEEDS item 15, docs/Accounts.md: AcroLoginServer issues these on
// character select) and every game server share one key:
let key = NetKey(hex: environment["ACRO_TOKEN_KEY"]!)!     // 32 bytes, NetKey.random() to make one
// Login service, after authenticating the player (sent to the client over HTTPS):
let token = try NetConnectTokenIssuer(key: key, protocolID: gameProtocolID)
    .issue(clientID: accountID, serverAddresses: ["zone1.example.com:7777"], userData: characterID, validFor: 45)
let bytes = token.encoded()                               // ~830 bytes; NetConnectToken(decoding:) on the client
// Game server: validates tokens itself, no call to the login service.
let validator = NetConnectTokenValidator(key: key, protocolID: gameProtocolID, serverAddresses: ["zone1.example.com:7777"])
let server = NetServer(world: world, transport: udp, security: .connectTokens(validator))
server.connectToken(of: client)?.clientID / .userData     // who it is
// Client:
let client = NetClient(world: world, transport: udp, server: peer, security: .connectToken(token))
// Local development and tests only (logs a warning once per process):
NetServer(world: world, transport: t, security: .insecureDevelopment)
```

**Connect token.** Public part, readable by the client: `"ACROTOK1"`, protocol id, create and
expire time (unix seconds), 1-8 server addresses, a client-to-server and a server-to-client key
(32 bytes each, random per token). Private part, sealed with ChaCha20-Poly1305 under the shared key
with a random 12-byte nonce and authenticated together with `"ACROTOK1"`, the protocol id and the
expire time: client id (u64, the login's account or character id), the server addresses, both
keys, up to 256 bytes of user data, zero-padded to 640 bytes (sealed: 668). A server accepts a
token only if it opens with its key, has its protocol id, hasn't expired and (if the validator has
`serverAddresses`) lists one of its addresses. The client never sees the shared key, so it can't
change or mint tokens.

**Handshake.** The server keeps no state until the client proved it receives at its address and
holds the token's keys:

| Packet | Size | Contents |
|---|---|---|
| `tokenRequest` client → server | 696 B | header, protocol id, expire time, a random salt, the sealed private part |
| `tokenChallenge` server → client | 68 B | sealed with the token's server-to-client key: salt, a random 16-byte server nonce, mac = HMAC-SHA256(server's random key, peer, salt, server nonce, client id, token nonce, 10 s bucket) truncated to 16 bytes |
| `tokenResponse` client → server | 752 B | the request's fields again, plus server nonce and mac sealed with the client-to-server key |
| `accepted` server → client | | the first encrypted packet; the client now has a slot |

The server opens the token again (stateless), checks the mac (this bucket or the one before, in
constant time) and that the challenge wasn't used before (each admits one connection), and creates
the client. A client id that is already connected is refused (`duplicateClients`); a full server
answers `tokenDenied` sealed for the token's holder. Invalid, expired, forged or rate-limited
requests get no answer at all.

**Packets after the handshake.** `header (magic, version 4, kind) | sequence u64 | ciphertext | tag 16`,
24 bytes over plaintext. The key is per connection and direction:
`HKDF-SHA256(token key, salt: salt | server nonce, info: "acro-net c2s" / "s2c")`, so reconnecting with
the same token never reuses a (key, nonce) pair; the nonce is the sequence; the header and the
protocol id are authenticated data. The receiver keeps a 256-packet replay window and drops, without
answering, packets that fail authentication (`forgedPackets`), repeat a sequence (`replayedPackets`)
or are 256 or more behind the newest (`stalePackets`); `NetServer.securityStats` /
`NetClient.securityStats` count them, plus `rejectedTokens`, `expiredTokens`, `rateLimited`,
`rejectedChallenges`, `duplicateClients` and `unexpectedPackets` (the other mode's handshakes: a
secure server logs the first plaintext request it ignores, so a misconfigured client is visible).
Header room is reserved in both modes, so fragments carry 1070 bytes of snapshot instead of 1094.

**TLS channels (wss://, WebTransport).** `NetTransport.isChannelSecure(peer)` (true for wss:// on
`WebSocketServerTransport` and `WebSocketClientTransport` and for every WebTransport session, passed
through by `MultiTransport`): TLS
already encrypts, authenticates and orders the bytes and TCP proves the address, so there a secure
server answers a valid token request with `accepted` directly (no challenge) and packets go without
the second encryption; the token is still required and checked the same way. Peers of the same
server on UDP or ws:// still get the full protocol. A native client with `verifyCertificate: false`
gives up TLS's protection against a man in the middle.

**Platforms.** swift-crypto 5.2: macOS (CryptoKit) and Linux (BoringSSL; built and run, `NetZone
check` and the fuzzer, in `swift:6.4-noble` on arm64). Windows: swift-crypto supports it (BoringSSL);
first compiled by Windows CI after push. On Linux and Windows BoringSSL adds a C library build (under
a minute on a warm Docker here, a few minutes cold). **WebAssembly doesn't link it:** swift-crypto
builds and runs for wasm32-wasi, but its targets carry resource bundles (a privacy manifest added when
the host is a Mac) whose generated accessors import Foundation, which brings ICU's data back into the
module: the release `WebPlayer` went from about 30 MB to 73.4 MB stripped (25.6 MB gzip, ICU linked),
far over `Scripts/wasm-size.sh`'s budgets. So in wasm builds `NetCrypto.isAvailable` is false: tokens
can be held, decoded and sent (`NetConnectToken(hex:)`), not issued or validated, and a browser client
connects to a secure server over **wss://** (TLS plus the token). Over ws:// a browser can only reach an
`.insecureDevelopment` server; a token client on a non-TLS channel without cryptography logs an error
and times out. Checked: `Checks/WebNetClient/check.mjs` (Chromium) runs a ws:// round against an
insecure server and a wss:// round against a token server, the browser using a token from
`NetZone token` and a native UDP client (encrypted) in the same zone.

**Modes in the tree.** New servers choose: `NetZone server` requires tokens (it makes a random key
and prints it unless given `--token-key hex`, or `--insecure-dev`); `NetZone token --token-key hex
[--server url]` prints a token (hex) as a login would; `NetZone check` runs with tokens (UDP and ws://
clients, all encrypted) and the WebNetClient check's wss:// round too. Dedicated servers (`GameRunner --server`, exported
servers) require tokens when a key is configured (`ACRO_TOKEN_KEY` / `--token-key`) and otherwise
run insecure with a loud warning (docs/Server.md, "Connect tokens"); their clients take `--token` /
`?token=`. Insecure (development) mode: the `net` / `netcharacter` demo scenes, editor network play
(in-process loopback), and the existing tests of replication, prediction, messages and gameplay
networking (the security layer is tested on its own). A client denied for a full server gets a
WebSocket close frame (1013) from the server after the denial.

**Tests** (`NetSecurityTests`): token round trip and every rejection (wrong key, protocol, server,
expired, extended expiry, each changed sealed byte, malformed encodings, issuer limits); three token
clients under 10% loss, jitter and duplication exchanging messages and snapshots, with no plaintext
on the wire; a client without a valid token can't connect (no token, wrong key, wrong protocol,
expired, other server, tampered, someone else's sealed part with new keys); modified, replayed and
stale packets dropped and counted exactly while every message still arrives once, in order,
unchanged; no amplification (68-byte challenges for 696-byte requests, nothing for forged tokens)
and the rate limit (20 of 100 answered, then 10 per second), a mac bound to the address, a challenge
admitting once; one connection per client id, server full; TLS channels (token required, no
challenge, no second encryption, other peers of the server still encrypted); and the fuzzer below.

### Fuzzing

`NetDecoderFuzzer` (`Sources/NetZoneKit/NetFuzz.swift`) runs four live server / client pairs over a
lossy `LoopbackNetwork` with real traffic (12 moving replicated entities, inputs, reliable messages
both ways): two with connect tokens, two in insecure development mode so the plaintext decoders
behind the encryption (connection header, acks, reliable messages, client updates, snapshot
fragments, snapshots, zlib) are reachable. Each step injects 200 packets per pair as if from its
peer, a fifth of the server's from strangers: random bytes, or recorded packets mutated (bit
flips, interesting bytes and 32-bit values, truncation, extension, insertion, deletion, another
kind, splices, varint runs); every fourth step 64 mutated connect tokens go through the token
decoder and validator. It fails if a secure pair disconnects (nothing unauthenticated may affect
it), a mutated token validates, or the servers send strangers more bytes than they received; a
crash or hang is the failure it is really after. Insecure pairs may be disconnected by a forged
plaintext packet; they are rebuilt and counted.

- In the test suite: `NetSecurityTests.fuzzOneMillionPackets` (1,000,000 packets and 19,968 tokens, about
  10 s in a debug build).
- Long runs: `Scripts/net-fuzz.sh [seconds] [seed]` (default 24 h) builds `NetZone` in release and runs
  `NetZone fuzz --seconds n --seed n`, logging to `Build/net-fuzz-*.log`.

Measured (MacBook, release, one core, 2026-12-02), no crash, no hang, every check held:

| Run | Packets | Tokens | Secure servers dropped | Secure clients dropped | Insecure rejected | Secure disconnects | Strangers in / servers out |
|---|---|---|---|---|---|---|---|
| 30 min, seed 20261202 | 238.3 M | 4.77 M | 47.6 M (forged 6.3 M, replayed 32.9 M, stale 3.2 M, bad tokens 29 k + expired 138 k, other mode 4.9 M) | 38.8 M | 90.3 M (25,921 insecure pairs rebuilt) | 0 | 4.2 GB / 4.9 MB |
| 30 min, seed 7 (after the TLS-channel change) | 480.0 M | 9.60 M | 95.8 M (forged 12.9 M, replayed 66.2 M, stale 6.6 M) | 78.1 M | 181.8 M | 0 | 8.5 GB / 9.8 MB |

(The second run had the machine to itself.) Of the mutated tokens 1.2 M and 2.3 M still decoded; none
validated. Linux (arm64, Docker, debug): 300 k packets, the same counts' shape, no crash. A 24-hour run
hasn't been done yet: `Scripts/net-fuzz.sh` is the command for it.

## Serialization: snapshots from the ECS

The prototype's approach, which scales to the target sizes:

- Entities opt in with a `Replicated` component listing component names; identity is the
  entity's `EntityID` (already persistent, 128-bit, unique across worlds), so client entities get
  the server's ids and `world.entity(for:)` is the lookup.
- The server captures, per tick, each replicated component **encoded to bytes**: `Transform`
  quantized (below) or exact, types conforming to `NetCustomEncoding` their own way, other
  components through `Codable` with `NetBinaryEncoder` (decoded on the client through
  `ComponentRegistry`). Comparing bytes is the whole change detection.
- **Delta against the last acked state**: the server keeps 64 ticks of history; each client acks
  the newest tick it has; the next snapshot is a delta against that (only changed components, new
  entities in full, removed ids). Lost packets just mean an older baseline. A client that hasn't
  acked anything recent gets a full snapshot.
- Fragmentation into 1200-byte datagrams; a lost fragment loses that snapshot only.

The prototype measured (`snapshotDeltaSize`, 200 entities with Transform + a small Codable
component): full snapshot 18,342 bytes, delta with 10 moved 629 bytes, nothing changed 21 bytes;
the `net` scene's 14 always-moving entities ~870 bytes per snapshot (~210 kbit/s at 30 Hz).

Snapshot efficiency (card 662, phase 3), what is implemented:

- **Quantized Transform** (`NetTransformEncoding.quantized`, the default): position in 1/1024 m
  steps as zigzag varints, rotation smallest-three in 32 bits, scale omitted when one (one float
  when uniform): 12-14 bytes within 500 m (`quantizedTransformPrecision`: error at most 0.83 mm and
  0.19 degrees). In a delta it is sent as **field deltas** against the client's baseline (a mask,
  the changed axes as small varints, the rotation if it changed): 2-8 bytes for a moving, turning
  entity. `.exact` (41 bytes) for what a client predicts.
- **Entity references** are gaps between indices in the baseline's sorted ids (one byte, not 16);
  a component header is one varint (name index and kind).
- **`NetBinaryEncoder` / `NetBinaryDecoder`**: tagged binary Codable (varints, raw floats, sorted
  keys, self-describing so custom `init(from:)`s work); malformed input throws. Keys are still
  spelled out, so small structs only shrink ~20% (a 16-field record 259 B vs 326 B of JSON); hot
  types get a hand-written `NetCustomEncoding` (`CharacterController`: 91 B vs ~330 B).
- **zlib** (`NetServer.compression`: `.fullSnapshots` by default, or `.all`), used only when smaller.
- **Priority and budget**: `NetServer.bandwidthLimit` (snapshot payload bytes per second per
  client); each snapshot carries the changed entities with the highest accumulated
  `Replicated.priority` that fit, the rest wait and gain priority. The server tracks what each
  client actually has (per-client sent states) so deltas stay correct, per entity since card 672
  (see "Budget backlogs" below).

Measured (`NetworkingTests`, macOS arm64; bytes the server sends one client including packet and
fragment headers, 30 Hz, 300 entities each with a rotated Transform and a small component):

| Case | kbit/s (card 662) | kbit/s (card 672) |
|---|---|---|
| Nothing moving (keep-alive cost: empty deltas, headers) | 11.5 | 11.0 |
| 30 of 300 moving and turning | 92 | 91.3 |
| All 300 moving and turning, no budget | 804 | 804 |
| The same with zlib on every snapshot | 367 | 367 |
| All 300 moving, `bandwidthLimit` 30,000 B/s, zlib | 244 (175 entities per snapshot: each updated at least every 57 ms) | 247 (188 per snapshot, every 53 ms) |

The 200-entity full snapshot is now 10,331 bytes (4,814 with zlib, vs 18,342), 10 moved 97 bytes
(vs 629), nothing changed 17. A join of 300 entities is ~35 KB over the first second and a half.
So the 256 kbit/s target holds for a few hundred entities with a typical fraction moving, and when
everything moves the budget keeps it under the target by updating each entity at ~19 Hz instead
of 30. The `net` scene's 14 movers are ~234 bytes per snapshot (~57 kbit/s, was ~210).

### Budget backlogs (card 672)

Deltas were against the newest snapshot the client acknowledged. Under a budget each snapshot
carries only some changes, so the snapshots in flight carry different entities, and only the
acknowledged one's made it into the next baseline: a large backlog drained at about one entity per
round trip, and entities appeared and vanished on the client as snapshots with and without them
were shown. What is implemented (`NetVersionedState.swift`, `Replication.swift`):

- **Versioned states**: every state the server tracks for a client (and the client rebuilds) records,
  per entity, the tick of the snapshot that set its value or removed it (tombstones are kept while
  they can matter: 32 ticks behind the baseline).
- **Acks of every snapshot**: the client acks the newest tick plus a varint field of the 32 before it
  that it doesn't have (one byte when none is missing).
- **Merged baselines**: the next snapshot's baseline is the newest acknowledged state with the
  entities of the other acknowledged snapshots (within 32 ticks) merged where they are newer. The
  snapshot lists the merged ticks that changed something (`NetSnapshot.mergedTicks`); both sides
  merge the same states the same way. Nothing backlogged: nothing to merge, nothing listed.
- **In-flight entities wait**: an entity whose current value went out in a snapshot not yet
  acknowledged comes after everything else and gains no priority until the ack, or until a later ack
  shows that snapshot missing (or ~1.5 RTT pass): then it goes again. Without a budget everything
  changed is still sent every snapshot until acknowledged, as before.
- **Display states on the client**: each received snapshot's world is the newest value of every
  entity among the snapshots received so far (by tick), so an entity from an unacknowledged snapshot
  stays. The server sends an empty entry (the newest-version marker) when a value the client may
  show from an unacknowledged snapshot differs from the current one while the baseline agrees, and
  a removal by id for an entity removed before any snapshot carrying it was acknowledged.
- **Cleanup under a tight budget**: snapshots say whether their state has every entity the server
  replicates (values may lag; the old flag needed nothing deferred), and if not, where the missing
  ones sort among the state's ids (up to 64 positions). The client despawns its own unmatched
  scene entity once no missing entity sorts next to it.
- **Wire**: packet version 3. The baseline is a varint offset and a sections byte follows (merged
  ticks, removals by id, gaps): 2 bytes smaller than the old u32 baseline when no section is used.

Measured (`NetBacklogTests`, 50 ms + 40 ms jitter, 15% loss and 5% duplication each way):

| Case | Before | After |
|---|---|---|
| 36 new entities at 600 B/s (the #671 repro), time until all are on the client | 6.5-6.6 s, ~5,000 frames of entities vanishing | 1.4-1.8 s (30 seeds: 1.47-2.0 s), none |
| 120 new entities at 6,000 B/s | 7.2 s, ~18,600 vanishing | 1.9 s (5,990 B/s sent including headers), none |
| 20 scene entities + 100 new at 600 B/s | not drained after 8 s, the unmatched scene entity never removed | drained after 5.2 s, unmatched entity removed after 1.0 s |
| 40 always-moving entities at 1,500 B/s (every snapshot defers) | the unmatched entity never removed | removed after 1.3 s |
| 200 idle entities, 10% loss: largest delta | 19 B | 17 B |

The bound the test derives: at 600 B/s a snapshot has 20 B, less than one 71-byte new entity, so
each carries the budget's minimum of one: 36 snapshots, 1.2 s, divided by the 0.85 delivery chance,
plus a few round trips for the last losses (< 2.4 s). That minimum of one entity per snapshot is
over such a small budget (about 3.3 kB/s goes out while it drains); at 6,000 B/s the rate is the
budget's (several entities per snapshot, 5,990 B/s sent).

## Zone handoff on the client (ACRO_NEEDS item 16)

A multi-zone world (docs/Server.md "Multi-zone worlds") has no gateway: a client connects directly to
the zone server that owns its character and switches servers at a border. `NetZoneClient`
(EngineNet/Zone) does it for a world, its typed messages and the gameplay clients:

```swift
let zone = NetZoneClient(world: world, client: client, messages: messages)   // messages: the game's NetClientMessages
// each frame, instead of client.update + messages.update:
for event in zone.update(dt: dt) { … }                                      // connected, disconnected, raw messages
zone.sendInput(NetCharacterInput(move: move).encoded())
zone.onSwitch = { newZone in … }
try zone.reconnect(zone: id, addresses: addresses, token: token)            // after the zone server died (the world service's /v1/reconnect)
```

- Near a border the zone server sends a `ZoneStandbyOffer` (a token for the neighbor, marked as a
  standby's: `ZoneTokenMark`, sealed in the token so a client can't forge it). The client opens a
  **standby** `NetClient` to the neighbor with `appliesToWorld = false`: connected, version-checked,
  receiving and acknowledging the neighbor's snapshots (its view from the player's mirror there),
  not applying them. A standby without a fresh offer for 25 s is closed.
- The neighbor commits the handoff and sends `ZoneControl.switchNow` (a raw reliable message, so the
  client finds it among the standby's events before any typed handler) first, then the player's
  assignment and a catch-up of its auras and cast bar. The client switches at once:
  `NetClient.takeOver(from:)` hands the old connection's replicated entities to the standby (both
  servers use the same `EntityID`s for the same entities, so nothing despawns: the scene, the
  player, people on both sides), `NetClientMessages.rebind(to:verified:)` moves every handler (the
  gameplay clients keep their cast bars, auras, cooldowns, chat), and the old connection is
  closed. Events after `switchNow` on the standby are processed as the new connection's.
- A `ZoneRedirect` (a fresh token for another zone: the character is owned there, or there was no
  standby) reconnects with the world kept (a short wait, `stats.redirects`).
- `NetClient` hooks used here and by the server-to-server links: `appliesToWorld`, `acceptsEntity`
  (entities replication may create, change or despawn; refused ones are left alone),
  `ignoredComponents`, `didApply`, `pendingEvents`, `takeOver(from:)`. `NetServer.flush(_:)` sends a
  client's queued reliable messages at once (handoff replies). `NetServiceSignature` signs requests
  between the game's services with the token key.

Prediction: the stock clients show the server's positions; for the 50-100 ms of a switch the world
holds the last snapshots of the old server and then interpolates on the new one. A game predicting
its character (`NetCharacterPrediction`) keeps its `predictedEntities` across `takeOver`; its input
sequence numbers start again on the new server, so it should reset its reconciliation on `onSwitch`.

### Streamed worlds and zones (ACRO_NEEDS item 19)

A scene with a `WorldStreaming` entity (docs/Builders.md "Streamed worlds") streams differently on each side of the connection:

- **Zone servers** don't stream. `GameServer` loads the main level of every cell of the world when the scene loads (`ScenePlayback.worldStreamingMode = .everything`). Relevance stays the server's own grid (`NetServer.relevance`), and cell loading never decides what a client is sent.
- **Clients** stream around their local player only. `NetPlayerGame` sets the streaming source to the predicted avatar's position, so remote players' positions don't pull in cells. Cell content is local scenery. Replicated entities come from the server as before, whatever cells are loaded.
- A **handoff** to another zone server (`NetZoneClient`) doesn't touch streaming. The streamer depends only on the client's world and its avatar's position, not on the connection, so the cells around the border stay loaded while the server changes. This hasn't been tested with a live multi-zone run yet.

## Interest management (ACRO_NEEDS item 2, Roadmap 4B)

`NetServer` sent every replicated entity to every client: fine for 14 movers, impossible for a
zone with hundreds of players and thousands of NPCs. With `NetServer.relevance` set
(`NetRelevanceSettings`; EngineNet/Net/NetRelevance.swift, Replication.swift) each client gets its
own view:

- **Grid and radius.** Every snapshot puts the replicated entities into a uniform grid on the XZ
  plane (`cellSize`, 32 m) by world position, and each client gets those within `radius` (100 m)
  of its **viewpoint**: its player entity (`NetServer.players[client]`; `NetServerMessages.players`
  is the same dictionary) or `NetServer.viewpoints[client]` (a spectator camera). Distance is 3D.
  An entity leaves only past radius × (1 + `hysteresis`, 0.1), so one walking along the edge doesn't
  spawn and despawn every snapshot. A client with neither a player nor a viewpoint gets only the
  entities relevant wherever it is (below).
- **Per-entity overrides** (`Replicated`, every key optional in scene files):
  `relevanceRadius` (a bigger radius for a world boss or siege engine; checked apart from the grid)
  and `alwaysRelevant` (zone-wide objects). Entities without a Transform are relevant to everyone.
  An attachment without its own setting takes its nearest replicated ancestor's, and a relevant
  entity's replicated ancestors are always sent with it, so hierarchies arrive whole.
- **Hooks.** `relevantTo[client]`: entities relevant wherever they are: group and raid members
  on this server, which `NetSocialServer` (item 18) keeps current as groups change. `owners[entity]`: other entities a client
  owns (pets), always relevant to it. **Per-player phasing** (item 12): when the world has `Phase`
  components or quest visibility rules, each client's view (and, without `relevance`, its whole
  state) drops what `world.isVisible(entity, toPlayer: players[client])` refuses, children with
  their phased parent; turning a quest in phases the entity in (a spawn), losing the flag phases
  it out (a despawn). `NetServer.isVisible(client, entity)` is a further game hook: false hides an
  entity whatever its distance. Neither is asked for a client's own entities.
- **Spawn and despawn.** Each client's snapshot is a delta of *its* filtered state against what it
  acknowledged (the per-client versioned baselines of card 672), so entering relevance is a spawn
  (the whole entity) and leaving it a removal, and both survive loss like any change: a lost
  snapshot means the next delta is against an older baseline that still lacks (or has) it. The
  client despawns entities that leave (and, as before, its copies of scene entities the server
  doesn't send it).
- **Update rate by distance** (`bands`): changes of an entity within 30 m go every snapshot (20 Hz
  at the dedicated server's rate), within 60 m at 10 Hz, beyond at 5 Hz. An entity whose band
  isn't due keeps what the client has (the value in flight, or the acknowledged one); entities new
  to the client always go. Empty `bands`: every change every snapshot.
- **Priority and budget.** Under `bandwidthLimit` (snapshot payload bytes per second per client)
  the existing priority accumulator decides what fits: each changed entity gains
  `Replicated.priority` × a distance weight (2 at the viewpoint, 0.5 at the radius) per snapshot
  it waits, the highest go first, and a sent entity starts again from zero, so far entities wait
  longer but never starve (`priorityAccumulatorReachesEveryEntityUnderATightBudget`: 80 movers
  under 1,500 B/s, none waits more than ~1 s). Candidates are sized only until the budget is full.
- **Owner-only components.** A component type that is `ReplicationScoped` with `.owner`
  (`Attributes`, `Inventory`) goes only to the client that owns the entity: its player (or an
  `owners` entry), including their children. Everyone else gets the entity without it, i.e. the
  public subset (`VisibleStats`, `EquipmentVisuals`). This applies with or without `relevance`:
  other players' inventories and stat sheets never leave the server. An owner-only component on
  an entity nobody owns (an NPC's `Attributes`) goes to nobody.
- **Typed events by relevance.** `NetServerMessages.send(_:toClientsRelevantTo: id)` sends to the
  clients that have the entity (acknowledged and shown) or own it (all clients without
  `relevance`); `send(_:relevant:_:)` sends each client a message built from the items relevant to
  it, encoding each distinct subset once. `NetAbilityServer` sends cast bars and aura events to the
  clients the unit is relevant to and combat log lines to the clients relevant to their source or
  target; `NetTargetServer` threat tables and combat state the same way. Cooldowns and inventory
  updates stay owner-only. `NetServer.addRelevanceObserver` reports entities entering a client's
  view (once it acknowledged a snapshot with them and `enterNotificationDelay`, 0.2 s, passed, so
  the client shows them) and leaving it; the ability and target servers use it to catch the client
  up (current auras with their remaining time, a cast in progress, threat tables, combat state).
- **Network debugger.** `NetServer.relevanceStats(for:)` (`NetRelevanceStats`: relevant entities,
  spawns and despawns, entities dropped by the budget and held by their band, snapshot bytes per
  second and in total by component, with entity headers as "(entity)") and
  `relevantEntities(of:)` (each entity with its distance, reason, the components this client gets,
  its band's interval, acknowledged). `NetStatsReport` carries `relevantEntities`,
  `droppedByBudget` and `bytesPerSecondByComponent`, so `net.stats` and the overlays show them; the
  MCP tool `net.relevance {client, viewpoint?, limit?}` lists one client's view during editor
  network play (`net.start {relevanceRadius, bandwidth}` turns it on; clients without a player see
  from the scene's camera unless `viewpoint` sets one). Dedicated servers: `--relevance <m>`
  (`--relevance-cell <m>`), and `client.stats` log lines carry `relevant` and `droppedByBudget`.
- **Cost on the server.** Components are encoded once per snapshot for everyone; an unchanged
  (Equatable-equal) component reuses last snapshot's bytes, and each entity records the tick its
  value last changed, so a client whose baseline has that version skips the entity without
  comparing bytes. `Health` got a compact encoding (14 bytes for a unit with a team instead of
  ~150 through the keyed coder): it is on every unit.

Measured (`NetZone relevance`, `NetRelevanceBenchmark` in NetZoneKit; release build, Apple
silicon, one thread): one process, a `LoopbackNetwork` with 30 ms latency, 300 `NetClient`s (each
with its own world, decoding, applying and acknowledging) and 2,000 NPCs (Transform, Name, Health,
VisibleStats; 60% walking at 2.5 m/s, a few starting and stopping; 5 health changes per tick) on a
1 km map, a third of the players and some NPCs crowded within 40 m of the center (the "busy hub"),
the rest walking the map at 7 m/s; two world bosses with a 250 m radius, an always-relevant zone
object; players replicate Attributes (owner-only) and VisibleStats. 20 Hz snapshots,
`bandwidthLimit` 6,000 B/s, default relevance settings, 5 s of joining then the measured window.
Bytes are what the server sent each client on the wire (packet and fragment headers included).

| Run | Down per client, kbit/s: mean / p95 / max / worst 1 s window | `NetServer.update` per tick | Entities in view per client |
|---|---|---|---|
| 300 clients, 2,000 NPCs | 46.4 / 50.2 / 52.2 / 58.2 | 67 ms mean, 74 ms p95 (quiet machine); 125-165 ms with other builds running | 180 mean, 355 max (hub) |
| The same, 5% loss each way | 46.6 / 50.3 / 51.9 / 57.8 | 137 ms mean (busy machine) | 180 |
| 50 clients, 500 NPCs, 500 m map | 45.9 / 50.0 / 50.7 / 53.7 | 7.3 ms | 104 |
| The same without relevance or budget | 450 / 450 / 450 / 471 | 28.7 ms | 553 (everything) |

No client ever held another player's `Attributes` (checked every second in every client world).
Snapshot bytes per client per second at the end of the 300-client run: Transform 3,238, entity
headers 993, VisibleStats 242, Health 191, Name 80, removals 12.

The bandwidth is the budget's: a hub client has ~350 entities in view, far more changes than
6,000 B/s carries, so the priority accumulator spreads them: about 1,950 changed entities per client per second
wait for a later snapshot, nearest and longest-waiting first. Server time is the whole `NetServer.update` (receive, capture, interest management,
300 deltas, encoding) on one core, over the 50 ms of a 20 Hz tick: the per-client work (about
1.3 µs per client-entity pair, mostly dictionary hashing of `EntityID`s) is independent per
client. Item 6 put it on the job system (below).

### On the job system (ACRO_NEEDS item 6)

`NetServer.sendSnapshot` now runs in four phases (`NetServer.lastTimings`, `NetServerTimings`;
the server profiler reports them, docs/Server.md "Profiling"):

1. **capture**: the replicated state, once for everyone. Since Roadmap 7A the components are
   gathered on the main thread, compared with the last capture and encoded on the job system,
   and merged in entity order (a value pointing at an entity without an id is encoded again on
   the main thread, which gives it one), so the result doesn't depend on the thread count.
2. **relevance**: each client's viewpoint and `relevantTo` entities are looked up on the main
   thread, the grid and radius view of every client is found on the job system
   (`NetServer.jobs`, `JobSystem.shared` by default: `ENGINE_JOB_THREADS` sizes it), then the
   game's hooks (phasing, `isVisible`) run on the main thread.
3. **encode** (job system, one client per job): own entities and parents, spawns and despawns,
   owner-only filtering, distance bands, the delta, the priority accumulator under the budget,
   encoding and compression. Each job touches only its client's state.
4. **send** (main thread, in client order): fragments to the transport, statistics, relevance
   observers.

So the bytes every client gets don't depend on the thread count
(`ServerScaleTests.snapshotsAreTheSameForAnyThreadCount` compares 1 and 4 threads;
`NetRelevanceBenchmark` now gives its entities ids from its seed, so a run is repeatable: with
random ids, ties sorted differently and runs differed by a few tenths of a kbit/s).

The per-pair cost went down too: `EntityID` hashes through a 64-bit mixer instead of SipHash
(`_rawHashValue(seed:)`; every `[EntityID: …]` in the engine benefits) and the budget's size
estimates measure Transform deltas without building them (`transformDeltaSize`; the quantized
transform no longer allocates its position).

Measured (`NetZone relevance`, 300 clients and 2,000 NPCs, 15 s, M5 Mac, load 3-4 from other
agents' builds; bytes per client identical in every run: 45.6 kbit/s mean, 52.9 max):

| `NetServer.update` per tick | mean | p95 | capture | relevance | encode |
|---|---|---|---|---|---|
| Before (one thread) | 63.8 ms | 70.5 ms | | | |
| 1 thread (`ENGINE_JOB_THREADS=1`) | 43.3 ms | 48.7 ms | 5.9 | 1.3 | 35.6 |
| 2 threads | 29.1 ms | 31.4 ms | 5.7 | 1.0 | 21.8 |
| 10 threads (all) | 14.8 ms | 15.7 ms | 6.0 | 0.6 | 7.7 |
| Linux container, `docker run --cpus=2`, 2 threads | 41.7 ms | 53.8 ms | 8.3 | 1.3 | 31.3 |
| Linux container pinned to 2 CPUs (`--cpuset-cpus=0,1`), 2 threads | 42.9 ms | 63.6 ms | 8.7 | 1.5 | 31.8 |

The container runs the 300 client worlds in the same process and on the same two CPUs (they
decode and apply every snapshot between server ticks), so its numbers are pessimistic for the
server; still, its p95 is over the 50 ms tick, so 300 clients and 2,000 NPCs on 2 vCPUs is
borderline (the zone target, 150 / 800, has room: docs/Server.md "Zone scale"). Two
threads don't halve the encode phase (21.8 of 35.6 ms): the main thread drains its share of the
loop and waits for the slowest batch, and hub clients cost far more than the rest. The serial
capture (6 ms) is now the next target.

Tests (`NetRelevanceTests`): spawn and despawn by distance under 10% loss with hysteresis;
owner-only components with and without relevance, a pet's owner moving; always-relevant entities,
a boss's radius and its attachment, group members, own entities and phasing; band rates (60 / 30 /
15 updates in 3 s near / middle / far); the accumulator under a tight budget; typed events to
relevant clients and enter / leave observers; aura catch-up through `NetAbilityServer`; the
compact Health encoding; a small benchmark (24 clients, 240 NPCs) under 64 kbit/s with no
owner-only leak. The full run: `ACRO_NET_BENCH_FULL=1 swift test -c release --filter
NetRelevanceTests/fullBenchmark` or `swift run -c release NetZone relevance`.

Not done: relevance is by distance only (no line of sight, no frustum, no per-team visibility);
the grid is rebuilt every snapshot and is 2D (tall dungeons stack in one cell); the capture's gather and merge are serial (encoding is on the job system, see "On the job system"); who gets what is per component
(`Replicated.fields` sends only some fields, but to every client that gets the component: split a component to hide some of its fields from others, as `Attributes` / `VisibleStats` do); the update
bands are global (no per-entity rate); clients with a copy of the scene despawn the scene
entities the server doesn't send them and get them back as plain replicated entities (only the
replicated components) when they come into view, so a game that streams a world should spawn
relevant entities from prefabs (item 19) or replicate what they need to look right; `relevantTo`
holds group members on this server only (members on another zone server reach party frames as
`GroupMemberStatus` frames through the social hub, not as entities); phasing is asked per client and phased entity every
snapshot, and without `relevance` typed events about a phased entity still go to everyone; typed
events about an entity a client doesn't have yet are skipped until the catch-up, so a combat log
line in that window (under ~0.3 s) is lost; loot, vendor and quest servers address their events
to the clients concerned already (requester, group, offer target); mob behavior (item 13) has
no network messages of its own yet.

## Security basics

- **Never trust the client**: clients send inputs (validated: rates, ranges), never state.
  The server applies them in its simulation.
- **Parse defensively**: every length and count in a packet is bounds-checked; malformed packets
  are dropped, never crash (the prototype's `ByteReader` throws; `snapshotRoundTripAndMalformedInput`
  feeds every truncation). Fuzz the decoders.
- **No amplification**: a server must not answer an unauthenticated datagram with more bytes than
  it received (reflection DDoS). Done: a token request is 696 bytes and its challenge 68; nothing
  without a valid token gets an answer; in insecure development mode requests are padded to 64
  bytes and the challenge is 20 (`handshakeDoesNotAmplifyAndIsRateLimited`,
  `handshakeRejectsBadTokensAndDoesNotAmplify`). The UDP transport itself still adds a table entry
  per sending address.
- **Encryption and authentication**: done (ACRO_NEEDS item 3): connect tokens and ChaCha20-Poly1305
  on every packet, see "Encrypted, authenticated connections" below. On by default: `NetServer`
  takes a `security:` and only `.insecureDevelopment` (logged as a warning) skips it.
- **Rate limits** per address for connection attempts (`handshakeRateLimit`, 10 per second, bursts
  of 20) and a client cap (`maxClients`): done.
- **Don't send hidden state** (other players' inventories, enemies behind walls) when it matters:
  replication filtering per client.
- Game modules are native code: servers should not load modules from clients.

## Recommendation

**Server-authoritative client-server with snapshot interpolation, client-side prediction for the
local player, and a transport abstraction with UDP first and an encrypted transport before
anything ships.** It fits physics-heavy co-op games, works with the engine as it is (no global
determinism requirement), gives late join and reconnect for free, and the same code runs a
listen server, a dedicated server and LAN play. Lockstep / rollback stays an option for
single-platform, few-entity games, after the determinism work listed above.

## Network debugger (Roadmap 4B)

What the network debugger adds to the numbers above (`net.stats`, the overlays, `net.relevance`):
bandwidth per entity, replicated fields marked in the inspector, an editor panel and desync
replay. Tools.md "Network debugger" lists the API; these are the design notes.

- **Bandwidth per entity** (`NetServer.entityBandwidth(for:limit:)`, `NetEntityBandwidth`). The
  per-component accounting (`recordComponentBytes`, estimates from each snapshot's delta before
  compression) now also adds each entity's share: its header (1 byte in a delta, 17 when new, plus
  the component count), its components (a Transform delta at its field-delta size) and its removal.
  Rates are smoothed over about a second like the components' (`NetByteRates`, one per client);
  totals count from when the entity last entered the client's view (a removal forgets it, so
  memory follows the client's view, not every entity ever sent). `relevanceStats(for:)` carries the
  top 10 (`topEntities`), `statsReport(for:)` the top 5 (and a "top" overlay line), and
  `relevantEntities(of:)` each entity's rate. Cost: one dictionary update per changed entity per
  client per snapshot, next to the per-component one already there.
- **Replicated fields** (`Replicated.fields`, component name to top-level field names). The server
  encodes the component as before (so the Equatable cache and change detection are unchanged),
  then keeps only those keys of the binary Codable map and prefixes `NetComponentCoder.partialMarker`
  (0xF0: binary Codable values start with a tag below 16, so a partial value can't be mistaken for a
  whole one, and no packet version change is needed). The client merges the sent fields into its
  own value (the scene's, when it loaded the same scene) and decodes the merged map; an entity
  replication spawned decodes from the sent fields alone, so the type's `init(from:)` needs defaults
  for the rest (`decodeIfPresent`). Transform and `NetCustomEncoding` components always go whole.
  The test component `NetDebug4BStats` (two ints and a 37-character string) with `fields: ["hp"]`
  is 9 bytes instead of 60. In scene files it is the Replicated component's
  `fields` key, written only when set; the inspector's Replication section and `net.replicate` edit
  it.
- **Desync replay** (`NetDesyncRecorder`, `NetDesyncReport`; NetDesync.swift). The server records
  its capture (the bytes it encodes anyway: no extra work but storing the dictionary) per snapshot
  tick. A client records each time the world shows a new tick: every component it was sent for
  each entity it shows, read back from its world and encoded the same way (the same fields of a
  partial component, `Entity` references as ids, the parent as `$parent`, a component the world
  lacks as empty). Transforms are recorded as replicated at that tick, since the world's is
  interpolated between ticks; components the client predicts or ignores are left out. The report
  pairs frames by tick and compares an FNV-1a world hash, the server's restricted to the client's
  entities and the components it was sent (so relevance and owner-only components aren't
  desyncs); for a frame that differs it compares value by value. A client value the server had at
  one of the `lagFrames` (30) ticks before isn't a divergence but "behind" (`laggingValues`): under
  a budget or a distance band the client's value at a tick can be an older one. The first other
  difference is the divergence, with both values as text (the binary Codable map shown JSON-like,
  Transforms as position / rotation / scale), the fields that differ, everything else differing at
  that tick (20 at most) and both sides over three ticks either way.

  What it finds: a client-side system or script changing a replicated component (replication only
  applies a component when its bytes change, so the client's value stays wrong until the server
  changes it), a component removed on the client, a hierarchy that differs, entity references the
  client can't resolve, and decode or merge bugs. Measured (`NetworkingTests`): 12 entities moving
  under 50 ms + 20 ms jitter, 10% loss and 2% duplication stay in sync over 2 s (100+ frames
  compared); a client-side change to one entity's `hp` is reported within a few ticks of the change, named, with `fields: ["hp"]`, and nothing else; 60 entities moving every
  frame under a 3,000 B/s budget are in sync with `lagFrames: 60` (many values behind).
- **Editor** (`EditorNetPlay.swift`, `EditorNetCommands.swift`, `NetworkDebuggerPanel.swift`,
  `InspectorReplicationSection.swift`): the Network panel, `net.bandwidth`, `net.desync.start` /
  `.stop` / `.report`, `net.replicate`; see Tools.md.

Not done: desync replay compares replicated components only (not a client's simulation state, such
as physics bodies it steps itself), one client at a time in the editor, and doesn't follow a client
through a zone handoff; predicted components are skipped rather than compared by input sequence
(prediction has its own correction stats); frames are kept whole in memory (1,800 by default: fine
for an editor session, too much for a large zone server: record in short windows); the per-entity
numbers are estimates before compression, like the per-component ones; `Replicated.fields` picks
top-level fields only (no nested paths) and sends the picked fields whenever any of them changes
(no per-field deltas); dedicated servers have no desync endpoint yet.

## The implementation (Sources/EngineNet/Net)

- `NetTransport` (unreliable datagrams, polled), `LoopbackNetwork` / `LoopbackTransport`
  (in-process, deterministic latency, jitter, loss and duplication on a caller-driven clock),
  `UDPTransport` (non-blocking UDP over BSD sockets or Winsock, IPv4 and IPv6; see "Transports: Windows,
  Web, IPv6"), `WebSocketServerTransport` / `WebSocketClientTransport`, `MultiTransport`.
- `Replicated` component, `NetWorldState`, `NetSnapshot` (delta + wire format), `NetComponentCoder`.
- `NetServer`: snapshot capture at `sendInterval` (30 Hz), 64-tick history, per-client acked
  baseline, fragmentation. `NetClient`: handshake, reassembly, baseline
  rebuild, acks, render clock `interpolationDelay` behind the newest snapshot (steered gently, no
  extrapolation), Transform interpolation (lerp / slerp), spawn / despawn / component add and
  remove by `EntityID`, deterministic apply order.
- The `net` demo scene: 14 movers on the server (left); the client's replica (right) over 100 ms
  one-way latency and 5% loss each way, with the server's current positions as ghosts.
- Tests (`NetworkingTests`): replication converges under 10% loss, jitter and duplication with
  moves, despawns, a late spawn and component changes and removals; interpolation under 100 ms +
  5% loss is exact for linear motion (error < 1 mm, no starved frames, per-frame steps within 25%
  of the true speed); delta sizes; wire format round trip and every truncation rejected;
  fragmented 300-entity snapshots under loss; UDP on localhost; the determinism fingerprint.

Card 662 (phases 1-3) added:

- **Connection layer** (`NetConnection.swift`): the handshake above, `NetClientID`s (1, 2, ... never
  reused), `maxClients` (denied: `serverFull`), keep-alives after `keepAliveInterval` (0.1 s) of
  silence, `timeout` / `connectTimeout`, `disconnect()` on either side (sent three times), events
  (`pollEvents`: connected, disconnected with a reason, messages). Every connected packet has a
  16-bit sequence, an ack of the newest packet received plus a 32-bit field of the ones before it
  and how long the ack was held, the reliable channel's cumulative ack, and due reliable messages:
  acks ride on snapshots and input packets. Reliable messages (`send(message:)`, up to 1000 bytes)
  are numbered, resent every 1.25 RTT until acked, delivered once and in order. `connectionStats`:
  smoothed RTT (ack hold time subtracted), loss over the last 128 packets whose fate is known,
  packets / bytes. Measured (`rttAndLossEstimates`): 60 ms each way + 10% loss reads as RTT 133 ms
  (the 30 Hz / 60 Hz packet cadence adds a little) and loss 9.4% on both sides; 300 messages each
  way with sizes 3-302 B arrive once and in order under 20% loss, 40 ms jitter and 10% duplication.
- **Inputs and prediction** (`NetPrediction.swift`): `NetClient.sendInput(bytes)` numbers inputs
  and resends the newest `inputsPerPacket` (16) unacked ones in every packet; `NetServer.takeInputs`
  hands them out in order (gaps skipped) for the game's fixed tick; each snapshot carries the newest
  input applied. `NetCharacterInput` (move velocity + jump, 5 bytes, 1 mm/s),
  `PhysicsWorld.applyCharacterInput` on the server, `NetCharacterPrediction` on the client (replicate
  the character with `Replicated(components: [Transform, CharacterController], transform: .exact)`):
  predict with `PhysicsWorld.predictCharacter` (the controller step without pushes or the kinematic
  move, additive to `CharacterController`), and on each new snapshot rewind to its state, drop the
  applied inputs and replay the rest; a correction is blended out of the display over 0.1 s.
  Measured (`NetPredictionTests`): two players at 100 ms each way + 20 ms jitter + 5% loss walking
  over stairs and jumping: about 320 reconciliations each, ~14 inputs replayed per
  reconciliation, **zero corrections, error exactly 0** (same static collision world on both
  sides, bit-identical step), the prediction running up to 1.0 m ahead of the server's current
  position (the latency it hides). A server-side 1.5 m knock-back the client can't predict is
  corrected on the next snapshot (error 1.5 m) and blended out; with 30% loss client-to-server
  every input still arrives, in order.
- **Snapshot efficiency**: see "Serialization" above.
- Demo: `netcharacter` (scene 37), two players with predicted characters over the link above.

Card 671 (phases 4 and 6) added:

- **Hierarchy** (`NetEntityMapping.swift`, `Replication.swift`): every replicated entity's parent travels as
  the pseudo-component `NetHierarchy.parentKey` (`"$parent"`, the parent's 16-byte `EntityID`), so it is
  delta-encoded like a component: 18 bytes per link in a full snapshot, nothing in a delta until it changes
  (`hierarchyCost`: 200 entities as 100 roots with a child each cost 1,808 bytes more in full than 200
  roots, the same 19 bytes when idle, and moving the 100 roots costs 729 bytes instead of 1,430 for
  moving 200 flat entities). Transforms stay local. The client spawns every entity of the state first,
  then attaches each to its parent, so a child listed before its parent (ids sort that way) is fine; a
  parent the client doesn't have (not replicated, or not arrived) leaves the child a root until it
  arrives (`NetClient.unresolvedParents`); swaps that would make a cycle in between (A under B and B under
  A in one tick) are retried after the other move; replicated children of a despawned entity that are
  still in the state are detached first. Under a byte budget, a parent new to the client goes in the
  same snapshot as the children that refer to it (over budget if need be): with ~1 entity per snapshot,
  12 new three-level subtrees arrive with no frame where a child waits for its parent (without that rule
  the hierarchy hadn't converged after 6 s at 15% loss, see below). Sibling order isn't replicated.
- **Entity references:** while the server encodes a replicated component, every `Entity` in it (fields,
  optionals, arrays) is written as its target's `EntityID` (through `NetBinaryEncoder.userInfo`, which
  `Entity`'s Codable conformance reads); the client decodes it to its entity with that id, or
  `Entity.invalid` while the target hasn't arrived, remembers what each id resolved to, and decodes the
  component again when that changes, so a reference resolves the frame its target arrives and goes stale
  when the target is despawned. `EntityRef` already names its target by id and resolves through
  `World.resolve`.
- **Scene entities matched by id:** a client that loaded the same scene (or built the same world with
  the same ids) already has the server's replicated entities; they are updated in place (their handles
  and non-replicated components kept) instead of spawned again. Replicated entities the client has but
  the server's state lacks (removed before the client joined) are despawned once a snapshot shows the
  server lacks them (`despawnsUnmatchedEntities`; since card 672 this works under a budget that always
  defers something, see "Budget backlogs").
- Tests (`NetHierarchyTests`, 15% loss, 40 ms jitter, 5% duplication): children before parents, a 90°
  turned parent moving its subtree (positions within 1 cm), reparenting with a swap, parents despawned
  with and without their children, unresolved parents and the budget rule, `Entity` / `[Entity]` /
  `Entity?` / `EntityRef` fields resolving late and going stale, the same scene loaded on both sides.
- **Stats** (`NetStats.swift`): `NetClient.statsReport(prediction:)` and `NetServer.statsReport(for:)` give
  a `NetStatsReport`: RTT, loss, bytes per second in / out over the last second (`NetRateMeter`) and in
  total, packets, snapshots, the last snapshot's size and deferred entities (server), the interpolation
  delay, what is buffered (time and snapshots) and starved frames (client), replicated entities and
  unresolved parents, and with a prediction its reconciliations and corrections. `overlayLines` formats
  it; `Engine.debugOverlayLines` puts any lines under the debug overlay's frame stats.
- **Editor network play** (`EditorNetPlay.swift`, `EditorNetCommands.swift`): `net.start {clients}` makes
  the scene's world the server and N client worlds copies of the scene as play started, on a
  `LoopbackNetwork`; the Game View shows the server or a client (`net.view`), the scene view the server;
  `net.setConditions` per client and direction; `net.stats`; the viewport's overlay (`net.overlay`);
  the toolbar's Network menu. Clients only display (game input and systems run on the server).
- **`GameRunner --server` / `--connect`** (`Sources/GameRunner/NetRun.swift`, GameModule ABI 1.3
  `networkedWorld`): a game module headless as a UDP server, and clients with a window (or `--headless`).
  Since ACRO_NEEDS item 1 the server side is a `DedicatedServer` (docs/Server.md): a fixed 20 Hz
  tick, `GET /healthz`, JSON logs, graceful shutdown on SIGTERM, `--avatars`, the module's typed
  messages (`GameModule.netMessages`, ABI 1.6), and an exported Linux server with a Docker image
  (`Editor --build-server`, `game.buildServer`).

Measured (phase 6):

| Setup | Result |
|---|---|
| `GameRunner SampleGame --server` + `--connect 127.0.0.1` (UDP, same Mac, debug) | 6 moving props: snapshots 61-67 B, 22.9 kbit/s to the client, 6.5 kbit/s back, RTT 16-22 ms (60 Hz cadence), 0% loss, buffer ~100 ms (3-4 snapshots), 0 starved frames; the client's world has the 9 entities `networkedWorld` builds (6 matched replicas), none duplicated |
| Editor, starter scene + a spinner with two arms (11 entities), client 1 at 60 ms + 10 ms jitter + 2% loss, client 2 at 150 ms + 40 ms jitter + 8% loss | RTT 165 ms and 373 ms (both ends agree within 5 ms), measured loss 1.6-2.3% and 7-9%, ~15 kbit/s to each client, 38-byte snapshots, buffer 89-131 ms; the slow client starved 7-11 frames in 30 s (its jitter is close to the 100 ms buffer) |
| `EditorNetPlayTests` (2 clients, one at 150 ms + 20 ms jitter + 10% loss, 300 frames) | fast client RTT < 60 ms, slow 300-420 ms, loss > 2%, > 1 kB/s, > 100 snapshots |

A finding from the budget work (phase 3): deltas were always against the newest acknowledged state,
so when a budget allowed only about one entity per snapshot and the round trip spanned several
snapshots, a large backlog progressed about one entity per acknowledgement round (36 new entities at
600 B/s and 15% loss took 6.5 s). Fixed by card 672: 1.4-1.8 s, see "Budget backlogs" above.

Who a component is for: a component type can conform to `ReplicationScoped` and say its
`replicationAudience` (`.everyone` or `.owner`; `Replicated.audience(ofComponent:)` reads it).
Since ACRO_NEEDS item 2 the server sends `.owner` components only to the client that owns the
entity (`NetServer.players` / `owners`), see "Interest management". `Attributes` (a player's full
stat sheet and modifiers) and `Inventory` are `.owner`, `VisibleStats` (health and power others
see) and `EquipmentVisuals` `.everyone`; see [Gameplay.md](Gameplay.md).

Not done yet: sibling order in replicated hierarchies, client input in editor network play
and GameRunner clients (they only display; a game sends its own input commands),
clock sync
beyond the interpolation clock, prediction of anything but a `CharacterController` (and of a
character on moving platforms or blocked by other players: those show up as corrections; the
replicated controller doesn't carry `groundBody`), lag compensation. The server applies a
client's inputs only as they arrive (up to `max` per tick), so a client that stops sending stops
moving: fine for co-op, a speed / freeze exploit to bound in versus games.

## Typed gameplay messages (`NetMessage`, Sources/EngineNet/Net/NetMessages.swift)

Requests from clients (cast an ability, loot, accept a quest, chat) and events from the server
(combat log lines, quest updates, loot rolls, a guild roster) as Codable types over the reliable
ordered channel, instead of raw byte arrays.

```swift
struct CastRequest: NetMessage {          // id: FNV-1a of "CastRequest"
    var ability: UInt32
    var target: EntityID?
    var aim: SIMD3<Float>
}
struct CombatLog: NetMessage { var source: UInt32; var amount: Int32 }

// Server: one function per request type. Throw to reject (counted, logged, `onProblem`).
let messages = NetServerMessages(server: server, protocolVersion: 3)
messages.on(CastRequest.self, rateLimit: NetRateLimit(perSecond: 5, burst: 10)) { request, context in
    guard let caster = context.player, spells.knows(request.ability, caster) else {
        throw NetMessageRejected("unknown ability")
    }
    context.reply(CombatLog(source: context.client.value, amount: 120))   // to the sender
}
// every frame, instead of server.pollEvents():
for event in messages.update(time: now) { … }                // .connected only after the version check
messages.broadcast(QuestUpdate(…))                           // or send(_:to: client) / send(_:to: [clients])

// Client
let messages = NetClientMessages(client: client, protocolVersion: 3)
messages.on(CombatLog.self) { log in combatLog.append(log) }
messages.send(CastRequest(ability: 12, target: nil, aim: aim))
for event in messages.update() { … }                         // instead of client.pollEvents()
if let update = messages.updateRequired { showDialog(update.reason) }
```

A request can also carry its handler (`struct Chat: NetRequest { func handle(_ context:) throws }`),
registered with `messages.register(Chat.self)`.

- **Ids:** `netID` defaults to the 32-bit FNV-1a hash of `netName` (the type's name); declare
  either to keep a renamed type compatible. Two names with one id are refused at registration
  (logged, `registrationConflicts`).
- **Encoding:** `NetCompactEncoder` by default: positional binary Codable, no keys, varint integers
  (zigzag for signed), raw floats, length-prefixed strings and arrays, a presence byte per optional,
  dictionaries as pairs; enum cases with associated values write their case name. It relies on
  `init(from:)` reading fields in the order `encode(to:)` wrote them (true for synthesized Codable);
  a type with a hand-written order-independent `init(from:)` sets `netEncoding = .keyed` (the
  self-describing `NetBinaryEncoder`). Sizes measured in `NetMessagesTests.compactIsSmallerThanJSON`:

  | Message | Compact | Keyed binary | JSON (sorted keys) |
  |---|---|---|---|
  | `CastRequest` (UInt32 ability, UInt64? target, SIMD3<Float> aim) | 21 B | 47 B | 53 B |
  | `CombatLog` (two UInt32s, a String enum, Int32) | 10 B | 42 B | 55 B |
  | Guild roster, 20 members (name, level, rank, optional note, online) | 323 B | 923 B | 1,238 B |

- **Framing:** each frame is one reliable message starting with `0xA7` and a kind byte (`hello`,
  `welcome`, `updateRequired`, `single`, `chunkFirst`, `chunkMore`): 6 bytes of overhead for a
  message that fits in one frame. Plain `send(message:)` byte arrays still work beside it
  (`passesRawMessages`).
- **Chunking:** a payload over 994 bytes goes as a `chunkFirst` with its total size and
  `chunkMore` frames of up to 998 bytes, queued together (so a peer reassembles at most one at a
  time). Caps: `maxMessageSize` 64 KB for what clients send, 1 MB for what the server sends;
  over the cap the message is refused at its first frame and its other frames dropped quietly.
  A message not completed within `chunkTimeout` (10 s server, 30 s client) is dropped. A send that
  wouldn't fit in the reliable queue (1024 messages) fails instead of half-sending. Measured: a 48 KB roster (1,000 members, 49 frames) arrives both ways in 1.5 s at 40 ms + 20 ms jitter, 10% loss and 5% duplication; the reliable channel moves about one 1000-byte frame per packet, so throughput is roughly one frame per update per direction (60 KB/s at 60 Hz).
- **Version check:** the client's first frame is `hello` with its `protocolVersion`. A match gets
  `welcome` and the game sees `.connected` on both sides; a mismatch gets `updateRequired` with
  `updateRequiredText` ("Update required: the server runs protocol version 4, this client has 3.
  Please update the game."), and the client is disconnected; it never shows up as connected on
  either side, and `NetClientMessages.updateRequired` holds the versions and text. A client that
  sends no `hello` within `helloTimeout` (5 s) is kicked.
- **Rejection:** malformed frames or payloads, unknown ids, oversized messages, messages before
  the version check, rate-limited ones and handler rejections are dropped and counted
  (`stats`, `statsByClient`, `onProblem`), and logged at the 1st, 10th, 100th… of each kind (so a
  flood doesn't flood the log). `kickAfterProblems` (1000) disconnects a client that keeps at it.
- **Rate limits:** a token bucket per client and message type, `NetRateLimit(perSecond:burst:)`
  per type or `defaultRateLimit` (20/s, burst 40); `.unlimited` opts a type out. A chunked message
  counts once.
- Tests (`NetMessagesTests`): every Codable shape round trips and every truncation throws;
  requests with the sender's id, replies, sends to one / a set / all but one under 5% loss;
  keyed encoding and raw messages beside typed ones; a 48 KB message chunked under loss and one over
  the cap refused; an unfinished chunked message timing out; a version mismatch (`updateRequired`,
  never connected); per-client, per-type rate limits and refill; unknown ids, early messages and
  the hello timeout; a fuzz of 100,000 random frames into each side (noise, valid headers with
  random payloads, mutated and truncated valid messages, random chunk frames) plus 50,000 random
  decodes: no trap, 4,021 accepted by chance, 72,651 malformed / 18,415 unknown / 8 oversized on the
  server, and the connection still works after (1.4 s in a debug build).
- Game modules register handlers with `GameModule.netMessages(protocolVersion:server:client:)`
  (ABI 1.6): the dedicated server (`GameRunner --server`, exported servers; docs/Server.md) and
  GameRunner clients create `NetServerMessages` / `NetClientMessages` with that version and pass
  them to the module (`DedicatedServerTests.moduleRegisteredRequestIsHandledByTheHeadlessServer`).
  Editor network play (`net.start`) does the same: a `NetServerMessages` on its server and a
  `NetClientMessages` on each client, with the loaded module's version and handlers.
- Not done: no Visual Script nodes for sending or handling messages;
  no auto-registration by scanning the game target (registration is one line per type); no
  per-message priority or a separate channel, so a big chunked message delays later messages
  (head-of-line blocking on the one reliable channel); no unreliable typed messages; no
  compression of large payloads; the version check is one number (no feature negotiation or
  schema hash, so forgetting to bump it after changing a message shows up as malformed
  messages); typed messages aren't in `net.stats` or the stats overlay.

Events about a world entity go to the clients it is relevant to:
`messages.send(event, toClientsRelevantTo: entityID)` (everyone without `NetServer.relevance`), and
`messages.send(items, relevant:) { subset in Event(...) }` for batches (see "Interest
management").

Abilities use them (EngineNet/Net/AbilityNet.swift, [Gameplay.md](Gameplay.md#networking)):
`NetAbilityServer` handles `CastRequest` / `CastCancelRequest` and sends `CastReply`,
`CastBarEvent`, `AuraEvent`, `CooldownEvent` and `CombatLogEvent`; `NetAbilityClient` predicts
the cast start and global cooldown at the press and rolls back casts the server refuses.

Inventories use them too (EngineNet/Net/InventoryNet.swift, [Gameplay.md](Gameplay.md#networking-1)):
`NetInventoryServer` handles `InventoryRequest` (move, split, equip, unequip, destroy, use, sort,
drop, loot; request numbers must increase, so replays are refused) and sends `InventoryReply` and,
to the owner only, `InventoryUpdate` (changed slots or the whole inventory); `NetInventoryClient`
keeps the mirror and predicts nothing.

Quests too (EngineNet/Net/QuestNet.swift, [Gameplay.md](Gameplay.md#networking-4)): `NetQuestServer`
handles `QuestRequest` (accept, abandon, turnIn with a reward choice, share, interact) and sends
`QuestReply`, `QuestOffer` to group members, and to the owner only `QuestLogUpdate`. Phased
entities (`Phase`) are dropped from each client's snapshots with `world.isVisible(entity,
toPlayer:)` for its player (see "Interest management").

Social services too (EngineNet/Net/SocialNet.swift, [Gameplay.md](Gameplay.md#social-services-chat-friends-groups-guilds-mail-acro_needs-18)):
`NetSocialServer` handles `ChatSend`, `SocialRequest` (friends, ignores, groups, guilds, channels:
a `SocialOp`), `MailRequest` and `GuildBankRequest`, replies `SocialReply`, and sends each client
what the social hub sent its character as `SocialUpdate` (chat lines, lists, group and its members'
frames, guild roster, channels, invitations, mute, new mail), plus `MailboxUpdate` and
`GuildBankWindow`. It is an adapter over the world's `SocialNode`, which reaches the hub through a
`SocialBus` (a hub of the server's own, or one shared by several zone servers; the seam item 16's
cross-process bus plugs into). It feeds `NetServer.relevantTo` with each client's group members.

The world's clock uses them too (EngineNet/Net/TimeOfDayNet.swift, ACRO_NEEDS 23): `NetTimeOfDayServer`
advances the server world's `TimeOfDay` and sends `TimeOfDayMessage` (about 40 bytes) to each client when it
is verified, to everyone every 5 s and at once when the clock jumps (the hour set by hand, a new speed or day
length); `NetTimeOfDayClient` keeps advancing the client's clock and eases it toward the server's state plus
the time since it arrived and half the round trip (snapping beyond half an hour), giving a client world
without a `TimeOfDay` one. Both are made by the gameplay bundle (`NetGameplayServices.timeOfDay`).

### The gameplay bundle (EngineNet/Net/GameplayNet.swift)

Hosts don't wire those servers one by one. `NetGameplayServer(messages:world:stores:configuration:)`
makes the ones its configuration names (`NetGameplayServices`: abilities, targeting, inventory,
loot, vendors, quests, social, timeOfDay, weather, weapons (Gameplay.md "Weapons and projectiles": lag-compensated
hitscan); all by default), chains the item servers to the inventory server, puts the
stores on the world (`NetGameplayStores.memory()`: one `MemoryGameStore` for all of them, `.saveGames(_:slot:)`;
`social` for mail, guilds and friends), makes the social hub (or joins `Configuration.socialBus` as
`socialNode`, with `socialSettings`; the hub's faction languages come from the world's faction
table: `NetGameplayServer.languageRule`) and, each `update()`
(once per tick after `messages.update`), tells every verified client its player entity
(`NetPlayerAssignment`, from `messages.players`) and runs the servers' updates. `preparePlayer(_:owner:)`
gives a player entity the Inventory, Attributes, Caster, Target and Health the services need.
`NetGameplayClient(messages:world:configuration:)` makes the matching clients, follows
`NetPlayerAssignment` (the entity is resolved once a snapshot brings it) and points the ability,
target and inventory clients at it; call its `update()` once per frame after `messages.update`.
Casts aren't checked against the client world by default (`checksCastsLocally`): a client
world rarely has the server's ability files and caster components.

Who makes them: the dedicated server (`DedicatedServer.gameplay`, docs/Server.md "Gameplay
services"), GameRunner `--connect`, the exported/web client (`NetPlayerGame.gameplay`) and editor
network play (`EditorNetPlay.gameplay`, `EditorNetClient.gameplay`). A module changes or drops
them with `GameModule.netGameplay(server:client:)` (ABI 1.7). Tests: `GameplayNetTests` (a
GameRunner-style client targets, casts, loots, equips and turns in a quest against an in-process
`DedicatedServer` with no module code; customizing and opting out), `EditorNetPlayTests` (tools
acting as a client; a playtest driving network play).


## Lobbies, NAT punch-through and relays (Roadmap 8B)

Session games (a match among friends, a listen server or a dedicated one) gather in a **lobby**
first. `Lobby` (EngineNet/Lobby) is what a game, its Visual Scripts and the lobby screen talk to; a
`LobbyBackend` does the work:

| Backend | Where the lobby lives | Use |
|---|---|---|
| `NetLobbyBackend` | a `LobbyServer`, inside the self-hostable rendezvous server (`GameRunner rendezvous`, docs/Server.md) | any platform, no store account |
| `SteamLobbyBackend` (EngineSteam) | Steam's matchmaking (`ISteamMatchmaking`, through the run-time loaded `SteamworksBackend`) | games on Steam (`Steam.makeLobbyBackend()`) |
| `LoopbackLobbyService` | a `LobbyServer` and its players in one process | tests, the editor's `lobby.*` tools, demos |

```swift
let lobby = Lobby(backend: NetLobbyBackend(transport: punch.lobbyChannel, server: punch.lobbyServer), playerName: "Ana")
lobby.create(LobbySettings(name: "Friday", maxMembers: 4, isPublic: true, mode: "ctf"))   // or lobby.join(code: "K7QX2M")
world.lobby = lobby                                  // Visual Script nodes and the lobby screen
let screen = world.gameUI!.showLobby(lobby)          // the "lobby" preset of the game UI kit
screen.matchAddress = { PunchToken.matchAddress(punch.token) }
// every frame
for event in lobby.update(dt: dt) { … }              // .entered, .memberJoined, .readyChanged, .chat, .hostChanged, .matchStarted, .failed…
screen.update()
```

- **What a lobby holds** (`LobbyState`): a 6-character join code (31 symbols without look-alikes;
  typed in any case, with spaces or dashes), the host, members in join order with a ready flag and
  their own key-values (`setMemberData`: a character pick, a team, a punch token), the host's
  `LobbySettings` (name, 2-64 members, public or by code only, mode, join in progress, the game's
  own key-values), the phase (`open`, `inGame`) and the match (`LobbyMatch`: an address, the host,
  an epoch), the **session data** (`setSessionData`: the game's state of the match, up to 8 KB, each
  value at most ~1 KB on the rendezvous server) and the last 20 chat lines. Services send the whole
  state on every change; `Lobby` compares states to raise events, so events never arrive twice or
  out of order.
- **Host-only calls** (`updateSettings`, `setSessionData`, `startMatch`, `kick`) made by a member
  fail at once with `.failed(.notHost)`; the service refuses them too.
- **Starting**: the host calls `startMatch(address:)` with where to connect ("host:port" of a
  dedicated or listen server, or "punch:<token>" for a host reached through the punch transport);
  every member gets `.matchStarted`. Members can't join a running match unless `joinInProgress`.
- **Host migration**: when the host leaves or goes silent (6 s), the member who joined earliest
  hosts (`LobbyHostMigration.nextHost`: lowest join order, then lowest id; the same rule on Steam,
  whose own pick hands over to it). Everything else stays: code, settings, ready states, chat and
  the session data. A running match keeps `phase == .inGame` with `match == nil` until the new host
  restarts it from the session data (`startMatch` again: epoch + 1) and the others reconnect.
  Keep the session data current while hosting (the score after each round), since a crashed host
  hands over only what it stored.
- **The protocol** (`LobbyWire`, LobbyServer.swift): datagrams tagged `L`; requests one at a time,
  resent until answered (a repeated sequence number is answered, never applied twice); the state in
  parts of 1,000 bytes; keep-alives every 0.5 s carry the revision a member has, and the server
  answers with what is missing. Tested with 20% loss, 10% duplicates, jitter and multi-part states.

**NAT punch-through and the relay** (Rendezvous.swift). `PunchTransport` is a `NetTransport` over
one UDP socket, so a `NetServer` / `NetClient` runs on it unchanged: its peers are other players'
tokens (random 64-bit numbers, shared in lobby member data, `PunchTransport.lobbyKey`, or in the
match address). The rendezvous server (`RendezvousServer`) records each token's public address as
it sees it; `connect(to:)` asks it to introduce both sides, which then probe each other's public
and local addresses every 100 ms. The first answered probe makes the route **direct**; with no
answer within `punchTimeout` (3 s; symmetric NATs, strict firewalls) the peer stays **relayed**
through the server. Datagrams flow through the relay from the start, so a connection doesn't wait
for punching. `forceRelay` skips punching; `dropProbes` simulates a NAT that blocks every probe.

```swift
let punch = PunchTransport(socket: try UDPTransport(host: "0.0.0.0"), rendezvous: rendezvousAddress)
let server = NetServer(world: world, transport: punch, security: .insecureDevelopment)        // the host
let client = NetClient(world: World(), transport: punch, server: punch.connect(to: hostToken),  // a member
                       security: .insecureDevelopment)
```

Datagrams on the socket start with a tag: `L` lobby, `C` control (register, connect, introduce),
`R` relayed (8-byte token, then the payload: 9 bytes over the 1,200-byte limit, still under IPv6's
minimum MTU), `P` probes, `D` direct data. The relay forwards only from the address a token
registered from and only between tokens that were introduced, with a per-token byte rate
(512 KB/s by default). Tokens aren't secret credentials: use connect tokens (`NetServerSecurity`)
for anything that matters.

**Steam lobbies** (EngineSteam/SteamLobbies.swift): `SteamLobbyBackend` keeps the engine's fields in
the Steam lobby's data (`acro.code`, `acro.settings`, `acro.session`, `acro.match`…) and each
member's in `acro.member`; lobbies are found by code with a lobby list filter (they are created
public; only those with `isPublic` are listed by `requestList`); overlay invites arrive as
`.invited(code: "STEAM<lobby id>", from:)`, which `join(code:)` takes. Steam has no kick: the host
marks the member and its game leaves. `FakeSteamMatchmaking` is Steam's matchmaking in memory
(several players in one process); `ACRO_FAKE_STEAM=1` gives a game one.

Tests: `Lobby8BTests` (lobby flow, full lobbies, kick and leave, host migration mid-match with the
session data, a silent host timing out, loss and duplicates, the lobby screen, Visual Script nodes,
punch-through to a direct route on 127.0.0.1, forced relay and a failed punch falling back to the
relay, refused relay packets, a whole session with the lobby and a NetServer / NetClient over the
punch transport, `RendezvousHost` health, Steam lobbies over the fake). Editor: `Lobby8BToolsTests`.

Not done: punch-through was only run on loopback (no real NATs, no hairpinning tests, no port
prediction for symmetric NATs: those pairs are relayed); the relay is one process (no regions or
TURN-style allocation); lobbies live in the rendezvous server's memory (a restart drops them, and
members see `.left(.disconnected)`); the Steam lobby backend hasn't run against the real Steam client
(no SDK here), and Steam Networking Sockets / Steam Datagram Relay aren't used as a transport;
no skill-based matchmaking for session games (the MMO queues are in docs/Server.md "Instances").

## Rollback netcode (Roadmap 10C)

For fighting and action games with a few players and frame-exact inputs: every peer runs the whole
simulation and only inputs cross the network (GGPO style). Code: EngineScene
`World+Deterministic.swift` and `WorldStateHash.swift`, EnginePhysics `PhysicsRollback.swift`,
EngineNet `Rollback/`. Demo: `Demo --scene rollback10c` (samples). Tests: `Rollback10CTests`;
editor `Rollback10CToolsTests`.

**Deterministic fixed-step mode** (`world.enterDeterministicMode(seed:)`). `.fixedUpdate` runs only
through `world.advanceTick()`, one tick of `fixedTimestep`, never from `update(dt:)`: no wall-clock
time, frame rate, `timeScale` or hit stop reaches the simulation. `update(dt:)` still runs the
per-frame stages for presentation, with `time.alpha` as the session sets it (so physics
interpolation draws between ticks). The tick is `world.currentTick`; simulated time is
`time.fixedElapsed`; random numbers come from `world.random` (`DeterministicRandom`, SplitMix64:
the same sequence on every platform and Swift version), whose state is part of the snapshot.
Visual Script's Random nodes use it in this mode.

**Snapshots** (`world.rollbackSnapshot()`, `world.restore(rollback:)`). A copy of every component
store (no encoding), the hierarchy, entity slots and generations, `random`, the tick, and every
state registered with `world.addRollbackState(_:named:)`: `addPhysics` / `addPhysics2D` register
their physics worlds (bodies, contacts with warm-start impulses, joints, the broadphase tree, ragdoll
rigs, the ECS sync bookkeeping), and `addVisualScripts` the graphs' variables, node states and
timers. Unlike the editor's play-mode `restore(_:)`, a rollback restore puts generations back
exactly, so a resimulation hands out the same entity handles (entities spawned and despawned
during the rolled-back ticks come back identical). Frame time (`time.elapsed`, `time.frame`) is
presentation and isn't rolled back.

**Which systems are rollback-safe** (`world.rollbackReport()`, MCP `rollback.report`):

| System / state | Under rollback |
|---|---|
| `physics.restore`, `character`, `physics` (3D physics, `CharacterController`), `physics2d.restore`, `physics2d` | safe: the physics world is rollback state, the controller's state is in its component |
| Transforms, hierarchy, every component, `world.random` | safe: in the snapshot (`GlobalTransform` is derived per frame: simulation code reads `Transform`) |
| `vscript.fixedUpdate` | safe for On Fixed Update logic in variables and components; latent nodes in flight (Delay, Wait Until, Move To) aren't saved |
| `ragdoll` | **unsafe**, left out of ticks: it follows the animated pose written in `.lateUpdate` (frame-rate dependent). Keep ragdolls cosmetic |
| Game `.fixedUpdate` systems | **unknown** until marked (`markRollbackSafe` / `markRollbackUnsafe`; unsafe ones are left out of ticks); check them with a sync test |
| `.update`, `.lateUpdate`, `.renderPrep` systems (animation, AI, behavior trees, gameplay systems, audio, VFX) | **presentation**: run once per frame, never resimulated. They may read the simulation but mustn't write what it reads (a sync test catches one that does) |
| `builtin.spin`, `builtin.pathFollower`, `builtin.fieldAnimator` and other per-frame movers | presentation that writes `Transform`: keep them off simulated entities (a sync test reports them) |
| Gameplay services with state outside components (abilities, weapons, inventory, quests, behavior trees, NPC brains, animation players' internal clocks) | not rollback state: drive rollback game logic from components in `.fixedUpdate` instead |

**Effects that don't double-fire.** Simulation code asks for sounds and particles with
`world.emitEffect(name, entity:, position:, value:)` (Visual Script: Emit Effect). In deterministic
mode they fire at the next `update(dt:)` through `world.onEffect`, once: a resimulated tick that
emits the same effect (same tick, name and entity) doesn't fire it again, and one a rollback took
back goes to `world.onEffectCancelled` (stop the sound). `world.isResimulating` tells other code.

**The session** (`RollbackSession<Input>`, any `NetTransport`: `LoopbackNetwork`, `UDPTransport`,
8B's `PunchTransport`). Players are `[RollbackPlayer]` (`.local`, `.remote(PeerID)`), the same list
and order on every peer; 2-4 players over a full mesh (up to 8 are accepted; several local players
can share a machine). The game declares its input type (`RollbackInput`: a neutral `init()`, a
fixed `byteCount`, `write(to:)` / `init(bytes:)`; `PadInput` is 16 buttons and a stick in 4 bytes)
and reads `session.input(of: player)` in `.fixedUpdate`.

```swift
let session = RollbackSession<PadInput>(world: world, players: [.local, .remote(peer)], transport: udp,
                                        settings: RollbackSettings(inputDelay: 2, maxPrediction: 8, seed: 42))
world.addSystem("fight", stage: .fixedUpdate, before: "physics") { world in
    for player in 0..<2 { step(world, player, session.input(of: player)) }     // world state, inputs, world.random only
}
world.markRollbackSafe("fight")
// each frame, before world.update(dt:)
session.setLocalInput(PadInput(stick: stick, pressed: buttons))
session.update(dt: dt)
```

- **Input delay**: a local input applies `inputDelay` ticks after the tick it was sampled at (the
  first `inputDelay` ticks are neutral for everyone). Each packet carries every local input the peer
  hasn't acknowledged (up to 64 per player), so loss costs only a later confirmation.
- **Prediction and rollback**: a remote input that hasn't arrived is predicted (the player's last
  known input repeated). When the real one differs from what a tick used, the next `update`
  restores the snapshot before that tick and resimulates to the present in the same frame
  (`stats.rollbacks`, `resimulatedTicks`, `lastRollbackSeconds`). Snapshots of the last
  `maxPrediction + 2` ticks are kept; the simulation never runs more than `maxPrediction` ticks past
  the last remote input it has (`stalledFrames`).
- **Time sync**: each packet carries the sender's tick and frame advantage; a peer running ahead
  holds back a tick now and then (`timeSyncWaits`) instead of making the other roll back more.
- **Start and end**: peers exchange hellos until each has answered (`phase` `.synchronizing`, then
  `.running`); a peer silent for `disconnectTimeout` (5 s) ends the session (`.disconnected`). No
  reconnection or late join.
- **Desync checker**: every `hashInterval` ticks (10) the state hash (`world.stateHash()`: every
  serialized component through its `Codable` encoding, floats bit for bit, dictionary order ignored,
  plus parents and `random`) of each tick whose inputs everyone has is exchanged. The first
  mismatch is `session.desync` (`RollbackDesyncReport`: the tick, the last tick that matched, both
  hashes). With `desyncDebug` each hashed tick also keeps a hash per entity and component; on a
  mismatch the peer sends its list and the report names the entities and components that differ.
- **Sync test** (`settings.syncTest = n`, MCP `rollback.syncTest`): no second peer; after every tick
  the session rolls back `n` ticks and resimulates them, comparing the hashes. Wall-clock time,
  `Float.random`, counters outside the world and presentation systems writing simulation state show
  up within a few ticks, with the entities and components.
- **Lobbies**: `RollbackLobby.players(in:localMemberID:punch:)` turns a started 8B lobby (members in
  join order, their punch tokens in member data) into the player list over `PunchTransport`, and
  `RollbackLobby.settings(for:)` derives the match id and seed every member agrees on.
- **Visual Script** (engine.rollback): Rollback Input (a player's button and stick for the tick),
  Rollback State (running, tick, confirmed tick, players, local player, resimulating, rollbacks,
  desync), Emit Effect.

Measured (debug and release numbers in Tools.md "Rollback netcode"): a rollback of 8 ticks (restore, resimulate, snapshot, one
state hash) takes 0.43-0.46 ms in a release build for the demo's 18 entities and 15 bodies, 0.14 ms for one tick
(most of it the state hash, 0.13 ms); a snapshot 2-3 µs. Over a simulated 60 ± 30 ms link with 10% loss two peers
roll back 1-5 ticks about every tenth tick and stay in sync; packets are ~110 bytes.

Not done: cross-platform determinism (the session assumes every peer runs the same build on the
same architecture: libm differs between platforms, see "Determinism" above; transcendental math in
simulation code isn't engine-owned yet); spectators, reconnection and late join; disconnect
handling beyond ending the session (no dropping a player and carrying on); input delay isn't
negotiated (peers must use the same settings); snapshots copy every component store, which is
cheap for fighting-game worlds but grows with the world (no per-component opt-out yet);
presentation smoothing of corrections beyond physics interpolation.

## Phased plan (suggested cards)

1. **Net: connection layer** - **done (card 662)**: challenge / response handshake, client ids,
   timeouts and disconnect, keep-alives, a reliable ordered message channel (acks piggybacked on
   snapshots / inputs), RTT and loss estimates. Tests on `LoopbackNetwork` and UDP.
2. **Net: inputs and client prediction** - **done (card 662)**: input commands (last 16 unacked per
   packet), server applies per fixed tick, `NetCharacterPrediction` reconciles on snapshots (zero
   corrections with the same collision world, 100 ms + jitter + 5% loss). Demo: `netcharacter`.
3. **Net: snapshot efficiency** - **done (card 662)**: quantized Transform with field deltas, binary
   Codable encoder, compact entity references, per-entity priority and a byte budget, zlib. 300
   entities: 92 kbit/s with 30 moving; all moving 804 kbit/s raw, 367 with zlib, 244 under a
   30,000 B/s budget (each entity updated every 57 ms or sooner).
4. **Net: hierarchy and references** - **done (card 671)**: parent links by `EntityID` (18 bytes per link in
   full snapshots, none in deltas), any spawn order, reparenting, despawned parents, new parents sent with
   their children under a budget; `Entity` fields mapped to the client's entities once their targets
   arrive; scene entities matched by id, unmatched replicated ones removed once a snapshot shows the server lacks them (card 672: also under a budget that always defers).
5. **Net: Windows sockets and an encrypted transport** - Winsock in `UDPTransport`, IPv6 and WebSocket
   for browsers **done (ACRO_NEEDS item 4)**; connect tokens, per-session ChaCha20-Poly1305 on every
   packet, replay protection, handshake rate limits **done (ACRO_NEEDS item 3)**; still to do:
   the login service that issues tokens (item 15). WebTransport datagrams for browsers **done**
   (ngtcp2, "WebTransport" above).
6. **Net: editor and tooling** - **done (card 671)**: play with N clients in the editor (`net.start`, Game View
   on the server or any client), a stats overlay in the editor and `Engine.debugOverlayLines` for games,
   `net.setConditions` / `net.stats` MCP tools, `GameRunner --server` headless over UDP and `--connect`
   (localhost: 22.9 kbit/s for 6 movers, RTT ~20 ms).
7. **Determinism (only if rollback is wanted)** - desync hashing, the deterministic fixed-step mode
   and rollback on one platform **done (Roadmap 10C)**, see "Rollback netcode"; still to do:
   engine-owned transcendental math for simulation code and a cross-platform determinism CI job
   (the fingerprint test on Linux x86_64 / arm64 and macOS).
8. **Relay / NAT traversal** - **done (Roadmap 8B)**: the rendezvous server with lobbies, hole
   punching and the relay fallback (`RendezvousServer`, `PunchTransport`), Steam lobbies; see
   "Lobbies, NAT punch-through and relays". EOS and Steam's own relays aren't used.
