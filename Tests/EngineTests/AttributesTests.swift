import Foundation
import Testing
@testable import Engine
@testable import EngineCore
@testable import EngineScene
@testable import EngineAssets
@testable import EngineNet

/// Stats, modifiers, derived stats, resource pools and their replication (ACRO_NEEDS 7):
/// EngineScene/Gameplay/Attributes.swift, StatFormula.swift, EngineAssets/Assets/StatTable.swift.
@MainActor @Suite struct AttributesTests {
    init() { GameplayComponents.register() }

    func near(_ value: Float?, _ expected: Float) -> Bool { value.map { abs($0 - expected) < 1e-4 } ?? false }

    // MARK: Formulas

    func eval(_ text: String, base: Float = 0, _ stats: [String: Float] = [:]) throws -> Float {
        try StatFormula(text).evaluate(base: base) { stats[$0] ?? 0 }
    }

    @Test func formulaArithmeticPrecedenceAndFunctions() throws {
        #expect(try eval("1 + 2 * 3") == 7)
        #expect(try eval("(1 + 2) * 3") == 9)
        #expect(try eval("2 ^ 3 ^ 2") == 512, "right-associative")
        #expect(try eval("-2 ^ 2") == -4, "^ binds tighter than unary minus")
        #expect(try eval("10 - 4 - 3") == 3, "left-associative")
        #expect(try eval("7 % 4") == 3)
        #expect(try eval("strength * 2 + agility", ["strength": 14, "agility": 9]) == 37)
        #expect(try eval("base + level * 1.5", base: 10, ["level": 4]) == 16)
        #expect(try eval("[crit rating] / 45", ["crit rating": 90]) == 2)
        #expect(try eval("min(75, 5 + agility / 20)", ["agility": 2000]) == 75)
        #expect(try eval("max(1, 2, 3)") == 3)
        #expect(try eval("clamp(150, 0, 100)") == 100)
        #expect(try eval("floor(2.7) + ceil(2.1) + round(2.5) + abs(-1)") == 9)
        #expect(try eval("sqrt(16) + pow(2, 3) + lerp(0, 10, 0.25)") == 14.5)
        #expect(try eval("if(level >= 10, 50, 0)", ["level": 12]) == 50)
        #expect(try eval("if(level >= 10, 50, 0)", ["level": 3]) == 0)
        #expect(try eval("1 < 2 && 2 < 3 || 0") == 1)
        #expect(try eval("!0 + !5") == 1)
        #expect(try eval("1e2 + .5") == 100.5)
        #expect(try StatFormula("a.b + c_d * [e f]").references == ["a.b", "c_d", "e f"])
    }

    @Test func formulaIsSafe() throws {
        #expect(try eval("1 / 0") == 0, "division by zero gives 0")
        #expect(try eval("5 % 0") == 0)
        #expect(try eval("sqrt(-4)") == 0)
        #expect(try eval("10 ^ 100") == 0, "overflow gives 0, never inf")
        #expect(try eval("missing * 3") == 0, "unknown stats read 0")
        func error(_ text: String) -> StatFormulaError? {
            do { _ = try StatFormula(text); return nil } catch let e as StatFormulaError { return e } catch { return nil }
        }
        #expect(error("")?.message == "empty formula")
        #expect(error("1 +")?.message.contains("expected a number") == true)
        #expect(error("2 * (3 + 4")?.message == "expected ')'")
        #expect(error("strength $ 2")?.offset == 9)
        #expect(error("system(1)")?.message.contains("unknown function 'system'") == true)
        #expect(error("clamp(1, 2)")?.message.contains("clamp takes 3 arguments") == true)
        #expect(error("[oops")?.message.contains("closing ']'") == true)
        #expect(error("1 2")?.message.contains("unexpected") == true)
        #expect(error(String(repeating: "(", count: 100) + "1" + String(repeating: ")", count: 100))?.message.contains("nests deeper") == true)
        #expect(error(String(repeating: "1+", count: 1_100) + "1")?.message.contains("longer than") == true)
        #expect(error(Array(repeating: "1", count: 600).joined(separator: "+"))?.message.contains("parts") == true)
    }

    // MARK: Sheets and modifiers

