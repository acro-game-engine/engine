#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAssets
import EngineAudio
import EngineBackends
import EngineCore
import EngineGraphics
import EngineNet
import EnginePhysics
import EngineRendering
import EngineScene
import EngineGameplay
import EngineText
import EngineUI
import EngineViewport
import EngineKit
import EngineGameUI

// The runtime of an exported game (GameExporter.swift): one executable with Engine and the
// game module linked in statically, and an asset pack. Its generated `main.swift` is just
//
// ```swift
// import Engine
// @_extern(c, "acro_module_v1") func gameModuleEntry(_ module: UnsafeMutableRawPointer) -> Int32
// @_extern(c, "acro_scripts_v1") func gameScriptsEntry(_ module: UnsafeMutableRawPointer) -> Int32
// GamePlayer.main(module: { GameModuleABI.callEntryPoints($0, main: { gameModuleEntry($0) }, scripts: { gameScriptsEntry($0) }) })
// ```
//
// (either entry point left out when the game doesn't have it: see GameModule.swift).
//
// `main` registers the engine's components and the module's, mounts the pack read-only
// (`AssetDatabase(mounting:)`: no importers, no `Assets/` or `Library/`), loads the start scene
// from it and plays it the way the editor's play mode does (physics when it has colliders,
// sprite animation, the module's systems); game code switches between the cooked scenes with
// `context.loadScene(_:)`. A module without cooked scenes runs its own `Game`
// (`makeGame`), which reaches the pack through `GamePlayer.assets`.
//
// Options: `--pack <file>` (default: the one `.pack` in the app's Resources folder or next to
// the executable; `ENGINE_PACK` too), `--scene <path>` (a cooked scene other than the start
// scene), `--backend metal|vulkan|null`, `--size <w>x<h>`, `--version` (prints the engine version).
// A pack cooked by another engine version gets a warning on stderr and is played anyway.
//
// In a browser (WASI), `main` returns once the game has started instead of running the loop,
// and the pack comes from the page in memory: see GamePlayerWeb.swift and Web/loader.js. On iOS
// UIKit runs the loop and frames come from a display link: see GamePlayerIOS.swift.

@MainActor
public enum GamePlayer {
    /// The mounted pack's database (set by `main` before the game starts).
    public private(set) static var assets: AssetDatabase?

    /// What `main` found on the command line.
    public struct Options: Equatable, Sendable {
        public var pack: String?
        public var scene: String?
        public var backend: GraphicsBackend?
        /// `--size`; nil: the project's runtime window size, else 1280 x 720.
        public var width: Int?
        public var height: Int?
        /// `--version`: print the engine version and exit.
        public var version = false
        /// `--connect <address>`: join a dedicated server as a client (`NetPlayerGame`):
        /// `ws://host:7778`, `wss://host:7778` or `host:7777` (UDP, native only). Default: the
        /// project's `runtime.network.serverURL`, else the game plays on its own.
        public var connect: String?
        /// `--offline`: ignore the project's server URL and play alone.
        public var offline = false
        /// `--bot`: with `--connect`, walk the avatar in a circle (tests).
        public var bot = false
        /// `--insecure`: accept a wss:// server's self-signed certificate (native only).
        public var insecure = false
        /// `--token <hex>`: the connect token for a server that requires them (from the game's
        /// login service; `NetConnectToken.hex`), else the `ACRO_CONNECT_TOKEN` environment variable.
        /// Without one the client connects in insecure development mode.
        public var token: String?
        /// `--login <url>`: show the login and character screens of that account service
        /// (docs/Accounts.md) and join the selected character's realm with the token it issues.
        public var login: String?
        /// `--report-url <url>`: where crash reports and opt-in telemetry go (the account service;
        /// default: `--login`'s URL, else `ACRO_REPORT_URL`). docs/LiveOps.md.
        public var reportURL: String?
        /// `--telemetry on|off`: the player's telemetry choice (stored; off unless turned on).
        public var telemetry: Bool?
        /// `--crash-test <seconds>`: crash on purpose after that long (checks the crash reporter).
        public var crashTest: Double?

        public init() {}

        /// Where reports go: `--report-url`, else `--login`, else `ACRO_REPORT_URL`.
        public var resolvedReportURL: String? {
            reportURL ?? login ?? ProcessInfo.processInfo.environment["ACRO_REPORT_URL"].flatMap { $0.isEmpty ? nil : $0 }
        }

