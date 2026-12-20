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
import EngineRendering
import EngineScene
import EngineUI
import EngineViewport
import EngineGameplay
import EngineText
import EnginePhysics
import EngineNet

// The runtime game UI layer: `.ui` layouts (UI / HUD Builder) shown over the game with no game
// code. Each `UILayoutPlayer` component gets a `UIBuildView`; game code shows more with
// `show(_:)`, hangs widgets of its own on the layer with `add(_:order:)` (a dialogue box), sets
// values every layout reads and listens for their events:
//
// ```swift
// let ui = world.gameUI!
// ui.set("health", 64)                       // shared by every layout on the layer
// ui.on("pause") { event, entity in ... }    // any layout's button / slider / toggle / field
// let menu = ui.show("UI/pause.ui", order: 10, focus: true)
// ui.hide(menu!)                             // plays the layout's hide transition, then removes it
// world.uiLayout(for: hud)?.set("score", 5)  // the layout of one entity's UILayoutPlayer
// ```
//
// Hosts: `ScenePlayback` (GameRunner and exported games) adds the layer when its `uiRoot` is
// set; the editor shows it over the Game view while playing. A host without a UI still gets a
// layer (with no parent widget), so game code that sets values runs the same everywhere.

/// A listener added with `GameUILayer.onEvent` (remove it with `removeListener`).
public struct GameUIListener: Hashable, Sendable {
    let id: Int
}

/// The game's `.ui` layouts over the scene. See the notes at the top of GameUILayer.swift.
@MainActor
public final class GameUILayer {
    public static let systemName = "gameUI.layouts"

    /// The widget the layouts are shown in: it fills its parent and lets clicks between widgets
    /// through. `World.addGameUI(assets:in:)` adds it to the host's widget.
    public let container: Widget
    /// Where layout files load from.
    public var assets: () -> AssetDatabase?
    /// Loads a layout image by path ("UI/heart.png" or "asset:<id>"); see `UIBuildView.imageLoader`.
    public var images: ((String) -> GPUTexture?)? {
        didSet { for view in views { view.images = images } }
    }
    /// Values every layout on the layer reads (set with `set(_:_:)`; a layout's own `set` wins for that layout).
    public private(set) var values: [String: JSONValue] = [:]

    /// The gameplay HUD filling the MMO HUD keys (UIBuildHUD.swift): made by `update` as soon as
    /// a layout on the layer has a HUD widget (action bar, unit frame…), or set by the game.
    /// `automaticGameplayHUD` false stops the layer making one.
    public var gameplayHUD: GameplayHUD? {
        didSet {
            if gameplayHUD !== oldValue { oldValue?.detach() }
            if let gameplayHUD, gameplayHUD !== oldValue {
                gameplayHUD.attach(self)
                gameplayHUD.input = gameplayHUD.input ?? input
                gameplayHUD.keybinds = gameplayHUD.keybinds ?? keybinds
            }
        }
    }
    public var automaticGameplayHUD = true
    /// The input the keymap reads (hosts with input set it).
    public var input: Input? { didSet { gameplayHUD?.input = input } }

