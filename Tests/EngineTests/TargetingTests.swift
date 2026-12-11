import Foundation
import Testing
@testable import Engine
@testable import EngineViewport
@testable import EngineKit
@testable import EngineGameUI
@testable import EngineCore
@testable import EngineScene
@testable import EngineAssets
@testable import EnginePhysics

/// Targeting, threat tables and combat state (ACRO_NEEDS 9, "done when": a tank holds threat over
/// a DPS on a mob, a taunt works, tab cycles sensibly through a pack). EngineScene/Gameplay/Targeting.
@MainActor @Suite struct TargetingTests {
    init() { GameplayComponents.register() }

    static let strike = AbilityDefinition(name: "Strike", gcdCategory: "none", range: 5, effects: [.damage(100)])
    static let fireball = AbilityDefinition(name: "Fireball", school: "fire", gcdCategory: "none", range: 40, effects: [.damage(100)])
    static let taunt = AbilityDefinition(name: "Taunt", cooldown: 8, gcdCategory: "none", range: 30,
                                         effects: [AbilityEffect(type: .taunt, duration: 3)])
    static let heal = AbilityDefinition(name: "Heal", school: "holy", gcdCategory: "none", range: 40, targeting: AbilityTargeting(type: .friendlyUnit),
                                        effects: [.heal(200)])
    static let fade = AbilityDefinition(name: "Fade", school: "shadow", gcdCategory: "none", range: 40, effects: [AbilityEffect(type: .threat, percent: -50)])
    static let feign = AbilityDefinition(name: "Feign Death", gcdCategory: "none", range: 40, effects: [AbilityEffect(type: .threat, percent: -100)])
    static let charge = AbilityDefinition(name: "Charge", gcdCategory: "none", range: 25,
                                          requirements: [AbilityRequirement(combat: .out)], effects: [.damage(1)])

    /// A world with the attributes, abilities and targeting systems: a tank in melee range of a
    /// mob, a DPS 20 m away and a healer.
    @MainActor final class Arena {
        let world = World()
        let tank: Entity
        let dps: Entity
        let healer: Entity
        let mob: Entity

        @MainActor init() {
            world.addSystem("attributes") { $0.updateAttributes() }
            world.addSystem("abilities") { $0.updateAbilities() }
            world.addSystem("targeting") { $0.updateTargeting() }
            for (key, ability) in [("Strike", TargetingTests.strike), ("Fireball", TargetingTests.fireball), ("Taunt", TargetingTests.taunt),
                                   ("Heal", TargetingTests.heal), ("Fade", TargetingTests.fade), ("FeignDeath", TargetingTests.feign),
                                   ("Charge", TargetingTests.charge)] {
                world.abilities.register(ability, as: key)
            }
            tank = world.spawn(Transform(position: Vec3(0, 0, 8)), Name("Tank"), Health(max: 1000, team: "players"),
                               Attributes(pools: [ResourcePool(name: "rage", current: 0, max: 100, regen: [ResourceRegen(amount: 5, toward: 0, when: .outOfCombat)])]))
            dps = world.spawn(Transform(position: Vec3(0, 0, -10)), Name("Mage"), Health(max: 500, team: "players"), Attributes())
            healer = world.spawn(Transform(position: Vec3(3, 0, -10)), Name("Priest"), Health(max: 500, team: "players"), Attributes())
            mob = world.spawn(Transform(position: Vec3(0, 0, 10)), Name("Ogre"), Health(max: 100_000, team: "mobs"), Threat(), Target())
            for e in [tank, dps, healer, mob] { world.ensureID(of: e) }
        }

        @MainActor func run(_ seconds: Double, dt: Double = 1.0 / 60.0, _ body: () -> Void = {}) {
            for _ in 0..<Int((seconds / dt).rounded()) {
                body()
                world.update(dt: dt)
            }
        }

        @MainActor func cast(_ ability: String, by caster: Entity, at target: Entity) {
            let result = world.cast(ability, by: caster, target: target)
            #expect(result.succeeded, "\(ability): \(result.message)")
        }
    }

    // MARK: Threat ("done when")