    static let sheetDefinitions = [
        // Listed before what it reads: the sheet orders formulas after their inputs.
        StatDefinition(name: "attackPower", category: "offense", display: "Attack Power", formula: "strength * 2 + agility"),
        StatDefinition(name: "strength", base: 10, min: 0, category: "primary"),
        StatDefinition(name: "agility", base: 8, min: 0, category: "primary"),
        StatDefinition(name: "stamina", base: 10, min: 0),
        StatDefinition(name: "maxHealth", base: 50, min: 1, formula: "base + stamina * 10", visibility: .everyone),
        StatDefinition(name: "critChance", base: 5, min: 0, max: 75, formula: "base + agility / 20"),
        StatDefinition(name: "maxMana", formula: "intellect * 15", visibility: .everyone),
        StatDefinition(name: "intellect", base: 10),
        StatDefinition(name: "manaRegen", formula: "intellect / 2"),
    ]

    @Test func derivedStatsInDependencyOrder() {
        let sheet = StatSheet(Self.sheetDefinitions)
        #expect(sheet.warnings.isEmpty, "\(sheet.warnings)")
        #expect(sheet.order.firstIndex(of: "strength")! < sheet.order.firstIndex(of: "attackPower")!)
        #expect(sheet.order.firstIndex(of: "intellect")! < sheet.order.firstIndex(of: "maxMana")!)
        let values = sheet.evaluate(base: ["strength": 14], modifiers: [])
        #expect(values["attackPower"] == Float(14 * 2 + 8))
        #expect(values["maxHealth"] == 150)
        #expect(near(values["critChance"], 5.4))
        #expect(values["maxMana"] == 150)
    }

    @Test func cyclesUnknownStatsAndBadFormulasAreWarnings() {
        let sheet = StatSheet([
            StatDefinition(name: "a", base: 1, formula: "b + 1"),
            StatDefinition(name: "b", base: 2, formula: "c * 2"),
            StatDefinition(name: "c", base: 3, formula: "a - 1"),
            StatDefinition(name: "d", base: 4, formula: "a + c"),        // reads the cycle: still evaluated after it
            StatDefinition(name: "self", base: 5, formula: "self * 2"),
            StatDefinition(name: "typo", formula: "strenght * 2"),
            StatDefinition(name: "broken", base: 7, formula: "2 *"),
            StatDefinition(name: "a", base: 99),
            StatDefinition(name: "range", base: 1, min: 5, max: 2),
        ])
        let w = sheet.warnings
        #expect(w.contains { $0.contains("'a' → 'b' → 'c' → 'a' form a cycle") }, "\(w)")
        #expect(w.contains { $0.contains("'self': its formula reads itself") })
        #expect(w.contains { $0.contains("reads 'strenght', which isn't a stat") })
        #expect(w.contains { $0.contains("'broken': formula '2 *' doesn't parse") })
        #expect(w.contains { $0.contains("'a' is defined twice") })
        #expect(w.contains { $0.contains("min 5 is above max 2") })
        let values = sheet.evaluate(base: [:], modifiers: [])
        #expect(values["a"] == 1 && values["b"] == 2 && values["c"] == 3, "cycle members use their base")
        #expect(values["d"] == 4, "a + c")
        #expect(values["self"] == 5)
        #expect(values["broken"] == 7)
        #expect(values["typo"] == 0)
    }

