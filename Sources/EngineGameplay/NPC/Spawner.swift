#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// Spawners (ACRO_NEEDS 13): keep `count` copies of a prefab alive around a point, respawning
// each `respawnTime` seconds after it dies (faster with players nearby), with an optional rare.
//
// ```json
// {"prefab": "Mobs/Wolf.prefab", "count": 3, "radius": 6, "respawnTime": 120,
//  "minLevel": 10, "maxLevel": 12, "group": "wolves-north", "patrolPath": "Paths/Ridge.path",
//  "rare": {"prefab": "Mobs/OldGreyMuzzle.prefab", "chance": 0.1, "timer": 1800, "points": [[20, 0, 4]]},
//  "dynamicRespawn": {"radius": 60, "perPlayer": 0.1, "threshold": 1, "minimum": 0.25}}
// ```
//
// The same keys are a `Spawner` component placed in a scene (an entity's position is the
// center; `points` are offsets from it, turned with it), or a `.spawner` file the component
// names in `asset`. Every key is optional.
//
// - Spots: `points` in turn (a point already taken by a living spawn is skipped while another is
//   free), else random spots within `radius` (0: the center).
// - Spawned mobs get `MobBehavior` (when the prefab has none), `Threat`, `Target`, the spawner's
//   `group` and `patrolPath`, and a level from `minLevel...maxLevel` (their `MobBehavior.level`,
//   and the `level` base stat when they have `Attributes`). Engine gives them the `behavior` tree
//   ("MMO Mob" by default) when the prefab has no `BehaviorTreeRunner`.
// - Respawn: a dead spawn's corpse stays until its slot respawns (`respawnTime` seconds), unless
//   `Health.removeAfter` removes it first. With `dynamicRespawn.radius` the timer runs faster:
//   × 1 / max(minimum, 1 − perPlayer × (players within radius − threshold)).
// - Rare: once the rare's `timer` has passed (since the spawner started or the rare last died),
//   each (re)spawn rolls `chance`; on success the rare spawns instead, at one of its `points`
//   (offsets) or else at the slot's spot. Only one rare lives at a time.

/// A spawner's rare: spawned now and then in place of a normal spawn.
public struct SpawnerRare: Codable, Equatable, Sendable {
    public var prefab: String
    /// Chance (0…1) per (re)spawn once the timer has passed.
    public var chance: Float
    /// Seconds after the spawner starts or the rare dies before it can spawn again.
    public var timer: Float
    /// Candidate spots (offsets from the spawner); empty: the normal spot.
    public var points: [Vec3]

    public init(prefab: String = "", chance: Float = 0.1, timer: Float = 0, points: [Vec3] = []) {
        self.prefab = prefab
        self.chance = chance
        self.timer = timer
        self.points = points
    }

    private enum CodingKeys: String, CodingKey { case prefab, chance, timer, points }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(prefab: try c.decodeIfPresent(String.self, forKey: .prefab) ?? "", chance: try c.decodeIfPresent(Float.self, forKey: .chance) ?? 0.1,
                  timer: try c.decodeIfPresent(Float.self, forKey: .timer) ?? 0, points: try c.decodeIfPresent([Vec3].self, forKey: .points) ?? [])
    }
}

/// Respawning faster with more players around.
public struct SpawnerDynamicRespawn: Codable, Equatable, Sendable {
    /// Meters around the spawner players count in (0: off).
    public var radius: Float
    /// How much faster per player above `threshold` (0.1: 10%).
    public var perPlayer: Float
    /// Players that don't speed it up.
    public var threshold: Int
    /// The shortest the respawn time gets, as a fraction of `respawnTime`.
    public var minimum: Float

    public init(radius: Float = 0, perPlayer: Float = 0.1, threshold: Int = 1, minimum: Float = 0.25) {
        self.radius = radius
        self.perPlayer = perPlayer
        self.threshold = threshold
        self.minimum = minimum
    }

