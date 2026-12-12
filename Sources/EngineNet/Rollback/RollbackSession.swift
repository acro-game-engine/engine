// Rollback netcode (Roadmap 10C): a peer-to-peer session of 2-4 players that exchange only their
// inputs, GGPO style. Each peer runs the whole simulation in deterministic fixed-step mode
// (World+Deterministic.swift). Local inputs apply `inputDelay` ticks after they are sampled;
// a remote input that hasn't arrived is predicted (the player's last known input repeated), and
// when the real one differs the session restores the snapshot before that tick and resimulates
// to the present within the same frame. State hashes of ticks whose inputs everyone has are
// exchanged every `hashInterval` ticks, and a mismatch is a desync (`desync`).
//
// ```swift
// let session = RollbackSession<PadInput>(world: world, players: [.local, .remote(peer)],
//                                         transport: udp, settings: RollbackSettings(inputDelay: 2))
// world.addSystem("fighters", stage: .fixedUpdate) { world in
//     for player in 0..<2 { move(player, session.input(of: player)) }   // only world state, inputs, world.random
// }
// // every frame, before world.update(dt:):
// session.setLocalInput(PadInput(stick: stick, pressed: buttons))
// session.update(dt: dt)
// ```
//
// Works over any `NetTransport`: `LoopbackNetwork` (tests, simulated latency and loss), UDP, and
// 8B's `PunchTransport` (`RollbackLobby.players` maps a started lobby to players). Inputs are sent
// redundantly (every unacknowledged one in each packet), so a lost packet costs nothing but a
// later confirmation.
import EngineCore
import EngineScene

/// The parts of a session that don't depend on its input type: for Visual Script, tools and HUDs
/// (`World.rollbackSession`).
@MainActor
public protocol RollbackSessionInfo: AnyObject {
    var world: World { get }
    var playerCount: Int { get }
    /// The players played on this machine.
    var localPlayers: [Int] { get }
    var phase: RollbackPhase { get }
    var stats: RollbackStats { get }
    var desync: RollbackDesyncReport? { get }
    /// The newest tick whose inputs are all known (its state is final).
    var confirmedTick: Int { get }
    /// Measured round trip to each remote player, seconds (nil: local or not measured yet).
    func roundTrip(of player: Int) -> Double?
    /// The input of `player` for the tick being simulated (or the last one).
    func anyInput(of player: Int) -> any RollbackInput
}

/// Where a session is.
public enum RollbackPhase: Equatable, Sendable {
    /// Waiting for every peer to answer (no ticks yet).
    case synchronizing
    case running
    /// A peer went silent for `disconnectTimeout`: the simulation stopped.
    case disconnected(player: Int)
}

@MainActor
public final class RollbackSession<Input: RollbackInput>: RollbackSessionInfo {
    public let world: World
    public let players: [RollbackPlayer]
    public let settings: RollbackSettings
    public var transport: (any NetTransport)?
    public private(set) var phase: RollbackPhase = .synchronizing
    public private(set) var stats = RollbackStats()
    /// The first divergence found (peers' hashes, or a sync test), if any.
    public private(set) var desync: RollbackDesyncReport?
    /// Called once when `desync` is found, and again when the peer's details complete it.
    public var onDesync: ((RollbackDesyncReport) -> Void)?

    /// The tick the session started at (`world.currentTick` then): packets count ticks from it.
    public let startTick: Int
    public var playerCount: Int { players.count }
    public let localPlayers: [Int]

    // Inputs by player: known ones (local, or confirmed remote) by tick, and how far each
    // player's are known without a gap.
    private var known: [[Int: Input]]
    private var knownThrough: [Int]
    /// Remote players: the input each simulated tick used (to spot mispredictions).
    private var used: [[Int: Input]]
    /// The inputs of the tick being simulated.
    private var current: [Input]
    private var pendingLocal: [Int: Input] = [:]
    /// The last tick run (fresh or resimulated) and the earliest that must be run again.
    private var lastTick: Int
    private var rollbackFrom: Int?
    /// State after each kept tick, and the hashes (with per-component items) of hashed ticks.
    private var snapshots: [Int: RollbackSnapshot] = [:]
    private var hashes: [Int: UInt64] = [:]
    private var hashItems: [Int: [StateHashItem]] = [:]
    /// Final hashes (every input known), for sending and comparing.
    private var finalHashes: [Int: UInt64] = [:]
    private var finalThrough: Int
    private var lastMatchingTick: Int?
    private var remoteHashes: [Int: [Int: UInt64]] = [:]

