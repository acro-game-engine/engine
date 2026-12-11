// Dedicated servers run on macOS and Linux (POSIX sockets: UDPTransport, ServerHealthEndpoint).
#if canImport(Darwin) || canImport(Glibc)
#if canImport(Darwin)
import Darwin
#else
import Glibc
#endif
import Foundation
import EngineAssets
import EngineCore
import EngineNet
import EnginePhysics
import EngineScene
import EngineGameplay
import EngineViewport
import EngineKit
import EngineGameUI

// A dedicated game server (docs/Server.md): a game module's world simulated at a fixed tick
// (20 Hz by default) with no window, GPU or audio, served to clients by a `NetServer` over UDP
// and WebSocket (browsers; `--ws-port`, wss:// with `--cert` / `--key`) into the same world,
// with a health endpoint (`GET /healthz`), structured logs and a graceful shutdown on SIGTERM
// or SIGINT (stop accepting clients, run the shutdown hooks and save, disconnect everyone).
//
// The exported server (`Editor --build-server`, `game.buildServer`) runs `GameServer.main`,
// which loads the game module's cooked start scene from the pack; `GameRunner <module>
// [scene] --server` runs the same server from a scene file or the module's networked world.
//
// Rendering isn't involved at all: the tick is the simulation's (`world.update` with the tick's
// dt, which runs the fixed steps inside it) and the network's (snapshots at `snapshotRate`).
// Games that need an `Engine` on the server (a `Game` whose setup makes GPU resources) can run
// it on the null graphics backend instead (`--backend null`).

/// How a `DedicatedServer` runs (command-line flags in `apply(flag:value:)`).
public struct DedicatedServerOptions: Equatable, Sendable {
    /// Which entities replicate: `auto` replicates every entity with a Transform (Transform,
    /// MeshRenderer, Name) when none is marked `Replicated`, else only the marked ones; `all`
    /// always every one; `marked` only the marked ones.
    public enum Replication: String, Sendable, Codable, CaseIterable { case auto, all, marked }

    /// The UDP address clients connect to.
    public var host = "::" // dual-stack: IPv6 and IPv4 clients (falls back to 0.0.0.0)
    public var port: UInt16 = 7777
    /// The WebSocket port (TCP, on `host`) for browser clients and native `ws://` / `wss://`
    /// clients (`--ws-port`); nil turns it off (`--no-ws`), 0 picks a free one. UDP and
    /// WebSocket clients join the same world (`MultiTransport`).
    public var webSocketPort: UInt16? = 7778
    /// A PEM certificate chain and private key (`--cert`, `--key`): the WebSocket port is then
    /// wss:// (TLS through the system's OpenSSL, see docs/Networking.md "Transports").
    public var certificatePath: String?
    public var keyPath: String?
    /// The WebTransport port (UDP, on `host`; `--wt-port`, 7779 by convention): browsers get
    /// unreliable datagrams over HTTP/3 instead of WebSocket's TCP. Needs `certificatePath` /
    /// `keyPath` and ngtcp2 with its OpenSSL 3.5+ or GnuTLS helper at run time (docs/Networking.md
    /// "WebTransport"); nil (the default) turns it off, 0 picks a free one.
    public var webTransportPort: UInt16?
    /// Seconds between WebSocket keep-alive pings (`--ws-ping`; 0 turns them off). A
    /// connection that answers nothing for three intervals is closed.
    public var webSocketPingInterval: Double = 15
    /// Simulation ticks per second (`--tick-rate`, 1 to 240).
    public var tickRate: Double = 20
    /// Snapshots per second to each client; nil: one per tick.
    public var snapshotRate: Double?
    /// Clients beyond this are turned away (`serverFull`).
    public var maxClients = 16
    /// The health endpoint's TCP port (`GET /healthz`); nil turns it off, 0 picks a free one.
    public var healthPort: UInt16? = 8080
    public var healthHost = "0.0.0.0"
    /// Stop after this many seconds of simulation (scripts and tests).
    public var duration: Double?
    public var replication = Replication.auto
    /// Give every client a character to move (`--avatars`): see `DedicatedServer.avatars`.
    public var avatars = false
    /// Make the networked gameplay services (`NetGameplayServer`: abilities, targeting,
    /// inventories, loot, vendors, quests) after the module's message handlers; `--no-gameplay`
    /// turns them off (a module can also opt out or change them: `GameModule.netGameplay`).
    public var gameplay = true
    /// Seconds between `server.stats` log lines.
    public var statsInterval: Double = 60
    /// A save slot (`--save-slot`): the world's `Saveable` entities are restored from it at
    /// start, saved every `autosaveInterval` and on shutdown (under `ENGINE_USER_DATA_DIR`, or
    /// the user data folder of `saveApp`).
    public var saveSlot: String?
    public var saveApp = "AcroServer"
    public var autosaveInterval: Double = 300
    /// The gameplay stores' database (`--database postgres://user:password@host:5432/db`, or the
    /// ACRO_DATABASE_URL environment variable): inventories, quests and characters persist there
    /// (`GameplayStores`; needs an executable that links EngineDB). Without it they use save game
    /// slots beside `saveSlot`'s, or memory.
    public var databaseURL: String?
    /// Seconds between periodic character saves (`--character-save`; 0: only on logout, handoff and shutdown).
    public var characterSaveInterval: Double = 60
    /// Snapshot payload bytes per second per client (`NetServer.bandwidthLimit`).
    public var bandwidthLimit: Int?
    /// Interest management (`NetServer.relevance`, docs/Networking.md "Interest management"):
    /// `--relevance <radius m>` turns it on (each client gets the entities within the radius of
    /// its player, 20 / 10 / 5 Hz by distance); `--relevance-cell <m>` sets the grid cell (32).
    /// Off by default: every replicated entity goes to every client.
    public var relevanceRadius: Float?
    public var relevanceCellSize: Float?
    public var logFormat = ServerLogFormat.json
    /// Connect tokens (docs/Server.md "Connect tokens"): the key the login service shares with
    /// the game servers (`--token-key <64 hex digits>`, or the `ACRO_TOKEN_KEY` environment
    /// variable, which keeps it off the command line and out of process listings). With a key,
    /// only clients with a valid connect token connect, and packets are encrypted (UDP, ws://) or
    /// protected by TLS (wss://). Without one the server runs in insecure development mode and
    /// says so loudly in its log.
    public var tokenKey: NetKey?
    /// `--insecure-dev`: no tokens, no encryption, even when `ACRO_TOKEN_KEY` is set.
    public var insecureDevelopment = false
    /// The tokens' protocol id (`--token-protocol`, decimal or 0x hex): the login service issues
    /// tokens for it. Default "ACROGAME".
    public var tokenProtocolID = DedicatedServerOptions.defaultTokenProtocolID
    /// The server's public addresses as the login service writes them into tokens (`--token-address
    /// host:port`, repeatable); a token must name one. Empty: any (every server shares the key).
    public var tokenServerAddresses: [String] = []
    /// A multi-zone world (`--world world.json`, ACRO_NEEDS 16; docs/Server.md "Multi-zone worlds")
    /// and the zone of it this server owns (`--zone <id>`). The zone's ports, health port and token
    /// addresses come from the file unless given on the command line.
    public var worldConfigPath: String?
    public var zoneID: String?
    /// An instance host of a multi-zone world (`--world world.json --instance-host <id>`, ACRO_NEEDS
    /// 17; docs/Server.md "Instances"): the process runs instances (`InstanceHost`) instead of one
    /// world. `--instance-dedicated` (the world service starts one per raid or battleground) with
    /// `--instance-port`: a host of one instance on that port, gone when it closes.
    public var instanceHostID: String?
    public var instanceDedicated = false
    public var instancePort: UInt16?
    /// The GM tools' remote MCP endpoint (`--gm-port`, off by default; docs/LiveOps.md).
    public var gm = GMEndpointOptions()
    public static let defaultTokenProtocolID: UInt64 = 0x454D_4147_4F52_4341 // "ACROGAME" little-endian

