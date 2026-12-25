import Engine
import Foundation
#if canImport(EngineDB)
import EngineDB
#endif
#if canImport(AcroBotKit)
import AcroBotKit
/// `--load-world`: serve the load-test world (AcroBotKit/LoadTestWorld.swift) instead of a scene.
var loadWorldOptions: LoadTestWorldOptions?
#endif

// Runs a game module standalone, the way the editor's play mode runs it. Games live in packages
// of their own that depend on the engine (github.com/acro-game-engine/samples has examples); in
// one, `swift run GameRunner MyGame [scene.json]` builds the MyGame target of the package at or
// above the working directory (`--package <folder>` picks another), links it into a module
// (GameModuleBuilder) and runs it; a path to a .dylib / .so loads that instead. Run GameRunner
// from the game's package, so it and the module are built against the same Engine. (Linux: when
// the engine is a URL dependency, SwiftPM drops its unsafe flags, so add the host's symbol
// export yourself: `swift run -Xlinker --export-dynamic GameRunner …`.) A
// module with a `Game` (`makeGame`) runs it; otherwise the scene file is loaded and drawn by a
// SceneRenderer with the module's systems running (a scene inside a project gets the project's
// assets: placed models, characters and their clips, animation graphs). `--server` runs it headless as a server
// (UDP, plus WebSocket for browsers) and `--connect host:port | ws://… | wss://…` as a client of one (NetRun.swift). `--check` only loads it and
// checks that it shares this process's Engine, then exits (no window: CI uses it).
// `--playtest <file | folder>` replays recorded playtests headless and exits non-zero when one
// fails; `--mcp` serves the scene headless to an MCP client for agent playtesting (Playtest.swift).

let usage = """
    Usage: GameRunner <target | module.dylib> [scene.json] [--package <folder>] [--no-build] [--backend metal|vulkan|null] [--terminal]
                      (<target>: a game target of the package at or above the working directory, or of --package)
           GameRunner <target | module.dylib> [scene.json] --server [--port 7777] [--host ::] [--ws-port 7778 | --no-ws] [--wt-port 7779] [--cert <pem> --key <pem>]
                      [--ws-ping 15] [--tick-rate 20] [--health-port 8080 | --no-health]
                      [--log text|json] [--avatars] [--max-clients 16] [--snapshot-rate <hz>] [--save-slot <name>] [--autosave <s>]
                      [--stats-interval <s>] [--bandwidth <bytes/s>]   (a dedicated server: docs/Server.md)
                      [--database <postgres://user:password@host:5432/db> (or ACRO_DATABASE_URL)] [--character-save <s>]
                      [--token-key <hex> (or ACRO_TOKEN_KEY) | --insecure-dev] [--token-protocol <id>] [--token-address <host:port>]
           GameRunner <target | module.dylib> [scene.json] --connect <host:port | ws://host:7778 | wss://host:7778 | https://host:7779> [--insecure] [--headless [--bot]]
                      [--token <hex> (or ACRO_CONNECT_TOKEN)]
           GameRunner <target | module.dylib> [scene.json] --login <https://login.example.com> [--insecure] [--headless [--bot]]
                      (the account service's login and character screens, then a client of the character's realm: docs/Accounts.md;
                       --headless logs in with ACRO_LOGIN_EMAIL / ACRO_LOGIN_PASSWORD and plays ACRO_LOGIN_CHARACTER, made when missing,
                       ACRO_LOGIN_REGISTER=1 makes the account when it doesn't exist)
           GameRunner <target | module.dylib> --check
           GameRunner <target | module.dylib | none> <scene.json> --memory-check [--frames 120]
                      (runs the scene, then checks the measured memory against its project's budget for this platform; exit 3 when over)
           GameRunner <target | module.dylib | none> [scene.json] --playtest <file.playtest.json | folder> [--playtest …] [--report <out.json>]
           GameRunner <target | module.dylib | none> <scene.json> --mcp
      Networked runs: [--duration <seconds>] [--replicate auto|all|marked]
      Live operations (docs/LiveOps.md): servers [--gm-port <port>] [--gm-host 127.0.0.1] [--gm-cert <pem> --gm-key <pem>] [--gm-login <url>]
                      (the GM tools' MCP endpoint; also on world run); clients [--report-url <url>] [--telemetry on|off] [--crash-test <s>]
           GameRunner db migrate | status [--database <url>]   (the gameplay database, docs/Server.md "Database")
           GameRunner rendezvous [--host ::] [--port 7790] [--health-port 8091 | --no-health] [--log text|json] [--relay-rate <bytes/s>]
                      [--member-timeout 6] [--duration <s>]   (lobbies, NAT punch-through and the relay: docs/Server.md "Rendezvous and relay server")
           GameRunner world run | seed | verify --world <world.json> …   (a multi-zone world's service: docs/Server.md "Multi-zone worlds")
           GameRunner <target> [scene.json] --server --world <world.json> --zone <id> …   (one zone server of it)
           GameRunner <target> [scene.json] --zone-bot --world-service <url> --owner <key> --name <name> [bot options]   (ZoneRun.swift)
           GameRunner none --server --avatars --load-world [--load-camps 16] [--load-per-camp 10] [--load-map 600] [--load-hubs 150] …
                      (the load-test world for AcroBots: docs/Server.md "Load testing")
           GameRunner --version
    """

