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

// Behavior tree leaves for MMO mobs (ACRO_NEEDS 13; EngineScene/Gameplay/NPC), registered by
// `addGameplay` and used as `{"type": "custom", "leaf": "<name>", ...}` nodes. The stock
// "MMO Mob" tree (`BehaviorPreset.mmoMob`, also registered in `BehaviorTreeLibrary` under that
// name, so a runner's `tree: "MMO Mob"` works without a file) strings them together:
//
//     selector
//       sequence: leashCheck → returnHome      (evade: run home immune, then reset)
//       fleeLowHealth                          (running while the mob flees)
//       sequence: hasThreatTarget → selector(castAbility, chase)
//       patrolPath                             (its MobBehavior.patrolPath, if any)
//       wait 0.5

extension GameplaySystems {
    /// The name the stock MMO mob tree is registered under in `BehaviorTreeLibrary`.
    public static let mmoMobTree = SpawnerDefinition.defaultBehavior

    /// The MMO mob leaves and what each does (for tools and docs).
    public static let mobLeaves: [(name: String, doc: String)] = [
        ("inAggroRange", "Succeeds when a hostile player is within the mob's aggro radius (scaled by level difference, in line of sight); writes it to `key` (target) and, with `pull` (default true), pulls it."),
        ("hasThreatTarget", "Writes the mob's threat victim (else the top of its table) to `key` (target) and succeeds; fails (clearing the key) with no threat or while evading."),
        ("castAbility", "Casts `ability` (else the blackboard `ability`) at the threat target: running while it casts, success when it went off or the mob waits for a cooldown in range, failure out of range (so a chase can follow). Without an ability: a melee swing of `damage` every `cooldown` seconds within `range`."),
        ("leashCheck", "Succeeds while the mob evades, starting the evade when it is farther than its leashDistance from home; fails otherwise."),
        ("returnHome", "While evading: runs home (evadeSpeed, else 1.5 × the walking speed) and stays running; succeeds when not evading."),
        ("fleeLowHealth", "Running while the mob flees (MobBehavior.fleeChance / fleeHealth): runs away from its victim; fails otherwise."),
        ("patrolPath", "While idle: walks `path` (else MobBehavior.patrolPath: a .path or a registered route) from its nearest point, pausing `wait` seconds (else patrolWait) at control points; fails without a route or in a fight."),
        ("callForHelp", "Calls friendly idle mobs within `radius` (else assistRadius, else 15 m) and its group into its fight; succeeds when it has a fight."),
    ]