    // Peers.
    private struct Peer {
        var id: PeerID
        var players: [Int]
        var synced = false
        var nonce: UInt32 = 0
        var lastHeard = 0.0
        /// Per local player: the newest tick the peer acknowledged.
        var acked: [Int: Int] = [:]
        /// The peer's newest tick and frame advantage as it last said.
        var tick = 0
        var advantage = 0
        var roundTrip: Double?
        /// Desync details being received: chunks by index.
        var detailChunks: [Int: [StateHashItem]] = [:]
        var detailTick: Int?
        var detailRequestedAt = -1.0
    }
    private var peers: [Peer] = []
    private var now = 0.0
    private var accumulator = 0.0
    private var lastHelloAt = -1.0
    private var framesSinceWait = 0
    /// When each local input tick was first sent (round trips).
    private var inputSentAt: [Int: Double] = [:]

    /// Starts a session on `world`: puts the world in deterministic mode with `settings.seed` and
    /// `tickRate`, and sets `world.rollbackSession`. With no remote players (local play, or a sync
    /// test) it runs at once; otherwise once every peer answered.
    public init(world: World, players: [RollbackPlayer], transport: (any NetTransport)? = nil, settings: RollbackSettings = RollbackSettings()) {
        precondition(!players.isEmpty && players.count <= 8, "1 to 8 players")
        precondition(players.contains(.local), "at least one local player")
        self.world = world
        self.players = players
        self.transport = transport
        var settings = settings
        settings.inputDelay = max(0, settings.inputDelay)
        settings.maxPrediction = max(1, settings.maxPrediction)
        settings.hashInterval = max(1, settings.hashInterval)
        if let distance = settings.syncTest {
            settings.syncTest = max(1, min(distance, settings.maxPrediction))
            settings.hashInterval = 1
        }
        self.settings = settings
        localPlayers = players.indices.filter { players[$0] == .local }
        world.fixedTimestep = 1 / settings.tickRate
        world.enterDeterministicMode(seed: settings.seed)
        let start = world.currentTick
        startTick = start
        lastTick = start
        finalThrough = start
        // Every player's first `inputDelay` ticks are neutral, on every peer.
        let neutral = Dictionary(uniqueKeysWithValues: (0...settings.inputDelay).map { (start + $0, Input()) })
        known = Array(repeating: neutral, count: players.count)
        knownThrough = Array(repeating: start + settings.inputDelay, count: players.count)
        used = Array(repeating: [:], count: players.count)
        current = Array(repeating: Input(), count: players.count)
        var byPeer: [PeerID: [Int]] = [:]
        var order: [PeerID] = []
        for (i, player) in players.enumerated() {
            guard case .remote(let id) = player else { continue }
            if byPeer[id] == nil { order.append(id) }
            byPeer[id, default: []].append(i)
        }
        peers = order.map { Peer(id: $0, players: byPeer[$0]!, nonce: UInt32.random(in: 1...UInt32.max)) }
        if peers.isEmpty { phase = .running }
        saveSnapshot(startTick)
        RollbackAttachment.set(self, for: world)
    }

    /// Ends the session: the world leaves deterministic mode and `world.rollbackSession` is cleared.
    public func stop() {
        if world.rollbackSession === self { RollbackAttachment.set(nil, for: world) }
        world.leaveDeterministicMode()
    }

    // MARK: Inputs

    /// The input `player` (a local one; the first local player by default) gives from now on:
    /// it applies to the tick `inputDelay` after the next one run.
    public func setLocalInput(_ input: Input, player: Int? = nil) {
        guard let player = player ?? localPlayers.first, players.indices.contains(player), players[player] == .local else { return }
        pendingLocal[player] = input
    }

    /// `player`'s input for the tick being simulated: call it from `.fixedUpdate` systems.
    public func input(of player: Int) -> Input {
        current.indices.contains(player) ? current[player] : Input()
    }

    public func anyInput(of player: Int) -> any RollbackInput { input(of: player) }

    /// `player`'s input for `tick` as the session has it: known, or the prediction (nil: neither).
    public func input(of player: Int, at tick: Int) -> Input? {
        guard players.indices.contains(player) else { return nil }
        return known[player][tick] ?? used[player][tick]
    }

