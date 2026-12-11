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
import EngineText
import EngineUI
import EngineViewport
import EngineKit
import EngineGameUI

// Game code as a dynamic library ("game module") that a host — the editor, or `GameRunner` —
// loads at run time, so the editor can load any game and reload its code without restarting.
//
// ## The ABI
//
// A module exports one C symbol, `GameModuleABI.entryPoint`, with the signature
// `@convention(c) (UnsafeMutableRawPointer) -> Int32`. The host passes an unretained
// `GameModule`; the module fills it in (name, components, systems, optionally a `Game` for
// standalone runs) and returns the ABI version it was built for:
//
// ```swift
// import Engine
//
// @_cdecl("acro_module_v1")
// public func registerGameModule(_ module: UnsafeMutableRawPointer) -> Int32 {
//     GameModule.register(module) { game in
//         game.name = "MyGame"
//         game.component(Health.self) { Health(points: 100) }
//         game.system("mygame.regen") { world, context in … }
//     }
// }
// ```
//
// Everything else that crosses the boundary is a Swift type owned by Engine (`GameModule`,
// `Component`, `World`, `Input`, `Game`). That only works if the host and the module use the
// *same* copy of Engine: a second copy would have its own type metadata (its `Transform` is
// not the host's, so `world.get(Transform.self, …)` finds nothing) and its own globals (a
// second `ComponentRegistry`). So the module is linked from the game target's object files
// alone, with Engine's symbols left undefined and resolved against the host process when it
// is loaded (`-undefined dynamic_lookup` on macOS; shared libraries may have undefined
// symbols on Linux, where the host is linked with `--export-dynamic`). Windows DLLs can't
// leave symbols undefined: there the engine's other modules are DLLs of their own
// (EngineCore.dll ... EngineRendering.dll, beside the executable), the host links the Engine
// module in and exports its symbols, and the module links against the host's import library
// (`GameRunner.lib` beside `GameRunner.exe`) and the modules' (`EngineCore.lib` ...), so it imports
// Engine's symbols from the running executable and the rest from the DLLs the host loaded. All
// of them are compiled with their symbols exported and game targets compile against them with
// dllimport (see Package.swift, "Engine DLLs on Windows"). `GameModuleBuilder` does that link. A SwiftPM `.dynamic` library product would not work: SwiftPM links a
// product's whole target closure statically, Engine included, and a package can't depend on
// its own products to get a shared `libEngine`. See README "Game modules".
//
// ## Versions
//
// The major version is in the entry point's name (`_v1`) and is what `register` returns; a
// host refuses another one. Minor versions add optional parts a module may use, and old
// modules keep loading: `register` records the minor version the module was compiled
// against (`GameModule.abiMinorVersion`, 0 for modules from before minor versions).
// 1.1 added the reload hooks (`willUnload` / `didLoad`, below); 1.2 component icons for the
// editor (`icon(_:for:)`; modules without them get the editor's fallback icon); 1.3 the world
// for networked runs (`networkedWorld(_:)`, `GameRunner --server` / `--connect`); 1.4 scene
// switching from game code (`GameContext.loadScene(_:)`); 1.5 the scripts entry point
// (`GameModuleABI.scriptsEntryPoint`, below); 1.6 typed network messages for networked runs and
// dedicated servers (`netMessages(protocolVersion:server:client:)`); 1.7 the networked gameplay
// services' configuration (`netGameplay(server:client:)`; older modules get the defaults).
//
// ## Scripts without registration
//
// A module may export a second entry point, `GameModuleABI.scriptsEntryPoint` (same
// signature), which hosts call after the main one. It is generated, not written: before every
// build the host scans the game target for `Script` types and writes
// `ScriptRegistry.generated.swift` into its folder (ScriptRegistry.swift), registering each one
// with `discoveredScript(_:)` (skipped when the main entry point registered that type already).
// The main entry point is optional: a module with only the scripts one is named after its target,
// so a game can be nothing but script files. Exported games call both the same way
// (`GameModuleABI.callEntryPoints`).
//
// ## State across reloads
//
// Each load maps a fresh copy of the library, so the module's statics (singletons, caches,
// counters) start over. ECS state survives on its own (components are serialized and
// restored); for the rest, hand it from the old code to the new as Codable data:
//
// ```swift
// game.willUnload { Stats.shared }                       // any Encodable; JSON in between
// game.didLoad(Stats.self) { saved in Stats.shared = saved ?? Stats() }
// ```
//
// The host calls the old module's `willUnload` before taking it out and the new module's
// `didLoad` after its types are registered, with the decoded state (nil on the first load,
// when the previous version saved nothing, or when the data doesn't decode as the new type:
// keep the type's decoding tolerant with optionals or `decodeIfPresent`). An unload keeps the
// state for the next load.
//
// Consequences: a module must be built from the same Engine sources, in the same
// configuration, as the host that loads it (Engine is not built for library evolution, so
// struct layouts are baked into the module). The loader rejects a module that carries its
// own Engine, and the builder refuses to load one built after Engine changed under a
// running host.

