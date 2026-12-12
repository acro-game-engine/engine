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
import EngineSteam

/// Plays scene files with a game module outside the editor, the way the editor's play mode
/// does: the play systems (physics and 2D physics when the scene has colliders, sprite
/// animation when the scene has animators, skeletal `Animator`s with clips from the assets
/// (`addSceneAnimationSystem`), spatial audio whenever `audio` is set, the built-in
/// animators) and the module's systems, over one world. Spatial audio starts even when the
/// scene has no `AudioEmitter`: a module spawns emitters while it runs. Switches scenes when
/// game code calls `context.loadScene(_:)`: `applyPendingScene()`
/// (called by the host between world updates) clears the world, loads the new scene and
/// restarts the systems. Used by exported games (`GamePlayer`) and `GameRunner`.
///
/// The world stays the same object across scenes (the engine and renderer keep it); entity
/// handles from the old scene go stale.
@MainActor
public final class ScenePlayback {
    public let world: World
    public let module: GameModule
    public let context: GameContext
    /// Gravity and the fixed timestep, applied to the world and each scene's physics.
    public var runtime: ProjectRuntimeSettings
    /// Sound for `AudioEmitter`s; nil: none.
    public var audio: AudioSystem?
    /// Where emitters' clips load from.
    public var assets: () -> AssetDatabase?
    /// Shows `DialoguePlayer` conversations (e.g. a `DialogueBox` in the host's UI); nil: none shown,
    /// game code can still drive them through `world.dialogues`.
    public var dialoguePresenter: (any DialoguePresenter)?
    /// Where `UILayoutPlayer` layouts show (the host's `UIContext.root`); nil: the game UI layer
    /// has no parent widget (game code can still set its values). See `GameUILayer`.
    public var uiRoot: Widget?
    /// Loads layout images (`UIBuildView.imageLoader(renderer:assets:)`).
    public var uiImages: ((String) -> GPUTexture?)?
    /// The game UI layer (`world.gameUI`), while systems run.
    public private(set) var gameUI: GameUILayer?
    /// How the main and pause menus behave (Roadmap 5C), kept across scenes: game code sets
    /// `world.gameUI?.menus`, which is carried to the next scene's layer.
    public var menus = GameMenuSettings()
    /// Quits the game from the menus' Quit (nil: Quit hidden, as in a browser).
    public var quit: (@MainActor () -> Void)?
    /// Applies the player's graphics settings (quality, render scale, vsync) to the host's
    /// engine: `GameSettings.apply(to:)`.
    public var applyGraphics: (@MainActor (GameSettings) -> Void)?
    /// The menus' save slots (`SaveGames(app: module.name)`; nil without a module name).
    public lazy var saveGames: SaveGames? = module.name.isEmpty ? nil : SaveGames(app: module.name)
    /// Seconds played, carried across scenes for saves.
    public private(set) var playtime: Double = 0
    /// A save the menus loaded, applied once its scene has loaded.
    private var pendingSave: SaveGame?
    /// A scene file's bytes for a path given to `loadScene`.
    public let sceneData: @MainActor (String) throws -> Data
    /// Writes a line to the host's log.
    public var log: @MainActor (String) -> Void
    /// How a scene's `WorldStreaming` runs: cells streamed around the source (games), or every
    /// cell's main level loaded at start (servers: `GameServer` sets it).
    public var worldStreamingMode: WorldStreamingMode = .stream
    /// Where the world streams around instead of the scene's `WorldStreamingSource`s (a networked
    /// client's own avatar); applied each time a scene starts.
    public var worldStreamingSource: (@MainActor () -> Vec3?)?

    public private(set) var physics: PhysicsWorld?
    public private(set) var physics2D: PhysicsWorld2D?
    private var spatialAudio: SpatialAudioHandle?
    private var timelines: TimelinePlayerSystem?
    private var pathFollowers: PathFollowerSystem?
    private var systemsAdded = false
    /// The scene's visual scripts (`VisualScript` components), while systems run.
    public private(set) var visualScripts: VisualScriptRuntime?
    /// The game's achievements and stats (Roadmap 7C), kept across scenes as `world.achievements`:
    /// made on the first scene from the project's table (`runtime.achievements.table`, nil when the
    /// project has none) and saved in `saveGames`' `_achievements` slot. A host may set its own first.
    public var achievements: Achievements?
    /// Steam (EngineSteam), when the host started it (`startSteam()`): achievements and stats
    /// sync, cloud saves, rich presence from the scene, and the pause menu while the overlay is open.
    public var steam: Steam?
    private var achievementsLoaded = false

