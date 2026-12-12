#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAssets
import EngineCore
import EngineScene
import EngineUI

// The menu kit at runtime (Roadmap 5C): the main menu, the pause menu and the save / load
// screen, wired to scene loading and `SaveGames`. The layouts are the `mainMenu`, `pauseMenu`
// and `saveSlots` presets (UIBuildMenus.swift) or a project's own `.ui` files made from them;
// their events work from any layout on the layer, so a title scene needs only a
// `UILayoutPlayer` showing its main menu.
//
// ```swift
// let ui = world.gameUI!
// ui.menus.newGameScene = "Scenes/Level1.scene"   // or the layout's value "menu.newGameScene"
// ui.saveState = { try! JSONValue.encoding(progress) }   // what a save holds besides Saveable entities
// ui.showMainMenu()                                // or a UILayoutPlayer with the layout
// ui.showPauseMenu()                               // Esc (the gameMenu action) does it too
// ```
//
// Hosts (`ScenePlayback`: GameRunner, exported games, the editor's play mode) set `loadScene`,
// `loadSave`, `quit` (not in a browser) and `saveGames`, and carry `menus` and the play time
// across scene loads.

/// How the game's menus behave; kept across scene loads by the host.
public struct GameMenuSettings: Equatable, Sendable {
    /// The game's name on the main menu ("" uses the layout's `menu.title`).
    public var title = ""
    /// Shown in the main menu's corner.
    public var version = ""
    /// The scene New Game loads ("": the layout's value `menu.newGameScene`; without one New Game
    /// just closes the main menu, for a menu over the first level).
    public var newGameScene = ""
    /// The scene the pause menu's Main Menu loads ("": the layout's `menu.mainMenuScene`, else
    /// the scene the game started with).
    public var mainMenuScene = ""
    /// The pause menu stops game time (`World.timeScale` 0) while it is open.
    public var pausesGame = true
    /// The `gameMenu` action (Esc, the pad's Menu) opens the pause menu when no HUD window or
    /// target is left to close (else the settings screen, as before).
    public var pauseMenuOnGameMenu = true
    /// Project layouts to use instead of the presets ("" the preset; path under `Assets/` or "asset:<id>").
    public var mainMenuLayout = ""
    public var pauseMenuLayout = ""
    public var saveSlotsLayout = ""

    public init() {}
}

/// Runs the menus on a `GameUILayer` (`layer.menuController`): answers `menu.*` and `saves.*`
/// events from any layout and keeps the menus' values current.
@MainActor
public final class GameMenus {
    private weak var layer: GameUILayer?
    /// The main menu shown with `showMainMenu` (a layout a `UILayoutPlayer` shows isn't here).
    public private(set) var mainMenu: UIBuildView?
    public private(set) var pauseMenu: UIBuildView?
    public private(set) var saveSlots: UIBuildView?
    /// The save screen saves (else loads).
    public private(set) var saving = false
    /// The slot picked on the save screen.
    public private(set) var selectedSlot: String?
    /// The question the save screen's dialog asks ("overwrite", "delete", "name").
    private var pendingQuestion: (kind: String, slot: String)?
    private var savedTimeScale: Double?
    /// The last thing that went wrong or happened ("Saved to quick"), shown on the menus.
    public private(set) var status = ""

    init(layer: GameUILayer) {
        self.layer = layer
        layer.onEvent { [weak self] event, _ in self?.handle(event) }
    }

    // MARK: Showing

    /// Whether any menu (main, pause, saves) is open.
    public var isOpen: Bool { mainMenu != nil || pauseMenu != nil || saveSlots != nil }

    /// Whether the pause menu holds game time.
    public var isPaused: Bool { savedTimeScale != nil }

    @discardableResult
    func showMainMenu(order: Int) -> UIBuildView? {
        guard let layer else { return nil }
        if let open = mainMenu { return open }
        let view = layer.showMenuLayout(layer.menus.mainMenuLayout, preset: UIBuild.mainMenu, order: order)
        mainMenu = view
        refresh()
        return view
    }