    @Test func aTankInStanceHoldsThreatOverADPSAndTheMobTargetsIt() throws {
        let arena = Arena()
        let world = arena.world
        // Defensive stance: +100% threat through a modifier on the `threat` stat (no stat table needed).
        world.addModifier(.multiply("threat", 2, source: "aura:defensiveStance", label: "Defensive Stance"), to: arena.tank)
        #expect(world.threatMultiplier(of: arena.tank) == 2 && world.threatMultiplier(of: arena.dps) == 1)

        // The tank opens, then both hit as fast: the DPS hits harder (150 to the tank's 100).
        arena.cast("Strike", by: arena.tank, at: arena.mob)
        arena.run(0.1)
        #expect(world.threatVictim(of: arena.mob) == arena.tank)
        #expect(world.target(of: arena.mob) == arena.tank, "the mob targets its victim (Target replicates)")
        for _ in 0..<10 {
            arena.cast("Strike", by: arena.tank, at: arena.mob)
            arena.cast("Fireball", by: arena.dps, at: arena.mob)
            world.applyDamage(50, to: arena.mob, from: arena.dps)   // a wand hit from game code: threat through the hit log
            arena.run(0.2)
        }
        let list = world.threatList(of: arena.mob)
        #expect(list.map(\.unit) == [arena.tank, arena.dps])
        #expect(world.threat(of: arena.tank, on: arena.mob) == Float(11 * 100 * 2), "11 strikes × 100 × 2")
        #expect(world.threat(of: arena.dps, on: arena.mob) == Float(10 * 150), "10 × (fireball 100 + wand 50)")
        #expect(world.threatVictim(of: arena.mob) == arena.tank, "2200 vs 1500: the tank holds")
        #expect(world.targetOfTarget(of: arena.dps) == nil, "the DPS has no target selected yet")
        world.setTarget(arena.mob, for: arena.dps)
        #expect(world.targetOfTarget(of: arena.dps) == arena.tank, "target of target: the mob's victim")

        // The pull-over rule: from range the DPS needs more than 130% of the tank's threat.
        world.addThreat(2200 * 1.3 - 1500 - 0.01, from: arena.dps, on: arena.mob)    // just under 130%
        arena.run(0.1)
        #expect(world.threatVictim(of: arena.mob) == arena.tank, "130% from range doesn't pull")
        world.addThreat(1, from: arena.dps, on: arena.mob)
        arena.run(0.1)
        #expect(world.threatVictim(of: arena.mob) == arena.dps, "over 130% from range pulls")
        #expect(world.target(of: arena.mob) == arena.dps)

        // In melee range 110% is enough: the tank (now second) only needs 110% of the DPS's threat.
        let dpsThreat = try #require(world.threat(of: arena.dps, on: arena.mob))
        world.changeThreat(of: arena.tank, on: arena.mob, add: dpsThreat * 1.1 - 2200 - 0.01)   // just under 110%
        arena.run(0.1)
        #expect(world.threatVictim(of: arena.mob) == arena.dps, "110% in melee doesn't pull")
        world.addThreat(1, from: arena.tank, on: arena.mob)
        arena.run(0.1)
        #expect(world.threatVictim(of: arena.mob) == arena.tank, "over 110% in melee pulls")
        #expect(world.abilities.log.contains { $0.kind == .threat && $0.source == arena.tank })
    }

    @Test func aTauntTakesTheTopAndFixatesForItsDuration() throws {
        let arena = Arena()
        let world = arena.world
        arena.cast("Strike", by: arena.tank, at: arena.mob)
        arena.run(0.05)
        world.addThreat(1000, from: arena.dps, on: arena.mob)
        arena.run(0.05)
        #expect(world.threatVictim(of: arena.mob) == arena.dps, "the DPS ripped aggro")

        arena.cast("Taunt", by: arena.tank, at: arena.mob)
        arena.run(0.05)
        #expect(world.threatVictim(of: arena.mob) == arena.tank, "taunted")
        #expect(world.target(of: arena.mob) == arena.tank)
        #expect(world.threat(of: arena.tank, on: arena.mob) == world.threat(of: arena.dps, on: arena.mob), "taunt sets threat to the top")
        #expect(world.tauntedBy(arena.mob) == arena.tank)
        #expect(try #require(world.threatTable(of: arena.mob)?.fixate).remaining > 2.9)

        // Fixated: the DPS can't pull even at double the tank's threat while it lasts.
        world.addThreat(1100, from: arena.dps, on: arena.mob)
        arena.run(2.5)
        #expect(world.threatVictim(of: arena.mob) == arena.tank, "fixated for 3 s")
        arena.run(0.6)
        #expect(world.threatTable(of: arena.mob)?.fixate == nil, "the fixate ran out")
        #expect(world.threatVictim(of: arena.mob) == arena.dps, "then threat decides again: 2100 vs 1100")

        // A behavior tree NPC chases its victim (and goes back to its own target after the fight).
        let home = world.spawn(Transform(), Name("Home"))
        world.add(BehaviorTreeRunner(tree: "", target: EntityRef(world.ensureID(of: home))), to: arena.mob)
        world.steerBehaviorTreesByThreat()
        #expect(world.resolve(world.get(BehaviorTreeRunner.self, for: arena.mob)!.target) == arena.dps)
        world.clearThreat(of: arena.mob)
        arena.run(0.05)
        world.steerBehaviorTreesByThreat()
        #expect(world.resolve(world.get(BehaviorTreeRunner.self, for: arena.mob)!.target) == home)
        #expect(world.target(of: arena.mob) == nil, "the threat-driven target is cleared when the table goes")
    }