    public init() {}

    /// The environment variable a server reads its token key from (when `--token-key` isn't given).
    public static let tokenKeyEnvironmentVariable = "ACRO_TOKEN_KEY"

    /// The connect-token policy these options ask for: `tokenKey`, else `ACRO_TOKEN_KEY` from
    /// `environment` (unless `insecureDevelopment`), else insecure development mode. A malformed
    /// environment key fails closed (a random key: nobody connects) with `problem` set.
    public func security(environment: [String: String] = ProcessInfo.processInfo.environment)
        -> (security: NetServerSecurity, source: String, problem: String?) {
        if insecureDevelopment { return (.insecureDevelopment, "--insecure-dev", nil) }
        func secure(_ key: NetKey) -> NetServerSecurity {
            .connectTokens(NetConnectTokenValidator(key: key, protocolID: tokenProtocolID,
                                                    serverAddresses: tokenServerAddresses.isEmpty ? nil : Set(tokenServerAddresses)))
        }
        if let tokenKey { return (secure(tokenKey), "--token-key", nil) }
        if let text = environment[Self.tokenKeyEnvironmentVariable], !text.isEmpty {
            guard let key = NetKey(hex: text.trimmingCharacters(in: .whitespacesAndNewlines)) else {
                return (secure(.random()), Self.tokenKeyEnvironmentVariable,
                        "\(Self.tokenKeyEnvironmentVariable) isn't 64 hex digits: no client can connect until it is fixed")
            }
            return (secure(key), Self.tokenKeyEnvironmentVariable, nil)
        }
        return (.insecureDevelopment, "no key", nil)
    }

    /// The token key these options use (`--token-key`, else a well-formed `ACRO_TOKEN_KEY`), nil in
    /// insecure mode. Zone servers issue standby and redirect tokens with it.
    public func resolvedTokenKey(environment: [String: String] = ProcessInfo.processInfo.environment) -> NetKey? {
        if insecureDevelopment { return nil }
        if let tokenKey { return tokenKey }
        return environment[Self.tokenKeyEnvironmentVariable].flatMap { NetKey(hex: $0.trimmingCharacters(in: .whitespacesAndNewlines)) }
    }

    /// Applies the zone's settings (ports, health port, token addresses), keeping what the command
    /// line set explicitly (`explicit`: the flags given).
    public mutating func applyZone(_ zone: ZoneDefinition, explicit: Set<String> = []) {
        if !explicit.contains("--port") { port = zone.port }
        if !explicit.contains("--ws-port") && !explicit.contains("--no-ws") { webSocketPort = zone.webSocketPort }
        if !explicit.contains("--health-port") && !explicit.contains("--no-health") { healthPort = zone.healthPort }
        if tokenServerAddresses.isEmpty { tokenServerAddresses = zone.addresses }
        if relevanceRadius == nil { relevanceRadius = 100 }
    }

    /// The flags `apply` understands, for usage lines.
    public static let usage = """
        [--host ::] [--port 7777] [--ws-port 7778 | --no-ws] [--wt-port 7779] [--cert <chain.pem> --key <key.pem>] [--ws-ping 15] [--tick-rate 20] [--snapshot-rate <hz>] [--max-clients 16]
        [--health-port 8080 | --no-health] [--log json|text] [--avatars] [--no-gameplay] [--replicate auto|all|marked]
        [--save-slot <name>] [--autosave <seconds>] [--database <postgres://…> (or ACRO_DATABASE_URL)] [--character-save <seconds>]
        [--bandwidth <bytes/s>] [--relevance <m> [--relevance-cell <m>]] [--stats-interval <seconds>] [--duration <seconds>]
        [--token-key <hex> (or ACRO_TOKEN_KEY) | --insecure-dev] [--token-protocol <id>] [--token-address <host:port>]...
        [--world <world.json> --zone <id>]   (a zone server of a multi-zone world)
        [--world <world.json> --instance-host <id> [--instance-dedicated --instance-port <p>]]   (an instance host)
        """

    /// Applies one command-line flag (`value` pulls the next argument); false when `flag` isn't a server flag.
    public mutating func apply(flag: String, value: () throws -> String) throws -> Bool {
        func number(_ flag: String, _ range: ClosedRange<Double>) throws -> Double {
            let text = try value()
            guard let number = Double(text), range.contains(number) else { throw ServerError("\(flag) needs a number in \(range.lowerBound)...\(range.upperBound), not '\(text)'") }
            return number
        }
        func portNumber(_ flag: String) throws -> UInt16 {
            let text = try value()
            guard let port = UInt16(text) else { throw ServerError("\(flag) needs a port number, not '\(text)'") }
            return port
        }
        switch flag {
        case "--host": host = try value()
        case "--port": port = try portNumber(flag)
        case "--ws-port": webSocketPort = try portNumber(flag)
        case "--no-ws": webSocketPort = nil
        case "--wt-port": webTransportPort = try portNumber(flag)
        case "--cert": certificatePath = try value()
        case "--key": keyPath = try value()
        case "--ws-ping": webSocketPingInterval = try number(flag, 0...3600)
        case "--tick-rate": tickRate = try number(flag, 1...240)
        case "--snapshot-rate": snapshotRate = try number(flag, 1...240)
        case "--max-clients": maxClients = Int(try number(flag, 1...4096))
        case "--health-port": healthPort = try portNumber(flag)
        case "--health-host": healthHost = try value()
        case "--no-health": healthPort = nil
        case "--duration": duration = try number(flag, 0.001...1e9)
        case "--avatars": avatars = true
        case "--no-gameplay": gameplay = false
        case "--stats-interval": statsInterval = try number(flag, 0.1...1e6)
        case "--save-slot": saveSlot = try value()
        case "--autosave": autosaveInterval = try number(flag, 0...1e9)
        case "--database": databaseURL = try value()
        case "--character-save": characterSaveInterval = try number(flag, 0...1e9)
        case "--bandwidth": bandwidthLimit = Int(try number(flag, 100...1e9))
        case "--relevance": relevanceRadius = Float(try number(flag, 1...1e6))
        case "--relevance-cell": relevanceCellSize = Float(try number(flag, 1...1e6))
        case "--token-key":
            let text = try value()
            guard let key = NetKey(hex: text) else { throw ServerError("--token-key needs 64 hex digits (a 32-byte key)") }
            guard !insecureDevelopment else { throw ServerError("--token-key and --insecure-dev contradict each other") }
            tokenKey = key
        case "--insecure-dev":
            guard tokenKey == nil else { throw ServerError("--token-key and --insecure-dev contradict each other") }
            insecureDevelopment = true
        case "--token-protocol":
            let text = try value()
            let parsed = text.hasPrefix("0x") ? UInt64(text.dropFirst(2), radix: 16) : UInt64(text)
            guard let id = parsed else { throw ServerError("--token-protocol needs a number (decimal or 0x hex), not '\(text)'") }
            tokenProtocolID = id
        case "--token-address": tokenServerAddresses.append(try value())
        case "--world": worldConfigPath = try value()
        case "--zone": zoneID = try value()
        case "--instance-host": instanceHostID = try value()
        case "--instance-dedicated": instanceDedicated = true
        case "--instance-port": instancePort = try portNumber(flag)
        case "--replicate":
            let text = try value()
            guard let mode = Replication(rawValue: text) else { throw ServerError("--replicate is auto, all or marked, not '\(text)'") }
            replication = mode
        case "--log":
            let text = try value()
            guard let format = ServerLogFormat(rawValue: text) else { throw ServerError("--log is json or text, not '\(text)'") }
            logFormat = format
        default: return try gm.apply(flag: flag, value: value)
        }
        return true
    }
}