    /// The player's keymap (ACRO_NEEDS 29): the project's `.input` asset (`AssetDatabase.inputMap()`)
    /// or, without one, the MMO default map, with the player's overrides once a host calls
    /// `persistKeybinds(app:)`. Updated every frame from `input` before the gameplay HUD, which
    /// labels and casts the action bars from it; `keybindActions` handles the standard actions
    /// (targeting, windows, toggle UI); game code reads the rest (`keybinds.wasPressed("jump")`).
    public var keybinds: Keybinds {
        if let made = madeKeybinds { return made }
        let made = Keybinds(defaults: assets()?.inputMap() ?? .mmo)
        madeKeybinds = made
        return made
    }
    private var madeKeybinds: Keybinds?
    /// Answers the standard keybind actions (see `GameKeybindActions`); nil turns that off.
    public lazy var keybindActions: GameKeybindActions? = GameKeybindActions(layer: self)
    /// The keybind screen while it is open (`showKeybinds`).
    public private(set) var keybindSettings: KeybindSettings?
    /// The settings screen or page while it is open (`showSettings`).
    public private(set) var settingsScreen: GameSettingsScreen?
    /// Where the player's settings are kept (nil: not saved). Setting it loads them and applies
    /// them at once (`applySettings`), so subtitles, high contrast, the colorblind filter and the
    /// volumes are right from the first frame.
    public var settingsStore: SettingsStore<GameSettings>? {
        didSet {
            guard let settingsStore else { return }
            var loaded = settingsStore.load()
            loaded.clickToMove = keybinds.map.clickToMove
            applySettings(loaded)
        }
    }
    /// The player's settings as last applied.
    public private(set) var settings = GameSettings()
    /// The audio the volumes apply to (hosts with sound set it).
    public var audio: AudioSystem? {
        didSet { if let audio { Self.applyAudio(settings, to: audio) } }
    }
    /// Applies the graphics settings the host owns: quality, render scale, vsync (`GameSettings.apply(to:)`
    /// for an `Engine`). Called when set and after every change.
    public var applyGraphics: ((GameSettings) -> Void)? {
        didSet { applyGraphics?(settings) }
    }
    /// Whether subtitles show at all (on top of the player's Subtitles setting).
    public var showsSubtitles = true
    /// Subtitles (timelines, subtitle conversations) and sound captions at the bottom of the screen.
    public let subtitles = GameSubtitles()

    // MARK: Menus (Roadmap 5C)

    /// How the main and pause menus behave (the host keeps it across scenes).
    public var menus = GameMenuSettings()
    /// Runs the main menu, pause menu and save screens (made on first use).
    public var menuController: GameMenus {
        if let made = madeMenus { return made }
        let made = GameMenus(layer: self)
        madeMenus = made
        return made
    }
    private var madeMenus: GameMenus?
    private var menuScanCount = 0
    /// The save slots the menus list (nil: no saving; the menus hide Save and Load).
    public var saveGames: SaveGames?
    /// The game state a save holds besides its `Saveable` entities (default: an empty object).
    public var saveState: (() -> JSONValue)?
    /// Switches scenes (the host's `GameContext.loadScene`); nil: the menus can't.
    public var loadScene: ((String) -> Void)?
    /// Loads a save: its scene, then its entities (the host's); nil: the menus can't load.
    public var loadSave: ((SaveGame) -> Void)?
    /// Quits the game (nil: the menus hide Quit, as in a browser).
    public var quit: (() -> Void)?
    /// The scene playing, as saves record it (the host sets it).
    public var sceneName = ""
    /// Seconds played, counted while game time runs; saves record it and loads restore it.
    public var playtime: Double = 0
    /// The save the scene was loaded from, for game code to read its state (`state(_:)`).
    public var loadedSave: SaveGame?
    /// Where the menus draw (above HUDs, below the settings at 900 and keybinds at 1000).
    public var menuOrder = 800
    /// The achievement-unlocked toasts for `world.achievements` (Roadmap 7C, AchievementToasts.swift).
    public private(set) lazy var achievementToasts = AchievementToasts(layer: self)

    /// Shows the main menu (the `mainMenu` preset, or `menus.mainMenuLayout`) with focus.
    @discardableResult
    public func showMainMenu() -> UIBuildView? { menuController.showMainMenu(order: menuOrder) }

    public func hideMainMenu() { menuController.hideMainMenu() }

    /// Shows the pause menu (the `pauseMenu` preset, or `menus.pauseMenuLayout`) with focus;
    /// game time stops while it is open when `menus.pausesGame`.
    @discardableResult
    public func showPauseMenu() -> UIBuildView? { menuController.showPauseMenu(order: menuOrder) }

    /// Closes the pause menu and lets time run again.
    public func resume() { menuController.resume() }