    private static let spriteSystem = "scenePlayback.spriteAnimation"
    private static let behaviorSystem = "scenePlayback.behaviorTrees"
    private static let animationSystem = "scenePlayback.sceneAnimation"
    private static let platformSystem = "scenePlayback.platform"

    public init(module: GameModule, context: GameContext, world: World = World(), runtime: ProjectRuntimeSettings = ProjectRuntimeSettings(),
                audio: AudioSystem? = nil, assets: @escaping () -> AssetDatabase? = { nil },
                log: @escaping @MainActor (String) -> Void = { print($0) },
                sceneData: @escaping @MainActor (String) throws -> Data) {
        self.module = module
        self.context = context
        self.world = world
        self.runtime = runtime
        self.audio = audio
        self.assets = assets
        self.log = log
        self.sceneData = sceneData
    }

    /// The asset database of the project a scene file is in (the nearest folder above it with
    /// `Project.json`), scanned and imported, for hosts that run scene files from a project
    /// rather than a pack (GameRunner), so prefabs' meshes and materials, character and glTF
    /// clips and animation graphs load as in the editor. Nil outside a project.
    public static func projectAssets(containing sceneURL: URL) -> AssetDatabase? {
        var folder = sceneURL.deletingLastPathComponent().standardizedFileURL
        while folder.path != "/" && !folder.path.isEmpty {
            if Project.exists(at: folder) {
                guard let project = try? Project.open(at: folder) else { return nil }
                let database = AssetDatabase(project: project)
                _ = database.refresh()
                return database
            }
            folder = folder.deletingLastPathComponent()
        }
        return nil
    }

    /// Replaces the world's entities with the scene at `path` and (re)starts the systems.
    /// Throws, leaving the current scene playing, when the scene can't be read or decoded.
    public func load(_ path: String) throws {
        let data = try sceneData(path)
        // Validate in a scratch world first, so a bad file doesn't leave an empty world.
        _ = try World().load(data)
        removeSystems()
        for root in world.roots { world.despawn(root) }
        _ = try world.load(data)
        world.propagateTransforms()
        context.scene = path
        addSystems()
    }

    /// Loads the scene game code asked for with `context.loadScene(_:)`, if any; logs a failure
    /// and keeps the current scene. Call between world updates. Returns whether it switched.
    @discardableResult
    public func applyPendingScene() -> Bool {
        guard let path = context.takePendingScene() else { return false }
        do {
            try load(path)
            log("Scene: \(path)")
            return true
        } catch {
            log("Scene '\(path)' failed to load: \(error)")
            return false
        }
    }

    /// Steps the scene's `Cloth` (Roadmap 6A).
    public private(set) var clothSystem: ClothSystem?