/// What `GET /healthz` answers (JSON), and the numbers of the `server.stats` log line.
public struct DedicatedServerHealth: Codable, Equatable, Sendable {
    /// "ok", or "stopping" during a shutdown (answered with HTTP 503 so load balancers drain).
    public var status: String
    public var name: String
    public var scene: String?
    public var version: String
    public var uptimeSeconds: Double
    /// The configured tick rate, and the one measured over the last `statsInterval` (or since start).
    public var tickRate: Double
    public var measuredTickRate: Double
    public var ticks: Int
    /// Mean and worst tick (simulation + network) in milliseconds, over the last `statsInterval`.
    public var tickMsMean: Double
    public var tickMsMax: Double
    /// Times the loop fell more than 5 ticks behind and skipped ahead.
    public var overruns: Int
    public var clients: Int
    public var maxClients: Int
    public var entities: Int
    public var replicatedEntities: Int
    public var port: UInt16
    /// This process's CPU use (user + system) over the last `statsInterval`, percent of one core.
    public var cpuPercent: Double
    /// Resident memory (Linux: current, from /proc; macOS: peak), in MB.
    public var memoryMB: Double
    /// Bytes per second to and from all clients, over the last second.
    public var bytesOutPerSecond: Double
    public var bytesInPerSecond: Double
    /// Connected clients per transport: "udp", "websocket" (ws:// and wss://), "webtransport".
    public var clientsByTransport: [String: Int] = [:]
    /// The WebSocket port, when there is one, and whether it is wss://.
    public var webSocketPort: UInt16?
    public var webSocketSecure: Bool?
    /// Open WebSocket connections (clients, and connections still handshaking or closing).
    public var webSocketConnections: Int?
    /// The WebTransport port, when there is one, its open QUIC connections, and the SHA-256 of
    /// its certificate (hex; browsers take it as `serverCertificateHashes` for self-signed ones).
    public var webTransportPort: UInt16?
    public var webTransportConnections: Int?
    public var webTransportCertificateHash: String?
    /// Clients need connect tokens (false: insecure development mode).
    public var connectTokens: Bool?
    /// Packets the security layer dropped (bad tokens, forged, replayed, rate-limited...).
    public var securityDropped: Int?
    /// The server profiler's summary (tick mean / p95 / max over the last 200 ticks, phase
    /// means, the slowest systems); `GET /profile` has every system.
    public var profile: ServerProfileSummary?
    /// The gameplay stores (database or save game slots), when the server has them.
    public var database: GameplayStoreHealth?
    /// The zone role (multi-zone worlds): players, links, handoffs.
    public var zone: ZoneServer.Status?
    /// The instance role: its id, map, players, match.
    public var instance: InstanceStatus?
}

@MainActor
public final class DedicatedServer {
    public let options: DedicatedServerOptions
    public let world: World
    public let net: NetServer
    /// Typed gameplay messages (NetMessages.swift) over `net`: the game module registers its
    /// handlers here (`GameModule.netMessages`). Clients must send the same protocol version
    /// (`NetClientMessages`) or are told to update; `.connected` comes after that check.
    public let messages: NetServerMessages
    /// The networked gameplay services (abilities, targeting, inventories, loot, vendors, quests:
    /// EngineNet/Net/GameplayNet.swift), made after the module's handlers unless
    /// `options.gameplay` is off or the module's configuration has no services. Updated every
    /// tick after the messages. Its stores are save game slots `<slot>.inventories` / `<slot>.quests`
    /// with `--save-slot`, else memory.
    public private(set) var gameplay: NetGameplayServer?
    public let log: ServerLog
    /// Per-system and per-phase time per tick over the last 200 ticks (`/healthz` has a
    /// summary, `GET /profile` the report).
    public let profiler: ServerProfiler
    /// The game's name (the module's) and start scene, for the log and `/healthz`.
    public let name: String
    public let scene: String?
    /// The server that is running, so game code (a module's systems) can reach it: hook its
    /// events (`onClientConnected`, `onMessage`, `onShutdown`) or send messages through `net`.
    public private(set) static weak var current: DedicatedServer?

    public var onClientConnected: [@MainActor (NetClientID) -> Void] = []
    public var onClientDisconnected: [@MainActor (NetClientID, NetDisconnectReason) -> Void] = []
    /// Reliable messages from clients (`NetClient.send(message:)`), in order.
    public var onMessage: [@MainActor (NetClientID, [UInt8]) -> Void] = []
    /// Run when the server shuts down, before the save and before clients are disconnected:
    /// flush the game's own state here.
    public var onShutdown: [@MainActor () -> Void] = []

    /// Ticks simulated so far, and the simulation time (ticks / tick rate).
    public private(set) var tick = 0
    public var time: Double { Double(tick) / options.tickRate }
    /// With `options.avatars`, each client's character: spawned when it connects (a
    /// `CharacterController` with a Transform, Name and MeshRenderer, replicated with an exact
    /// Transform), moved by the `NetCharacterInput`s it sends, despawned when it leaves. The
    /// client learns its entity's `EntityID` from a 16-byte reliable message (high then low
    /// half, little-endian), as in the `netcharacter` demo.
    public internal(set) var avatars: [NetClientID: Entity] = [:]
    /// Why the server is stopping (`requestStop`), once it is.
    public private(set) var stopReason: String?
    public private(set) var isStopped = false
    /// The health endpoint while `run` serves it.
    public private(set) var healthEndpoint: ServerHealthEndpoint?
    /// The gameplay stores (`openStores`, which `run` calls): database, save game slots or nil (memory).
    public private(set) var stores: GameplayStores?
    /// The zone role in a multi-zone world (`--world`, `--zone`), nil otherwise.
    public private(set) var zone: ZoneServer?
    /// The instance role (ACRO_NEEDS 17): this server runs one instance of an instance host.
    public internal(set) var instance: InstanceServer?
    /// Why the zone role couldn't start (thrown by `run`).
    private var zoneError: String?
    /// Avatars frozen for a zone handoff: their inputs are ignored.
    private var frozen: Set<NetClientID> = []
    /// Why the stores couldn't be opened (thrown by `openStores` / `run`).
    private var storeError: (any Error)?
    private var storesOpened = false
    /// The GM tools on this server (docs/LiveOps.md): the remote endpoint's, the world service's
    /// forwarded calls' and staff chat commands' implementation.
    public internal(set) var gm: GMService!
    /// The GM tools' remote MCP endpoint (`--gm-port`; nil when off).
    public private(set) var gmEndpoint: GMEndpoint?
    /// Prometheus metrics (`GET /metrics` on the health port; docs/LiveOps.md "Metrics").
    public let metrics = MetricsRegistry()
    var connects = 0
    var disconnectReasons: [String: Int] = [:]
    var lastMetricsScrape: Double?

