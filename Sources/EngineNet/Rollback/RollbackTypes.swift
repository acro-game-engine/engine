// Rollback netcode (Roadmap 10C): the types a `RollbackSession` is set up with and reports.
// See RollbackSession.swift and docs/Networking.md "Rollback netcode".
import EngineCore
import EngineScene

/// One player's input for one tick: what a rollback session exchanges, predicts and compares.
/// Keep it small and fixed-size (every tick's input goes to every peer, a few times over).
/// `PadInput` (buttons and a stick in 4 bytes) fits most action and fighting games; declare
/// your own for more.
public protocol RollbackInput: Equatable, Sendable {
    /// The neutral input (nothing pressed): what players have before their first input.
    init()
    /// Bytes `write(to:)` appends; the same for every value.
    static var byteCount: Int { get }
    func write(to bytes: inout [UInt8])
    /// Reads what `write(to:)` wrote (`bytes.count == byteCount`).
    init(bytes: ArraySlice<UInt8>)
    /// Button `index` is held (for Visual Script and tools; default false).
    func isPressed(_ index: Int) -> Bool
    /// Axis `index` in [-1, 1] (for Visual Script and tools; default 0).
    func axis(_ index: Int) -> Float
}

extension RollbackInput {
    public func isPressed(_ index: Int) -> Bool { false }
    public func axis(_ index: Int) -> Float { 0 }
}

/// Sixteen buttons and a stick quantized to -127...127, in 4 bytes. Axis 0 is x (right), 1 is y (up).
public struct PadInput: RollbackInput, Codable, Hashable {
    public var buttons: UInt16
    public var x: Int8
    public var y: Int8

    public init() { self.init(buttons: 0, x: 0, y: 0) }

    public init(buttons: UInt16, x: Int8 = 0, y: Int8 = 0) {
        self.buttons = buttons
        self.x = x
        self.y = y
    }

    /// Quantizes `stick` (each axis clamped to [-1, 1]) and sets `pressed` buttons.
    public init(stick: Vec2, pressed: [Int] = []) {
        func quantize(_ v: Float) -> Int8 { Int8((min(max(v, -1), 1) * 127).rounded()) }
        self.init(buttons: pressed.reduce(0) { $0 | ($1 >= 0 && $1 < 16 ? 1 << UInt16($1) : 0) }, x: quantize(stick.x), y: quantize(stick.y))
    }

    public static let byteCount = 4

    public func write(to bytes: inout [UInt8]) {
        bytes.append(UInt8(buttons & 0xFF))
        bytes.append(UInt8(buttons >> 8))
        bytes.append(UInt8(bitPattern: x))
        bytes.append(UInt8(bitPattern: y))
    }

    public init(bytes: ArraySlice<UInt8>) {
        let b = Array(bytes)
        self.init(buttons: UInt16(b[0]) | UInt16(b[1]) << 8, x: Int8(bitPattern: b[2]), y: Int8(bitPattern: b[3]))
    }

    public func isPressed(_ index: Int) -> Bool { index >= 0 && index < 16 && buttons & (1 << UInt16(index)) != 0 }

    public func axis(_ index: Int) -> Float {
        switch index {
        case 0: Float(x) / 127
        case 1: Float(y) / 127
        default: 0
        }
    }

    /// The stick as a vector, each axis in [-1, 1].
    public var stick: Vec2 { Vec2(axis(0), axis(1)) }

    public mutating func set(_ index: Int, _ pressed: Bool) {
        guard index >= 0 && index < 16 else { return }
        if pressed { buttons |= 1 << UInt16(index) } else { buttons &= ~(1 << UInt16(index)) }
    }
}

/// Who plays in each slot of a match. Every peer lists the same players in the same order (the
/// lobby's join order, `RollbackLobby.players`), each seeing itself as `.local`.
public enum RollbackPlayer: Equatable, Sendable {
    /// Played on this machine (several local players share the screen).
    case local
    /// Played on the peer at `PeerID` of the session's transport.
    case remote(PeerID)
}

/// How a `RollbackSession` runs. Every peer of a match must use the same `inputDelay`,
/// `tickRate`, `seed` and `matchID`.
public struct RollbackSettings: Sendable {
    /// Ticks between sampling a local input and the tick it applies to: more hides latency
    /// without rollbacks, less feels more responsive. 2 (33 ms at 60 Hz) suits online fighting games.
    public var inputDelay = 2
    /// How far the simulation runs ahead of the last remote input it has before it waits; also
    /// the longest rollback. Snapshots of the last `maxPrediction + 2` ticks are kept.
    public var maxPrediction = 8
    /// Ticks per second (sets `world.fixedTimestep`).
    public var tickRate = 60.0
    /// `world.random`'s seed.
    public var seed: UInt64 = 1
    /// Packets of other matches on the same transport are ignored.
    public var matchID: UInt32 = 0
    /// A state hash every this many ticks, exchanged once every input up to it is known.
    public var hashInterval = 10
    /// Desync debug mode: keeps a hash per entity and component for the hashed ticks, and on a
    /// mismatch asks the peer for its list, so the report names the entities and components
    /// that differ (`RollbackDesyncReport.differences`).
    public var desyncDebug = false
    /// Sync test: after every tick, roll back this many ticks and resimulate them, comparing the
    /// state hashes. Nondeterminism (wall-clock time, unseeded random numbers, state outside the
    /// world) shows up within a few ticks without a second peer. nil: off.
    public var syncTest: Int?
    /// At most this many ticks per frame (a slow frame catches up over several).
    public var maxTicksPerFrame = 4
    /// Seconds without a packet from a peer before the session ends (`.disconnected`).
    public var disconnectTimeout = 5.0
    /// Which components the state hash covers (default: every serialized one).
    public var hashIncludes: (@Sendable (any Component.Type) -> Bool)?