    /// The newest tick whose inputs are all known (its state is final everywhere).
    public var confirmedTick: Int { min(knownThrough.min() ?? lastTick, lastTick) }

    /// The newest tick run.
    public var currentTick: Int { lastTick }

    /// The final state hash of `tick` (every input up to it known; a multiple of `hashInterval`
    /// ticks after `startTick`), while kept (the last 64 hashed ticks).
    public func stateHash(at tick: Int) -> UInt64? { finalHashes[tick] }

    /// The ticks with a final hash, oldest first.
    public var finalHashTicks: [Int] { finalHashes.keys.sorted() }

    public func roundTrip(of player: Int) -> Double? {
        peers.first { $0.players.contains(player) }?.roundTrip
    }

    // MARK: The frame

    /// Runs a frame: reads the network, rolls back and resimulates if a remote input differed from
    /// its prediction, runs the ticks `dt` is worth (fewer while waiting on remote inputs or a
    /// slower peer), compares state hashes, sends this machine's inputs, and sets the world's
    /// presentation alpha. Call it before `world.update(dt:)` (which fires the ticks' effects).
    public func update(dt: Double) {
        now += max(dt, 0)
        receive()
        switch phase {
        case .synchronizing:
            if now - lastHelloAt >= 0.1 { sendHellos() }
            return
        case .disconnected:
            return
        case .running:
            break
        }
        for peer in peers where now - peer.lastHeard > settings.disconnectTimeout {
            phase = .disconnected(player: peer.players.first ?? 0)
            return
        }
        if let from = rollbackFrom {
            rollbackFrom = nil
            if from <= lastTick { resimulate(from: from, counts: true) }
        }
        let step = world.fixedTimestep
        accumulator += min(max(dt, 0), 0.25)
        var due = Int((accumulator / step + 1e-6).rounded(.down))
        framesSinceWait += 1
        if due > 0, recommendedWait() >= 1, framesSinceWait > 20 {
            // Ahead of a peer: give it a tick to catch up (a short hold, not a rollback).
            due -= 1
            accumulator -= step
            framesSinceWait = 0
            stats.timeSyncWaits += 1
        }
        var ran = 0
        while due > 0 && ran < settings.maxTicksPerFrame {
            guard lastTick + 1 - remoteKnownThrough <= settings.maxPrediction else {
                stats.stalledFrames += 1
                accumulator = min(accumulator, step)
                break
            }
            runNextTick()
            accumulator -= step
            due -= 1
            ran += 1
        }
        accumulator = min(accumulator, step * Double(settings.maxTicksPerFrame))
        world.setPresentationAlpha(Float(min(accumulator / step, 1)))
        finalizeHashes()
        sendInputs()
        requestDetailsIfNeeded()
    }

    /// The newest tick every remote player's input is known for (`Int.max` with none).
    private var remoteKnownThrough: Int {
        var through = Int.max
        for (i, player) in players.enumerated() where player != .local { through = min(through, knownThrough[i]) }
        return through
    }

    /// Ticks to hold back so a slower peer catches up: half the difference of the frame advantages.
    private func recommendedWait() -> Int {
        var wait = 0
        for peer in peers {
            let mine = lastTick - startTick - peer.tick
            wait = max(wait, (mine - peer.advantage) / 2)
        }
        return wait
    }

    /// Runs tick `lastTick + 1` for the first time.
    private func runNextTick() {
        let tick = lastTick + 1
        // Local inputs sampled now apply `inputDelay` ticks later.
        for player in localPlayers {
            let target = tick + settings.inputDelay
            if known[player][target] == nil {
                known[player][target] = pendingLocal[player] ?? known[player][target - 1] ?? Input()
                if knownThrough[player] == target - 1 { knownThrough[player] = target }
            }
        }
        simulate(tick)
        stats.ticks += 1
        if let distance = settings.syncTest, tick - startTick > distance { syncTest(through: tick, distance: distance) }
    }