    /// Shows the save (`saving`) or load screen.
    @discardableResult
    public func showSaveSlots(saving: Bool) -> UIBuildView? { menuController.showSaveSlots(saving: saving, order: menuOrder + 20) }

    /// Shows a menu layout: the project file `layout` when it names one, else `preset` in the project's UI style.
    func showMenuLayout(_ layout: String, preset: UIBuild, order: Int) -> UIBuildView {
        if !layout.isEmpty, let view = show(layout, order: order, focus: true) { return view }
        return show(preset.styled(style), order: order, focus: true)
    }

    /// The project's UI style (`ProjectRuntimeSettings.ui`): the built-in menus and settings screens use it.
    public var style: UIBuildStyle?

    /// The first value of `key` on the layer or any layout (sample values included), as text.
    func firstValue(_ key: String) -> String? {
        if let value = values[key], case .string(let text) = value, !text.isEmpty { return text }
        for view in views {
            if case .string(let text)? = view.value(key), !text.isEmpty { return text }
        }
        return nil
    }

    // MARK: Settings

    /// Applies the player's settings to everything the layer reaches: the UI scale and
    /// high-contrast theme of every layout, click-to-move, the volumes (`audio`), subtitles and
    /// captions, the colorblind filter and brightness (`PlayerDisplaySettings.current`), subtitle
    /// conversation timing, and the host's graphics (`applyGraphics`).
    public func applySettings(_ newSettings: GameSettings) {
        settings = newSettings
        set(["uiScale": .double(Double(newSettings.uiScale)), "uiHighContrast": .bool(newSettings.highContrast)])
        gameplayHUD?.uiScale = newSettings.uiScale
        if keybinds.map.clickToMove != newSettings.clickToMove {
            var map = keybinds.map
            map.clickToMove = newSettings.clickToMove
            keybinds.map = map
        }
        if let audio { Self.applyAudio(newSettings, to: audio) }
        subtitles.showsSubtitles = newSettings.subtitles
        subtitles.showsCaptions = newSettings.captions
        subtitles.view.subtitleStyle = newSettings.subtitleStyle
        world?.dialogues?.subtitleReadingScale = Double(newSettings.subtitleDuration)
        PlayerDisplaySettings.current = newSettings.display
        applyGraphics?(newSettings)
    }

    /// Sets the bus volumes: master, and "music", "effects" / "sfx" and "voice" when the audio system has them.
    public static func applyAudio(_ settings: GameSettings, to audio: AudioSystem) {
        audio.master.volume = settings.masterVolume
        audio.bus(named: "music")?.volume = settings.musicVolume
        (audio.bus(named: "effects") ?? audio.bus(named: "sfx"))?.volume = settings.effectsVolume
        audio.bus(named: "voice")?.volume = settings.voiceVolume
    }

    /// Loads the player's keybind overrides from this device's user data folder (`KeybindStore`)
    /// and saves their changes there from now on.
    public func persistKeybinds(app: String, profile: String = "") {
        keybinds.persist(to: KeybindStore(app: app, profile: profile))
    }

    /// Shows the keybind screen (the `keybinds` preset, or `layout` when given) on top of
    /// everything, with focus. Esc, Done or the gamepad's B (when not rebinding) closes it.
    @discardableResult
    public func showKeybinds(layout: String? = nil, order: Int = 1000) -> KeybindSettings {
        if let open = keybindSettings { return open }
        let view: UIBuildView = layout.flatMap { show($0, order: order, focus: true) } ?? show(UIBuild.keybinds, order: order, focus: true)
        let screen = KeybindSettings(keybinds: keybinds, view: view)
        screen.input = input
        screen.onClose = { [weak self, weak view] in
            guard let self else { return }
            keybindSettings = nil
            if let view { hide(view) }
            settingsScreen?.view.focusStartWidget()
        }
        keybindSettings = screen
        return screen
    }