    private enum CodingKeys: String, CodingKey { case radius, perPlayer, threshold, minimum }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(radius: try c.decodeIfPresent(Float.self, forKey: .radius) ?? 0, perPlayer: try c.decodeIfPresent(Float.self, forKey: .perPlayer) ?? 0.1,
                  threshold: try c.decodeIfPresent(Int.self, forKey: .threshold) ?? 1, minimum: try c.decodeIfPresent(Float.self, forKey: .minimum) ?? 0.25)
    }

    /// The respawn time multiplier with `players` nearby (1: normal).
    public func factor(players: Int) -> Float {
        guard radius > 0 else { return 1 }
        let extra = Swift.max(players - threshold, 0)
        return Swift.min(Swift.max(1 - perPlayer * Float(extra), Swift.max(minimum, 0.01)), 1)
    }
}

/// What a spawner spawns and how (a `.spawner` file, or a `Spawner` component's keys).
public struct SpawnerDefinition: Codable, Equatable, Sendable {
    public var prefab: String
    public var count: Int
    public var radius: Float
    public var points: [Vec3]
    public var respawnTime: Float
    public var minLevel: Int
    public var maxLevel: Int
    public var group: String
    public var patrolPath: String
    /// The behavior tree spawned mobs run when the prefab has none ("": none).
    public var behavior: String
    public var rare: SpawnerRare?
    public var dynamicRespawn: SpawnerDynamicRespawn

    public static let defaultBehavior = "MMO Mob"

    public init(prefab: String = "", count: Int = 1, radius: Float = 5, points: [Vec3] = [], respawnTime: Float = 300, minLevel: Int = 0,
                maxLevel: Int = 0, group: String = "", patrolPath: String = "", behavior: String = SpawnerDefinition.defaultBehavior,
                rare: SpawnerRare? = nil, dynamicRespawn: SpawnerDynamicRespawn = SpawnerDynamicRespawn()) {
        self.prefab = prefab
        self.count = count
        self.radius = radius
        self.points = points
        self.respawnTime = respawnTime
        self.minLevel = minLevel
        self.maxLevel = maxLevel
        self.group = group
        self.patrolPath = patrolPath
        self.behavior = behavior
        self.rare = rare
        self.dynamicRespawn = dynamicRespawn
    }