// Double-clicked on Windows, the console closes on exit: show errors and crashes in a message box.
StartupErrors.install(title: "GameRunner")

func fail(_ message: String) -> Never {
    StartupErrors.fatal(message)
}

// `GameRunner --zone-benchmark [--players 150] [--camps 40] [--per-camp 20] [--seconds 30] [--warmup 10]
// [--physics] [--no-lod] [--json]`: the zone-server benchmark (ZoneBenchmark.swift, docs/Server.md).
if CommandLine.arguments.dropFirst().first == "--zone-benchmark" {
    var options = ZoneBenchmark.Options()
    var json = false
    var rest = Array(CommandLine.arguments.dropFirst(2))
    func number(_ name: String) -> Double {
        guard !rest.isEmpty, let v = Double(rest.removeFirst()) else { fail("\(name) needs a number") }
        return v
    }
    while !rest.isEmpty {
        let option = rest.removeFirst()
        switch option {
        case "--players":
            options.players = Int(number(option))
            options.fighters = options.players * 2 / 3
        case "--camps": options.camps = Int(number(option))
        case "--per-camp": options.perCamp = Int(number(option))
        case "--seconds": options.seconds = number(option)
        case "--warmup": options.warmup = number(option)
        case "--map": options.mapSize = Float(number(option))
        case "--physics": options.physics = true
        case "--no-lod": options.lod = nil
        case "--json": json = true
        default: fail("unknown zone benchmark option \(option)")
        }
    }
    let result = ZoneBenchmark.run(options) { line in if !json { print(line) } }
    if json {
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
        print(String(decoding: (try? encoder.encode(result)) ?? Data(), as: UTF8.self))
    } else {
        print(result.summary)
    }
    exit(0)
}

