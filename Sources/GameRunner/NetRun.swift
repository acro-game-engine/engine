import Engine
#if canImport(AcroBotKit)
import AcroBotKit
#endif
import Foundation

#if canImport(Darwin) || canImport(Glibc)

// Networked runs (card 671, phase 6; the dedicated server: docs/Server.md):
//
//   GameRunner MyGame --server [--port 7777] [--host ::] [--tick-rate 20] [--health-port 8080]
//                              [--log text|json] [--avatars] [--save-slot <name>] ...
//       runs the game headless (no window, no GPU) as a `DedicatedServer` over UDP: the module's
//       systems (and physics, when the world has colliders) at a fixed tick (20 Hz by default),
//       a snapshot per tick, `GET /healthz` on the health port, graceful shutdown on SIGTERM /
//       SIGINT, one log line per event (text here by default; the exported server logs JSON).
//       It takes WebSocket clients (browsers) on --ws-port (7778 by default; wss:// with --cert / --key).
//   GameRunner MyGame --connect 127.0.0.1:7777 | ws://127.0.0.1:7778 | wss://host:7778 [--insecure] [--headless] [--bot]
//                     [--token <hex>]   (a connect token, for a server with --token-key / ACRO_TOKEN_KEY)
//       a client: a window showing the replicated world, with the network stats in the debug
//       overlay (` toggles it); --headless prints them instead; --bot (headless) walks the
//       character the server gives it (`--avatars`) in a circle and reports how far it moved.
//
// Both sides build the same starting world: the scene file when one is given, else the
// module's `networkedWorld` (GameModule ABI 1.3). Entity ids are numbered in spawn / load order
// where the world has none, the same on both sides, so the client's entities are matched to
// the server's by id (Net phase 4) rather than spawned twice. Entities marked `Replicated` are
// sent; with none marked (`--replicate auto`, the default), every entity with a Transform is
// (Transform, MeshRenderer, Name), entities the server spawns later included. `--duration`
// stops either side after that many seconds (for scripts and tests).

struct NetRunOptions {
    enum Role { case server, client(NetServerAddress) }
    enum Replication: String { case auto, all, marked }
    var role: Role
    var port: UInt16 = 7777
    var host = "::" // dual-stack: IPv6 and IPv4 clients
    var headless = false
    var duration: Double?
    var replication = Replication.auto
    /// The server's options (`DedicatedServerOptions` flags).
    var server = DedicatedServerOptions()
    /// Headless client: walk the server-given character (`--bot`).
    var bot = false
    /// Check a wss:// server's certificate (`--insecure` turns it off, for self-signed ones).
    var verifyCertificate = true
    /// The client's connect token (`--token <hex>` or `ACRO_CONNECT_TOKEN`); nil: insecure development mode.
    var token: NetConnectToken?
}

@MainActor
enum NetRun {
    /// The starting world: `sceneURL`, else the module's networked world. Ids where missing are
    /// numbered in order (the same on server and clients).
    static func makeWorld(module: GameModule, sceneURL: URL?) throws -> World {
        #if canImport(AcroBotKit)
        if var options = loadWorldOptions, sceneURL == nil {
            options.tickRate = serverOptions.tickRate
            return LoadTestWorld.make(options)
        }
        #endif
        let world = DedicatedServer.numberedWorld()
        if let sceneURL {
            try world.load(Data(contentsOf: sceneURL))
        } else if let populate = module.populateNetworkedWorld {
            populate(world)
        } else {
            throw NetRunError("\(module.name) has no networked world (GameModule.networkedWorld): pass a scene file")
        }
        world.assignsEntityIDs = false
        return world
    }

    /// Whether every entity with a Transform is replicated, marking them if so.
    static func prepare(_ world: World, _ mode: NetRunOptions.Replication) -> Bool {
        let all = mode == .all || (mode == .auto && world.count(of: Replicated.self) == 0)
        if all { DedicatedServer.markReplicated(world) }
        return all
    }

    static func log(_ line: String) {
        FileHandle.standardOutput.write(Data((line + "\n").utf8))
    }

    // MARK: Server

