import Engine
import Foundation

// Instanced maps made in code (ACRO_NEEDS 17; docs/Server.md "Instances"), so an instance host
// and the bots need no project: the world file names them "code:dungeon", "code:raid",
// "code:arena", "code:battleground" and the load-test world (LoadTestWorld.swift) gets a portal
// for each portal map. Content shared with the load-test world: the gameplay systems, the Bolt
// and Nova abilities, the stock MMO mob tree.
//
// | map              | what                                                                     |
// |------------------|--------------------------------------------------------------------------|
// | code:dungeon     | an entrance, an exit portal 15 m behind it, "Dungeon Boss" 30 m ahead in an encounter area |
// | code:raid        | the same with "Raid Boss" (more health, a 120 s enrage, lockout id raidBoss) |
// | code:arena       | "TeamSpawn1" and "TeamSpawn2" 16 m apart; nobody revives                  |
// | code:battleground| team spawns and a capture point between them                              |

public enum InstanceProofContent {
    public static let dungeonBoss = "Dungeon Boss"
    public static let raidBoss = "Raid Boss"
    /// Where the load-test world's portals stand (map → position), near its player spawn (-75, 0).
    public static let portals: [String: Vec3] = ["proofDungeon": Vec3(-75, 0, 25), "proofRaid": Vec3(-55, 0, 25)]

    /// The world for `definition` ("code:<name>" scenes), nil for other scenes.
    @MainActor
    public static func makeWorld(_ definition: InstanceDefinition, tickRate: Double = 20) -> World? {
        guard definition.scene.hasPrefix("code:") else { return nil }
        let name = String(definition.scene.dropFirst("code:".count))
        LoadTestWorld.registerComponents()
        let world = DedicatedServer.numberedWorld()
        world.allowsHitStop = false
        world.animationPoses = .gameplay
        world.behaviorLOD = BehaviorLODSettings()
        world.addGameplay(input: nil)
        world.addBehaviorTrees()
        world.mobs.seed(17)
        for (key, ability) in LoadTestContent.abilities() { world.abilities.register(ability, as: key) }
        world.items.register(LoadTestContent.items())
        let marker = Replicated(components: [Transform.componentName, Name.componentName], alwaysRelevant: true)
        switch name {
        case "dungeon", "raid":
            let raid = name == "raid"
            _ = world.spawn(Transform(position: Vec3(0, 0.05, 0)), Name("InstanceEntrance"))
            _ = world.spawn(Transform(position: Vec3(0, 0, -15)), Name("Exit"), InstancePortal(exit: true, radius: 2), marker)
            let boss = world.spawn(Transform(position: Vec3(0, 0, 30)), Name(raid ? raidBoss : dungeonBoss),
                                   Health(max: raid ? 900 : 450, team: "monsters"),
                                   MobBehavior(aggroRadius: 0, aggroMin: 0, leashDistance: 80, leashTime: 0),
                                   BehaviorTreeRunner(tree: GameplaySystems.mmoMobTree),
                                   Replicated(components: [Transform.componentName, Name.componentName, Health.componentName], alwaysRelevant: true))
            _ = world.spawn(Transform(position: Vec3(0, 0, 30)), Name(raid ? "Raid Lair" : "Dungeon Lair"),
                            EncounterArea(boss: EntityRef(world.ensureID(of: boss)), radius: 45, enrage: raid ? 120 : 0, enrageMultiplier: 5,
                                          lockoutID: raid ? "raidBoss" : "dungeonBoss"))
            let revive = LoadTestWorld.Reviver(tickRate: tickRate)
            world.addSystem("loadtest.revive", stage: .update) { world in revive.update(world) }
        case "arena":
            _ = world.spawn(Transform(position: Vec3(-8, 0.05, 0)), Name("TeamSpawn1"))
            _ = world.spawn(Transform(position: Vec3(8, 0.05, 0)), Name("TeamSpawn2"))
        case "battleground":
            _ = world.spawn(Transform(position: Vec3(-30, 0.05, 0)), Name("TeamSpawn1"))
            _ = world.spawn(Transform(position: Vec3(30, 0.05, 0)), Name("TeamSpawn2"))
            _ = world.spawn(Transform(position: Vec3(0, 0, 0)), Name("Mill"), CapturePoint(radius: 8, captureTime: 4, pointsPerSecond: 5), marker)
            let revive = LoadTestWorld.Reviver(tickRate: tickRate)
            world.addSystem("loadtest.revive", stage: .update) { world in revive.update(world) }
        default:
            return nil
        }
        world.assignsEntityIDs = false
        return world
    }

    /// Adds a portal for each map of `instances` that has one in `portals` to the load-test world.
    @MainActor
    public static func addPortals(to world: World, instances: InstanceWorldConfig) {
        for definition in instances.maps {
            guard let p = portals[definition.map] else { continue }
            _ = world.spawn(Transform(position: p), Name("Portal: \(definition.name)"), InstancePortal(map: definition.map, radius: 3),
                            Replicated(components: [Transform.componentName, Name.componentName], alwaysRelevant: true))
        }
    }

    /// The proof's world-file section: the four maps, one shared host, dedicated processes.
    public static func worldConfig(hostPorts: [UInt16], hostHealthPort: UInt16?, dedicatedPorts: [UInt16]?) -> InstanceWorldConfig {
        InstanceWorldConfig(maps: [
            InstanceDefinition(map: "proofDungeon", name: "The Proving Halls", kind: .dungeon, scene: "code:dungeon", minLevel: 1, maxLevel: 60,
                               roles: InstanceRoles(), emptyTimeout: 120),
            InstanceDefinition(map: "proofRaid", name: "The Proving Sanctum", kind: .raid, scene: "code:raid", maxPlayers: 10, emptyTimeout: 60),
            InstanceDefinition(map: "proofArena", name: "Ring of Trials", kind: .arena, scene: "code:arena", teamSize: 2,
                               rewards: PvPRewards(winHonor: 15, lossHonor: 5, ratingK: 32), endDelay: 3),
            InstanceDefinition(map: "proofBattleground", name: "Mill Clash", kind: .battleground, scene: "code:battleground", teamSize: 2,
                               scoreLimit: 100, timeLimit: 300, rewards: PvPRewards(winHonor: 30, lossHonor: 10), endDelay: 3),
        ], hosts: [InstanceHostDefinition(id: "shared1", ports: hostPorts, healthPort: hostHealthPort, capacity: 40)],
        dedicated: dedicatedPorts.map { InstanceDedicatedConfig(ports: $0) }, readyCheckTimeout: 20)
    }
}