/// The game module ABI's constants.
public enum GameModuleABI {
    /// The C symbol a module exports. The version is part of the name, so a module built for
    /// another ABI fails to load with a clear error rather than misbehaving.
    public static let entryPoint = "acro_module_v1"
    /// The entry point's name from before the engine was called Acro; still loaded.
    public static let legacyEntryPoint = "swift_game_engine_module_v1"
    /// What `GameModule.register` returns; checked by the loader. Inlinable, so a module
    /// returns the version it was compiled against, not the host's.
    @inlinable public static var version: Int32 { 1 }
    /// Optional additions within the major version (see "Versions" above); recorded in
    /// `GameModule.abiMinorVersion` by `register`, compiled into the module like `version`.
    @inlinable public static var minorVersion: Int32 { 7 }
    /// The generated entry point that registers the target's `Script` types (ABI 1.5, see
    /// "Scripts without registration" above). Optional, called after `entryPoint`.
    public static let scriptsEntryPoint = "acro_scripts_v1"
    /// An entry point's signature (`@convention(c) (UnsafeMutableRawPointer) -> Int32`).
    public typealias EntryPoint = (UnsafeMutableRawPointer) -> Int32

    /// Calls a module's entry points on the `GameModule` at `raw`: `main` (the hand-written one),
    /// then `scripts` (the generated one); either may be missing. Returns the ABI version they
    /// report (the first that differs from the host's, 0 with neither), as one entry point would.
    public static func callEntryPoints(_ raw: UnsafeMutableRawPointer, main: EntryPoint?, scripts: EntryPoint?) -> Int32 {
        var reported: Int32 = 0
        for entry in [main, scripts].compactMap({ $0 }) {
            reported = entry(raw)
            if reported != version { return reported }
        }
        return reported
    }

    /// A symbol only Engine defines; a module that defines it too carries its own Engine.
    public static let engineMarker = "acro_host_marker"
}

/// Defined by Engine only (see `GameModuleABI.engineMarker`).
@_cdecl("acro_host_marker")
public func acroHostMarker() -> Int32 { GameModuleABI.version }

/// The marker's address in this image (taken here: elsewhere the compiler emits a second
/// definition of the C symbol).
nonisolated(unsafe) let acroHostMarkerAddress = unsafeBitCast(
    acroHostMarker as @convention(c) () -> Int32, to: UnsafeMutableRawPointer.self)