    @Test func modifierOrderPriorityAndClamp() {
        let sheet = StatSheet([StatDefinition(name: "power", base: 100, min: 0, max: 1000)])
        func value(_ mods: [StatModifier]) -> Float { sheet.evaluate(base: [:], modifiers: mods)["power"]! }
        #expect(value([.add("power", 20, source: "a"), .add("power", -5, source: "b")]) == 115)
        #expect(value([.percent("power", 10, source: "a"), .percent("power", 20, source: "b")]) == 130, "percents sum")
        #expect(value([.multiply("power", 1.5, source: "a"), .multiply("power", 2, source: "b")]) == 300, "multipliers multiply")
        // (100 + 20) × 1.5 × 2 = 360: add, then percent, then multiply, whatever the order added.
        #expect(value([.multiply("power", 2, source: "c"), .percent("power", 50, source: "b"), .add("power", 20, source: "a")]) == 360)
        // The highest-priority override wins; on a tie, the last added.
        let overrides: [StatModifier] = [.add("power", 50, source: "x"), .override("power", 7, source: "low", priority: 1),
                                         .override("power", 9, source: "high", priority: 5), .override("power", 11, source: "tie", priority: 5)]
        #expect(value(overrides) == 11)
        #expect(value([.add("power", 5000, source: "huge")]) == 1000, "clamped to max")
        #expect(value([.multiply("power", -1, source: "neg")]) == 0, "clamped to min")

        let b = sheet.breakdown(of: "power", base: ["power": 80], modifiers: [.add("power", 20, source: "item:sword", label: "Sword"),
                                                                              .percent("power", 50, source: "aura:rage"),
                                                                              .multiply("power", 2, source: "talent")],
                                values: [:])
        #expect(b.value == 300)
        #expect(b.lines == ["Base 80", "+20 Sword", "+50% aura:rage", "×2 talent", "= 300"])
    }

    // MARK: Attributes on entities

    func makeEntity(_ world: World, pools: [ResourcePool] = [], health: Bool = false) -> Entity {
        world.attributeState.tableSheet = { $0 == "stats.table" ? StatSheet(Self.sheetDefinitions) : nil }
        let e = world.spawn(Attributes(table: "stats.table", pools: pools, healthMaxStat: health ? "maxHealth" : ""))
        if health { world.add(Health(max: 100), to: e) }
        world.refreshAttributes(e)
        return e
    }

    @Test func equipAndBuffChangeDerivedStatsAndRemoveBySource() {
        let world = World()
        let hero = makeEntity(world)
        #expect(world.stat("attackPower", of: hero) == 28)
        // Equip: the item's modifiers. Buff: an aura's.
        world.addModifiers([.add("strength", 10, source: "item:sword"), .add("attackPower", 15, source: "item:sword")], to: hero)
        #expect(world.stat("strength", of: hero) == 20)
        #expect(world.stat("attackPower", of: hero) == Float(20 * 2 + 8 + 15))
        world.addModifier(.percent("strength", 50, source: "aura:might"), to: hero)
        #expect(world.stat("strength", of: hero) == 30)
        #expect(world.stat("attackPower", of: hero) == Float(30 * 2 + 8 + 15))
        #expect(world.get(Attributes.self, for: hero)?.sources == ["item:sword", "aura:might"])
        // Unequip: (10 + 0) × 1.5.
        #expect(world.removeModifiers(source: "item:sword", from: hero) == 2)
        #expect(world.stat("strength", of: hero) == 15)
        #expect(world.stat("attackPower", of: hero) == Float(15 * 2 + 8))
        #expect(world.removeModifiers(source: "aura:might", from: hero) == 1)
        #expect(world.stat("attackPower", of: hero) == 28)
        world.setBaseStat("strength", to: 12, on: hero)
        #expect(world.stat("attackPower", of: hero) == 32)
        let tooltip = world.statBreakdown("attackPower", of: hero)
        #expect(tooltip?.lines == ["Base 0", "Formula strength * 2 + agility = 32", "= 32"])
        // A modifier on a stat that doesn't exist is a warning.
        world.addModifier(.add("strenght", 1, source: "typo"), to: hero)
        #expect(world.attributeWarnings(of: hero).contains { $0.contains("'strenght', which isn't in the stat table") })
    }

