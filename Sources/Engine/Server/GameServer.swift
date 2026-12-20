// Dedicated servers run on macOS and Linux (POSIX sockets).
#if canImport(Darwin) || canImport(Glibc)
import Foundation
import EngineAssets
import EngineCore
import EngineNet
import EngineScene
import EngineViewport
import EngineKit
import EngineGameUI

// The runtime of an exported dedicated server (`Editor --build-server`, `game.buildServer`;
// GameExporter with `server`): one executable with Engine (built headless: no Vulkan, GLFW or
// window system) and the game module linked in, and the game's asset pack. Its generated
// `main.swift` calls `GameServer.main(module:)`, which mounts the pack, loads the start scene
// (or `--scene`) with the module's systems and the play systems (`ScenePlayback` without
// audio, UI or rendering; physics when the scene has colliders), and runs a `DedicatedServer`.
// A pack without scenes runs the module's networked world (`GameModule.networkedWorld`).
//
//   <server> [--pack <file>] [--scene <path>] [DedicatedServerOptions flags] [--version]
//   <server> --check-health [--health-port 8080]     (exit 0 when GET /healthz answers 200)
//
// Environment: ENGINE_PACK (the pack), ENGINE_USER_DATA_DIR (where `--save-slot` saves go),
// ENGINE_LOG (the engine's own log filter; its messages appear as `engine.log` events).

@MainActor
public enum GameServer {
    public struct Options: Equatable, Sendable {
        public var pack: String?
        public var scene: String?
        public var server = DedicatedServerOptions()
        public var version = false
        /// `--check-health`: ask a running server's health endpoint and exit.
        public var checkHealth = false

        public init() {}

        public static let usage = "Usage: <server> [--pack <file.pack>] [--scene <path>] \(DedicatedServerOptions.usage) [--version]\n"
            + "       <server> --check-health [--health-port 8080]\n"
            + "       <server> db migrate | status [--database <postgres://…>]   (or ACRO_DATABASE_URL; needs EngineDB)"

        public static func parse(_ arguments: [String]) throws -> Options {
            var options = Options()
            var rest = arguments[...]
            func value(_ flag: String) throws -> String {
                guard let next = rest.popFirst() else { throw ServerError("\(flag) needs a value\n\(usage)") }
                return next
            }
            while let argument = rest.popFirst() {
                switch argument {
                case "--pack": options.pack = try value(argument)
                case "--scene": options.scene = try value(argument)
                case "--version": options.version = true
                case "--check-health": options.checkHealth = true
                case "--help", "-h": throw ServerError(usage)
                default:
                    guard try options.server.apply(flag: argument, value: { try value(argument) }) else {
                        throw ServerError("Unknown option '\(argument)'\n\(usage)")
                    }
                }
            }
            return options
        }
    }

    /// Registers the module, mounts `pack` and builds the server's world: the start scene (or
    /// `scene`) through a `ScenePlayback`, else the module's networked world.
    public static func makeServer(module entry: (UnsafeMutableRawPointer) -> Int32, pack: AssetPack, options: Options,
                                  log: ServerLog) throws -> DedicatedServer {
        GamePlayer.registerEngineComponents()
        let module = try GamePlayer.register(module: entry)
        for component in module.components {
            ComponentRegistry.register(component.type)
            // Fills in fields a scene saved before they existed doesn't have (World.load).
            ComponentRegistry.setDefault(named: component.type.componentName, component.makeDefault)
        }
        if let warning = GamePlayer.packVersionWarning(pack.manifest) { log.warning("pack.version", ["message": .string(warning)]) }
        let assets = AssetDatabase(mounting: pack)
        let name = module.name.isEmpty ? pack.manifest.name : module.name
        let world = DedicatedServer.numberedWorld()
        // Headless: pose only the bones gameplay reads; trees far from players slow down and sleep.
        world.animationPoses = .gameplay
        world.behaviorLOD = BehaviorLODSettings()
        world.allowsHitStop = false
        var sceneName: String?
        if let start = options.scene ?? pack.manifest.startScene {
            let context = GameContext(input: Input())
            context.scenes = pack.manifest.scenes.map(\.path)
            let playback = ScenePlayback(module: module, context: context, world: world, runtime: pack.manifest.runtime ?? ProjectRuntimeSettings(),
                                         audio: nil, assets: { [assets] in assets },
                                         log: { [log] line in log.info("game.log", ["message": .string(line)]) }) { path in try pack.scene(path) }
            // A streamed world's cells all load on the server (their main level: colliders and gameplay
            // entities); clients stream their own copies and the relevance grid decides what each gets.
            playback.worldStreamingMode = .everything
            try playback.load(start)
            playbacks.append(playback)
            sceneName = start
        } else if let populate = module.populateNetworkedWorld {
            populate(world)
            for warning in module.addSystems(to: world, context: GameContext(input: Input())) { log.warning("game.systems", ["message": .string(warning)]) }
        } else {
            throw ServerError("\(pack.name) has no scenes and \(name) has no networked world (GameModule.networkedWorld): nothing to serve")
        }
        world.assignsEntityIDs = false
        let transport = try DedicatedServer.makeTransport(options: options.server)
        return DedicatedServer(world: world, transport: transport, options: options.server, name: name, scene: sceneName, log: log,
                               protocolVersion: module.netProtocolVersion ?? 1, registerMessages: module.registerServerMessages,
                               gameplay: module.gameplayServerConfiguration(), assets: { [assets] in assets })
    }

    /// Kept alive while the server runs (the world's systems refer to it weakly).
    private static var playbacks: [ScenePlayback] = []

    /// The exported server's whole `main`. Exits with a message on failure.
    public static func main(module entry: (UnsafeMutableRawPointer) -> Int32,
                            arguments: [String] = Array(CommandLine.arguments.dropFirst())) -> Never {
        // `<server> db migrate | status [--database <url>]`: the gameplay database (EngineDB).
        if arguments.first == "db" {
            guard let command = GameplayStores.databaseCommand else {
                FileHandle.standardError.write(Data("this server was built without EngineDB: no database commands\n".utf8))
                exit(2)
            }
            exit(command(Array(arguments.dropFirst()), ProcessInfo.processInfo.environment))
        }
        let options: Options
        do {
            options = try Options.parse(arguments)
        } catch {
            FileHandle.standardError.write(Data("\(error)\n".utf8))
            exit(2)
        }
        if options.version {
            print(EngineVersion.displayName)
            exit(0)
        }
        if options.checkHealth {
            let port = options.server.healthPort ?? 8080
            guard let answer = ServerHealthEndpoint.get(port: port), answer.status == 200 else {
                FileHandle.standardError.write(Data("unhealthy: no 200 from 127.0.0.1:\(port)/healthz\n".utf8))
                exit(1)
            }
            print(answer.body)
            exit(0)
        }
        let log = ServerLog(format: options.server.logFormat)
        log.captureEngineLog()
        do {
            let pack = try AssetPack(url: try GamePlayer.findPack(explicit: options.pack))
            let server = try makeServer(module: entry, pack: pack, options: options, log: log)
            exit(try server.run())
        } catch {
            log.error("server.failed", ["error": .string("\(error)")])
            exit(1)
        }
    }
}
#endif