    private let replicatesAll: Bool
    private let hasGround: Bool
    /// Where the connect-token policy came from ("--token-key", "ACRO_TOKEN_KEY", "--insecure-dev", "no key").
    private let securitySource: String
    private var avatarInputTime: [NetClientID: Double] = [:]
    private var connectedAt: [NetClientID: Double] = [:]
    private var startWall = DedicatedServer.monotonic()
    private var overruns = 0
    /// The measuring window: its wall-clock start, ticks, busy and worst tick seconds, CPU seconds at its start.
    private var window = (start: DedicatedServer.monotonic(), ticks: 0, busy: 0.0, worst: 0.0, cpu: DedicatedServer.cpuSeconds())
    private var lastWindow: (rate: Double, mean: Double, worst: Double, cpu: Double)?
    private var nextStats: Double
    private var nextAutosave: Double

    /// A server for `world` (its systems already added: the module's, physics…) on `transport`.
    /// `protocolVersion` and `registerMessages` are the game's typed messages
    /// (`GameModule.netProtocolVersion`, `registerServerMessages`); `gameplay` the networked
    /// gameplay services it makes after them (`GameModule.gameplayServerConfiguration()`). A world
    /// without the gameplay systems (`addGameplay`) gets them, reading tables from `assets`.
    public init(world: World, transport: any NetTransport, options: DedicatedServerOptions, name: String, scene: String? = nil,
                log: ServerLog? = nil, protocolVersion: UInt32 = 1, registerMessages: (@MainActor (NetServerMessages) -> Void)? = nil,
                gameplay: NetGameplayServer.Configuration = NetGameplayServer.Configuration(),
                assets: @escaping () -> AssetDatabase? = { nil }, stores givenStores: GameplayStores? = nil) {
        self.options = options
        self.world = world
        self.name = name
        self.scene = scene
        self.log = log ?? ServerLog(format: options.logFormat)
        let security = options.security()
        securitySource = security.source
        net = NetServer(world: world, transport: transport, security: security.security)
        if let problem = security.problem { self.log.error("server.tokenKey", ["message": .string(problem)]) }
        net.maxClients = options.maxClients
        net.sendInterval = 1 / (options.snapshotRate ?? options.tickRate)
        net.bandwidthLimit = options.bandwidthLimit
        if options.relevanceRadius != nil || options.relevanceCellSize != nil {
            var settings = NetRelevanceSettings()
            if let radius = options.relevanceRadius { settings.radius = radius }
            if let cell = options.relevanceCellSize { settings.cellSize = cell }
            net.relevance = settings
        }
        messages = NetServerMessages(server: net, protocolVersion: protocolVersion)
        profiler = ServerProfiler(world: world)
        registerMessages?(messages)
        // A zone of a multi-zone world: the world file, and the social bus between the zone servers.
        var gameplay = gameplay
        var zoneSetup: (ZoneWorldConfig, ZoneDefinition)?
        if let path = options.worldConfigPath {
            do {
                let config = try ZoneWorldConfig.load(path: path)
                guard let id = options.zoneID, let definition = config.zone(id: id) else {
                    throw ZoneConfigError("--zone must name one of \(config.zones.map(\.id).joined(separator: ", "))")
                }
                zoneSetup = (config, definition)
                gameplay.socialNode = ZoneServer.socialNode(id)
                if gameplay.socialBus == nil, let url = GameplayStores.databaseURL(options: options), let opener = ZoneServer.socialBusOpener {
                    gameplay.socialBus = try opener(url, ZoneServer.socialNode(id), self.log)
                } else if gameplay.socialBus == nil {
                    self.log.warning("zone.noSocialBus", ["message": .string("no database: chat, groups and guilds stay on this zone server")])
                }
            } catch {
                zoneError = "\(error)"
                self.log.error("zone.failed", ["error": .string("\(error)")])
            }
        }
        // The gameplay stores, one selection for everything (GameplayStores.make): the database
        // (`--database`), else save game slots beside `--save-slot`, else memory when the gameplay
        // services run. A failure to open them is thrown by `run` (`openStores`).
        let runsGameplay = options.gameplay && !gameplay.services.isEmpty
        var opened: GameplayStores?
        do {
            opened = try givenStores ?? GameplayStores.make(options: options, saves: SaveGames(app: options.saveApp), log: self.log)
        } catch {
            storeError = error
            self.log.error("stores.failed", ["error": .string("\(error)")])
        }
        if opened == nil, runsGameplay, storeError == nil { opened = GameplayStores.memory() }
        if let opened {
            if world.items.store == nil && world.quests.store == nil {
                opened.install(in: world)
                world.characters.saveInterval = options.characterSaveInterval
                world.characters.scene = scene ?? ""
                stores = opened
            } else {
                self.log.warning("stores.skipped", ["message": .string("the module set its own inventory or quest store; --database / --save-slot stores aren't used")])
            }
        }
        if runsGameplay {
            if !world.systemNames(in: .update).contains(GameplaySystems.abilitiesSystemName) {
                world.addGameplay(input: nil, assets: assets)
            }
            // NetGameplayStores() keeps the world's stores (installed above, or the module's).
            self.gameplay = NetGameplayServer(messages: messages, world: world, stores: NetGameplayStores(), configuration: gameplay)
        }
        replicatesAll = options.replication == .all || (options.replication == .auto && world.count(of: Replicated.self) == 0)
        hasGround = world.count(of: Collider.self) > 0
        nextStats = options.statsInterval
        nextAutosave = options.autosaveInterval
        if replicatesAll { Self.markReplicated(world) }
        if options.avatars && !world.systemNames(in: .fixedUpdate).contains("character") {
            // Characters move in the world's fixed steps ("character", PhysicsECS.swift).
            world.addPhysics(PhysicsWorld())
        }
        if let (config, definition) = zoneSetup {
            let zone = ZoneServer(config: config, zone: definition, server: self, tokenKey: options.resolvedTokenKey())
            if let problem = zone.problem {
                zoneError = problem
                self.log.error("zone.failed", ["error": .string(problem)])
            }
            if net.relevance == nil { net.relevance = NetRelevanceSettings() }
            self.zone = zone
        }
        setUpLiveOps()
        Self.current = self
    }

    // MARK: Transports

    /// The transport `options` ask for: UDP on `host:port` (`::`: dual-stack), plus a
    /// WebSocket listener on `webSocketPort` (wss:// with `certificatePath` / `keyPath`) and a
    /// WebTransport one on `webTransportPort`, in a `MultiTransport`, so UDP and browser clients
    /// join the same world.
    public static func makeTransport(options: DedicatedServerOptions) throws -> any NetTransport {
        let udp = options.host == "::" ? try UDPTransport.dualStack(port: options.port)
            : try UDPTransport(host: options.host, port: options.port)
        guard options.webSocketPort != nil || options.webTransportPort != nil else { return udp }
        var certificate: NetTLSCertificate?
        switch (options.certificatePath, options.keyPath) {
        case (nil, nil): certificate = nil
        case (let chain?, let key?): certificate = NetTLSCertificate(certificateChainPath: chain, privateKeyPath: key)
        default: throw ServerError("--cert and --key go together (a PEM certificate chain and its private key)")
        }
        var transports: [any NetTransport] = [udp]
        if let wtPort = options.webTransportPort {
            guard let certificate else {
                throw ServerError("--wt-port needs --cert and --key (WebTransport is TLS 1.3; for local tests a self-signed ECDSA "
                                  + "certificate valid at most 14 days, see docs/Server.md)")
            }
            do {
                transports.append(try WebTransportServerTransport(host: options.host, port: wtPort, certificate: certificate))
            } catch {
                throw ServerError("couldn't open the WebTransport port \(wtPort) (\(error)); install ngtcp2 or drop --wt-port")
            }
        }
        guard let wsPort = options.webSocketPort else { return transports.count == 1 ? udp : MultiTransport(transports) }
        let web: WebSocketServerTransport
        do {
            web = try WebSocketServerTransport(host: options.host, port: wsPort, certificate: certificate)
        } catch {
            throw ServerError("couldn't open the WebSocket port \(wsPort) (\(error)); pick another with --ws-port or turn it off with --no-ws")
        }
        let interval = options.webSocketPingInterval
        web.pingInterval = interval > 0 ? interval : nil
        web.idleTimeout = interval > 0 ? interval * 3 : nil
        transports.insert(web, at: 1)
        return MultiTransport(transports)
    }

