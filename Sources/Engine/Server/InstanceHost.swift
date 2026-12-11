#if canImport(Darwin) || canImport(Glibc)
import Foundation
import EngineCore
import EngineNet
import EngineScene
import EngineGameplay
import EngineViewport
import EngineKit
import EngineGameUI

// An instance host (ACRO_NEEDS 17; docs/Server.md "Instances"): one process that runs instances
// for the director (`GameRunner … --server --world world.json --instance-host <id>`).
//
// - Each instance is its own `World` (made by `worldFactory` from the map's scene) served by its
//   own `DedicatedServer` with an `InstanceServer` role on its own UDP port from the host's range,
//   so a client connects straight to its instance like to a zone server. They share the host's
//   gameplay store and social bus connection (one node per instance on the bus, "inst-<id>").
// - The instances are ticked one after another on the host's main thread at the tick rate
//   (`World` is main-actor bound, so two worlds can't step at once on the job system; each
//   world's own parallel queries and the network encode still use it).
// - Every second it reports its instances (players, empty since) to the director; it makes
//   (`create`) and closes (`close`) them when told, and closes on its own one that was empty for
//   its map's `emptyTimeout` (or a finished match nobody is left in).
// - A dedicated host (`--instance-dedicated`, started by the world service for one raid or
//   battleground) has capacity 1 and exits once its instance closed.

@MainActor
public final class InstanceHost {
    public let id: String
    public let config: ZoneWorldConfig
    public let configPath: String
    public let definition: InstanceHostDefinition
    public let dedicated: Bool
    public let log: ServerLog
    public let bus: any SocialBus
    public let stores: GameplayStores
    public var options: DedicatedServerOptions
    /// Makes an instance's world: its systems, gameplay content and scene (`InstanceDefinition.scene`).
    public var worldFactory: (InstanceDefinition) throws -> World
    /// The game's typed messages and gameplay configuration for the instances' servers.
    public var protocolVersion: UInt32 = 1
    public var registerMessages: (@MainActor (NetServerMessages) -> Void)?
    public var gameplay = NetGameplayServer.Configuration()
    public var assets: () -> AssetDatabase? = { nil }
    /// Opens an instance's transport (default: UDP on `port`; tests use loopbacks).
    public var makeTransport: (UInt16) throws -> any NetTransport
    public var clock: () -> Double = { Date().timeIntervalSince1970 }

    public struct Running {
        public let server: DedicatedServer
        public let instance: InstanceServer
        public let port: UInt16
        public var addresses: [String]
    }
    public private(set) var running: [String: Running] = [:]
    public private(set) var stats = (created: 0, closed: 0, failed: 0)
    private var nextStatus = 0.0
    private var stopReason: String?
    private var endpoint: ServerHealthEndpoint?
    /// A dedicated host made its instance (and exits when it closes).
    private var hadInstance = false

    public init(id: String, config: ZoneWorldConfig, configPath: String, dedicated: Bool, port: UInt16?, options: DedicatedServerOptions,
                bus: any SocialBus, stores: GameplayStores, log: ServerLog, worldFactory: @escaping (InstanceDefinition) throws -> World) throws {
        self.id = id
        self.config = config
        self.configPath = configPath
        self.dedicated = dedicated
        self.options = options
        self.bus = bus
        self.stores = stores
        self.log = log
        self.worldFactory = worldFactory
        guard let instances = config.instances else { throw ServerError("the world file has no instances section") }
        if dedicated {
            guard let port, let d = instances.dedicated else { throw ServerError("a dedicated instance host needs --instance-port and the world file's instances.dedicated") }
            definition = InstanceHostDefinition(id: id, host: d.host, ports: [port, port], capacity: 1, kinds: InstanceKind.allCases)
        } else {
            guard let d = instances.host(id) else {
                throw ServerError("--instance-host must name one of \(instances.hosts.map(\.id).joined(separator: ", ")) (instances.hosts)")
            }
            definition = d
        }
        let host = options.host
        makeTransport = { port in
            var o = DedicatedServerOptions()
            o.host = host
            o.port = port
            o.webSocketPort = nil
            return try DedicatedServer.makeTransport(options: o)
        }
        bus.attach(InstanceNames.hostNode(id)) { [weak self] envelope in self?.receive(envelope) }
    }

