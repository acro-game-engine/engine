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