    private func addSystems() {
        runtime.apply(to: world)
        // Localization: the project's `.strings` files in `Localization.current`, reloaded as they change.
        world.addLocalizationSystem(assets: assets)
        if world.needsPhysics {
            let physics = PhysicsWorld()
            runtime.apply(to: physics)
            world.addPhysics(physics)
            // Physics materials (.physmat files) and their footstep, impact and scrape effects.
            world.addSurfaceEffects(physics, assets: assets)
            self.physics = physics
        }
        if world.count(of: Collider2D.self) > 0 {
            let physics = PhysicsWorld2D()
            runtime.apply(to: physics)
            world.addPhysics2D(physics)
            physics2D = physics
        }
        if world.count(of: SpriteAnimator.self) > 0 { world.addSpriteAnimationSystem(name: Self.spriteSystem) }
        world.addSceneAnimationSystem(assets: assets, name: Self.animationSystem)
        // Not gated on an emitter already in the scene: game code spawns them after this returns.
        if let audio { spatialAudio = world.addSpatialAudio(audio, assets: assets) }
        // Weather (ACRO_NEEDS 25): `.weather` files, the conditions at the camera, loops and thunder.
        world.useWeatherAssets { [assets] in assets() }
        // Water (Roadmap 5A): `.water` files for the renderer and buoyancy.
        world.useWaterAssets { [assets] in assets() }
        // Cloth (Roadmap 6A): `Cloth` components stepped at the fixed step after animation.
        clothSystem = world.addClothSimulation(assets: { [assets] in assets() })
        // Blend shapes (Roadmap 8C): morph targets weighed by animation and faces, applied before skinning.
        world.addBlendShapes(assets: { [assets] in assets() })
        if world.existingStore(WeatherVolume.self) != nil {
            world.addCameraWeatherSystem()
            if let audio { world.addWeatherAudio(audio) }
        }
        world.addBuiltinAnimationSystems()
        // World streaming (ACRO_NEEDS 19): a `.world`'s cells around the local player.
        world.addWorldStreaming(assets: assets, mode: worldStreamingMode)?.source = worldStreamingSource
        world.addBehaviorTrees(name: Self.behaviorSystem, assets: assets, physics: { [weak self] in self?.physics })
        let dialogues = world.addDialogueSystem(assets: assets)
        // Faces (Roadmap 8C): expressions, blinks and lip sync to the dialogue lines their characters say.
        world.addFaces(assets: { [assets] in assets() })
        gameUI = world.addGameUI(assets: assets, in: uiRoot)
        gameUI?.images = uiImages
        gameUI?.input = context.input
        if let gameUI {
            // The menus (Roadmap 5C): the project's UI style, scenes, saves and quitting.
            gameUI.style = runtime.ui
            gameUI.menus = menus
            gameUI.sceneName = context.scene ?? ""
            gameUI.playtime = playtime
            gameUI.saveGames = saveGames
            gameUI.loadScene = { [weak context] in context?.loadScene($0) }
            gameUI.loadSave = { [weak self] in self?.loadSave($0) }
            gameUI.quit = quit
            gameUI.audio = audio
            gameUI.applyGraphics = applyGraphics
        }
        if let gameUI, !module.name.isEmpty {
            // The player's keybinds and settings live in this device's user data folder.
            gameUI.persistKeybinds(app: module.name)
            gameUI.settingsStore = SettingsStore<GameSettings>(app: module.name, file: "game-settings.json")
        }
        if let dialoguePresenter {
            dialogues.presenter = dialoguePresenter
        } else if uiRoot != nil, let gameUI {
            // No host presenter: conversations show on the game UI layer, in the default box or the
            // `.ui` layout they name (GameRunner and exported games).
            let view = DialogueView(assets: assets)
            view.images = uiImages
            gameUI.add(view, order: 100)
            dialogues.presenter = view
        }
        timelines = world.addTimelinePlayers(assets: assets)
        pathFollowers = world.addPathFollowers(assets: assets)
        // Interaction, combat (hitboxes, damage, hit effects) and game feel (Gameplay/).
        world.addGameplay(input: context.input, assets: assets, physics: { [weak self] in self?.physics })
        // Camera rigs move the camera after gameplay (orbit, zoom and recenter from the game's input).
        world.addCameraRigs(input: context.input)
        for warning in module.addSystems(to: world, context: context) { log(warning) }
        visualScripts = world.addVisualScripts(context: context, assets: assets, physics: { [weak self] in self?.physics },
                                               physics2D: { [weak self] in self?.physics2D })
        addPlatformServices()
        systemsAdded = true
        applyPendingSave()
    }

    // MARK: Achievements and Steam (Roadmap 7C)

    /// Starts Steam when the project turns it on (`runtime.steam.enabled`); a game without the
    /// Steamworks library, or not started from Steam, logs why and runs without it. Call before
    /// the first `load` (GamePlayer and GameRunner do; servers don't). Returns whether it started.
    @discardableResult
    public func startSteam(environment: [String: String] = ProcessInfo.processInfo.environment) -> Bool {
        guard steam == nil, let settings = runtime.steam, settings.isEnabled else { return steam != nil }
        switch Steam.start(settings: settings, environment: environment) {
        case .success(let started):
            steam = started
            // Steam's game language is the player's preference unless ACRO_LANGUAGE says otherwise.
            started.preferSteamLanguage(environment: environment)
            log("Steam: running (app \(started.backend.appID)\(started.isSteamDeck ? ", Steam Deck" : ""))")
            return true
        case .failure(let error):
            log("Steam: \(error); running without it")
            return false
        }
    }

    /// Ends Steam's session: stats are committed and rich presence cleared. Quit calls it.
    public func shutdownPlatformServices() {
        achievements?.flush()
        steam?.shutdown()
    }