    @Test func healingThreatSplitsAcrossTheEnemiesAndThreatEffectsLowerIt() throws {
        let arena = Arena()
        let world = arena.world
        let mob2 = world.spawn(Transform(position: Vec3(2, 0, 10)), Name("Ogre 2"), Health(max: 100_000, team: "mobs"), Threat())
        arena.cast("Strike", by: arena.tank, at: arena.mob)
        arena.cast("Strike", by: arena.tank, at: mob2)
        world.applyDamage(300, to: arena.tank, from: arena.mob)
        arena.run(0.05)
        arena.cast("Heal", by: arena.healer, at: arena.tank)
        arena.run(0.05)
        // 200 healed × 0.5, split across the two mobs fighting the tank.
        #expect(world.threat(of: arena.healer, on: arena.mob) == 50)
        #expect(world.threat(of: arena.healer, on: mob2) == 50)
        #expect(world.isInCombat(arena.healer))
        // Overhealing makes no threat.
        arena.cast("Heal", by: arena.healer, at: arena.tank)
        arena.run(0.05)
        #expect(world.threat(of: arena.healer, on: arena.mob) == 75, "100 effective of 200: 25 more on each")

        // Fade halves it; Feign Death drops off the table (and out of combat when it was the last).
        arena.cast("Fade", by: arena.healer, at: arena.mob)
        arena.run(0.05)
        #expect(world.threat(of: arena.healer, on: arena.mob) == 37.5)
        arena.cast("FeignDeath", by: arena.healer, at: arena.mob)
        arena.cast("FeignDeath", by: arena.healer, at: mob2)
        arena.run(0.05)
        #expect(world.threat(of: arena.healer, on: arena.mob) == nil && world.threatTables(containing: arena.healer).isEmpty)
        #expect(!world.isInCombat(arena.healer), "dropped from every table")
        #expect(world.isInCombat(arena.tank))
    }

    // MARK: Combat state

    @Test func combatStartsWithHostileActionsAndEndsWhenTablesDropOrTheTimerRunsOut() throws {
        let arena = Arena()
        let world = arena.world
        #expect(!world.isInCombat(arena.tank) && !world.isInCombat(arena.mob))
        #expect(world.cast("Charge", by: arena.tank, target: arena.mob).succeeded, "out of combat: Charge works")
        arena.run(0.05)
        #expect(world.isInCombat(arena.tank) && world.isInCombat(arena.mob))
        #expect(world.get(Attributes.self, for: arena.tank)?.inCombat == true, "drives Attributes.inCombat (regen rules)")
        #expect(world.cast("Charge", by: arena.tank, target: arena.mob).failure == .requirementNotMet, "in combat: Charge is refused")
        let log = world.abilities.log
        #expect(log.contains { $0.kind == .enterCombat && $0.target == arena.tank })
        #expect(log.contains { $0.kind == .enterCombat && $0.target == arena.mob })

        // Rage decays only out of combat.
        world.modifyAttributes(arena.tank) { $0.pools[0].current = 50 }
        arena.run(1)
        #expect(world.get(Attributes.self, for: arena.tank)?.pool("rage")?.current == 50)

        // The mob dies: the table goes, and everyone on it leaves combat at once.
        world.applyDamage(1_000_000, to: arena.mob, from: arena.tank)
        arena.run(0.05)
        #expect(!world.isInCombat(arena.tank), "killing the last enemy leaves combat at once")
        #expect(world.get(Attributes.self, for: arena.tank)?.inCombat == false)
        #expect(world.abilities.log.contains { $0.kind == .leaveCombat && $0.target == arena.tank })
        arena.run(1)
        #expect((world.get(Attributes.self, for: arena.tank)?.pool("rage")?.current ?? 50) < 50, "rage decays out of combat")

        // Players fighting players (no threat tables): 5 s after the last hostile action.
        let rogue = world.spawn(Transform(position: Vec3(0, 0, 9)), Name("Rogue"), Health(max: 500, team: "horde"))
        world.applyDamage(10, to: rogue, from: arena.tank)
        arena.run(0.05)
        #expect(world.isInCombat(arena.tank) && world.isInCombat(rogue))
        arena.run(4.8)
        #expect(world.isInCombat(arena.tank))
        arena.run(0.3)
        #expect(!world.isInCombat(arena.tank) && !world.isInCombat(rogue))
    }

