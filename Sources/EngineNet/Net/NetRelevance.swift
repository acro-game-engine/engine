// Interest management (ACRO_NEEDS item 2, Roadmap 4B): which replicated entities each client
// gets, how often, and with which components. See docs/Networking.md "Interest management".
//
// With `NetServer.relevance` set, every snapshot puts the replicated entities into a uniform
// grid on the XZ plane (`cellSize`) and gives each client the entities within `radius` of its
// viewpoint (its player entity, `NetServer.players`, or `NetServer.viewpoints`), plus entities
// with a bigger `Replicated.relevanceRadius` that reach it, `Replicated.alwaysRelevant` ones,
// its own entities and the set the game names in `NetServer.relevantTo` (group members). An
// entity stays relevant until it is `hysteresis` farther than its radius, so walking along the
// edge doesn't spawn and despawn it every snapshot. `NetServer.isVisible` can hide entities
// from a client whatever the distance (per-player phasing, item 12).
//
// Each client's snapshot is a delta of its own filtered state against what it acknowledged, so
// entering relevance is a spawn (the full entity) and leaving it a removal, and both survive
// loss like any other change. Changes of an entity are sent at most at the rate of its distance
// band (`bands`: 20 Hz near, 10 Hz, 5 Hz far by default); under `NetServer.bandwidthLimit` the
// per-client priority accumulator (weighted by distance) decides what fits.
//
// Components whose type is `ReplicationScoped` with `.owner` (Attributes, Inventory) go only
// to the entity's owner, with or without `relevance`.
import EngineCore
import EngineGraphics
import EnginePhysics
import EngineScene
import EngineGameplay

/// One distance band: entities within `distance` of the viewpoint are updated at most `rate`
/// times per second (and get priority by distance under a budget).
public struct NetUpdateBand: Codable, Equatable, Sendable {
    public var distance: Float
    public var rate: Double
    public init(distance: Float, rate: Double) {
        self.distance = distance
        self.rate = rate
    }
}

/// How `NetServer` picks each client's entities. See NetRelevance.swift.
public struct NetRelevanceSettings: Codable, Equatable, Sendable {
    /// Grid cell size (meters, XZ). About a third of the radius is a good start.
    public var cellSize: Float
    /// Default relevance radius (meters) around a client's viewpoint.
    public var radius: Float
    /// An entity leaves relevance only past its radius times (1 + hysteresis).
    public var hysteresis: Float
    /// Update rate by distance, nearest first; past the last band's distance the last rate
    /// applies. Empty: every change in every snapshot.
    public var bands: [NetUpdateBand]
    /// Hooks that react to entities entering a client's relevance (catch-up events: auras,
    /// cast bars, threat tables) hear about it this long after the client acknowledged the
    /// snapshot that spawned it, so the client has shown the entity by then (its interpolation
    /// delay, 0.1 s by default, plus a margin).
    public var enterNotificationDelay: Double

    public init(cellSize: Float = 32, radius: Float = 100, hysteresis: Float = 0.1,
                bands: [NetUpdateBand] = NetRelevanceSettings.defaultBands, enterNotificationDelay: Double = 0.2) {
        self.cellSize = cellSize
        self.radius = radius
        self.hysteresis = hysteresis
        self.bands = bands
        self.enterNotificationDelay = enterNotificationDelay
    }

    /// 20 Hz within 30 m, 10 Hz within 60 m, 5 Hz beyond.
    public static let defaultBands = [NetUpdateBand(distance: 30, rate: 20), NetUpdateBand(distance: 60, rate: 10),
                                      NetUpdateBand(distance: .infinity, rate: 5)]

    /// The update interval (seconds) at `distance`; 0: every snapshot.
    func interval(at distance: Float) -> Double {
        guard let band = bands.first(where: { distance <= $0.distance }) ?? bands.last, band.rate > 0 else { return 0 }
        return 1 / band.rate
    }

    /// Priority weight by distance (2 at the viewpoint, 0.5 at the radius and beyond).
    func weight(at distance: Float, radius: Float) -> Float {
        0.5 + 1.5 * max(0, 1 - distance / max(radius, 0.001))
    }
}

