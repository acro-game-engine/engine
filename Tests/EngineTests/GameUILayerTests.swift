import Foundation
import Testing
@testable import Engine
@testable import EngineViewport
@testable import EngineKit
@testable import EngineGameUI
@testable import EngineCore
@testable import EngineScene
@testable import EngineGraphics
@testable import EngineAssets
@testable import EngineUI
@testable import EngineRendering

// UI / HUD Builder: the runtime game UI layer (`UILayoutPlayer`, `world.gameUI`), ScenePlayback
// hosting it, and cooking the images a layout names.

private func makeProject() throws -> Project {
    let url = FileManager.default.temporaryDirectory.appendingPathComponent("GameUILayerTests-\(UUID().uuidString)", isDirectory: true)
    return try Project.create(at: url, name: "GameUILayer")
}

private let hudJSON = """
{
  "size": [800, 600], "values": {"health": 50},
  "widgets": [
    {"id": "hp", "type": "bar", "anchor": "topLeft", "bind": "health", "max": 100, "width": 200},
    {"id": "hpText", "type": "label", "anchor": "topLeft", "offset": [0, 30], "text": "HP {health}"},
    {"id": "go", "type": "button", "anchor": "center", "text": "Go", "event": "start"},
    {"id": "icon", "type": "image", "anchor": "topRight", "image": "UI/heart.png", "width": 32, "height": 32}
  ]
}
"""

private func hud() throws -> UIBuild { try AssetJSON.decoder().decode(UIBuild.self, from: Data(hudJSON.utf8)) }

private func pngData() -> Data {
    Image(width: 4, height: 4, pixels: [UInt8](repeating: 200, count: 4 * 4 * 4)).pngData()
}

