// Network debugger (Roadmap 4B): desync replay. A `NetDesyncRecorder` on the server
// (`NetServer.desyncRecorder`) records the replicated state it captures for every snapshot, by
// tick; one on a client (`NetClient.desyncRecorder`) records what that client's world holds
// each time it shows a new tick: every replicated component it was sent, read back from its
// world and encoded the same way. `NetDesyncReport.compare(server:client:)` pairs the frames
// by tick, compares the world hashes, and for the first frame that differs finds the entity and
// component, with both values and a few frames around it.
//
// ```swift
// server.desyncRecorder = NetDesyncRecorder(side: .server)
// client.desyncRecorder = NetDesyncRecorder(side: .client)
// … play …
// let report = NetDesyncReport.compare(server: server.desyncRecorder!, client: client.desyncRecorder!)
// report.divergence?.entity, report.divergence?.component, report.divergence?.tick
// ```
//
// What a client legitimately lacks is not a desync: entities outside its relevance, owner-only
// components of others, and values that are behind because the bandwidth budget or a distance
// band held them (a client value the server had within `lagFrames` ticks before counts as
// behind, not diverged). Transforms are compared as replicated at the tick (the world's is
// interpolated between ticks); components a client predicts (`predictedEntities`) and ignores
// are left out.
import EngineCore
import EngineGraphics
import EnginePhysics
import EngineScene

/// One side's replicated state at one snapshot tick.
public struct NetDesyncFrame: Sendable {
    public var tick: UInt32
    /// Server time of the tick.
    public var time: Double
    /// FNV-1a over every entity's components in id and name order.
    public var hash: UInt64
    /// Each entity's components as encoded for replication (an empty value: the client's world
    /// lacks a component it was sent).
    public var state: NetWorldState

    public init(tick: UInt32, time: Double, state: NetWorldState) {
        self.tick = tick
        self.time = time
        self.state = state
        hash = Self.hash(state)
    }

    /// The hash of `state` (only `entities` when given, and of each only the components in `only`).
    static func hash(_ state: NetWorldState, entities: [EntityID]? = nil, only: ((EntityID) -> [String: [UInt8]]?)? = nil) -> UInt64 {
        var h: UInt64 = 0xCBF2_9CE4_8422_2325
        func mix(_ byte: UInt8) {
            h ^= UInt64(byte)
            h = h &* 0x0000_0100_0000_01B3
        }
        func mix(_ bytes: [UInt8]) {
            for b in bytes { mix(b) }
            mix(0xFF)
        }
        for id in entities ?? state.keys.sorted() {
            guard let components = only?(id) ?? state[id] else { continue }
            withUnsafeBytes(of: id.high.littleEndian) { for b in $0 { mix(b) } }
            withUnsafeBytes(of: id.low.littleEndian) { for b in $0 { mix(b) } }
            for name in components.keys.sorted() {
                mix(Array(name.utf8))
                mix(components[name]!)
            }
        }
        return h
    }
}

/// Records replicated state frame by frame (one frame per snapshot tick) for desync replay.
public final class NetDesyncRecorder {
    public enum Side: String, Codable, Sendable {
        case server, client
    }

    public let side: Side
    /// Frames kept: the oldest go first (1,800 is a minute at 30 Hz).
    public var maxFrames: Int
    /// Whether the side it is attached to records (false: attached but paused).
    public var isRecording = true
    /// Sorted by tick.
    public private(set) var frames: [NetDesyncFrame] = []
    private var index: [UInt32: Int] = [:]
    private var dropped = 0

    public init(side: Side, maxFrames: Int = 1800) {
        self.side = side
        self.maxFrames = max(1, maxFrames)
    }

    /// Records `state` as tick `tick` (a tick recorded again replaces the earlier frame).
    public func record(tick: UInt32, time: Double, state: NetWorldState) {
        guard isRecording else { return }
        let frame = NetDesyncFrame(tick: tick, time: time, state: state)
        if let i = index[tick], frames.indices.contains(i - dropped) {
            frames[i - dropped] = frame
            return
        }
        if let last = frames.last, last.tick > tick { return }  // out of order: ignore
        index[tick] = frames.count + dropped
        frames.append(frame)
        if frames.count > maxFrames {
            let excess = frames.count - maxFrames
            for old in frames.prefix(excess) { index[old.tick] = nil }
            frames.removeFirst(excess)
            dropped += excess
        }
    }