/// What a game module registers with its host: filled in by the module's entry point (see
/// the notes at the top of this file).
@MainActor
public final class GameModule {
    /// The module's display name ("SampleGame").
    public var name = ""
    /// One line about the game, shown by the editor.
    public var summary = ""
    /// Component types, in registration order.
    public private(set) var components: [GameComponent] = []
    /// Systems, in registration order. Hosts add them while the game runs (the editor's play
    /// mode) and remove them when it stops or the module is unloaded.
    public private(set) var systems: [GameSystem] = []
    /// The game for standalone runs (`GameRunner`); nil runs the module's systems on a scene.
    public var makeGame: (@MainActor () -> any Game)?
    /// The ABI minor version the module was built against (set by `register`; 0: older).
    public var abiMinorVersion: Int32 = 0
    /// Returns the state to hand to the next version of the module, as JSON (see "State
    /// across reloads" above). Set with `willUnload(_:)`.
    public private(set) var saveState: (@MainActor () throws -> Data)?
    /// Takes the previous version's state (nil: none). Set with `didLoad(_:_:)`.
    public private(set) var restoreState: (@MainActor (Data?) -> Void)?
    /// Fills the world a networked run starts from. Set with `networkedWorld(_:)`.
    public private(set) var populateNetworkedWorld: (@MainActor (World) -> Void)?
    /// The protocol version of the module's typed network messages (`netMessages`); clients
    /// with another one are told to update. nil: the module declared none (hosts use 1).
    public private(set) var netProtocolVersion: UInt32?
    /// Registers the module's typed message handlers on a server (`NetServerMessages.on`,
    /// `.register`). Set with `netMessages(protocolVersion:server:client:)`.
    public private(set) var registerServerMessages: (@MainActor (NetServerMessages) -> Void)?
    /// The same on a client (`NetClientMessages.on`).
    public private(set) var registerClientMessages: (@MainActor (NetClientMessages) -> Void)?
    /// Changes the networked gameplay services a server makes (ABI 1.7). Set with `netGameplay(server:client:)`.
    public private(set) var configureGameplayServer: (@MainActor (inout NetGameplayServer.Configuration) -> Void)?
    /// The same on a client.
    public private(set) var configureGameplayClient: (@MainActor (inout NetGameplayClient.Configuration) -> Void)?

    public init() {}

    /// Before this module is reloaded or unloaded: `save` returns state (statics, caches) for
    /// the next version, encoded as JSON (ABI 1.1).
    public func willUnload<State: Encodable>(_ save: @escaping @MainActor () -> State) {
        saveState = {
            let encoder = JSONEncoder()
            encoder.outputFormatting = .sortedKeys
            return try encoder.encode(save())
        }
    }

    /// After this module was loaded and its types registered: `restore` gets what the previous
    /// version's `willUnload` saved, decoded as `State`, or nil (first load, nothing saved, or
    /// it doesn't decode) (ABI 1.1).
    public func didLoad<State: Decodable>(_ type: State.Type, _ restore: @escaping @MainActor (State?) -> Void) {
        restoreState = { data in restore(data.flatMap { try? JSONDecoder().decode(State.self, from: $0) }) }
    }

    /// The world a networked run starts from, built without a renderer (ABI 1.3): `GameRunner
    /// --server` simulates it with the module's systems, and `GameRunner --connect` clients
    /// build the same one and show what the server replicates into it. The host numbers the
    /// entities' ids in spawn order on both sides, so spawn the same entities in the same order
    /// (no randomness) and they are matched by id. Mark what the server sends with `Replicated`
    /// (without any, every entity with a Transform is replicated). Used when no scene file is given.
    public func networkedWorld(_ populate: @escaping @MainActor (World) -> Void) {
        populateNetworkedWorld = populate
    }

    /// The module's typed network messages (NetMessages.swift; ABI 1.6). A dedicated server
    /// (`GameRunner --server`, an exported server) makes one `NetServerMessages` with
    /// `protocolVersion` and passes it to `server` to register handlers (`on(_:)`,
    /// `register(_:)` for `NetRequest`s); clients (`GameRunner --connect`) make a
    /// `NetClientMessages` with the same version and pass it to `client`. Bump the version
    /// whenever a message type changes shape: clients with another one are told to update.
    /// Handlers can reach the server's world through `context.server.world`, and a running
    /// `DedicatedServer` through `DedicatedServer.current`.
    public func netMessages(protocolVersion: UInt32 = 1, server: (@MainActor (NetServerMessages) -> Void)? = nil,
                            client: (@MainActor (NetClientMessages) -> Void)? = nil) {
        netProtocolVersion = protocolVersion
        registerServerMessages = server
        registerClientMessages = client
    }