    /// Runs `tick` with the inputs known or predicted now, then saves its state (and hash).
    private func simulate(_ tick: Int) {
        var predicted = false
        for player in players.indices {
            if let input = known[player][tick] {
                current[player] = input
            } else {
                // Predict: the last input known for the player, repeated.
                current[player] = known[player][knownThrough[player]] ?? Input()
                predicted = true
            }
            if players[player] != .local { used[player][tick] = current[player] }
        }
        if predicted, !world.isResimulating { stats.predictedTicks += 1 }
        world.advanceTick()
        lastTick = tick
        saveSnapshot(tick)
        if (tick - startTick) % settings.hashInterval == 0 {
            if settings.desyncDebug || settings.syncTest != nil {
                let items = world.stateHashItems(includes: settings.hashIncludes)
                hashItems[tick] = items
                hashes[tick] = Self.hash(items)
            } else {
                hashes[tick] = world.stateHash(includes: settings.hashIncludes)
            }
        }
    }

    static func hash(_ items: [StateHashItem]) -> UInt64 {
        var h: UInt64 = 0xCBF2_9CE4_8422_2325
        for item in items {
            for value in [UInt64(item.entity.index) | UInt64(item.entity.generation) << 32, fnv(item.component), item.hash] {
                h = (h ^ value) &* 0x0000_0100_0000_01B3
                h ^= h >> 29
            }
        }
        return h
    }

    private static func fnv(_ text: String) -> UInt64 {
        var h: UInt64 = 0xCBF2_9CE4_8422_2325
        for byte in text.utf8 { h = (h ^ UInt64(byte)) &* 0x0000_0100_0000_01B3 }
        return h
    }

    private func saveSnapshot(_ tick: Int) {
        let started = monotonicNanoseconds()
        snapshots[tick] = world.rollbackSnapshot()
        stats.snapshots += 1
        stats.snapshotSeconds += Double(monotonicNanoseconds() &- started) / 1e9
        snapshots[tick - settings.maxPrediction - 2] = nil
        if tick % 64 == 0 { prune() }
    }

    /// Drops inputs, predictions and hashes no rollback, packet or desync report can need any more.
    private func prune() {
        let inputs = lastTick - settings.maxPrediction - 128
        for player in players.indices {
            known[player] = known[player].filter { $0.key >= min(inputs, knownThrough[player]) }
            used[player] = used[player].filter { $0.key >= inputs }
        }
        let hashed = lastTick - 64 * settings.hashInterval
        hashes = hashes.filter { $0.key >= hashed }
        hashItems = hashItems.filter { $0.key >= hashed }
        for player in remoteHashes.keys { remoteHashes[player] = remoteHashes[player]!.filter { $0.key >= hashed } }
    }

    /// Restores the state before `from` and runs `from...lastTick` again.
    private func resimulate(from: Int, counts: Bool) {
        let target = lastTick
        guard let snapshot = snapshots[from - 1] else {
            // Older than the kept snapshots: can't happen while ticks wait for `maxPrediction`.
            assertionFailure("no snapshot for tick \(from - 1)")
            return
        }
        let started = monotonicNanoseconds()
        world.restore(rollback: snapshot)
        world.isResimulating = true
        for tick in from...target { simulate(tick) }
        world.isResimulating = false
        guard counts else { return }
        let seconds = Double(monotonicNanoseconds() &- started) / 1e9
        let count = target - from + 1
        stats.rollbacks += 1
        stats.resimulatedTicks += count
        stats.lastRollbackTicks = count
        stats.maxRollbackTicks = max(stats.maxRollbackTicks, count)
        stats.lastRollbackSeconds = seconds
        stats.maxRollbackSeconds = max(stats.maxRollbackSeconds, seconds)
        stats.rollbackSeconds += seconds
    }

    /// Rolls back `ticks` ticks and resimulates them with the same inputs, timing it (the state
    /// doesn't change in a deterministic game). For benchmarks: returns seconds, nil when fewer
    /// snapshots are kept.
    public func measureRollback(ticks: Int) -> Double? {
        guard ticks > 0, snapshots[lastTick - ticks] != nil else { return nil }
        let started = monotonicNanoseconds()
        resimulate(from: lastTick - ticks + 1, counts: false)
        return Double(monotonicNanoseconds() &- started) / 1e9
    }

    // MARK: Sync test