    func hideMainMenu() {
        guard let layer, let view = mainMenu else { return }
        mainMenu = nil
        layer.hide(view)
    }

    @discardableResult
    func showPauseMenu(order: Int) -> UIBuildView? {
        guard let layer else { return nil }
        if let open = pauseMenu { return open }
        let view = layer.showMenuLayout(layer.menus.pauseMenuLayout, preset: UIBuild.pauseMenu, order: order)
        pauseMenu = view
        if layer.menus.pausesGame, let world = layer.world, savedTimeScale == nil {
            savedTimeScale = world.timeScale
            world.timeScale = 0
        }
        status = ""
        refresh()
        return view
    }

    /// Closes the pause menu (and the screens opened from it) and lets time run again.
    func resume() {
        guard let layer else { return }
        if let view = saveSlots {
            saveSlots = nil
            layer.hide(view)
        }
        if let view = pauseMenu {
            pauseMenu = nil
            layer.hide(view)
        }
        if let scale = savedTimeScale {
            layer.world?.timeScale = scale
            savedTimeScale = nil
        }
    }

    @discardableResult
    func showSaveSlots(saving: Bool, order: Int) -> UIBuildView? {
        guard let layer else { return nil }
        self.saving = saving
        let view = saveSlots ?? layer.showMenuLayout(layer.menus.saveSlotsLayout, preset: UIBuild.saveSlots, order: order)
        saveSlots = view
        selectedSlot = nil
        pendingQuestion = nil
        status = ""
        cover(true)
        refresh()
        view.focusStartWidget()
        return view
    }

    /// Closes the save screen (back to the menu below it).
    public func closeSaveSlots() {
        guard let layer, let view = saveSlots else { return }
        saveSlots = nil
        pendingQuestion = nil
        layer.hide(view)
        refocus()
    }

    /// Gives focus back to the menu below what just closed (and shows it again).
    func refocus() {
        cover(false)
        (saveSlots ?? pauseMenu ?? mainMenu)?.focusStartWidget()
    }

    /// Hides the main and pause menus while a screen opened from them (save slots, settings) is
    /// over them, so their buttons don't show through its panel.
    func cover(_ covered: Bool) {
        let below = saveSlots != nil || layer?.settingsScreen != nil
        for view in [mainMenu, pauseMenu].compactMap({ $0 }) { view.isHidden = covered || below }
    }

    // MARK: Per frame

    /// Esc / B: closes the save screen, else resumes from the pause menu (the screens above
    /// them close themselves first). Call before the settings and keybind screens update.
    func update() {
        guard let layer, layer.keybindSettings == nil, layer.settingsScreen == nil, layer.keybinds.wasPressed("ui.close") else { return }
        if saveSlots != nil {
            if pendingQuestion != nil { answer(confirmed: false) } else { closeSaveSlots() }
        } else if pauseMenu != nil {
            resume()
        }
    }

    // MARK: Values

    /// The slots, newest first (damaged ones included, marked).
    public var slots: [SaveSlotEntry] { layer?.saveGames?.list() ?? [] }

