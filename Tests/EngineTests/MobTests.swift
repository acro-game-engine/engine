import Foundation
import Testing
@testable import Engine
@testable import EngineCore
@testable import EngineScene
@testable import EngineAssets
@testable import EngineRendering

/// MMO NPC behavior (ACRO_NEEDS 13, "done when": a pack of three mobs pulls together, chases,
/// leashes back at 60 m and resets), spawners, rares and boss encounters. EngineScene/Gameplay/NPC.
@MainActor @Suite(.serialized) struct MobTests {
    init() {
        GameplayComponents.register()
        BehaviorTreeSystem.registerComponents()
    }

    /// A world with the gameplay systems (attributes … mobs) and behavior trees, no physics or navmesh.
    @MainActor final class Field {
        let world = World()

        @MainActor init(trees: Bool = true) {
            world.addGameplay(input: nil)
            if trees { world.addBehaviorTrees() }
            world.mobs.seed(7)
        }

        @MainActor func run(_ seconds: Double, dt: Double = 1.0 / 30.0, _ body: () -> Void = {}) {
            for _ in 0..<Int((seconds / dt).rounded()) {
                body()
                world.update(dt: dt)
            }
        }

        @MainActor func position(_ e: Entity) -> Vec3 {
            let c = world.worldMatrix(of: e).c3
            return Vec3(c.x, c.y, c.z)
        }

        @MainActor func events(_ kind: MobEventKind) -> [MobEvent] { world.mobs.events.filter { $0.kind == kind } }
    }

    // MARK: Done when

    @Test func aPackOfThreePullsTogetherChasesLeashesAt60MetersAndResets() throws {
        let field = Field()
        let world = field.world
        let player = world.spawn(Transform(position: Vec3(0, 0, 30)), Name("Hero"), Health(max: 100_000, team: "players"))
        let homes = [Vec3(-6, 0, 0), Vec3(0, 0, 0), Vec3(6, 0, 0)]
        let wolves = homes.enumerated().map { i, home in
            world.spawn(Transform(position: home), Name("Wolf \(i + 1)"), Health(max: 500, team: "wolves"),
                        MobBehavior(aggroRadius: 10, group: "pack"), BehaviorTreeRunner(tree: GameplaySystems.mmoMobTree))
        }
        for e in [player] + wolves { world.ensureID(of: e) }
        field.run(0.5)
        #expect(wolves.allSatisfy { world.threatTable(of: $0) == nil }, "nobody in range yet")

        // The hero walks to 9 m from the middle wolf: only it is within 10 m (the others are 10.8 m away).
        world.setWorldPosition(player, Vec3(0, 0, 9))
        field.run(0.1)
        #expect(field.events(.pulled).map(\.entity) == [wolves[1]], "the middle wolf pulls")
        #expect(Set(field.events(.assisted).map(\.entity)) == [wolves[0], wolves[2]], "its pack joins (social aggro)")
        #expect(wolves.allSatisfy { world.threat(of: player, on: $0) != nil }, "all three have the hero on their tables")
        #expect(world.isInCombat(player))

        // The hero hits one, then runs away at 3.5 m/s; the pack (4 m/s) chases and bites.
        world.applyDamage(200, to: wolves[0], from: player)
        var z: Float = 9
        var leashedAt: [Entity: Float] = [:]
        let before = world.get(Health.self, for: player)!.current
        field.run(30) {
            z = min(z + 3.5 / 30, 100)
            world.setWorldPosition(player, Vec3(0, 0, z))
            for wolf in wolves where leashedAt[wolf] == nil && world.isEvading(wolf) { leashedAt[wolf] = field.position(wolf).z }
        }
        #expect(world.get(Health.self, for: player)!.current < before, "the pack caught up and bit")
        #expect(leashedAt.count == 3, "every wolf leashed")
        for wolf in wolves {
            let at = try #require(leashedAt[wolf])
            #expect(at > 58 && at < 64, "leashed about 60 m from home: \(at)")
        }
        #expect(Set(field.events(.evade).filter { $0.text == "leash" }.map(\.entity)) == Set(wolves))

        // Back home and reset: full health, empty threat, at home, idle; the hero is out of combat.
        field.run(15)
        for (wolf, home) in zip(wolves, homes) {
            #expect(length(field.position(wolf) - home) < 1.01, "\(field.position(wolf)) vs \(home)")
            #expect(world.get(Health.self, for: wolf)!.current == 500)
            #expect(world.threatTable(of: wolf) == nil && world.threatList(of: wolf).isEmpty)
            #expect(world.mobState(of: wolf)?.mode == .idle)
        }
        #expect(Set(field.events(.reset).map(\.entity)) == Set(wolves))
        #expect(!world.isInCombat(player))
    }