    /// The UDP transport clients connect to (inside a `MultiTransport` or alone).
    public var udpTransport: UDPTransport? { Self.find(UDPTransport.self, in: net.transport) }
    /// The WebSocket listener, when there is one.
    public var webSocketTransport: WebSocketServerTransport? { Self.find(WebSocketServerTransport.self, in: net.transport) }
    /// The WebTransport listener, when there is one.
    public var webTransportTransport: WebTransportServerTransport? { Self.find(WebTransportServerTransport.self, in: net.transport) }

    private static func find<T>(_ type: T.Type, in transport: any NetTransport) -> T? {
        if let match = transport as? T { return match }
        return (transport as? MultiTransport)?.transports.lazy.compactMap { $0 as? T }.first
    }

    /// The kind of transport `client` came over: "udp", "websocket", "loopback" or "other".
    public func transportName(of client: NetClientID) -> String {
        guard let peer = net.peer(of: client) else { return "other" }
        var transport: any NetTransport = net.transport
        if let multi = transport as? MultiTransport, let inner = multi.transport(of: peer) { transport = inner }
        switch transport {
        case is UDPTransport: return "udp"
        case is WebSocketServerTransport: return "websocket"
        case is WebTransportServerTransport: return "webtransport"
        case is LoopbackTransport: return "loopback"
        default: return "other"
        }
    }

    // MARK: Worlds

    /// What `GameRunner --server` replicates of an entity with a Transform when nothing is marked.
    public static var autoReplicatedComponents: [String] { NetWorld.autoReplicatedComponents }

    /// A world whose entities without ids get them in spawn / load order ("network" numbering),
    /// the same on the server and on clients that build the same starting world, so a client's
    /// scene entities match the server's (Net phase 4). Turn `assignsEntityIDs` off after loading.
    public static func numberedWorld() -> World { NetWorld.numbered() }

    /// Marks every entity with a Transform and no `Replicated` with the auto components.
    public static func markReplicated(_ world: World) { NetWorld.markReplicated(world) }

    // MARK: Ticking

    /// One tick: the module's systems and physics (`world.update`), avatar inputs, the network
    /// (receive, timeouts, a snapshot when due), events, the periodic stats and autosave.
    public func step() {
        let dt = 1 / options.tickRate
        let started = Self.monotonic()
        if replicatesAll { Self.markReplicated(world) }
        if options.avatars { applyAvatarInputs() }
        world.update(dt: dt)
        let simulated = Self.monotonic()
        tick += 1
        net.update(time: time)
        handleEvents()
        gameplay?.update()
        zone?.update()
        instance?.update()
        gmEndpoint?.pump()
        gm.update()
        let busy = Self.monotonic() - started
        metrics.observe("acro_tick_duration_seconds", busy)
        profiler.record(tickMs: busy * 1000, simulationMs: (simulated - started) * 1000, net: net.lastTimings)
        window.ticks += 1
        window.busy += busy
        window.worst = max(window.worst, busy)
        if time >= nextStats {
            nextStats += options.statsInterval
            closeWindow()
            logStats()
        }
        if stores != nil { world.updateCharacterSaves(time: time) }
        if options.saveSlot != nil, options.autosaveInterval > 0, time >= nextAutosave {
            nextAutosave += options.autosaveInterval
            save(reason: "autosave")
        }
    }

    private func handleEvents() {
        for event in messages.update(time: time) {
            switch event {
            case .connected(let client):
                if gm.isDenied(client) {
                    log.info("client.denied", ["client": .int(Int(client.value)), "reason": .string("banned on this server")])
                    net.disconnect(client, close: .kicked)
                    continue
                }
                connects += 1
                connectedAt[client] = time
                let address = net.peer(of: client).map { "\($0)" } ?? "?"
                log.info("client.connected", ["client": .int(Int(client.value)), "peer": .string(address), "transport": .string(transportName(of: client)),
                                              "clients": .int(net.clients.count)])
                if let zone {
                    zone.connected(client)
                } else if let instance {
                    instance.connected(client)
                } else if options.avatars {
                    attachPlayer(client, avatar: nil)
                }
                for hook in onClientConnected { hook(client) }
            case .disconnected(let client, let reason):
                disconnectReasons["\(reason)", default: 0] += 1
                if zone?.disconnected(client) != true, instance?.disconnected(client) != true { clientLeft(client, reason: "\(reason)") }
                for hook in onClientDisconnected { hook(client, reason) }
            case .message(let client, let bytes):
                if let zone, let control = ZoneControl(decoding: bytes) {
                    zone.receive(control, from: client)
                    continue
                }
                for hook in onMessage { hook(client, bytes) }
            }
        }
    }

    /// Gives `client` its character: `avatar` (a zone handoff's, already in the world) or a new
    /// one (`--avatars`), then the gameplay services' components and its stored character.
    func attachPlayer(_ client: NetClientID, avatar: Entity?) {
        if let avatar {
            adoptAvatar(avatar, for: client)
        } else if options.avatars {
            spawnAvatar(for: client)
        }
        if let avatar = avatars[client] {
            messages.players[client] = avatar
            gameplay?.preparePlayer(avatar, owner: NetGameplayServer.ownerName(client: client, token: net.connectToken(of: client)))
            loadCharacter(avatar, client: client)
        }
    }

    /// Stops treating `client`'s avatar as its (it moved to another zone server): no save, no despawn.
    func releaseAvatar(of client: NetClientID) {
        frozen.remove(client)
        if let avatar = avatars.removeValue(forKey: client) { net.owners[avatar] = nil }
        messages.players[client] = nil
        net.viewpoints[client] = nil
        avatarInputTime[client] = nil
    }

    /// Freezes `client`'s avatar for a zone handoff: its inputs are ignored and requests have no
    /// player, while its client keeps seeing what it saw (a viewpoint at the avatar, which it still owns).
    func freeze(_ client: NetClientID) {
        guard let avatar = avatars[client] else { return }
        frozen.insert(client)
        if var controller = world.get(CharacterController.self, for: avatar) {
            controller.moveVelocity = .zero
            controller.jump = false
            world.add(controller, to: avatar)
        }
        net.viewpoints[client] = world.get(Transform.self, for: avatar)?.position
        net.owners[avatar] = client
        messages.players[client] = nil
    }

    /// Undoes `freeze` (the handoff was aborted).
    func unfreeze(_ client: NetClientID) {
        frozen.remove(client)
        guard let avatar = avatars[client] else { return }
        net.owners[avatar] = nil
        net.viewpoints[client] = nil
        messages.players[client] = avatar
    }

    func clientLeft(_ client: NetClientID, reason: String) {
        frozen.remove(client)
        let seconds = connectedAt.removeValue(forKey: client).map { time - $0 } ?? 0
        if let avatar = avatars.removeValue(forKey: client) {
            if stores != nil, world.characters.tracked[avatar] != nil, !world.logoutCharacter(avatar) {
                log.error("character.saveFailed", ["client": .int(Int(client.value)), "error": .string(world.characters.stats.lastError)])
            }
            gameplay?.playerLeft(avatar)
            world.despawn(avatar)
        }
        messages.players[client] = nil
        avatarInputTime[client] = nil
        log.info("client.disconnected", ["client": .int(Int(client.value)), "reason": .string(reason), "seconds": .double(seconds),
                                         "clients": .int(net.clients.count)])
    }