/// Entities entering and leaving one client's relevance (see `NetServer.onRelevanceChange`).
/// `entered`: the client acknowledged a snapshot with them and has had time to show them;
/// `left`: they went out of its relevance (the client despawns them).
public struct NetRelevanceChange: Equatable, Sendable {
    public var client: NetClientID
    public var entered: [EntityID]
    public var left: [EntityID]
}

/// What interest management did for one client: the network debugger's numbers
/// (`NetServer.relevanceStats(for:)`, `net.stats`, `net.relevance`).
public struct NetRelevanceStats: Codable, Equatable, Sendable {
    /// Entities in the client's view now (relevant and visible).
    public var relevantEntities = 0
    /// Spawns (entered relevance) and despawns (left it) since connecting.
    public var entered = 0
    public var left = 0
    /// Changed entities a snapshot had no room for under the budget, since connecting, and in
    /// the last snapshot.
    public var droppedByBudget = 0
    public var lastDroppedByBudget = 0
    /// Changed entities held back because their distance band wasn't due, since connecting.
    public var heldByRate = 0
    /// About how many snapshot bytes each component took per second (smoothed over ~1 s; entity
    /// headers count as "(entity)", removals as "(removed)").
    public var bytesPerSecondByComponent: [String: Double] = [:]
    /// The same since connecting.
    public var bytesByComponent: [String: Int] = [:]
    /// The entities taking the most snapshot bytes per second, most first (at most 10; see
    /// `NetServer.entityBandwidth(for:limit:)` for all of them).
    public var topEntities: [NetEntityBandwidth]?

    public init() {}
}

/// One entity as a client sees it (`NetServer.relevance(of:)`, the `net.relevance` tool).
public struct NetRelevantEntity: Codable, Equatable, Sendable {
    public var id: EntityID
    /// Meters from the client's viewpoint (nil: no viewpoint, or no Transform).
    public var distance: Float?
    /// Why it is relevant: "radius", "always", "own", "relevantTo", "parent", "everything"
    /// (no `relevance` settings: every entity goes to every client).
    public var reason: String
    /// The components this client gets (owner-only ones only for the owner).
    public var components: [String]
    /// Seconds between updates for its distance band (0: every snapshot).
    public var updateInterval: Double
    /// The client has acknowledged a snapshot with it.
    public var acknowledged: Bool
    /// About how many snapshot bytes per second it takes to this client (nil: none lately).
    public var bytesPerSecond: Double?
}

/// A uniform grid on the XZ plane over entity indices.
struct NetRelevanceGrid {
    let cellSize: Float
    private(set) var cells: [Int64: [Int32]] = [:]

    init(cellSize: Float) { self.cellSize = max(cellSize, 0.5) }

    private func cell(_ v: Float) -> Int32 {
        let c = (v / cellSize).rounded(.down)
        return Int32(clamping: Int(c.isFinite ? max(min(c, 1e9), -1e9) : 0))
    }

    private static func key(_ x: Int32, _ z: Int32) -> Int64 { Int64(x) << 32 | Int64(UInt32(bitPattern: z)) }

    mutating func insert(_ index: Int32, at position: Vec3) {
        cells[Self.key(cell(position.x), cell(position.z)), default: []].append(index)
    }

    /// The occupied cells overlapping the square around `center` (their entity indices).
    func cells(near center: Vec3, radius: Float) -> [[Int32]] {
        let x0 = cell(center.x - radius), x1 = cell(center.x + radius)
        let z0 = cell(center.z - radius), z1 = cell(center.z + radius)
        guard x1 >= x0, z1 >= z0 else { return [] }
        var found: [[Int32]] = []
        if Int64(x1 - x0 + 1) * Int64(z1 - z0 + 1) > Int64(cells.count) {
            // A radius wider than the occupied cells: walk the cells instead.
            for (key, indices) in cells {
                let x = Int32(truncatingIfNeeded: key >> 32), z = Int32(bitPattern: UInt32(truncatingIfNeeded: key))
                if x >= x0, x <= x1, z >= z0, z <= z1 { found.append(indices) }
            }
            return found
        }
        for x in x0...x1 {
            for z in z0...z1 {
                if let indices = cells[Self.key(x, z)] { found.append(indices) }
            }
        }
        return found
    }
}