    @Test func anEvadingMobIsImmuneAndKeepsNoThreat() {
        let field = Field(trees: false)
        let world = field.world
        let player = world.spawn(Transform(position: Vec3(0, 0, 5)), Health(max: 1000, team: "players"))
        let mob = world.spawn(Transform(), Health(max: 300, team: "ogres"), MobBehavior(aggroRadius: 8))
        field.run(0.1)
        #expect(world.threatVictim(of: mob) == player)
        world.applyDamage(100, to: mob, from: player)
        world.setWorldPosition(mob, Vec3(0, 0, 70))   // Dragged far away: beyond the leash.
        field.run(0.1)
        #expect(world.isEvading(mob))
        #expect(world.applyDamage(50, to: mob, from: player) == nil, "immune while evading")
        field.run(0.1)
        #expect(world.threatTable(of: mob) == nil)
        // No tree: the system walks it home (6 m/s) and resets it there.
        field.run(14)
        #expect(!world.isEvading(mob))
        #expect(length(field.position(mob)) < 1.01)
        #expect(world.get(Health.self, for: mob)!.current == 300)
    }

    // MARK: Aggro

    @Test func aggroRadiusScalesWithLevelAndOnlyHostileUnitsInSightArePulled() {
        let behavior = MobBehavior(aggroRadius: 10, aggroPerLevel: 1, aggroMin: 5, aggroMax: 20)
        #expect(behavior.aggroRadius(levelDifference: nil) == 10)
        #expect(behavior.aggroRadius(levelDifference: 3) == 7)
        #expect(behavior.aggroRadius(levelDifference: 9) == 5, "clamped to the minimum")
        #expect(behavior.aggroRadius(levelDifference: -4) == 14)
        #expect(behavior.aggroRadius(levelDifference: -30) == 20, "clamped to the maximum")

        let field = Field(trees: false)
        let world = field.world
        world.targeting.factions = FactionTable([FactionDefinition(id: "players", reaction: .neutral, hostile: ["bandits"]),
                                                 FactionDefinition(id: "bandits"), FactionDefinition(id: "boars", reaction: .neutral)])
        let high = world.spawn(Transform(position: Vec3(0, 0, 8)), Health(max: 100, team: "players"), Attributes(base: ["level": 14]))
        let bandit = world.spawn(Transform(), Health(max: 100, team: "bandits"), behavior, Attributes(base: ["level": 10]))
        let boar = world.spawn(Transform(position: Vec3(1, 0, 6)), Health(max: 100, team: "boars"), MobBehavior(aggroRadius: 10))
        #expect(world.aggroRadius(of: bandit, against: high) == 6, "4 levels above: 6 m")
        field.run(0.2)
        #expect(world.threatTable(of: bandit) == nil, "8 m is outside 6 m")
        #expect(world.threatTable(of: boar) == nil, "neutral mobs never pull")

        // A lower-level player at the same spot is pulled; a wall (line of sight) would hide it.
        let low = world.spawn(Transform(position: Vec3(0, 0, -8)), Health(max: 100, team: "players"), Attributes(base: ["level": 8]))
        world.targeting.lineOfSight = { _, _, to, _, _ in to.z > -1 }   // a wall on the -Z side
        field.run(0.2)
        #expect(world.threatTable(of: bandit) == nil, "out of sight")
        world.targeting.lineOfSight = nil
        field.run(0.1)
        #expect(world.threatVictim(of: bandit) == low)
        #expect(field.events(.pulled).last?.other == low)
    }