var config = EngineConfig(title: "Game", width: 1280, height: 720)
var positional: [String] = []
var packagePath: String?
var build = true
var server = false
var connect: NetServerAddress?
var insecure = false
var token: NetConnectToken?
var loginURL: String?
var port: UInt16 = 7777
var host = "::"
var headless = false
var check = false
var duration: Double?
var replication = "auto"
var playtests: [String] = []
var reportPath: String?
var mcp = false
/// `--memory-check`: run the scene `memoryCheckFrames` frames, then check memory against the project's budgets.
var memoryCheck = false
var memoryCheckFrames = 120
var bot = false
#if canImport(Darwin) || canImport(Glibc)
// The dedicated server's options (DedicatedServerOptions); GameRunner logs text unless --log json.
// Dedicated servers are macOS / Linux only (POSIX sockets).
var serverOptions = DedicatedServerOptions()
serverOptions.logFormat = .text
#endif
var arguments = Array(CommandLine.arguments.dropFirst())
#if canImport(EngineDB)
// PostgreSQL for `--server --database` and `GameRunner db migrate | status`.
EngineDB.install()
#endif
if arguments.first == "db" {
    #if canImport(Darwin) || canImport(Glibc)
    guard let command = GameplayStores.databaseCommand else { fail("this GameRunner was built without EngineDB: no database commands") }
    exit(command(Array(arguments.dropFirst()), ProcessInfo.processInfo.environment))
    #else
    fail("database commands need macOS or Linux")
    #endif
}
#if canImport(Darwin) || canImport(Glibc)
// `GameRunner rendezvous …`: the lobby, NAT punch-through and relay server (docs/Server.md "Rendezvous and relay server").
if arguments.first == "rendezvous" {
    var options = RendezvousHostOptions()
    options.logFormat = .text
    var rest = Array(arguments.dropFirst())
    do {
        while !rest.isEmpty {
            let flag = rest.removeFirst()
            let known = try options.apply(flag: flag) {
                guard !rest.isEmpty else { throw ServerError("\(flag) needs a value") }
                return rest.removeFirst()
            }
            if !known { fail("unknown rendezvous option \(flag)") }
        }
        let status = try MainActor.assumeIsolated { try RendezvousHost(options: options).run() }
        exit(status)
    } catch {
        fail("\(error)")
    }
}
if arguments.first == "world" {
    let status = MainActor.assumeIsolated { ZoneWorldCommand.run(Array(arguments.dropFirst())) }
    exit(status)
}
#endif
/// Server flags given on the command line (a zone's settings from the world file don't override them).
var explicitServerFlags: Set<String> = []
/// Live operations for clients (docs/LiveOps.md): where crash reports and telemetry go, a crash on purpose, the telemetry choice.
var reportURL: String?
var crashTest: Double?
var telemetryChoice: Bool?
/// `--zone-bot …`: the bot's own options (everything after it).
var zoneBotArguments: [String]?
@MainActor func value(_ option: String) -> String {
    guard !arguments.isEmpty else { fail("\(option) needs a value") }
    return arguments.removeFirst()
}
while !arguments.isEmpty {
    let argument = arguments.removeFirst()
    switch argument {
    case "--package":
        guard !arguments.isEmpty else { fail("--package needs a folder") }
        packagePath = arguments.removeFirst()
    case "--no-build":
        build = false
    case "--backend":
        guard let name = arguments.first, let backend = GraphicsBackend(rawValue: name) else { fail("--backend needs metal, vulkan or null") }
        arguments.removeFirst()
        config.backend = backend
    case "--terminal":
        // Draw the game in this terminal (EngineConfig.terminal).
        config.terminal = true
    case "--server":
        server = true
    case "--port":
        guard let number = UInt16(value("--port")) else { fail("--port needs a port number") }
        port = number
        explicitServerFlags.insert(argument)
    case "--zone-bot":
        zoneBotArguments = arguments
        arguments = []
    #if canImport(AcroBotKit)
    case "--load-world":
        loadWorldOptions = loadWorldOptions ?? LoadTestWorldOptions()
    case "--load-camps", "--load-per-camp", "--load-map", "--load-hubs", "--load-seed":
        var options = loadWorldOptions ?? LoadTestWorldOptions()
        _ = options.apply(flag: argument) { value(argument) }
        loadWorldOptions = options
    #endif
    case "--host":
        host = value("--host")
    case "--bot":
        bot = true
    case "--tick-rate", "--snapshot-rate", "--max-clients", "--health-port", "--health-host", "--no-health", "--log", "--avatars",
         "--stats-interval", "--save-slot", "--autosave", "--bandwidth", "--ws-port", "--no-ws", "--wt-port", "--cert", "--key", "--ws-ping",
         "--token-key", "--insecure-dev", "--token-protocol", "--token-address", "--database", "--character-save", "--world", "--zone",
         "--instance-host", "--instance-dedicated", "--instance-port",
         "--relevance", "--relevance-cell", "--gm-port", "--gm-host", "--gm-cert", "--gm-key", "--gm-login", "--gm-allowed-host":
        explicitServerFlags.insert(argument)
        #if canImport(Darwin) || canImport(Glibc)
        do {
            _ = try serverOptions.apply(flag: argument) { value(argument) }
        } catch {
            fail("\(error)")
        }
        #else
        fail("\(argument) is a dedicated server option: servers need macOS or Linux")
        #endif
    case "--connect":
        let address = value("--connect")
        guard let parsed = NetServerAddress(address) else { fail("--connect needs host:port (UDP), ws:// or wss://host:port (WebSocket) or https://host:port (WebTransport), not '\(address)'") }
        connect = parsed
    case "--login":
        loginURL = value("--login")
        guard loginURL!.lowercased().hasPrefix("http://") || loginURL!.lowercased().hasPrefix("https://") else { fail("--login takes the account service's https:// URL") }
    case "--insecure":
        insecure = true
    case "--token":
        let text = value("--token")
        guard let parsed = try? NetConnectToken(hex: text) else { fail("--token isn't a connect token (hex)") }
        token = parsed
    case "--headless":
        headless = true
    case "--check":
        check = true
    case "--duration":
        guard let seconds = Double(value("--duration")), seconds > 0 else { fail("--duration needs seconds") }
        duration = seconds
    case "--replicate":
        replication = value("--replicate")
        guard ["auto", "all", "marked"].contains(replication) else { fail("--replicate is auto, all or marked") }
    case "--playtest":
        playtests.append(value("--playtest"))
    case "--report":
        reportPath = value("--report")
    case "--memory-check":
        memoryCheck = true
    case "--frames":
        guard let frames = Int(value("--frames")), frames > 0 else { fail("--frames needs a number of frames") }
        memoryCheckFrames = frames
    case "--mcp":
        mcp = true
    case "--report-url":
        reportURL = value("--report-url")
    case "--crash-test":
        guard let seconds = Double(value("--crash-test")), seconds >= 0 else { fail("--crash-test needs seconds") }
        crashTest = seconds
    case "--telemetry":
        let choice = value("--telemetry")
        guard choice == "on" || choice == "off" else { fail("--telemetry takes on or off") }
        telemetryChoice = choice == "on"
    case "--version":
        print(EngineVersion.displayName)
        exit(0)
    case "--help", "-h":
        print(usage)
        exit(0)
    default:
        if argument.hasPrefix("-") { fail("Unknown option '\(argument)'\n\(usage)") }
        positional.append(argument)
    }
}
guard let moduleArgument = positional.first else { fail(usage) }
let scenePath = positional.dropFirst().first
if server && connect != nil { fail("--server and --connect exclude each other") }
if loginURL != nil && (server || connect != nil) { fail("--login goes without --server and --connect (the login service picks the server)") }
if headless && connect == nil && loginURL == nil && zoneBotArguments == nil { fail("--headless goes with --connect (--server is always headless)") }
if bot && !headless { fail("--bot goes with --connect … --headless") }
if (mcp || !playtests.isEmpty) && (server || connect != nil || check) { fail("--playtest and --mcp run alone (not with --server, --connect or --check)") }
if mcp && !playtests.isEmpty { fail("--mcp and --playtest exclude each other") }
if mcp && scenePath == nil { fail("--mcp needs a scene file") }
if memoryCheck && (scenePath == nil || server || connect != nil || mcp || !playtests.isEmpty) { fail("--memory-check runs a scene file alone") }
if reportPath != nil && playtests.isEmpty { fail("--report goes with --playtest") }
// The MCP client reads standard output: claim it before anything prints.
let mcpOutput = mcp ? PlaytestMCP.claimStandardOutput() : nil
// Clients (not servers or tools): the crash reporter and opt-in telemetry (docs/LiveOps.md).
if !server && !mcp && playtests.isEmpty && !check {
    let reports = reportURL ?? loginURL ?? ProcessInfo.processInfo.environment["ACRO_REPORT_URL"]
    #if !os(Windows)
    CrashReportUploader.prepare(app: "GameRunner", reportURL: reports)
    #endif
    if let telemetryChoice { TelemetryConsent.set(telemetryChoice, app: "GameRunner") }
    TelemetryClient.shared = TelemetryClient.start(app: "GameRunner", baseURL: reports)
    if let seconds = crashTest ?? ProcessInfo.processInfo.environment["ACRO_CRASH_TEST"].flatMap(Double.init) {
        if seconds == 0 { CrashReportUploader.crashForTesting() }
        DispatchQueue.global().asyncAfter(deadline: .now() + seconds) { CrashReportUploader.crashForTesting() }
    }
    atexit { TelemetryClient.shared?.end(timeout: 2) }
}

