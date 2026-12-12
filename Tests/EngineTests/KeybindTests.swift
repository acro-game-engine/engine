import Foundation
import Testing
@testable import Engine
@testable import EngineCore
@testable import EngineScene
@testable import EngineAssets
@testable import EngineUI
@testable import EngineViewport
@testable import EngineKit
@testable import EngineGameUI

// Keybinds (ACRO_NEEDS 29): bindings as text, conflicts and their resolution, the player's
// overrides saved and loaded, matching (modifiers, chords, wheel, contexts), rebinding (cancel,
// timeout, conflicts, chords), action bar labels following the keymap, and the keybind and
// settings screens. See docs/Scripting.md "Keybinds" and docs/Builders.md.

/// Feeds synthetic input one frame at a time into a `Keybinds`.
@MainActor private final class KeyRig {
    let input = Input()
    let keybinds: Keybinds

    init(_ map: KeybindMap = .mmo) { keybinds = Keybinds(defaults: map) }

    func frame(_ keys: [Key] = [], mouse: [MouseButton] = [], pad: GamepadSnapshot? = nil, scroll: Vec2 = .zero, dt: Double = 1.0 / 60) {
        input.beginFrame()
        for key in Key.allCases { input.setKey(key, down: keys.contains(key)) }
        for button in MouseButton.allCases { input.setButton(button, down: mouse.contains(button)) }
        input.updateGamepads(pad.map { [$0] } ?? [])
        if scroll != .zero { input.addScroll(scroll) }
        input.endEvents()
        keybinds.update(input, dt: dt)
    }

    func pad(_ buttons: Set<GamepadButton>, rightTrigger: Float = 0) -> GamepadSnapshot {
        GamepadSnapshot(id: 0, name: "Xbox Wireless Controller", buttons: buttons, rightTrigger: rightTrigger)
    }
}

@Suite @MainActor struct KeybindTests {
    // MARK: Data