    @Test func petsAttackTheOwnersSelectedTargetInCombat() throws {
        let arena = Arena()
        let world = arena.world
        let wolf = world.spawn(Transform(position: Vec3(1, 0, -10)), Name("Wolf"), Health(max: 100, team: "players"),
                               Pet(owner: EntityRef(world.ensureID(of: arena.dps)), settings: PetSettings(mode: .assist)))
        let mob2 = world.spawn(Transform(position: Vec3(-2, 0, 10)), Name("Ogre 2"), Health(max: 1000, team: "mobs"), Threat())
        world.setTarget(mob2, for: arena.dps)
        #expect(world.petTarget(wolf) == nil, "selecting isn't attacking: out of combat the pet stays")
        arena.cast("Fireball", by: arena.dps, at: arena.mob)
        arena.run(0.05)
        #expect(world.isInCombat(arena.dps))
        #expect(world.petTarget(wolf) == mob2, "in combat the pet attacks the owner's selected target, not the last unit cast at")
    }

    // MARK: Tab targeting ("done when")

    @Test func tabCyclesThroughAPackNearestFirstWithoutRepeats() throws {
        let world = World()
        world.addSystem("targeting") { $0.updateTargeting() }
        let player = world.spawn(Transform(), Name("Hunter"), Health(max: 100, team: "players"))
        func unit(_ name: String, _ p: Vec3, team: String = "wolves", dead: Bool = false) -> Entity {
            world.spawn(Transform(position: p), Name(name), Health(max: 100, current: dead ? 0 : 100, team: team))
        }
        // A pack in front at 8, 10, 12 and 15 m (one off to the side), plus what tab must skip.
        let a = unit("Wolf A", Vec3(0, 0, 10)), b = unit("Wolf B", Vec3(3, 0, 12)), c = unit("Wolf C", Vec3(-1, 0, 8))
        let d = unit("Wolf D", Vec3(-6, 0, 15))
        _ = unit("Behind", Vec3(0, 0, -6))
        _ = unit("Friend", Vec3(0, 0, 5), team: "players")
        _ = unit("Corpse", Vec3(0, 0, 4), dead: true)
        _ = unit("Far", Vec3(0, 0, 60))
        let hidden = unit("Hidden", Vec3(8, 0, 6))
        // Line of sight through physics: a wall hides one wolf.
        let physics = PhysicsWorld()
        physics.addBody(BodyDescriptor(motion: .static, pose: Pose(position: Vec3(5, 1, 5)), shape: .box(Vec3(0.5, 3, 2))))
        world.useLineOfSight { physics }
        #expect(!world.hasLineOfSight(player, hidden) && world.hasLineOfSight(player, a))

        let eye = Vec3(0, 3, -4), forward = Vec3(0, -0.3, 1)   // a third-person camera behind the player
        let candidates = world.tabTargetCandidates(for: player, eye: eye, forward: forward)
        #expect(candidates.map(\.unit) == [c, a, b, d], "nearest and most centered first: \(candidates.map { world.abilityDisplayName($0.unit) })")
        var picked: [Entity] = []
        for _ in 0..<4 {
            picked.append(try #require(world.tabTarget(for: player, eye: eye, forward: forward)))
            world.update(dt: 0.5)
        }
        #expect(picked == [c, a, b, d], "each wolf once")
        #expect(world.target(of: player) == d)
        #expect(world.tabTarget(for: player, eye: eye, forward: forward) == c, "then around again from the best")

        // The pack moves (B comes closest): the cycle still visits each once.
        world.modify(Transform.self, for: b) { $0.position = Vec3(0.5, 0, 6) }
        let next = [world.tabTarget(for: player, eye: eye, forward: forward), world.tabTarget(for: player, eye: eye, forward: forward),
                    world.tabTarget(for: player, eye: eye, forward: forward)]
        #expect(next == [b, a, d], "\(next.map { world.abilityDisplayName($0) })")
        // A dead wolf drops out; after a pause the cycle restarts from the best.
        world.applyDamage(1000, to: a)
        for _ in 0..<12 { world.update(dt: 0.5) }
        #expect(world.tabTarget(for: player, eye: eye, forward: forward) == b)
        #expect(!world.tabTargetCandidates(for: player, eye: eye, forward: forward).contains { $0.unit == a })
        // Nothing in front: the target stays.
        #expect(world.tabTarget(for: player, eye: eye, forward: Vec3(0, 0, -1), range: 5) == nil)
        #expect(world.target(of: player) == b)
    }

    // MARK: Line of sight and targets

    @Test func castsNeedLineOfSightAtTheStartAndTheEnd() throws {
        let arena = Arena()
        let world = arena.world
        let physics = PhysicsWorld()
        let wall = physics.addBody(BodyDescriptor(motion: .static, pose: Pose(position: Vec3(0, 1, 0)), shape: .box(Vec3(2, 3, 0.25))))
        world.useLineOfSight { physics }
        #expect(world.cast("Fireball", by: arena.dps, target: arena.mob).failure == .lineOfSight)
        #expect(CastFailure.lineOfSight.message == "Target not in line of sight")
        // A ground aim behind the wall too.
        world.abilities.register(AbilityDefinition(name: "Blizzard", gcdCategory: "none", targeting: AbilityTargeting(type: .ground, radius: 4),
                                                   effects: [.damage(10)]), as: "Blizzard")
        #expect(world.cast("Blizzard", by: arena.dps, aim: Vec3(0, 0, 10)).failure == .lineOfSight)
        // Step out from behind the wall: it works. Units never block sight (the tank is in between).
        world.modify(Transform.self, for: arena.dps) { $0.position = Vec3(6, 0, -10) }
        #expect(world.hasLineOfSight(arena.dps, arena.mob))
        // A cast-time spell checks again when it finishes.
        world.abilities.register(AbilityDefinition(name: "Pyroblast", school: "fire", gcdCategory: "none", castTime: 1, range: 40, castWhileMoving: true,
                                                   effects: [.damage(500)]), as: "Pyroblast")
        arena.cast("Pyroblast", by: arena.dps, at: arena.mob)
        world.modify(Transform.self, for: arena.dps) { $0.position = Vec3(0, 0, -10) }   // back behind the wall
        arena.run(1.1)
        #expect(world.abilities.log.contains { $0.kind == .castFailed && $0.reason == "not in line of sight" })
        #expect(world.get(Health.self, for: arena.mob)?.current == 100_000)
        physics.removeBody(wall)
        #expect(world.cast("Fireball", by: arena.dps, target: arena.mob).succeeded)
        // A file that opts out of line of sight.
        let file = try AbilityDefinition.decode(Data(#"{"lineOfSight": false, "threat": 2, "effects": [{"type": "threat", "amount": 50, "percent": -10}]}"#.utf8))
        #expect(!file.lineOfSight && file.threat == 2 && file.effects[0].percent == -10)
        #expect(try AbilityDefinition.decode(file.fileData()) == file)
        #expect(file.problems().isEmpty, "\(file.problems())")
    }

    @Test func targetsAreUnitsWithinReachAndBodyPartsSelectTheirUnit() throws {
        let arena = Arena()
        let world = arena.world
        let head = world.spawn(Transform(position: Vec3(0, 1.7, 0)), Name("Head"))
        world.setParent(head, to: arena.mob)
        let rock = world.spawn(Transform(position: Vec3(0, 0, 3)), Name("Rock"))
        let far = world.spawn(Transform(position: Vec3(0, 0, 500)), Name("Far Ogre"), Health(max: 10, team: "mobs"))
        #expect(world.setTarget(head, for: arena.dps) == nil)
        #expect(world.target(of: arena.dps) == arena.mob, "a body part selects its unit")
        #expect(world.setTarget(rock, for: arena.dps) == .noUnit)
        #expect(world.setTarget(far, for: arena.dps) == .tooFar)
        #expect(world.target(of: arena.dps) == arena.mob, "a refused target leaves the old one")
        #expect(world.setTarget(arena.healer, for: arena.dps, focus: true) == nil)
        #expect(world.focusTarget(of: arena.dps) == arena.healer && world.target(of: arena.dps) == arena.mob)
        #expect(world.setTarget(nil, for: arena.dps) == nil && world.target(of: arena.dps) == nil)
    }

    // MARK: Factions

    static let factionCSVLike = DataTable(columns: [
        DataTableColumn(name: "reaction", type: .choice, options: ["hostile", "neutral", "friendly"]),
        DataTableColumn(name: "friendly", type: .text), DataTableColumn(name: "hostile", type: .text),
    ], rows: [
        DataTableRow(id: "players", values: ["reaction": .string("neutral"), "hostile": .string("wolves, nobody")]),
        DataTableRow(id: "wolves", values: ["reaction": .string("hostile")]),
        DataTableRow(id: "deer", values: ["reaction": .string("friendly"), "friendly": .string("wolves")]),
        DataTableRow(id: "bad", values: ["reaction": .string("grumpy")]),
    ])

    @Test func factionsComeFromADataTable() throws {
        let starter = DataTable.starterFactionTable
        #expect(starter.isFactionTable && !starter.isStatTable)
        #expect(starter.validate().isEmpty, "\(starter.validate().map(\.message))")
        let table = starter.factionTable
        #expect(table.reaction("players", "wolves") == .hostile)
        #expect(table.reaction("players", "guards") == .friendly)
        #expect(table.reaction("players", "merchants") == .friendly, "merchants are friendly to all but bandits, players list them")
        #expect(table.reaction("merchants", "bandits") == .hostile)
        #expect(table.reaction("players", "players") == .friendly)
        #expect(table.reaction("players", "dragons") == nil, "unknown factions fall back to the team rule")

        let issues = Self.factionCSVLike.validate().map(\.message)
        #expect(issues.contains { $0.contains("grumpy") }, "\(issues)")
        #expect(issues.contains { $0.contains("no faction 'nobody'") })
        #expect(issues.contains { $0.contains("'wolves' is hostile to 'deer' but 'deer' is friendly to 'wolves'") })

        // In a world: hostile and neutral can be attacked, only friendly is an ally.
        let arena = Arena()
        let world = arena.world
        world.targeting.factions = table
        let guardUnit = world.spawn(Transform(position: Vec3(0, 0, -5)), Name("Guard"), Health(max: 100, team: "guards"))
        let wolf = world.spawn(Transform(position: Vec3(0, 0, 0)), Name("Wolf"), Health(max: 100, team: "wolves"))
        let trader = world.spawn(Transform(position: Vec3(1, 0, -5)), Name("Trader"), Health(max: 100, team: "merchants"))
        let stranger = world.spawn(Transform(position: Vec3(2, 0, -5)), Name("Stranger"), Health(max: 100, team: "travellers"))
        world.targeting.factions = FactionTable(table.factions + [FactionDefinition(id: "travellers", reaction: .neutral)])
        #expect(world.reaction(arena.dps, wolf) == .hostile && world.isHostile(arena.dps, wolf))
        #expect(world.reaction(arena.dps, guardUnit) == .friendly && !world.isHostile(arena.dps, guardUnit))
        #expect(world.reaction(arena.dps, stranger) == .neutral && world.isHostile(arena.dps, stranger) && !world.isFriendly(arena.dps, stranger))
        #expect(world.cast("Fireball", by: arena.dps, target: guardUnit).failure == .invalidTarget)
        #expect(world.cast("Heal", by: arena.healer, target: stranger).failure == .invalidTarget, "neutral isn't an ally")
        #expect(world.cast("Heal", by: arena.healer, target: trader).succeeded)
        let eye = world.eyePosition(of: arena.dps)
        let tabbable = world.tabTargetCandidates(for: arena.dps, eye: eye, forward: Vec3(0, 0, 1)).map(\.unit)
        #expect(tabbable.contains(wolf) && tabbable.contains(stranger) && !tabbable.contains(guardUnit) && !tabbable.contains(trader))
    }
}