        public static let usage = "Usage: <game> [--pack <file.pack>] [--scene <path>] [--backend metal|vulkan|null] [--size <w>x<h>] "
            + "[--connect ws://host:7778 | wss://host:7778 | host:7777] [--offline] [--bot] [--insecure] [--token <hex>] [--login <https://login.example.com>] [--report-url <url>] [--telemetry on|off] [--crash-test <seconds>] [--version]"

        /// Parses `arguments` (without the program name).
        public static func parse(_ arguments: [String]) throws -> Options {
            var options = Options()
            var rest = arguments[...]
            func value(_ flag: String) throws -> String {
                guard let next = rest.popFirst() else { throw GamePlayerError.badArguments("\(flag) needs a value\n\(usage)") }
                return next
            }
            while let argument = rest.popFirst() {
                switch argument {
                case "--pack": options.pack = try value(argument)
                case "--version": options.version = true
                case "--connect":
                    let address = try value(argument)
                    guard NetServerAddress(address) != nil else {
                        throw GamePlayerError.badArguments("--connect takes ws://host:port, wss://host:port or host:port, not '\(address)'")
                    }
                    options.connect = address
                case "--offline": options.offline = true
                case "--bot": options.bot = true
                case "--insecure": options.insecure = true
                case "--token":
                    let text = try value(argument)
                    guard (try? NetConnectToken(hex: text)) != nil else { throw GamePlayerError.badArguments("--token isn't a connect token (hex)") }
                    options.token = text
                case "--login":
                    let url = try value(argument)
                    guard url.lowercased().hasPrefix("https://") || url.lowercased().hasPrefix("http://") else {
                        throw GamePlayerError.badArguments("--login takes the account service's https:// URL, not '\(url)'")
                    }
                    options.login = url
                case "--report-url": options.reportURL = try value(argument)
                case "--telemetry":
                    let choice = try value(argument).lowercased()
                    guard ["on", "off"].contains(choice) else { throw GamePlayerError.badArguments("--telemetry takes on or off") }
                    options.telemetry = choice == "on"
                case "--crash-test":
                    guard let seconds = Double(try value(argument)), seconds >= 0 else { throw GamePlayerError.badArguments("--crash-test takes seconds") }
                    options.crashTest = seconds
                case "--scene": options.scene = try value(argument)
                case "--backend":
                    let name = try value(argument)
                    guard let backend = GraphicsBackend(rawValue: name) else { throw GamePlayerError.badArguments("Unknown backend '\(name)'") }
                    options.backend = backend
                case "--size":
                    let parts = try value(argument).split(separator: "x").compactMap { Int($0) }
                    guard parts.count == 2, parts.allSatisfy({ $0 > 0 }) else { throw GamePlayerError.badArguments("--size takes <w>x<h>") }
                    options.width = parts[0]
                    options.height = parts[1]
                // macOS passes -psn_… to apps opened from the Finder on old systems.
                case let other where other.hasPrefix("-psn_"): continue
                default: throw GamePlayerError.badArguments("Unknown option '\(argument)'\n\(usage)")
                }
            }
            return options
        }
    }

    /// Finds the pack: `explicit`, `ENGINE_PACK`, else the only `.pack` in the main bundle's
    /// Resources folder (a macOS app) or next to the executable.
    public static func findPack(explicit: String? = nil) throws -> URL {
        if let path = explicit ?? ProcessInfo.processInfo.environment["ENGINE_PACK"] { return URL(fileURLWithPath: path) }
        var folders: [URL] = []
        if let resources = Bundle.main.resourceURL { folders.append(resources) }
        if let executable = Bundle.main.executableURL?.resolvingSymlinksInPath() { folders.append(executable.deletingLastPathComponent()) }
        for folder in folders {
            let packs = ((try? FileManager.default.contentsOfDirectory(atPath: folder.path)) ?? [])
                .filter { $0.hasSuffix(".pack") && !$0.contains(AssetCooker.regionPackMarker) }.sorted()
            if let first = packs.first { return folder.appendingPathComponent(first) }
        }
        throw GamePlayerError.noPack(folders.map(\.path))
    }

