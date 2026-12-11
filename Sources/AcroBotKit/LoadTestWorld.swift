import Engine
import Foundation

// The load-test world (ACRO_NEEDS 34, docs/Server.md "Load testing"): content made in code, so a
// dedicated server or zone server can host bots without a project:
//
//   GameRunner none --server --avatars --load-world [--load-camps 16] [--load-per-camp 10] [--load-map 600]
//
// - Camps of wolves (spawners of the stock MMO Mob tree, 30 s respawns) on a grid over the map,
//   each wolf with a loot table: pelts (stacking), money, now and then a sword or a ring.
// - Quest hubs: a "Warden" NPC every 150 m along the x axis (west and east of the origin, so both
//   zones of a two-zone world have some), giving the repeatable "Wolf Cull" (kill 3 wolves) that is
//   turned in to any Warden.
// - Two abilities: an instant bolt (30 m) and an area nova (5 m radius, 8 s cooldown).
// - Players are revived where they died 3 s after dying (bots keep playing).
//
// The bots (Bot.swift) know these names through `LoadTestContent`: a game's own world works too,
// given a bot profile with its ability keys, quest ids and NPC names.

/// The names the load-test world's content goes by (shared by the server and the bot profiles).
public enum LoadTestContent {
    public static let boltKey = "LoadTest/Bolt.ability"
    public static let novaKey = "LoadTest/Nova.ability"
    public static let lootTable = "LoadTest/Wolf.loot"
    public static let mobPrefab = "LoadTest Wolf"
    public static let mobName = "Wolf"
    public static let questID = "ltWolfCull"
    public static let questGiver = "Warden"
    public static let pelt = "ltPelt"
    public static let gear = ["ltSword", "ltRing"]

    public static func abilities() -> [(String, AbilityDefinition)] {
        let bolt = AbilityDefinition(range: 30, effects: [AbilityEffect(type: .damage, amount: 30)])
        var nova = AbilityDefinition(cooldown: 8, range: 30, targeting: AbilityTargeting(type: .unit, radius: 5),
                                     effects: [AbilityEffect(type: .damage, amount: 15)])
        nova.gcdCategory = "global"
        return [(boltKey, bolt), (novaKey, nova)]
    }

    public static func items() -> [ItemDefinition] {
        [ItemDefinition(id: pelt, name: "Wolf Pelt", stackSize: 20, sellPrice: 1),
         ItemDefinition(id: "ltSword", name: "Training Sword", quality: .uncommon, slot: .mainHand, stats: [ItemStat("strength", 2)], sellPrice: 5),
         ItemDefinition(id: "ltRing", name: "Copper Ring", quality: .uncommon, slot: .finger, stats: [ItemStat("stamina", 1)], sellPrice: 3)]
    }

    public static func loot() -> LootTable {
        LootTable(name: "LoadTest Wolf", entries: [.item(pelt, chance: 70, count: LootRange(1, 2)), .item("ltSword", chance: 8), .item("ltRing", chance: 8)],
                  money: LootRange(1, 6), moneyChance: 60)
    }

    public static func quest() -> QuestDefinition {
        QuestDefinition(id: questID, title: "Wolf Cull", summary: "Kill 3 wolves for a Warden.", giver: questGiver,
                        objectives: [.kill(mobName, 3, text: "Wolves slain")], repeatable: true, rewards: QuestRewards(xp: 50, money: 5))
    }
}

public struct LoadTestWorldOptions: Sendable, Equatable {
    public var camps = 16
    public var perCamp = 10
    /// The map's side (meters), centered on the origin.
    public var mapSize: Float = 600
    /// Meters between quest hubs along the x axis.
    public var hubSpacing: Float = 150
    public var seed: UInt64 = 34
    /// The server's tick rate (the revive timer counts ticks).
    public var tickRate: Double = 20
    public init() {}

    /// Parses `--load-camps`, `--load-per-camp`, `--load-map`, `--load-hubs`, `--load-seed` from
    /// `flag` (true when it was one of them; `value` gives its value).
    public mutating func apply(flag: String, value: () -> String) -> Bool {
        switch flag {
        case "--load-camps": camps = max(0, Int(value()) ?? camps)
        case "--load-per-camp": perCamp = max(1, Int(value()) ?? perCamp)
        case "--load-map": mapSize = max(50, Float(value()) ?? mapSize)
        case "--load-hubs": hubSpacing = max(20, Float(value()) ?? hubSpacing)
        case "--load-seed": seed = UInt64(value()) ?? seed
        default: return false
        }
        return true
    }
}