    /// The networked gameplay services (EngineNet/Net/GameplayNet.swift; ABI 1.7). Hosts make a
    /// `NetGameplayServer` (abilities, targeting, inventories, loot, vendors, quests) on every
    /// dedicated server and in editor network play, and a `NetGameplayClient` on every client,
    /// after `netMessages`' handlers. `server` / `client` change what they make: pick services,
    /// rate limits, stores, the starting kit, or opt out with `services = []`. Without this
    /// call (and in modules built before 1.7) they make everything with the defaults.
    public func netGameplay(server: (@MainActor (inout NetGameplayServer.Configuration) -> Void)? = nil,
                            client: (@MainActor (inout NetGameplayClient.Configuration) -> Void)? = nil) {
        configureGameplayServer = server
        configureGameplayClient = client
    }

    /// The server configuration this module asks for (the defaults changed by `netGameplay`).
    public func gameplayServerConfiguration() -> NetGameplayServer.Configuration {
        var configuration = NetGameplayServer.Configuration()
        configureGameplayServer?(&configuration)
        return configuration
    }

    /// The client configuration this module asks for.
    public func gameplayClientConfiguration() -> NetGameplayClient.Configuration {
        var configuration = NetGameplayClient.Configuration()
        configureGameplayClient?(&configuration)
        return configuration
    }

    /// Registers a component type, created with `make` by the editor's Add Component. Give it
    /// a stable `componentName`: saved scenes and hot reload refer to it by name.
    public func component<C: Component>(_ type: C.Type, make: @escaping () -> C) {
        components.append(GameComponent(type: type, makeDefault: make))
    }

    /// Registers a component type with its editor icon (see `icon(_:for:)`).
    public func component<C: Component>(_ type: C.Type, icon: String, make: @escaping () -> C) {
        component(type, make: make)
        self.icon(icon, for: C.componentName)
    }

    /// The editor's icon for the component named `componentName` (Add Component, inspector
    /// headers, hierarchy rows): a built-in icon's name (`VectorIcon.builtinNames`, Lucide
    /// names such as "coins" or "heart") or SVG markup on a 24x24 view box
    /// (`<circle cx="12" cy="12" r="8"/>`, see `VectorIcon`). Components without one get a
    /// fallback icon (ABI 1.2).
    public func icon(_ icon: String, for componentName: String) {
        componentIcons[componentName] = icon
    }

    /// Editor icons by component name, as given to `icon(_:for:)`.
    public private(set) var componentIcons: [String: String] = [:]

    /// Registers a system for `stage`, run by the host's world while the game runs. `name`
    /// must be unique in the world (prefix it with the game's name); `before` / `after` name
    /// another system in the same stage (ignored, with a warning, when there is none).
    public func system(_ name: String, stage: SystemStage = .update, before: String? = nil, after: String? = nil,
                       _ run: @escaping @MainActor (World, GameContext) -> Void) {
        systems.append(GameSystem(name: name, stage: stage, before: before, after: after, run: run))
    }

    /// For the module's entry point: fills the host's `GameModule` (passed as `raw`) with
    /// `body` and returns the ABI version the module was built for.
    @inlinable
    public nonisolated static func register(_ raw: UnsafeMutableRawPointer, _ body: @MainActor (GameModule) -> Void) -> Int32 {
        let address = UInt(bitPattern: raw)
        MainActor.assumeIsolated {
            let module = Unmanaged<GameModule>.fromOpaque(UnsafeRawPointer(bitPattern: address)!).takeUnretainedValue()
            module.abiMinorVersion = GameModuleABI.minorVersion
            body(module)
        }
        return GameModuleABI.version
    }

    /// For the generated scripts entry point (ABI 1.5): registers `type` with `script(_:)` unless
    /// the module registered that type, or a component with its name, already (by hand, in the
    /// main entry point).
    public func discoveredScript<S: Script>(_ type: S.Type) {
        let registered = components.contains { ObjectIdentifier($0.type) == ObjectIdentifier(S.self) || $0.name == S.componentName }
        if !registered { script(type) }
    }

    /// The component names, in registration order.
    public var componentNames: [String] { components.map(\.name) }

    // MARK: Systems