    @Test func bindingsReadAndWriteAsText() throws {
        for text in ["key.w", "shift+key.num1", "ctrl+alt+key.f", "mouse.left+mouse.right", "mouse.back", "shift+wheel.down",
                     "pad.leftShoulder+pad.west", "axis.leftStickY+", "axis.rightTrigger+", "axis.leftTrigger++pad.west",
                     "ctrl+shift+cmd+key.f12"] {
            let keybind = try #require(Keybind(text), "\(text) parses")
            #expect(Keybind(keybind.text) == keybind, "\(text) round-trips as \(keybind.text)")
        }
        // Chord parts are sorted and modifiers normalized, so either spelling is the same binding.
        #expect(Keybind("mouse.right+mouse.left") == Keybind("mouse.left+mouse.right"))
        #expect(Keybind("shift+ctrl+key.a")?.text == "ctrl+shift+key.a")
        #expect(Keybind("axis.leftTrigger++pad.west")?.held == [.gamepadAxis(.leftTrigger, .positive)])
        for bad in ["", "key.nope", "shift+", "hyper+key.a", "wheel.sideways"] { #expect(Keybind(bad) == nil, "\(bad) is rejected") }
    }

    @Test func labelsAreShortAndLong() {
        #expect(KeybindNames.short(.key(.num1)) == "1")
        #expect(KeybindNames.short(.key(.num1, .shift)) == "S1")
        #expect(KeybindNames.short(.key(.num2, .control)) == "C-2")
        #expect(KeybindNames.short(.key(.f, .alt)) == "A-F")
        #expect(KeybindNames.short(.key(.num3, [.control, .shift])) == "CS-3")
        #expect(KeybindNames.short(.mouse(.back)) == "M4")
        #expect(KeybindNames.short(.wheel(.up)) == "MwU")
        #expect(KeybindNames.short(.pad(.west, held: [.leftShoulder])) == "LB+X")
        #expect(KeybindNames.short(.pad(.west, held: [.leftShoulder]), style: .playstation) == "L1+Square")
        #expect(KeybindNames.short(.axis(.rightTrigger, .positive)) == "RT")
        #expect(KeybindNames.long(Keybind(.mouse(.right), held: [.mouseButton(.left)])) == "Left Mouse + Right Mouse")
        #expect(KeybindNames.long(.key(.num1, .shift)) == "Shift + 1")
        // Localized names replace the English ones.
        KeybindNames.strings = ["key.space": "Leertaste", "short.mod.shift": "U"]
        defer { KeybindNames.strings = [:] }
        #expect(KeybindNames.long(.key(.space)) == "Leertaste")
        #expect(KeybindNames.short(.key(.num1, .shift)) == "U1")
        #expect(KeybindGlyphStyle.guess(padName: "DualSense Wireless Controller") == .playstation)
    }

    @Test func theMMOMapHasAboutSixtyCleanActions() throws {
        let map = KeybindMap.mmo
        #expect(map.actions.count >= 60, "\(map.actions.count) actions")
        #expect(map.conflicts.isEmpty, "\(map.conflicts)")
        #expect(map.issues().isEmpty, "\(map.issues())")
        #expect(!map.clickToMove)
        for bar in 1...2 { for slot in 1...12 { #expect(map.action(KeybindMap.actionBarAction(bar: bar, slot: slot)) != nil) } }
        #expect(map.action("moveForward")?.secondary == Keybind("mouse.left+mouse.right"))
        #expect(map.action("strafeLeft")?.primary == .key(.q))
        #expect(map.action("toggleCharacter")?.primary == .key(.c))
        #expect(map.action("chatOpen")?.primary == .key(.enter))
        #expect(map.action("targetPreviousEnemy")?.primary == .key(.tab, .shift))
        // The file round-trips.
        #expect(try KeybindMap(json: map.json()) == map)
    }

    @Test func conflictsAreFoundAndResolved() throws {
        var map = KeybindMap.mmo
        // Unbind the other.
        var changes = map.assign(.key(.b), to: KeybindRef("jump", .primary))
        #expect(map.action("jump")?.primary == .key(.b))
        #expect(map.action("toggleBags")?.primary == nil)
        #expect(changes.count == 2 && changes[1].ref == KeybindRef("toggleBags", .primary))
        // Swap: the other gets what this slot had.
        map = .mmo
        changes = map.assign(.key(.c), to: KeybindRef("toggleBags", .primary), resolution: .swap)
        #expect(map.action("toggleBags")?.primary == .key(.c))
        #expect(map.action("toggleCharacter")?.primary == .key(.b))
        #expect(map.conflicts.isEmpty)
        // Keep both: a conflict the screen warns about; cancel: nothing changes.
        changes = map.assign(.key(.l), to: KeybindRef("jump", .secondary), resolution: .keepBoth)
        #expect(map.conflicts.count == 1 && Set(map.conflicts[0].refs.map(\.action)) == ["jump", "toggleQuestLog"])
        let before = map
        #expect(map.assign(.key(.p), to: KeybindRef("jump", .primary), resolution: .cancel).isEmpty)
        #expect(map == before)
        // Contexts don't conflict: Space is Jump on foot and Boost in a vehicle.
        #expect(KeybindMap.mmo.refs(boundTo: .key(.space), in: KeybindContext.gameplay).map(\.action) == ["jump"])
        #expect(KeybindMap.mmo.refs(boundTo: .key(.space), in: KeybindContext.vehicle).map(\.action) == ["vehicleBoost"])
        // Browser-reserved shortcuts warn.
        var web = KeybindMap.mmo
        web.assign(.key(.w, .control), to: KeybindRef("jump", .secondary))
        #expect(web.issues().contains { $0.contains("can't be bound in a browser") })
        #expect(KeybindPlatform.browserReserved(.key(.s, .control)) == nil)
    }

    @Test func overridesPersistPerPlayerAndSurviveNewDefaults() throws {
        let folder = FileManager.default.temporaryDirectory.appendingPathComponent("keybinds-\(UUID().uuidString)")
        defer { try? FileManager.default.removeItem(at: folder) }
        let store = KeybindStore(app: "Test", directory: folder)
        let keybinds = Keybinds(defaults: .mmo)
        keybinds.persist(to: store)
        keybinds.assign(.key(.f), to: KeybindRef("jump", .primary))
        keybinds.assign(nil, to: KeybindRef("moveForward", .secondary))
        var map = keybinds.map
        map.clickToMove = true
        keybinds.map = map
        #expect(FileManager.default.fileExists(atPath: store.url.path))
        // A new run loads them over the defaults.
        let again = Keybinds(defaults: .mmo, overrides: try #require(store.load()))
        #expect(again.map == keybinds.map)
        #expect(again.map.action("moveForward")?.secondary == nil)
        #expect(again.map.clickToMove)
        // Only the changes are stored, so new defaults reach the rest; unknown actions are skipped.
        var newDefaults = KeybindMap.mmo
        newDefaults.assign(.key(.y), to: KeybindRef("toggleMap", .primary))
        newDefaults.actions.removeAll { $0.id == "moveForward" }
        let updated = Keybinds(defaults: newDefaults, overrides: store.load())
        #expect(updated.map.action("toggleMap")?.primary == .key(.y))
        #expect(updated.map.action("jump")?.primary == .key(.f))
        // A second player profile is a file of its own; reset deletes it.
        #expect(KeybindStore(app: "Test", profile: "Alt", directory: folder).url != store.url)
        keybinds.reset()
        #expect(keybinds.map == .mmo)
        #expect(!FileManager.default.fileExists(atPath: store.url.path), "no overrides: no file")
        // A damaged file loads as nothing, with the reason.
        try Data("not json".utf8).write(to: store.url)
        #expect(store.load() == nil && store.lastLoadError != nil)
    }

    // MARK: Matching

    @Test func modifiersPickTheMostSpecificBindingAndLatch() {
        let rig = KeyRig()
        let k = rig.keybinds
        rig.frame([.num1])
        #expect(k.wasPressed("actionBar1.slot1") && !k.isDown("actionBar2.slot1"))
        rig.frame()
        rig.frame([.leftShift])
        rig.frame([.leftShift, .num1])
        #expect(k.wasPressed("actionBar2.slot1") && !k.isDown("actionBar1.slot1"), "Shift+1 beats 1")
        // Letting go of Shift while 1 is held doesn't switch actions.
        rig.frame([.num1])
        #expect(k.isDown("actionBar2.slot1") && !k.wasPressed("actionBar1.slot1"))
        rig.frame()
        #expect(k.wasReleased("actionBar2.slot1"))
        // W still moves with Shift held (nothing is bound to Shift+W).
        rig.frame([.leftShift, .w])
        #expect(k.isDown("moveForward"))
        rig.frame()
    }

    @Test func chordsWorkInEitherOrder() {
        let rig = KeyRig()
        let k = rig.keybinds
        rig.frame(mouse: [.left])
        #expect(k.isDown("cameraRotate") && !k.isDown("moveForward"))
        rig.frame(mouse: [.left, .right])
        #expect(k.isDown("moveForward"), "Left + Right Mouse runs")
        #expect(!k.isDown("cameraTurn"), "the chord wins over Right Mouse alone")
        rig.frame()
        #expect(k.wasReleased("moveForward"))
        rig.frame(mouse: [.right])
        rig.frame(mouse: [.right, .left])
        #expect(k.isDown("moveForward"), "the other order works too")
        rig.frame()
        // Gamepad: X casts slot 1, LB+X slot 5, LB+RB+X bar 2 slot 1.
        rig.frame(pad: rig.pad([.west]))
        #expect(k.wasPressed("actionBar1.slot1"))
        rig.frame()
        rig.frame(pad: rig.pad([.leftShoulder]))
        rig.frame(pad: rig.pad([.leftShoulder, .west]))
        #expect(k.wasPressed("actionBar1.slot5") && !k.isDown("actionBar1.slot1"))
        rig.frame()
        rig.frame(pad: rig.pad([.leftShoulder, .rightShoulder]))
        rig.frame(pad: rig.pad([.leftShoulder, .rightShoulder, .west]))
        #expect(k.wasPressed("actionBar2.slot1"))
        #expect(k.lastDevice == .gamepad)
        #expect(k.label("actionBar1.slot5") == "LB+X")
        rig.frame([.w])
        #expect(k.lastDevice == .keyboard && k.label("actionBar1.slot5") == "5")
        // The trigger is analog.
        rig.frame(pad: rig.pad([], rightTrigger: 0.9))
        #expect(k.isDown("actionBar1.slot4") && k.value("actionBar1.slot4") > 0.8)
    }

    @Test func theWheelPressesEveryFrameItTurns() {
        let rig = KeyRig()
        let k = rig.keybinds
        rig.frame(scroll: Vec2(0, 32))
        #expect(k.wasPressed("cameraZoomIn") && k.value("cameraZoomIn") >= 1)
        rig.frame(scroll: Vec2(0, 32))
        #expect(k.wasPressed("cameraZoomIn"), "again while it turns")
        rig.frame()
        #expect(!k.isDown("cameraZoomIn") && k.wasReleased("cameraZoomIn"))
        rig.frame([.leftShift], scroll: Vec2(0, -16))
        #expect(k.wasPressed("actionBarNextPage") && !k.wasPressed("cameraZoomOut"), "Shift+wheel pages the bars")
    }

    @Test func contextsOverrideAndBlock() {
        let rig = KeyRig()
        let k = rig.keybinds
        rig.frame([.space])
        #expect(k.wasPressed("jump"))
        rig.frame()
        k.push(KeybindContext.vehicle)
        rig.frame([.space])
        #expect(k.wasPressed("vehicleBoost") && !k.isDown("jump"), "riding: Space boosts")
        rig.frame()
        rig.frame([.tab])
        #expect(k.wasPressed("targetNearestEnemy"), "gameplay keys the vehicle doesn't bind still work")
        rig.frame()
        // A menu is exclusive: only its actions fire.
        k.push(KeybindContext.ui)
        rig.frame([.escape])
        #expect(k.wasPressed("ui.close") && !k.isDown("gameMenu"))
        rig.frame([.tab])
        #expect(!k.isDown("targetNearestEnemy"))
        k.pop(KeybindContext.ui)
        k.pop(KeybindContext.vehicle)
        rig.frame()
        rig.frame([.escape])
        #expect(k.wasPressed("gameMenu"))
    }

    // MARK: Rebinding

    @Test func rebindingIgnoresTheOpeningKeyAndTakesModifiers() {
        let rig = KeyRig()
        let k = rig.keybinds
        var results: [KeybindListenResult] = []
        // Enter opened the prompt and is still held: it mustn't bind itself.
        rig.frame([.enter])
        #expect(k.listen("jump", slot: .primary) { results.append($0) })
        rig.frame([.enter])
        rig.frame([.enter])
        #expect(results.isEmpty && k.listening != nil)
        rig.frame()
        rig.frame([.leftControl])
        #expect(results.isEmpty, "a modifier alone waits")
        rig.frame([.leftControl, .h])
        guard case .bound(let ref, let keybind, _)? = results.last else {
            Issue.record("bound: \(results)")
            return
        }
        #expect(ref == KeybindRef("jump", .primary) && keybind == .key(.h, .control))
        #expect(k.map.action("jump")?.primary == .key(.h, .control))
        // The key that was just bound, still held, doesn't fire the action.
        rig.frame([.leftControl, .h])
        #expect(!k.isDown("jump"))
        rig.frame()
        rig.frame([.leftControl, .h])
        #expect(k.wasPressed("jump"))
        rig.frame()
        // A modifier pressed and released alone binds itself.
        k.listen("cameraTurn", slot: .secondary) { results.append($0) }
        rig.frame()
        rig.frame([.leftAlt])
        rig.frame()
        #expect(k.map.action("cameraTurn")?.secondary == .key(.leftAlt))
    }

    @Test func rebindingCancelsAndTimesOut() {
        let rig = KeyRig()
        let k = rig.keybinds
        var results: [KeybindListenResult] = []
        k.listen("jump", slot: .primary) { results.append($0) }
        rig.frame()
        rig.frame([.escape])
        #expect(results == [.cancelled] && k.map.action("jump")?.primary == .key(.space))
        // Esc still held after cancelling doesn't open the game menu.
        rig.frame([.escape])
        #expect(!k.wasPressed("gameMenu"))
        rig.frame()
        k.listen("jump", slot: .primary, timeout: 1) { results.append($0) }
        for _ in 0..<70 { rig.frame() }
        #expect(results.last == .timedOut && k.listening == nil)
        // A plain click (elsewhere on the screen) cancels rather than binding Left Mouse.
        k.listen("jump", slot: .primary) { results.append($0) }
        rig.frame()
        rig.frame(mouse: [.left])
        rig.frame()
        #expect(results.last == .cancelled && k.map.action("jump")?.primary == .key(.space))
        // The gamepad's Menu button cancels a gamepad rebind.
        k.listen("jump", slot: .gamepad) { results.append($0) }
        rig.frame()
        rig.frame(pad: rig.pad([.start]))
        #expect(results.last == .cancelled && k.map.action("jump")?.gamepad == .pad(.south))
    }

    @Test func rebindingAsksAboutConflictsAndCapturesChords() {
        let rig = KeyRig()
        let k = rig.keybinds
        var results: [KeybindListenResult] = []
        k.listen("jump", slot: .primary) { results.append($0) }
        rig.frame()
        rig.frame([.b])
        guard case .conflict(_, let keybind, let others)? = results.last else {
            Issue.record("conflict: \(results)")
            return
        }
        #expect(keybind == .key(.b) && others == [KeybindRef("toggleBags", .primary)])
        #expect(k.listening?.conflict != nil && k.map.action("jump")?.primary == .key(.space), "nothing changes until answered")
        rig.frame()
        k.resolveConflict(.swap)
        #expect(k.map.action("jump")?.primary == .key(.b) && k.map.action("toggleBags")?.primary == .key(.space))
        #expect(k.listening == nil)
        // Mouse chord: Left held, then Right.
        k.listen("autorun", slot: .secondary, resolution: .unbindOther) { results.append($0) }
        rig.frame()
        rig.frame(mouse: [.left])
        rig.frame(mouse: [.left, .right])
        #expect(k.map.action("autorun")?.secondary == Keybind("mouse.left+mouse.right"))
        #expect(k.map.action("moveForward")?.secondary == nil, "unbound from Move Forward")
        rig.frame()
        // Pad chord: LB held, then A; a lone shoulder binds on release.
        k.listen("sitStand", slot: .gamepad, resolution: .unbindOther) { results.append($0) }
        rig.frame()
        rig.frame(pad: rig.pad([.leftShoulder]))
        rig.frame(pad: rig.pad([.leftShoulder, .south]))
        #expect(k.map.action("sitStand")?.gamepad == .pad(.south, held: [.leftShoulder]))
        rig.frame()
        k.listen("sitStand", slot: .gamepadSecondary) { results.append($0) }
        rig.frame()
        rig.frame(pad: rig.pad([.rightShoulder]))
        #expect(k.listening != nil, "waits: it may become a chord")
        rig.frame()
        #expect(k.map.action("sitStand")?.gamepadSecondary == .pad(.rightShoulder))
        // A keyboard slot ignores the pad, and the wheel binds with modifiers.
        k.listen("cameraZoomIn", slot: .secondary) { results.append($0) }
        rig.frame()
        rig.frame(pad: rig.pad([.north]))
        #expect(k.listening != nil)
        rig.frame([.leftControl], scroll: Vec2(0, 20))
        #expect(k.map.action("cameraZoomIn")?.secondary == .wheel(.up, .control))
    }

    // MARK: HUD and screens

    @Test func actionBarLabelsAndPressesFollowTheBindings() throws {
        let showcase = MMOHUDShowcase(mobs: 2)
        let ui = UIContext.gameUI()
        let layer = GameUILayer(world: showcase.world)
        layer.automaticGameplayHUD = false
        ui.root.addChild(layer.container)
        ui.setViewport(size: Vec2(1280, 720), scale: 1)
        let input = Input()
        layer.input = input
        let view = layer.show(UIBuild.mmoHud)
        let hud = GameplayHUD(world: showcase.world)
        hud.camera = showcase.camera
        layer.gameplayHUD = hud
        #expect(hud.keybinds === layer.keybinds)
        showcase.engage()
        func frame(_ keys: [Key] = []) {
            input.beginFrame()
            for key in Key.allCases { input.setKey(key, down: keys.contains(key)) }
            input.endEvents()
            showcase.world.update(dt: 1.0 / 60)
            layer.update()  // a layer made without addGameUI isn't a system: update it by hand
            ui.layoutIfNeeded()
        }
        for _ in 0..<100 { frame() }
        func label(_ bar: Int, _ index: Int) -> String {
            hud.values["actionBar\(bar)"]?.arrayItems?[index].text("keybind") ?? "?"
        }
        #expect(label(1, 0) == "1" && label(1, 11) == "=" && label(2, 0) == "S1")
        // Rebind slot 1 to Ctrl+Q: the label follows and Ctrl+Q casts Frost Bolt.
        layer.keybinds.assign(.key(.q, .control), to: KeybindRef("actionBar1.slot1", .primary))
        frame()
        #expect(label(1, 0) == "C-Q")
        #expect(view.widget("actionBar1") != nil)
        frame([.leftControl])
        frame([.leftControl, .q])
        #expect(showcase.world.castState(of: showcase.player)?.ability == "frostBolt", "the new binding casts slot 1")
        // An unbound slot shows no label (not the layout's "1").
        layer.keybinds.assign(nil, to: KeybindRef("actionBar1.slot2", .primary))
        frame()
        #expect(label(1, 1) == "")
    }

    @Test func theScreenPresetsLoadClean() throws {
        for name in UIBuild.settingsPresetNames {
            let build = try #require(UIBuild.preset(name))
            #expect(build.validate().isEmpty, "\(name): \(build.validate())")
            let decoded = try AssetJSON.decoder().decode(UIBuild.self, from: build.fileData())
            #expect(try decoded.fileData() == build.fileData(), "\(name) round-trips")
        }
        #expect(UIBuild.presetNames.contains("keybinds") && UIBuild.presetNames.contains("settings"))
        // The rows: a header per category, every action, both bindings, search over names and keys.
        let rows = UIBuildKeybinds.rows(.mmo)
        #expect(rows.filter { $0["header"] != nil }.count == KeybindMap.mmo.categories.count)
        #expect(rows.filter { !$0.text("id").isEmpty }.count == KeybindMap.mmo.actions.count)
        let search = UIBuildKeybinds.rows(.mmo, search: "bags")
        #expect(search.compactMap { $0.text("id").isEmpty ? nil : $0.text("id") } == ["toggleBags"])
        #expect(UIBuildKeybinds.rows(.mmo, search: "right mouse").contains { $0.text("id") == "moveForward" })
        let pad = UIBuildKeybinds.rows(.mmo, category: "actionBar1", gamepad: true)
        #expect(pad.first?.text("slot1") == "X" && pad[4].text("slot1") == "LB + X")
    }

    @Test func theKeybindScreenRebindsWithMouseKeyboardAndGamepad() throws {
        let world = World()
        let ui = UIContext.gameUI()
        let layer = world.addGameUI(assets: { nil }, in: ui.root)
        let input = Input()
        layer.input = input
        ui.setViewport(size: Vec2(1280, 720), scale: 1)
        let screen = layer.showKeybinds()
        func frame(_ keys: [Key] = [], pad: GamepadSnapshot? = nil) {
            input.beginFrame()
            for key in Key.allCases { input.setKey(key, down: keys.contains(key)) }
            input.updateGamepads(pad.map { [$0] } ?? [])
            input.endEvents()
            world.update(dt: 1.0 / 60)
            ui.layoutIfNeeded()
            let list = UIDrawList()
            list.beginFrame(framebufferSize: (1280, 720), scale: 1)
            ui.draw(into: list)
        }
        frame()
        #expect(layer.keybinds.isActive(KeybindContext.ui) && !layer.keybinds.isActive(KeybindContext.gameplay), "the menu context is on")
        let list = try #require(screen.list)
        #expect(list.isFocused, "the list has focus")
        #expect(list.focusedAction == "moveForward")
        // Keyboard: Down twice, Enter rebinds Turn Left's primary; then press K.
        ui.keyPressed(KeyEvent(key: .down))
        ui.keyPressed(KeyEvent(key: .down))
        #expect(list.focusedAction == "turnLeft")
        ui.keyPressed(KeyEvent(key: .enter))
        #expect(layer.keybinds.listening?.ref == KeybindRef("turnLeft", .primary))
        #expect(screen.view.value("keybinds.capturing") == .bool(true))
        frame([.enter])
        frame()
        ui.keyPressed(KeyEvent(key: .k))  // swallowed by the list while capturing
        frame([.k])
        // K is Professions: the conflict prompt asks (nothing changed yet); Swap gives Professions A.
        #expect(screen.view.value("keybinds.conflict") == .bool(true))
        #expect(layer.keybinds.map.action("turnLeft")?.primary == .key(.a))
        screen.view.onEvent?(UIBuildEvent(name: "keybinds.conflictSwap", widget: "keybindsConflictSwap"))
        #expect(layer.keybinds.map.action("turnLeft")?.primary == .key(.k))
        #expect(layer.keybinds.map.action("toggleProfessions")?.primary == .key(.a))
        #expect(screen.view.value("keybinds.conflict") == .bool(false))
        frame()
        // Mouse: clicking a binding cell rebinds it; right-clicking clears it.
        let row = try #require(screen.view.value("keybinds.rows")?.arrayItems?.firstIndex { $0.text("id") == "jump" })
        list.focus(row: row, column: 1)
        ui.layoutIfNeeded()
        screen.view.onEvent?(UIBuildEvent(name: "keybind", widget: "keybindList",
                                          value: .object(["id": .string("jump"), "action": .string("clear"), "column": .int(2)])))
        #expect(layer.keybinds.map.action("jump")?.secondary == nil)
        // Search narrows the rows; categories filter; the gamepad tab shows the pad pair.
        screen.view.set("keybinds.search", .string("zoom"))
        frame()
        #expect(screen.view.value("keybinds.rows")?.arrayItems?.compactMap { $0.text("id").isEmpty ? nil : $0.text("id") }
                == ["cameraZoomIn", "cameraZoomOut"])
        screen.view.set("keybinds.search", .string(""))
        frame()
        screen.view.onEvent?(UIBuildEvent(name: "keybindCategory", widget: "keybindCategories",
                                          value: .object(["category": .string("windows"), "action": .string("use")])))
        ui.keyPressed(KeyEvent(key: .pageDown, modifiers: .control))  // the shoulders: next tab
        frame()
        #expect(screen.gamepad && screen.category == "windows")
        #expect(screen.view.value("keybinds.slot1Title") == .string("Gamepad"))
        // Gamepad: X clears the focused binding (Bags' View button).
        list.focus(row: try #require(screen.view.value("keybinds.rows")?.arrayItems?.firstIndex { $0.text("id") == "toggleBags" }), column: 1)
        frame(pad: GamepadSnapshot(id: 0, buttons: [.west]))
        #expect(layer.keybinds.map.action("toggleBags")?.gamepad == nil)
        frame()
        // Reset All, then Esc (ui.close) closes the screen and the menu context goes off.
        screen.view.onEvent?(UIBuildEvent(name: "keybinds.resetAll", widget: "keybindsResetAll"))
        #expect(layer.keybinds.map == .mmo)
        frame([.escape])
        frame()
        #expect(layer.keybindSettings == nil)
        #expect(layer.keybinds.isActive(KeybindContext.gameplay))
    }

    @Test func theSettingsScreenAppliesAndSaves() throws {
        let folder = FileManager.default.temporaryDirectory.appendingPathComponent("settings-\(UUID().uuidString)")
        defer { try? FileManager.default.removeItem(at: folder) }
        let world = World()
        let ui = UIContext.gameUI()
        let layer = world.addGameUI(assets: { nil }, in: ui.root)
        layer.settingsStore = SettingsStore<GameSettings>(app: "Test", directory: folder)
        let screen = layer.showSettings()
        screen.set("uiScale", .double(1.25))
        screen.set("settings.clickToMove", .bool(true))
        screen.set("settings.quality", .double(0))
        #expect(layer.value("uiScale") == .double(1.25))
        #expect(layer.keybinds.map.clickToMove)
        #expect(screen.view.value("settings.qualityName") == .string("Low"))
        // Key Bindings opens the keybind screen above it.
        screen.view.onEvent?(UIBuildEvent(name: "settings.keybinds", widget: "settingsKeybinds"))
        #expect(layer.keybindSettings != nil)
        screen.close()
        let stored = SettingsStore<GameSettings>(app: "Test", directory: folder).load()
        #expect(stored.uiScale == 1.25 && stored.clickToMove && stored.quality == 0)
    }

    // MARK: Hold or toggle, timing and one-handed layouts (Roadmap 5C)

    @Test func ui5cToggleModeLatchesAnActionUntilPressedAgain() {
        let rig = KeyRig()
        #expect(rig.keybinds.map.holdOrToggleActions.map(\.id).contains("moveForward"))
        #expect(!rig.keybinds.setPressMode(.toggle, for: "jump"), "only actions with a press mode offer the choice")
        #expect(rig.keybinds.setPressMode(.toggle, for: "moveForward"))
        #expect(rig.keybinds.isToggle("moveForward"))
        rig.frame([.w])
        #expect(rig.keybinds.wasPressed("moveForward") && rig.keybinds.isDown("moveForward"))
        rig.frame()
        // Let go: still on.
        #expect(rig.keybinds.isDown("moveForward") && rig.keybinds.value("moveForward") == 1)
        rig.frame()
        rig.frame([.w])
        #expect(!rig.keybinds.isDown("moveForward") && rig.keybinds.wasReleased("moveForward"))
        rig.frame()
        #expect(!rig.keybinds.isDown("moveForward"))
        // Back to hold.
        rig.keybinds.setPressMode(.hold, for: "moveForward")
        rig.frame([.w])
        rig.frame()
        #expect(!rig.keybinds.isDown("moveForward"))
    }

    @Test func ui5cTimingReportsLongPressesDoubleTapsAndRepeats() {
        let rig = KeyRig()
        rig.keybinds.timing = KeybindTiming(holdTime: 0.2, doubleTapTime: 0.25, repeatDelay: 0.3, repeatInterval: 0.1)
        #expect(rig.keybinds.timing.holdTime == 0.2)
        // Long press: once, after holdTime.
        var held = 0
        for _ in 0..<30 {
            rig.frame([.space], dt: 0.02)
            if rig.keybinds.wasHeld("jump") { held += 1 }
        }
        #expect(held == 1)
        #expect(rig.keybinds.heldTime("jump") > 0.5)
        rig.frame(dt: 0.02)
        #expect(rig.keybinds.heldTime("jump") == 0)
        // Double tap inside the window.
        rig.frame(dt: 0.5)
        rig.frame([.space], dt: 0.02)
        #expect(!rig.keybinds.wasDoubleTapped("jump"))
        rig.frame(dt: 0.05)
        rig.frame([.space], dt: 0.05)
        #expect(rig.keybinds.wasDoubleTapped("jump"))
        // Too slow: not a double tap.
        rig.frame(dt: 0.5)
        rig.frame([.space], dt: 0.02)
        rig.frame(dt: 0.4)
        rig.frame([.space], dt: 0.02)
        #expect(!rig.keybinds.wasDoubleTapped("jump"))
        // Repeats while held: the press, then every interval after the delay.
        rig.frame(dt: 0.5)
        var repeats = 0
        for _ in 0..<50 {
            rig.frame([.space], dt: 0.02)
            if rig.keybinds.wasRepeated("jump") { repeats += 1 }
        }
        #expect((7...9).contains(repeats), "1 press + ~7 repeats in 1 s, got \(repeats)")
        // Out-of-range timing is clamped.
        rig.keybinds.timing = KeybindTiming(holdTime: -3, doubleTapTime: 99, reactionScale: 0)
        #expect(rig.keybinds.timing.holdTime > 0 && rig.keybinds.timing.doubleTapTime <= 2 && rig.keybinds.timing.reactionScale >= 1)
    }

    @Test func ui5cOneHandedLayoutsMoveBindingsToOneSideWithoutConflicts() throws {
        let map = KeybindMap.mmo
        func farKeys(_ map: KeybindMap, _ layout: KeybindLayout) -> Int {
            map.actions.flatMap { action in [action[.primary], action[.secondary]].compactMap { $0 } }
                .filter { $0.parts.contains(where: layout.isFar) }.count
        }
        let before = map.conflicts.count
        for layout in [KeybindLayout.oneHandedLeft, .oneHandedRight] {
            let arranged = map.arranged(for: layout)
            #expect(arranged.layout == layout)
            #expect(farKeys(arranged, layout) < farKeys(map, layout) / 4, "\(layout): most far-side keys move")
            #expect(arranged.conflicts.count <= before, "\(layout) adds no conflicts: \(arranged.conflicts.filter { c in !map.conflicts.contains(c) })")
        }
        let left = map.arranged(for: .oneHandedLeft)
        // A right-hand key gets its half-QWERTY twin (Alt held when the twin is taken).
        let jumpKeys = try #require(left.action("jump")?[.primary])
        #expect(jumpKeys == Keybind.key(.space))
        let bags = try #require(map.action("toggleBags")?[.primary])
        let movedBags = try #require(left.action("toggleBags")?[.primary])
        if bags.parts.contains(where: KeybindLayout.oneHandedLeft.isFar) {
            #expect(!movedBags.parts.contains(where: KeybindLayout.oneHandedLeft.isFar))
        }
        // The gamepad: the right stick and face buttons move to the left side.
        for action in left.actions {
            for slot in [KeybindSlot.gamepad, .gamepadSecondary] {
                guard let bound = action[slot], let original = map.action(action.id)?[slot], bound != original else { continue }
                #expect(!bound.parts.contains(where: KeybindLayout.oneHandedLeft.isFar), "\(action.id) \(bound.text)")
            }
        }
        #expect(map.arranged(for: .standard).actions == map.actions)

        // Through the runtime: the player's toggle choice and timing survive switching layouts,
        // and back to standard restores the project's bindings.
        let rig = KeyRig()
        rig.keybinds.setPressMode(.toggle, for: "moveForward")
        rig.keybinds.timing.holdTime = 0.8
        rig.keybinds.applyLayout(.oneHandedLeft)
        #expect(rig.keybinds.map.layout == .oneHandedLeft && rig.keybinds.isToggle("moveForward") && rig.keybinds.timing.holdTime == 0.8)
        rig.keybinds.applyLayout(.standard)
        #expect(rig.keybinds.map.action("toggleBags")?[.primary] == bags)
        #expect(rig.keybinds.isToggle("moveForward"))
    }

    @Test func ui5cPressModesTimingAndLayoutAreSavedPerPlayer() throws {
        let folder = FileManager.default.temporaryDirectory.appendingPathComponent("keybinds5c-\(UUID().uuidString)")
        defer { try? FileManager.default.removeItem(at: folder) }
        var map = KeybindMap.mmo.arranged(for: .oneHandedRight)
        map.timing = KeybindTiming(holdTime: 1.2, doubleTapTime: 0.6, reactionScale: 2)
        let index = try #require(map.index(of: "moveForward"))
        map.actions[index].pressMode = .toggle
        let overrides = map.overrides(from: .mmo)
        #expect(overrides.pressModes["moveForward"] == .toggle)
        #expect(overrides.layout == .oneHandedRight && overrides.timing?.holdTime == 1.2)
        let store = KeybindStore(app: "Test5C", directory: folder)
        try store.save(overrides)
        let loaded = try #require(KeybindStore(app: "Test5C", directory: folder).load())
        #expect(loaded == overrides)
        let restored = KeybindMap.mmo.applying(loaded)
        #expect(restored.timing == map.timing && restored.layout == .oneHandedRight)
        #expect(restored.action("moveForward")?.pressMode == .toggle)
        // Defaults stay out of the file.
        #expect(KeybindMap.mmo.overrides(from: .mmo).isEmpty)
        // A damaged timing is dropped on its own; the rest loads.
        let file = try #require(try FileManager.default.contentsOfDirectory(at: folder, includingPropertiesForKeys: nil, options: [.skipsHiddenFiles])
            .first { $0.pathExtension == "json" } ?? FileManager.default.subpathsOfDirectory(atPath: folder.path)
            .map { folder.appendingPathComponent($0) }.first { $0.pathExtension == "json" })
        var json = try #require(try JSONSerialization.jsonObject(with: Data(contentsOf: file)) as? [String: Any])
        json["timing"] = "fast"
        try JSONSerialization.data(withJSONObject: json).write(to: file)
        let partial = try #require(KeybindStore(app: "Test5C", directory: folder).load())
        #expect(partial.timing == nil && partial.pressModes["moveForward"] == .toggle && partial.layout == .oneHandedRight)
    }

    @Test func ui5cAccessibilityPageSetsTimingLayoutAndToggles() throws {
        let folder = FileManager.default.temporaryDirectory.appendingPathComponent("settings5c-\(UUID().uuidString)")
        defer { try? FileManager.default.removeItem(at: folder) }
        let world = World()
        let ui = UIContext.gameUI()
        let layer = world.addGameUI(assets: { nil }, in: ui.root)
        layer.settingsStore = SettingsStore<GameSettings>(app: "Test", directory: folder)
        let main = layer.showSettings()
        main.view.onEvent?(UIBuildEvent(name: "settings.accessibility", widget: "settingsAccessibilityPage"))
        let page = try #require(layer.settingsScreen)
        #expect(page.page == "accessibility")
        page.set("settings.holdTime", .double(1.1))
        page.set("settings.layout", .double(1))
        page.set("settings.subtitleSize", .double(1.5))
        page.set("settings.highContrast", .bool(true))
        page.set("settings.colorblind", .double(2))
        #expect(abs(layer.keybinds.timing.holdTime - 1.1) < 1e-6)
        #expect(layer.keybinds.map.layout == .oneHandedLeft)
        #expect(page.view.value("settings.layoutName") == .string(KeybindLayout.oneHandedLeft.displayName))
        #expect(layer.value("uiHighContrast") == .bool(true))
        #expect(layer.subtitles.view.subtitleStyle.size == 1.5)
        #expect(PlayerDisplaySettings.current.colorVision.mode == .deuteranopia)
        // The hold-or-toggle list flips a row.
        page.view.onEvent?(UIBuildEvent(name: "settings.holdToggle", widget: "accessHoldToggle",
                                        value: .object(["category": .string("moveForward")])))
        #expect(layer.keybinds.isToggle("moveForward"))
        // Back returns to the main screen.
        page.view.onEvent?(UIBuildEvent(name: "settings.back", widget: "accessBack"))
        #expect(layer.settingsScreen?.page == "settings")
        layer.settingsScreen?.close()
        let stored = SettingsStore<GameSettings>(app: "Test", directory: folder).load()
        #expect(stored.highContrast && stored.subtitleSize == 1.5 && stored.colorblind == .deuteranopia)
        PlayerDisplaySettings.current = PlayerDisplaySettings()
    }
}
