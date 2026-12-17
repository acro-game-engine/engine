# Accounts, login and character select

> Since the repository split, `Editor` runs from [acro-game-engine/editor](https://github.com/acro-game-engine/editor), and `Demo`, `SampleGame`, `Projects/SampleGame` and the web player `WebPlayer` are in [acro-game-engine/samples](https://github.com/acro-game-engine/samples); both depend on this engine (by path, `../engine`). Commands below that use them run there.

ACRO_NEEDS item 15. A player makes an account (email and password), makes characters, and picks
one to play; the account service hands the client a connect token (docs/Networking.md "Encrypted,
authenticated connections") for the character's realm, and the game server loads that character's
saved state (docs/Server.md "Database"). The same account on another device gets the same
characters.

| Piece | Where |
|---|---|
| The account service: accounts, sessions, verification, lockouts, bans, realms, characters, connect tokens | `AccountService` (Sources/AcroAuth) |
| Its HTTPS JSON API | `AuthHTTPServer` (SwiftNIO + swift-nio-ssl) |
| Realm status from the game servers' `/healthz` (or signed heartbeats) | `RealmMonitor`, `AccountService.heartbeat` |
| Password hashing: Argon2id | `PasswordHasher` over `CArgon2` (the vendored reference implementation) |
| Its tables (own migration set) | `AuthSchema` (EngineDB migrations, `GameDatabaseMigrationSet`) |
| The process and admin commands | `AcroLoginServer serve | migrate | realm | ban | unban` |
| The client API (native and web) | `AcroLoginClient`, `AcroHTTP` (EngineNet/Login) |
| The shared JSON types and the token identity | `AcroSession`, `AcroCharacter`, `AcroRealm`, `AcroSelection`, `NetTokenIdentity` |
| Login, character select and create screens | `AcroLoginGame` (Engine/Packaging/LoginGame.swift) |
| Players: `--login <url>`, web `?login=<url>`, GameRunner `--login <url>` | `GamePlayer.Options.login`, Web/index.html, GameRunner |
| Roles (player, moderator, gm, admin) in tokens, GM API keys, GM bans, crash reports, telemetry | `AcroRole`, `AccountService+LiveOps.swift`; docs/LiveOps.md |

The service is a separate server process. AcroAuth links EngineDB (PostgresNIO), swift-crypto and
SwiftNIO; it is never linked into Engine, game clients or WebAssembly builds. Clients only speak
HTTPS and JSON to it; no cryptography runs in the browser.

## Running it

```sh
# PostgreSQL (the game's database, or one of its own) and the game servers' token key:
docker run -d --name acro-db -e POSTGRES_USER=acro -e POSTGRES_PASSWORD=acro -e POSTGRES_DB=acro -p 5432:5432 postgres:16
export ACRO_DATABASE_URL=postgres://acro:acro@127.0.0.1:5432/acro
export ACRO_TOKEN_KEY=$(openssl rand -hex 32)          # the same key on every game server of the game

# A realm: the addresses clients connect to (UDP first for native clients; wss:// or https:// for browsers)
# and the server's health endpoint for status and population.
ENGINE_HEADLESS=1 swift build --product AcroLoginServer
.build/debug/AcroLoginServer realm add Shadowmoon --address zone1.example.com:7777 --address wss://zone1.example.com:7778 \
    --health http://10.0.0.5:8080/healthz --capacity 150

# The API, with TLS terminated here (or see "TLS" for a reverse proxy):
.build/debug/AcroLoginServer serve --port 443 --cert fullchain.pem --key privkey.pem

# A game server with the same key and database:
swift run GameRunner SampleGame --server --avatars          # ACRO_TOKEN_KEY and ACRO_DATABASE_URL from the environment

# Players:
./SampleGame --login https://login.example.com                         # an exported player
https://game.example.com/?login=https://login.example.com             # a web build
swift run GameRunner SampleGame --login https://login.example.com      # GameRunner with a window
```

`serve` flags: `--host` (0.0.0.0), `--port` (8443), `--cert` / `--key` (PEM: HTTPS), `--trusted-proxy
<ip>` (repeatable; see "TLS"), `--cors-origin <origin>` (repeatable; default any), `--require-verification`,
`--mail-outbox <dir>`, `--realm-check <s>` (15), `--argon2 m=19456,t=2,p=1` (or `ACRO_AUTH_ARGON2`),
`--races a,b`, `--classes x,y`, `--max-characters <n>` (10), `--token-protocol <id>` (the servers'
`--token-protocol`), `--log json|text`, `--login-limit <n>` / `--register-limit <n>` (the per-address limits below, for load
tests), `--telemetry-retention <days>` (90). The database is `--database`, else `ACRO_AUTH_DATABASE_URL`,
else `ACRO_DATABASE_URL`; the key is only read from `ACRO_TOKEN_KEY` (never the command line, which
`ps` shows). Admin: `realm add <name> --address … [--health <url>] [--capacity n] [--closed]` (adds or
updates), `realm list`, `ban account <email> --reason <text> [--hours n]`, `ban ip <address/cidr>
--reason <text> [--hours n]`, `unban <id>`, `migrate`, and for live operations (docs/LiveOps.md) `role set
<email> <player | moderator | gm | admin>`, `gm key create <email> [--name] [--days]` (prints the key
once), `gm key revoke <id>`, `crash list`, `telemetry purge --days <n>`.

## API

JSON over HTTPS, under `/v1`. Authenticated calls send `Authorization: Bearer <access token>`.

| Call | Body | Answer |
|---|---|---|
| `POST /v1/register` | `{email, password, device?}` | 201 `AcroSession` |
| `POST /v1/login` | `{email, password, device?}` | `AcroSession` |
| `POST /v1/refresh` | `{refreshToken}` | `AcroSession` (the old refresh token stops working) |
| `POST /v1/logout` | Bearer | 204 |
| `POST /v1/verify` | `{email, code}` | `AcroSession` (verified) |
| `POST /v1/verify/resend` | Bearer | 204 |
| `GET /v1/realms` | | `[AcroRealm]`: id, name, status (online / offline / unknown / closed), population, capacity |
| `GET /v1/characters` | Bearer | `[AcroCharacter]`: id, realmID, realm, name, race, class, appearance (JSON object), ownerKey, lastPlayed |
| `POST /v1/characters` | Bearer `{realmID, name, race, class, appearance}` | 201 `AcroCharacter` |
| `DELETE /v1/characters/<id>` | Bearer | 204 |
| `POST /v1/characters/<id>/select` | Bearer | `AcroSelection`: character, token (hex), servers, expiresAt |
| `POST /v1/realms/heartbeat` | `{realm, population, capacity?, time}`, header `X-Acro-Signature` | 204 |
| `GET /healthz` | | `{"status":"ok"}` |
| `GET /metrics` | private networks or `ACRO_METRICS_TOKEN` | Prometheus metrics (docs/LiveOps.md) |
| `GET /v1/gm/whoami` | Bearer (GM API key or a staff session) | `AcroStaffIdentity`: account, masked email, role, key id |
| `POST /v1/gm/keys` | Bearer (a staff session) `{name, days?}` | 201 `AcroAPIKey` (the key, once) |
| `POST /v1/gm/bans`, `POST /v1/gm/unban` | Bearer (gm) or a game server's `X-Acro-Signature` naming the acting account | `AcroBanResult` |
| `GET /v1/gm/crashes?limit=&app=` | Bearer (staff) or signed | `[AcroStoredCrash]` |
| `POST /v1/crash` | `AcroCrashReport` (no authentication; 20 an hour per address) | 201 |
| `POST /v1/telemetry` | `AcroTelemetryBatch` (opt-in; 240 an hour per address) | `{"stored": n}` |

Errors are `{"error": "<code>", "message": "<for the player>", "retryAfter"?: s}` with the status:
`invalid_credentials` (401, the same for an unknown email and a wrong password), `unauthorized`,
`session_revoked` (401), `email_taken`, `name_taken`, `too_many_characters` (409), `invalid_email`,
`weak_password`, `invalid_name`, `invalid_race`, `invalid_class`, `invalid_appearance`, `invalid_code`,
`bad_request` (400), `banned`, `email_unverified`, `realm_closed` (403), `not_found`, `no_realm`
(404), `rate_limited`, `locked` (429, with `Retry-After`), `realm_offline`, `realm_full`,
`unavailable` (503).

## Accounts and passwords

- **Argon2id**, the Password Hashing Competition winner and RFC 9106's recommendation, through its
  **reference implementation** (P-H-C/phc-winner-argon2, release 20190702, CC0 / Apache-2.0),
  vendored as the `CArgon2` C target: portable C (`ref.c`, no SIMD), so it builds the same on macOS,
  Linux and Windows with nothing to install, and its own test vectors pass (`PasswordHasherTests`).
  It is compiled with -O2 in debug builds too. Considered and not chosen: swift-crypto (no Argon2);
  libsodium loaded at run time like OpenSSL (one more system library to find on every server,
  for the same algorithm); a Swift reimplementation (writing crypto).
- Each password gets a random 16-byte salt; the stored value is the standard PHC string
  (`$argon2id$v=19$m=19456,t=2,p=1$<salt>$<hash>`) with its parameters. The default is OWASP's
  minimum for Argon2id, 19 MiB and 2 passes (about 30 ms here); raise it with `--argon2` /
  `ACRO_AUTH_ARGON2`, and each account is rehashed with the new parameters at its next login. At most
  4 hashes run at once (memory). Verification is `argon2id_verify` (constant-time).
- A login for an email with no account hashes against a decoy, so timing doesn't reveal which
  emails have accounts; the answer is the same as for a wrong password. Registering with a taken
  email does say so (409): the usual trade-off for a usable sign-up form.
- Passwords: at least 8 characters, at most 256 bytes (refused, not truncated), not the email, not
  one repeated character. Emails are unique ignoring case.

## Sessions

- Login, register, verify and refresh return two **opaque random tokens** (32 bytes from the
  system's CSPRNG, base64url): an access token (1 hour) for `Authorization: Bearer`, and a refresh
  token (30 days). The database stores only their SHA-256 (`acro_sessions`); a stolen database
  doesn't log anyone in.
- **Refresh rotates**: each refresh token works once and the answer carries the next one. A refresh
  token presented a second time (`acro_used_refresh`) means it was copied: the session is revoked
  (`session_revoked`) and the player logs in with the password.
- Logout revokes the session; a ban revokes all of the account's sessions.
- **Remembered per device**: `AcroLoginSessionStore` keeps the email and refresh token per service in
  `<user data>/login-sessions.json` (mode 0600 on macOS and Linux; in a browser the user data folder
  is IndexedDB, Web/saves.js). The next start refreshes and goes straight to character select;
  logout or a refused refresh forgets it.

## Verification (optional)

With `--require-verification`, a new account gets an 8-character code by mail (24 hours) and can't
list, make or select characters until `POST /v1/verify` (`email_unverified` otherwise). Mail goes
through `AccountMailer` (`send(to:subject:body:)`): plug in SMTP or a mail API. The default
`LogMailer` logs one line per mail (masked address and subject, never the code) and, with
`--mail-outbox <dir>`, writes each message to a file there (development).

## Rate limits, lockouts and bans

- **Per address**: 30 logins / refreshes / verifications per 5 minutes and 10 registrations per hour
  (`rate_limited`, 429 with `Retry-After`). In memory, per service process.
- **Per account**: 5 failed logins in a row lock it for 15 minutes, doubling with each further 5 (up
  to a day), whatever the address (`locked`). A successful login resets the count. Stored in
  `acro_accounts`.
- **Bans** (`acro_bans`): an account and/or an address or network (`cidr`), with a reason and an
  expiry (or none), lifted by `unban`. Banned accounts and addresses can't log in, refresh, register
  or select (`banned`, with the reason and until when). Every login, failure, lockout, ban and
  character change is a row in `acro_auth_audit`.

## Realms

`acro_realms`: a name, the addresses clients connect to (up to 8, 256 bytes in all: they go into the
token), an optional health URL, status, population and capacity, and `open`. `RealmMonitor` polls
each health URL (DedicatedServer's `/healthz`: `clients`, `maxClients`) every `--realm-check` seconds:
online with its population, or offline. A realm without a health URL can be fed by heartbeats
(`POST /v1/realms/heartbeat`, the body signed with HMAC-SHA256 under the token key so only game
servers can send one: `AccountService.heartbeatSignature(body:key:)`), or stays `unknown` (playable).
Selecting refuses offline (`realm_offline`), full (`realm_full`) and closed realms.

## Roles

`acro_accounts.role` (auth migration 3): player, moderator, gm or admin, set by `AcroLoginServer role
set`. Selecting a character seals the account's role into the token (`NetTokenIdentity.role`), so zone
servers know game masters without asking: the social services treat gm and admin characters as game
masters (no chat limits, may mute), and staff get the GM chat commands. Staff also get GM API keys for
the GM tools' MCP endpoint. docs/LiveOps.md "Roles".

## Characters and connect tokens

- `acro_account_characters`: account, realm, name (2-16 letters, capitalized; **unique per realm
  ignoring case** among existing characters), race, class, appearance (a JSON object up to 4 KB),
  and the **owner key** `character-<id>`, which the game server stores the character under. At most
  10 per account (`--max-characters`); `--races` / `--classes` restrict the choices. Deleting is a
  soft delete: the name is free again, and the game server's rows under the old owner key stay
  (unused: a new character gets a new id and key).
- **Select** checks that the character belongs to the session's account (another account gets
  `not_found`), then issues a `NetConnectToken` sealed with `ACRO_TOKEN_KEY` for the realm's
  addresses (`NetConnectTokenIssuer`, valid 60 s): client id = the account id (a second connection
  of the same account is refused while the first lasts), user data = `NetTokenIdentity` (account id,
  character id, realm id, owner key, name). The client can read where to connect, never the sealed
  part. The identity also carries the account's role (see "Roles").
- **On the game server** the default wiring (`DedicatedServer` with `--avatars`) names each avatar's
  owner `NetGameplayServer.ownerName(client:token:)`: the identity's owner key when the token came
  from the account service, else `player-<token client id>` / `client-<n>` as before. So the
  character's record (scene, position, stats, pools, cooldowns), inventory, buyback list and quests
  load on connect and save on disconnect under `character-<id>`, wherever the player logs in from.

## Multi-zone realms (ACRO_NEEDS 16)

A realm split over zone servers (docs/Server.md "Multi-zone worlds") is registered with its world
service: `AcroLoginServer realm add Doug --address zone1.example.com:7801 --world-service
http://world.internal:9090` (auth migration 2 adds `acro_realms.world_url`). Selecting a character
then asks the world service which zone owns it (`GET /v1/locate?owner=character-<id>&time=&sig=`,
HMAC-SHA256 under the token key, `NetServiceSignature`; 3 s timeout): its presence row, else the
zone containing its saved position. The token names that zone's addresses instead of the realm's;
a realm whose world service doesn't answer is `realm_offline`. The realm's own `--address` stays as
a listing. A client that still arrives at the wrong zone gets a `ZoneRedirect` from it, and
handoff tokens come from the zone servers themselves (they share the key); a client whose zone
server died gets a new token from the world service's `/v1/reconnect` with its last one. The world
service sends the realm's heartbeats (population over all zones) when its file names `loginURL`.

## Client

`AcroLoginClient(baseURL:transport:store:)` has every call twice: with a completion (queued, run by
`poll()`, which a game calls each frame; the same code in a browser) and `async` (native). Requests go
through `AcroHTTP.standard()`: URLSession on Apple platforms, the engine's sockets with NetTLS
(the system's OpenSSL, certificates checked against the system roots and the host name) on Linux and
Windows, `fetch` in WebAssembly. `verifyCertificate: false` (`--insecure`) accepts a self-signed
certificate on native clients. `loginAndSelect(email:password:register:character:)` and `wait(_:)`
are the synchronous path for tools and bots.

`AcroLoginGame` shows the screens with the UI kit's game theme: **login** (email, password as
bullets via `TextField.isSecure`, Log in / Create account; Enter submits), **character select**
(name, race and class, realm with its status and load, Play, Delete with a confirmation, New
character, Log out), **create** (name, realm, class and the character creator; opens by itself when
there are no characters) and **verify** (the emailed code).

The create screen shows the character creator (ACRO_NEEDS 31, `CharacterCreator`, docs/Builders.md
"Runtime characters"): the panel on the left, a 3D preview behind it (drag to turn, wheel to zoom), race,
body type and preset pickers, body and face sliders, skin, hair and eye colors from the race's
palettes, hair, facial hair and other parts, markings. The races are the built-in ones plus the
game's `.race` files (`AcroLoginGame.assets`; exported players set it). **Create** saves the race id
and the appearance (`CharacterAppearance` as JSON, well under the 4 KB limit) as the character's
`appearance`. `showsCharacterCreator = false` keeps the plain form; `previewCreateScreen(realms:)`
opens the screen without a login (screenshots, tests).

The appearance reaches the game: `select` puts it in the connect token (`NetTokenIdentity` version 2
carries `CharacterAppearance.compactBytes`, at most 160 bytes: race, body type, sliders and colors as
bytes, parts and markings; the race from the character when the JSON has none), and the game
server's default wiring (`DedicatedServer` spawning a player) puts it on the player's character
(`World.applyTokenAppearance`, validated against the server's races), replicates it and
`EquipmentVisuals` to everyone, and drops the placeholder cube. Clients build the character
(`NetPlayerGame` runs the appearance system); the server doesn't build meshes. Play selects, then runs `makeGame` with the selection
(`NetPlayerGame` with the token for exported players and web builds, `NetClientGame` for GameRunner)
in its place. Browsers get wss:// or WebTransport addresses (`AcroSelection.server(forBrowser:)`);
the page's `acro.login` has the state as JSON (screen, status, email, characters).

GameRunner `--login <url> --headless [--bot]` logs in with `ACRO_LOGIN_EMAIL` / `ACRO_LOGIN_PASSWORD`
(never on the command line), plays `ACRO_LOGIN_CHARACTER` (made on the first open realm when
missing) and `ACRO_LOGIN_REGISTER=1` makes the account when it doesn't exist: a bot or a test
client.

## TLS

The API must only be reachable over HTTPS. Two ways, both supported:

- **Here**: `serve --cert fullchain.pem --key privkey.pem`. TLS 1.2+ by swift-nio-ssl (BoringSSL,
  built in), `Strict-Transport-Security` on every answer.
- **Behind a reverse proxy** (Caddy, nginx, a cloud load balancer) that terminates TLS: `serve
  --host 127.0.0.1` (or a private address) and `--trusted-proxy <proxy address>`, so the client
  address for rate limits and bans comes from the last `X-Forwarded-For` hop, and only when the
  connection is from that proxy. Serving plain HTTP on a public address logs `auth.plaintext` as a
  warning. Caddy example: `login.example.com { reverse_proxy 127.0.0.1:8443 }`.

Answers carry `Cache-Control: no-store`. CORS: tokens travel in a header, never cookies, so any origin
may call the API by default; `--cors-origin` limits it to the game's pages.

## Logs and secrets

JSON lines (`ServerLog`): `auth.listening`, `account.registered`, `login`, `login.failed` (account id
or "unknown", address), `account.locked`, `session.refreshReused`, `character.selected`, `mail.sent`,
`auth.failed`. Never logged: passwords, access and refresh tokens, verification codes, connect tokens,
full emails (masked `a***@example.com`). The tests check the service's and the game server's logs for
the password and every token.

## Tables

Migration set `AuthSchema.migrations`, recorded in `acro_auth_migrations` under its own advisory lock
(`GameDatabaseMigrationSet`; the gameplay stores' set is separate), applied at start:
`acro_accounts`, `acro_sessions`, `acro_used_refresh`, `acro_realms`, `acro_account_characters`,
`acro_bans`, `acro_auth_audit`. The service can share the game's database or have its own.

## Checked

- `AcroAuthTests` (PostgreSQL in Docker, `ACRO_TEST_DATABASE_URL`): Argon2 reference vectors;
  register / login / refresh rotation / reuse revocation / logout; lockout and the address limit;
  account, network and expired bans; names per realm, races, classes, the cap, delete, selection only
  by the owner, offline and full realms; verification; signed heartbeats; the HTTP API through
  URLSession and the socket transport (errors, CORS, the remembered refresh token); HTTPS with its own
  certificate (refused when verifying a self-signed one, plaintext refused).
- **The item's "done when"** (`aCharacterFollowsItsAccountToAnotherDevice`): the service on an HTTP
  port, a `DedicatedServer` with PostgreSQL stores and the shared key on a UDP port, and two
  devices (separate login clients, session files and sockets). Device 1 registers, makes a
  character, selects it, joins with the token, walks over 2 m and picks up a sword (a module request;
  the client's inventory shows it), and leaves; the game server restarts (nothing in memory); device 1
  logs out. Device 2 logs in with the password, lists the same character, selects it, joins, and its
  avatar appears at the same position (within 0.3 m) with the sword in its inventory, loaded
  (`stored: true`) under `character-<id>`. Another account can't select it. Neither log contains the
  password or any token.
- By hand, as processes: `AcroLoginServer serve` with two realms, `GameRunner SampleGame --server
  --avatars --database …`, then two `GameRunner SampleGame --login … --headless` clients with
  different user data folders: the first registered "Nova" and walked; the second logged in, got
  `character.loaded … stored=true` and spawned at the stored position (`acro_characters`). The
  realm showed online with capacity 16 from `/healthz`. The windowed screens were checked by
  screenshot (login, character select).

## Not done yet

- No web build check in a browser yet (the screens and `fetch` transport compile for wasm but
  weren't run in Playwright).
- Rate limits are per process (in memory): several service processes behind a load balancer each
  count on their own. Lockouts and bans are in the database and shared.
- No password reset or email change flow; no "log out everywhere" or session list call (the table
  has them); no account deletion API (GDPR) beyond the database.
- No 2FA / TOTP, no CAPTCHA or proof-of-work on registration, no breached-password check.
- One realm = one address list: no gateway or zone routing (item 16) and no queue when a realm is
  full (selection is refused).
- Game servers don't send heartbeats themselves (the monitor polls `/healthz`, which must be reachable
  from the service: keep it on a private network); the heartbeat call is for orchestrators.
- Deleted characters' game data isn't purged; names have no reservation period or profanity filter.
- Key rotation (two token keys at once) isn't supported (as for item 3).
- `AcroLoginGame` is functional, not pretty: the character list shows no preview of each character
  (only the create screen has one), no realm list screen of its own, no gamepad-specific hints.
- The appearance JSON is validated by the game server against its races, not by the account
  service (which checks only that it is a JSON object under 4 KB); changing an appearance after
  creation (a barber) has no endpoint yet.