    enum CodingKeys: String, CodingKey {
        case prefab, count, radius, points, respawnTime, minLevel, maxLevel, group, patrolPath, behavior, rare, dynamicRespawn
    }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        let d = SpawnerDefinition()
        self.init(prefab: try c.decodeIfPresent(String.self, forKey: .prefab) ?? d.prefab,
                  count: try c.decodeIfPresent(Int.self, forKey: .count) ?? d.count,
                  radius: try c.decodeIfPresent(Float.self, forKey: .radius) ?? d.radius,
                  points: try c.decodeIfPresent([Vec3].self, forKey: .points) ?? d.points,
                  respawnTime: try c.decodeIfPresent(Float.self, forKey: .respawnTime) ?? d.respawnTime,
                  minLevel: try c.decodeIfPresent(Int.self, forKey: .minLevel) ?? d.minLevel,
                  maxLevel: try c.decodeIfPresent(Int.self, forKey: .maxLevel) ?? d.maxLevel,
                  group: try c.decodeIfPresent(String.self, forKey: .group) ?? d.group,
                  patrolPath: try c.decodeIfPresent(String.self, forKey: .patrolPath) ?? d.patrolPath,
                  behavior: try c.decodeIfPresent(String.self, forKey: .behavior) ?? d.behavior,
                  rare: try c.decodeIfPresent(SpawnerRare.self, forKey: .rare),
                  dynamicRespawn: try c.decodeIfPresent(SpawnerDynamicRespawn.self, forKey: .dynamicRespawn) ?? d.dynamicRespawn)
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        try c.encode(prefab, forKey: .prefab)
        try c.encode(count, forKey: .count)
        try c.encode(radius, forKey: .radius)
        try c.encode(points, forKey: .points)
        try c.encode(respawnTime, forKey: .respawnTime)
        try c.encode(minLevel, forKey: .minLevel)
        try c.encode(maxLevel, forKey: .maxLevel)
        try c.encode(group, forKey: .group)
        try c.encode(patrolPath, forKey: .patrolPath)
        try c.encode(behavior, forKey: .behavior)
        try c.encodeIfPresent(rare, forKey: .rare)
        try c.encode(dynamicRespawn, forKey: .dynamicRespawn)
    }

    /// Reads a `.spawner` file.
    public static func decode(_ data: Data) throws -> SpawnerDefinition { try JSONDecoder().decode(SpawnerDefinition.self, from: data) }

    /// The file's contents, keys sorted.
    public func fileData() throws -> Data {
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
        return try encoder.encode(self)
    }

    /// Problems: impossible numbers, nothing to spawn. `exists` checks a path (prefab, path) in the project.
    public func problems(exists: ((String) -> Bool)? = nil) -> [String] {
        var out: [String] = []
        if prefab.isEmpty { out.append("no prefab: nothing to spawn") }
        if count < 0 { out.append("count \(count) is negative") }
        if count > 500 { out.append("count \(count) is more than 500") }
        if radius < 0 { out.append("radius \(radius) is negative") }
        if respawnTime < 0 { out.append("respawnTime \(respawnTime) is negative") }
        if minLevel < 0 || maxLevel < 0 { out.append("levels can't be negative") }
        if maxLevel > 0, minLevel > maxLevel { out.append("minLevel \(minLevel) is above maxLevel \(maxLevel)") }
        if !points.isEmpty, points.count < count { out.append("\(points.count) points for \(count) spawns: some share a point") }
        if let rare {
            if rare.prefab.isEmpty { out.append("rare: no prefab") }
            if rare.chance < 0 || rare.chance > 1 { out.append("rare: chance \(rare.chance) is outside 0…1") }
            if rare.chance == 0 { out.append("rare: chance 0 never spawns it") }
            if rare.timer < 0 { out.append("rare: timer \(rare.timer) is negative") }
        }
        let d = dynamicRespawn
        if d.radius < 0 { out.append("dynamicRespawn: radius is negative") }
        if d.minimum <= 0 || d.minimum > 1 { out.append("dynamicRespawn: minimum \(d.minimum) is outside (0, 1]") }
        if let exists {
            for (key, path) in [("prefab", prefab), ("rare prefab", rare?.prefab ?? ""), ("patrolPath", patrolPath)] where !path.isEmpty && !exists(path) {
                out.append("\(key) '\(path)' isn't in the project")
            }
        }
        return out
    }

    /// The respawn time with `players` nearby.
    public func respawnTime(players: Int) -> Float { respawnTime * dynamicRespawn.factor(players: players) }
}

/// Keeps mobs spawned around its entity (see the notes at the top of Spawner.swift). Its keys
/// are a `SpawnerDefinition`'s, plus `asset`: a `.spawner` file used instead of them.
public struct Spawner: Component, Equatable, Sendable {
    public static let componentName = "Spawner"
    public static var fieldHints: [String: FieldHints] {
        ["asset": FieldHints(tooltip: "A .spawner file whose settings are used instead of these (empty: these)"),
         "prefab": FieldHints(tooltip: "The prefab spawned (a path under Assets/ or asset:<id>)"),
         "count": FieldHints(range: 0...100, step: 1, tooltip: "How many are kept alive"),
         "radius": FieldHints(range: 0...200, step: 0.5, tooltip: "Meters around the spawner they appear in (without points)"),
         "points": FieldHints(tooltip: "Spawn spots (offsets from the spawner); used in turn instead of the radius"),
         "respawnTime": FieldHints(range: 0...86_400, step: 1, tooltip: "Seconds after one dies before it respawns"),
         "minLevel": FieldHints(range: 0...200, step: 1, tooltip: "Lowest level spawned (0: the prefab's)"),
         "maxLevel": FieldHints(range: 0...200, step: 1, tooltip: "Highest level spawned"),
         "group": FieldHints(tooltip: "Social pack id: spawns with the same group are pulled together"),
         "patrolPath": FieldHints(tooltip: "A .path they patrol along"),
         "behavior": FieldHints(tooltip: "Behavior tree for spawns without one (default: the stock MMO Mob tree)"),
         "rare": FieldHints(tooltip: "A rare spawned now and then instead of a normal one"),
         "dynamicRespawn": FieldHints(tooltip: "Respawn faster with players nearby (radius 0: off)")]
    }