    @Test func poolsSpendGainAndRegen() {
        let world = World()
        let mage = makeEntity(world, pools: [
            ResourcePool(name: "mana", maxStat: "maxMana", regen: [ResourceRegen(amountStat: "manaRegen", when: .outOfCombat, delay: 2)]),
            ResourcePool(name: "rage", current: 0, max: 100, regen: [ResourceRegen(amount: 10, toward: 0, when: .outOfCombat)]),
            ResourcePool(name: "runes", current: 6, max: 6, regen: [ResourceRegen(amount: 1, interval: 10)]),
            ResourcePool(name: "energy", current: 0, max: 100, regen: [ResourceRegen(amount: 10, percentOfMax: true)]),
        ])
        var a = world.get(Attributes.self, for: mage)!
        #expect(a.pool("mana")?.max == 150 && a.pool("mana")?.current == 150, "a full pool follows its max stat")
        // Spending fails cleanly when there isn't enough.
        #expect(!world.spend(200, of: "mana", from: mage))
        #expect(world.get(Attributes.self, for: mage)?.pool("mana")?.current == 150)
        #expect(!world.spend(1, of: "nothing", from: mage))
        #expect(world.spend(100, of: "mana", from: mage))
        #expect(world.gain(30, of: "rage", to: mage) == 30)
        #expect(world.gain(500, of: "rage", to: mage) == 70, "gain stops at max")
        #expect(world.spend(6, of: "runes", from: mage))

        // 1 s: mana waits for its 2 s delay; rage decays 10/s out of combat; energy +10%/s.
        world.updateAttributes(dt: 1)
        a = world.get(Attributes.self, for: mage)!
        #expect(a.pool("mana")?.current == 50)
        #expect(a.pool("rage")?.current == 90)
        #expect(a.pool("energy")?.current == 10)
        #expect(a.pool("runes")?.current == 0)
        // 2 more s: mana regens 5/s (intellect / 2) for the last of them.
        world.updateAttributes(dt: 1)
        world.updateAttributes(dt: 1)
        a = world.get(Attributes.self, for: mage)!
        #expect(a.pool("mana")?.current == 55)
        // In combat: mana and rage stop; a rune comes back every 10 s (discrete).
        world.modifyAttributes(mage) { $0.inCombat = true }
        for _ in 0..<7 { world.updateAttributes(dt: 1) }
        a = world.get(Attributes.self, for: mage)!
        #expect(a.pool("mana")?.current == 55 && a.pool("rage")?.current == 70)
        #expect(a.pool("runes")?.current == 1)
        // Intellect up: max mana grows; a pool that isn't full keeps its amount.
        world.addModifier(.add("intellect", 10, source: "item:staff"), to: mage)
        a = world.get(Attributes.self, for: mage)!
        #expect(a.pool("mana")?.max == 300 && a.pool("mana")?.current == 55)
        // Everyone sees the pools and stats marked so.
        let visible = world.get(VisibleStats.self, for: mage)
        #expect(visible?.pools["mana"] == PoolValue(current: 55, max: 300))
        #expect(visible?.values.keys.sorted() == ["maxHealth", "maxMana"])
    }

    @Test func idlePoolsDontChangeTheComponent() {
        let world = World()
        let e = makeEntity(world, pools: [
            ResourcePool(name: "mana", maxStat: "maxMana", regen: [ResourceRegen(amountStat: "manaRegen", delay: 5)]),
            ResourcePool(name: "rage", current: 0, regen: [ResourceRegen(amount: 2, toward: 0)]),
            ResourcePool(name: "runes", max: 6, regen: [ResourceRegen(amount: 1, interval: 10)]),
        ])
        world.updateAttributes(dt: 0.5)
        let settled = world.get(Attributes.self, for: e)
        for _ in 0..<30 { world.updateAttributes(dt: 0.5) }
        #expect(world.get(Attributes.self, for: e) == settled, "full or decayed pools leave Attributes as it is (nothing to replicate)")
        // After a spend the delay counts up to 5 s, mana refills, and it settles again.
        #expect(world.spend(50, of: "mana", from: e))
        for _ in 0..<40 { world.updateAttributes(dt: 0.5) }
        let refilled = world.get(Attributes.self, for: e)
        #expect(refilled?.pool("mana")?.current == 150)
        world.updateAttributes(dt: 0.5)
        #expect(world.get(Attributes.self, for: e) == refilled)
    }

