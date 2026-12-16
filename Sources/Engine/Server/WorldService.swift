#if canImport(Darwin) || canImport(Glibc) || canImport(Android)
/// A request path's route and query parameters (`/v1/x?a=1` → `/v1/x`, `["a": "1"]`).
enum ServerPath {
    static func split(_ path: String) -> (String, [String: String]) {
        guard let q = path.firstIndex(of: "?") else { return (path, [:]) }
        var query: [String: String] = [:]
        for pair in path[path.index(after: q)...].split(separator: "&") {
            let parts = pair.split(separator: "=", maxSplits: 1).map(String.init)
            guard let key = parts.first?.removingPercentEncoding else { continue }
            query[key] = parts.count > 1 ? parts[1].replacingOccurrences(of: "+", with: " ").removingPercentEncoding : ""
        }
        return (String(path[..<q]), query)
    }
}
#endif

// Not on iOS: the world service supervises zone and instance-host processes (`Process`), which
// iOS apps can't start (docs/iOS.md). Nor on Android (docs/Android.md).
#if (canImport(Darwin) && !os(iOS)) || canImport(Glibc)
#if canImport(Darwin)
import Darwin
#else
import Glibc
#endif
import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import EngineCore
import EngineNet
import EngineScene
import EngineGameplay
import EngineViewport
import EngineKit
import EngineGameUI

// The world service of a multi-zone world (ACRO_NEEDS 16; docs/Server.md "Multi-zone worlds";
// `GameRunner world run --world world.json`). One process per realm that
//
// - starts the zone servers (local processes from `worldService.serverCommand`), restarts one
//   that exits, and fences one that stops answering `/healthz` (SIGKILL) before anything else
//   takes its players;
// - on a zone's crash releases its characters in the presence store (active there → offline, so
//   the next connection may claim them where they were saved) and logs them out at the hub;
// - runs the **social hub** (`SocialHub` on the cross-process bus: chat routing, groups, guilds,
//   friends), so groups survive any zone server's restart;
// - knows where every player is (the presence rows, the hub's online list) and answers:
//     GET /healthz                    its own health and every zone's (status, pid, players)
//     GET /v1/status                  the same plus presence per zone
//     GET /v1/locate?owner=&time=&sig= the zone (and its addresses) owning a character: for the
//                                     login service, signed with the token key
//     GET /v1/reconnect?token=<hex>   a client whose zone server went away shows its last token
//                                     (sealed with the shared key, up to 10 minutes old) and gets
//                                     a fresh one for the zone that owns its character now
//     GET /v1/dev/token?owner=&name=&account=   a token for any character (only with --dev-tokens:
//                                     bots and local tests without a login service)
// - sends realm heartbeats to the login service (`loginURL`): population and capacity, signed;
// - with an `instances` section (ACRO_NEEDS 17, docs/Server.md "Instances"): runs the
//   `InstanceDirector` beside the hub, starts the shared instance hosts (`--instance-host <id>`)
//   like zones, starts a dedicated host process per raid or battleground on demand, releases the
//   characters of a host that died, and answers
//     GET /v1/instances               hosts, instances (players, state), queues, stats
//     GET /v1/lockouts?owner=         a character's raid saves
//     GET /v1/rating?owner=&bracket=  its arena rating

@MainActor
public final class WorldService {
    public let config: ZoneWorldConfig
    public let configPath: String
    public let log: ServerLog
    public let tokenKey: NetKey
    public var protocolID: UInt64 = DedicatedServerOptions.defaultTokenProtocolID
    /// Answer `/v1/dev/token` (development and tests only).
    public var devTokens = false
    /// Where the zone servers' output goes (one file per zone); nil: inherited.
    public var logDirectory: String?
    /// Start the zone servers itself (false: they are run by something else; the service only watches them).
    public var startsServers = true
    public var tickRate: Double = 100
    /// The GM tools' remote MCP endpoint for the whole realm (`--gm-port`; docs/LiveOps.md): calls
    /// are routed to the zone server hosting the player, the hub, or the account service.
    public var gmOptions = GMEndpointOptions()
    public internal(set) var gmEndpoint: GMEndpoint?
    /// Prometheus metrics (`GET /metrics`).
    public let metrics = MetricsRegistry()
    /// The audit log and item history (the realm's database).
    var gmStores: (any GMAuditStore & ItemHistoryStore)?
    var gmCounts: [String: Int] = [:]