    @Test func aMobFleesAtLowHealthCallsForHelpAndComesBack() {
        let field = Field(trees: false)
        let world = field.world
        let player = world.spawn(Transform(position: Vec3(0, 0, 3)), Health(max: 1000, team: "players"))
        let coward = world.spawn(Transform(), Health(max: 100, team: "kobolds"),
                                 MobBehavior(aggressive: false, leashTime: 0, fleeChance: 1, fleeHealth: 0.3, fleeTime: 2, fleeHelpRadius: 15))
        let friend = world.spawn(Transform(position: Vec3(10, 0, 0)), Health(max: 100, team: "kobolds"), MobBehavior(aggressive: false))
        let far = world.spawn(Transform(position: Vec3(40, 0, 0)), Health(max: 100, team: "kobolds"), MobBehavior(aggressive: false))
        field.run(0.1)   // MobBehavior adds Threat and Target on its first update.
        world.applyDamage(50, to: coward, from: player)
        field.run(0.1)
        #expect(world.mobState(of: coward)?.mode == .fighting)
        #expect(world.threatTable(of: friend) == nil, "no assist radius, no group: nobody joins the pull")
        world.applyDamage(25, to: coward, from: player)
        field.run(0.1)
        #expect(world.mobState(of: coward)?.mode == .fleeing)
        #expect(world.threat(of: player, on: friend) != nil, "the ally 10 m away came to help")
        #expect(world.threatTable(of: far) == nil, "the one 40 m away didn't")
        let start = field.position(coward)
        field.run(1)
        #expect(length(field.position(coward) - field.position(player)) > length(start - field.position(player)) + 2, "it ran away")
        field.run(1.5)
        #expect(world.mobState(of: coward)?.mode == .fighting, "and came back to fight")
        world.applyDamage(5, to: coward, from: player)
        field.run(0.1)
        #expect(field.events(.fled).count == 1, "once per fight")
    }

    @Test func aMobPatrolsARouteWithPauses() {
        let field = Field()
        let world = field.world
        world.mobs.routes["Ridge"] = MobPatrolRoute(points: [Vec3(0, 0, 0), Vec3(4, 0, 0), Vec3(8, 0, 0)], pauses: [true, false, true])
        let mob = world.spawn(Transform(), Health(max: 100, team: "wolves"),
                              MobBehavior(patrolPath: "Ridge", patrolWait: 1), BehaviorTreeRunner(tree: GameplaySystems.mmoMobTree))
        var maxX: Float = 0
        var pausedAtEnd = 0
        field.run(8) {
            let x = field.position(mob).x
            maxX = max(maxX, x)
            if x > 7.5 { pausedAtEnd += 1 }
        }
        #expect(maxX > 7.5, "reached the far end")
        #expect(pausedAtEnd >= 25, "paused there about a second (\(pausedAtEnd) frames)")
        #expect(field.position(mob).x < 7.5, "and walked back (open routes go back and forth)")
    }

    // MARK: Spawners

    @MainActor private func wolfTemplate(_ world: World, name: String = "Wolf", team: String = "wolves") -> Entity {
        world.spawn(Transform(), Name(name), Health(max: 100, team: team), MobBehavior(aggressive: false))
    }