    /// Shows the settings screen (the `settings` preset, or `layout`) with focus; its Key
    /// Bindings button opens the keybind screen above it, and its Graphics…, Audio… and
    /// Accessibility… buttons open those pages (`page`: "graphicsSettings", "audioSettings",
    /// "accessibility") in its place; a page's Back returns to it. The presets use the
    /// project's UI style.
    @discardableResult
    public func showSettings(layout: String? = nil, order: Int = 900, audio: AudioSystem? = nil, page: String = "settings") -> GameSettingsScreen {
        if let open = settingsScreen {
            guard open.page != page else { return open }
            // Another page: it replaces the open one (Back comes back to the main screen).
            let returnToMain = open.page == "settings"
            open.onClose = nil
            open.close()
            settingsScreen = nil
            hide(open.view, animated: false)
            let screen = showSettings(layout: layout, order: order, audio: audio, page: page)
            if returnToMain && page != "settings" {
                let close = screen.onClose
                screen.onClose = { [weak self] in
                    close?()
                    self?.showSettings(order: order, audio: audio)
                }
            }
            return screen
        }
        let preset = UIBuild.preset(page) ?? UIBuild.settings
        let view: UIBuildView = layout.flatMap { show($0, order: order, focus: true) } ?? show(preset.styled(style), order: order, focus: true)
        let screen = GameSettingsScreen(view: view, layer: self, store: settingsStore, audio: audio, page: page)
        screen.onClose = { [weak self, weak view] in
            guard let self else { return }
            settingsScreen = nil
            if let view { hide(view) }
            madeMenus?.refocus()
        }
        settingsScreen = screen
        // The menus it was opened from don't show through it.
        madeMenus?.cover(true)
        return screen
    }

    weak var world: World?
    private var players: [Entity: Player] = [:]
    /// Layouts and widgets game code put on the layer, with their order.
    private var extras: [(widget: Widget, order: Int, source: String, id: Int)] = []
    private var nextExtraID = 0
    private var listeners: [Int: (UIBuildEvent, Entity?) -> Void] = [:]
    private var handlers: [String: [(UIBuildEvent, Entity?) -> Void]] = [:]
    private var nextListener = 0
    private var orderDirty = false

    private struct Player {
        var view: UIBuildView
        var source: String
        var asset: AssetID?
        var order: Int
        var visible: Bool
        var focus: Bool
    }

    private static var byWorld: [ObjectIdentifier: Weak] = [:]
    private struct Weak { weak var layer: GameUILayer? }

    /// A layer of its own (not tied to a world): call `update` yourself, or use `World.addGameUI`.
    public init(world: World? = nil, assets: @escaping () -> AssetDatabase? = { nil }) {
        self.world = world
        self.assets = assets
        container = Widget(name: "gameUILayer")
        container.isHitTestable = false
        container.style.position = .absolute(.fill())
    }

    static func layer(for world: World) -> GameUILayer? {
        guard let layer = byWorld[ObjectIdentifier(world)]?.layer, layer.world === world else { return nil }
        return layer
    }

    static func set(_ layer: GameUILayer?, for world: World) {
        byWorld = byWorld.filter { $0.value.layer != nil }
        byWorld[ObjectIdentifier(world)] = layer.map { Weak(layer: $0) }
    }

    // MARK: Views

    /// Every layout on the layer: the components' and those shown by code, in drawing order.
    public var views: [UIBuildView] { container.children.compactMap { $0 as? UIBuildView } }

    /// The layout of `entity`'s `UILayoutPlayer` (loaded now if needed); nil when it has none
    /// or its file can't be read.
    public func view(for entity: Entity) -> UIBuildView? {
        sync(entity)
        return players[entity]?.view
    }

    /// The first layout on the layer showing `layout` (a path under `Assets/`, as the component
    /// or `show` named it, or "asset:<id>").
    public func view(named layout: String) -> UIBuildView? {
        let wanted = assets()?.assetID(forTableValue: layout)
        for (_, player) in players.sorted(by: { $0.key.index < $1.key.index }) {
            if player.source == layout || (wanted != nil && player.asset == wanted) { return player.view }
        }
        for extra in extras where extra.source == layout || (wanted != nil && assets()?.assetID(forTableValue: extra.source) == wanted) {
            if let view = extra.widget as? UIBuildView { return view }
        }
        return nil
    }

