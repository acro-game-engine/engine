// The shared spatial index of units (ACRO_NEEDS item 6): every entity with `Health` on a uniform
// grid on the XZ plane, so "who is near here" costs the units in a few cells instead of a scan
// of every unit. Mob aggro (`aggroCandidate`), social aggro (`callForHelp`), tab targeting,
// area abilities (`abilityTargets`), a staying pet's target, a spawner's dynamic respawn
// (`playersNear`) and encounter areas use it, as does the behavior tree LOD (BehaviorTreeLOD).
//
// - Built at most once per stage run (`World.run(_:)`), on the first query: a server tick
//   builds it once in `.update` for all of those systems. A system called outside
//   `World.update` (tests, tools) builds it once per call (`World.asStageRun`).
// - Positions are the units' world positions when it was built; units move while the stage
//   runs, so a query reaches `slack` meters further and callers test exact distances on live
//   positions. A unit spawned or teleported during the stage is found from the next one.
// - Results are sorted by entity index, so systems give the same results as their old scans
//   (which walked the `Health` store) for ties.
import EngineCore

/// The units of a world on a grid (see the notes at the top of UnitGrid.swift; `World.unitGrid`).
@MainActor
public final class UnitGrid {
    /// Cell edge in meters (XZ).
    public var cellSize: Float = 16 {
        didSet { built = nil }
    }
    /// Meters every query reaches beyond its radius (units move while a stage runs).
    public var slack: Float = 2
    /// Times the grid was built (for tests and the profiler).
    public private(set) var rebuilds = 0
    /// Units in the grid as of its last build.
    public var count: Int { entities.count }

    private var built: UInt64?
    // Units sorted by (cell, entity index); `cells` maps a cell to its range.
    private var entities: [Entity] = []
    private var xs: [Float] = []
    private var zs: [Float] = []
    private var players: [Bool] = []
    private var cells: [Int64: Range<Int>] = [:]

    public init() {}

    /// Forgets the grid: the next query builds it again.
    public func invalidate() { built = nil }

    private func cell(_ v: Float) -> Int32 {
        let c = (v / cellSize).rounded(.down)
        return Int32(clamping: Int(c.isFinite ? Swift.max(Swift.min(c, 1e9), -1e9) : 0))
    }

    private static func key(_ x: Int32, _ z: Int32) -> Int64 { Int64(x) << 32 | Int64(UInt32(bitPattern: z)) }

    func rebuildIfNeeded(_ world: World) {
        if world.stageRun != 0, built == world.stageRun { return }
        rebuild(world)
        built = world.stageRun == 0 ? nil : world.stageRun
    }

    private func rebuild(_ world: World) {
        rebuilds += 1
        var items: [(key: Int64, entity: Entity, x: Float, z: Float)] = []
        items.reserveCapacity(entities.count)
        // Another zone server's units, mirrored read-only (ACRO_NEEDS 16), aren't units here: mobs
        // don't aggro on them, area effects and tab targeting skip them.
        let mirrors = world.count(of: ZoneMirror.self) > 0
        world.query(Health.self) { entity, _ in
            if mirrors, world.has(ZoneMirror.self, for: entity) { return }
            let p = world.abilityPosition(entity)
            items.append((Self.key(cell(p.x), cell(p.z)), entity, p.x, p.z))
        }
        Self.sortItems(&items)
        entities = items.map(\.entity)
        xs = items.map(\.x)
        zs = items.map(\.z)
        players = entities.map { world.isPlayerUnit($0) }
        cells.removeAll(keepingCapacity: true)
        var start = 0
        while start < items.count {
            var end = start + 1
            while end < items.count, items[end].key == items[start].key { end += 1 }
            cells[items[start].key] = start..<end
            start = end
        }
    }

    /// The units within `radius` (+ `slack`, on the XZ plane) of `point` as built, sorted by entity index.
    func units(near point: Vec3, radius: Float, playersOnly: Bool) -> [Entity] {
        guard !entities.isEmpty, radius >= 0 else { return [] }
        guard radius.isFinite else {
            var all = entities.indices.filter { !playersOnly || players[$0] }.map { entities[$0] }
            Self.sortByIndex(&all)
            return all
        }
        let reach = radius + slack
        let reachSquared = reach * reach
        let x0 = cell(point.x - reach), x1 = cell(point.x + reach)
        let z0 = cell(point.z - reach), z1 = cell(point.z + reach)
        var found: [Entity] = []
        func take(_ range: Range<Int>) {
            for i in range where !playersOnly || players[i] {
                let dx = xs[i] - point.x, dz = zs[i] - point.z
                if dx * dx + dz * dz <= reachSquared { found.append(entities[i]) }
            }
        }
        let span = (Int64(x1) - Int64(x0) + 1) * (Int64(z1) - Int64(z0) + 1)
        if span > Int64(cells.count) {
            // Wider than the occupied cells: walk those.
            for range in cells.values { take(range) }
        } else {
            for x in x0...x1 {
                for z in z0...z1 {
                    if let range = cells[Self.key(x, z)] { take(range) }
                }
            }
        }
        Self.sortByIndex(&found)
        return found
    }

    // Nonisolated: a closure in main-actor code checks the executor on every comparison.
    nonisolated private static func sortItems(_ items: inout [(key: Int64, entity: Entity, x: Float, z: Float)]) {
        items.sort { $0.key != $1.key ? $0.key < $1.key : $0.entity.index < $1.entity.index }
    }

    nonisolated private static func sortByIndex(_ entities: inout [Entity]) {
        entities.sort { $0.index < $1.index }
    }
}

extension World {
    /// The units (entities with `Health`, dead ones too) within about `radius` meters of `point`
    /// on the XZ plane, sorted by entity index, from the unit grid (`unitGrid`): a superset
    /// (positions as of the grid's build, `slack` further), so test exact distances on live
    /// positions. `playersOnly`: only units `isPlayerUnit` counted as players when it was built.
    public func unitsNear(_ point: Vec3, radius: Float, playersOnly: Bool = false) -> [Entity] {
        unitGrid.rebuildIfNeeded(self)
        return unitGrid.units(near: point, radius: radius, playersOnly: playersOnly)
    }

    /// Runs `body` as a stage run when no stage is running (a system called outside
    /// `update(dt:)`, a server handling a tick's requests), so the unit grid is built once for
    /// the call instead of once per query.
    public func asStageRun<T>(_ body: () -> T) -> T {
        guard stageRun == 0 else { return body() }
        stageRuns &+= 1
        stageRun = stageRuns
        defer { stageRun = 0 }
        return body()
    }
}