    public struct ZoneState: Codable, Equatable, Sendable {
        public var id: String
        /// "starting", "up", "down", "stopped".
        public var status: String
        public var pid: Int32?
        public var restarts: Int
        public var crashes: Int
        public var players: Int
        public var healthURL: String
        public var lastExit: String?
    }

    private struct Zone {
        var definition: ZoneDefinition
        var process: Process?
        var status = "stopped"
        var restarts = 0
        var crashes = 0
        var players = 0
        var restartAt: Double?
        var failedChecks = 0
        var lastExit: String?
        var startedAt: Double = 0
    }
    private var zones: [String: Zone] = [:]
    /// The instance director (with an `instances` section and a hub).
    public private(set) var director: InstanceDirector?
    /// Instance host processes: shared (from the world file) and dedicated (one per raid or battleground).
    private struct HostProcess {
        var id: String
        var dedicated: Bool
        var port: UInt16?
        var process: Process?
        var status = "stopped"
        var restarts = 0
        var crashes = 0
        var restartAt: Double?
        var lastExit: String?
    }
    private var hostProcesses: [String: HostProcess] = [:]
    private var nextDedicated = 1
    private var store: (any ZonePresenceStore & GameplayTransactionStore & CharacterStore)?
    private var stores: GameplayStores?
    public private(set) var hub: SocialHub?
    private var bus: (any SocialBus)?
    private var endpoint: ServerHealthEndpoint?
    private let checks = HealthChecks()
    private var nextCheck = 0.0
    private var nextHeartbeat = 0.0
    private var stopReason: String?
    private let started = WorldService.now()

    public init(configPath: String, tokenKey: NetKey, log: ServerLog = ServerLog(format: .json)) throws {
        self.configPath = configPath
        config = try ZoneWorldConfig.load(path: configPath)
        self.tokenKey = tokenKey
        self.log = log
        for zone in config.zones { zones[zone.id] = Zone(definition: zone) }
    }

    /// Opens the presence store and the social hub on the database's bus (`databaseURL`, else
    /// ACRO_DATABASE_URL).
    public func open(databaseURL: String?) throws {
        var options = DedicatedServerOptions()
        options.databaseURL = databaseURL
        guard let url = GameplayStores.databaseURL(options: options) else {
            throw ServerError("the world service needs the realm's database (--database or ACRO_DATABASE_URL)")
        }
        guard let opened = try GameplayStores.make(options: options, saves: SaveGames(app: "AcroWorld"), log: log),
              let presence = opened.characters as? (any ZonePresenceStore & GameplayTransactionStore & CharacterStore) else {
            throw ServerError("the database store has no zone presence")
        }
        stores = opened
        store = presence
        if let opener = LiveOpsStores.opener {
            do {
                gmStores = try opener(url)
            } catch {
                log.error("gm.storesFailed", ["error": .string("\(error)")])
            }
        }
        if let opener = ZoneServer.socialBusOpener, let social = opened.social {
            let bus = try opener(url, socialHubAddress, log)
            self.bus = bus
            hub = SocialHub(bus: bus, store: social)
            if let instances = config.instances, let hub {
                let director = InstanceDirector(hub: hub, bus: bus, config: instances, store: opened.records)
                director.log = { [log] event, fields in log.log(.info, event, fields.sorted { $0.key < $1.key }.map { ($0.key, ServerLogValue.string($0.value)) }) }
                director.startDedicatedHost = { [unowned self] spec in startDedicatedHost(for: spec) }
                self.director = director
            }
        } else {
            log.warning("world.noHub", ["message": .string("no social bus: zone servers keep their own hubs")])
        }
    }

    /// Uses `store` for presence and characters (tests; `open` opens the database's).
    func use(store: any ZonePresenceStore & GameplayTransactionStore & CharacterStore) { self.store = store }

