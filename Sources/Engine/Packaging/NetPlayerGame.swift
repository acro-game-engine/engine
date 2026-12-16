#if os(WASI)
import WASIFoundation
import JavaScriptKit
#else
import Foundation
#endif
import EngineAssets
import EngineCore
import EngineGraphics
import EngineNet
import EnginePhysics
import EngineRendering
import EngineScene
import EngineViewport
import EngineKit
import EngineGameUI

// An exported game as a client of a dedicated server (docs/Server.md): the player's
// `--connect <address>` (the web page's `?server=wss://host:7778`, or the project's
// `runtime.network.serverURL`) plays the pack's start scene as the server replicates it instead
// of simulating it. Native players connect over UDP (`host:7777`) or WebSocket; browsers over
// WebSocket (`ws://` / `wss://`, the server's `--ws-port`), so a web build joins the same world as
// native clients.
//
// The client builds the server's starting world (the same cooked scene, entity ids numbered in
// load order: `NetWorld.numbered`) so scene entities are matched by id, runs the game module's
// typed-message handlers (`GameModule.netMessages`: the server checks the protocol version), and
// with a server running `--avatars` moves the character it is given: WASD / arrow keys (or the
// left stick), Space to jump; `--bot` walks it in a circle on its own (tests). No gameplay
// systems run on the client: the server's state is the truth. The networked gameplay clients
// (`gameplay`: abilities, targeting, inventory, loot, vendors, quests; `GameModule.netGameplay`)
// act for the player entity the server assigns.

/// Building the same starting world on a server and its clients.
@MainActor
public enum NetWorld {
    /// A world whose entities without ids get them in spawn / load order ("network" numbering),
    /// the same on the server and on clients that build the same starting world, so a client's
    /// scene entities match the server's. Turn `assignsEntityIDs` off after loading.
    public static func numbered() -> World {
        let world = World()
        var next: UInt64 = 0
        world.entityIDGenerator = {
            next += 1
            return EntityID(high: 0x6E65_7477_6F72_6B00, low: next)  // "network"
        }
        world.assignsEntityIDs = true
        return world
    }

    /// What is replicated of an entity with a Transform when nothing is marked `Replicated`.
    public static let autoReplicatedComponents = [Transform.componentName, MeshRenderer.componentName, Name.componentName]

    /// Marks every entity with a Transform and no `Replicated` with the auto components.
    public static func markReplicated(_ world: World) {
        var unmarked: [Entity] = []
        world.query(Transform.self) { entity, _ in if !world.has(Replicated.self, for: entity) { unmarked.append(entity) } }
        for entity in unmarked { world.add(Replicated(components: autoReplicatedComponents), to: entity) }
    }
}

/// The exported player's network client: the pack's scene as a dedicated server replicates it.
@MainActor
public final class NetPlayerGame: Game {
    public let module: GameModule
    public let assets: AssetDatabase
    public let server: NetServerAddress
    /// The scene to start with (nil: the pack's start scene; the server must run the same one).
    public let scene: String?
    /// Walk the avatar in a circle without input (`--bot`).
    public var bot = false
    /// Check a wss:// server's certificate (native only: browsers always do).
    public var verifyCertificate = true
    /// The connect token for a server that requires them (`--token`, `?token=`); nil connects in
    /// insecure development mode.
    public var token: NetConnectToken?

    public private(set) var world: World!
    public private(set) var client: NetClient!
    public private(set) var messages: NetClientMessages!
    /// The networked gameplay clients (nil when the module opts out with `netGameplay`).
    public private(set) var gameplay: NetGameplayClient?
    #if !os(WASI)
    private let telemetryWatcher = TelemetryWorldWatcher()
    #endif
    /// The character the server gave this client (`--avatars`), once known.
    public private(set) var avatar: EntityID?
    /// How far the avatar has moved, as replicated back (meters along its path).
    public private(set) var avatarPath: Float = 0
    private var lastAvatarPosition: Vec3?
    private var renderer: SceneRenderer!
    /// The game's UI over the replicated world: its `UILayoutPlayer` layouts and the gameplay
    /// HUD (`world.gameUI`), which acts through `gameplay`.
    public let ui = UIContext.gameUI()
    private var lastInputTime = -1.0
    private var nextReport = 1.0
    private var connectedID: NetClientID?
    private var failure: String?
    private var disconnected: (NetDisconnectReason, Double)?
    private var waited = 0.0