    @Test func aSpawnerRespawnsTheDeadFasterWithPlayersAround() throws {
        let field = Field(trees: false)
        let world = field.world
        world.mobs.templates["Wolf"] = { self.wolfTemplate($0) }
        let spawner = world.spawn(Transform(position: Vec3(50, 0, 0)), Name("Wolves"),
                                  Spawner(SpawnerDefinition(prefab: "Wolf", count: 2, radius: 6, respawnTime: 10, minLevel: 3, maxLevel: 5, group: "den",
                                                            dynamicRespawn: SpawnerDynamicRespawn(radius: 30, perPlayer: 0.1, threshold: 1, minimum: 0.25))))
        field.run(0.1)
        let status = try #require(world.spawnerStatus(spawner))
        #expect(status.alive == 2)
        let first = status.slots.compactMap(\.entity)
        for wolf in first {
            #expect(length(field.position(wolf) - Vec3(50, 0, 0)) <= 6.01)
            let behavior = try #require(world.get(MobBehavior.self, for: wolf))
            #expect(behavior.group == "den" && (3...5).contains(behavior.level))
            #expect(world.has(Threat.self, for: wolf) && world.has(Target.self, for: wolf))
        }
        #expect(field.events(.spawned).count == 2)

        // One dies: its corpse stays until it respawns 10 s later.
        world.applyDamage(1000, to: first[0])
        field.run(9)
        #expect(world.isAlive(first[0]) && world.spawnerStatus(spawner)?.alive == 1)
        field.run(1.2)
        #expect(!world.isAlive(first[0]), "the corpse went when it respawned")
        #expect(world.spawnerStatus(spawner)?.alive == 2)
        #expect(field.events(.died).count == 1)

        // Five players nearby: 1 - 0.1 × (5 - 1) = 0.6, so a 6 s respawn.
        for i in 0..<5 { world.spawn(Transform(position: Vec3(50 + Float(i), 0, 10)), Health(max: 100, team: "players")) }
        field.run(0.1)
        #expect(world.spawnerStatus(spawner)?.playersNearby == 5)
        #expect(abs((world.spawnerStatus(spawner)?.currentRespawnTime ?? 0) - 6) < 0.01)
        let second = try #require(world.spawnerStatus(spawner)?.slots.compactMap(\.entity).first)
        world.applyDamage(1000, to: second)
        field.run(5.5)
        #expect(world.spawnerStatus(spawner)?.alive == 1)
        field.run(0.8)
        #expect(world.spawnerStatus(spawner)?.alive == 2, "respawned after 6 s")
    }