    @Test func healthReadsItsMaxAndResistancesFromStats() {
        let world = World()
        let knight = makeEntity(world, health: true)
        #expect(world.get(Health.self, for: knight)?.max == 150)
        #expect(world.get(Health.self, for: knight)?.current == 150, "a full Health stays full")
        world.applyDamage(50, to: knight)
        world.addModifier(.add("stamina", 5, source: "item:shield"), to: knight)
        #expect(world.get(Health.self, for: knight)?.max == 200)
        #expect(world.get(Health.self, for: knight)?.current == 100, "a hurt Health keeps its amount")
        world.removeModifiers(source: "item:shield", from: knight)
        world.modifyAttributes(knight) {
            $0.stats = [StatDefinition(name: "fireTaken", base: 0.5)]
            $0.resistanceStats = ["fire": "fireTaken"]
        }
        #expect(world.get(Health.self, for: knight)?.max == 150)
        #expect(world.applyDamage(20, to: knight, type: "fire")?.damage == 10)
        // Health without Attributes is unchanged.
        let barrel = world.spawn(Health(max: 30))
        world.updateAttributes(dt: 1)
        #expect(world.get(Health.self, for: barrel) == Health(max: 30))
    }

    @Test func missingTableKeepsValues() {
        let world = World()
        var a = Attributes(table: "gone.table")
        a.values = ["strength": 42]
        let e = world.spawn(a)
        world.updateAttributes(dt: 1)
        #expect(world.stat("strength", of: e) == 42, "a client without the table keeps the server's values")
        #expect(world.attributeWarnings(of: e).first?.contains("can't be read") == true)
    }

    // MARK: Stat tables

    @Test func starterStatTableIsValidAndEvaluates() throws {
        let table = DataTable.starterStatTable
        #expect(table.isStatTable)
        #expect(table.validate().isEmpty, "\(table.validate())")
        let decoded = try AssetJSON.decoder().decode(DataTable.self, from: table.fileData())
        let sheet = decoded.statSheet
        let critChance = try #require(sheet.definition("critChance"))
        #expect(critChance.min == 0 && critChance.max == 75 && critChance.display == "Critical Strike %" && critChance.category == "offense")
        #expect(sheet.definition("strength")?.max == nil, "an empty max cell is no limit")
        #expect(sheet.definition("maxHealth")?.visibility == .everyone)
        let values = sheet.evaluate(base: ["level": 10], modifiers: [])
        #expect(values["maxHealth"] == Float(50 + 100 + 50))
        #expect(values["attackPower"] == 30)
        #expect(values["fireDamageTaken"] == 1)

        var broken = table
        broken.rows.append(DataTableRow(id: "loop", values: ["formula": .string("loop + 1")]))
        broken.rows.append(DataTableRow(id: "bad", values: ["formula": .string("strength *"), "visibility": .string("guild")]))
        let issues = broken.validate().map(\.description)
        #expect(issues.contains { $0.contains("'loop': its formula reads itself") }, "\(issues)")
        #expect(issues.contains { $0.contains("'bad': formula 'strength *' doesn't parse") })
        #expect(issues.contains { $0.contains("'guild'") })
        #expect(!DataTable.starter.isStatTable)
    }

    // MARK: Replication

    @Test func audiences() {
        #expect(Replicated.audience(ofComponent: Attributes.componentName) == .owner)
        #expect(Replicated.audience(ofComponent: VisibleStats.componentName) == .everyone)
        #expect(Replicated.audience(ofComponent: Transform.componentName) == .everyone)
    }