    /// Shows the `.ui` file `layout` (path under `Assets/` or "asset:<id>") on the layer, above
    /// layouts of lower `order`, playing its show transition. `focus` gives it keyboard /
    /// gamepad focus (a menu). Nil if there is no such layout.
    @discardableResult
    public func show(_ layout: String, order: Int = 0, focus: Bool = false) -> UIBuildView? {
        guard let assets = assets(), let id = assets.assetID(forTableValue: layout), let loaded = assets.uiBuildForGame(id) else { return nil }
        let view = makeView(loaded.build, entity: nil)
        view.follow(assets, asset: id)
        add(view, order: order, source: layout)
        view.show(animated: true)
        if focus { focusSoon(view) }
        return view
    }

    /// Shows a layout made in code.
    @discardableResult
    public func show(_ build: UIBuild, order: Int = 0, focus: Bool = false) -> UIBuildView {
        let view = makeView(build, entity: nil)
        add(view, order: order, source: "")
        view.show(animated: true)
        if focus { focusSoon(view) }
        return view
    }

    /// The `.ui` files game code showed with `show(_:order:focus:)` that are still on the layer,
    /// in the order they were shown, with their order.
    public var shownLayouts: [(layout: String, order: Int)] {
        extras.filter { !$0.source.isEmpty && $0.widget is UIBuildView }.map { ($0.source, $0.order) }
    }

    /// A layout on the layer that isn't a `UILayoutPlayer`'s: shown by code (a `.ui` file, a
    /// layout built in code such as the menus, settings, toasts and HUD windows) or added as a
    /// `UIBuildView` (a visual script's `ui.show`). `id` stays the same while it is on the layer.
    public struct ShownView {
        public let id: Int
        public let view: UIBuildView
        public let order: Int
        /// The layout file as `show` named it ("" when built in code or added).
        public let source: String
    }

    /// Every `ShownView`, in the order they were added (a host mirroring this layer elsewhere
    /// shows the same ones: the editor's out-of-process play).
    public var shownViews: [ShownView] {
        extras.compactMap { extra in (extra.widget as? UIBuildView).map { ShownView(id: extra.id, view: $0, order: extra.order, source: extra.source) } }
    }

    /// The `ShownView` with `id`, if it is still on the layer.
    public func shownView(id: Int) -> UIBuildView? {
        extras.first { $0.id == id }?.widget as? UIBuildView
    }

    /// A mirror of a layer in another process (the editor's out-of-process play): events of the
    /// `UILayoutPlayer` layouts still write their bound keys here, then go to `mirrorEvents`
    /// (to be delivered over there) instead of handlers and menus.
    public var isMirror = false
    public var mirrorEvents: ((UIBuildEvent, Entity?) -> Void)?

    /// Hangs any widget on the layer (a `DialogueBox`, a game's own panel), above widgets of
    /// lower `order`. It is laid out like a child of a full-screen widget (use `style.position`).
    public func add(_ widget: Widget, order: Int = 0) {
        add(widget, order: order, source: "")
    }

    private func add(_ widget: Widget, order: Int, source: String) {
        remove(widget)
        nextExtraID += 1
        extras.append((widget, order, source, nextExtraID))
        container.addChild(widget)
        orderDirty = true
        sortIfNeeded()
    }

    /// Takes a layout or widget off the layer at once.
    public func remove(_ widget: Widget) {
        guard let index = extras.firstIndex(where: { $0.widget === widget }) else { return }
        extras.remove(at: index)
        widget.removeFromParent()
    }