/// Loads the module: builds and links a target, or loads a library file.
@MainActor func loadModule() throws -> LoadedGameModule {
    let settings = GameModuleSettings(argument: moduleArgument)
    if let library = settings.library {
        return try GameModuleLoader.load(URL(fileURLWithPath: library))
    }
    let start = URL(fileURLWithPath: packagePath ?? FileManager.default.currentDirectoryPath)
    guard let package = GameModuleBuilder.findPackage(from: start) else { fail("No Package.swift at or above \(start.path)") }
    let builder = GameModuleBuilder(packageURL: package, target: moduleArgument)
    if build {
        print("Building \(moduleArgument)…")
        // The target's Script types, registered by a generated entry point (ScriptRegistry.swift).
        let registry = try builder.updateScriptRegistry()
        for skipped in registry.scan.skipped { print("Script not registered: \(skipped)") }
        let result = builder.build()
        guard result.succeeded else { throw GameModuleError.buildFailed(result.output) }
    }
    if builder.engineChangedSinceHostBuilt() { throw GameModuleError.engineChanged }
    let output = try GameModuleLoader.uniqueCopyURL(for: URL(fileURLWithPath: "\(moduleArgument).\(GameModuleLoader.libraryExtension)"))
    try builder.link(to: output)
    return try GameModuleLoader.load(output, copy: false)
}

