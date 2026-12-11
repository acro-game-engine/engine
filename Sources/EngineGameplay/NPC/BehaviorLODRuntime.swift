// The behavior tree LOD (see EngineScene's BehaviorLOD.swift for what it does and its settings).
import EngineCore
import EngineScene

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