    /// Hides a layout shown with `show` (its hide transition plays first) and takes it off the
    /// layer; a component's layout is hidden instead (set `UILayoutPlayer.visible` to show it again).
    public func hide(_ view: UIBuildView, animated: Bool = true) {
        if players.values.contains(where: { $0.view === view }) {
            view.hide(animated: animated)
            return
        }
        guard extras.contains(where: { $0.widget === view }) else { return }
        view.hide(animated: animated) { [weak self, weak view] in
            guard let self, let view else { return }
            remove(view)
        }
    }

    /// Takes every layout and widget off the layer.
    public func removeAll() {
        madeMenus?.resume()
        for player in players.values { player.view.removeFromParent() }
        players = [:]
        for extra in extras { extra.widget.removeFromParent() }
        extras = []
    }

    // MARK: Values

    /// Sets a value every layout reads (bars, `{key}` text, `bind`, `visibleWhen`).
    public func set(_ key: String, _ value: JSONValue) {
        guard values[key] != value else { return }
        values[key] = value
        for view in views { view.set(key, value) }
    }

    /// Sets several values at once (each layout updates once).
    public func set(_ newValues: [String: JSONValue]) {
        var changed: [String: JSONValue] = [:]
        for (key, value) in newValues where values[key] != value {
            values[key] = value
            changed[key] = value
        }
        guard !changed.isEmpty else { return }
        for view in views { view.set(changed) }
    }

    public func set(_ key: String, _ value: Double) { set(key, .double(value)) }
    public func set(_ key: String, _ value: Float) { set(key, .double(Double(value))) }
    public func set(_ key: String, _ value: Int) { set(key, .int(Int64(value))) }
    public func set(_ key: String, _ value: String) { set(key, .string(value)) }
    public func set(_ key: String, _ value: Bool) { set(key, .bool(value)) }

    /// The value set with `set` (not a layout's own or sample values).
    public func value(_ key: String) -> JSONValue? { values[key] }

    // MARK: Events

    /// Runs `handler` whenever a widget of any layout on the layer sends `event` (a button press,
    /// a slider / toggle / text field change), with the entity whose layout it is (nil: shown by code).
    public func on(_ event: String, _ handler: @escaping (UIBuildEvent, Entity?) -> Void) {
        handlers[event, default: []].append(handler)
    }

    /// Calls `handler` for every event of every layout on the layer.
    @discardableResult
    public func onEvent(_ handler: @escaping (UIBuildEvent, Entity?) -> Void) -> GameUIListener {
        nextListener += 1
        listeners[nextListener] = handler
        return GameUIListener(id: nextListener)
    }

    public func removeListener(_ listener: GameUIListener) { listeners[listener.id] = nil }

    /// Removes the handlers added with `on` for `event`.
    public func removeHandlers(for event: String) { handlers[event] = nil }

    private func dispatch(_ event: UIBuildEvent, entity: Entity?) {
        // An input bound to a key writes the layer's value, so every layout sees it (a volume slider's
        // menu and the HUD showing it) and `value(_:)` reads it.
        if let key = event.key, let value = event.value {
            values[key] = value
            for view in views where view.value(key) != value { view.set(key, value) }
        }
        if isMirror {
            mirrorEvents?(event, entity)
            return
        }
        for handler in handlers[event.name] ?? [] { handler(event, entity) }
        // A menu shown by a `UILayoutPlayer` (a title scene) works without game code.
        if madeMenus == nil, GameMenus.handles(event.name) { _ = menuController }
        for listener in listeners.values { listener(event, entity) }
    }

    // MARK: Per frame