/// Runs a module without a `Game`: its systems over a scene file, with the play systems
/// (`ScenePlayback`). `context.loadScene(path)` loads another scene file: `path` as given when
/// it exists, else relative to the first scene's folder or to an `Assets/` folder above it.
@MainActor final class SceneHost: Game {
    let module: GameModule
    let sceneURL: URL
    var renderer: SceneRenderer!
    var playback: ScenePlayback!
    /// The game's UI over the scene: `UILayoutPlayer` layouts (`world.gameUI`).
    let ui = UIContext.gameUI()
    /// The project the scene is in (its layouts, dialogues and timelines), when there is one.
    var assets: AssetDatabase?

    init(module: GameModule, sceneURL: URL) {
        self.module = module
        self.sceneURL = sceneURL
    }

    /// The file for a scene path game code asked for.
    static func resolve(_ path: String, from start: URL) -> URL {
        PlaytestHeadlessHost.resolve(path, from: start)
    }

    func setup(engine: Engine) throws {
        // The engine's own components (Camera, Sprite, physics…), so the scene file's load, as in exported games.
        GamePlayer.registerEngineComponents()
        renderer = try SceneRenderer(engine: engine)
        try renderer.registerMaterial(Material(shading: .blinnPhong, baseColor: Vec4(0.6, 0.6, 0.58, 1), checker: true, specular: 0.1),
                                      key: "checker")
        let start = sceneURL
        // A scene inside a project gets the project's assets (prefab meshes, character clips, UI layouts…).
        assets = ScenePlayback.projectAssets(containing: sceneURL)
        renderer.assets = assets
        if let assets { print("Assets: \(assets.project.name) (\(assets.allRecords.count) assets)") }
        playback = ScenePlayback(module: module, context: GameContext(input: engine.input),
                                 runtime: ProjectRuntimeSettings(ui: assets?.project.settings.runtime?.ui,
                                                                  achievements: assets?.project.settings.runtime?.achievements,
                                                                  steam: assets?.project.settings.runtime?.steam), audio: engine.audio,
                                 assets: { [weak self] in self?.assets }) { path in
            try Data(contentsOf: SceneHost.resolve(path, from: start))
        }
        playback.uiRoot = ui.root
        // The menus' graphics settings and Quit (Roadmap 5C).
        playback.applyGraphics = { [weak engine] in if let engine { $0.apply(to: engine) } }
        playback.quit = { [weak engine] in engine?.quit(reason: "the game's Quit was chosen") }
        if let assets { playback.uiImages = UIBuildView.imageLoader(renderer: renderer, assets: assets) }
        // Steam (Roadmap 7C) when the project turns it on; ACRO_FAKE_STEAM=1 runs an in-memory one.
        playback.startSteam()
        try playback.load(sceneURL.path)
        engine.world = playback.world
    }

    /// Runs before the world's update, so a scene asked for last frame loads between updates.
    func update(engine: Engine, dt: Float) {
        if memoryCheck { checkMemory(engine: engine) }
        playback.applyPendingScene()
        ui.update(engine: engine, dt: dt)
    }

    /// After the world's update, so the UI shows this frame's values.
    func renderOffscreen(engine: Engine, frame: Frame) {
        renderer.renderOffscreen(world: playback.world, engine: engine, frame: frame)
        ui.draw(into: engine.ui)
    }

    func render(engine: Engine, pass: RenderPass) { renderer.draw(pass) }

