#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAssets
import EngineCore
import EnginePhysics
import EngineRendering
import EngineScene
import EngineGameplay
import EngineViewport
import EngineGraphics
import EngineBackends
import EngineText
import EngineAudio
import EngineUI
import EngineNet

// Installs the gameplay systems a host runs while playing: interaction (InteractionSystem.swift),
// combat (Combat.swift) and game feel (GameFeel.swift). The editor's play mode and
// `ScenePlayback` (GameRunner, exported games) add them; demos and game code can too.

/// The gameplay systems of one world (`World.gameplay`).
@MainActor
public final class GameplaySystems {
    public let combat: CombatSystem
    public let interaction: InteractionSystem
    public let feel: GameFeel
    /// Weapons: player input, shots, projectiles, effects and aim IK (WeaponSystem.swift, Roadmap 6B).
    public let weapons: WeaponSystem

    init(combat: CombatSystem, interaction: InteractionSystem, feel: GameFeel, weapons: WeaponSystem) {
        self.combat = combat
        self.interaction = interaction
        self.feel = feel
        self.weapons = weapons
    }

    /// The "attributes" system: stats, modifiers and resource pools (EngineScene/Gameplay/Attributes.swift).
    public static let attributesSystemName = "attributes"

    /// The "abilities" system: casting, cooldowns, projectiles, auras and pets (EngineScene/Gameplay/Abilities).
    public static let abilitiesSystemName = "abilities"

    /// The "items" system: inventories edited outside the item API, and equipment visuals on
    /// characters (EngineScene/Gameplay/Items).
    public static let itemsSystemName = "items"

    /// The "loot" system: tags mobs, rolls corpse loot from `.loot` tables, ends group loot rolls
    /// that timed out, and runs vendor restock timers (EngineScene/Gameplay/Loot).
    public static let lootSystemName = "loot"

    /// The "quests" system: kill credit for units the mobs system doesn't run, item uses,
    /// collected items, places reached and escorts (EngineScene/Gameplay/Quests).
    public static let questsSystemName = "quests"

    /// The "targeting" system: threat tables, NPC targets and combat state (EngineScene/Gameplay/Targeting).
    public static let targetingSystemName = "targeting"

    /// The "mobs" system: MMO NPCs' aggro, social aggro, leash and evade, fleeing, spawners and
    /// encounter areas (EngineScene/Gameplay/NPC).
    public static let mobsSystemName = "mobs"

    /// The "map" system: reveals the zone map around players as they explore (fog of war,
    /// `MapDiscovery`; EngineScene/Gameplay/Map).
    public static let mapSystemName = "map"

    /// The behavior tree leaf that points a tree at the top of its entity's threat table:
    /// `{"type": "custom", "leaf": "topThreatTarget"}` (optional `key`, default "target").
    public static let topThreatLeaf = "topThreatTarget"

    /// The system names `addGameplay` adds.
    public static let systemNames = [attributesSystemName, abilitiesSystemName, targetingSystemName, mobsSystemName, itemsSystemName, lootSystemName,
                                     questsSystemName, mapSystemName, InteractionSystem.systemName,
                                     InteractionSystem.devicesSystemName, WeaponSystem.systemName, CombatSystem.systemName, GameFeel.systemName]
}

extension GameplaySystems {
    /// Registers the `topThreatTarget` leaf: writes the entity's threat victim (else the top of
    /// its threat table) to the blackboard `key` ("target") and succeeds; fails with no threat.
    public static func registerThreatLeaf() {
        BehaviorTreeLeaves.register(topThreatLeaf) { leaf in
            let world = leaf.world
            guard let victim = world.threatVictim(of: leaf.entity) ?? world.threatList(of: leaf.entity).first?.unit else {
                return .failure
            }
            let key = leaf.string("key", default: "target")
            leaf[blackboard: key.isEmpty ? "target" : key] = .entity(victim)
            return .success
        }
    }
}

/// Which gameplay systems each `World` runs (weak).
@MainActor
enum GameplayAttachment {
    private struct Entry {
        weak var world: World?
        let systems: GameplaySystems
    }