    // MARK: Avatars

    /// A zone handoff's avatar (the mirror of the player, promoted) becomes `client`'s.
    private func adoptAvatar(_ entity: Entity, for client: NetClientID) {
        var controller = world.get(CharacterController.self, for: entity) ?? CharacterController()
        if !hasGround { controller.gravityScale = 0 }
        world.add(controller, to: entity)
        world.add(Replicated(components: [Transform.componentName, CharacterController.componentName, Name.componentName, MeshRenderer.componentName]
                                + (gameplay == nil ? [] : [Health.componentName, Target.componentName]), transform: .exact), to: entity)
        if !world.has(MeshRenderer.self, for: entity) { world.add(MeshRenderer(mesh: .cube), to: entity) }
        if !world.has(Name.self, for: entity) {
            // A fresh entity (a handoff completed from the presence row, a return from an instance).
            world.add(Name(net.connectToken(of: client).flatMap { NetTokenIdentity(userData: $0.userData)?.characterName } ?? "Player \(client.value)"), to: entity)
        }
        avatars[client] = entity
        avatarInputTime[client] = time
        guard let id = world.ensureID(of: entity) else { return }
        var bytes: [UInt8] = []
        for half in [id.high, id.low] { withUnsafeBytes(of: half.littleEndian) { bytes.append(contentsOf: $0) } }
        net.send(message: bytes, to: client)
    }

    private func spawnAvatar(for client: NetClientID) {
        var position = Vec3(0, 0.05, 0)
        // A spawn point the level marks by name, else the origin; players side by side.
        let spawnNames: Set<String> = ["PlayerSpawn", "SpawnPoint", "Spawn"]
        world.query(Name.self, Transform.self) { entity, name, _ in
            if spawnNames.contains(name.value) { position = Transform(matrix: world.worldMatrix(of: entity)).position }
        }
        position.x += Float(avatars.count) * 1.5
        var controller = CharacterController()
        // Nothing to stand on: float instead of falling forever.
        if !hasGround { controller.gravityScale = 0 }
        let entity = world.spawn(
            Transform(position: position), controller, Name(net.connectToken(of: client).flatMap { NetTokenIdentity(userData: $0.userData)?.characterName } ?? "Player \(client.value)"), MeshRenderer(mesh: .cube),
            Replicated(components: [Transform.componentName, CharacterController.componentName, Name.componentName, MeshRenderer.componentName]
                           + (gameplay == nil ? [] : [Health.componentName, Target.componentName]),
                       transform: .exact))
        // The character's look from the account service (ACRO_NEEDS 31): clients build it.
        world.appearances.buildsCharacters = false
        if world.applyTokenAppearance(entity, token: net.connectToken(of: client)) != nil {
            world.remove(MeshRenderer.self, from: entity)
            world.modify(Replicated.self, for: entity) { $0.components.removeAll { $0 == MeshRenderer.componentName } }
        }
        avatars[client] = entity
        avatarInputTime[client] = time
        guard let id = world.ensureID(of: entity) else { return }
        var bytes: [UInt8] = []
        for half in [id.high, id.low] { withUnsafeBytes(of: half.littleEndian) { bytes.append(contentsOf: $0) } }
        net.send(message: bytes, to: client)
    }

    /// The newest input of each client sets its character's move velocity and jump for this
    /// tick's fixed steps; a character whose client sent nothing for half a second stops.
    private func applyAvatarInputs() {
        for (client, entity) in avatars {
            let commands = net.takeInputs(from: client, max: 64)
            if frozen.contains(client) { continue }
            guard var controller = world.get(CharacterController.self, for: entity) else { continue }
            if let last = commands.last(where: { (try? NetCharacterInput(decoding: $0.bytes)) != nil }),
               let input = try? NetCharacterInput(decoding: last.bytes) {
                input.apply(to: &controller)
                avatarInputTime[client] = time
            } else if time - (avatarInputTime[client] ?? time) > 0.5 {
                controller.moveVelocity = .zero
                controller.jump = false
            }
            world.add(controller, to: entity)
        }
    }

    // MARK: Running

    /// Serves until a signal, `requestStop` or `options.duration`: ticks at `tickRate` against
    /// the monotonic clock (sleeping in between), answers the health endpoint every tick, then
    /// shuts down. Returns the exit status (0).
    public func run() throws -> Int32 {
        ServerSignals.install()
        try openStores()
        if let zoneError { throw ServerError("zone: \(zoneError)") }
        zone?.start()
        if let port = options.healthPort {
            healthEndpoint = try ServerHealthEndpoint(host: options.healthHost, port: port)
            healthEndpoint?.keepsQuery = true
        }
        if options.gm.port != nil { gmEndpoint = try startGMEndpoint() }
        restore()
        startWall = Self.monotonic()
        window = (startWall, 0, 0, 0, Self.cpuSeconds())
        log.log(.info, "server.started", startFields())
        if let opened = stores {
            let health = opened.health()
            log.info("stores.opened", ["backend": .string(opened.backend), "status": .string(health.status),
                                       "schemaVersion": .int(health.schemaVersion ?? 0)])
        }
        if !net.security.isSecure {
            log.warning("server.insecure", ["message": .string(
                "INSECURE development mode: no connect tokens, no encryption; anyone who can reach the ports connects and anyone on "
                + "the path can read and forge packets. Set ACRO_TOKEN_KEY (or --token-key) for anything public."),
                "source": .string(securitySource)])
        }
        let dt = 1 / options.tickRate
        var next = Self.monotonic()
        while stopReason == nil {
            if let signal = ServerSignals.take() { requestStop(reason: signal) ; break }
            if let duration = options.duration, time >= duration { requestStop(reason: "duration elapsed"); break }
            let now = Self.monotonic()
            if now < next {
                let wait = next - now
                usleep(UInt32(min(wait, 1) * 1_000_000))  // a signal cuts it short
                continue
            }
            step()
            pollHealth()
            next += dt
            let late = Self.monotonic() - next
            if late > 5 * dt {
                overruns += 1
                log.warning("server.overrun", ["behindSeconds": .double(late), "tick": .int(tick)])
                next = Self.monotonic()
            }
        }
        shutdown()
        return 0
    }

    /// Asks the loop to end after this tick (thread-safe only from the main actor; signals use `ServerSignals`).
    public func requestStop(reason: String) {
        if stopReason == nil { stopReason = reason }
    }

    /// The graceful shutdown: stop accepting clients (new ones are told the server is full),
    /// answer health checks with 503, run `onShutdown`, save, disconnect every client, close the
    /// health endpoint. `run` calls it; tests may call it directly. Runs once.
    public func shutdown() {
        guard !isStopped else { return }
        let reason = stopReason ?? "shutdown"
        stopReason = reason
        log.info("server.stopping", ["reason": .string(reason), "clients": .int(net.clients.count), "tick": .int(tick)])
        net.maxClients = 0
        pollHealth()
        for hook in onShutdown { hook() }
        flushStores()
        if options.saveSlot != nil { save(reason: "shutdown") }
        for client in net.clients {
            net.disconnect(client, close: .shutdown)
            clientLeft(client, reason: "server shutting down")
        }
        _ = net.pollEvents()
        // WebSocket clients get a close frame (1001, going away) and a clean TCP close before the
        // process exits; connections that never became clients are closed too.
        if let web = webSocketTransport {
            web.closeAll(reason: .shutdown)
            web.drain(timeout: 2)
        }
        // WebTransport sessions get a close capsule (1001) before their QUIC connections close.
        if let wt = webTransportTransport {
            wt.closeAll(reason: .shutdown)
            wt.drain(timeout: 2)
        }
        healthEndpoint?.close()
        healthEndpoint = nil
        gmEndpoint?.close()
        gmEndpoint = nil
        stores?.close()
        isStopped = true
        closeWindow()
        log.info("server.stopped", ["reason": .string(reason), "ticks": .int(tick), "uptimeSeconds": .double(Self.monotonic() - startWall),
                                    "snapshots": .int(Int(net.tick))])
        if Self.current === self { Self.current = nil }
    }