    /// The WebSocket close code and reason, once the connection closed ("closed (1001 server shutting down)").
    private var closeDescription: String? {
        #if (os(WASI) && canImport(JavaScriptKit)) || canImport(Darwin) || canImport(Glibc) || canImport(Musl) || canImport(Android) || os(Windows)
        if let socket = client.transport as? WebSocketClientTransport, let code = socket.closeCode {
            return socket.closeReason.isEmpty ? "closed (\(code))" : "closed (\(code) \(socket.closeReason))"
        }
        if let session = client.transport as? WebTransportClientTransport {
            #if os(WASI)
            if let socket = session.fallback, let code = socket.closeCode {
                return socket.closeReason.isEmpty ? "closed (\(code))" : "closed (\(code) \(socket.closeReason))"
            }
            #endif
            if let code = session.closeCode {
                return session.closeReason.isEmpty ? "closed (\(code))" : "closed (\(code) \(session.closeReason))"
            }
        }
        #endif
        return nil
    }

    public init(module: GameModule, assets: AssetDatabase, server: NetServerAddress, scene: String? = nil) {
        self.module = module
        self.assets = assets
        self.server = server
        self.scene = scene
    }

    public func setup(engine: Engine) throws {
        renderer = try SceneRenderer(engine: engine)
        try renderer.registerMaterial(Material(shading: .blinnPhong, baseColor: Vec4(0.6, 0.6, 0.58, 1), checker: true, specular: 0.1),
                                      key: "checker")
        renderer.assets = assets
        guard let pack = assets.pack else { throw GamePlayerError.noPack([]) }
        let world = NetWorld.numbered()
        if let start = scene ?? pack.manifest.startScene {
            _ = try world.load(try pack.scene(start))
            world.propagateTransforms()
        }
        world.assignsEntityIDs = false
        if world.count(of: Replicated.self) == 0 { NetWorld.markReplicated(world) }
        // Characters with a replicated CharacterAppearance are built and dressed here (ACRO_NEEDS 31).
        world.addCharacterAppearances(assets: { [assets] in assets })
        // A streamed world (ACRO_NEEDS 19) loads around this client's own avatar only.
        world.addWorldStreaming(assets: { [assets] in assets })?.source = { [weak self] in self?.avatarPosition }
        self.world = world
        let (transport, serverPeer) = try server.clientTransport(verifyCertificate: verifyCertificate)
        client = NetClient(world: world, transport: transport, server: serverPeer,
                           security: token.map { .connectToken($0) } ?? .insecureDevelopment)
        // Three snapshots at a dedicated server's 20 Hz.
        client.interpolationDelay = 0.15
        let messages = NetClientMessages(client: client, protocolVersion: module.netProtocolVersion ?? 1)
        messages.onUpdateRequired = { [weak self] update in self?.failure = update.reason }
        module.registerClientMessages?(messages)
        self.messages = messages
        let gameplayConfiguration = module.gameplayClientConfiguration()
        if !gameplayConfiguration.services.isEmpty {
            gameplay = NetGameplayClient(messages: messages, world: world, configuration: gameplayConfiguration)
            GameplayHUD.register(gameplay, for: world)
        }
        let layer = world.addGameUI(assets: { [assets] in assets }, in: ui.root)
        layer.images = UIBuildView.imageLoader(renderer: renderer, assets: assets)
        layer.input = engine.input
        engine.world = world
        Self.log("Connecting to \(server)")
    }

    public func update(engine: Engine, dt: Float) {
        if let (reason, at) = disconnected {
            // Wait (up to a second) for the server's close frame, which says why.
            waited += Double(dt)
            _ = client.transport.receive()
            if closeDescription == nil, waited - at < 1 { return }
            let why = failure ?? "Disconnected from \(server): \(closeDescription ?? "\(reason)")"
            Self.log(why)
            publish(state: "disconnected", reason: why)
            #if os(WASI)
            WebHost.report(NetPlayerError(why))
            #endif
            engine.quit(reason: why)
            disconnected = nil
            return
        }
        ui.update(engine: engine, dt: dt)
        sendInput(engine: engine)
        client.update(dt: Double(dt))
        for event in messages.update() {
            switch event {
            case .connected(let id):
                connectedID = id
                Self.log("Connected as \(id)")
            case .disconnected(let reason):
                disconnected = (reason, waited)
                return
            case .message(let bytes):
                // A server with --avatars names this client's character in a 16-byte message.
                guard bytes.count == 16 else { break }
                func half(_ range: Range<Int>) -> UInt64 { bytes[range].reversed().reduce(0) { $0 << 8 | UInt64($1) } }
                avatar = EntityID(high: half(0..<8), low: half(8..<16))
                Self.log("Avatar: \(avatar!)")
            }
        }
        gameplay?.update()
        #if !os(WASI)
        // Opt-in telemetry (docs/LiveOps.md): frame rates, deaths, quest completions.
        if let telemetry = TelemetryClient.shared {
            telemetry.frame(dt: Double(dt))
            telemetryWatcher.update(world: world, player: gameplay?.player, client: telemetry)
        }
        #endif
        world.propagateTransforms()
        if let position = avatarPosition {
            if let last = lastAvatarPosition {
                let d = position - last
                avatarPath += (d * d).sum().squareRoot()
            }
            lastAvatarPosition = position
        }
        if client.time >= nextReport {
            nextReport += 0.5
            publish(state: connectedID == nil ? "connecting" : "connected", reason: nil)
        }
    }