    /// Writes the menus' values on the layer.
    public func refresh() {
        guard let layer else { return }
        let entries = slots
        let usable = entries.filter { $0.info != nil }
        var values: [String: JSONValue] = [
            "menu.canContinue": .bool(!usable.isEmpty && layer.loadSave != nil),
            "menu.hasSaves": .bool(!entries.isEmpty && layer.loadSave != nil),
            "menu.canSave": .bool(layer.saveGames != nil && mainMenu == nil),
            "menu.canQuit": .bool(layer.quit != nil),
            "menu.hasMainMenu": .bool(layer.loadScene != nil && !mainMenuScene.isEmpty && mainMenuScene != layer.sceneName),
            "menu.status": .string(status),
        ]
        if !layer.menus.title.isEmpty { values["menu.title"] = .string(layer.menus.title) }
        if !layer.menus.version.isEmpty { values["menu.version"] = .string(layer.menus.version) }
        if saveSlots != nil {
            if selectedSlot == nil { selectedSlot = saving ? nil : usable.first?.slot }
            values["saves.title"] = .string(saving ? "Save Game" : "Load Game")
            values["saves.saving"] = .bool(saving)
            values["saves.selected"] = .string(selectedSlot ?? "")
            values["saves.rows"] = .array(entries.map { entry in
                .object(["category": .string(entry.slot), "name": .string(Self.rowText(entry)),
                         "selected": .bool(entry.slot == selectedSlot)])
            })
            let chosen = entries.first { $0.slot == selectedSlot }
            values["saves.detail"] = .string(chosen.map(Self.detail) ?? (saving ? "Pick a slot to overwrite, or New Save." :
                                                                             entries.isEmpty ? "No saved games yet." : "Pick a save."))
            values["saves.status"] = .string(status)
            values["saves.dialog"] = dialogValue
        }
        layer.set(values)
    }

    static func date(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd HH:mm"
        return formatter.string(from: date)
    }

    static func rowText(_ entry: SaveSlotEntry) -> String {
        guard let info = entry.info else { return "\(entry.slot) — damaged" }
        let scene = sceneTitle(info.sceneName)
        return "\(entry.slot) — \(scene.isEmpty ? "" : scene + " · ")\(date(info.savedAt)) · \(UIBuildMenus.playtime(info.playtime))"
    }

    static func detail(_ entry: SaveSlotEntry) -> String {
        guard let info = entry.info else { return "This save can't be read: \(entry.error?.description ?? "damaged")" }
        let scene = sceneTitle(info.sceneName)
        return "Saved \(date(info.savedAt))\(scene.isEmpty ? "" : " in " + scene) · played \(UIBuildMenus.playtime(info.playtime))"
    }

    /// "Scenes/Level2.scene" -> "Level2".
    static func sceneTitle(_ path: String) -> String {
        (path.split(separator: "/").last.map(String.init) ?? path).replacingOccurrences(of: ".scene", with: "")
    }

    private var dialogValue: JSONValue {
        guard let question = pendingQuestion else { return .null }
        switch question.kind {
        case "overwrite":
            return .object(["id": .string("overwrite"), "title": .string("Overwrite Save"),
                            "text": .string("Replace the save in \(question.slot)?"), "confirm": .string("Overwrite")])
        case "delete":
            return .object(["id": .string("delete"), "title": .string("Delete Save"),
                            "text": .string("Delete \(question.slot)? This can't be undone."), "confirm": .string("Delete")])
        default:
            return .object(["id": .string("name"), "title": .string("New Save"), "text": .string("Name the save:"), "input": .bool(true),
                            "placeholder": .string("slot name"), "default": .string(nextSlotName()), "confirm": .string("Save")])
        }
    }

    /// "save1", "save2"… the first free one.
    func nextSlotName() -> String {
        let used = Set(slots.map(\.slot))
        var n = 1
        while used.contains("save\(n)") { n += 1 }
        return "save\(n)"
    }

    // MARK: Scenes

    /// The scene the pause menu's Main Menu goes to.
    public var mainMenuScene: String {
        guard let layer else { return "" }
        if !layer.menus.mainMenuScene.isEmpty { return layer.menus.mainMenuScene }
        return layer.firstValue("menu.mainMenuScene") ?? ""
    }

    public var newGameScene: String {
        guard let layer else { return "" }
        if !layer.menus.newGameScene.isEmpty { return layer.menus.newGameScene }
        return layer.firstValue("menu.newGameScene") ?? ""
    }

    // MARK: Events

    /// Whether `event` is one the menus answer (`menu.*`, `saves.*`).
    public static func handles(_ event: String) -> Bool { event.hasPrefix("menu.") || event.hasPrefix("saves.") }