    /// Stops a server that shares its stores with others (an instance host's instance): clients
    /// are disconnected (their characters saved), nothing is closed but its own sockets (when it
    /// is released).
    func retire(reason: String) {
        guard !isStopped else { return }
        stopReason = reason
        net.maxClients = 0
        for client in net.clients {
            net.disconnect(client, close: .shutdown)
            clientLeft(client, reason: reason)
        }
        _ = net.pollEvents()
        isStopped = true
        if Self.current === self { Self.current = nil }
    }

    private func pollHealth() {
        healthEndpoint?.poll(now: Self.monotonic()) { method, path in
            response(method: method, path: path)
        }
    }

    /// The health endpoint's answer to `method path`.
    public func response(method: String, path: String) -> ServerHealthEndpoint.Response {
        guard method == "GET" || method == "HEAD" else {
            return .init(status: 405, body: "{\"error\":\"GET only\"}")
        }
        let (route, query) = WorldService.split(path)
        switch route {
        case "/metrics":
            return .init(status: 200, contentType: MetricsRegistry.contentType, body: metrics.render())
        case "/v1/gm/call":
            return forwardedGMCall(query)
        case "/healthz", "/health", "/":
            let health = self.health()
            let encoder = JSONEncoder()
            encoder.outputFormatting = [.sortedKeys, .withoutEscapingSlashes]
            let body = (try? encoder.encode(health)).map { String(decoding: $0, as: UTF8.self) } ?? "{}"
            return .init(status: health.status == "ok" ? 200 : 503, body: body)
        case "/profile":
            let encoder = JSONEncoder()
            encoder.outputFormatting = [.sortedKeys, .withoutEscapingSlashes]
            let body = (try? encoder.encode(profiler.report())).map { String(decoding: $0, as: UTF8.self) } ?? "{}"
            return .init(status: 200, body: body)
        default:
            return .init(status: 404, body: "{\"error\":\"not found\",\"endpoints\":[\"/healthz\",\"/profile\"]}")
        }
    }

    /// The numbers `/healthz` reports.
    public func health() -> DedicatedServerHealth {
        let current = currentWindow()
        var bytesOut = 0.0, bytesIn = 0.0
        for client in net.clients {
            guard let report = net.statsReport(for: client) else { continue }
            bytesOut += report.bytesOutPerSecond
            bytesIn += report.bytesInPerSecond
        }
        return DedicatedServerHealth(
            status: stopReason == nil ? "ok" : "stopping", name: name, scene: scene, version: EngineVersion.current,
            uptimeSeconds: (Self.monotonic() - startWall).rounded(toPlaces: 3), tickRate: options.tickRate,
            measuredTickRate: current.rate.rounded(toPlaces: 2), ticks: tick,
            tickMsMean: (current.mean * 1000).rounded(toPlaces: 3), tickMsMax: (current.worst * 1000).rounded(toPlaces: 3),
            overruns: overruns, clients: net.clients.count, maxClients: options.maxClients, entities: world.entityCount,
            replicatedEntities: world.count(of: Replicated.self), port: udpTransport?.port ?? options.port,
            cpuPercent: current.cpu.rounded(toPlaces: 2), memoryMB: (Double(Self.residentBytes()) / 1_048_576).rounded(toPlaces: 1),
            bytesOutPerSecond: bytesOut.rounded(toPlaces: 1), bytesInPerSecond: bytesIn.rounded(toPlaces: 1),
            clientsByTransport: clientsByTransport(), webSocketPort: webSocketTransport?.port,
            webSocketSecure: webSocketTransport?.isSecure, webSocketConnections: webSocketTransport?.connectionCount,
            webTransportPort: webTransportTransport?.port, webTransportConnections: webTransportTransport?.connectionCount,
            webTransportCertificateHash: webTransportTransport.map { Self.hex($0.certificateHash) },
            connectTokens: net.security.isSecure, securityDropped: net.securityStats.total, profile: profiler.summary(),
            database: stores?.health(), zone: zone?.health(), instance: instance?.status())
    }

    /// Connected clients per transport ("udp", "websocket"; every transport the server has, 0 included).
    public func clientsByTransport() -> [String: Int] {
        var counts: [String: Int] = [:]
        if udpTransport != nil { counts["udp"] = 0 }
        if webSocketTransport != nil { counts["websocket"] = 0 }
        if webTransportTransport != nil { counts["webtransport"] = 0 }
        for client in net.clients { counts[transportName(of: client), default: 0] += 1 }
        return counts
    }

    private func startFields() -> [(String, ServerLogValue)] {
        var fields: [(String, ServerLogValue)] = [
            ("name", .string(name)), ("version", .string(EngineVersion.current)),
            ("host", .string(options.host)), ("port", .int(Int(udpTransport?.port ?? options.port))),
            ("tickRate", .double(options.tickRate)), ("snapshotRate", .double(options.snapshotRate ?? options.tickRate)),
            ("maxClients", .int(options.maxClients)), ("entities", .int(world.entityCount)),
            ("replicated", .int(world.count(of: Replicated.self))), ("replicatesAll", .bool(replicatesAll)),
            ("avatars", .bool(options.avatars)), ("graphics", .string("none")), ("protocolVersion", .int(Int(messages.protocolVersion))),
            ("connectTokens", .bool(net.security.isSecure)), ("security", .string(securitySource)),
        ]
        if let scene { fields.insert(("scene", .string(scene)), at: 1) }
        if let web = webSocketTransport {
            fields.append(("wsPort", .int(Int(web.port))))
            fields.append(("wsSecure", .bool(web.isSecure)))
        }
        if let wt = webTransportTransport {
            fields.append(("wtPort", .int(Int(wt.port))))
            fields.append(("wtCertHash", .string(Self.hex(wt.certificateHash))))
        }
        if let health = healthEndpoint { fields.append(("healthPort", .int(Int(health.port)))) }
        if let slot = options.saveSlot { fields.append(("saveSlot", .string(slot))) }
        if let stores { fields.append(("stores", .string(stores.backend))) }
        if let relevance = net.relevance {
            fields.append(("relevanceRadius", .double(Double(relevance.radius))))
            fields.append(("relevanceCell", .double(Double(relevance.cellSize))))
        }
        return fields
    }