    /// The system's per-frame work: loads layouts for new `UILayoutPlayer`s, follows file and
    /// component changes, shows / hides them and drops those of removed entities.
    public func update() {
        guard let world else { return }
        var seen = Set<Entity>()
        world.query(UILayoutPlayer.self) { entity, _ in seen.insert(entity) }
        for entity in seen.sorted(by: { $0.index < $1.index }) { sync(entity) }
        for (entity, player) in players where !seen.contains(entity) {
            player.view.removeFromParent()
            players[entity] = nil
        }
        sortIfNeeded()
        // Play time runs with game time (not while paused).
        if world.timeScale > 0 { playtime += Double(world.time.delta) }
        // A menu layout appeared (a `UILayoutPlayer`'s, or one shown by code): fill its values.
        let shown = views.count
        if shown != menuScanCount {
            menuScanCount = shown
            if madeMenus != nil || views.contains(where: { $0.build.widgets.contains { GameMenus.handles($0.event) } }) {
                menuController.refresh()
            }
        }
        if let input {
            // An open menu or settings screen turns on the menu context (exclusive: gameplay keys stop).
            let menuOpen = keybindSettings != nil || settingsScreen != nil || (madeMenus?.isOpen ?? false)
            if menuOpen != keybinds.activeContexts.contains(KeybindContext.ui) {
                if menuOpen { keybinds.push(KeybindContext.ui) } else { keybinds.pop(KeybindContext.ui) }
            }
            keybinds.update(input, dt: Double(world.time.delta))
            madeMenus?.update()
            settingsScreen?.update()
            keybindSettings?.update()
            keybindActions?.update()
        }
        updateGameplayHUD()
        updateSubtitles()
        achievementToasts.update(achievements: world.achievements, dt: Double(world.time.unscaledDelta))
    }

    /// Shows subtitles (timelines, subtitle conversations, in the player's language) and sound
    /// captions at the bottom of the screen.
    func updateSubtitles() {
        guard let world else { return }
        let wanted = showsSubtitles && settings.subtitles
        if subtitles.showsSubtitles != wanted { subtitles.showsSubtitles = wanted }
        subtitles.update(world: world, assets: assets(), dt: Double(world.time.delta))
        // On the layer (above HUDs, below menus) only while something shows.
        if subtitles.lines.isEmpty {
            if subtitles.view.parent != nil { remove(subtitles.view) }
        } else if subtitles.view.parent == nil {
            add(subtitles.view, order: 90)
        }
    }

    /// Renders the live top-down view the minimap shows where no zone map is baked (ACRO_NEEDS
    /// 30), when the gameplay HUD wants one. Hosts call it in `renderOffscreen`, before the scene's
    /// own rendering (`renderer.renderOffscreen`).
    public func renderMapView(renderer: SceneRenderer, frame: Frame) {
        gameplayHUD?.map.renderLiveView(renderer: renderer, frame: frame)
    }

    /// Makes the gameplay HUD when a layout needs one, and updates it.
    func updateGameplayHUD() {
        if gameplayHUD == nil, automaticGameplayHUD, let world, views.contains(where: { $0.build.widgets.contains { $0.type.isHUD } }) {
            let hud = GameplayHUD(world: world)
            hud.keybinds = keybinds
            gameplayHUD = hud
        }
        gameplayHUD?.update()
    }

    /// Loads or updates `entity`'s layout to match its component.
    private func sync(_ entity: Entity) {
        guard let world, let component = world.get(UILayoutPlayer.self, for: entity) else { return }
        let assets = assets()
        let id = assets?.assetID(forTableValue: component.layout)
        if var player = players[entity], player.source == component.layout, player.asset == id {
            if player.order != component.order {
                player.order = component.order
                orderDirty = true
            }
            if player.visible != component.visible {
                player.visible = component.visible
                if component.visible {
                    player.view.show(animated: true)
                    if component.focus { focusSoon(player.view) }
                } else {
                    player.view.hide(animated: true)
                }
            }
            player.focus = component.focus
            players[entity] = player
            return
        }
        players[entity]?.view.removeFromParent()
        players[entity] = nil
        guard let assets, let id, let loaded = assets.uiBuildForGame(id) else { return }
        let view = makeView(loaded.build, entity: entity)
        view.follow(assets, asset: id)
        players[entity] = Player(view: view, source: component.layout, asset: id, order: component.order, visible: component.visible,
                                 focus: component.focus)
        container.addChild(view)
        orderDirty = true
        if component.visible {
            view.show(animated: true)
            if component.focus { focusSoon(view) }
        } else {
            view.hide(animated: false)
        }
    }