    /// `--memory-check`: after `memoryCheckFrames` frames, the measured memory against the
    /// project's budget for this platform; exits 0, or 3 when over (1 without a project).
    private var framesRun = 0
    private func checkMemory(engine: Engine) {
        framesRun += 1
        guard framesRun > memoryCheckFrames else { return }
        guard let assets else {
            print("--memory-check: the scene isn't in a project, so there's no budget")
            exit(1)
        }
        let platform = CookPlatform.current.rawValue
        let settings = assets.memoryBudgets
        let report = MemoryTracker.report(assets: assets)
        print("Memory after \(memoryCheckFrames) frames: GPU " + String(format: "%.1f", MemoryBudgetCheck.megabytes(report.gpuBytes))
              + " MB, CPU " + String(format: "%.1f", MemoryBudgetCheck.megabytes(report.cpuBytes)) + " MB")
        for entry in report.entries where entry.bytes > 0 {
            print("  \(entry.id): " + String(format: "%.1f MB", MemoryBudgetCheck.megabytes(entry.bytes)))
        }
        let violations = MemoryBudgetCheck.violations(report, budget: settings.budget(for: platform), platform: platform)
        for violation in violations { print("over budget: " + violation.message) }
        print(settings.budgets.isEmpty ? "No memory budgets in \(assets.project.name)'s Project.json"
              : violations.isEmpty ? "Memory budgets (\(platform)): OK" : "Memory budgets (\(platform)): \(violations.count) over")
        exit(violations.isEmpty ? 0 : 3)
    }
}