    /// The ACRO_NEEDS 7 "done when": equipping an item and gaining a buff change derived stats,
    /// and the client sees the same values (server-authoritative, through `Replicated`).
    @Test func serverAndClientAgreeAfterEquipBuffAndUnequip() throws {
        let network = LoopbackNetwork(conditions: LinkConditions(latency: 0.05, jitter: 0.02, loss: 0.05, duplicate: 0.02), seed: 7)
        let serverWorld = World(), clientWorld = World()
        // Only the server reads the stat table; the client shows what it is sent.
        serverWorld.attributeState.tableSheet = { $0 == "stats.table" ? StatSheet(Self.sheetDefinitions) : nil }
        serverWorld.addSystem("attributes") { $0.updateAttributes() }
        let serverEnd = network.makeEndpoint(), clientEnd = network.makeEndpoint()
        let server = NetServer(world: serverWorld, transport: serverEnd, security: .insecureDevelopment, secret: 9)
        let client = NetClient(world: clientWorld, transport: clientEnd, server: serverEnd.id, security: .insecureDevelopment, salt: 3)

        let hero = serverWorld.spawn(Transform(), Health(max: 100),
                                     Attributes(table: "stats.table",
                                                pools: [ResourcePool(name: "mana", maxStat: "maxMana",
                                                                     regen: [ResourceRegen(amountStat: "manaRegen", when: .outOfCombat)])],
                                                healthMaxStat: "maxHealth"),
                                     Replicated(components: [Transform.componentName, Health.componentName, Attributes.componentName,
                                                             VisibleStats.componentName]))
        serverWorld.ensureID(of: hero)
        let heroID = try #require(serverWorld.id(of: hero))
        // The client's hero: its owner-only Attributes go to it (and to no other client).
        server.owners[hero] = NetClientID(1)

        var time = 0.0
        func run(_ seconds: Double, _ body: () -> Void = {}) {
            let dt = 1.0 / 60.0
            for _ in 0..<Int((seconds / dt).rounded()) {
                body()
                network.now = time
                serverWorld.update(dt: dt)
                server.update(time: time)
                client.update(dt: dt)
                time += dt
            }
        }
        func clientHero() -> Entity? { clientWorld.entities.first { clientWorld.id(of: $0) == heroID } }
        func expectAgreement(_ label: String) throws {
            let replica = try #require(clientHero(), "\(label): the client has the hero")
            let s = try #require(serverWorld.get(Attributes.self, for: hero))
            let c = try #require(clientWorld.get(Attributes.self, for: replica))
            #expect(c.values == s.values, "\(label): derived values agree")
            #expect(c.modifiers == s.modifiers, "\(label): modifiers agree (tooltips on the owner)")
            #expect(clientWorld.get(VisibleStats.self, for: replica) == serverWorld.get(VisibleStats.self, for: hero), "\(label)")
            #expect(clientWorld.get(Health.self, for: replica)?.max == serverWorld.get(Health.self, for: hero)?.max, "\(label)")
        }

        run(1.5)
        try expectAgreement("joined")
        #expect(clientWorld.get(Attributes.self, for: clientHero()!)?.values["attackPower"] == 28)

        // Two sources: an item (equip) and an aura (buff).
        serverWorld.addModifiers([.add("strength", 10, source: "item:sword"), .add("intellect", 4, source: "item:sword")], to: hero)
        serverWorld.addModifiers([.percent("attackPower", 20, source: "aura:battleShout"), .add("stamina", 5, source: "aura:battleShout")], to: hero)
        run(1.5)
        try expectAgreement("equipped and buffed")
        let buffed = try #require(clientWorld.get(Attributes.self, for: clientHero()!))
        #expect(near(buffed.values["attackPower"], 48 * 1.2))
        #expect(buffed.values["maxHealth"] == 200 && buffed.values["maxMana"] == 210)
        #expect(clientWorld.get(Health.self, for: clientHero()!)?.max == 200)
        #expect(clientWorld.get(VisibleStats.self, for: clientHero()!)?.pools["mana"]?.max == 210)

        // One removed: unequip the item, the buff stays.
        #expect(serverWorld.removeModifiers(source: "item:sword", from: hero) == 2)
        run(1.5)
        try expectAgreement("unequipped")
        let after = try #require(clientWorld.get(Attributes.self, for: clientHero()!))
        #expect(near(after.values["attackPower"], 28 * 1.2))
        #expect(after.values["maxMana"] == 150)
        #expect(after.sources == ["aura:battleShout"])

        // Spending on the server shows on the client.
        #expect(serverWorld.spend(100, of: "mana", from: hero))
        serverWorld.modifyAttributes(hero) { $0.inCombat = true }
        run(1)
        try expectAgreement("spent")
        #expect(clientWorld.get(VisibleStats.self, for: clientHero()!)?.pools["mana"]?.current == 50)
        #expect(network.stats.dropped > 0)

        // What the owner's sheet costs on the wire (keyed binary encoding).
        let bytes = try NetComponentCoder.encode(serverWorld.get(Attributes.self, for: hero)!).count
        let visibleBytes = try NetComponentCoder.encode(serverWorld.get(VisibleStats.self, for: hero)!).count
        print("Attributes: \(bytes) bytes, VisibleStats: \(visibleBytes) bytes")
        #expect(bytes < 2_000)
    }
}
