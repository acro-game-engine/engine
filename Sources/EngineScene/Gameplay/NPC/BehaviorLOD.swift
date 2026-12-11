// Behavior tree LOD and sleep zones (ACRO_NEEDS item 6): on a zone server most mobs are far
// from every player, and nothing they do there is seen. With `World.behaviorLOD` set, the
// behavior tree system ("behaviorTrees", EngineRendering/AI) ticks a tree
//
// - at its own rate when a player unit (`isPlayerUnit`, from the unit grid) is within
//   `fullRadius`, or when its entity is in a fight (`MobUnitState.mode` not idle) or has a
//   threat table;
// - at `reducedRate` ticks per second (still moving every frame) within `sleepRadius`;
// - not at all beyond: asleep, it neither ticks nor moves nor takes part in crowd avoidance,
//   so an idle mob far from players costs a grid lookup. It wakes when a player comes within
//   `sleepRadius` (or it gets a fight: a pull from a distance, a DoT), carrying on where it was.
//
// The "mobs" system needs no LOD of its own: an idle mob's aggro check asks the unit grid for
// players within its aggro radius, which is empty far from players.
import EngineCore

/// How far from players behavior trees slow down and sleep (`World.behaviorLOD`).
public struct BehaviorLODSettings: Codable, Equatable, Sendable {
    /// Meters from the nearest player within which a tree ticks at its own rate.
    public var fullRadius: Float
    /// Meters beyond which a tree sleeps (no ticks, no movement); between the two it ticks at `reducedRate`.
    public var sleepRadius: Float
    /// Ticks per second between `fullRadius` and `sleepRadius`.
    public var reducedRate: Double
    /// Path replans (a chased target moved, a path got old) per run of the behavior tree system;
    /// the rest keep following their path until a later frame. First paths are never held
    /// back. 0: no limit.
    public var pathRequestsPerFrame: Int

    public init(fullRadius: Float = 60, sleepRadius: Float = 150, reducedRate: Double = 2, pathRequestsPerFrame: Int = 48) {
        self.fullRadius = fullRadius
        self.sleepRadius = sleepRadius
        self.reducedRate = reducedRate
        self.pathRequestsPerFrame = pathRequestsPerFrame
    }

    /// The level for a tree `distance` meters from the nearest player (nil: no player).
    public func level(distance: Float?, inFight: Bool) -> BehaviorLODLevel {
        if inFight { return .full }
        guard let distance else { return .asleep }
        if distance <= fullRadius { return .full }
        return distance <= Swift.max(sleepRadius, fullRadius) ? .reduced : .asleep
    }
}

public enum BehaviorLODLevel: String, Codable, Sendable {
    case full, reduced, asleep
}

/// Trees at each level on the behavior tree system's last run (`World.behaviorLODStats`).
public struct BehaviorLODStats: Codable, Equatable, Sendable {
    public var full = 0
    public var reduced = 0
    public var asleep = 0
    /// Trees that ticked (ran their root) on the last run.
    public var ticked = 0
    /// Navigation path queries made, their total time, and replans held for a later frame.
    public var pathQueries = 0
    public var pathMilliseconds: Double = 0
    public var pathsDeferred = 0
    /// Path requests the current run may still make (set by the system each run).
    public var pathRequestsLeft = Int.max
    public init() {}
}

/// Positions of player units, bucketed for "how far is the nearest player" (the behavior
/// tree LOD): built once per system run from the unit grid.
public struct PlayerProximity {
    private let cellSize: Float
    private var cells: [Int64: [Vec3]] = [:]
    public let isEmpty: Bool

    public init(players: [Vec3], cellSize: Float) {
        self.cellSize = Swift.max(cellSize, 1)
        for p in players { cells[Self.key(Self.cell(p.x, self.cellSize), Self.cell(p.z, self.cellSize)), default: []].append(p) }
        isEmpty = players.isEmpty
    }

    private static func cell(_ v: Float, _ size: Float) -> Int32 {
        let c = (v / size).rounded(.down)
        return Int32(clamping: Int(c.isFinite ? Swift.max(Swift.min(c, 1e9), -1e9) : 0))
    }

    private static func key(_ x: Int32, _ z: Int32) -> Int64 { Int64(x) << 32 | Int64(UInt32(bitPattern: z)) }

    /// The XZ distance to the nearest player within `cellSize` of `point` (nil: none that close).
    public func nearestDistance(to point: Vec3) -> Float? {
        guard !isEmpty else { return nil }
        let cx = Self.cell(point.x, cellSize), cz = Self.cell(point.z, cellSize)
        var best: Float?
        for x in (cx &- 1)...(cx &+ 1) {
            for z in (cz &- 1)...(cz &+ 1) {
                for p in cells[Self.key(x, z)] ?? [] {
                    let dx = p.x - point.x, dz = p.z - point.z
                    let d = (dx * dx + dz * dz).squareRoot()
                    if d < (best ?? .infinity) { best = d }
                }
            }
        }
        return best.flatMap { $0 <= cellSize ? $0 : nil }
    }
}

extension World {
    /// The positions of the player units (`isPlayerUnit`) in the unit grid.
    public func playerUnitPositions() -> [Vec3] {
        unitsNear(.zero, radius: .infinity, playersOnly: true).compactMap { unit in
            guard let health = get(Health.self, for: unit), !health.dead else { return nil }
            return abilityPosition(unit)
        }
    }

    /// Whether `entity` is in a fight as far as the behavior tree LOD is concerned: a mob not
    /// idle (fighting, fleeing, evading) or anything with a threat table.
    public func isInFightForLOD(_ entity: Entity) -> Bool {
        if let mode = mobs.units[entity]?.mode, mode != .idle, mode != .dead { return true }
        return targeting.tables[entity] != nil
    }
}