@MainActor
public enum LoadTestWorld {
    /// Registers the component types a load-test client or server decodes.
    public static func registerComponents() {
        GameplayComponents.register()
        BehaviorTreeSystem.registerComponents()
    }

    /// A server world with the load-test content: gameplay systems, behavior trees, camps, hubs, a spawn.
    public static func make(_ options: LoadTestWorldOptions = LoadTestWorldOptions()) -> World {
        registerComponents()
        let world = DedicatedServer.numberedWorld()
        world.allowsHitStop = false
        world.animationPoses = .gameplay
        world.behaviorLOD = BehaviorLODSettings()
        world.addGameplay(input: nil)
        world.addBehaviorTrees()
        populate(world, options)
        world.assignsEntityIDs = false
        return world
    }

    /// Adds the content to `world` (which has the gameplay systems).
    public static func populate(_ world: World, _ options: LoadTestWorldOptions) {
        world.mobs.seed(options.seed)
        for (key, definition) in LoadTestContent.abilities() { world.abilities.register(definition, as: key) }
        world.items.register(LoadTestContent.items())
        world.loot.register(LoadTestContent.loot(), as: LoadTestContent.lootTable)
        world.quests.register(LoadTestContent.quest())
        let mobComponents = [Transform.componentName, Name.componentName, Health.componentName]
        world.mobs.templates[LoadTestContent.mobPrefab] = { world in
            world.spawn(Transform(), Name(LoadTestContent.mobName), Health(max: 120, team: "wolves"),
                        MobBehavior(aggroRadius: 6, aggroMin: 3, leashDistance: 40, leashTime: 0),
                        BehaviorTreeRunner(tree: GameplaySystems.mmoMobTree), LootDropper(table: LoadTestContent.lootTable),
                        Replicated(components: mobComponents))
        }
        let half = options.mapSize / 2
        // Camps on a grid.
        let columns = max(1, Int(Double(options.camps).squareRoot().rounded(.up)))
        let rows = max(1, (options.camps + columns - 1) / columns)
        for i in 0..<options.camps {
            let cx = Float(i % columns) + 0.5, cz = Float(i / columns) + 0.5
            let p = Vec3((cx / Float(columns) - 0.5) * options.mapSize, 0, (cz / Float(rows) - 0.5) * options.mapSize)
            _ = world.spawn(Transform(position: p), Name("Camp \(i)"), Replicated(components: [Transform.componentName, Name.componentName], alwaysRelevant: true),
                        Spawner(SpawnerDefinition(prefab: LoadTestContent.mobPrefab, count: options.perCamp, radius: 25, respawnTime: 30)))
        }
        // Quest hubs along the x axis, offset from camps.
        var x: Float = options.hubSpacing / 2
        var hubs: [Float] = []
        while x < half {
            hubs += [-x, x]
            x += options.hubSpacing
        }
        if hubs.isEmpty { hubs = [0] }
        for (i, hx) in hubs.sorted().enumerated() {
            _ = world.spawn(Transform(position: Vec3(hx, 0, 12)), Name(LoadTestContent.questGiver),
                        Replicated(components: [Transform.componentName, Name.componentName], alwaysRelevant: true), Tags(tags: ["hub\(i)"]))
        }
        _ = world.spawn(Transform(position: Vec3(-options.hubSpacing / 2, 0.05, 0)), Name("PlayerSpawn"))
        let revive = Reviver(tickRate: options.tickRate)
        world.addSystem("loadtest.revive", stage: .update) { world in revive.update(world) }
    }

    /// Dead players get up where they fell after 3 s (bots keep playing).
    @MainActor final class Reviver {
        let dt: Double
        var clock: Double = 0
        var deadSince: [Entity: Double] = [:]
        init(tickRate: Double) { dt = 1 / max(tickRate, 1) }

        func update(_ world: World) {
            clock += dt
            var dead: [Entity] = []
            world.query(Health.self, Caster.self) { entity, health, caster in
                if caster.player, health.dead { dead.append(entity) }
            }
            for entity in dead {
                let since = deadSince[entity] ?? clock
                deadSince[entity] = since
                if clock - since >= 3 {
                    world.modify(Health.self, for: entity) { health in
                        health.dead = false
                        health.current = health.max
                    }
                    deadSince[entity] = nil
                }
            }
            if deadSince.count > dead.count { deadSince = deadSince.filter { dead.contains($0.key) } }
        }
    }
}
