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

// The MMO HUD kit (ACRO_NEEDS 27): the HUD widgets of `.ui` layouts, the gameplay HUD that binds
// them to a world, drag and drop between windows, cooldown sweeps, the virtualized list and
// nameplates. See docs/Builders.md (UI / HUD Builder) and docs/Gameplay.md (HUD bindings).

@MainActor private func context(_ widget: Widget, size: Vec2 = Vec2(1280, 720)) -> UIContext {
    let context = UIContext.gameUI()
    context.root.addChild(widget)
    context.setViewport(size: size, scale: 1)
    context.layoutIfNeeded()
    return context
}

@MainActor @discardableResult private func draw(_ context: UIContext) -> UIDrawList {
    let list = UIDrawList()
    list.beginFrame(framebufferSize: (Int(context.viewport.width), Int(context.viewport.height)), scale: 1)
    context.layoutIfNeeded()
    context.draw(into: list)
    return list
}

@MainActor private func drag(_ context: UIContext, from a: Vec2, to b: Vec2) {
    context.pointerMoved(to: a)
    context.pointerButton(.left, down: true)
    context.pointerMoved(to: a + Vec2(6, 6))
    context.pointerMoved(to: (a + b) / 2)
    context.pointerMoved(to: b)
    context.pointerButton(.left, down: false)
}

@MainActor private func click(_ context: UIContext, _ point: Vec2, button: MouseButton = .left) {
    context.pointerMoved(to: point)
    context.pointerButton(button, down: true)
    context.pointerButton(button, down: false)
}

@MainActor private func run(_ world: World, _ seconds: Double) {
    for _ in 0..<Int(seconds * 60) { world.update(dt: 1.0 / 60) }
}

/// A showcase with the HUD layout (and its windows) on a game UI layer in a laid-out context.
@MainActor private final class Rig {
    let showcase: MMOHUDShowcase
    let layer: GameUILayer
    let hud: GameplayHUD
    let ui: UIContext
    var world: World { showcase.world }
    var hudView: UIBuildView { layer.views.first! }

    init(mobs: Int = 4) {
        showcase = MMOHUDShowcase(mobs: mobs)
        ui = UIContext.gameUI()
        layer = GameUILayer(world: showcase.world)
        layer.automaticGameplayHUD = false
        ui.root.addChild(layer.container)
        ui.setViewport(size: Vec2(1280, 720), scale: 1)
        layer.show(UIBuild.mmoHud)
        hud = GameplayHUD(world: showcase.world)
        hud.camera = showcase.camera
        layer.gameplayHUD = hud
        showcase.engage()
        showcase.world.update(dt: 1.0 / 60)
        refresh()
    }

    func refresh() {
        ui.layoutIfNeeded()
        hud.update(dt: 1.0 / 60)
        draw(ui)
    }

    func widget<T>(_ id: String, in view: UIBuildView? = nil, as type: T.Type) -> T {
        ((view ?? hudView).widget(id) as? T)!
    }
}

@Suite @MainActor struct MMOHudTests {
    // MARK: Layout files