    // MARK: The director's messages

    private func receive(_ envelope: SocialEnvelope) {
        for message in envelope.instance ?? [] {
            switch message {
            case .create(let spec): create(spec)
            case .close(let instance, let reason): close(instance, reason: reason)
            case .sendHome(let instance, let owner):
                if running[instance]?.instance.sendHome(owner, reason: "left") != true {
                    log.warning("instance.sendHomeFailed", ["instance": .string(instance), "owner": .string(owner)])
                }
            default: break
            }
        }
    }

    private func tell(_ message: InstanceBusMessage) {
        bus.send(SocialEnvelope(from: InstanceNames.hostNode(id), to: InstanceNames.director, sent: clock(), instance: [message]))
    }

    private func freePort() -> UInt16? {
        let used = Set(running.values.map(\.port))
        for port in definition.portRange where !used.contains(port) { return port }
        return nil
    }

    /// Makes instance `spec` (its world, server and role) and tells the director where it is.
    public func create(_ spec: InstanceSpec) {
        if let existing = running[spec.id] {
            tell(.created(instance: spec.id, addresses: existing.addresses))
            return
        }
        guard running.count < definition.capacity, let port = freePort() else {
            stats.failed += 1
            tell(.failed(instance: spec.id, reason: "host \(id) is full"))
            return
        }
        do {
            let world = try worldFactory(spec.definition)
            var o = options
            o.port = port
            o.webSocketPort = nil
            o.webTransportPort = nil
            o.healthPort = nil
            o.avatars = true
            o.worldConfigPath = nil
            o.zoneID = nil
            o.tokenServerAddresses = [definition.address(port: port)]
            var g = gameplay
            g.socialBus = bus
            g.socialNode = InstanceNames.node(spec.id)
            let server = DedicatedServer(world: world, transport: try makeTransport(port), options: o, name: "\(id)/\(spec.id)",
                                         scene: spec.definition.scene, log: log, protocolVersion: protocolVersion, registerMessages: registerMessages,
                                         gameplay: g, assets: assets, stores: stores)
            let role = InstanceServer(spec: spec, server: server, config: config, tokenKey: options.resolvedTokenKey())
            if let problem = role.problem { throw ServerError(problem) }
            role.notify = { [weak self] message in self?.tell(message) }
            role.clock = clock
            server.instance = role
            try server.openStores()
            role.start()
            let addresses = [definition.address(port: port)]
            running[spec.id] = Running(server: server, instance: role, port: port, addresses: addresses)
            stats.created += 1
            hadInstance = true
            tell(.created(instance: spec.id, addresses: addresses))
            sendStatus()
            log.info("instance.created", ["host": .string(id), "instance": .string(spec.id), "map": .string(spec.definition.map), "port": .int(Int(port))])
        } catch {
            stats.failed += 1
            tell(.failed(instance: spec.id, reason: "\(error)"))
            log.error("instance.createFailed", ["host": .string(id), "instance": .string(spec.id), "error": .string("\(error)")])
        }
    }

    /// Sends everyone in it home and closes it once they're out.
    public func close(_ instance: String, reason: String) {
        guard let r = running[instance] else {
            tell(.closed(instance: instance, reason: reason))
            return
        }
        r.instance.close(reason: reason)
        log.info("instance.closing", ["instance": .string(instance), "reason": .string(reason)])
    }

    private func finish(_ instance: String, reason: String) {
        guard let r = running.removeValue(forKey: instance) else { return }
        r.server.retire(reason: reason)
        bus.detach(InstanceNames.node(instance))
        stats.closed += 1
        tell(.closed(instance: instance, reason: reason))
        log.info("instance.closed", ["instance": .string(instance), "reason": .string(reason)])
        sendStatus()
    }

    // MARK: Ticking

