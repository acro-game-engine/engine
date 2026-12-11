#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// Boss encounter areas (ACRO_NEEDS 13). An `EncounterArea` on an entity marks a cylinder
// (`radius` around it; `height` above and below, 0: any height) around a boss fight:
//
// - Start: when the `boss` gets a threat table (combat starts with it), the doors (`doors`:
//   names of entities with a `Door`) close and lock, and every living player inside the area is
//   put on the boss's threat table (in combat). The mobs and spawners inside are remembered as
//   the encounter's adds. Players who walk in while it runs join too.
// - Phases: when the boss's health falls below each of `phases` (percents, e.g. [75, 50, 25])
//   an `encounterPhase` event is logged once (Visual Script "On Mob Event", kind
//   encounterPhase, `value` the percent), for scripted phases.
// - Wipe: when every player in the fight is dead or out of the area, or the boss leaves combat
//   alive, the encounter resets: the boss is put back home at full health (no threat, auras or
//   cooldowns), adds are revived and reset, spawners inside respawn everything, doors open, and
//   phases start over.
// - Won: when the boss dies the doors open and the encounter stays won (`encounterWon`).
// - Enrage (ACRO_NEEDS 17): `enrage` seconds after the start the boss enrages (`encounterEnrage`):
//   everything it deals is multiplied by `enrageMultiplier` until the wipe that follows.
// - Lockouts: in a raid instance, the players in the fight when the boss dies are saved to that
//   instance for this boss (`lockoutID`, else the boss's name) until the weekly reset; a saved
//   instance made again has the encounter won already (`completeEncounter`). See
//   docs/Gameplay.md "Instances, lockouts and PvP".

/// A boss fight's area (see the notes at the top of EncounterArea.swift).
public struct EncounterArea: Component, Equatable, Sendable {
    public static let componentName = "EncounterArea"
    public static var fieldHints: [String: FieldHints] {
        ["boss": FieldHints(tooltip: "The boss: combat with it starts the encounter"),
         "radius": FieldHints(range: 0...500, step: 0.5, tooltip: "Meters around this entity that are inside the encounter"),
         "height": FieldHints(range: 0...500, step: 0.5, tooltip: "Meters above and below that are inside (0: any height)"),
         "doors": FieldHints(tooltip: "Names of entities with a Door, closed and locked while the fight runs"),
         "phases": FieldHints(tooltip: "Boss health percents that raise an encounterPhase event (75, 50, 25…)"),
         "pullAdds": FieldHints(tooltip: "Mobs inside the area join the fight when it starts"),
         "enrage": FieldHints(range: 0...3600, step: 1, tooltip: "Seconds after the pull the boss enrages (0: never)"),
         "enrageMultiplier": FieldHints(range: 1...100, step: 0.5, tooltip: "Damage the enraged boss deals, times this"),
         "lockoutID": FieldHints(tooltip: "The boss's id in raid lockouts (empty: the boss's name)")]
    }

    public var boss: EntityRef
    public var radius: Float
    public var height: Float
    public var doors: [String]
    public var phases: [Float]
    public var pullAdds: Bool
    /// Seconds from the pull to the enrage (0: none).
    public var enrage: Float
    public var enrageMultiplier: Float
    /// The boss's id in raid lockouts (empty: the boss's `Name`).
    public var lockoutID: String

    public init(boss: EntityRef = .none, radius: Float = 30, height: Float = 0, doors: [String] = [], phases: [Float] = [],
                pullAdds: Bool = false, enrage: Float = 0, enrageMultiplier: Float = 5, lockoutID: String = "") {
        self.boss = boss
        self.radius = radius
        self.height = height
        self.doors = doors
        self.phases = phases
        self.pullAdds = pullAdds
        self.enrage = enrage
        self.enrageMultiplier = enrageMultiplier
        self.lockoutID = lockoutID
    }

    private enum CodingKeys: String, CodingKey { case boss, radius, height, doors, phases, pullAdds, enrage, enrageMultiplier, lockoutID }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(boss: try c.decodeIfPresent(EntityRef.self, forKey: .boss) ?? .none, radius: try c.decodeIfPresent(Float.self, forKey: .radius) ?? 30,
                  height: try c.decodeIfPresent(Float.self, forKey: .height) ?? 0, doors: try c.decodeIfPresent([String].self, forKey: .doors) ?? [],
                  phases: try c.decodeIfPresent([Float].self, forKey: .phases) ?? [], pullAdds: try c.decodeIfPresent(Bool.self, forKey: .pullAdds) ?? false,
                  enrage: try c.decodeIfPresent(Float.self, forKey: .enrage) ?? 0,
                  enrageMultiplier: try c.decodeIfPresent(Float.self, forKey: .enrageMultiplier) ?? 5,
                  lockoutID: try c.decodeIfPresent(String.self, forKey: .lockoutID) ?? "")
    }
}