    static func runServer(module: GameModule, sceneURL: URL?, options: NetRunOptions) throws -> Int32 {
        if let host = options.server.instanceHostID { return try runInstanceHost(module: module, sceneURL: sceneURL, options: options, hostID: host) }
        let world = try makeWorld(module: module, sceneURL: sceneURL)
        #if canImport(AcroBotKit)
        if loadWorldOptions != nil, sceneURL == nil, let path = options.server.worldConfigPath,
           let instances = (try? ZoneWorldConfig.load(path: path))?.instances {
            // The load-test world of a world with the proof's instanced maps: their portals.
            InstanceProofContent.addPortals(to: world, instances: instances)
        }
        #endif
        // Headless: no hit stop (it froze the whole zone), poses only for gameplay, sleeping far trees.
        world.allowsHitStop = false
        world.animationPoses = .gameplay
        world.behaviorLOD = BehaviorLODSettings()
        if world.needsPhysics { world.addPhysics(PhysicsWorld()) }
        if world.count(of: Collider2D.self) > 0 { world.addPhysics2D(PhysicsWorld2D()) }
        let log = ServerLog(format: options.server.logFormat)
        log.captureEngineLog()
        for warning in module.addSystems(to: world, context: GameContext(input: Input())) { log.warning("game.systems", ["message": .string(warning)]) }
        var serverOptions = options.server
        serverOptions.replication = DedicatedServerOptions.Replication(rawValue: options.replication.rawValue) ?? .auto
        if let duration = options.duration { serverOptions.duration = duration }
        let transport = try DedicatedServer.makeTransport(options: serverOptions)
        // A scene inside a project reads its tables and abilities from the project's assets.
        let assets = sceneURL.flatMap { ScenePlayback.projectAssets(containing: $0) }
        let server = DedicatedServer(world: world, transport: transport, options: serverOptions, name: module.name,
                                     scene: sceneURL?.lastPathComponent, log: log,
                                     protocolVersion: module.netProtocolVersion ?? 1, registerMessages: module.registerServerMessages,
                                     gameplay: module.gameplayServerConfiguration(), assets: { assets })
        return try server.run()
    }

    // MARK: Instance hosts

    /// `--world <file> --instance-host <id>` (ACRO_NEEDS 17): a process of instances (InstanceHost.swift).
    static func runInstanceHost(module: GameModule, sceneURL: URL?, options: NetRunOptions, hostID: String) throws -> Int32 {
        var serverOptions = options.server
        guard let path = serverOptions.worldConfigPath else { throw NetRunError("--instance-host needs --world <world.json>") }
        let config = try ZoneWorldConfig.load(path: path)
        let log = ServerLog(format: serverOptions.logFormat)
        log.captureEngineLog()
        if let duration = options.duration { serverOptions.duration = duration }
        guard let url = GameplayStores.databaseURL(options: serverOptions), let opener = ZoneServer.socialBusOpener else {
            throw NetRunError("an instance host needs the realm's database (--database or ACRO_DATABASE_URL)")
        }
        let bus = try opener(url, InstanceNames.hostNode(hostID), log)
        guard let stores = try GameplayStores.make(options: serverOptions, saves: SaveGames(app: serverOptions.saveApp), log: log) else {
            throw NetRunError("the instance host's stores didn't open")
        }
        let scenes = InstanceHost.sceneWorld(configPath: path)
        let tickRate = serverOptions.tickRate
        let factory: (InstanceDefinition) throws -> World = { definition in
            #if canImport(AcroBotKit)
            if let world = InstanceProofContent.makeWorld(definition, tickRate: tickRate) { return world }
            #endif
            let world = try scenes(definition)
            world.behaviorLOD = BehaviorLODSettings()
            for warning in module.addSystems(to: world, context: GameContext(input: Input())) { log.warning("game.systems", ["message": .string(warning)]) }
            return world
        }
        let host = try InstanceHost(id: hostID, config: config, configPath: path, dedicated: serverOptions.instanceDedicated, port: serverOptions.instancePort,
                                    options: serverOptions, bus: bus, stores: stores, log: log, worldFactory: factory)
        host.protocolVersion = module.netProtocolVersion ?? 1
        host.registerMessages = module.registerServerMessages
        host.gameplay = module.gameplayServerConfiguration()
        let assets = sceneURL.flatMap { ScenePlayback.projectAssets(containing: $0) }
        host.assets = { assets }
        return try host.run()
    }

    // MARK: Client

    static func makeClient(world: World, server address: NetServerAddress, verifyCertificate: Bool, token: NetConnectToken?) throws -> NetClient {
        let (transport, server) = try address.clientTransport(verifyCertificate: verifyCertificate)
        let client = NetClient(world: world, transport: transport, server: server,
                               security: token.map { .connectToken($0) } ?? .insecureDevelopment)
        // Three snapshots at a dedicated server's 20 Hz (the 0.1 s default is three at 30 Hz).
        client.interpolationDelay = 0.15
        return client
    }