    private static var entries: [ObjectIdentifier: Entry] = [:]

    static func set(_ systems: GameplaySystems?, for world: World) {
        entries = entries.filter { $0.value.world != nil }
        entries[ObjectIdentifier(world)] = systems.map { Entry(world: world, systems: $0) }
    }

    static func systems(for world: World) -> GameplaySystems? {
        guard let entry = entries[ObjectIdentifier(world)], entry.world === world else { return nil }
        return entry.systems
    }
}

extension World {
    /// Adds the gameplay systems: "mobs" (`.update`, after "targeting": MMO NPC aggro, leash,
    /// evade, fleeing, spawners and encounter areas), "attributes" (`.update`: recomputes changed stats, regenerates
    /// resource pools, stat tables read from `assets`), "abilities" (`.update`: casts, cooldowns,
    /// projectiles, auras and pets; `.ability` / `.aura` files read from `assets`), "weapons" (`.update`:
    /// player fire / reload / aim input, shots, physics projectiles with continuous collision, muzzle, tracer and
    /// impact effects, aim IK; `.weapon` files read from `assets`), "items" (`.update`:
    /// item tables read from `assets`, equipment stats and visuals), "interaction" and "interaction.devices" (`.update`: focus,
    /// prompts and uses from `input`; doors, levers and lids swinging), "combat" and "gameFeel"
    /// (`.lateUpdate`, after animation and ragdoll poses: hitboxes against hurtboxes, hit
    /// effects, camera shake). `assets` resolves effect VFX and sounds, `physics` gives impact
    /// effects of physics materials and knockback on rigid bodies. Replaces systems added before.
    @discardableResult
    public func addGameplay(input: Input?, assets: @escaping () -> AssetDatabase? = { nil },
                            physics: @escaping () -> PhysicsWorld? = { nil }) -> GameplaySystems {
        removeGameplay()
        GameplayComponents.register()
        let feel = GameFeel()
        let systems = GameplaySystems(combat: CombatSystem(feel: feel, assets: assets, physics: physics, startingAfter: combat.lastSequence),
                                      interaction: InteractionSystem(input: input), feel: feel,
                                      weapons: WeaponSystem(input: input, assets: assets, physics: physics, startingAfter: weapons.lastSequence))
        useStatTables(from: assets)
        useWeapons(from: assets)
        systems.weapons.install(on: self)
        useAbilities(from: assets)
        useFactions(from: assets)
        useLineOfSight(physics)
        useMobs(from: assets)
        GameplaySystems.registerThreatLeaf()
        useItemTables(from: assets)
        useLootTables(from: assets)
        useQuests(from: assets)
        if maps.loader == nil { useMapZones(from: assets) }
        GameplaySystems.registerMobLeaves()
        abilities.petDrivenExternally = { pet, world in world.has(BehaviorTreeRunner.self, for: pet) }
        addSystem(GameplaySystems.attributesSystemName, stage: .update) { world in world.updateAttributes() }
        addSystem(GameplaySystems.abilitiesSystemName, stage: .update) { world in
            world.updateAbilities()
            world.steerBehaviorTreePets()
        }
        addSystem(GameplaySystems.targetingSystemName, stage: .update) { world in
            world.updateTargeting()
            world.steerBehaviorTreesByThreat()
        }
        addSystem(GameplaySystems.mobsSystemName, stage: .update) { world in world.updateMobs() }
        addSystem(GameplaySystems.itemsSystemName, stage: .update) { world in world.updateItems() }
        addCharacterAppearances(assets: assets)
        addSystem(GameplaySystems.lootSystemName, stage: .update) { world in
            world.updateLoot()
            world.updateVendors()
        }
        addSystem(GameplaySystems.questsSystemName, stage: .update) { world in world.updateQuests() }
        addSystem(GameplaySystems.mapSystemName, stage: .update) { world in world.updateMapDiscovery() }
        addSystem(InteractionSystem.systemName, stage: .update) { world in systems.interaction.update(world) }
        addSystem(InteractionSystem.devicesSystemName, stage: .update) { world in systems.interaction.updateDevices(world) }
        addSystem(WeaponSystem.systemName, stage: .update) { world in systems.weapons.update(world) }
        addSystem(CombatSystem.systemName, stage: .lateUpdate) { world in systems.combat.update(world) }
        addSystem(GameFeel.systemName, stage: .lateUpdate) { world in systems.feel.update(world) }
        GameplayAttachment.set(systems, for: self)
        return systems
    }