    public var asset: String
    public var settings: SpawnerDefinition

    public init(asset: String = "", _ settings: SpawnerDefinition = SpawnerDefinition()) {
        self.asset = asset
        self.settings = settings
    }

    private enum AssetKey: String, CodingKey { case asset }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: AssetKey.self)
        asset = try c.decodeIfPresent(String.self, forKey: .asset) ?? ""
        settings = try SpawnerDefinition(from: decoder)
    }

    public func encode(to encoder: any Encoder) throws {
        try settings.encode(to: encoder)
        var c = encoder.container(keyedBy: AssetKey.self)
        try c.encode(asset, forKey: .asset)
    }
}

/// One spawn a spawner keeps.
public struct SpawnerSlot: Equatable, Sendable {
    public var entity: Entity?
    /// Seconds (at normal speed) until it respawns, while it has no living spawn.
    public var respawnIn: Float
    public var isRare = false
    public var point: Int?
    var deathNoted = false
}

/// A spawner's live state.
struct SpawnerRuntime {
    var slots: [SpawnerSlot] = []
    var rareReadyIn: Float = 0
    var nextPoint = 0
    var started = false
    var playersNearby = 0
}

/// A spawner's state as tools report it.
public struct SpawnerStatus: Equatable, Sendable {
    public var definition: SpawnerDefinition
    public var slots: [SpawnerSlot]
    public var alive: Int
    public var playersNearby: Int
    /// The respawn time with the players nearby now.
    public var currentRespawnTime: Float
    public var rareAlive: Entity?
    public var rareReadyIn: Float
}

extension World {
    /// What `spawner` spawns: its `.spawner` asset when it names one (and it can be read), else its own keys.
    public func spawnerDefinition(_ spawner: Entity) -> SpawnerDefinition? {
        guard let component = get(Spawner.self, for: spawner) else { return nil }
        if !component.asset.isEmpty, let loaded = mobs.spawnerLoader?(component.asset) { return loaded }
        return component.settings
    }

    /// The world spots `spawner` spawns at: its points, else `count` spots spread around its radius
    /// (a preview: real spawns pick random spots in the radius).
    public func spawnerSpots(_ spawner: Entity) -> [Vec3] {
        guard let def = spawnerDefinition(spawner) else { return [] }
        let m = worldMatrix(of: spawner)
        let center = Vec3(m.c3.x, m.c3.y, m.c3.z)
        if !def.points.isEmpty { return def.points.map { point(m, $0) } }
        let n = Swift.max(def.count, 0)
        return (0..<n).map { i in
            guard n > 1, def.radius > 0 else { return center }
            let a = Float(i) / Float(n) * 2 * .pi
            return center + Vec3(cosf(a), 0, sinf(a)) * def.radius * 0.6
        }
    }

    private func point(_ m: Mat4, _ offset: Vec3) -> Vec3 {
        let p = m * Vec4(offset.x, offset.y, offset.z, 1)
        return Vec3(p.x, p.y, p.z)
    }

    /// `spawner`'s live state (nil before the "mobs" system first ran it).
    public func spawnerStatus(_ spawner: Entity) -> SpawnerStatus? {
        guard let def = spawnerDefinition(spawner), let runtime = mobs.spawners[spawner] else { return nil }
        let alive = runtime.slots.filter { $0.entity.map { isLivingUnit($0) } ?? false }.count
        let rare = runtime.slots.first { $0.isRare && ($0.entity.map { isLivingUnit($0) } ?? false) }?.entity
        return SpawnerStatus(definition: def, slots: runtime.slots, alive: alive, playersNearby: runtime.playersNearby,
                             currentRespawnTime: def.respawnTime(players: runtime.playersNearby), rareAlive: rare,
                             rareReadyIn: Swift.max(runtime.rareReadyIn, 0))
    }