/// Where an encounter is.
public enum EncounterPhase: String, Codable, Sendable {
    case waiting, active, won
}

/// An encounter's live state (`World.encounterStatus`).
public struct EncounterRuntime: Equatable, Sendable {
    public var phase: EncounterPhase = .waiting
    /// Players in the fight.
    public var players: [Entity] = []
    /// Mobs (not the boss) inside the area when it started.
    public var adds: [Entity] = []
    public var spawners: [Entity] = []
    /// Boss health percents already passed.
    public var phasesPassed: [Float] = []
    /// Doors it closed, with whether each was locked before.
    var doors: [(Entity, Bool)] = []
    public var wipes = 0
    /// Mob time (`mobs.time`) of the pull.
    public var startedAt: Double = 0
    public var enraged = false

    public static func == (a: EncounterRuntime, b: EncounterRuntime) -> Bool {
        a.phase == b.phase && a.players == b.players && a.adds == b.adds && a.spawners == b.spawners && a.phasesPassed == b.phasesPassed
            && a.wipes == b.wipes && a.doors.map(\.0) == b.doors.map(\.0)
    }
}

extension World {
    /// Whether `point` is inside `area`'s encounter.
    public func isInside(_ point: Vec3, encounter area: Entity) -> Bool {
        guard let settings = get(EncounterArea.self, for: area) else { return false }
        let c = abilityPosition(area)
        let d = point - c
        if settings.height > 0, Swift.abs(d.y) > settings.height { return false }
        return d.x * d.x + d.z * d.z <= settings.radius * settings.radius
    }

    /// `area`'s live state.
    public func encounterStatus(_ area: Entity) -> EncounterRuntime? { mobs.encounters[area] }

    /// `area`'s boss id in raid lockouts: `lockoutID`, else the boss's name, else the area's.
    public func encounterLockoutID(_ area: Entity) -> String {
        guard let settings = get(EncounterArea.self, for: area) else { return "" }
        if !settings.lockoutID.isEmpty { return settings.lockoutID }
        if let boss = resolve(settings.boss), let name = get(Name.self, for: boss)?.value, !name.isEmpty { return name }
        return get(Name.self, for: area)?.value ?? "boss"
    }

    /// Marks `area`'s encounter won without a fight (a saved raid instance made again): the boss
    /// goes, the doors stay as they are.
    public func completeEncounter(_ area: Entity) {
        guard let settings = get(EncounterArea.self, for: area) else { return }
        var runtime = mobs.encounters[area] ?? EncounterRuntime()
        runtime.phase = .won
        mobs.encounters[area] = runtime
        if let boss = resolve(settings.boss), isAlive(boss) {
            mobs.damageMultipliers[boss] = nil
            despawn(boss)
        }
    }

    /// Resets `area`'s encounter now as a wipe would (boss and adds reset, spawners respawned, doors open).
    public func resetEncounter(_ area: Entity) {
        guard let settings = get(EncounterArea.self, for: area) else { return }
        var runtime = mobs.encounters[area] ?? EncounterRuntime()
        wipe(area, settings, &runtime)
        mobs.encounters[area] = runtime
    }

    func updateEncounters(_ dt: Float) {
        var list: [(Entity, EncounterArea)] = []
        query(EncounterArea.self) { entity, area in list.append((entity, area)) }
        for (area, settings) in list.sorted(by: { $0.0.index < $1.0.index }) {
            var runtime = mobs.encounters[area] ?? EncounterRuntime()
            updateEncounter(area, settings, &runtime)
            mobs.encounters[area] = runtime
        }
        if mobs.encounters.keys.contains(where: { !isAlive($0) || !has(EncounterArea.self, for: $0) }) {
            mobs.encounters = mobs.encounters.filter { isAlive($0.key) && has(EncounterArea.self, for: $0.key) }
        }
    }

    private func playersInside(_ area: Entity) -> [Entity] {
        var out: [Entity] = []
        guard let radius = get(EncounterArea.self, for: area)?.radius else { return [] }
        for entity in unitsNear(abilityPosition(area), radius: radius) {
            guard let health = get(Health.self, for: entity), !health.dead, isInside(abilityPosition(entity), encounter: area) else { continue }
            out.append(entity)
        }
        return out.filter { isPlayerUnit($0) }.sorted { $0.index < $1.index }
    }