    private func syncTest(through tick: Int, distance: Int) {
        let from = tick - distance + 1
        let before = (from...tick).map { (hashes[$0], hashItems[$0]) }
        resimulate(from: from, counts: false)
        stats.syncTestChecks += 1
        guard desync == nil else { return }
        for (offset, t) in (from...tick).enumerated() {
            guard let first = before[offset].0, let again = hashes[t], first != again else { continue }
            var found = RollbackDesyncReport(kind: .syncTest, tick: t, lastMatchingTick: t > from ? t - 1 : nil, player: nil,
                                             localHash: first, otherHash: again, differences: [], detailsComplete: true)
            if let firstItems = before[offset].1, let againItems = hashItems[t] {
                found.differences = RollbackDesyncReport.differences(here: firstItems, there: againItems)
            }
            report(found)
            return
        }
    }

    private func report(_ report: RollbackDesyncReport) {
        desync = report
        onDesync?(report)
    }

    // MARK: Hashes

    /// Hashes of ticks whose inputs everyone has are final: keep them for sending and compare
    /// with what peers sent.
    private func finalizeHashes() {
        let through = confirmedTick
        guard through > finalThrough else { return }
        for tick in (finalThrough + 1)...through where (tick - startTick) % settings.hashInterval == 0 {
            guard let hash = hashes[tick] else { continue }
            finalHashes[tick] = hash
            for (player, remote) in remoteHashes { if let theirs = remote[tick] { compare(tick, hash, theirs, player: player) } }
        }
        finalThrough = through
        finalHashes = finalHashes.filter { $0.key > through - 64 * settings.hashInterval }
    }

    private func compare(_ tick: Int, _ mine: UInt64, _ theirs: UInt64, player: Int) {
        stats.hashChecks += 1
        guard desync == nil else { return }
        guard mine != theirs else {
            lastMatchingTick = max(lastMatchingTick ?? tick, tick)
            return
        }
        report(RollbackDesyncReport(kind: .peer, tick: tick, lastMatchingTick: lastMatchingTick, player: player, localHash: mine,
                                    otherHash: theirs, differences: [], detailsComplete: !settings.desyncDebug))
        if settings.desyncDebug, let index = peers.firstIndex(where: { $0.players.contains(player) }) {
            peers[index].detailTick = tick
            peers[index].detailChunks = [:]
            peers[index].detailRequestedAt = -1
        }
    }

    private func requestDetailsIfNeeded() {
        guard let transport, let report = desync, report.kind == .peer, !report.detailsComplete else { return }
        for i in peers.indices {
            guard let tick = peers[i].detailTick, now - peers[i].detailRequestedAt > 0.25 else { continue }
            peers[i].detailRequestedAt = now
            var w = header(.detailRequest)
            w.u32(UInt32(truncatingIfNeeded: tick - startTick))
            send(w.data, to: peers[i].id, transport)
        }
    }

    // MARK: Packets

    typealias Kind = RollbackPacket

    private func header(_ kind: Kind) -> ByteWriter {
        var w = ByteWriter()
        w.u8(RollbackPacket.magic)
        w.u8(RollbackPacket.version)
        w.u8(kind.rawValue)
        w.u32(settings.matchID)
        return w
    }

    private func send(_ bytes: [UInt8], to peer: PeerID, _ transport: any NetTransport) {
        transport.send(bytes, to: peer)
        stats.packetsSent += 1
        stats.bytesSent += bytes.count
    }

    private func sendHellos() {
        guard let transport else { return }
        lastHelloAt = now
        for peer in peers {
            var w = header(.hello)
            w.u32(peer.nonce)
            send(w.data, to: peer.id, transport)
        }
    }