    /// The living players within `radius` of `point`.
    public func playersNear(_ point: Vec3, radius: Float) -> Int {
        var players = 0
        for entity in unitsNear(point, radius: radius) {
            guard let health = get(Health.self, for: entity), !health.dead, length(abilityPosition(entity) - point) <= radius else { continue }
            if isPlayerUnit(entity) { players += 1 }
        }
        return players
    }

    /// Despawns everything `spawner` spawned and spawns it all again now (an encounter reset).
    public func resetSpawner(_ spawner: Entity) {
        guard var runtime = mobs.spawners[spawner] else { return }
        for slot in runtime.slots { if let e = slot.entity, isAlive(e) { despawn(e) } }
        runtime.slots = runtime.slots.map { _ in SpawnerSlot(entity: nil, respawnIn: 0) }
        mobs.spawners[spawner] = runtime
        updateSpawner(spawner, dt: 0)
    }

    func updateSpawners(_ dt: Float) {
        var list: [Entity] = []
        query(Spawner.self) { entity, _ in list.append(entity) }
        for spawner in list.sorted(by: { $0.index < $1.index }) { updateSpawner(spawner, dt: dt) }
        if mobs.spawners.keys.contains(where: { !isAlive($0) || !has(Spawner.self, for: $0) }) {
            mobs.spawners = mobs.spawners.filter { isAlive($0.key) && has(Spawner.self, for: $0.key) }
        }
    }

    func updateSpawner(_ spawner: Entity, dt: Float) {
        guard let def = spawnerDefinition(spawner) else { return }
        var runtime = mobs.spawners[spawner] ?? SpawnerRuntime()
        let count = Swift.max(Swift.min(def.count, 500), 0)
        if !runtime.started {
            runtime.started = true
            runtime.rareReadyIn = def.rare?.timer ?? 0
        }
        if runtime.slots.count < count { runtime.slots += Array(repeating: SpawnerSlot(entity: nil, respawnIn: 0), count: count - runtime.slots.count) }
        if runtime.slots.count > count {
            for slot in runtime.slots[count...] { if let e = slot.entity, isAlive(e), isLivingUnit(e) { despawn(e) } }
            runtime.slots.removeLast(runtime.slots.count - count)
        }
        let m = worldMatrix(of: spawner)
        let center = Vec3(m.c3.x, m.c3.y, m.c3.z)
        runtime.playersNearby = def.dynamicRespawn.radius > 0 ? playersNear(center, radius: def.dynamicRespawn.radius) : 0
        let factor = def.dynamicRespawn.factor(players: runtime.playersNearby)
        var rareAlive = runtime.slots.contains { $0.isRare && ($0.entity.map { isLivingUnit($0) } ?? false) }
        if !rareAlive { runtime.rareReadyIn -= dt }
        for i in runtime.slots.indices {
            var slot = runtime.slots[i]
            if let e = slot.entity {
                if isAlive(e), isLivingUnit(e) { continue }
                if !slot.deathNoted {
                    // Just died (or was removed): its respawn timer starts now.
                    slot.deathNoted = true
                    slot.respawnIn = def.respawnTime
                    if slot.isRare { runtime.rareReadyIn = def.rare?.timer ?? 0 }
                }
                if !isAlive(e) { slot.entity = nil }
            }
            slot.respawnIn -= dt / factor
            if slot.respawnIn <= 0 {
                if let corpse = slot.entity, isAlive(corpse) { despawn(corpse) }
                slot = spawnSlot(spawner, def, m: m, center: center, runtime: &runtime, rareAlive: rareAlive)
                if slot.isRare { rareAlive = true }
            }
            runtime.slots[i] = slot
        }
        mobs.spawners[spawner] = runtime
    }