    /// Uses `hub` and `director` (tests; `open` makes them on the database's bus).
    func use(hub: SocialHub, director: InstanceDirector?) {
        self.hub = hub
        self.director = director
    }

    /// Marks a zone up without a health check (tests, `startsServers` off).
    func markUp(_ id: String) { zones[id]?.status = "up" }

    /// Serves until SIGTERM / SIGINT: starts the zones, watches them, answers HTTP, runs the hub.
    public func run() throws -> Int32 {
        ServerSignals.install()
        let endpoint = try ServerHealthEndpoint(host: config.worldService.host == "127.0.0.1" ? "127.0.0.1" : "0.0.0.0", port: config.worldService.port)
        endpoint.keepsQuery = true
        self.endpoint = endpoint
        log.info("world.started", ["realm": .string(config.realm), "zones": .int(config.zones.count), "port": .int(Int(endpoint.port)),
                                   "hub": .bool(hub != nil), "devTokens": .bool(devTokens)])
        setUpLiveOps()
        if gmOptions.port != nil { gmEndpoint = try startGMEndpoint() }
        if startsServers {
            for id in config.zones.map(\.id) { start(id) }
            for host in config.instances?.hosts ?? [] {
                hostProcesses[host.id] = HostProcess(id: host.id, dedicated: false)
                startHost(host.id)
            }
        }
        let dt = 1 / tickRate
        while stopReason == nil {
            if let signal = ServerSignals.take() { stopReason = signal; break }
            tick()
            usleep(UInt32(dt * 1_000_000))
        }
        shutdown()
        return 0
    }

    /// One pass: processes, health checks, HTTP, the hub and its bus, heartbeats.
    public func tick() {
        let now = Self.now()
        watchProcesses(now: now)
        if now >= nextCheck {
            nextCheck = now + 1
            applyChecks(now: now)
            checks.start(config.zones.map { ($0.id, $0.host, $0.healthPort) })
        }
        bus?.poll()
        hub?.update()
        watchHosts(now: now)
        director?.update()
        gmEndpoint?.pump()
        endpoint?.poll(now: now) { method, path in response(method: method, path: path) }
        if let login = config.worldService.loginURL, now >= nextHeartbeat {
            nextHeartbeat = now + 10
            sendHeartbeat(to: login)
        }
    }

    // MARK: Zone processes

    private func start(_ id: String) {
        guard var zone = zones[id], !config.worldService.serverCommand.isEmpty else { return }
        let command = config.worldService.serverCommand
        let process = Process()
        process.executableURL = URL(fileURLWithPath: command[0])
        process.arguments = Array(command.dropFirst()) + ["--world", configPath, "--zone", id] + zone.definition.arguments
        process.environment = ProcessInfo.processInfo.environment
        if let directory = logDirectory {
            let path = "\(directory)/\(id).log"
            if !FileManager.default.fileExists(atPath: path) { FileManager.default.createFile(atPath: path, contents: nil) }
            if let handle = FileHandle(forWritingAtPath: path) {
                handle.seekToEndOfFile()
                process.standardOutput = handle
                process.standardError = handle
            }
        }
        do {
            try process.run()
        } catch {
            log.error("world.zoneStartFailed", ["zone": .string(id), "error": .string("\(error)")])
            zone.restartAt = Self.now() + 5
            zones[id] = zone
            return
        }
        zone.process = process
        zone.status = "starting"
        zone.failedChecks = 0
        zone.restartAt = nil
        zone.startedAt = Self.now()
        zones[id] = zone
        log.info("world.zoneStarted", ["zone": .string(id), "pid": .int(Int(process.processIdentifier))])
    }

    private func watchProcesses(now: Double) {
        for id in zones.keys.sorted() {
            guard var zone = zones[id] else { continue }
            if let process = zone.process, !process.isRunning {
                let status = process.terminationStatus
                let reason = process.terminationReason == .uncaughtSignal ? "signal \(status)" : "exit \(status)"
                zone.process = nil
                zone.lastExit = reason
                let crashed = stopReason == nil
                zone.status = crashed ? "down" : "stopped"
                if crashed {
                    zone.crashes += 1
                    zone.restartAt = config.worldService.restartDelay.map { now + $0 }
                }
                zones[id] = zone
                log.warning("world.zoneExited", ["zone": .string(id), "reason": .string(reason)])
                if crashed { zoneLost(id) }
                continue
            }
            if zone.process == nil, let at = zone.restartAt, now >= at, stopReason == nil {
                zones[id]?.restarts += 1
                start(id)
            }
        }
    }