    /// Registers the MMO mob leaves and the stock "MMO Mob" tree.
    public static func registerMobLeaves() {
        BehaviorTreeLibrary.register(BehaviorTree.preset(.mmoMob), as: mmoMobTree)

        BehaviorTreeLeaves.register("inAggroRange") { leaf in
            let world = leaf.world
            guard let behavior = world.get(MobBehavior.self, for: leaf.entity), !world.isEvading(leaf.entity),
                  let found = world.aggroCandidate(for: leaf.entity, behavior) else { return .failure }
            leaf[blackboard: key(leaf)] = .entity(found)
            if leaf.bool("pull", default: true), world.threatTable(of: leaf.entity) == nil { world.addThreat(0, from: found, on: leaf.entity) }
            return .success
        }

        BehaviorTreeLeaves.register("hasThreatTarget") { leaf in
            let world = leaf.world
            guard !world.isEvading(leaf.entity),
                  let victim = world.threatVictim(of: leaf.entity) ?? world.threatList(of: leaf.entity).first?.unit else {
                if case .entity? = leaf[blackboard: key(leaf)] { leaf[blackboard: key(leaf)] = nil }
                return .failure
            }
            leaf[blackboard: key(leaf)] = .entity(victim)
            return .success
        }

        BehaviorTreeLeaves.register("castAbility") { leaf in
            let world = leaf.world, mob = leaf.entity
            guard !world.isEvading(mob) else { return .failure }
            let target: Entity? = {
                if case .entity(let e)? = leaf[blackboard: key(leaf)], world.isAlive(e) { return e }
                return world.threatVictim(of: mob)
            }()
            guard let target, world.isAlive(target), world.get(Health.self, for: world.damageable(target) ?? target)?.dead == false else { return .failure }
            let here = leaf.position, there = world.worldPosition(of: target)
            let distance = length(Vec3(there.x - here.x, 0, there.z - here.z))
            if world.castState(of: mob) != nil {
                leaf.face(there)
                return .running
            }
            var ability = leaf.string("ability")
            if ability.isEmpty, case .text(let fromBoard)? = leaf[blackboard: "ability"] { ability = fromBoard }
            if !ability.isEmpty, let definition = world.abilities.ability(ability) {
                if distance > definition.range + 0.5 { return .failure }
                leaf.face(there)
                let result = world.cast(ability, by: mob, target: target)
                switch result.failure {
                case nil: return result.castTime > 0 ? .running : .success
                case .outOfRange?, .lineOfSight?: return .failure
                case .onCooldown?, .onGlobalCooldown?, .noCharges?, .alreadyCasting?, .stunned?, .silenced?, .incapacitated?, .lockedOut?:
                    return .success
                default: break   // Can't cast it (no mana, unknown): swing instead.
                }
            }
            let range = Float(leaf.number("range", default: 3))
            guard distance <= range else { return .failure }
            leaf.face(there)
            let now = world.time.elapsed
            let ready = leaf[blackboard: "nextSwing"]?.number ?? 0
            if now >= ready {
                let damage = Float(leaf.number("damage", default: 10))
                if damage > 0 { world.applyDamage(damage, to: target, type: leaf.string("type", default: "physical"), from: mob) }
                leaf[blackboard: "nextSwing"] = .number(now + leaf.number("cooldown", default: 2))
                leaf.raise("attack", target: target, amount: Double(damage))
            }
            return .success
        }

        BehaviorTreeLeaves.register("leashCheck") { leaf in
            let world = leaf.world, mob = leaf.entity
            if world.isEvading(mob) { return .success }
            guard let behavior = world.get(MobBehavior.self, for: mob), behavior.leashDistance > 0,
                  world.threatTable(of: mob) != nil, let home = world.mobHome(of: mob) else { return .failure }
            guard length(leaf.position - home) > behavior.leashDistance else { return .failure }
            world.startEvade(mob, reason: "leash")
            return .success
        }

        BehaviorTreeLeaves.register("returnHome") { leaf in
            let world = leaf.world, mob = leaf.entity
            guard world.isEvading(mob), let home = world.mobHome(of: mob) else { return .success }
            let behavior = world.get(MobBehavior.self, for: mob) ?? MobBehavior()
            leaf.walk(to: home, speed: behavior.evadeSpeed > 0 ? behavior.evadeSpeed : leaf.defaultSpeed * 1.5)
            world.noteMobDriven(mob)
            return .running
        }

        BehaviorTreeLeaves.register("fleeLowHealth") { leaf in
            let world = leaf.world, mob = leaf.entity
            guard world.mobState(of: mob)?.mode == .fleeing else { return .failure }
            if let victim = world.threatVictim(of: mob) { leaf.walk(awayFrom: world.worldPosition(of: victim)) }
            world.noteMobDriven(mob)
            return .running
        }

        BehaviorTreeLeaves.register("patrolPath") { leaf in
            let world = leaf.world, mob = leaf.entity
            let behavior = world.get(MobBehavior.self, for: mob) ?? MobBehavior()
            guard world.threatTable(of: mob) == nil, world.mobState(of: mob)?.mode ?? .idle == .idle else { return .failure }
            let name = leaf.string("path", default: behavior.patrolPath)
            guard let route = world.patrolRoute(name), !route.points.isEmpty else { return .failure }
            let wait = leaf.number("wait", default: Double(behavior.patrolWait))
            var index: Int
            var forward = true
            if leaf.isFirstTick || leaf[memory: "index"] == nil {
                let here = leaf.position
                index = route.points.indices.min { length(route.points[$0] - here) < length(route.points[$1] - here) } ?? 0
            } else {
                index = Int(leaf[memory: "index"]?.number ?? 0)
                forward = leaf[memory: "forward"]?.bool ?? true
            }
            index = min(max(index, 0), route.points.count - 1)
            if let waited = leaf[memory: "waited"]?.number {
                let total = waited + Double(leaf.dt)
                if total < wait {
                    leaf[memory: "waited"] = .number(total)
                    return .running
                }
                leaf[memory: "waited"] = nil
                let next = route.next(after: index, forward: forward)
                index = next.index
                forward = next.forward
            }
            let goal = route.points[index]
            let here = leaf.position
            if length(Vec3(goal.x - here.x, 0, goal.z - here.z)) <= 0.4 {
                if route.pauses(at: index), wait > 0 {
                    leaf[memory: "waited"] = .number(0)
                } else {
                    let next = route.next(after: index, forward: forward)
                    index = next.index
                    forward = next.forward
                }
            } else {
                let speed = leaf.number("speed")
                leaf.walk(to: goal, speed: speed > 0 ? Float(speed) : nil)
            }
            leaf[memory: "index"] = .number(Double(index))
            leaf[memory: "forward"] = .bool(forward)
            return .running
        }

        BehaviorTreeLeaves.register("callForHelp") { leaf in
            let world = leaf.world, mob = leaf.entity
            guard world.threatTable(of: mob) != nil else { return .failure }
            let behavior = world.get(MobBehavior.self, for: mob) ?? MobBehavior()
            let radius = Float(leaf.number("radius", default: Double(behavior.assistRadius > 0 ? behavior.assistRadius : 15)))
            world.callForHelp(mob, radius: radius)
            return .success
        }
    }

    private static func key(_ leaf: BehaviorLeafContext) -> String {
        let key = leaf.string("key", default: "target")
        return key.isEmpty ? "target" : key
    }
}

extension World {
    /// The world position of `entity`.
    func worldPosition(of entity: Entity) -> Vec3 {
        let c = worldMatrix(of: entity).c3
        return Vec3(c.x, c.y, c.z)
    }

    /// Points the world's mobs at a project: spawners' `.spawner` files, patrol routes from
    /// `.path` files, and spawned mobs get the spawner's behavior tree when their prefab has none
    /// and restart it when they reset. `addGameplay` calls it.
    public func useMobs(from assets: @escaping () -> AssetDatabase?) {
        mobs.spawnerLoader = { key in assets()?.spawner(path: key) }
        mobs.routeLoader = { key in assets()?.patrolRoute(key) }
        mobs.onSpawn = { world, entity, definition in
            guard !definition.behavior.isEmpty, !world.has(BehaviorTreeRunner.self, for: entity) else { return }
            BehaviorTreeSystem.registerComponents()
            world.add(BehaviorTreeRunner(tree: definition.behavior), to: entity)
        }
        mobs.onReset = { world, mob in
            if world.has(BehaviorTreeState.self, for: mob) { world.remove(BehaviorTreeState.self, from: mob) }
        }
    }
}