    /// The project's achievements (once), Steam's cloud and achievements, and this scene's
    /// toasts, rich presence and per-frame updates.
    private func addPlatformServices() {
        if !achievementsLoaded {
            achievementsLoaded = true
            if let steam {
                // Cloud saves first, so the achievement record below is the synced one.
                let report = saveGames.map { steam.connect($0) } ?? SaveCloudSyncReport()
                if !(report.downloaded.isEmpty && report.uploaded.isEmpty) {
                    log("Steam Cloud: \(report.downloaded.count) down, \(report.uploaded.count) up")
                }
                for problem in report.problems { log("Steam Cloud: \(problem)") }
                if steam.startInput(manifestPath: nil) { log("Steam Input: on") }
            }
            if achievements == nil, let definitions = try? assets()?.achievementDefinitions(path: runtime.achievements?.tablePath ?? AchievementTable.defaultPath) {
                let made = Achievements(definitions: definitions)
                if let saveGames { made.store = SaveGameAchievementStore(saves: saveGames) }
                do { try made.load() } catch { log("Achievements: couldn't load the saved record: \(error)") }
                achievements = made
            }
            if let steam, let achievements { steam.connect(achievements) }
            if let steam {
                let wrapped = quit
                quit = { [weak self] in
                    self?.shutdownPlatformServices()
                    wrapped?()
                }
                steam.onShutdown = { [weak self] in self?.quit?() }
            }
        }
        world.achievements = achievements
        if let gameUI {
            gameUI.quit = quit
            gameUI.achievementToasts.settings = runtime.achievements ?? AchievementSettings()
            gameUI.achievementToasts.watch(achievements)
        }
        if let steam {
            steam.setScenePresence(context.scene ?? "")
            steam.onOverlay = { [weak self] open in
                guard open, self?.steam?.settings.pauseOnOverlay ?? true, let ui = self?.gameUI else { return }
                ui.showPauseMenu()  // does nothing when it is open already
            }
        }
        guard achievements != nil || steam != nil else { return }
        world.addSystem(Self.platformSystem, stage: .update) { [weak self] world in
            let dt = Double(world.time.unscaledDelta)
            self?.achievements?.update(dt: dt)
            self?.steam?.update(dt: dt)
        }
    }

    /// Loads a save from the menus: its scene (between world updates, as `loadScene`), then its
    /// entities. A save of the scene playing applies at once.
    public func loadSave(_ game: SaveGame) {
        pendingSave = game
        playtime = game.info.playtime
        gameUI?.playtime = game.info.playtime
        if game.info.sceneName.isEmpty || game.info.sceneName == context.scene {
            applyPendingSave()
        } else {
            context.loadScene(game.info.sceneName)
        }
    }

    private func applyPendingSave() {
        guard let game = pendingSave else { return }
        pendingSave = nil
        do {
            try game.apply(to: world)
            gameUI?.loadedSave = game
            gameUI?.playtime = game.info.playtime
            log("Loaded save '\(game.info.slot)'")
        } catch {
            log("Save '\(game.info.slot)' failed to load: \(error)")
        }
    }

    private func removeSystems() {
        guard systemsAdded else { return }
        if physics != nil {
            world.removePhysics()
            physics = nil
        }
        if physics2D != nil {
            world.removePhysics2D()
            physics2D = nil
        }
        world.removeSystem(named: Self.spriteSystem)
        world.removeSystem(named: Self.behaviorSystem)
        world.removeSystem(named: Self.animationSystem)
        world.removeSystem(named: ClothSystem.systemName)
        clothSystem?.removeAll(from: world)
        clothSystem = nil
        world.removeSystem(named: Self.platformSystem)
        world.removeWorldStreaming()
        spatialAudio?.remove()
        spatialAudio = nil
        world.removeDialogueSystem()
        world.removeLocalizationSystem()
        if let gameUI {
            menus = gameUI.menus
            playtime = gameUI.playtime
        }
        world.removeGameUI()
        gameUI = nil
        timelines?.remove()
        timelines = nil
        pathFollowers?.remove()
        pathFollowers = nil
        world.removeGameplay()
        world.removeCameraRigs()
        world.removeVisualScripts(visualScripts)
        visualScripts = nil
        module.removeSystems(from: world)
        systemsAdded = false
    }
}