    private func spawnSlot(_ spawner: Entity, _ def: SpawnerDefinition, m: Mat4, center: Vec3, runtime: inout SpawnerRuntime,
                           rareAlive: Bool) -> SpawnerSlot {
        // A spot: the next free point, else a random one in the radius.
        var pointIndex: Int?
        var spot = center
        if !def.points.isEmpty {
            let taken = Set(runtime.slots.compactMap { s in s.entity.flatMap { isLivingUnit($0) ? s.point : nil } })
            var k = runtime.nextPoint % def.points.count
            for step in 0..<def.points.count where !taken.contains((runtime.nextPoint + step) % def.points.count) {
                k = (runtime.nextPoint + step) % def.points.count
                break
            }
            runtime.nextPoint = k + 1
            pointIndex = k
            spot = point(m, def.points[k])
        } else if def.radius > 0 {
            let a = mobs.roll() * 2 * .pi, r = def.radius * sqrtf(mobs.roll())
            spot = center + Vec3(cosf(a) * r, 0, sinf(a) * r)
        }
        var prefab = def.prefab
        var isRare = false
        if let rare = def.rare, !rare.prefab.isEmpty, !rareAlive, runtime.rareReadyIn <= 0, mobs.roll() < rare.chance {
            isRare = true
            prefab = rare.prefab
            if !rare.points.isEmpty { spot = point(m, rare.points[Int(mobs.roll() * Float(rare.points.count)) % rare.points.count]) }
        }
        guard let mob = spawnMob(prefab, at: spot, spawner: spawner, def) else {
            return SpawnerSlot(entity: nil, respawnIn: Swift.max(def.respawnTime, 5), isRare: false, point: pointIndex)
        }
        mobs.record(MobEvent(kind: isRare ? .rareSpawned : .spawned, entity: mob, other: spawner, text: prefab))
        return SpawnerSlot(entity: mob, respawnIn: 0, isRare: isRare, point: pointIndex)
    }

    private func spawnMob(_ prefab: String, at spot: Vec3, spawner: Entity, _ def: SpawnerDefinition) -> Entity? {
        let state = mobs
        let made: Entity?
        if let template = state.templates[prefab] { made = template(self) }
        else if let spawn = state.spawnPrefab { made = spawn(prefab, self) }
        else { made = abilities.spawnPrefab?(prefab, self) }
        guard let root = made, isAlive(root) else {
            EngineLog.warning("Spawner: can't spawn '\(prefab)'")
            return nil
        }
        let mob = has(Health.self, for: root) ? root : (firstDescendant(of: root) { has(Health.self, for: $0) } ?? root)
        if !has(Transform.self, for: root) { add(Transform(), to: root) }
        setWorldPosition(root, spot)
        var behavior = get(MobBehavior.self, for: mob) ?? MobBehavior()
        if !def.group.isEmpty { behavior.group = def.group }
        if !def.patrolPath.isEmpty { behavior.patrolPath = def.patrolPath }
        if def.maxLevel > 0 {
            let low = Swift.max(Swift.min(def.minLevel, def.maxLevel), 1)
            let level = low + Int(state.roll() * Float(def.maxLevel - low + 1))
            behavior.level = Swift.min(level, def.maxLevel)
            if has(Attributes.self, for: mob) { modify(Attributes.self, for: mob) { $0.base["level"] = Float(behavior.level) } }
        }
        if has(MobBehavior.self, for: mob) { modify(MobBehavior.self, for: mob) { $0 = behavior } } else { add(behavior, to: mob) }
        if !has(Threat.self, for: mob) { add(Threat(), to: mob) }
        if !has(Target.self, for: mob) { add(Target(), to: mob) }
        ensureID(of: mob)
        var unit = MobUnitState(home: abilityPosition(mob))
        unit.spawner = spawner
        state.units[mob] = unit
        state.onSpawn?(self, root, def)
        return mob
    }

    private func firstDescendant(of entity: Entity, where test: (Entity) -> Bool) -> Entity? {
        for child in children(of: entity) {
            if test(child) { return child }
            if let found = firstDescendant(of: child, where: test) { return found }
        }
        return nil
    }
}