    private func updateEncounter(_ area: Entity, _ settings: EncounterArea, _ runtime: inout EncounterRuntime) {
        guard let boss = resolve(settings.boss), isAlive(boss) else { return }
        switch runtime.phase {
        case .won:
            return
        case .waiting:
            guard isLivingUnit(boss), targeting.tables[boss] != nil else { return }
            start(area, settings, boss, &runtime)
        case .active:
            if !isLivingUnit(boss) {
                runtime.phase = .won
                mobs.damageMultipliers[boss] = nil
                openDoors(&runtime)
                mobs.record(MobEvent(kind: .encounterWon, entity: area, other: boss))
                return
            }
            // Latecomers join.
            for player in playersInside(area) where !runtime.players.contains(player) {
                runtime.players.append(player)
                addThreat(0, from: player, on: boss)
            }
            if let health = get(Health.self, for: boss) {
                let percent = health.fraction * 100
                for threshold in settings.phases.sorted(by: >) where percent < threshold && !runtime.phasesPassed.contains(threshold) {
                    runtime.phasesPassed.append(threshold)
                    mobs.record(MobEvent(kind: .encounterPhase, entity: area, other: boss, value: threshold))
                }
            }
            if settings.enrage > 0, !runtime.enraged, mobs.time - runtime.startedAt >= Double(settings.enrage) {
                runtime.enraged = true
                mobs.damageMultipliers[boss] = Swift.max(settings.enrageMultiplier, 0)
                mobs.record(MobEvent(kind: .encounterEnrage, entity: area, other: boss, value: settings.enrage))
            }
            let fighting = runtime.players.filter { isLivingUnit($0) && isInside(abilityPosition($0), encounter: area) }
            if fighting.isEmpty || targeting.tables[boss] == nil || isEvading(boss) {
                wipe(area, settings, &runtime)
            }
        }
    }

    private func start(_ area: Entity, _ settings: EncounterArea, _ boss: Entity, _ runtime: inout EncounterRuntime) {
        runtime.phase = .active
        runtime.phasesPassed = []
        runtime.startedAt = mobs.time
        runtime.enraged = false
        runtime.players = playersInside(area)
        for unit in targeting.tables[boss]?.entries.map(\.unit) ?? [] where !runtime.players.contains(unit) && isPlayerUnit(unit) {
            runtime.players.append(unit)
        }
        for player in runtime.players { addThreat(0, from: player, on: boss) }
        var adds: [Entity] = []
        query(MobBehavior.self) { entity, _ in
            if entity != boss, isInside(abilityPosition(entity), encounter: area) { adds.append(entity) }
        }
        runtime.adds = adds.sorted { $0.index < $1.index }
        var spawners: [Entity] = []
        query(Spawner.self) { entity, _ in if isInside(abilityPosition(entity), encounter: area) { spawners.append(entity) } }
        runtime.spawners = spawners.sorted { $0.index < $1.index }
        if settings.pullAdds {
            for add in runtime.adds where isLivingUnit(add) {
                for player in runtime.players { addThreat(0, from: player, on: add) }
            }
        }
        // Doors close and lock.
        runtime.doors = []
        var named: [(Entity, String)] = []
        query(Door.self, Name.self) { entity, _, name in named.append((entity, name.value)) }
        for (door, name) in named.sorted(by: { $0.0.index < $1.0.index }) where settings.doors.contains(name) {
            let wasLocked = get(Door.self, for: door)?.locked ?? false
            runtime.doors.append((door, wasLocked))
            modify(Door.self, for: door) { d in
                d.open = false
                d.locked = true
            }
        }
        mobs.record(MobEvent(kind: .encounterStart, entity: area, other: boss, value: Float(runtime.players.count)))
    }

    private func openDoors(_ runtime: inout EncounterRuntime) {
        for (door, wasLocked) in runtime.doors where isAlive(door) {
            modify(Door.self, for: door) { d in
                d.locked = wasLocked
                d.open = true
            }
        }
        runtime.doors = []
    }

    private func wipe(_ area: Entity, _ settings: EncounterArea, _ runtime: inout EncounterRuntime) {
        runtime.enraged = false
        if let boss = resolve(settings.boss) { mobs.damageMultipliers[boss] = nil }
        if let boss = resolve(settings.boss), isAlive(boss) {
            if get(Health.self, for: boss)?.dead == true { modify(Health.self, for: boss) { $0.dead = false } }
            if has(MobBehavior.self, for: boss) { resetMob(boss) } else { reviveInPlace(boss) }
        }
        for add in runtime.adds where isAlive(add) {
            if has(MobBehavior.self, for: add) {
                if get(Health.self, for: add)?.dead == true { modify(Health.self, for: add) { $0.dead = false } }
                resetMob(add)
            }
        }
        for spawner in runtime.spawners where isAlive(spawner) { resetSpawner(spawner) }
        openDoors(&runtime)
        runtime.phase = .waiting
        runtime.players = []
        runtime.adds = []
        runtime.spawners = []
        runtime.phasesPassed = []
        runtime.wipes += 1
        mobs.record(MobEvent(kind: .encounterWipe, entity: area, other: resolve(settings.boss)))
    }

    private func reviveInPlace(_ unit: Entity) {
        clearThreat(of: unit)
        modify(Health.self, for: unit) { h in
            h.current = h.max
            h.dead = false
        }
    }
}