    /// A zone went away: its characters are released (they reconnect where they were saved) and
    /// logged out at the hub.
    private func zoneLost(_ id: String) {
        if let store {
            do {
                let released = try store.releasePresences(zone: id, reason: "zone \(id) lost")
                log.info("world.released", ["zone": .string(id), "characters": .int(released.count)])
            } catch {
                log.error("world.releaseFailed", ["zone": .string(id), "error": .string("\(error)")])
            }
        }
        let dropped = hub?.dropNode(ZoneServer.socialNode(id)) ?? 0
        if dropped > 0 { log.info("world.hubDropped", ["zone": .string(id), "characters": .int(dropped)]) }
    }

    // MARK: Instance hosts

    private func hostArguments(_ id: String) -> [String]? {
        guard let host = hostProcesses[id] else { return nil }
        var args = ["--world", configPath, "--instance-host", id]
        if host.dedicated, let port = host.port {
            args += ["--instance-dedicated", "--instance-port", "\(port)"] + (config.instances?.dedicated?.arguments ?? [])
        } else {
            args += config.instances?.host(id)?.arguments ?? []
        }
        return args
    }

    private func startHost(_ id: String) {
        guard var host = hostProcesses[id], let args = hostArguments(id), !config.worldService.serverCommand.isEmpty else { return }
        let command = config.worldService.serverCommand
        let process = Process()
        process.executableURL = URL(fileURLWithPath: command[0])
        process.arguments = Array(command.dropFirst()) + args
        process.environment = ProcessInfo.processInfo.environment
        if let directory = logDirectory {
            let path = "\(directory)/\(id).log"
            if !FileManager.default.fileExists(atPath: path) { FileManager.default.createFile(atPath: path, contents: nil) }
            if let handle = FileHandle(forWritingAtPath: path) {
                handle.seekToEndOfFile()
                process.standardOutput = handle
                process.standardError = handle
            }
        }
        do { try process.run() } catch {
            log.error("world.hostStartFailed", ["host": .string(id), "error": .string("\(error)")])
            host.restartAt = host.dedicated ? nil : Self.now() + 5
            hostProcesses[id] = host
            return
        }
        host.process = process
        host.status = "starting"
        host.restartAt = nil
        hostProcesses[id] = host
        log.info("world.hostStarted", ["host": .string(id), "pid": .int(Int(process.processIdentifier)), "dedicated": .bool(host.dedicated)])
    }

    /// A process of its own for `spec` (a raid or battleground): a port from `instances.dedicated`.
    private func startDedicatedHost(for spec: InstanceSpec) -> String? {
        guard startsServers, let dedicated = config.instances?.dedicated else { return nil }
        let used = Set(hostProcesses.values.compactMap { $0.process != nil ? $0.port : nil })
        guard let port = dedicated.portRange.first(where: { !used.contains($0) }) else {
            log.warning("world.noDedicatedPort", ["instance": .string(spec.id)])
            return nil
        }
        let id = "dyn-\(nextDedicated)"
        nextDedicated += 1
        hostProcesses[id] = HostProcess(id: id, dedicated: true, port: port)
        startHost(id)
        return hostProcesses[id]?.process == nil ? nil : id
    }

    private func watchHosts(now: Double) {
        for id in hostProcesses.keys.sorted() {
            guard var host = hostProcesses[id] else { continue }
            if let process = host.process, !process.isRunning {
                let status = process.terminationStatus
                let reason = process.terminationReason == .uncaughtSignal ? "signal \(status)" : "exit \(status)"
                host.process = nil
                host.lastExit = reason
                let crashed = stopReason == nil && !(host.dedicated && status == 0)
                host.status = crashed ? "down" : "stopped"
                if crashed { host.crashes += 1 }
                if crashed, !host.dedicated { host.restartAt = config.worldService.restartDelay.map { now + $0 } }
                hostProcesses[id] = host
                log.warning("world.hostExited", ["host": .string(id), "reason": .string(reason)])
                hostLost(id)
                if host.dedicated { hostProcesses[id] = nil }
                continue
            }
            if host.process != nil, host.status == "starting" { hostProcesses[id]?.status = "up" }
            if host.process == nil, let at = host.restartAt, now >= at, stopReason == nil {
                hostProcesses[id]?.restarts += 1
                startHost(id)
            }
        }
    }