    /// One packet per peer: acknowledgements of its players' inputs, every local input it hasn't
    /// acknowledged (up to 64 per player), and the latest final hashes.
    private func sendInputs() {
        guard let transport else { return }
        let perPlayer = max(1, min(64, 900 / max(1, Input.byteCount * max(1, localPlayers.count))))
        let recentHashes = finalHashes.keys.sorted().suffix(4)
        for i in peers.indices {
            let peer = peers[i]
            var w = header(.inputs)
            w.u32(UInt32(truncatingIfNeeded: lastTick - startTick))
            // Frame advantage as this side sees it (for the peer's time sync).
            let theirs = peer.players.map { knownThrough[$0] - settings.inputDelay }.min() ?? lastTick
            w.u16(UInt16(bitPattern: Int16(clamping: lastTick - theirs)))
            w.u8(UInt8(peer.players.count))
            for player in peer.players {
                w.u8(UInt8(player))
                w.u32(UInt32(truncatingIfNeeded: knownThrough[player] - startTick))
            }
            w.u8(UInt8(localPlayers.count))
            for player in localPlayers {
                let first = max((peer.acked[player] ?? startTick + settings.inputDelay) + 1, startTick + settings.inputDelay + 1)
                let last = min(knownThrough[player], first + perPlayer - 1)
                let count = max(0, last - first + 1)
                w.u8(UInt8(player))
                w.u32(UInt32(truncatingIfNeeded: first - startTick))
                w.u8(UInt8(count))
                var bytes: [UInt8] = []
                bytes.reserveCapacity(count * Input.byteCount)
                for tick in first..<(first + count) {
                    (known[player][tick] ?? Input()).write(to: &bytes)
                    if player == localPlayers.first, inputSentAt[tick] == nil { inputSentAt[tick] = now }
                }
                w.bytes(bytes)
            }
            w.u8(UInt8(recentHashes.count))
            for tick in recentHashes {
                w.u32(UInt32(truncatingIfNeeded: tick - startTick))
                w.u64(finalHashes[tick]!)
            }
            send(w.data, to: peer.id, transport)
        }
        if inputSentAt.count > 256 { inputSentAt = inputSentAt.filter { $0.key > lastTick - 128 } }
    }

    private func receive() {
        guard let transport else { return }
        for datagram in transport.receive() {
            guard let index = peers.firstIndex(where: { $0.id == datagram.from }) else { continue }
            var r = ByteReader(datagram.bytes)
            guard (try? r.u8()) == RollbackPacket.magic, (try? r.u8()) == RollbackPacket.version, let raw = try? r.u8(), let kind = Kind(rawValue: raw),
                  (try? r.u32()) == settings.matchID else { continue }
            stats.packetsReceived += 1
            peers[index].lastHeard = now
            do {
                switch kind {
                case .hello:
                    let nonce = try r.u32()
                    var w = header(.helloAck)
                    w.u32(nonce)
                    send(w.data, to: datagram.from, transport)
                case .helloAck:
                    if try r.u32() == peers[index].nonce { markSynced(index) }
                case .inputs:
                    markSynced(index)
                    try readInputs(&r, from: index)
                case .detailRequest:
                    let tick = startTick + Int(try r.u32())
                    sendDetails(tick: tick, to: datagram.from, transport)
                case .detail:
                    try readDetail(&r, from: index)
                }
            } catch {
                continue  // malformed: dropped
            }
        }
    }

    private func markSynced(_ index: Int) {
        guard !peers[index].synced else { return }
        peers[index].synced = true
        peers[index].lastHeard = now
        if phase == .synchronizing, peers.allSatisfy(\.synced) {
            phase = .running
            for i in peers.indices { peers[i].lastHeard = now }
        }
    }

    private func readInputs(_ r: inout ByteReader, from index: Int) throws {
        let theirTick = Int(try r.u32())
        let advantage = Int(Int16(bitPattern: try r.u16()))
        peers[index].tick = max(peers[index].tick, theirTick)
        peers[index].advantage = advantage
        let ackCount = Int(try r.u8())
        for _ in 0..<ackCount {
            let player = Int(try r.u8())
            let tick = startTick + Int(try r.u32())
            guard localPlayers.contains(player), tick > peers[index].acked[player] ?? Int.min else { continue }
            peers[index].acked[player] = tick
            // Round trip: how long the peer took to acknowledge this input (plus a frame or so).
            if player == localPlayers.first, let sentAt = inputSentAt[tick] {
                let sample = now - sentAt
                peers[index].roundTrip = peers[index].roundTrip.map { $0 * 0.9 + sample * 0.1 } ?? sample
            }
        }
        let blocks = Int(try r.u8())
        for _ in 0..<blocks {
            let player = Int(try r.u8())
            let first = startTick + Int(try r.u32())
            let count = Int(try r.u8())
            let bytes = try r.bytes(count * Input.byteCount)
            guard peers[index].players.contains(player) else { continue }
            for k in 0..<count {
                let tick = first + k
                guard tick > knownThrough[player], known[player][tick] == nil else { continue }
                let input = Input(bytes: bytes[(k * Input.byteCount)..<((k + 1) * Input.byteCount)])
                known[player][tick] = input
                if tick <= lastTick, let guess = used[player][tick], guess != input {
                    rollbackFrom = min(rollbackFrom ?? tick, tick)
                }
            }
            while known[player][knownThrough[player] + 1] != nil { knownThrough[player] += 1 }
        }
        let hashCount = Int(try r.u8())
        for _ in 0..<hashCount {
            let tick = startTick + Int(try r.u32())
            let hash = try r.u64()
            for player in peers[index].players {
                guard remoteHashes[player]?[tick] == nil else { continue }
                remoteHashes[player, default: [:]][tick] = hash
                if let mine = finalHashes[tick] { compare(tick, mine, hash, player: player) }
            }
        }
    }