    public init(inputDelay: Int = 2, maxPrediction: Int = 8, tickRate: Double = 60, seed: UInt64 = 1, matchID: UInt32 = 0) {
        self.inputDelay = inputDelay
        self.maxPrediction = maxPrediction
        self.tickRate = tickRate
        self.seed = seed
        self.matchID = matchID
    }
}

/// What a session has done so far.
public struct RollbackStats: Codable, Equatable, Sendable {
    /// Ticks run for the first time.
    public var ticks = 0
    /// Ticks run with at least one remote input predicted.
    public var predictedTicks = 0
    /// Rollbacks (a remote input differed from its prediction), ticks they resimulated, the most
    /// in one, and the last one's length.
    public var rollbacks = 0
    public var resimulatedTicks = 0
    public var maxRollbackTicks = 0
    public var lastRollbackTicks = 0
    /// Time spent rolling back (restore plus resimulation), seconds: the last one, the longest, the total.
    public var lastRollbackSeconds = 0.0
    public var maxRollbackSeconds = 0.0
    public var rollbackSeconds = 0.0
    /// Snapshots taken and the time they took, seconds.
    public var snapshots = 0
    public var snapshotSeconds = 0.0
    /// Frames that ran no tick because the remote inputs were `maxPrediction` behind.
    public var stalledFrames = 0
    /// Ticks held back to let a slower peer catch up.
    public var timeSyncWaits = 0
    /// State hashes compared with a peer's, and sync-test comparisons.
    public var hashChecks = 0
    public var syncTestChecks = 0
    public var packetsSent = 0
    public var packetsReceived = 0
    public var bytesSent = 0

    public init() {}

    /// Mean time of one snapshot, seconds.
    public var meanSnapshotSeconds: Double { snapshots > 0 ? snapshotSeconds / Double(snapshots) : 0 }
}

/// The first tick whose state differs between two peers, or between a run and its sync-test
/// resimulation (`RollbackSession.desync`).
public struct RollbackDesyncReport: Codable, Equatable, Sendable {
    public enum Kind: String, Codable, Sendable {
        /// A peer's state hash differs.
        case peer
        /// Resimulating the same ticks with the same inputs gave another state (sync test).
        case syncTest
    }

    public var kind: Kind
    /// The first compared tick that differs (`World.currentTick` after it), and the last one
    /// compared before it that matched (the divergence is in between when hashes are sparse).
    public var tick: Int
    public var lastMatchingTick: Int?
    /// The remote player compared with (nil: sync test).
    public var player: Int?
    /// This side's hash and the other's (the peer's, or the resimulation's).
    public var localHash: UInt64
    public var otherHash: UInt64
    /// Entities and components that differ (desync debug mode and sync tests; empty until the
    /// peer's list arrives, see `detailsComplete`).
    public var differences: [Difference]
    public var detailsComplete: Bool

    public struct Difference: Codable, Equatable, Sendable {
        public var entity: Entity
        public var component: String
        /// "value" (both have it, different), "missingHere" or "missingThere".
        public var kind: String
    }

    /// The differences between two `stateHashItems` lists (here, there), in entity and name order.
    public static func differences(here: [StateHashItem], there: [StateHashItem]) -> [Difference] {
        struct Key: Hashable { var entity: Entity; var component: String }
        var theirs: [Key: UInt64] = [:]
        for item in there { theirs[Key(entity: item.entity, component: item.component)] = item.hash }
        var out: [Difference] = []
        var seen = Set<Key>()
        for item in here {
            let key = Key(entity: item.entity, component: item.component)
            seen.insert(key)
            if let other = theirs[key] {
                if other != item.hash { out.append(Difference(entity: item.entity, component: item.component, kind: "value")) }
            } else {
                out.append(Difference(entity: item.entity, component: item.component, kind: "missingThere"))
            }
        }
        for item in there where !seen.contains(Key(entity: item.entity, component: item.component)) {
            out.append(Difference(entity: item.entity, component: item.component, kind: "missingHere"))
        }
        return out.sorted { ($0.entity.index, $0.entity.generation, $0.component) < ($1.entity.index, $1.entity.generation, $1.component) }
    }

    public var summary: String {
        let what = kind == .syncTest ? "sync test: resimulation differs" : "desync with player \(player.map(String.init) ?? "?")"
        let diffs = differences.prefix(4).map { "\($0.entity) \($0.component) (\($0.kind))" }.joined(separator: ", ")
        return "\(what) at tick \(tick)" + (lastMatchingTick.map { " (last match \($0))" } ?? "")
            + (diffs.isEmpty ? "" : ": " + diffs + (differences.count > 4 ? " and \(differences.count - 4) more" : ""))
    }
}