    /// An instance host went away: its instances' characters are released (they log back in
    /// outside: their records go back to where they entered) and logged out at the hub.
    private func hostLost(_ id: String) {
        guard let director else { return }
        for instance in director.instances(onHost: id) {
            if let store {
                let released = (try? store.releasePresences(zone: InstanceNames.zone(instance), reason: "instance host \(id) lost")) ?? []
                if !released.isEmpty { log.info("world.released", ["instance": .string(instance), "characters": .int(released.count)]) }
            }
            _ = hub?.dropNode(InstanceNames.node(instance))
        }
        director.hostLost(id)
    }

    private func applyChecks(now: Double) {
        for (id, result) in checks.take() {
            guard var zone = zones[id] else { continue }
            if let players = result {
                zone.players = players
                zone.failedChecks = 0
                if zone.status != "up" { log.info("world.zoneUp", ["zone": .string(id)]) }
                zone.status = "up"
            } else if zone.process != nil, now - zone.startedAt > 15 {
                zone.failedChecks += 1
                // Not answering for ~10 s while running: fence it (kill) so nobody else takes its players while it lives.
                if zone.failedChecks >= 10, let process = zone.process {
                    log.error("world.zoneFenced", ["zone": .string(id), "pid": .int(Int(process.processIdentifier))])
                    kill(process.processIdentifier, SIGKILL)
                }
            } else if zone.process == nil, !startsServers {
                zone.status = "down"
            }
            zones[id] = zone
        }
    }

    private func shutdown() {
        log.info("world.stopping", ["reason": .string(stopReason ?? "")])
        for zone in zones.values { zone.process?.terminate() }
        for host in hostProcesses.values { host.process?.terminate() }
        let deadline = Self.now() + 10
        while zones.values.contains(where: { $0.process?.isRunning == true }) || hostProcesses.values.contains(where: { $0.process?.isRunning == true }),
              Self.now() < deadline { usleep(50_000) }
        for zone in zones.values where zone.process?.isRunning == true { kill(zone.process!.processIdentifier, SIGKILL) }
        for host in hostProcesses.values where host.process?.isRunning == true { kill(host.process!.processIdentifier, SIGKILL) }
        endpoint?.close()
        gmEndpoint?.close()
        stores?.close()
        log.info("world.stopped", [:])
    }

    // MARK: HTTP

    public var states: [ZoneState] {
        zones.values.sorted { $0.definition.id < $1.definition.id }.map {
            ZoneState(id: $0.definition.id, status: $0.status, pid: $0.process?.processIdentifier, restarts: $0.restarts, crashes: $0.crashes,
                      players: $0.players, healthURL: $0.definition.healthURL, lastExit: $0.lastExit)
        }
    }

    struct Health: Codable {
        var status: String
        var realm: String
        var uptimeSeconds: Double
        var zones: [ZoneState]
        var players: Int
        var hubOnline: [String: Int]?
        var presence: [String: Int]?
        /// Instance hosts and instances (ACRO_NEEDS 17).
        var instanceHosts: [String: String]?
        var instances: [InstanceView]?
        var queues: [String: Int]?
    }