/// Smoothed bytes-per-second per key: per component name (`NetComponentRates`) or per entity
/// (`NetEntityRates`, the network debugger's bandwidth by entity).
struct NetByteRates<Key: Hashable> {
    var rates: [Key: Double] = [:]
    var totals: [Key: Int] = [:]

    mutating func record(_ bytes: [Key: Int], dt: Double) {
        let alpha = min(1, max(dt, 0) / 1.0)
        for key in Set(rates.keys).union(bytes.keys) {
            let sample = Double(bytes[key] ?? 0) / max(dt, 0.001)
            let next = (rates[key] ?? 0) + (sample - (rates[key] ?? 0)) * alpha
            rates[key] = next < 0.5 && bytes[key] == nil ? nil : next
        }
        for (key, count) in bytes { totals[key, default: 0] += count }
    }

    /// Forgets `key`'s rate and total (an entity that left the client).
    mutating func forget(_ key: Key) {
        rates[key] = nil
        totals[key] = nil
    }
}

typealias NetComponentRates = NetByteRates<String>
typealias NetEntityRates = NetByteRates<EntityID>

/// One entity's share of the snapshots sent to a client (`NetServer.entityBandwidth(for:)`, the
/// network debugger's bandwidth by entity): its header, components, parent link and removal.
public struct NetEntityBandwidth: Codable, Equatable, Sendable {
    public var id: EntityID
    /// About how many snapshot bytes per second it takes (smoothed over ~1 s).
    public var bytesPerSecond: Double
    /// Snapshot bytes since it last entered the client's view (or since connecting).
    public var bytes: Int

    public init(id: EntityID, bytesPerSecond: Double, bytes: Int) {
        self.id = id
        self.bytesPerSecond = bytesPerSecond
        self.bytes = bytes
    }
}

extension Health: NetCustomEncoding {
    /// On every unit and resent whenever it changes, so compact (item 2's bandwidth budget):
    /// a flags byte, max and current as floats, then only the fields that differ from their
    /// defaults: 9 bytes plus the team for a typical unit instead of ~150 through the keyed
    /// binary coder.
    public func netEncoded() -> [UInt8] {
        var w = ByteWriter()
        let invulnerable = invulnerableTime != 0 || invulnerableRemaining != 0
        let flags: UInt8 = (ragdollOnDeath ? 1 : 0) | (hitReactions ? 2 : 0) | (dead ? 4 : 0) | (team.isEmpty ? 0 : 8)
            | (resistances.isEmpty ? 0 : 16) | (invulnerable ? 32 : 0) | (removeAfter != 0 ? 64 : 0)
        w.u8(flags)
        w.f32(max)
        w.f32(current)
        if !team.isEmpty { w.string(team) }
        if !resistances.isEmpty {
            w.varint(resistances.count)
            for (type, value) in resistances.sorted(by: { $0.key < $1.key }) {
                w.string(type)
                w.f32(value)
            }
        }
        if invulnerable {
            w.f32(invulnerableTime)
            w.f32(invulnerableRemaining)
        }
        if removeAfter != 0 { w.f32(removeAfter) }
        return w.data
    }

    public static func netDecoded(_ bytes: [UInt8]) throws -> Health {
        var r = ByteReader(bytes)
        let flags = try r.u8()
        guard flags < 128 else { throw NetError.malformed("health flags") }
        var health = Health(max: try r.f32())
        health.current = try r.f32()
        health.ragdollOnDeath = flags & 1 != 0
        health.hitReactions = flags & 2 != 0
        health.dead = flags & 4 != 0
        if flags & 8 != 0 { health.team = try r.string(maxLength: 256) }
        if flags & 16 != 0 {
            let count = try r.varint(max: 256)
            for _ in 0..<count {
                let type = try r.string(maxLength: 256)
                health.resistances[type] = try r.f32()
            }
        }
        if flags & 32 != 0 {
            health.invulnerableTime = try r.f32()
            health.invulnerableRemaining = try r.f32()
        }
        if flags & 64 != 0 { health.removeAfter = try r.f32() }
        guard r.isAtEnd else { throw NetError.malformed("health trailing bytes") }
        return health
    }
}