    /// The module's typed messages on `client` (its protocol version and handlers, `GameModule.netMessages`).
    static func makeMessages(client: NetClient, module: GameModule) -> NetClientMessages {
        let messages = NetClientMessages(client: client, protocolVersion: module.netProtocolVersion ?? 1)
        messages.onUpdateRequired = { log("Update required: \($0.reason)") }
        module.registerClientMessages?(messages)
        return messages
    }

    /// The networked gameplay clients (abilities, targeting, inventory, loot, vendors, quests) on
    /// `messages`, as the module configures them (`GameModule.netGameplay`); nil when it opts out.
    static func makeGameplay(messages: NetClientMessages, world: World, module: GameModule) -> NetGameplayClient? {
        let configuration = module.gameplayClientConfiguration()
        guard !configuration.services.isEmpty else { return nil }
        let gameplay = NetGameplayClient(messages: messages, world: world, configuration: configuration)
        // The game UI layer's gameplay HUD acts through it (casts, targets, inventory, loot…).
        GameplayHUD.register(gameplay, for: world)
        return gameplay
    }

    /// A client without a window: prints its stats every two seconds.
    static func runHeadlessClient(module: GameModule, sceneURL: URL?, server: NetServerAddress, options: NetRunOptions) throws {
        let world = try makeWorld(module: module, sceneURL: sceneURL)
        _ = prepare(world, options.replication)
        let client = try makeClient(world: world, server: server, verifyCertificate: options.verifyCertificate, token: options.token)
        let messages = makeMessages(client: client, module: module)
        let gameplay = makeGameplay(messages: messages, world: world, module: module)
        gameplay?.onPlayer = { player in if let id = player.flatMap({ world.id(of: $0) }) { log("Player entity: \(id)") } }
        log("Connecting to \(server) (headless\(options.bot ? ", bot" : ""))")
        let dt = 1.0 / 60.0
        let start = Date()
        var frame = 0
        var nextReport = 2.0
        var failure: String?
        // --bot: the character the server gave this client, where it was first seen, how far it went.
        var avatar: EntityID?
        var firstSeen: Vec3?
        var lastSeen: Vec3?
        var path: Float = 0
        var inputsSent = 0
        // The other clients' characters ("Player N"), how far each was seen to move.
        var others: [String: (last: Vec3, path: Float)] = [:]
        func distance(_ a: Vec3, _ b: Vec3) -> Float {
            let d = a - b
            return (d * d).sum().squareRoot()
        }
        loop: while true {
            let time = Double(frame) * dt
            if let duration = options.duration, time >= duration { break }
            let wait = time - Date().timeIntervalSince(start)
            if wait > 0 { usleep(UInt32(wait * 1_000_000)) }
            // Walk in a circle (3 m/s), one input per server tick at 20 Hz.
            if options.bot, avatar != nil, frame % 3 == 0 {
                let angle = Float(time) * 0.8
                _ = client.sendInput(NetCharacterInput(move: Vec2(cosf(angle), sinf(angle)) * 3).encoded())
                inputsSent += 1
            }
            client.update(dt: dt)
            world.propagateTransforms()
            for event in messages.update() {
                switch event {
                case .connected(let id): log("Connected as \(id)")
                case .disconnected(let reason):
                    failure = "\(reason)"
                    // Over WebSocket, the server's close frame says why (shutting down, kicked, ...).
                    if let socket = client.transport as? WebSocketClientTransport {
                        for _ in 0..<100 where socket.closeCode == nil {
                            _ = socket.receive()
                            usleep(10_000)
                        }
                        if let code = socket.closeCode { failure! += " (WebSocket closed: \(code) \(socket.closeReason))" }
                    }
                    break loop
                case .message(let bytes):
                    guard bytes.count == 16 else { break }
                    func half(_ range: Range<Int>) -> UInt64 { bytes[range].reversed().reduce(0) { $0 << 8 | UInt64($1) } }
                    avatar = EntityID(high: half(0..<8), low: half(8..<16))
                    log("Avatar: \(avatar!)")
                }
            }
            gameplay?.update()
            if let avatar, let entity = world.entity(for: avatar), let position = world.get(Transform.self, for: entity)?.position {
                if firstSeen == nil { firstSeen = position }
                if let lastSeen { path += distance(position, lastSeen) }
                lastSeen = position
            }
            let mine = avatar.flatMap { world.entity(for: $0) }
            world.query(Name.self, Transform.self) { entity, name, transform in
                guard entity != mine, name.value.hasPrefix("Player ") else { return }
                let seen = others[name.value]
                others[name.value] = (transform.position, (seen?.path ?? 0) + (seen.map { distance(transform.position, $0.last) } ?? 0))
            }
            if time >= nextReport {
                nextReport += 2
                var line = String(format: "[%6.1f s] ", time) + client.statsReport().overlayLines.joined(separator: " | ")
                if let lastSeen { line += String(format: " | avatar at (%.2f, %.2f, %.2f), walked %.1f m", lastSeen.x, lastSeen.y, lastSeen.z, path) }
                if !others.isEmpty { line += " | others: " + others.keys.sorted().map { "\($0) walked " + String(format: "%.1f m", others[$0]!.path) }.joined(separator: ", ") }
                log(line)
            }
            frame += 1
        }
        let report = client.statsReport()
        if let failure {
            log("Disconnected: \(failure)")
        } else {
            client.disconnect()
        }
        log("Client done: \(report.snapshots) snapshots, \(report.entities ?? 0) replicated entities, \(world.entityCount) in its world")
        if options.bot {
            let moved = firstSeen.flatMap { first in lastSeen.map { distance($0, first) } } ?? 0
            log(String(format: "Bot: %d inputs sent, avatar walked %.1f m (%.1f m from where it started)", inputsSent, path, moved))
            for name in others.keys.sorted() { log("Seen: \(name) walked " + String(format: "%.1f m", others[name]!.path)) }
            if path < 1 { exit(1) }
        }
        if failure != nil || report.snapshots == 0 { exit(1) }
    }
}