    private func sendDetails(tick: Int, to peer: PeerID, _ transport: any NetTransport) {
        guard let items = hashItems[tick] else { return }
        // Chunks of items that fit a datagram.
        var chunks: [[StateHashItem]] = [[]]
        var size = 0
        for item in items {
            let itemSize = 16 + 1 + min(item.component.utf8.count, 255)
            if size + itemSize > 1000 {
                chunks.append([])
                size = 0
            }
            chunks[chunks.count - 1].append(item)
            size += itemSize
        }
        for (i, chunk) in chunks.enumerated() {
            var w = header(.detail)
            w.u32(UInt32(truncatingIfNeeded: tick - startTick))
            w.u16(UInt16(i))
            w.u16(UInt16(chunks.count))
            w.u16(UInt16(chunk.count))
            for item in chunk {
                w.u32(item.entity.index)
                w.u32(item.entity.generation)
                let name = Array(item.component.utf8.prefix(255))
                w.u8(UInt8(name.count))
                w.bytes(name)
                w.u64(item.hash)
            }
            send(w.data, to: peer, transport)
        }
    }

    private func readDetail(_ r: inout ByteReader, from index: Int) throws {
        let tick = startTick + Int(try r.u32())
        let chunk = Int(try r.u16())
        let chunkCount = Int(try r.u16())
        let count = Int(try r.u16())
        var items: [StateHashItem] = []
        for _ in 0..<count {
            let entityIndex = try r.u32()
            let generation = try r.u32()
            let length = Int(try r.u8())
            let name = String(decoding: try r.bytes(length), as: UTF8.self)
            let hash = try r.u64()
            items.append(StateHashItem(entity: Self.entity(entityIndex, generation), component: name, hash: hash))
        }
        guard peers[index].detailTick == tick, var report = desync, report.tick == tick, !report.detailsComplete else { return }
        peers[index].detailChunks[chunk] = items
        guard peers[index].detailChunks.count == chunkCount else { return }
        let theirs = (0..<chunkCount).flatMap { peers[index].detailChunks[$0] ?? [] }
        report.differences = RollbackDesyncReport.differences(here: hashItems[tick] ?? [], there: theirs)
        report.detailsComplete = true
        peers[index].detailTick = nil
        self.report(report)
    }

    static func entity(_ index: UInt32, _ generation: UInt32) -> Entity {
        Entity.handle(index: index, generation: generation)
    }
}

/// Rollback packet kinds: magic 0xAC, version 0x10, the kind, the match id, then the body.
enum RollbackPacket: UInt8 {
    case hello = 1, helloAck, inputs, detailRequest, detail
    static let magic: UInt8 = 0xAC
    static let version: UInt8 = 0x10
}

// MARK: World attachment

@MainActor
enum RollbackAttachment {
    struct Entry {
        weak var world: World?
        weak var session: (any RollbackSessionInfo)?
    }
    static var entries: [ObjectIdentifier: Entry] = [:]

    static func get(_ world: World) -> (any RollbackSessionInfo)? {
        guard let entry = entries[ObjectIdentifier(world)], entry.world === world else { return nil }
        return entry.session
    }

    static func set(_ session: (any RollbackSessionInfo)?, for world: World) {
        entries = entries.filter { $0.value.world != nil && $0.value.session != nil }
        entries[ObjectIdentifier(world)] = session.map { Entry(world: world, session: $0) }
    }
}

extension World {
    /// The rollback session running this world (set by `RollbackSession.init`), for Visual
    /// Script's rollback nodes, tools and HUDs.
    @MainActor
    public var rollbackSession: (any RollbackSessionInfo)? { RollbackAttachment.get(self) }
}