    private func logStats() {
        let health = health()
        log.info("server.stats", [
            "uptimeSeconds": .double(health.uptimeSeconds), "ticks": .int(health.ticks), "measuredTickRate": .double(health.measuredTickRate),
            "tickMsMean": .double(health.tickMsMean), "tickMsMax": .double(health.tickMsMax), "overruns": .int(health.overruns),
            "clients": .int(health.clients), "udpClients": .int(health.clientsByTransport["udp"] ?? 0),
            "wsClients": .int(health.clientsByTransport["websocket"] ?? 0), "wtClients": .int(health.clientsByTransport["webtransport"] ?? 0), "entities": .int(health.entities), "cpuPercent": .double(health.cpuPercent),
            "memoryMB": .double(health.memoryMB), "bytesOutPerSecond": .double(health.bytesOutPerSecond),
            "bytesInPerSecond": .double(health.bytesInPerSecond),
        ])
        for client in net.clients {
            guard let report = net.statsReport(for: client) else { continue }
            log.info("client.stats", ["client": .int(Int(client.value)), "rttMs": .double(report.rttMs ?? -1), "lossPercent": .double(report.lossPercent),
                                      "kbitOut": .double(report.bytesOutPerSecond * 8 / 1000), "kbitIn": .double(report.bytesInPerSecond * 8 / 1000),
                                      "lastSnapshotBytes": .int(report.lastSnapshotBytes ?? 0), "relevant": .int(report.relevantEntities ?? 0),
                                      "droppedByBudget": .int(report.droppedByBudget ?? 0)])
        }
    }

    /// Ends the current measuring window (tick rate, tick times, CPU) and starts the next.
    private func closeWindow() {
        lastWindow = currentWindow()
        window = (Self.monotonic(), 0, 0, 0, Self.cpuSeconds())
    }

    private func currentWindow() -> (rate: Double, mean: Double, worst: Double, cpu: Double) {
        let elapsed = Self.monotonic() - window.start
        guard window.ticks > 0, elapsed > 0 else { return lastWindow ?? (0, 0, 0, 0) }
        let cpu = (Self.cpuSeconds() - window.cpu) / elapsed * 100
        return (Double(window.ticks) / elapsed, window.busy / Double(window.ticks), window.worst, cpu)
    }

    /// Lowercase hex (certificate hashes).
    static func hex(_ bytes: [UInt8]) -> String {
        bytes.map { $0 < 16 ? "0" + String($0, radix: 16) : String($0, radix: 16) }.joined()
    }

    // MARK: Gameplay stores

    /// Finishes opening the gameplay stores the initializer picked and installed (`GameplayStores.make`:
    /// the database, save game slots, or memory when the gameplay services run): throws when they
    /// couldn't be opened (the database unreachable or its schema newer: the server then exits 1) and
    /// restores the vendors' stock. `run` calls it.
    public func openStores() throws {
        if let storeError { throw storeError }
        guard let opened = stores, !storesOpened else { return }
        storesOpened = true
        try world.loadVendorStock()
    }

    /// A connected player's character (an avatar with an owned `Inventory`): its record, inventory and
    /// buyback list from the stores, then saved periodically and on disconnect.
    private func loadCharacter(_ avatar: Entity, client: NetClientID) {
        guard stores != nil, let owner = world.get(Inventory.self, for: avatar)?.owner, !owner.isEmpty else { return }
        do {
            let found = try world.loadCharacter(for: avatar)
            log.info("character.loaded", ["client": .int(Int(client.value)), "owner": .string(owner), "stored": .bool(found)])
        } catch {
            log.error("character.loadFailed", ["client": .int(Int(client.value)), "owner": .string(owner), "error": .string("\(error)")])
        }
    }

    /// Saves every tracked character, buyback list and vendor stock (the shutdown calls it after `onShutdown`).
    public func flushStores() {
        guard stores != nil else { return }
        let tracked = world.characters.tracked.count
        let failed = world.saveCharacters(reason: "shutdown")
        if failed > 0 {
            log.error("stores.flushFailed", ["characters": .int(tracked), "failed": .int(failed), "error": .string(world.characters.stats.lastError)])
        } else {
            log.info("stores.flushed", ["characters": .int(tracked)])
        }
    }

    // MARK: Saves

    private var saves: SaveGames { SaveGames(app: options.saveApp) }

    private struct SaveState: Codable {
        var ticks: Int
        var time: Double
        var name: String
    }

    private func restore() {
        guard let slot = options.saveSlot, saves.exists(slot: slot) else { return }
        do {
            let game = try saves.load(slot: slot)
            let roots = try game.apply(to: world)
            log.info("save.restored", ["slot": .string(slot), "roots": .int(roots.count)])
        } catch {
            log.error("save.restoreFailed", ["slot": .string(slot), "error": .string("\(error)")])
        }
    }

    private func save(reason: String) {
        guard let slot = options.saveSlot else { return }
        do {
            try saves.save(slot: slot, state: SaveState(ticks: tick, time: time, name: name), world: world, sceneName: scene ?? "", playtime: time)
            log.info("save.written", ["slot": .string(slot), "reason": .string(reason)])
        } catch {
            log.error("save.failed", ["slot": .string(slot), "reason": .string(reason), "error": .string("\(error)")])
        }
    }

    // MARK: Process

    /// Seconds on the monotonic clock.
    static func monotonic() -> Double {
        var now = timespec()
        clock_gettime(CLOCK_MONOTONIC, &now)
        return Double(now.tv_sec) + Double(now.tv_nsec) / 1e9
    }

    /// `RUSAGE_SELF` as `getrusage` takes it (an enum in Glibc's headers).
    #if canImport(Glibc)
    static let rusageSelf = __rusage_who_t(RUSAGE_SELF.rawValue)
    #else
    static let rusageSelf = RUSAGE_SELF
    #endif

    /// CPU seconds (user + system) this process has used.
    static func cpuSeconds() -> Double {
        var usage = rusage()
        getrusage(Self.rusageSelf, &usage)
        func seconds(_ time: timeval) -> Double { Double(time.tv_sec) + Double(time.tv_usec) / 1e6 }
        return seconds(usage.ru_utime) + seconds(usage.ru_stime)
    }

    /// Resident memory in bytes: current on Linux (/proc/self/statm), peak elsewhere.
    static func residentBytes() -> Int {
        #if os(Linux)
        if let text = try? String(contentsOfFile: "/proc/self/statm", encoding: .utf8) {
            let fields = text.split(separator: " ")
            if fields.count > 1, let pages = Int(fields[1]) { return pages * Int(sysconf(Int32(_SC_PAGESIZE))) }
        }
        #endif
        var usage = rusage()
        getrusage(Self.rusageSelf, &usage)
        #if os(Linux)
        return Int(usage.ru_maxrss) * 1024
        #else
        return Int(usage.ru_maxrss)
        #endif
    }
}

/// SIGTERM and SIGINT for a dedicated server: the first asks the loop to stop (gracefully),
/// a second SIGINT exits at once. SIGPIPE is ignored (a health check that hangs up mid-answer).
enum ServerSignals {
    nonisolated(unsafe) static var received: Int32 = 0
    nonisolated(unsafe) static var installed = false

    static func install() {
        guard !installed else { return }
        installed = true
        signal(SIGPIPE, SIG_IGN)
        let handler: @convention(c) (Int32) -> Void = { signal in
            if ServerSignals.received != 0 && signal == SIGINT { _exit(130) }
            ServerSignals.received = signal
        }
        signal(SIGTERM, handler)
        signal(SIGINT, handler)
    }

    /// The signal received since the last call, by name.
    static func take() -> String? {
        let signal = received
        guard signal != 0 else { return nil }
        received = -1  // stays non-zero: a second SIGINT exits
        switch signal {
        case SIGTERM: return "SIGTERM"
        case SIGINT: return "SIGINT"
        case -1: return nil
        default: return "signal \(signal)"
        }
    }
}

extension Double {
    func rounded(toPlaces places: Int) -> Double {
        let scale = pow(10, Double(places))
        return (self * scale).rounded() / scale
    }
}
#endif