MainActor.assumeIsolated {
    do {
        // "none": no game code, only the engine's play systems (visual scripts, physics…).
        let loaded = moduleArgument == "none" ? nil : try loadModule()
        let module = loaded?.module ?? GameModule()
        if loaded == nil { module.name = "none" }
        // Scenes name components by their registered names.
        for component in module.components { ComponentRegistry.register(component.type) }
        ComponentRegistry.register(Spin.self, FieldAnimator.self, LightFlicker.self, CameraPath.self, TimelinePlayer.self, TilemapMotion.self, TilemapLayerSprites.self, PathFollower.self, UILayoutPlayer.self,
                                   VisualScript.self)
        SkeletalAnimation.registerComponents()  // MeshRenderer, Skin, Animator: placed models and characters
        PhysicsWorld.registerComponents()  // Collider, RigidBody, CharacterController (a dedicated server's avatars)
        GameplayComponents.register()  // Health, Hitbox, Hurtbox, Interactable, Door…
        CameraRig.register()
        print("Loaded \(module.name): \(module.componentNames.joined(separator: ", "))")
        if check {
            // The module filled in this process's GameModule through Engine's API (on Windows,
            // imports bound to this executable), and its component types must work with Engine's
            // registry here. A smoke test for loading, not for the module's behavior.
            var problems: [String] = []
            if module.abiMinorVersion <= 0 { problems.append("the module recorded no ABI minor version") }
            for component in module.components {
                guard let registered = ComponentRegistry.type(named: component.name) else {
                    problems.append("\(component.name) isn't in the registry"); continue
                }
                if ObjectIdentifier(registered) != ObjectIdentifier(component.type) {
                    problems.append("\(component.name) is registered as another type")
                }
                if ObjectIdentifier(type(of: component.makeDefault())) != ObjectIdentifier(component.type) {
                    problems.append("\(component.name)'s default value has another type")
                }
            }
            guard problems.isEmpty else { fail("Check failed:\n" + problems.joined(separator: "\n")) }
            print("Check passed: \(module.components.count) components, ABI \(GameModuleABI.version).\(module.abiMinorVersion), loaded from \(loaded?.loadedURL.lastPathComponent ?? "nothing")")
            exit(0)
        }
        if !playtests.isEmpty {
            exit(PlaytestRun.run(module: module, scenePath: scenePath, playtests: playtests, reportPath: reportPath))
        }
        if let mcpOutput, let scenePath {
            try PlaytestRun.serve(module: module, sceneURL: URL(fileURLWithPath: scenePath), output: mcpOutput)
            exit(0)
        }
        let sceneURL = scenePath.map { URL(fileURLWithPath: $0) }
        #if canImport(Darwin) || canImport(Glibc)
        if let zoneBotArguments {
            try ZoneBot(module: module, sceneURL: sceneURL, options: ZoneBot.parse(zoneBotArguments)).run()
            exit(0)
        }
        #endif
        if let loginURL, headless {
            // A headless client logs in with credentials from the environment and plays the
            // character it names (made when missing), as a bot would.
            let environment = ProcessInfo.processInfo.environment
            guard let email = environment["ACRO_LOGIN_EMAIL"], let password = environment["ACRO_LOGIN_PASSWORD"] else {
                fail("--login --headless needs ACRO_LOGIN_EMAIL and ACRO_LOGIN_PASSWORD")
            }
            let login = AcroLoginClient(baseURL: loginURL, transport: AcroHTTP.standard(verifyCertificate: !insecure),
                                        store: AcroLoginSessionStore(app: "GameRunner-\(module.name)"))
            let selection = try login.loginAndSelect(email: email, password: password, register: environment["ACRO_LOGIN_REGISTER"] == "1",
                                                     character: environment["ACRO_LOGIN_CHARACTER"] ?? "Runner")
            guard let address = selection.server(forBrowser: false) else { fail("the realm has no address: \(selection.servers)") }
            print("Logged in: \(selection.character.name) on \(selection.character.realm) (\(selection.character.ownerKey)), connecting to \(address)")
            connect = address
            token = try selection.connectToken()
        }
        if let loginURL, !headless {
            #if canImport(Darwin) || canImport(Glibc)
            var options = NetRunOptions(role: .server)
            options.verifyCertificate = !insecure
            options.duration = duration
            options.replication = NetRunOptions.Replication(rawValue: replication) ?? .auto
            let login = AcroLoginClient(baseURL: loginURL, transport: AcroHTTP.standard(verifyCertificate: !insecure),
                                        store: AcroLoginSessionStore(app: "GameRunner-\(module.name)"))
            login.deviceName = "GameRunner"
            config.title = "\(module.name) (\(loginURL))"
            let engine = try Engine(config: config)
            try engine.run(AcroLoginGame(login: login, title: module.name) { selection in
                guard let address = selection.server(forBrowser: false) else { throw NetRunError("the realm has no address: \(selection.servers)") }
                var clientOptions = options
                clientOptions.role = .client(address)
                clientOptions.token = try selection.connectToken()
                return NetClientGame(module: module, sceneURL: sceneURL, server: address, options: clientOptions)
            })
            exit(0)
            #else
            fail("Networked runs need UDP sockets (macOS or Linux)")
            #endif
        }
        if server || connect != nil {
            #if canImport(Darwin) || canImport(Glibc)
            var options = NetRunOptions(role: connect.map { .client($0) } ?? .server)
            options.verifyCertificate = !insecure
            options.token = token ?? ProcessInfo.processInfo.environment["ACRO_CONNECT_TOKEN"].flatMap { try? NetConnectToken(hex: $0) }
            options.port = port
            options.host = host
            options.headless = headless
            options.duration = duration
            options.replication = NetRunOptions.Replication(rawValue: replication) ?? .auto
            options.bot = bot
            serverOptions.port = port
            serverOptions.host = host
            if let path = serverOptions.worldConfigPath, let id = serverOptions.zoneID {
                // A zone server of a multi-zone world: its ports and token addresses from the world file.
                let world = try ZoneWorldConfig.load(path: path)
                guard let zone = world.zone(id: id) else { fail("--zone \(id) isn't in \(path): \(world.zones.map(\.id).joined(separator: ", "))") }
                serverOptions.applyZone(zone, explicit: explicitServerFlags)
            }
            options.server = serverOptions
            if server {
                exit(try NetRun.runServer(module: module, sceneURL: sceneURL, options: options))
            }
            if let connect, headless {
                try NetRun.runHeadlessClient(module: module, sceneURL: sceneURL, server: connect, options: options)
                exit(0)
            }
            if let connect {
                config.title = "\(module.name) (client of \(connect))"
                let engine = try Engine(config: config)
                try engine.run(NetClientGame(module: module, sceneURL: sceneURL, server: connect, options: options))
                exit(0)
            }
            #else
            fail("Networked runs need UDP sockets (macOS or Linux)")
            #endif
        }
        let game: any Game
        if let scenePath {
            game = SceneHost(module: module, sceneURL: URL(fileURLWithPath: scenePath))
        } else if let makeGame = module.makeGame {
            game = makeGame()
        } else {
            fail("\(module.name) has no Game of its own: pass a scene file")
        }
        config.title = module.name
        let engine = try Engine(config: config)
        try engine.run(game)
    } catch {
        fail("\(error)")
    }
}