    /// The frame recorded for `tick`.
    public func frame(at tick: UInt32) -> NetDesyncFrame? {
        guard let i = index[tick], frames.indices.contains(i - dropped) else { return nil }
        return frames[i - dropped]
    }

    /// The world hash recorded for `tick`.
    public func hash(at tick: UInt32) -> UInt64? { frame(at: tick)?.hash }

    /// Forgets every frame.
    public func reset() {
        frames = []
        index = [:]
        dropped = 0
    }
}

/// The result of comparing a server's and a client's recordings (`compare(server:client:)`).
public struct NetDesyncReport: Codable, Equatable, Sendable {
    /// Frames each side recorded (as kept).
    public var serverFrames: Int
    public var clientFrames: Int
    /// Client frames whose tick the server recorded too, the first and last of them, and how
    /// many of those had the same hash as the server's state restricted to what the client has.
    public var comparedFrames: Int
    public var firstTick: UInt32?
    public var lastTick: UInt32?
    public var matchingFrames: Int
    /// Values the client showed that the server had at most `lagFrames` ticks earlier (held by
    /// the bandwidth budget or a distance band): behind, not diverged.
    public var laggingValues: Int
    public var lagFrames: Int
    /// No divergence among the compared frames.
    public var inSync = true
    public var divergence: Divergence? { didSet { inSync = divergence == nil } }

    /// The first frame where the client's world disagrees with the server's.
    public struct Divergence: Codable, Equatable, Sendable {
        public var tick: UInt32
        /// Server time of that tick.
        public var time: Double
        /// The first entity (in id order) that differs, and its name (when the caller knew one).
        public var entity: EntityID
        public var name: String?
        /// The component that differs ("$parent": the parent link).
        public var component: String
        /// "value" (both have it, different), "missingOnClient" (the client's world lacks a
        /// component it was sent) or "missingOnServer" (the server doesn't have the entity or
        /// component the client shows).
        public var kind: String
        /// Both values as text (nil: absent), and the top-level fields that differ when both
        /// are keyed values.
        public var server: String?
        public var client: String?
        public var fields: [String]?
        /// Every entity and component that differs at that tick (at most 20), the first included.
        public var others: [Item]
        /// The component on both sides over the frames around the tick (up to 3 before, 3 after).
        public var timeline: [Step]
    }

    public struct Item: Codable, Equatable, Sendable {
        public var entity: EntityID
        public var component: String
    }

    public struct Step: Codable, Equatable, Sendable {
        public var tick: UInt32
        public var server: String?
        public var client: String?
    }