    /// The avatar's replicated position.
    public var avatarPosition: Vec3? {
        guard let avatar, let entity = world.entity(for: avatar) else { return nil }
        return world.get(Transform.self, for: entity)?.position
    }

    /// One input per server tick (20 Hz): the keys / stick, or a circle for `--bot`.
    private func sendInput(engine: Engine) {
        guard avatar != nil, client.time - lastInputTime >= 0.05 else { return }
        lastInputTime = client.time
        var move = Vec2.zero
        if bot {
            let angle = Float(client.time) * 0.8
            move = Vec2(cosf(angle), sinf(angle))
        } else {
            let input = engine.input
            move.x = input.axis(negative: .a, positive: .d) + input.axis(negative: .left, positive: .right)
            move.y = input.axis(negative: .w, positive: .s) + input.axis(negative: .up, positive: .down)
            if let stick = input.gamepad?.leftStick, (stick * stick).sum() > 0.04 { move = Vec2(stick.x, stick.y) }
            let length = (move * move).sum().squareRoot()
            if length > 1 { move = move / length }
        }
        _ = client.sendInput(NetCharacterInput(move: move * 3, jump: !bot && engine.input.isDown(.space)).encoded())
    }

    /// The client's state for the page and tests (`acro.net` in a browser, a log line natively):
    /// `{ state, client, server, avatar: [x, y, z], walked, players: [{ name, position }], snapshots, rttMs }`.
    private func publish(state: String, reason: String?) {
        var players: [(String, Vec3)] = []
        world.query(Name.self, Transform.self) { entity, name, transform in
            guard name.value.hasPrefix("Player ") else { return }
            players.append((name.value, transform.position))
        }
        players.sort { $0.0 < $1.0 }
        let report = client.statsReport()
        func vec(_ v: Vec3) -> String { "[\(Self.number(v.x)),\(Self.number(v.y)),\(Self.number(v.z))]" }
        var json = "{\"state\":\"\(state)\",\"server\":\"\(server)\""
        if let connectedID { json += ",\"client\":\(connectedID.value)" }
        if let reason { json += ",\"reason\":\"\(reason.replacingOccurrences(of: "\"", with: "'"))\"" }
        if let position = avatarPosition { json += ",\"avatar\":\(vec(position)),\"walked\":\(Self.number(avatarPath))" }
        json += ",\"players\":[" + players.map { "{\"name\":\"\($0.0)\",\"position\":\(vec($0.1))}" }.joined(separator: ",") + "]"
        json += ",\"snapshots\":\(report.snapshots),\"transport\":\"\(transportName)\""
        if let rtt = report.rttMs { json += ",\"rttMs\":\(Self.number(Float(rtt)))" }
        json += "}"
        #if os(WASI)
        if let acro = JSObject.global.acro.object { acro.net = .string(json) }
        #else
        if Int(client.time * 2) % 4 == 0 { Self.log("net: \(json)") }  // every 2 s natively
        #endif
    }

    /// What the client runs over: "udp", "websocket", "webtransport" (or "websocket" after a
    /// WebTransport fallback).
    private var transportName: String {
        #if (os(WASI) && canImport(JavaScriptKit)) || canImport(Darwin) || canImport(Glibc) || canImport(Musl) || canImport(Android) || os(Windows)
        if let session = client.transport as? WebTransportClientTransport {
            #if os(WASI)
            if session.fallback != nil { return "websocket" }
            #endif
            _ = session
            return "webtransport"
        }
        if client.transport is WebSocketClientTransport { return "websocket" }
        #endif
        return "udp"
    }

    private static func number(_ value: Float) -> String {
        let rounded = (value * 100).rounded() / 100
        return rounded.isFinite ? "\(rounded)" : "0"
    }

    public func renderOffscreen(engine: Engine, frame: Frame) {
        world.gameUI?.renderMapView(renderer: renderer, frame: frame)
        renderer.renderOffscreen(world: world, engine: engine, frame: frame)
        ui.draw(into: engine.ui)
    }
    public func render(engine: Engine, pass: RenderPass) { renderer.draw(pass) }

    static func log(_ line: String) {
        #if os(WASI)
        _ = JSObject.global.console.log("[acro] \(line)")
        #else
        FileHandle.standardOutput.write(Data((line + "\n").utf8))
        #endif
    }
}

public struct NetPlayerError: Error, CustomStringConvertible {
    public let description: String
    public init(_ description: String) { self.description = description }
}