@MainActor
@Suite struct GameUILayerTests {
    @Test func componentDefaultsAndDecoding() throws {
        let player = try AssetJSON.decoder().decode(UILayoutPlayer.self, from: Data(#"{"layout": "UI/hud.ui"}"#.utf8))
        #expect(player == UILayoutPlayer(layout: "UI/hud.ui"))
        #expect(player.visible && player.order == 0 && !player.focus)
    }

    @Test func playersShowLayoutsSetValuesAndSendEvents() throws {
        let project = try makeProject()
        defer { try? FileManager.default.removeItem(at: project.root) }
        let database = AssetDatabase(project: project)
        let hudID = try database.createUIBuild(try hud(), at: "UI/hud.ui")
        let menuID = try database.createUIBuild(UIBuild(widgets: [UIBuildWidget(id: "resume", type: .button, text: "Resume")]), at: "UI/menu.ui")

        let world = World()
        let root = Widget(name: "root")
        let layer = world.addGameUI(assets: { database }, in: root)
        #expect(world.gameUI === layer)
        #expect(root.children.first === layer.container)

        let hudEntity = world.spawn(Transform(), UILayoutPlayer(layout: "UI/hud.ui"))
        let menuEntity = world.spawn(Transform(), UILayoutPlayer(layout: AssetReference(menuID).description, order: 5))
        world.update(dt: 1.0 / 60)
        #expect(layer.views.count == 2)
        let hudView = try #require(world.uiLayout(for: hudEntity))
        let menuView = try #require(layer.view(named: "UI/menu.ui"))
        #expect(layer.view(named: AssetReference(hudID).description) === hudView)
        #expect(layer.views.last === menuView, "higher order draws on top")

        // Layer values reach every layout, now and when they load later.
        layer.set("health", 80)
        #expect(hudView.value("health") == .int(80))
        #expect(menuView.value("health") == .int(80))
        #expect(layer.value("health") == .int(80))

        // Events come with the entity whose layout sent them.
        var heard: [(String, Entity?)] = []
        layer.on("start") { event, entity in heard.append((event.name, entity)) }
        var all: [String] = []
        let listener = layer.onEvent { event, _ in all.append(event.name) }
        #expect(hudView.press("go"))
        #expect(menuView.press("resume"))
        #expect(heard.count == 1 && heard[0].0 == "start" && heard[0].1 == hudEntity)
        #expect(all == ["start", "resume"])
        layer.removeListener(listener)
        hudView.press("go")
        #expect(heard.count == 2 && all.count == 2)

        // An input bound to a key writes the layer's value, which every layout sees.
        hudView.load(try hud().applying(UIBuildEdit(addWidgets: [UIBuildWidget(id: "vol", type: .slider, bind: "volume")])))
        menuView.load(UIBuild(widgets: [UIBuildWidget(id: "resume", type: .button, text: "Resume"),
                                        UIBuildWidget(id: "volText", type: .label, text: "{volume}")]))
        #expect(hudView.change("vol", to: .double(0.5)))
        #expect(layer.value("volume") == .double(0.5))
        #expect((menuView.widget("volText") as? Label)?.text == "0.5")
        #expect(all.count == 2, "the removed listener heard nothing")

        // The component drives visibility and order.
        world.modify(UILayoutPlayer.self, for: hudEntity) { $0.visible = false }
        world.update(dt: 1.0 / 60)
        #expect(hudView.isHidden && !hudView.isShown)
        world.modify(UILayoutPlayer.self, for: hudEntity) { $0.visible = true }
        world.modify(UILayoutPlayer.self, for: hudEntity) { $0.order = 10 }
        world.update(dt: 1.0 / 60)
        #expect(!hudView.isHidden && layer.views.last === hudView)

        // Pointing the component at another file swaps the layout; removing the entity drops it.
        world.modify(UILayoutPlayer.self, for: menuEntity) { $0.layout = "UI/hud.ui" }
        world.update(dt: 1.0 / 60)
        #expect(world.uiLayout(for: menuEntity) !== menuView && world.uiLayout(for: menuEntity)?.widget("go") != nil)
        world.despawn(menuEntity)
        world.update(dt: 1.0 / 60)
        #expect(layer.views.count == 1 && layer.views.first === hudView)

        // Layouts and widgets shown by code.
        let shown = try #require(layer.show("UI/menu.ui", order: -1))
        #expect(layer.views.first === shown)
        #expect(layer.show("UI/none.ui") == nil)
        let box = Widget(name: "GameUILayerTests.box")
        layer.add(box, order: 20)
        #expect(layer.container.children.last === box)
        layer.hide(shown)
        #expect(!layer.views.contains { $0 === shown })
        layer.remove(box)
        #expect(box.parent == nil)

        world.removeGameUI()
        #expect(world.gameUI == nil && root.children.isEmpty && hudView.parent == nil)
        world.update(dt: 1.0 / 60)
    }

    @Test func layoutsPlayTheirTransitionsOnTheLayer() throws {
        let project = try makeProject()
        defer { try? FileManager.default.removeItem(at: project.root) }
        let database = AssetDatabase(project: project)
        var build = try hud()
        build.show = UIBuildTransition(kind: .fade, duration: 0.2)
        build.hide = UIBuildTransition(kind: .slide, duration: 0.2)
        _ = try database.createUIBuild(build, at: "UI/pause.ui")
        let context = UIContext.gameUI()
        let world = World()
        let layer = world.addGameUI(assets: { database }, in: context.root)
        let menu = try #require(layer.show("UI/pause.ui", order: 1))
        #expect(menu.isAnimating && menu.screen.opacity < 0.01, "shows with its transition")
        menu.advance(by: 1)
        #expect(menu.screen.opacity == 1)
        layer.hide(menu)
        #expect(layer.views.contains { $0 === menu }, "stays on the layer while its hide transition plays")
        menu.advance(by: 0.1)
        #expect(layer.views.contains { $0 === menu })
        menu.advance(by: 0.2)
        #expect(!layer.views.contains { $0 === menu } && menu.parent == nil)
        withExtendedLifetime(context) {}
    }

    @Test func scenePlaybackHostsTheLayer() throws {
        let project = try makeProject()
        defer { try? FileManager.default.removeItem(at: project.root) }
        let database = AssetDatabase(project: project)
        let id = try database.createUIBuild(try hud(), at: "UI/hud.ui")
        let scene = World()
        _ = scene.spawn(Transform(), Name("HUD"), UILayoutPlayer(layout: AssetReference(id).description))
        let data = try scene.save()

        let context = UIContext.gameUI()
        #expect(context.directionalNavigation)
        let playback = ScenePlayback(module: GameModule(), context: GameContext(input: Input()), assets: { database }, log: { _ in }) { _ in data }
        playback.uiRoot = context.root
        try playback.load("Main.scene")
        let layer = try #require(playback.gameUI)
        #expect(playback.world.gameUI === layer)
        playback.world.update(dt: 1.0 / 60)
        #expect(layer.views.count == 1)
        #expect(layer.container.parent === context.root)

        // Loading another scene starts a fresh layer.
        try playback.load("Main.scene")
        #expect(playback.gameUI !== layer && layer.container.parent == nil)
        playback.world.update(dt: 1.0 / 60)
        #expect(playback.gameUI?.views.count == 1)
    }

    @Test func cookingShipsALayoutsImages() throws {
        let project = try makeProject()
        defer { try? FileManager.default.removeItem(at: project.root) }
        try FileManager.default.createDirectory(at: project.url(forAssetPath: "UI"), withIntermediateDirectories: true)
        try pngData().write(to: project.url(forAssetPath: "UI/heart.png"))
        try pngData().write(to: project.url(forAssetPath: "UI/unused.png"))
        let database = AssetDatabase(project: project)
        database.scan()
        let heart = try #require(database.id(forPath: "UI/heart.png"))
        let unused = try #require(database.id(forPath: "UI/unused.png"))
        let layout = try database.createUIBuild(try hud(), at: "UI/hud.ui")

        let world = World()
        _ = world.spawn(Transform(), UILayoutPlayer(layout: AssetReference(layout).description))
        try FileManager.default.createDirectory(at: project.url(forAssetPath: "Scenes"), withIntermediateDirectories: true)
        try world.save().write(to: project.url(forAssetPath: "Scenes/Main.scene"))
        database.scan()

        let report = try AssetCooker.plan(database: database, options: CookOptions(scenes: ["Scenes/Main.scene"]))
            .run(to: project.root.appendingPathComponent("out"))
        let pack = try AssetPack(url: URL(fileURLWithPath: report.packPath))
        #expect(pack.contains(layout))
        #expect(pack.contains(heart), "the layout's image ships")
        #expect(!pack.contains(unused))
    }

    // MARK: Roadmap 5C: subtitles, captions, menus and saves

    /// Subtitles from timelines and subtitle conversations, captions from Sound Builder tags,
    /// all following the player's settings.
    @Test func ui5cSubtitlesAndCaptionsFollowThePlayersSettings() throws {
        let project = try makeProject()
        defer { try? FileManager.default.removeItem(at: project.root) }
        let database = AssetDatabase(project: project)
        let door = try database.createSoundBuild(SoundBuild(caption: "[Door creaks]", tags: ["door"]), at: "Audio/door.sfx")
        let boom = try database.createSoundBuild(SoundBuild(tags: ["explosion"]), at: "Audio/boom.sfx")
        let quiet = try database.createSoundBuild(SoundBuild(), at: "Audio/quiet.sfx")
        _ = try database.createDialogue(try DialogueAsset.decode(Data("""
        {"start": "a", "speakers": [{"id": "guard", "name": "Guard", "color": "#E0A040"}],
         "nodes": [{"id": "a", "type": "line", "speaker": "guard", "text": "Halt.", "next": "b"},
                   {"id": "b", "type": "line", "speaker": "guard", "text": "Who goes there, stranger?", "next": "c"},
                   {"id": "c", "type": "end"}]}
        """.utf8)), at: "Talk/bark.dialogue")

        let world = World()
        let director = world.addDialogueSystem(assets: { database })
        let ui = UIContext.gameUI()
        let layer = world.addGameUI(assets: { database }, in: ui.root)
        let box = UI5CPresenter()
        director.presenter = box
        world.spawn(Transform(), AudioListener())
        let bark = world.spawn(DialoguePlayer(dialogue: "Talk/bark.dialogue", autoStart: true, subtitles: true))
        world.propagateTransforms()
        world.update(dt: 0.1)
        // A subtitle conversation doesn't take the dialogue box; its line shows on the layer.
        #expect(director.activeEntity == nil && box.presented == 0)
        #expect(director.subtitles.map(\.text) == ["Halt."] && director.subtitles.first?.speaker == "Guard")
        #expect(layer.subtitles.lines == [SubtitleLine(speaker: "Guard", text: "Halt.", color: "#E0A040")])
        // It moves on by itself after the reading time (longer with the player's duration).
        var settings = GameSettings()
        settings.subtitleDuration = 2
        layer.applySettings(settings)
        #expect(director.subtitleReadingScale == 2)
        for _ in 0..<35 { world.update(dt: 0.1) }
        #expect(director.subtitles.map(\.text) == ["Who goes there, stranger?"])
        world.update(dt: 2.0)
        #expect(!director.subtitles.isEmpty, "4 words at twice the time: still reading")
        for _ in 0..<20 { world.update(dt: 0.1) }
        #expect(director.subtitles.isEmpty && layer.subtitles.lines.isEmpty)
        #expect(world.dialogue(for: bark)?.state == .finished)

        // A timeline's subtitle.
        let timeline = world.spawn(TimelinePlayer(timeline: ""))
        world.modify(TimelinePlayer.self, for: timeline) { $0.subtitle = TimelineSubtitle(text: "Long ago…") }
        world.update(dt: 0.1)
        #expect(layer.subtitles.lines.map(\.text) == ["Long ago…"])
        settings.subtitles = false
        layer.applySettings(settings)
        world.update(dt: 0.1)
        #expect(layer.subtitles.lines.isEmpty, "the player turned subtitles off")
        world.despawn(timeline)

        // Captions: off by default; on, a playing emitter's sound is captioned with its direction.
        let emitter = world.spawn(Transform(position: Vec3(6, 0, 0)), AudioEmitter(clip: "asset:\(door)", loop: false, isPlaying: true))
        world.propagateTransforms()
        world.update(dt: 0.1)
        #expect(layer.subtitles.lines.isEmpty)
        settings.captions = true
        layer.applySettings(settings)
        world.update(dt: 0.1)
        let caption = try #require(layer.subtitles.lines.first)
        #expect(caption.kind == .caption && caption.text == "[Door creaks]" && (caption.direction ?? 0) > 0.9)
        // Stopped: it stays for the minimum time, then goes.
        world.modify(AudioEmitter.self, for: emitter) { $0.isPlaying = false }
        world.update(dt: 0.5)
        #expect(layer.subtitles.lines.count == 1)
        world.update(dt: 1.5)
        #expect(layer.subtitles.lines.isEmpty)
        // No caption: the first tag names the sound; nothing at all: no caption.
        let explosion = world.spawn(Transform(), AudioEmitter(clip: "asset:\(boom)", isPlaying: true))
        world.spawn(Transform(), AudioEmitter(clip: "asset:\(quiet)", isPlaying: true))
        world.propagateTransforms()
        world.update(dt: 0.1)
        #expect(layer.subtitles.lines.map(\.text) == ["[Explosion]"])
        world.despawn(explosion)
        // Only some tags.
        layer.subtitles.captionTags = ["explosion"]
        layer.subtitles.clearCache()
        world.update(dt: 3)
        world.modify(AudioEmitter.self, for: emitter) { $0.isPlaying = true }
        world.update(dt: 0.1)
        #expect(layer.subtitles.lines.isEmpty, "the door isn't an explosion")
        // Game code's own captions; the view's style follows the settings.
        layer.subtitles.caption("[Thunder]", duration: 1, direction: -1)
        settings.subtitleSize = 1.5
        settings.subtitleBackground = 0
        settings.speakerColors = false
        layer.applySettings(settings)
        world.update(dt: 0.1)
        #expect(layer.subtitles.lines.map(\.text) == ["[Thunder]"])
        #expect(layer.subtitles.view.subtitleStyle == SubtitleStyle(size: 1.5, background: 0, speakerColors: false))
        // It draws (boxes, colored speaker names, direction marks) without trouble.
        ui.setViewport(size: Vec2(1280, 720), scale: 1)
        ui.layoutIfNeeded()
        let list = UIDrawList()
        list.beginFrame(framebufferSize: (1280, 720), scale: 1)
        ui.draw(into: list)
        #expect(layer.subtitles.view.parent != nil)
        world.update(dt: 1.5)
        #expect(layer.subtitles.lines.isEmpty)
    }

    /// The main menu, pause menu and save screen through `ScenePlayback`: pausing, saving to a
    /// named slot, overwriting and deleting with a question, loading in the same scene and from
    /// another, New Game, Quit, and the menu settings carried across scenes.
    @Test func ui5cMenusSaveLoadAndSwitchScenes() throws {
        let folder = FileManager.default.temporaryDirectory.appendingPathComponent("GameUILayer5C-\(UUID().uuidString)")
        defer { try? FileManager.default.removeItem(at: folder) }
        let level1 = World()
        level1.spawn(Transform(position: Vec3(1, 0, 0)), Name("Chest"), Saveable())
        let scenes = ["Level1.scene": try level1.save(), "Level2.scene": try World().save()]
        let context = UIContext.gameUI()
        let playback = ScenePlayback(module: GameModule(), context: GameContext(input: Input()), log: { _ in }) { path in
            try #require(scenes[path])
        }
        playback.uiRoot = context.root
        playback.saveGames = SaveGames(app: "GameUILayer5C", directory: folder)
        var quits = 0
        playback.quit = { quits += 1 }
        try playback.load("Level1.scene")
        var layer = try #require(playback.gameUI)
        let world = playback.world
        func chest() -> Entity? {
            var found: Entity?
            world.query(Name.self) { entity, name in if name.value == "Chest" { found = entity } }
            return found
        }
        func send(_ name: String, _ value: JSONValue? = nil) {
            let view = layer.menuController.saveSlots ?? layer.menuController.pauseMenu ?? layer.menuController.mainMenu
            view?.layerHandler?(UIBuildEvent(name: name, widget: "test", value: value))
        }
        world.update(dt: 1.0 / 60)

        // Pause: time stops, the menu context takes the keys.
        let pause = try #require(layer.showPauseMenu())
        #expect(world.timeScale == 0 && layer.menuController.isPaused)
        world.update(dt: 1.0 / 60)
        #expect(layer.keybinds.isActive(KeybindContext.ui))
        #expect(pause.value("menu.canSave") == .bool(true) && pause.value("menu.canQuit") == .bool(true))
        #expect(pause.value("menu.hasSaves") == .bool(false))

        // Save Game -> New Save -> name it.
        send("menu.save")
        let slots = try #require(layer.menuController.saveSlots)
        #expect(slots.value("saves.saving") == .bool(true) && slots.value("saves.title") == .string("Save Game"))
        send("saves.new")
        #expect(slots.value("saves.dialog")?.text("default") == "save1")
        send("saves.dialogAnswer", .object(["action": .string("confirm"), "text": .string("my save!")]))
        let saved = try #require(playback.saveGames?.list().first)
        #expect(saved.slot == "my-save-" && saved.info?.sceneName == "Level1.scene")
        #expect(slots.value("saves.rows").flatMap { if case .array(let rows) = $0 { rows.count } else { nil } } == 1)
        // Saving over it asks first.
        world.modify(Transform.self, for: try #require(chest())) { $0.position.x = 5 }
        send("saves.select", .object(["action": .string("use"), "category": .string("my-save-")]))
        send("saves.save")
        #expect(slots.value("saves.dialog")?.text("id") == "overwrite")
        send("saves.dialogAnswer", .object(["action": .string("cancel")]))
        #expect(slots.value("saves.dialog") == .null)
        send("saves.back")
        #expect(layer.menuController.saveSlots == nil)

        // Load Game: back to the saved chest, the menu closes and time runs.
        send("menu.load")
        #expect(layer.menuController.saveSlots?.value("saves.selected") == .string("my-save-"))
        send("saves.load")
        #expect(world.get(Transform.self, for: try #require(chest()))?.position.x == 1)
        #expect(layer.menuController.pauseMenu == nil && world.timeScale == 1)
        #expect(layer.loadedSave?.info.slot == "my-save-")

        // From another scene: the save's scene loads, then its entities.
        layer.menus.newGameScene = "Level2.scene"
        layer.showMainMenu()
        send("menu.newGame")
        #expect(playback.applyPendingScene())
        layer = try #require(playback.gameUI)
        #expect(chest() == nil && layer.menus.newGameScene == "Level2.scene", "menu settings carry across scenes")
        let main = try #require(layer.showMainMenu())
        world.update(dt: 1.0 / 60)
        #expect(main.value("menu.canContinue") == .bool(true))
        send("menu.continue")
        #expect(playback.applyPendingScene())
        layer = try #require(playback.gameUI)
        #expect(chest() != nil && layer.loadedSave?.info.slot == "my-save-" && playback.context.scene == "Level1.scene")

        // Delete asks first.
        layer.showPauseMenu()
        send("menu.load")
        send("saves.delete")
        #expect(layer.menuController.saveSlots?.value("saves.dialog")?.text("id") == "delete")
        send("saves.dialogAnswer", .object(["action": .string("confirm")]))
        #expect(playback.saveGames?.list().isEmpty == true)
        // Esc closes the save screen, then resumes.
        layer.menuController.closeSaveSlots()
        send("menu.quit")
        #expect(quits == 1)
        send("menu.resume")
        #expect(!layer.menuController.isOpen && world.timeScale == 1)
    }

    /// A main menu a `UILayoutPlayer` shows (a title scene) works without game code: its values
    /// are filled and its buttons answered.
    @Test func ui5cAMainMenuFromALayoutPlayerWorksAlone() throws {
        let project = try makeProject()
        defer { try? FileManager.default.removeItem(at: project.root) }
        let database = AssetDatabase(project: project)
        var menu = UIBuild.mainMenu
        menu.values["menu.newGameScene"] = .string("Level1.scene")
        let id = try database.createUIBuild(menu, at: "UI/title.ui")
        let title = World()
        title.spawn(Transform(), UILayoutPlayer(layout: AssetReference(id).description))
        let scenes = ["Title.scene": try title.save(), "Level1.scene": try World().save()]
        let context = UIContext.gameUI()
        let playback = ScenePlayback(module: GameModule(), context: GameContext(input: Input()), assets: { database }, log: { _ in }) { path in
            try #require(scenes[path])
        }
        playback.uiRoot = context.root
        try playback.load("Title.scene")
        playback.world.update(dt: 1.0 / 60)
        let layer = try #require(playback.gameUI)
        let view = try #require(layer.views.first)
        #expect(view.value("menu.canQuit") == .bool(false), "no quit in this host")
        #expect(view.value("menu.canContinue") == .bool(false))
        view.layerHandler?(UIBuildEvent(name: "menu.newGame", widget: "mainMenuNewGame"))
        #expect(playback.context.pendingScene == "Level1.scene")
    }
}

@MainActor private final class UI5CPresenter: DialoguePresenter {
    var presented = 0
    func present(_ runner: DialogueRunner?) { if runner != nil { presented += 1 } }
}