    private func handle(_ event: UIBuildEvent) {
        guard let layer else { return }
        switch event.name {
        case "menu.continue":
            guard let newest = slots.first(where: { $0.info != nil }) else { return }
            load(newest.slot)
        case "menu.newGame":
            let scene = newGameScene
            hideMainMenu()
            resume()
            if !scene.isEmpty, let loadScene = layer.loadScene {
                layer.playtime = 0
                loadScene(scene)
            }
        case "menu.load": showSaveSlots(saving: false, order: layer.menuOrder + 20)
        case "menu.save": showSaveSlots(saving: true, order: layer.menuOrder + 20)
        case "menu.settings": layer.showSettings()
        case "menu.resume": resume()
        case "menu.mainMenu":
            let scene = mainMenuScene
            guard !scene.isEmpty, let loadScene = layer.loadScene else { return }
            resume()
            loadScene(scene)
        case "menu.quit":
            layer.quit?()
        case "saves.select":
            guard let slot = event.value?.text("category"), !slot.isEmpty else { return }
            if slot == selectedSlot {
                // A second click (or Enter) on the picked slot saves or loads it.
                if saving { save(to: slot) } else { load(slot) }
            } else {
                selectedSlot = slot
                status = ""
                refresh()
            }
        case "saves.new":
            pendingQuestion = ("name", "")
            refresh()
        case "saves.save":
            if let slot = selectedSlot { save(to: slot) } else { pendingQuestion = ("name", ""); refresh() }
        case "saves.load":
            if let slot = selectedSlot { load(slot) }
        case "saves.delete":
            guard let slot = selectedSlot else { return }
            pendingQuestion = ("delete", slot)
            refresh()
        case "saves.dialogAnswer":
            let action = event.value?.text("action") ?? ""
            answer(confirmed: action == "confirm", text: event.value?.text("text"))
        case "saves.back": closeSaveSlots()
        default: break
        }
    }

    /// Answers the save screen's dialog.
    func answer(confirmed: Bool, text: String? = nil) {
        guard let question = pendingQuestion else { return }
        pendingQuestion = nil
        guard confirmed else {
            refresh()
            return
        }
        switch question.kind {
        case "overwrite": write(question.slot)
        case "delete":
            do {
                try layer?.saveGames?.delete(slot: question.slot)
                status = "Deleted \(question.slot)"
                selectedSlot = nil
            } catch {
                status = "\(error)"
            }
            refresh()
        default:
            let typed = (text ?? "").trimmingCharacters(in: .whitespaces)
            let name = String(typed.map { $0.isLetter || $0.isNumber || $0 == "-" || $0 == "_" ? $0 : "-" }.prefix(48))
            write(name.isEmpty ? nextSlotName() : name)
        }
    }

    /// Saves to `slot`, asking first when it holds a save.
    public func save(to slot: String) {
        if layer?.saveGames?.exists(slot: slot) == true {
            pendingQuestion = ("overwrite", slot)
            refresh()
            return
        }
        write(slot)
    }

    /// Writes the save now (no question).
    @discardableResult
    public func write(_ slot: String) -> Bool {
        guard let layer, let saves = layer.saveGames else { return false }
        do {
            let state = layer.saveState?() ?? .object([:])
            try saves.save(slot: slot, state: state, world: layer.world, sceneName: layer.sceneName, playtime: layer.playtime)
            status = "Saved to \(slot)"
            selectedSlot = slot
            refresh()
            return true
        } catch {
            status = "Couldn't save: \(error)"
            refresh()
            return false
        }
    }

    /// Loads `slot` through the host (`GameUILayer.loadSave`): its scene, then its entities.
    @discardableResult
    public func load(_ slot: String) -> Bool {
        guard let layer, let saves = layer.saveGames, let loadSave = layer.loadSave else { return false }
        do {
            let game = try saves.load(slot: slot)
            resume()
            if let view = saveSlots {
                saveSlots = nil
                layer.hide(view)
            }
            hideMainMenu()
            loadSave(game)
            return true
        } catch {
            status = "\(error)"
            refresh()
            return false
        }
    }
}