    /// The engine's own components, so scene files that use them load (the editor registers
    /// the same through its component catalog).
    public static func registerEngineComponents() {
        ComponentRegistry.register(Transform.self, Name.self, Camera.self, DirectionalLight.self, PointLight.self, SpotLight.self,
                                   SceneEnvironment.self, PostProcessSettings.self, PlanarReflection.self, ReflectionProbe.self, IrradianceVolume.self, MeshRenderer.self, LineRenderer.self, MeshArray.self, MeshLOD.self, HLODCluster.self, DrawDistance.self, DrawDistanceSettings.self, Decal.self, Saveable.self,
                                   Sprite.self, SpriteAnimator.self, PrefabInstance.self, Spin.self, FieldAnimator.self, LightFlicker.self,
                                   CameraPath.self, TimelinePlayer.self, PathFollower.self, Animator.self, TilemapMotion.self, TilemapLayerSprites.self, UILayoutPlayer.self, GroomRenderer.self,
                                   VisualScript.self, SkyVolume.self, PostFXVolume.self, WeatherVolume.self, WaterBody.self, Cloth.self, WorldStreaming.self,
                                   WorldStreamingSource.self, StreamedCell.self)
        PhysicsWorld.registerComponents()
        CameraRig.register()
        PhysicsWorld2D.registerComponents()
        AudioSystem.registerComponents()
        ParticleSystem.registerComponents()
        TextMeshComponents.registerComponents()
        SkeletalAnimation.registerComponents()
        GameplayComponents.register()
        // NPC AI: behavior trees, brains, perception and navigation areas (scenes saved with them
        // load before `addBehaviorTrees` runs).
        BehaviorTreeSystem.registerComponents()
    }

    /// Calls a statically linked module's entry point (`GameModuleABI.entryPoint`) and checks
    /// its ABI version.
    public static func register(module entry: (UnsafeMutableRawPointer) -> Int32) throws -> GameModule {
        let module = GameModule()
        let version = withExtendedLifetime(module) { entry(Unmanaged.passUnretained(module).toOpaque()) }
        guard version == GameModuleABI.version else { throw GameModuleError.versionMismatch(version) }
        return module
    }

    /// The game to run: the pack's scene with the module's systems, or the module's own game.
    public static func makeGame(module: GameModule, assets: AssetDatabase, scene: String?) throws -> any Game {
        guard let pack = assets.pack else { throw GamePlayerError.noPack([]) }
        if !pack.manifest.scenes.isEmpty || scene != nil {
            _ = try pack.scene(scene)  // fail here, before a window opens, on an unknown scene
            return PackSceneGame(module: module, assets: assets, scene: scene)
        }
        guard let makeGame = module.makeGame else {
            throw GamePlayerError.nothingToRun("\(pack.name) has no scenes and \(module.name) has no Game of its own")
        }
        return makeGame()
    }

    /// A warning when the pack was cooked by another engine version than this game's (nil: same,
    /// or not recorded). The game still plays it: the pack format has its own version check.
    public static func packVersionWarning(_ manifest: AssetPackManifest) -> String? {
        guard let mismatch = EngineVersionMismatch.check(manifest.engineVersion) else { return nil }
        return "Warning: \(manifest.name)'s asset pack was cooked by engine \(mismatch.saved), but this game runs engine \(mismatch.current); rebuild the game if anything looks wrong"
    }

    /// Everything `main` does before the main loop: registers the engine's and the module's
    /// components, opens the pack (`openPack`), mounts it, makes the game and the engine.
    static func prepare(options: Options, module entry: (UnsafeMutableRawPointer) -> Int32,
                        openPack: () throws -> AssetPack) throws -> (engine: Engine, game: any Game) {
        registerEngineComponents()
        let module = try register(module: entry)
        return try prepare(options: options, registered: module, openPack: openPack)
    }

    /// `prepare` for a module already registered (`registerEngineComponents` and `register(module:)`
    /// called): iOS registers it before the app starts, and makes the engine once it has.
    static func prepare(options: Options, registered module: GameModule,
                        openPack: () throws -> AssetPack) throws -> (engine: Engine, game: any Game) {
        for component in module.components {
            ComponentRegistry.register(component.type)
            // Fills in fields a scene saved before they existed doesn't have (World.load).
            ComponentRegistry.setDefault(named: component.type.componentName, component.makeDefault)
        }
        let pack = try openPack()
        if let warning = packVersionWarning(pack.manifest) { FileHandle.standardError.write(Data((warning + "\n").utf8)) }
        let assets = AssetDatabase(mounting: pack)
        #if os(WASI)
        // Streamed worlds' region packs download through the page as the player moves.
        assets.regionPackFetcher = WebHost.regionPackFetcher
        #endif
        self.assets = assets
        let game: any Game
        if let url = options.login, !options.offline {
            game = loginGame(url: url, module: module, assets: assets, options: options)
        } else if let address = options.offline ? nil : options.connect ?? pack.manifest.runtime?.network?.serverURL, !address.isEmpty {
            guard let server = NetServerAddress(address) else { throw GamePlayerError.badArguments("'\(address)' isn't a server address") }
            let client = NetPlayerGame(module: module, assets: assets, server: server, scene: options.scene)
            client.bot = options.bot
            client.verifyCertificate = !options.insecure
            if let text = options.token ?? ProcessInfo.processInfo.environment["ACRO_CONNECT_TOKEN"], !text.isEmpty {
                client.token = try NetConnectToken(hex: text)
            }
            game = client
        } else {
            game = try makeGame(module: module, assets: assets, scene: options.scene)
        }
        var config = EngineConfig(title: module.name.isEmpty ? pack.manifest.name : module.name, showDebugOverlay: false)
        // The project's runtime settings, then the command line's size.
        pack.manifest.runtime?.apply(to: &config)
        if let width = options.width { config.width = width }
        if let height = options.height { config.height = height }
        if let backend = options.backend { config.backend = backend }
        let engine = try Engine(config: config)
        let note = textureSupportNote(pack.manifest, device: engine.device)
        if note.decodes { EngineLog.warning(note.message, category: .rendering) } else { EngineLog.info(note.message, category: .rendering) }
        return (engine, game)
    }