/// A client with a window: the replicated world drawn by a SceneRenderer, the network stats in
/// the debug overlay.
@MainActor
final class NetClientGame: Game {
    let module: GameModule
    let sceneURL: URL?
    let server: NetServerAddress
    let options: NetRunOptions
    private var world: World!
    private var client: NetClient!
    private var messages: NetClientMessages!
    private var gameplay: NetGameplayClient?
    private var renderer: SceneRenderer!
    /// The game's UI over the replicated world: `UILayoutPlayer` layouts and the gameplay HUD.
    private let ui = UIContext.gameUI()

    init(module: GameModule, sceneURL: URL?, server: NetServerAddress, options: NetRunOptions) {
        self.module = module
        self.sceneURL = sceneURL
        self.server = server
        self.options = options
    }

    func setup(engine: Engine) throws {
        renderer = try SceneRenderer(engine: engine)
        try renderer.registerMaterial(Material(shading: .blinnPhong, baseColor: Vec4(0.6, 0.6, 0.58, 1), checker: true, specular: 0.1),
                                      key: "checker")
        world = try NetRun.makeWorld(module: module, sceneURL: sceneURL)
        _ = NetRun.prepare(world, options.replication)
        client = try NetRun.makeClient(world: world, server: server, verifyCertificate: options.verifyCertificate, token: options.token)
        messages = NetRun.makeMessages(client: client, module: module)
        gameplay = NetRun.makeGameplay(messages: messages, world: world, module: module)
        // No game systems: the client only shows what the server sends (the world still
        // propagates transforms and prepares rendering). The game UI layer shows the scene's
        // layouts, and its gameplay HUD acts through `gameplay`.
        let assets = sceneURL.flatMap { ScenePlayback.projectAssets(containing: $0) }
        renderer.assets = assets
        let layer = world.addGameUI(assets: { assets }, in: ui.root)
        if let assets { layer.images = UIBuildView.imageLoader(renderer: renderer, assets: assets) }
        layer.input = engine.input
        engine.world = world
        engine.showDebugOverlay = true
        engine.debugOverlayLines = { [client] in client!.statsReport().overlayLines }
        NetRun.log("Connecting to \(server)")
    }

    func update(engine: Engine, dt: Float) {
        ui.update(engine: engine, dt: dt)
        client.update(dt: Double(dt))
        for event in messages.update() {
            switch event {
            case .connected(let id): NetRun.log("Connected as \(id)")
            case .disconnected(let reason): engine.quit(reason: "disconnected from the server (\(reason))")
            case .message: break
            }
        }
        gameplay?.update()
        if let duration = options.duration, client.time >= duration {
            client.disconnect()
            engine.quit(reason: "--duration elapsed")
        }
    }

    func renderOffscreen(engine: Engine, frame: Frame) {
        world.gameUI?.renderMapView(renderer: renderer, frame: frame)
        renderer.renderOffscreen(world: world, engine: engine, frame: frame)
        ui.draw(into: engine.ui)
    }
    func render(engine: Engine, pass: RenderPass) { renderer.draw(pass) }
}

struct NetRunError: Error, CustomStringConvertible {
    let description: String
    init(_ description: String) { self.description = description }
}
#endif