    /// Pairs `client`'s frames with `server`'s by tick and finds the first divergence (see the
    /// notes at the top of NetDesync.swift). `names` names entities in the result.
    @MainActor
    public static func compare(server: NetDesyncRecorder, client: NetDesyncRecorder, lagFrames: Int = 30,
                               names: ((EntityID) -> String?)? = nil) -> NetDesyncReport {
        var report = NetDesyncReport(serverFrames: server.frames.count, clientFrames: client.frames.count, comparedFrames: 0,
                                     matchingFrames: 0, laggingValues: 0, lagFrames: max(0, lagFrames))
        for frame in client.frames {
            guard let serverFrame = server.frame(at: frame.tick) else { continue }
            report.comparedFrames += 1
            report.firstTick = report.firstTick ?? frame.tick
            report.lastTick = frame.tick
            // The server's state as this client has it: its entities, the components it was sent.
            let restricted = NetDesyncFrame.hash(serverFrame.state, entities: frame.state.keys.sorted()) { id in
                guard let sent = frame.state[id], let values = serverFrame.state[id] else { return nil }
                return values.filter { sent[$0.key] != nil }
            }
            if restricted == frame.hash {
                report.matchingFrames += 1
                continue
            }
            var differing: [Item] = []
            for id in frame.state.keys.sorted() {
                let sent = frame.state[id]!
                for name in sent.keys.sorted() {
                    let value = sent[name]!
                    let serverValue = serverFrame.state[id]?[name]
                    if serverValue == value { continue }
                    if !value.isEmpty, server.hadRecently(id, name, value, before: frame.tick, within: report.lagFrames) {
                        report.laggingValues += 1
                        continue
                    }
                    differing.append(Item(entity: id, component: name))
                }
            }
            guard let first = differing.first, report.divergence == nil else { continue }
            let serverValue = serverFrame.state[first.entity]?[first.component]
            let clientValue = frame.state[first.entity]![first.component]!
            let kind = clientValue.isEmpty ? "missingOnClient" : serverValue == nil ? "missingOnServer" : "value"
            var timeline: [Step] = []
            let ticks = (client.frames.map(\.tick) + server.frames.map(\.tick)).filter { $0 + 3 >= frame.tick && $0 <= frame.tick + 3 }
            for tick in Set(ticks).sorted() {
                timeline.append(Step(tick: tick,
                                     server: server.frame(at: tick)?.state[first.entity]?[first.component].flatMap { describe($0, component: first.component) },
                                     client: client.frame(at: tick)?.state[first.entity]?[first.component].flatMap { describe($0, component: first.component) }))
            }
            report.divergence = Divergence(
                tick: frame.tick, time: serverFrame.time, entity: first.entity, name: names?(first.entity), component: first.component, kind: kind,
                server: serverValue.flatMap { describe($0, component: first.component) }, client: describe(clientValue, component: first.component),
                fields: serverValue.flatMap { differingFields($0, clientValue) }, others: Array(differing.prefix(20)), timeline: timeline)
        }
        return report
    }

    /// A component's replicated bytes as text (nil: absent).
    @MainActor
    static func describe(_ bytes: [UInt8], component: String) -> String? {
        if bytes.isEmpty { return nil }
        if component == NetHierarchy.parentKey { return NetHierarchy.decode(bytes).map { "parent \($0)" } ?? "\(bytes.count) bytes" }
        if component == Transform.componentName, let t = try? NetComponentCoder.decodeTransform(bytes) {
            func list(_ values: [Float]) -> String { "[" + values.map { "\(($0 * 1000).rounded() / 1000)" }.joined(separator: ", ") + "]" }
            return "{position: \(list([t.position.x, t.position.y, t.position.z])), rotation: \(list([t.rotation.x, t.rotation.y, t.rotation.z, t.rotation.w])), "
                + "scale: \(list([t.scale.x, t.scale.y, t.scale.z]))}"
        }
        if let value = value(bytes) { return value.text }
        // A component with its own encoding: decoded, then shown through its Codable form.
        if let component = try? NetComponentCoder.decode(bytes, as: component), let encoded = try? NetBinaryEncoder().encode(component),
           let value = try? NetValue.parse(encoded[...]) {
            return value.text
        }
        return "\(bytes.count) bytes"
    }

    /// The keyed value of Codable (or partial) component bytes.
    private static func value(_ bytes: [UInt8]) -> NetValue? {
        let body = NetComponentCoder.isPartial(bytes) ? bytes.dropFirst() : bytes[...]
        guard let value = try? NetValue.parse(body), case .map = value else { return nil }
        return value
    }

    /// The top-level fields whose values differ, when both are keyed values.
    private static func differingFields(_ a: [UInt8], _ b: [UInt8]) -> [String]? {
        guard case .map(let x)? = value(a), case .map(let y)? = value(b) else { return nil }
        return Set(x.keys).union(y.keys).filter { key in
            switch (x[key], y[key]) {
            case (nil, nil): return false
            case (let p?, let q?): return p.bytes != q.bytes
            default: return true
            }
        }.sorted()
    }
}

extension NetDesyncRecorder {
    /// Whether the server had `value` for the entity's component at one of the `within` ticks
    /// before `tick` (the client is showing a value held back, not a wrong one).
    func hadRecently(_ id: EntityID, _ name: String, _ value: [UInt8], before tick: UInt32, within: Int) -> Bool {
        guard within > 0 else { return false }
        let start = tick > UInt32(within) ? tick - UInt32(within) : 0
        guard start < tick else { return false }
        for t in (start..<tick).reversed() {
            if let frame = frame(at: t), frame.state[id]?[name] == value { return true }
        }
        return false
    }
}