    private func makeView(_ build: UIBuild, entity: Entity?) -> UIBuildView {
        let view = UIBuildView(build, name: "gameUI." + (entity.map { "\($0.index)" } ?? "shown"))
        view.isHidden = true  // `show` plays the layout's show transition
        view.images = images
        view.set(values)
        view.layerHandler = { [weak self] event in self?.dispatch(event, entity: entity) }
        return view
    }

    /// Puts the container's children in drawing order (by order, then when they were added).
    private func sortIfNeeded() {
        guard orderDirty else { return }
        orderDirty = false
        var ordered: [(widget: Widget, order: Int, rank: Int)] = []
        for (rank, child) in container.children.enumerated() {
            let order = players.values.first(where: { $0.view === child })?.order ?? extras.first(where: { $0.widget === child })?.order ?? 0
            ordered.append((child, order, rank))
        }
        let sorted = ordered.sorted { ($0.order, $0.rank) < ($1.order, $1.rank) }
        guard sorted.map({ ObjectIdentifier($0.widget) }) != container.children.map({ ObjectIdentifier($0) }) else { return }
        // Reordered in place: taking the children off and back would drop keyboard focus (a chat
        // field being typed in, a focused menu).
        var position: [ObjectIdentifier: Int] = [:]
        for (i, entry) in sorted.enumerated() { position[ObjectIdentifier(entry.widget)] = i }
        container.sortChildren { position[ObjectIdentifier($0)] ?? 0 < position[ObjectIdentifier($1)] ?? 0 }
        container.setNeedsLayout()
    }

    /// Focuses the view's start widget once it is in a context (now, or when next laid out).
    private func focusSoon(_ view: UIBuildView) {
        view.wantsFocus = true
        view.focusStartWidget()
    }
}

extension World {
    /// Adds the game UI layer (see `GameUILayer`): a system that shows a `UIBuildView` for every
    /// `UILayoutPlayer`, inside `host` (a widget filling the game's screen: a host's
    /// `UIContext.root`, the editor's Game view) or with no parent when nil. Layouts load from
    /// `assets`. Returns the layer (also `world.gameUI`); calling it again replaces it.
    @MainActor @discardableResult
    public func addGameUI(assets: @escaping () -> AssetDatabase?, in host: Widget?) -> GameUILayer {
        ComponentRegistry.register(UILayoutPlayer.self)
        removeGameUI()
        let layer = GameUILayer(world: self, assets: assets)
        GameUILayer.set(layer, for: self)
        // The minimap and world map read the project's zone maps.
        if maps.loader == nil { useMapZones(from: assets) }
        host?.addChild(layer.container)
        addSystem(GameUILayer.systemName, stage: .update) { _ in layer.update() }
        return layer
    }

    /// Removes the game UI layer and everything on it.
    @MainActor public func removeGameUI() {
        if let old = GameUILayer.layer(for: self) {
            old.removeAll()
            old.container.removeFromParent()
        }
        GameUILayer.set(nil, for: self)
        removeSystem(named: GameUILayer.systemName)
    }

    /// The game UI layer, when one was added.
    @MainActor public var gameUI: GameUILayer? { GameUILayer.layer(for: self) }

    /// The layout of `entity`'s `UILayoutPlayer`.
    @MainActor public func uiLayout(for entity: Entity) -> UIBuildView? { gameUI?.view(for: entity) }
}

extension UIContext {
    /// A context for a game's UI over its scene (the game UI layer, a dialogue box): the game
    /// theme, with the arrow keys and a gamepad's D-pad moving focus between widgets.
    public static func gameUI(theme: UITheme = .game()) -> UIContext {
        let context = UIContext(theme: theme)
        context.directionalNavigation = true
        context.gamepadNavigation = UINavigationInput()
        return context
    }
}