    func response(method: String, path: String) -> ServerHealthEndpoint.Response {
        guard method == "GET" else { return .init(status: 405, body: #"{"error":"GET only"}"#) }
        let (route, query) = Self.split(path)
        switch route {
        case "/healthz", "/health", "/":
            return json(200, health(presence: false))
        case "/v1/status":
            return json(200, health(presence: true))
        case "/v1/instances":
            guard let director else { return .init(status: 404, body: #"{"error":"no instances"}"#) }
            return json(200, director.status())
        case "/v1/lockouts":
            guard let director, let owner = query["owner"] else { return .init(status: 400, body: #"{"error":"owner"}"#) }
            return json(200, director.lockouts(of: owner))
        case "/v1/rating":
            guard let director, let owner = query["owner"] else { return .init(status: 400, body: #"{"error":"owner"}"#) }
            return json(200, director.rating(of: owner, bracket: query["bracket"].flatMap(Int.init) ?? 2))
        case "/metrics":
            return .init(status: 200, contentType: MetricsRegistry.contentType, body: metrics.render())
        case "/v1/locate":
            guard let owner = query["owner"], let time = query["time"], let sig = query["sig"], let t = Double(time),
                  abs(t - Self.now()) < 60, NetServiceSignature.verify(key: tokenKey, context: "acro-world-locate", message: "\(owner)|\(time)", signature: sig)
            else { return .init(status: 401, body: #"{"error":"bad signature"}"#) }
            guard let target = locateTarget(owner) else { return .init(status: 503, body: #"{"error":"no zone is up for it"}"#) }
            return json(200, ["zone": target.zone, "addresses": target.addresses.joined(separator: ",")])
        case "/v1/reconnect":
            guard let hex = query["token"], let token = try? NetConnectToken(hex: hex) else { return .init(status: 400, body: #"{"error":"token"}"#) }
            let now = NetClock.unixTime()
            let validator = NetConnectTokenValidator(key: tokenKey, protocolID: protocolID, clock: { now > 600 ? now - 600 : 0 })
            guard case .success(let contents) = validator.validate(token) else { return .init(status: 401, body: #"{"error":"invalid token"}"#) }
            let owner = NetGameplayServer.ownerName(client: NetClientID(0), token: contents)
            return issue(owner: owner, clientID: contents.clientID, userData: contents.userData)
        case "/v1/dev/token":
            guard devTokens else { return .init(status: 404, body: #"{"error":"not found"}"#) }
            guard let owner = query["owner"], !owner.isEmpty else { return .init(status: 400, body: #"{"error":"owner"}"#) }
            let account = query["account"].flatMap(UInt64.init) ?? 1
            let identity = NetTokenIdentity(accountID: account, characterID: UInt64(owner.split(separator: "-").last ?? "") ?? account, realmID: 1,
                                            ownerKey: owner, characterName: query["name"] ?? owner)
            return issue(owner: owner, clientID: account, userData: identity.encoded())
        default:
            return .init(status: 404, body: #"{"error":"not found"}"#)
        }
    }

    private func issue(owner: String, clientID: UInt64, userData: [UInt8]) -> ServerHealthEndpoint.Response {
        guard let target = locateTarget(owner) else { return .init(status: 503, body: #"{"error":"its zone isn't up; try again"}"#) }
        guard let token = try? NetConnectTokenIssuer(key: tokenKey, protocolID: protocolID)
            .issue(clientID: clientID, serverAddresses: target.addresses, userData: userData, validFor: 120) else {
            return .init(status: 500, body: #"{"error":"issue"}"#)
        }
        return json(200, ["zone": target.zone, "addresses": target.addresses.joined(separator: ","), "token": token.hex])
    }

    /// Where `owner` connects now: the instance its presence is in (or going to), else its zone (`locate`).
    public func locateTarget(_ owner: String) -> (zone: String, addresses: [String])? {
        if let row = try? store?.loadPresence(owner: owner) {
            let at = row.state == .active ? row.zone : row.state == .transferring ? row.target : ""
            if let id = InstanceNames.instance(ofZone: at) {
                if let addresses = director?.addresses(of: id) { return (at, addresses) }
                // Its instance is gone: the zone server it reaches puts it back outside.
            }
        }
        return locate(owner).map { ($0.id, $0.addresses) }
    }

    /// The zone that should take `owner` now: where its presence is (or is going), else where it
    /// was saved; nil while that zone is down.
    public func locate(_ owner: String) -> ZoneDefinition? {
        var id: String?
        if let row = try? store?.loadPresence(owner: owner) {
            switch row.state {
            case .active: id = row.zone
            case .transferring: id = row.target
            case .offline: id = nil
            }
        }
        if let current = id, InstanceNames.instance(ofZone: current) != nil {
            // In an instance that isn't running: where it entered from.
            id = nil
        }
        if id == nil, let record = try? store?.loadCharacter(owner: owner), record.position.count == 3 {
            id = config.zone(at: record.position[0], record.position[2]).id
        }
        let zone = config.zone(id: id ?? config.zones[0].id) ?? config.zones[0]
        guard zones[zone.id]?.status == "up" || !startsServers else { return nil }
        return zone
    }

    private func health(presence: Bool) -> Health {
        var counts: [String: Int]?
        if presence, let rows = try? store?.presences(zone: nil) {
            var c: [String: Int] = [:]
            for row in rows { c[row.state == .active ? row.zone : row.state.rawValue, default: 0] += 1 }
            counts = c
        }
        let states = self.states
        var health = Health(status: stopReason == nil ? "ok" : "stopping", realm: config.realm, uptimeSeconds: (Self.now() - started).rounded(),
                            zones: states, players: states.reduce(0) { $0 + $1.players }, hubOnline: hub?.onlineByNode, presence: counts)
        if let director {
            let status = director.status()
            health.instanceHosts = Dictionary(uniqueKeysWithValues: hostProcesses.values.map { ($0.id, $0.status) })
            health.instances = status.instances
            health.queues = status.queues
            health.players += status.instances.reduce(0) { $0 + $1.players.count }
        }
        return health
    }

    private func json<T: Encodable>(_ status: Int, _ value: T) -> ServerHealthEndpoint.Response {
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.sortedKeys, .withoutEscapingSlashes]
        return .init(status: status, body: (try? encoder.encode(value)).map { String(decoding: $0, as: UTF8.self) } ?? "{}")
    }

    static func split(_ path: String) -> (String, [String: String]) { ServerPath.split(path) }

    // MARK: Heartbeats

    private func sendHeartbeat(to login: String) {
        let population = zones.values.reduce(0) { $0 + $1.players }
        let body = #"{"realm":"\#(config.realm)","population":\#(population),"capacity":0,"time":\#(Int(Self.now()))}"#
        let signature = NetServiceSignature.heartbeat(body: Array(body.utf8), key: tokenKey)
        guard let url = URL(string: login.hasSuffix("/") ? login + "v1/realms/heartbeat" : login + "/v1/realms/heartbeat") else { return }
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.httpBody = Data(body.utf8)
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue(signature, forHTTPHeaderField: "X-Acro-Signature")
        request.timeoutInterval = 5
        URLSession.shared.dataTask(with: request).resume()
    }

    static func now() -> Double { Date().timeIntervalSince1970 }
}

/// `/healthz` checks of the zone servers, off the main thread (a hung zone mustn't stall the hub).
final class HealthChecks: @unchecked Sendable {
    private let lock = NSLock()
    private var results: [String: Int?] = [:]
    private var running = false

    func start(_ zones: [(id: String, host: String, port: UInt16)]) {
        lock.lock()
        if running { lock.unlock(); return }
        running = true
        lock.unlock()
        Thread.detachNewThread { [self] in
            var found: [String: Int?] = [:]
            for zone in zones {
                guard let answer = ServerHealthEndpoint.get(host: zone.host == "localhost" ? "127.0.0.1" : zone.host, port: zone.port, timeout: 0.8),
                      answer.status == 200,
                      let json = try? JSONSerialization.jsonObject(with: Data(answer.body.utf8)) as? [String: Any] else {
                    found[zone.id] = .some(nil)
                    continue
                }
                let players = (json["zone"] as? [String: Any])?["players"] as? Int ?? (json["clients"] as? Int ?? 0)
                found[zone.id] = .some(players)
            }
            lock.lock()
            for (k, v) in found { results[k] = v }
            running = false
            lock.unlock()
        }
    }

    func take() -> [(String, Int?)] {
        lock.lock()
        defer { lock.unlock() }
        let out = results.map { ($0.key, $0.value) }
        results = [:]
        return out
    }
}
#endif