    /// The login and character screens in front of `NetPlayerGame` (`--login`, `?login=`): the
    /// session is remembered in the game's user data folder.
    static func loginGame(url: String, module: GameModule, assets: AssetDatabase, options: Options) -> AcroLoginGame {
        let name = module.name.isEmpty ? (assets.pack?.manifest.name ?? "Game") : module.name
        let client = AcroLoginClient(baseURL: url, transport: AcroHTTP.standard(verifyCertificate: !options.insecure),
                                     store: AcroLoginSessionStore(app: name))
        #if os(WASI)
        client.deviceName = "browser"
        let browser = true
        #elseif os(iOS) || os(Android)
        client.deviceName = "mobile"
        let browser = false
        #else
        client.deviceName = "desktop"
        let browser = false
        #endif
        let loginGame = AcroLoginGame(login: client, title: name) { selection in
            guard let server = selection.server(forBrowser: browser) else {
                throw GamePlayerError.badArguments("the realm has no address this client can use (\(selection.servers.joined(separator: ", ")))")
            }
            let game = NetPlayerGame(module: module, assets: assets, server: server, scene: options.scene)
            game.bot = options.bot
            game.verifyCertificate = !options.insecure
            game.token = try selection.connectToken()
            return game
        }
        loginGame.assets = assets
        return loginGame
    }

    /// How the pack's textures load on `device`: sampled as cooked, or, for the formats of the
    /// pack's family the GPU can't sample (`RenderDevice.supports(_:)`), decoded on the CPU when
    /// they load (`makeTexture(compressedLevels:format:)`, which warns once per format).
    /// `decodes` is true when some are.
    public static func textureSupportNote(_ manifest: AssetPackManifest, device: RenderDevice) -> (message: String, decodes: Bool) {
        let family = manifest.textureFamily
        let decoded = manifest.compressedTextureFormats.keys.filter { !device.supports($0) }.sorted { $0.rawValue < $1.rawValue }
        let gpu = "\(device.deviceName) (\(device.backend.rawValue))"
        guard !decoded.isEmpty else { return ("textures: \(family.rawValue), sampled as cooked by \(gpu)", false) }
        let best = TextureFamily.choose(supports: device.supports)
        let hint = best.family != family && best.decoded.isEmpty ? "; a \(best.family.rawValue) pack would load without decoding" : ""
        return ("textures: \(family.rawValue); \(gpu) can't sample \(decoded.map(\.rawValue).joined(separator: ", ")), "
                + "so those are decoded when they load\(hint)", true)
    }