    /// Adds the module's systems to `world`, each called with `context`. Returns warnings
    /// (a name already taken, a missing `before` / `after` anchor); never traps.
    @discardableResult
    public func addSystems(to world: World, context: GameContext) -> [String] {
        var warnings: [String] = []
        for system in systems {
            let taken = SystemStage.allCases.contains { world.systemNames(in: $0).contains(system.name) }
            if taken {
                warnings.append("System '\(system.name)' already exists; skipped")
                continue
            }
            let names = world.systemNames(in: system.stage)
            var before = system.before, after = system.after
            if let anchor = before ?? after, !names.contains(anchor) {
                warnings.append("System '\(system.name)': no system '\(anchor)' in \(system.stage); added last")
                before = nil
                after = nil
            }
            if before != nil { after = nil }
            let run = system.run
            world.addSystem(system.name, stage: system.stage, before: before, after: after) { world in run(world, context) }
        }
        return warnings
    }

    /// Removes the module's systems from `world`, and what its `Script`s left in the world's
    /// script state (closure timers, event handlers, removal observers: code from this module,
    /// which mustn't outlive it).
    public func removeSystems(from world: World) {
        for system in systems { world.removeSystem(named: system.name) }
        for cleanup in scriptCleanups { cleanup(world) }
    }

    /// Run by `removeSystems(from:)`, one per `script(_:)`.
    var scriptCleanups: [@MainActor (World) -> Void] = []
}

/// A component type a game module registers.
public struct GameComponent {
    public let type: any Component.Type
    public let makeDefault: () -> any Component
    public var name: String { type.componentName }

    public init(type: any Component.Type, makeDefault: @escaping () -> any Component) {
        self.type = type
        self.makeDefault = makeDefault
    }
}

/// A system a game module registers (see `GameModule.system`).
public struct GameSystem {
    public let name: String
    public let stage: SystemStage
    public let before: String?
    public let after: String?
    public let run: @MainActor (World, GameContext) -> Void
}

/// What a game module's systems get from the host besides the world.
@MainActor
public final class GameContext {
    /// The game's input: the editor's `gameInput` (Game View and injected input, never the
    /// editor's own clicks) or the window's input in a standalone run.
    public let input: Input
    /// Writes a line to the host's log (the editor's console).
    public let log: @MainActor (String) -> Void

    public init(input: Input, log: @escaping @MainActor (String) -> Void = { print($0) }) {
        self.input = input
        self.log = log
    }

    // MARK: Scenes (ABI 1.4)

    /// The scene playing, as the host names it: the path given to `loadScene` (or the start
    /// scene's). Nil when the host isn't playing a scene file (a module's own `Game`, a
    /// networked run's built world). Set by the host.
    public var scene: String?
    /// The scenes `loadScene` can switch to when the host knows them: an exported game's cooked
    /// scenes (the project's `build.scenes`), relative to `Assets/`. Empty: unknown (the editor
    /// and `GameRunner` load any scene file). Set by the host.
    public var scenes: [String] = []
    /// The scene `loadScene` asked for, not loaded yet.
    public private(set) var pendingScene: String?

    /// Switches to the scene at `path` after the current frame: the host clears the world,
    /// loads the scene and restarts the play systems (physics, audio, sprite animation and the
    /// module's own), so systems see the new scene from the next frame on. State outside the
    /// ECS (statics) carries over; entities don't. Paths are relative to `Assets/`
    /// ("Scenes/Level2.scene"; a leading "Assets/" and a bare file name work too). An exported
    /// game only has the scenes it was built with (`build.scenes` in Project.json), so list
    /// every scene the game switches to there. A failed load is logged and the current scene
    /// keeps playing. Calling it again in the same frame replaces the request; `reloadScene()`
    /// starts the current scene over.
    public func loadScene(_ path: String) {
        pendingScene = path
    }

    /// Starts the current scene over (as `loadScene(scene)`); does nothing without one.
    public func reloadScene() {
        if let scene { loadScene(scene) }
    }

    /// For hosts: the pending request, cleared. Call between world updates, never during one.
    public func takePendingScene() -> String? {
        defer { pendingScene = nil }
        return pendingScene
    }
}