    /// One tick of every instance, closes the expired, the heartbeat.
    public func step() {
        let now = clock()
        for key in running.keys.sorted() { running[key]?.server.step() }
        for (key, r) in running where r.instance.shouldClose(now: now) {
            finish(key, reason: r.instance.closing ? "closed" : "empty for \(Int(r.instance.definition.emptyTimeout)) s")
        }
        bus.poll()
        if now >= nextStatus {
            nextStatus = now + 1
            sendStatus()
        }
        endpoint?.poll(now: now) { method, path in response(method: method, path: path) }
        if dedicated, hadInstance, running.isEmpty { stopReason = "its instance closed" }
    }

    public func status() -> InstanceHostStatus {
        InstanceHostStatus(host: id, capacity: definition.capacity, kinds: definition.kinds ?? [.dungeon, .arena], dedicated: dedicated,
                           instances: running.keys.sorted().map { key in
                               var s = running[key]!.instance.status()
                               s.addresses = running[key]!.addresses
                               return s
                           })
    }

    private func sendStatus() { tell(.hostStatus(status())) }

    private func response(method: String, path: String) -> ServerHealthEndpoint.Response {
        guard path.hasPrefix("/healthz") || path == "/" else { return .init(status: 404, body: #"{"error":"not found"}"#) }
        struct Health: Codable {
            var status: String
            var host: String
            var dedicated: Bool
            var instances: [InstanceStatus]
            var players: Int
            var clients: Int
        }
        let s = status()
        let health = Health(status: stopReason == nil ? "ok" : "stopping", host: id, dedicated: dedicated, instances: s.instances,
                            players: s.instances.reduce(0) { $0 + $1.players.count }, clients: s.instances.reduce(0) { $0 + $1.players.count })
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.sortedKeys, .withoutEscapingSlashes]
        return .init(status: 200, body: (try? encoder.encode(health)).map { String(decoding: $0, as: UTF8.self) } ?? "{}")
    }

    /// Serves until a signal (or, dedicated, until its instance closed): ticks at the tick rate.
    public func run() throws -> Int32 {
        ServerSignals.install()
        if let port = definition.healthPort, !dedicated { endpoint = try ServerHealthEndpoint(host: options.healthHost, port: port) }
        log.info("instanceHost.started", ["host": .string(id), "dedicated": .bool(dedicated), "capacity": .int(definition.capacity),
                                          "ports": .string("\(definition.portRange.lowerBound)-\(definition.portRange.upperBound)")])
        sendStatus()
        let dt = 1 / options.tickRate
        var next = DedicatedServer.monotonic()
        while stopReason == nil {
            if let signal = ServerSignals.take() { stopReason = signal; break }
            let now = DedicatedServer.monotonic()
            if now < next {
                usleep(UInt32(min(next - now, 1) * 1_000_000))
                continue
            }
            step()
            next += dt
            if DedicatedServer.monotonic() - next > 5 * dt { next = DedicatedServer.monotonic() }
        }
        log.info("instanceHost.stopping", ["host": .string(id), "reason": .string(stopReason ?? "")])
        for key in running.keys.sorted() {
            running[key]?.instance.close(reason: "host stopping")
            running[key]?.server.step()
        }
        for key in running.keys.sorted() { finish(key, reason: "host stopping") }
        endpoint?.close()
        stores.close()
        return 0
    }

    // MARK: Worlds

    /// The default world factory: the map's scene file (relative to the world file), numbered
    /// like a zone server's, with physics when it has colliders. "code:<name>" scenes need a
    /// factory of the game's own.
    public static func sceneWorld(configPath: String, prepare: @escaping (World) -> Void = { _ in }) -> (InstanceDefinition) throws -> World {
        { definition in
            guard !definition.scene.isEmpty, !definition.scene.hasPrefix("code:") else {
                throw ServerError("\(definition.map): scene '\(definition.scene)' needs a world factory of the game's own")
            }
            let base = URL(fileURLWithPath: configPath).deletingLastPathComponent()
            let url = definition.scene.hasPrefix("/") ? URL(fileURLWithPath: definition.scene) : base.appendingPathComponent(definition.scene)
            let world = DedicatedServer.numberedWorld()
            try world.load(Data(contentsOf: url))
            world.assignsEntityIDs = false
            world.allowsHitStop = false
            world.animationPoses = .gameplay
            if world.needsPhysics { world.addPhysics(PhysicsWorld()) }
            prepare(world)
            return world
        }
    }
}
#endif