    /// Removes the gameplay systems, restoring highlights, the shaken camera and the time scale.
    public func removeGameplay() {
        if let systems = gameplay {
            systems.interaction.reset(self)
            systems.feel.reset(self)
            systems.weapons.reset(self)
        }
        for name in GameplaySystems.systemNames { removeSystem(named: name) }
        removeSystem(named: World.appearanceSystemName)
        GameplayAttachment.set(nil, for: self)
        resetTimeScale()
    }

    /// Points the `BehaviorTreeRunner` of every pet that has one at what it should attack, else its owner.
    func steerBehaviorTreePets() {
        var pets: [(Entity, Entity?)] = []
        query(Pet.self, BehaviorTreeRunner.self) { entity, _, _ in pets.append((entity, petTarget(entity) ?? petOwner(entity))) }
        for (pet, goal) in pets {
            let ref = goal.flatMap { ensureID(of: $0) }.map { EntityRef($0) } ?? .none
            modify(BehaviorTreeRunner.self, for: pet) { if $0.target != ref { $0.target = ref } }
        }
    }

    /// Line of sight for casts and tab-targeting: a physics raycast between the eyes that only
    /// bodies of non-units block (anything without `Health` above it; a body with no entity, such
    /// as level geometry added in code, blocks too). Without physics everything is in sight.
    public func useLineOfSight(_ physics: @escaping () -> PhysicsWorld?) {
        targeting.lineOfSight = { world, from, to, _, _ in
            guard let physics = physics() else { return true }
            let offset = to - from
            let distance = length(offset)
            guard distance > 1e-3 else { return true }
            for hit in physics.raycastAll(Ray(origin: from, direction: offset), maxDistance: distance) {
                guard let entity = hit.entity, world.isAlive(entity) else { return false }
                if world.damageable(entity) == nil { return false }
            }
            return true
        }
    }

    /// Points the `BehaviorTreeRunner` of every NPC that follows its threat at its threat victim
    /// while it has one (its chase / attack leaves go after it), and back at what it had when the
    /// fight ends.
    func steerBehaviorTreesByThreat() {
        let state = targeting
        var npcs: [(Entity, Entity?)] = []
        query(Threat.self, BehaviorTreeRunner.self) { entity, threat, _ in
            guard threat.followsThreat, !has(Pet.self, for: entity) else { return }
            npcs.append((entity, state.tables[entity]?.victim))
        }
        for (npc, victim) in npcs {
            if let victim {
                if state.savedTreeTargets[npc] == nil { state.savedTreeTargets[npc] = get(BehaviorTreeRunner.self, for: npc)?.target ?? .none }
                let ref = EntityRef(ensureID(of: victim))
                modify(BehaviorTreeRunner.self, for: npc) { if $0.target != ref { $0.target = ref } }
            } else if let saved = state.savedTreeTargets.removeValue(forKey: npc) {
                modify(BehaviorTreeRunner.self, for: npc) { $0.target = saved }
            }
        }
        if state.savedTreeTargets.keys.contains(where: { !isAlive($0) }) {
            state.savedTreeTargets = state.savedTreeTargets.filter { isAlive($0.key) }
        }
    }

    /// The gameplay systems `addGameplay` installed, if any.
    public var gameplay: GameplaySystems? { GameplayAttachment.systems(for: self) }

    /// The interactable `interactor` focuses now (the first `Interactor`'s when nil), for hosts
    /// that outline it.
    public func interactionFocus(of interactor: Entity? = nil) -> Entity? {
        guard let interaction = gameplay?.interaction else { return nil }
        if let interactor { return interaction.focus[interactor] }
        return interaction.focus.sorted { $0.key.index < $1.key.index }.first?.value
    }
}