    @Test func presetsAreCleanAndRoundTrip() throws {
        for name in UIBuild.mmoPresetNames {
            let build = try #require(UIBuild.preset(name))
            #expect(build.validate().isEmpty, "\(name): \(build.validate())")
            let decoded = try AssetJSON.decoder().decode(UIBuild.self, from: build.fileData())
            #expect(try decoded.fileData() == build.fileData(), "\(name) round-trips")
        }
        let hud = UIBuild.mmoHud
        for type in UIBuildWidgetType.hudTypes where type != .itemGrid {
            #expect(hud.widgets.contains { $0.type == type } || UIBuild.mmoPresetNames.compactMap(UIBuild.preset).contains { $0.widgets.contains { $0.type == type } },
                    "\(type) is in a default layout")
        }
        #expect(UIBuild.mmoBags.widgets.contains { $0.type == .itemGrid })
    }

    @Test func badBindingsWarn() {
        var build = UIBuild(widgets: [
            UIBuildWidget(id: "bar", type: .actionBar),
            UIBuildWidget(id: "frame", type: .unitFrame, bind: "targt"),
            UIBuildWidget(id: "bags", type: .itemGrid, bind: "loot"),
            UIBuildWidget(id: "ok", type: .unitFrame, bind: "target.exists", variant: "huge"),
            UIBuildWidget(id: "auras", type: .auraRow, bind: "target.auras", filter: "mine"),
            UIBuildWidget(id: "table", type: .list, bind: "quests", tableColumns: [UIBuildColumn(key: "")]),
        ])
        build.values["loot"] = .object(["items": .array([])])
        let messages = build.validate().map(\.description)
        #expect(messages.contains("bar: no binding: bind it to a gameplay value such as 'actionBar1'"))
        #expect(messages.contains("frame: binds 'targt', which the gameplay HUD doesn't set and the file has no sample value for"))
        #expect(messages.contains("bags: 'loot' should be a list for a itemGrid"))
        #expect(messages.contains { $0.hasPrefix("ok: unknown variant 'huge'") })
        #expect(messages.contains("table: column 1 has no key"))
        #expect(!messages.contains { $0.hasPrefix("auras:") }, "a known key with a fitting filter is fine")
    }

    // MARK: Bindings

    @Test func dottedPathsBindLabelsBarsAndVisibility() {
        let view = UIBuildView(UIBuild(widgets: [
            UIBuildWidget(id: "name", type: .label, text: "{target.name} ({target.level})"),
            UIBuildWidget(id: "hp", type: .bar, width: 100, max: 1, bind: "target.health", maxBind: "target.healthMax"),
            UIBuildWidget(id: "first", type: .label, bind: "party.1.name", visibleWhen: "target.exists"),
        ]))
        view.set("target", .object(["exists": .bool(true), "name": .string("Ogre"), "level": .int(13), "health": .int(25), "healthMax": .int(100)]))
        view.set("party", .array([.object(["name": .string("Doug")]), .object(["name": .string("Brann")])]))
        #expect((view.widget("name") as? Label)?.text == "Ogre (13)")
        #expect((view.widget("hp") as? ProgressBar)?.value == 0.25)
        #expect((view.widget("first") as? Label)?.text == "Brann")
        #expect(view.widget("first")?.isHidden == false)
        view.set("target", .object(["exists": .bool(false)]))
        #expect(view.widget("first")?.isHidden == true)
        // A key with a dot in its name still wins (dialogue variables such as quest.wolfCull).
        #expect(UIBuild.lookup("quest.wolfCull", in: ["quest.wolfCull": .string("ready")]) == .string("ready"))
    }

    @Test func theGameplayHUDBindsTheWorld() throws {
        let rig = Rig()
        rig.hud.openWindow("bags")
        rig.hud.openWindow("character")
        rig.hud.openWindow("combatLog")
        rig.refresh()
        let v = rig.hud.values
        let player = try #require(v["player"])
        #expect(player.text("name") == "Doug" && player.number("healthMax") == 1040 && player.text("powerType") == "mana")
        #expect(player.flag("inCombat"))
        let target = try #require(v["target"])
        #expect(target.text("name") == "Ogre Brute" && target.text("reaction") == "hostile" && target.number("level") == 13)
        #expect(target.number("threat") == 3, "the ogre is on the player")
        #expect(target["cast"]?.text("name") == "Ground Slam" && target["cast"]?.text("state") == "casting")
        #expect(target["auras"]?.arrayItems?.map { $0.text("name") }.sorted() == ["Chilled", "Corruption"])
        #expect(target["auras"]?.arrayItems?.first { $0.text("name") == "Chilled" }?.number("stacks") == 2)
        #expect(v["targetTarget"]?.text("name") == "Doug")
        #expect(v["party"]?.arrayItems?.map { $0.text("name") } == ["Brann", "Ilsa", "Tobin", "Mara"])
        #expect(v["party"]?.arrayItems?[2].flag("dead") == true)
        #expect(v["inParty"] == .bool(true))
        // The action bar: the player's abilities, Fire Blast on its cooldown, the rest on the GCD.
        let bar = try #require(v["actionBar1"]?.arrayItems)
        #expect(bar.prefix(4).map { $0.text("name") } == ["Frost Bolt", "Fire Blast", "Frost Nova", "Counterspell"])
        #expect(abs((bar[1].number("cooldown") ?? 0) - 7.95) < 0.06 && bar[1].number("cooldownDuration") == 8)
        #expect(abs((bar[0].number("gcd") ?? 0) - 1.45) < 0.06 && bar[0].number("gcdDuration") == 1.5)
        #expect(bar[3]["gcd"] == nil, "Counterspell is off the global cooldown")
        #expect(bar[4].number("maxCharges") == 2, "Blink's charges")
        // Ability tooltips with costs and formulas evaluated: 30 + 48 spell power x 0.8.
        let tooltip = HUDTooltipLine.lines(bar[0]["tooltip"])
        #expect(tooltip.first?.text == "Frost Bolt")
        #expect(tooltip.contains { $0.text == "20 mana" && $0.right == "40 yd range" })
        #expect(tooltip.contains { $0.text == "1.5 sec cast" })
        #expect(tooltip.contains { $0.text == "Deals 68 frost damage" })
        // Items: quality, comparison with the equipped item, requirements in red.
        let axe = try #require(v["bags"]?.arrayItems?.first { $0.text("item") == "greatAxe" })
        #expect(axe.text("quality") == "epic")
        let axeTip = HUDTooltipLine.lines(axe["tooltip"])
        #expect(axeTip.first?.color == "#A335EE")
        #expect(axeTip.contains { $0.text == "Compared to equipped Copper Sword:" })
        #expect(axeTip.contains { $0.text == "+13 Strength" && $0.color == "#1EFF00" })
        #expect(axeTip.contains { $0.text == "Classes: Warrior, Paladin" && $0.color == "#FF3B30" })
        #expect(v["equipment"]?.arrayItems?.first { $0.text("location") == "mainHand" }?.text("item") == "copperSword")
        #expect(v["moneyText"] == .string("12g 34s 56c"))
        // Combat log, floating text and the quest tracker.
        #expect(v["combatLog"]?.arrayItems?.contains { $0.text("text").contains("Fire Blast") } == true)
        #expect(v["combatText"]?.arrayItems?.contains { $0.text("kind") == "damage" && $0.text("target") == "target" } == true)
        #expect(v["questTracker"]?.arrayItems?.first?.text("text") == "Wolf Cull")
        // The widgets drew it: the target frame shows its auras' timers, the cast bar its spell.
        let frame: HUDUnitFrame = rig.widget("targetFrame", as: HUDUnitFrame.self)
        #expect(frame.data?.text("name") == "Ogre Brute" && !frame.isHidden)
        #expect(rig.widget("targetCast", as: HUDCastBar.self).isEffectivelyVisible)
    }

    @Test func castBarsShowInterruptsAndPushback() throws {
        let rig = Rig()
        run(rig.world, 1.6)
        #expect(rig.showcase.castFrostBolt().succeeded)
        rig.refresh()
        #expect(rig.hud.values["player"]?["cast"]?.text("state") == "casting")
        run(rig.world, 0.5)
        rig.refresh()
        // A hit pushes the cast back.
        rig.world.abilities.register(AbilityDefinition(name: "Smash", gcdCategory: "none", range: 60, effects: [.damage(10)]), as: "smash")
        #expect(rig.world.cast("smash", by: rig.showcase.mobs[0], target: rig.showcase.player).succeeded)
        rig.world.update(dt: 1.0 / 60)
        rig.refresh()
        #expect(rig.hud.values["player"]?["cast"]?.flag("pushback") == true)
        // An interrupt leaves a red "Interrupted" bar for a moment.
        #expect(rig.world.interruptCast(of: rig.showcase.player, by: rig.showcase.ogre, lockout: 4))
        rig.refresh()
        let cast = try #require(rig.hud.values["player"]?["cast"])
        #expect(cast.text("state") == "interrupted" && cast.text("name") == "Frost Bolt")
        // The error line and the locked-out slot.
        #expect(rig.hud.pressSlot(bar: 1, 0) != "")
        rig.refresh()
        #expect(rig.hud.values["errorText"] != .string(""))
        run(rig.world, 3.5)
        rig.refresh()
        #expect(rig.hud.values["player"]?["cast"] == nil)
    }

    // MARK: Clicks and drag and drop

    @Test func clickingASlotCastsAndAFrameTargets() throws {
        let rig = Rig()
        run(rig.world, 1.6)
        rig.refresh()
        let bar = rig.widget("actionBar1", as: HUDActionBar.self)
        let slot = try #require(bar.cellForPin(0))
        click(rig.ui, slot.rect.center)
        #expect(rig.world.castState(of: rig.showcase.player)?.ability == "frostBolt", "the click cast Frost Bolt at the target")
        // Clicking Brann's party frame targets him.
        rig.refresh()
        let party = rig.widget("partyFrames", as: HUDUnitGrid.self)
        let brann = try #require(party.cell(at: party.frame.inset(by: 4).center.with(y: party.frame.y + 10)))
        click(rig.ui, brann.rect.center)
        #expect(rig.world.target(of: rig.showcase.player) == rig.showcase.party[1])
    }

    @Test func dragAndDropBetweenWindows() throws {
        let rig = Rig()
        let world = rig.world, player = rig.showcase.player
        let bags = try #require(rig.hud.openWindow("bags"))
        let character = try #require(rig.hud.openWindow("character"))
        rig.refresh()
        func bagCell(_ item: String) throws -> HUDCell {
            let grid = rig.widget("bagGrid", in: bags, as: HUDItemGrid.self)
            let index = try #require(grid.items.firstIndex { $0.text("item") == item })
            return try #require(grid.cellForPin(index))
        }
        // Bags → equipment: the ring goes on a finger.
        let equipment = rig.widget("equipmentGrid", in: character, as: HUDItemGrid.self)
        let finger = try #require(equipment.items.firstIndex { $0.text("location") == "finger1" })
        drag(rig.ui, from: try bagCell("signetRing").rect.center, to: try #require(equipment.cellForPin(finger)).rect.center)
        #expect(world.get(Inventory.self, for: player)?.equipment["finger1"]?.item == "signetRing")
        #expect(world.stat("spellPower", of: player).map { $0 > 48 } == true, "its stats apply")
        rig.refresh()
        // Equipment → bags: off again into an empty slot.
        let mainHand = try #require(equipment.items.firstIndex { $0.text("location") == "mainHand" })
        let grid = rig.widget("bagGrid", in: bags, as: HUDItemGrid.self)
        let empty = try #require(grid.items.lastIndex { $0.flag("empty") })
        drag(rig.ui, from: try #require(equipment.cellForPin(mainHand)).rect.center, to: try #require(grid.cellForPin(empty)).rect.center)
        #expect(world.get(Inventory.self, for: player)?.equipment["mainHand"] == nil)
        #expect(world.get(Inventory.self, for: player)?.containers[0].slots[empty]?.item == "copperSword")
        rig.refresh()
        // Bags → action bar: the potion on slot 10, which then uses one.
        let bar = rig.widget("actionBar1", in: rig.hudView, as: HUDActionBar.self)
        drag(rig.ui, from: try bagCell("healingPotion").rect.center, to: try #require(bar.cellForPin(9)).rect.center)
        #expect(rig.hud.actionBars[0][9] == GameplayHUDSlot(item: "healingPotion"))
        // Spellbook → action bar: Blink onto slot 11; bar slot → outside clears it.
        rig.hud.closeWindow("character")
        let spellbook = try #require(rig.hud.openWindow("spellbook"))
        rig.refresh()
        let spells = rig.widget("spellList", in: spellbook, as: HUDList.self)
        let blink = try #require(spells.items.firstIndex { $0.text("ability") == "blink" })
        drag(rig.ui, from: try #require(spells.cellForPin(blink)).rect.center, to: try #require(bar.cellForPin(10)).rect.center)
        #expect(rig.hud.actionBars[0][10] == GameplayHUDSlot(ability: "blink"))
        rig.refresh()
        drag(rig.ui, from: try #require(bar.cellForPin(10)).rect.center, to: Vec2(760, 420))
        #expect(rig.hud.actionBars[0][10].isEmpty)
        // Bags → outside asks first, then destroys.
        rig.refresh()
        drag(rig.ui, from: try bagCell("wolfPelt").rect.center, to: Vec2(760, 420))
        #expect(rig.hud.dialogValue?.text("title") == "Destroy Ragged Wolf Pelt?")
        rig.refresh()
        let dialog = rig.widget("dialog", as: HUDDialog.self)
        #expect(dialog.isEffectivelyVisible)
        dialog.press(UIBuildHUD.confirm)
        #expect(rig.hud.dialogValue == nil)
        #expect(world.get(Inventory.self, for: player)?.containers[0].slots.contains { $0?.item == "wolfPelt" } == false)
    }

    /// Weight, currencies and the crafting window (Roadmap 5B): the HUD writes them and a click on a recipe crafts.
    @Test func craftingWindowWeightAndCurrenciesBind() throws {
        let rig = Rig()
        let world = rig.world, player = rig.showcase.player
        world.items.register([ItemDefinition(id: "ore5B", name: "Ore", stackSize: 20, weight: 1.5),
                              ItemDefinition(id: "bar5B", name: "Bar", stackSize: 20, weight: 1)])
        world.crafting.register(CraftingRecipe(id: "smelt5B", name: "Smelt Ore", inputs: [ItemGrant("ore5B", count: 2)], outputs: [ItemGrant("bar5B")],
                                               time: 1, station: "forge5B"))
        world.crafting.register(CraftingRecipe(id: "gild5B", inputs: [ItemGrant("bar5B")], outputs: [ItemGrant("ore5B")], currencies: ["guildMarks5B": 3]))
        let forge = world.spawn(Transform(position: world.get(Transform.self, for: player)!.position), CraftingStation(kind: "forge5B"))
        let before = world.inventoryWeight(of: player)
        world.grantItems([ItemGrant("ore5B", count: 4)], money: 0, currencies: ["valeTokens": 12], to: player)
        world.modify(Inventory.self, for: player) { $0.maxWeight = 200 }
        rig.hud.openCrafting(forge)
        let window = try #require(rig.hud.openWindow("crafting"))
        rig.refresh()
        #expect(rig.hud.values["currencyText"] == .string("Vale Tokens 12"))
        #expect(rig.hud.values["weightText"] == .string("\(GameplayHUD.weightText(before + 6)) / 200"))
        let crafting = try #require(rig.hud.values["crafting"])
        #expect(crafting.text("station") == "forge5B")
        let list = rig.widget("recipeList", in: window, as: HUDList.self)
        let smelt = try #require(list.items.firstIndex { $0.text("recipe") == "smelt5B" })
        let gild = try #require(list.items.firstIndex { $0.text("recipe") == "gild5B" })
        #expect(list.items[smelt].flag("can") && !list.items[gild].flag("can"))
        #expect(list.items[gild].text("reason").contains("Bar"), "\(list.items[gild])")
        click(rig.ui, try #require(list.cellForPin(smelt)).rect.center)
        #expect(world.craftingJob(of: player)?.recipe == "smelt5B")
        rig.refresh()
        #expect(rig.hud.values["crafting"]?.flag("crafting") == true)
        run(world, 1.2)
        rig.refresh()
        #expect(world.get(Inventory.self, for: player)?.count(of: "bar5B") == 1)
        #expect(rig.hud.values["crafting"]?.flag("crafting") == false)
    }

    @Test func dialogsAndRollPopupsAnswer() throws {
        let rig = Rig()
        var answer: String?
        rig.hud.prompt("Name your pet", placeholder: "Name") { answer = $0 }
        rig.refresh()
        let dialog = rig.widget("dialog", as: HUDDialog.self)
        dialog.textField.text = "Fluffy"
        dialog.press(UIBuildHUD.confirm)
        #expect(answer == "Fluffy")
        rig.refresh()
        #expect(!dialog.isEffectivelyVisible)
        // A roll popup's buttons send need / greed / pass with the roll.
        var events: [JSONValue] = []
        let view = UIBuildView(UIBuild(widgets: [UIBuildWidget(id: "rolls", type: .rollFrame, anchor: .top, event: "roll", bind: "rolls")]))
        view.onEvent = { if let value = $0.value { events.append(value) } }
        view.set("rolls", .array([.object(["roll": .int(7), "item": .string("greatAxe"), "name": .string("Great Axe"), "quality": .string("epic"),
                                           "remaining": .double(30), "timeout": .double(60), "canNeed": .bool(false)])]))
        let ui = context(view)
        draw(ui)
        let frame = try #require(view.widget("rolls") as? HUDRollFrame)
        let row = frame.frame
        // Need is off (a class that can't use it); greed answers.
        click(ui, Vec2(row.maxX - 3 * 56 - 4 + 26, row.y + 19))
        click(ui, Vec2(row.maxX - 2 * 56 - 4 + 26, row.y + 19))
        #expect(events.map { $0.text("action") } == ["greed"])
        #expect(events.first?.number("roll") == 7)
    }

    // MARK: Cooldown sweeps

    @Test func cooldownSweepsCoverTheRemainingShare() {
        let rect = UIRect(x: 10, y: 20, width: 40, height: 40)
        func area(_ remaining: Float) -> Float {
            HUDDraw.sweepTriangles(in: rect, remaining: remaining).reduce(0) { sum, t in
                let (a, b, c) = t
                return sum + abs((b.x - a.x) * (c.y - a.y) - (c.x - a.x) * (b.y - a.y)) / 2
            }
        }
        for remaining: Float in [1, 0.875, 0.75, 0.5, 0.3, 0.25, 0.1] {
            let expected = remaining * 1600
            // Exact at the corners' angles (multiples of 1/8 on a square), close elsewhere.
            #expect(abs(area(remaining) - expected) < 1600 * 0.08, "\(remaining): \(area(remaining)) vs \(expected)")
        }
        #expect(abs(area(0.5) - 800) < 0.5 && abs(area(0.25) - 400) < 0.5 && abs(area(1) - 1600) < 0.5)
        #expect(HUDDraw.sweepTriangles(in: rect, remaining: 0).isEmpty)
        // The sweep starts at 12 o'clock and runs clockwise: a quarter left covers the top-left quadrant.
        let quarter = HUDDraw.sweepTriangles(in: rect, remaining: 0.25)
        for (_, b, c) in quarter { #expect(b.x <= rect.center.x + 0.01 && c.y <= rect.center.y + 0.01 || b.y <= rect.center.y + 0.01) }
        // A slot on cooldown draws more than one that is ready.
        func items(cooldown: Double) -> Int {
            let view = UIBuildView(UIBuild(widgets: [UIBuildWidget(id: "bar", type: .actionBar, bind: "bar", slots: 1, cellSize: 40)]))
            var slot: [String: JSONValue] = ["ability": .string("x"), "name": .string("Fire Blast")]
            if cooldown > 0 { slot["cooldown"] = .double(cooldown); slot["cooldownDuration"] = .double(8) }
            view.set("bar", .array([.object(slot)]))
            return draw(context(view)).stats.items
        }
        #expect(items(cooldown: 3) > items(cooldown: 0) + 3)
    }

    // MARK: Lists

    @Test func aThousandRowListDrawsOnlyWhatIsInView() throws {
        let rows = (0..<1000).map { k in
            JSONValue.object(["text": .string("Line \(k): Frost Bolt hits Wolf for \(k)"), "category": .string(k % 3 == 0 ? "heal" : "damage")])
        }
        let view = UIBuildView(UIBuild(widgets: [UIBuildWidget(id: "log", type: .list, width: 400, height: 300, bind: "log", cellSize: 20,
                                                               filter: "{logFilter}", tableColumns: [UIBuildColumn(key: "text")], follow: true)]))
        view.set("log", .array(rows))
        let ui = context(view)
        draw(ui)
        let list = try #require(view.widget("log") as? HUDList)
        #expect(list.visibleIndices.count == 1000)
        #expect(list.drawnRows <= 16, "\(list.drawnRows) rows drawn")
        #expect(list.scrollOffset == Float(1000 * 20 - 300), "follow keeps the newest row in view")
        // Scrolling through it costs what 15 rows cost (debug build; generous bound for loaded machines).
        let scrollStart = Date()
        for k in 0..<100 {
            list.scroll(toRow: (k * 97) % 1000)
            draw(ui)
        }
        let scrollFrame = Date().timeIntervalSince(scrollStart) / 100
        #expect(list.drawnRows <= 16)
        // The work per frame doesn't grow with the rows: as many draw items as a 20-row list.
        let small = UIBuildView(UIBuild(widgets: [UIBuildWidget(id: "log", type: .list, width: 400, height: 300, bind: "log", cellSize: 20,
                                                                tableColumns: [UIBuildColumn(key: "text")])]))
        small.set("log", .array(Array(rows.prefix(20))))
        let smallItems = draw(context(small)).stats.items
        list.scroll(toRow: 500)
        let bigItems = draw(ui).stats.items
        #expect(abs(bigItems - smallItems) < smallItems / 5, "\(bigItems) vs \(smallItems) draw items")
        list.scroll(by: 1_000_000)
        // Appending keeps following (each frame sets the whole 1,000-row value, which is compared).
        var more = rows
        let start = Date()
        for k in 0..<100 {
            more.append(.object(["text": .string("New line \(k)"), "category": .string("damage")]))
            view.set("log", .array(more))
            draw(ui)
        }
        let perFrame = Date().timeIntervalSince(start) / 100
        print("MMOHud: 1,000-row list (debug): scroll + draw \(String(format: "%.3f", scrollFrame * 1000)) ms, append + set + draw \(String(format: "%.3f", perFrame * 1000)) ms per frame, \(list.drawnRows) rows drawn")
        #expect(list.scrollOffset == Float(1100 * 20 - 300))
        view.set("logFilter", "category:heal")
        draw(ui)
        #expect(list.visibleIndices.count == 334)
        view.set("logFilter", "category:damage line 99")
        draw(ui)
        #expect(list.visibleIndices.map { list.items[$0].text("text").lowercased() }.allSatisfy { $0.contains("line") && $0.contains("99") })
        #expect(list.visibleIndices.count < 100)
        // Scrolling with the wheel moves by rows and clamps.
        list.scroll(by: -1_000_000)
        #expect(list.scrollOffset == 0)
    }

    // MARK: Nameplates

    @Test func nameplatesAreCulledCappedAndCheap() throws {
        for count in [50, 200] {
            let rig = Rig(mobs: count)
            rig.hud.maxNameplates = 60
            rig.hud.nameplateRange = 120
            // One mob behind the camera gets no plate.
            rig.world.modify(Transform.self, for: rig.showcase.mobs[0]) { $0.position = Vec3(0, 0, -40) }
            rig.world.propagateTransforms()
            var seconds = 0.0
            for _ in 0..<30 {
                rig.hud.update(dt: 1.0 / 60)
                seconds += rig.hud.lastUpdateSeconds
            }
            let plates = try #require(rig.hud.values["nameplates"]?.arrayItems)
            #expect(plates.count == min(60, count + 3), "\(count) mobs: \(plates.count) plates")
            #expect(!plates.contains { $0["entity"] == .entity(rig.showcase.mobs[0]) })
            let distances = plates.compactMap { $0.number("distance") }
            #expect(distances == distances.sorted(by: >), "drawn far to near")
            #expect(plates.contains { $0.flag("targeted") && $0.text("name") == "Ogre Brute" })
            rig.ui.layoutIfNeeded()
            let start = Date()
            let list = draw(rig.ui)
            let paint = Date().timeIntervalSince(start)
            let widget = rig.widget("nameplates", as: HUDNameplates.self)
            print("MMOHud: \(count) mobs → \(plates.count) plates (cap 60): HUD update \(String(format: "%.3f", seconds / 30 * 1000)) ms, UI paint \(String(format: "%.3f", paint * 1000)) ms, \(list.stats.items) draw items, \(list.stats.batches) batches (debug build)")
            #expect(widget.drawnPlates == plates.count)
        }
    }

    // MARK: UI scale

    @Test func uiScaleScalesTheWholeHUD() {
        let rig = Rig()
        let before = rig.widget("playerFrame", as: HUDUnitFrame.self).frame
        rig.hud.uiScale = 1.25
        rig.hud.update(dt: 1.0 / 60)
        rig.ui.layoutIfNeeded()
        #expect(rig.hudView.layoutScale == 1.25)
        let after = rig.widget("playerFrame", as: HUDUnitFrame.self).frame
        #expect(abs(after.width - before.width * 1.25) < 1)
    }
}

private extension Vec2 {
    func with(y: Float) -> Vec2 { Vec2(x, y) }
}