    #if !os(WASI) && !os(iOS) && !os(Android)
    /// The exported executable's whole `main`: parses the command line, mounts the pack,
    /// registers the module and runs the game. Exits with a message on failure.
    /// (In a browser, `main` starts the game and returns: see GamePlayerWeb.swift.)
    public static func main(module entry: (UnsafeMutableRawPointer) -> Int32,
                            arguments: [String] = Array(CommandLine.arguments.dropFirst())) -> Never {
        do {
            let options = try Options.parse(arguments)
            if options.version {
                print(EngineVersion.displayName)
                exit(0)
            }
            // Live operations (docs/LiveOps.md): the crash reporter, opt-in telemetry.
            let app = URL(fileURLWithPath: CommandLine.arguments.first ?? "Game").deletingPathExtension().lastPathComponent
            CrashReportUploader.prepare(app: app, reportURL: options.resolvedReportURL)
            if let choice = options.telemetry { TelemetryConsent.set(choice, app: app) }
            TelemetryClient.shared = TelemetryClient.start(app: app, baseURL: options.resolvedReportURL)
            if let seconds = options.crashTest ?? ProcessInfo.processInfo.environment["ACRO_CRASH_TEST"].flatMap(Double.init) {
                if seconds == 0 { CrashReportUploader.crashForTesting() }
                DispatchQueue.global().asyncAfter(deadline: .now() + seconds) { CrashReportUploader.crashForTesting() }
            }
            let (engine, game) = try prepare(options: options, module: entry) {
                try AssetPack(url: try findPack(explicit: options.pack))
            }
            try engine.run(game)
            TelemetryClient.shared?.end()
            exit(0)
        } catch {
            FileHandle.standardError.write(Data("\(error)\n".utf8))
            exit(1)
        }
    }
    #endif
}

public enum GamePlayerError: Error, Equatable, CustomStringConvertible {
    case badArguments(String)
    case noPack([String])
    case nothingToRun(String)

    public var description: String {
        switch self {
        case .badArguments(let message): message
        case .noPack(let folders): "No asset pack found (looked in \(folders.joined(separator: ", "))); pass --pack <file> or set ENGINE_PACK"
        case .nothingToRun(let message): message
        }
    }
}

/// Plays a cooked scene: the scene from the pack, drawn by a `SceneRenderer` whose assets
/// come from the pack, with the play-mode systems and the module's (`ScenePlayback`). Game
/// code switches to another cooked scene with `context.loadScene(_:)`.
@MainActor
final class PackSceneGame: Game {
    let module: GameModule
    let assets: AssetDatabase
    /// The scene to start with (nil: the pack's start scene).
    let scene: String?
    private var renderer: SceneRenderer!
    private(set) var playback: ScenePlayback!
    /// The game's UI over the scene: `UILayoutPlayer` layouts (`world.gameUI`).
    let ui = UIContext.gameUI()

    init(module: GameModule, assets: AssetDatabase, scene: String?) {
        self.module = module
        self.assets = assets
        self.scene = scene
    }

    func setup(engine: Engine) throws {
        renderer = try SceneRenderer(engine: engine)
        // The editor's checker material (its starter scene's floor), so scenes made there look the same.
        try renderer.registerMaterial(Material(shading: .blinnPhong, baseColor: Vec4(0.6, 0.6, 0.58, 1), checker: true, specular: 0.1),
                                      key: "checker")
        renderer.assets = assets
        guard let pack = assets.pack else { throw GamePlayerError.noPack([]) }
        let context = GameContext(input: engine.input)
        context.scenes = pack.manifest.scenes.map(\.path)
        playback = ScenePlayback(module: module, context: context, runtime: pack.manifest.runtime ?? ProjectRuntimeSettings(),
                                 audio: engine.audio, assets: { [assets] in assets }) { path in try pack.scene(path) }
        playback.uiRoot = ui.root
        playback.uiImages = UIBuildView.imageLoader(renderer: renderer, assets: assets)
        // The menus' graphics settings and Quit (Roadmap 5C); browsers can't quit.
        playback.applyGraphics = { [weak engine] in if let engine { $0.apply(to: engine) } }
        #if !os(WASI)
        playback.quit = { [weak engine] in engine?.quit(reason: "the game's Quit was chosen") }
        #endif
        guard let start = scene ?? pack.manifest.startScene else {
            throw GamePlayerError.nothingToRun("\(pack.name) has no scenes")
        }
        // Steam (Roadmap 7C) when the project turns it on; without the library or the client the game runs without it.
        #if !os(WASI)
        playback.startSteam()
        #endif
        try playback.load(start)
        engine.world = playback.world
    }

    /// Runs before the world's update, so a scene asked for last frame loads between updates.
    func update(engine: Engine, dt: Float) {
        playback.applyPendingScene()
        ui.update(engine: engine, dt: dt)
        #if !os(WASI)
        TelemetryClient.shared?.frame(dt: Double(dt))
        #endif
    }

    /// After the world's update, so the UI shows this frame's values.
    func renderOffscreen(engine: Engine, frame: Frame) {
        playback.world.gameUI?.renderMapView(renderer: renderer, frame: frame)
        renderer.renderOffscreen(world: playback.world, engine: engine, frame: frame)
        ui.draw(into: engine.ui)
    }

    func render(engine: Engine, pass: RenderPass) { renderer.draw(pass) }
}