    @Test func aRareSpawnsAtACandidatePointThenWaitsForItsTimer() throws {
        let field = Field(trees: false)
        let world = field.world
        world.mobs.templates["Wolf"] = { self.wolfTemplate($0) }
        world.mobs.templates["Old Grey"] = { self.wolfTemplate($0, name: "Old Grey") }
        let spawner = world.spawn(Transform(), Spawner(SpawnerDefinition(
            prefab: "Wolf", count: 3, points: [Vec3(-3, 0, 0), Vec3(0, 0, 0), Vec3(3, 0, 0)], respawnTime: 5,
            rare: SpawnerRare(prefab: "Old Grey", chance: 1, timer: 60, points: [Vec3(20, 0, 0), Vec3(20, 0, 20)]))))
        field.run(0.1)
        #expect(field.events(.rareSpawned).isEmpty, "the rare's timer runs from the start")
        // Wait out the timer, then kill a placeholder: its respawn is the rare.
        field.run(60)
        let slots = try #require(world.spawnerStatus(spawner)).slots
        world.applyDamage(1000, to: try #require(slots[0].entity))
        field.run(5.2)
        let rares = field.events(.rareSpawned)
        #expect(rares.count == 1)
        let rare = try #require(rares.first?.entity)
        #expect(world.get(Name.self, for: rare)?.value == "Old Grey")
        let spot = field.position(rare)
        #expect([Vec3(20, 0, 0), Vec3(20, 0, 20)].contains { length($0 - spot) < 0.01 }, "at a candidate point: \(spot)")
        #expect(world.spawnerStatus(spawner)?.rareAlive == rare && world.spawnerStatus(spawner)?.alive == 3)

        // Only one rare at a time; when it dies the next respawns are normal until its timer passes again.
        world.applyDamage(1000, to: rare)
        field.run(5.2)
        #expect(field.events(.rareSpawned).count == 1)
        #expect(world.spawnerStatus(spawner)?.alive == 3)
        #expect((world.spawnerStatus(spawner)?.rareReadyIn ?? 0) > 50)
    }

    // MARK: Encounters

    @Test func aBossWipeResetsTheEncounter() throws {
        let field = Field(trees: false)
        let world = field.world
        let gate = world.spawn(Transform(position: Vec3(0, 0, -25)), Name("Gate"), Door(open: true))
        let boss = world.spawn(Transform(position: Vec3(0, 0, 10)), Name("Hogger"), Health(max: 1000, team: "gnolls"),
                               MobBehavior(aggressive: false, leashDistance: 0, leashTime: 0))
        let add = world.spawn(Transform(position: Vec3(5, 0, 10)), Name("Gnoll"), Health(max: 200, team: "gnolls"),
                              MobBehavior(aggressive: false, leashTime: 0))
        let tank = world.spawn(Transform(position: Vec3(0, 0, 7)), Name("Tank"), Health(max: 500, team: "players"))
        let healer = world.spawn(Transform(position: Vec3(0, 0, -5)), Name("Healer"), Health(max: 300, team: "players"))
        let outside = world.spawn(Transform(position: Vec3(0, 0, -40)), Name("Tourist"), Health(max: 300, team: "players"))
        let area = world.spawn(Transform(), Name("Den"), EncounterArea(boss: EntityRef(world.ensureID(of: boss)), radius: 20, doors: ["Gate"],
                                                                         phases: [75, 50], pullAdds: true))
        field.run(0.1)
        #expect(world.encounterStatus(area)?.phase == .waiting)

        // The tank pulls: the doors close and lock, everyone inside is in combat, the add joins.
        world.applyDamage(300, to: boss, from: tank)
        field.run(0.1)
        #expect(world.encounterStatus(area)?.phase == .active)
        #expect(world.get(Door.self, for: gate).map { !$0.open && $0.locked } == true)
        #expect(world.threat(of: healer, on: boss) != nil && world.isInCombat(healer))
        #expect(world.threat(of: outside, on: boss) == nil)
        #expect(world.threat(of: tank, on: add) != nil, "pullAdds")
        #expect(field.events(.encounterPhase).map(\.value) == [75], "below 75%")
        world.applyDamage(300, to: boss, from: tank)
        field.run(0.1)
        #expect(field.events(.encounterPhase).map(\.value) == [75, 50])
        world.applyDamage(1000, to: add, from: tank)
        world.setWorldPosition(boss, Vec3(3, 0, 3))

        // Both players die: a wipe.
        world.applyDamage(10_000, to: tank)
        world.applyDamage(10_000, to: healer)
        field.run(0.2)
        #expect(field.events(.encounterWipe).count == 1)
        #expect(world.encounterStatus(area)?.phase == .waiting)
        #expect(world.get(Health.self, for: boss)?.current == 1000 && world.threatTable(of: boss) == nil)
        #expect(length(field.position(boss) - Vec3(0, 0, 10)) < 0.01, "the boss is back home")
        #expect(world.get(Health.self, for: add).map { !$0.dead && $0.current == 200 } == true, "the add is back")
        #expect(world.get(Door.self, for: gate).map { $0.open && !$0.locked } == true, "the doors open again")

        // A second try that kills the boss wins it.
        let tank2 = world.spawn(Transform(position: Vec3(0, 0, 7)), Health(max: 500, team: "players"))
        world.applyDamage(100, to: boss, from: tank2)
        field.run(0.1)
        world.applyDamage(5000, to: boss, from: tank2)
        field.run(0.2)
        #expect(field.events(.encounterStart).count == 2)
        #expect(world.encounterStatus(area)?.phase == .won)
        #expect(world.get(Door.self, for: gate)?.open == true)
        #expect(field.events(.encounterWon).count == 1)
    }
}
