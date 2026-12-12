// Networking (cards 624, 662): server-authoritative snapshot replication with client
// interpolation, over the connection layer in NetConnection.swift. See docs/Networking.md.
//
// Server: accepts clients through the challenge handshake; every `sendInterval` it captures the
// components named by each entity's `Replicated` into a `NetWorldState` and sends each client a
// delta against the newest state that client acknowledged (a full snapshot until it has
// acknowledged one). With a `bandwidthLimit`, a snapshot carries the changed entities with the
// highest accumulated priority that fit; the rest wait (their priority grows), so what each
// client has is tracked per client, per entity (card 672, NetVersionedState.swift): the baseline
// merges every acknowledged snapshot, entities in snapshots still in flight wait for their ack
// (sent again when a later ack shows the snapshot lost) while others go, and a backlog drains
// at the budget's rate. Full snapshots (or all, see `compression`) are zlib
// compressed when that is smaller. Snapshots larger than a datagram are split into fragments;
// losing one fragment loses the snapshot, which only means the next delta is against an older
// baseline. Clients' input commands are queued per client for the game to apply on its fixed
// tick (`takeInputs`); each snapshot tells the client the newest input applied.
//
// Client: reassembles and decodes snapshots, rebuilds each full state from its baseline,
// acknowledges the newest tick (and which of the 32 before it it has), and shows the world `interpolationDelay` seconds behind the
// newest snapshot: entities, components and spawns / despawns as of the snapshot before that
// time, Transforms interpolated between the snapshots around it. Entities are matched by
// `EntityID`: the client world's entities get the server's ids. Entities in
// `predictedEntities` are left to client-side prediction (see NetPrediction.swift).
//
// Hierarchy and references (card 671): each replicated entity's parent travels as the
// pseudo-component `NetHierarchy.parentKey` (the parent's id), so it is delta-encoded like any
// other component. The client attaches entities to their parents after spawning everything in
// the state (a child listed before its parent is fine); a parent that hasn't arrived leaves the
// child a root until it does. `Entity` fields in components map to the client's entities (see
// NetEntityMapping.swift). Entities the client already has with the server's ids (the same
// scene loaded on both sides) are matched instead of spawned again; replicated entities the
// client has but the server doesn't are despawned once a snapshot shows the server lacks them
// (complete, or listing where its entities still missing on the client would sort).
import EngineCore
import EngineGraphics
import EnginePhysics
import EngineScene
import EngineGameplay

/// One input command from a client: its sequence number (1, 2, ... per client) and the game's
/// bytes (for characters, `NetCharacterInput.encoded()`).
public struct NetInputCommand: Equatable, Sendable {
    public var sequence: UInt32
    public var bytes: [UInt8]
    public init(sequence: UInt32, bytes: [UInt8]) {
        self.sequence = sequence
        self.bytes = bytes
    }
}

/// Which snapshots are zlib compressed (each only when that makes it smaller).
public enum NetSnapshotCompression: Sendable {
    case none
    /// Snapshots without a baseline (joins, clients that fell behind the history).
    case fullSnapshots
    case all
}

enum NetLimitsInternal {
    /// Input commands in one client packet, and their size.
    static let maxInputsPerPacket = 64
    static let maxInputSize = 256
    /// Inputs a server queues per client before dropping new ones.
    static let maxQueuedInputs = 256
}

// MARK: Server

public enum NetServerEvent: Equatable, Sendable {
    case connected(NetClientID)
    case disconnected(NetClientID, NetDisconnectReason)
    /// A reliable message, in the order the client sent them.
    case message(NetClientID, [UInt8])
}

@MainActor
public final class NetServer {
    public let world: World
    public let transport: any NetTransport
    /// Seconds between snapshots (default 30 Hz).
    public var sendInterval: Double = 1.0 / 30.0
    /// States kept per client as possible baselines; a client whose newest ack is older gets a
    /// full snapshot.
    public var historyLength = 64
    /// Clients beyond this are denied.
    public var maxClients = 16
    /// A client that sent nothing for this long (seconds) is disconnected.
    public var timeout: Double = 5
    /// Longest silence towards a client before a keep-alive goes out.
    public var keepAliveInterval: Double = 0.1
    /// Snapshot payload bytes per second per client (after compression, before packet
    /// headers); nil for no limit. Snapshots then carry the changed entities with the highest
    /// accumulated `Replicated.priority` that fit (at least one), the rest wait.
    public var bandwidthLimit: Int?
    public var compression: NetSnapshotCompression = .fullSnapshots
    /// Desync replay (the network debugger, NetDesync.swift): records the replicated state of
    /// every snapshot by tick, to compare with a client's `NetClient.desyncRecorder`.
    public var desyncRecorder: NetDesyncRecorder?

    // MARK: Interest management (NetRelevance.swift)

    /// Interest management: each client gets the entities near its viewpoint, at a rate by
    /// distance (see `NetRelevanceSettings`). nil (the default): every replicated entity goes to
    /// every client. Owner-only components go to their owner either way.
    public var relevance: NetRelevanceSettings?
    /// Each client's player entity: its viewpoint for `relevance`, and the entity (with its
    /// children) whose owner-only components (`ReplicationAudience.owner`) it receives.
    /// `NetServerMessages.players` is the same dictionary. Cleared when the client leaves.
    public var players: [NetClientID: Entity] = [:]
    /// Other entities a client owns (pets, a bag entity), with their children; `players` wins.
    public var owners: [Entity: NetClientID] = [:]
    /// A viewpoint instead of the player's position (a spectator camera, a player looking
    /// through a far-away eye). Cleared when the client leaves.
    public var viewpoints: [NetClientID: Vec3] = [:]
    /// Entities relevant to a client wherever they are: group and raid members (the social
    /// system feeds this, item 18), a quest escort. Cleared when the client leaves.
    public var relevantTo: [NetClientID: Set<Entity>] = [:]
    /// Whether `client` may see `entity` at all (per-player phasing, item 12): false hides it
    /// whatever its distance. Not asked for a client's own entities. nil: everything visible.
    public var isVisible: ((_ client: NetClientID, _ entity: Entity) -> Bool)?
    private var relevanceObservers: [(NetRelevanceChange) -> Void] = []

    /// Calls `observer` with the entities that entered (acknowledged and shown, see
    /// `NetRelevanceSettings.enterNotificationDelay`) and left each client's relevance, after
    /// each snapshot that changed something. Typed-message servers use it to catch a client up
    /// on an entity's state (auras, cast bars, threat). Only with `relevance` set.
    public func addRelevanceObserver(_ observer: @escaping (NetRelevanceChange) -> Void) {
        relevanceObservers.append(observer)
    }

    /// Whether events about entity `id` should go to `client`: always without `relevance`;
    /// with it, when the client has the entity (acknowledged and shown) or owns it.
    public func isRelevant(_ id: EntityID, to client: NetClientID) -> Bool {
        guard let state = clientStates[client] else { return false }
        guard relevance != nil else { return true }
        return state.announced.contains(id) || state.own.contains(id)
    }

    /// The clients events about entity `id` should go to (`isRelevant`), in connection order.
    public func clientsRelevant(to id: EntityID) -> [NetClientID] {
        clients.filter { isRelevant(id, to: $0) }
    }

    /// The client that owns `entity`: the one whose player (or `owners` entry) it or an ancestor is.
    public func owner(of entity: Entity) -> NetClientID? {
        var byEntity: [Entity: NetClientID] = owners
        for (client, player) in players { byEntity[player] = client }
        return Self.owner(of: entity, in: byEntity, world: world)
    }

    private static func owner(of entity: Entity, in owners: [Entity: NetClientID], world: World) -> NetClientID? {
        guard !owners.isEmpty else { return nil }
        var current: Entity? = entity
        var depth = 0
        while let e = current, depth < 64 {
            if let client = owners[e] { return client }
            current = world.parent(of: e)
            depth += 1
        }
        return nil
    }

    /// What interest management did for `client` (nil: not connected).
    public func relevanceStats(for client: NetClientID) -> NetRelevanceStats? {
        guard let state = clientStates[client] else { return nil }
        var stats = state.relevanceStats
        stats.relevantEntities = relevance == nil ? lastCapture?.state.count ?? 0 : state.relevant.count
        stats.bytesPerSecondByComponent = state.componentRates.rates.mapValues { ($0 * 10).rounded() / 10 }
        stats.bytesByComponent = state.componentRates.totals
        stats.topEntities = Self.entityBandwidth(state, limit: 10)
        return stats
    }

    /// The snapshot bytes each entity takes to `client`, most first (`limit`: the first that
    /// many); nil when not connected. Entities count from when they last entered its view.
    public func entityBandwidth(for client: NetClientID, limit: Int? = nil) -> [NetEntityBandwidth]? {
        clientStates[client].map { Self.entityBandwidth($0, limit: limit) }
    }

    private static func entityBandwidth(_ state: ClientState, limit: Int?) -> [NetEntityBandwidth] {
        let rates = state.entityRates
        let all = rates.rates.map { id, rate in
            NetEntityBandwidth(id: id, bytesPerSecond: (rate * 10).rounded() / 10, bytes: rates.totals[id] ?? 0)
        }.sorted { ($0.bytesPerSecond, $1.id) > ($1.bytesPerSecond, $0.id) }
        return limit.map { Array(all.prefix(max(0, $0))) } ?? all
    }

    /// The entities `client` gets as of the last snapshot, nearest first (nil: not connected).
    public func relevantEntities(of client: NetClientID) -> [NetRelevantEntity]? {
        guard let state = clientStates[client] else { return nil }
        let acked = state.ackedTick.flatMap { state.sent[$0]?.state.state } ?? [:]
        let relevant = relevance == nil ? (lastCapture?.state ?? [:]).mapValues { _ in RelevantEntry(distance: nil, reason: .everything) }
            : state.relevant
        let entries = relevant.map { id, entry -> NetRelevantEntity in
            let names = (lastCapture?.state[id]?.keys).map { keys in
                keys.filter { $0 != NetHierarchy.parentKey && (state.own.contains(id) || !(lastCapture?.ownerOnly[id]?.contains($0) ?? false)) }.sorted()
            } ?? []
            let interval = entry.distance.map { relevance?.interval(at: $0) ?? 0 } ?? 0
            return NetRelevantEntity(id: id, distance: entry.distance, reason: entry.reason.name, components: names,
                                     updateInterval: interval, acknowledged: acked[id] != nil,
                                     bytesPerSecond: state.entityRates.rates[id].map { ($0 * 10).rounded() / 10 })
        }
        return entries.sorted { ($0.distance ?? -1, $0.id) < ($1.distance ?? -1, $1.id) }
    }

    public private(set) var tick: UInt32 = 0
    /// Connected clients, in connection order.
    public var clients: [NetClientID] { clientStates.keys.sorted() }
    /// Size of the last snapshot sent to each client before compression and fragmentation.
    public private(set) var lastSnapshotBytes: [NetClientID: Int] = [:]
    /// The same after compression: the payload that was fragmented.
    public private(set) var lastSnapshotWireBytes: [NetClientID: Int] = [:]
    /// Entities with changes the last snapshot to each client had no room for.
    public private(set) var lastSnapshotDeferred: [NetClientID: Int] = [:]
    /// Components that failed to encode (logged once per name).
    public private(set) var encodeFailures: Set<String> = []
    /// Packets dropped because they didn't parse, or were handshakes with a wrong token.
    public private(set) var rejectedPackets = 0
    /// Connect tokens and encryption, or `.insecureDevelopment`.
    public let security: NetServerSecurity
    /// What the security layer dropped: bad or expired tokens, forged, replayed and stale
    /// packets, handshakes over the rate limit (`rejectedPackets` counts them too).
    public private(set) var securityStats = NetSecurityStats()
    /// Handshake packets (connection requests and challenge responses) per sender (default 10
    /// per second, bursts of 20); the rest are dropped unanswered.
    public var handshakeRateLimit: NetRateLimit {
        get { limiter.limit }
        set { limiter.limit = newValue }
    }
    /// What the connect token of `client` said (nil: not connected, or an insecure server).
    public func connectToken(of client: NetClientID) -> NetConnectTokenContents? { clientStates[client]?.token }

    public func ackedTick(of client: NetClientID) -> UInt32? { clientStates[client]?.ackedTick }
    public func peer(of client: NetClientID) -> PeerID? { clientStates[client]?.peer }
    public func connectionStats(of client: NetClientID) -> NetConnectionStats? { clientStates[client]?.connection.stats }
    /// The newest input command of `client` that `takeInputs` handed out (0: none yet).
    public func lastProcessedInput(of client: NetClientID) -> UInt32? { clientStates[client]?.lastProcessedInput }

    private final class ClientState {
        let id: NetClientID
        let peer: PeerID
        let connection: NetConnection
        /// Session keys (secure servers).
        var session: NetSession?
        var token: NetConnectTokenContents?
        /// The client sent a connected packet (it has its `accepted`).
        var confirmed = false
        var lastAcceptedSent = -Double.infinity
        /// The newest snapshot the client acknowledged, and every acknowledged one in the history.
        var ackedTick: UInt32?
        var acked: Set<UInt32> = []
        /// What the client has after each snapshot sent to it (if it arrives).
        var sent: [UInt32: Sent] = [:]
        /// Per entity, the newest snapshot that carried it and what it carried (nil: removed):
        /// what the client may be showing, acknowledged or not.
        var latest: [EntityID: (tick: UInt32, value: [String: [UInt8]]?)] = [:]
        var priority: [EntityID: Float] = [:]
        /// Wire / raw size of recent snapshots (for the budget).
        var compressionRatio: Double = 1
        var pendingInputs: [UInt32: [UInt8]] = [:]
        var lastProcessedInput: UInt32 = 0
        var snapshotsSent = 0
        var snapshotBytesSent = 0
        var rates = NetRateMeter()
        /// Interest management: the entities in the client's view as of the last snapshot.
        var relevant: [EntityID: RelevantEntry] = [:]
        /// Its own entities (players / owners), relevant always.
        var own: Set<EntityID> = []
        /// When each entity's changes last went out (for the distance bands).
        var lastSent: [EntityID: Double] = [:]
        /// Entities observers were told about, and when the client first had others acknowledged.
        var announced: Set<EntityID> = []
        var unannounced: Set<EntityID> = []
        var ackedAt: [EntityID: Double] = [:]
        /// Entities whose last value sent was an older one held back by their band (so the
        /// client's version of them isn't the value captured at that tick).
        var heldSent: Set<EntityID> = []
        var relevanceStats = NetRelevanceStats()
        var componentRates = NetComponentRates()
        var entityRates = NetEntityRates()
        var lastSnapshotTime: Double?

        init(id: NetClientID, peer: PeerID, now: Double) {
            self.id = id
            self.peer = peer
            connection = NetConnection(now: now)
        }

        struct Sent {
            var state: NetVersionedState
            /// Acknowledged snapshots whose entities `state` already has (as its baseline, merged,
            /// or through those): merging them again changes nothing.
            var covers: Set<UInt32>
            var time: Double
        }

        /// Snapshot `tick` is taken as lost: not acknowledged, and either a newer one was, or
        /// it is older than a round trip and a bit.
        func lost(_ tick: UInt32, now: Double, interval: Double) -> Bool {
            if acked.contains(tick) { return false }
            guard let sent = sent[tick] else { return true }
            if let ackedTick, tick < ackedTick { return true }
            return now - sent.time > max(4 * interval, (connection.stats.rtt ?? 0.25) * 1.5 + 2 * interval)
        }
    }
    private var clientStates: [NetClientID: ClientState] = [:]
    private var lastCapture: Captured?

    /// Why an entity is in a client's view.
    enum RelevanceReason: UInt8 {
        case everything, radius, always, own, relevantTo, parent
        var name: String { "\(self)" }
    }
    struct RelevantEntry {
        var distance: Float?
        var reason: RelevanceReason
    }
    private var clientsByPeer: [PeerID: NetClientID] = [:]
    private var nextClientID: UInt32 = 1
    private var events: [NetServerEvent] = []
    private var nextSendTime: Double?
    private var now: Double = 0
    /// The latest time passed to `update(time:)`: the clock snapshots carry (clients' `renderTime`
    /// is in it, so a server can rewind to what a client saw: weapons' lag compensation).
    public var time: Double { now }
    private let secret: UInt64
    private let challengeKey = NetRandom.bytes(32)
    private var limiter = NetHandshakeLimiter(limit: NetRateLimit(perSecond: 10, burst: 20))
    /// Challenge macs already used (each admits one connection), with when.
    private var usedChallenges: [[UInt8]: Double] = [:]
    private var warnedPlaintext = false

    /// `security`: `.connectTokens(validator)` admits only clients with a valid connect token and
    /// encrypts everything after the handshake; `.insecureDevelopment` is plaintext for local
    /// development and tests (logs a warning). `secret` keys the insecure handshake's challenge
    /// tokens (random by default).
    public init(world: World, transport: any NetTransport, security: NetServerSecurity, secret: UInt64? = nil) {
        self.world = world
        self.transport = transport
        self.security = security
        var generator = SystemRandomNumberGenerator()
        self.secret = secret ?? generator.next()
        if !security.isSecure { NetInsecureWarning.server() }
    }

    /// Handles incoming packets, times out silent clients, sends a snapshot when one is due and
    /// keep-alives. Call every frame (or fixed step) with the server's simulation time.
    public func update(time: Double) {
        let started = monotonicNanoseconds()
        receive(time: time)
        for client in clients {
            guard let state = clientStates[client], time - state.connection.lastReceiveTime > timeout else { continue }
            remove(client, reason: .timedOut)
        }
        lastTimings = NetServerTimings(receiveMs: Double(monotonicNanoseconds() &- started) / 1e6)
        if time >= (nextSendTime ?? time) {
            sendSnapshot(time: time)
            // Keep the cadence; skip ahead after a stall instead of bursting.
            let next = (nextSendTime ?? time) + sendInterval
            nextSendTime = next > time ? next : time + sendInterval
        }
        for client in clients {
            guard let state = clientStates[client] else { continue }
            if !state.confirmed, time - state.lastAcceptedSent >= 0.1 {
                state.lastAcceptedSent = time
                sendConnected(.accepted, to: state) { $0.u32(state.id.value) }
            } else if time - state.connection.lastSendTime >= keepAliveInterval || state.connection.hasMessagesDue(now: time) {
                sendConnected(.keepAlive, to: state, budget: NetLimits.maxDatagramSize - NetPacket.maxOverhead)
            }
            let stats = state.connection.stats
            state.rates.record(time: time, bytesIn: stats.bytesReceived, bytesOut: stats.bytesSent)
        }
        lastTimings.totalMs = Double(monotonicNanoseconds() &- started) / 1e6
    }

    /// `client`'s numbers as the server sees them (nil: not connected).
    public func statsReport(for client: NetClientID) -> NetStatsReport? {
        guard let state = clientStates[client] else { return nil }
        let stats = state.connection.stats
        let rates = state.rates.rates
        var report = NetStatsReport(
            name: "server → client \(client.value)", connected: true, rttMs: stats.rtt.map { $0 * 1000 }, lossPercent: stats.loss * 100,
            bytesInPerSecond: rates.bytesIn, bytesOutPerSecond: rates.bytesOut, bytesIn: stats.bytesReceived, bytesOut: stats.bytesSent,
            packetsIn: stats.packetsReceived, packetsOut: stats.packetsSent, snapshots: state.snapshotsSent)
        report.lastSnapshotBytes = lastSnapshotWireBytes[client] ?? 0
        report.deferredEntities = lastSnapshotDeferred[client] ?? 0
        report.relevantEntities = relevance == nil ? lastCapture?.state.count ?? 0 : state.relevant.count
        report.droppedByBudget = state.relevanceStats.droppedByBudget
        report.bytesPerSecondByComponent = state.componentRates.rates.mapValues { ($0 * 10).rounded() / 10 }
        report.topEntities = Self.entityBandwidth(state, limit: 5)
        return report
    }

    /// Events since the last call: connections, disconnections, messages.
    public func pollEvents() -> [NetServerEvent] {
        defer { events = [] }
        return events
    }

    /// Queues a reliable, ordered message to `client` (at most 1000 bytes); false if it can't.
    @discardableResult
    public func send(message: [UInt8], to client: NetClientID) -> Bool {
        clientStates[client]?.connection.send(message: message) ?? false
    }

    /// Sends `client`'s queued reliable messages now instead of with the next update (a reply
    /// another server is waiting for: a zone handoff's).
    public func flush(_ client: NetClientID) {
        guard let state = clientStates[client], state.connection.hasMessagesDue(now: now) else { return }
        sendConnected(.keepAlive, to: state, budget: NetLimits.maxDatagramSize - NetPacket.maxOverhead)
    }

    /// Disconnects `client` (it is told so, if the packets get through). `close` is what a
    /// connection-based transport (WebSocket) closes the connection with.
    public func disconnect(_ client: NetClientID, close: NetCloseReason = .kicked) {
        guard let state = clientStates[client] else { return }
        for _ in 0..<3 { sendConnected(.disconnect, to: state) { $0.u8(NetDisconnectReason.kicked.rawValue) } }
        remove(client, reason: .kicked, close: close)
    }

    /// The next input commands of `client` in order (at most `max`), marking them processed: the
    /// game applies each for one fixed step. Commands that never arrived are skipped.
    public func takeInputs(from client: NetClientID, max: Int = 1) -> [NetInputCommand] {
        guard let state = clientStates[client], max > 0 else { return [] }
        let sequences = state.pendingInputs.keys.sorted().prefix(max)
        var commands: [NetInputCommand] = []
        for sequence in sequences {
            commands.append(NetInputCommand(sequence: sequence, bytes: state.pendingInputs.removeValue(forKey: sequence)!))
            state.lastProcessedInput = sequence
        }
        return commands
    }

    /// Input commands of `client` received but not taken yet.
    public func queuedInputCount(of client: NetClientID) -> Int { clientStates[client]?.pendingInputs.count ?? 0 }

    public func receive() { receive(time: now) }

    public func receive(time: Double) {
        now = max(now, time)
        for datagram in transport.receive() {
            guard var (kind, parsed) = NetPacket.parse(datagram.bytes) else {
                rejectedPackets += 1
                continue
            }
            if security.isSecure, kind.isConnected {
                // Only from a connected client, and only if it authenticates (clients admitted
                // over TLS have no session: TLS authenticated the bytes).
                guard let id = clientsByPeer[datagram.from], let state = clientStates[id] else {
                    rejectedPackets += 1
                    continue
                }
                if let session = state.session {
                    guard let plain = session.open(datagram.bytes, stats: &securityStats), let (k, r) = NetPacket.parse(plain) else {
                        rejectedPackets += 1
                        continue
                    }
                    (kind, parsed) = (k, r)
                }
            }
            var reader = parsed
            do {
                try handle(kind, &reader, from: datagram.from, size: datagram.bytes.count)
            } catch {
                rejectedPackets += 1
            }
        }
    }

    private func handle(_ kind: NetPacket.Kind, _ r: inout ByteReader, from peer: PeerID, size: Int) throws {
        let bucket = UInt64(max(0, now) / 10)
        switch kind {
        case .connectRequest, .challengeResponse, .tokenRequest, .tokenResponse:
            guard (kind == .tokenRequest || kind == .tokenResponse) == security.isSecure else {
                securityStats.unexpectedPackets += 1
                if !warnedPlaintext, security.isSecure {
                    warnedPlaintext = true
                    EngineLog.warning("plaintext connection request from \(peer) ignored: this server requires connect tokens "
                                      + "(a client in .insecureDevelopment mode?)", category: "net")
                }
                throw NetError.malformed("handshake of the other security mode")
            }
            guard limiter.allow(peer, now: now) else {
                securityStats.rateLimited += 1
                throw NetError.malformed("handshake rate limit")
            }
            if case .connectTokens(let validator) = security {
                try handleToken(kind, &r, from: peer, validator: validator, bucket: bucket)
            } else {
                try handleInsecure(kind, &r, from: peer, size: size, bucket: bucket)
            }
        case .challenge, .denied, .accepted, .snapshotFragment, .tokenChallenge, .tokenDenied:
            securityStats.unexpectedPackets += 1
            throw NetError.malformed("server-bound kind")
        case .keepAlive, .disconnect, .clientUpdate:
            guard let id = clientsByPeer[peer], let state = clientStates[id] else { return } // not connected: no answer
            try state.connection.readHeader(&r, now: now, packetSize: size)
            state.confirmed = true
            for message in state.connection.delivered { events.append(.message(id, message)) }
            state.connection.delivered = []
            switch kind {
            case .disconnect:
                remove(id, reason: .requested)
            case .clientUpdate:
                try readClientUpdate(&r, state)
            default:
                break
            }
        }
    }

    /// The plaintext handshake (`.insecureDevelopment`).
    private func handleInsecure(_ kind: NetPacket.Kind, _ r: inout ByteReader, from peer: PeerID, size: Int, bucket: UInt64) throws {
        switch kind {
        case .connectRequest:
            guard size >= NetPacket.connectRequestSize else { throw NetError.malformed("short request") }
            let salt = try r.u64()
            if let id = clientsByPeer[peer] {
                clientStates[id]?.lastAcceptedSent = -.infinity
                return
            }
            if clientStates.count >= maxClients {
                transport.send(NetPacket.make(.denied) { $0.u64(salt); $0.u8(NetDisconnectReason.serverFull.rawValue) }, to: peer)
                transport.closePeer(peer, reason: .serverFull) // a WebSocket gets a close frame (1013) after the denial
                return
            }
            let token = NetPacket.challengeToken(secret: secret, peer: peer, salt: salt, bucket: bucket)
            transport.send(NetPacket.make(.challenge) { $0.u64(salt); $0.u64(token) }, to: peer)
        case .challengeResponse:
            guard size >= NetPacket.connectRequestSize else { throw NetError.malformed("short response") }
            let salt = try r.u64()
            let token = try r.u64()
            guard token == NetPacket.challengeToken(secret: secret, peer: peer, salt: salt, bucket: bucket)
                    || (bucket > 0 && token == NetPacket.challengeToken(secret: secret, peer: peer, salt: salt, bucket: bucket - 1)) else {
                throw NetError.malformed("challenge token")
            }
            if let id = clientsByPeer[peer] {
                clientStates[id]?.lastAcceptedSent = -.infinity
                return
            }
            if clientStates.count >= maxClients {
                transport.send(NetPacket.make(.denied) { $0.u64(salt); $0.u8(NetDisconnectReason.serverFull.rawValue) }, to: peer)
                transport.closePeer(peer, reason: .serverFull) // a WebSocket gets a close frame (1013) after the denial
                return
            }
            admit(peer: peer, session: nil, token: nil)
        default:
            break
        }
    }

    private func admit(peer: PeerID, session: NetSession?, token: NetConnectTokenContents?) {
        let id = NetClientID(nextClientID)
        nextClientID += 1
        let state = ClientState(id: id, peer: peer, now: now)
        state.session = session
        state.token = token
        clientStates[id] = state
        clientsByPeer[peer] = id
        events.append(.connected(id))
        state.lastAcceptedSent = now
        sendConnected(.accepted, to: state) { $0.u32(id.value) }
    }

    /// The connect-token handshake (see NetSecurity.swift). Nothing is answered before the token
    /// checks out; the challenge is smaller than the request.
    private func handleToken(_ kind: NetPacket.Kind, _ r: inout ByteReader, from peer: PeerID, validator: NetConnectTokenValidator,
                             bucket: UInt64) throws {
        let protocolID = try r.u64()
        let expireTime = try r.u64()
        let salt = try r.u64()
        let sealed = try r.bytes(NetConnectToken.sealedSize)
        let contents: NetConnectTokenContents
        switch validator.validate(protocolID: protocolID, expireTime: expireTime, sealed: sealed) {
        case .success(let value):
            contents = value
        case .failure(.expired):
            securityStats.expiredTokens += 1
            throw NetError.malformed("expired token")
        case .failure:
            securityStats.rejectedTokens += 1
            throw NetError.malformed("connect token")
        }
        let challengeKey = self.challengeKey
        func challengeMac(_ serverNonce: [UInt8], _ bucket: UInt64) -> [UInt8] {
            NetChallenge.mac(key: challengeKey, peer: peer, salt: salt, serverNonce: serverNonce, clientID: contents.clientID,
                             tokenNonce: contents.tokenNonce, bucket: bucket)
        }
        var serverNonce: [UInt8]?
        if kind == .tokenResponse {
            // The response's sealed part: server nonce and mac, under the token's client-to-server key.
            let inner = Array(r.data[0..<NetPacket.headerSize]) + r.rest()
            guard let plain = NetPacketCrypto.open(inner, key: contents.clientToServerKey.bytes, protocolID: protocolID) else {
                securityStats.forgedPackets += 1
                throw NetError.malformed("challenge response")
            }
            var p = ByteReader(plain)
            p.offset = NetPacket.headerSize
            let nonce = try p.bytes(NetChallenge.nonceSize)
            let mac = try p.bytes(NetChallenge.macSize)
            guard p.isAtEnd else { throw NetError.malformed("challenge response") }
            guard constantTimeEqual(mac, challengeMac(nonce, bucket))
                    || (bucket > 0 && constantTimeEqual(mac, challengeMac(nonce, bucket - 1))) else {
                securityStats.rejectedChallenges += 1
                throw NetError.malformed("challenge")
            }
            if clientsByPeer[peer] == nil {
                guard usedChallenges[NetChallenge.usedKey(salt: salt, serverNonce: nonce)] == nil else {
                    securityStats.rejectedChallenges += 1
                    throw NetError.malformed("challenge reused")
                }
            }
            serverNonce = nonce
        } else {
            guard r.isAtEnd else { throw NetError.malformed("trailing bytes") }
        }
        if let id = clientsByPeer[peer] {
            // Already admitted (the accepted packet was lost): send it again.
            if clientStates[id]?.token?.clientID == contents.clientID { clientStates[id]?.lastAcceptedSent = -.infinity }
            return
        }
        guard !clientStates.values.contains(where: { $0.token?.clientID == contents.clientID }) else {
            securityStats.duplicateClients += 1
            throw NetError.malformed("client id connected")
        }
        let tls = transport.isChannelSecure(peer)
        if clientStates.count >= maxClients {
            let packet = NetPacket.make(.tokenDenied) { $0.u64(salt); $0.u8(NetDisconnectReason.serverFull.rawValue) }
            var generator = SystemRandomNumberGenerator()
            transport.send(tls ? packet : NetPacketCrypto.seal(packet, key: contents.serverToClientKey.bytes, sequence: generator.next(),
                                                               protocolID: protocolID), to: peer)
            transport.closePeer(peer, reason: .serverFull) // a WebSocket gets a close frame (1013) after the denial
            return
        }
        if tls {
            // TLS (wss://): the channel already proves the address and protects the packets.
            admit(peer: peer, session: nil, token: contents)
            return
        }
        if let serverNonce {
            usedChallenges = usedChallenges.filter { now - $0.value < 25 }
            usedChallenges[NetChallenge.usedKey(salt: salt, serverNonce: serverNonce)] = now
            let session = NetSession(c2s: contents.clientToServerKey, s2c: contents.serverToClientKey, salt: salt, serverNonce: serverNonce,
                                     protocolID: protocolID, isServer: true)
            admit(peer: peer, session: session, token: contents)
            return
        }
        let nonce = NetRandom.bytes(NetChallenge.nonceSize)
        let packet = NetPacket.make(.tokenChallenge) { w in
            w.u64(salt)
            w.bytes(nonce)
            w.bytes(challengeMac(nonce, bucket))
        }
        var generator = SystemRandomNumberGenerator()
        transport.send(NetPacketCrypto.seal(packet, key: contents.serverToClientKey.bytes, sequence: generator.next(), protocolID: protocolID),
                       to: peer)
    }

    private func readClientUpdate(_ r: inout ByteReader, _ state: ClientState) throws {
        let ack = try r.u32()
        let missing = try r.varint64()
        guard missing <= UInt64(UInt32.max) else { throw NetError.malformed("ack field") }
        let newest = try r.u32()
        let count = try r.varint(max: NetLimitsInternal.maxInputsPerPacket)
        guard UInt32(count) <= newest else { throw NetError.malformed("input count") }
        var inputs: [(UInt32, [UInt8])] = []
        for i in 0..<count {
            inputs.append((newest - UInt32(count - 1 - i), try r.bytes(r.varint(max: NetLimitsInternal.maxInputSize))))
        }
        guard r.isAtEnd else { throw NetError.malformed("trailing bytes") }
        // Acks can arrive out of order: keep the newest that is still a baseline, and every
        // snapshot the client has among the 32 before it (bits set: missing).
        if ack > 0, ack <= tick, state.sent[ack] != nil {
            if ack > (state.ackedTick ?? 0) { state.ackedTick = ack }
            state.acked.insert(ack)
            for i in 0..<32 where missing & (1 << UInt64(i)) == 0 && ack > UInt32(i + 1) {
                let t = ack - UInt32(i + 1)
                if state.sent[t] != nil { state.acked.insert(t) }
            }
        }
        for (sequence, bytes) in inputs where sequence > state.lastProcessedInput && state.pendingInputs[sequence] == nil {
            guard state.pendingInputs.count < NetLimitsInternal.maxQueuedInputs else { break }
            state.pendingInputs[sequence] = bytes
        }
    }

    private func remove(_ client: NetClientID, reason: NetDisconnectReason, close: NetCloseReason? = nil) {
        guard let state = clientStates.removeValue(forKey: client) else { return }
        clientsByPeer[state.peer] = nil
        transport.closePeer(state.peer, reason: close ?? NetCloseReason(reason))
        lastSnapshotBytes[client] = nil
        lastSnapshotWireBytes[client] = nil
        lastSnapshotDeferred[client] = nil
        players[client] = nil
        viewpoints[client] = nil
        relevantTo[client] = nil
        owners = owners.filter { $0.value != client }
        events.append(.disconnected(client, reason))
    }

    /// Sends a connected packet: packet header, connection header (acks, due messages), body.
    private func sendConnected(_ kind: NetPacket.Kind, to state: ClientState, budget: Int = NetPacket.connectionHeaderReserve,
                               _ body: (inout ByteWriter) -> Void = { _ in }) {
        var packet = NetPacket.make(kind) { w in
            state.connection.writeHeader(&w, now: now, budget: budget)
            body(&w)
        }
        if let session = state.session { packet = session.seal(packet) }
        state.connection.didSend(bytes: packet.count, now: now)
        transport.send(packet, to: state.peer)
    }

    // MARK: Snapshots

    /// The replicated state now: every entity with `Replicated`, by id (given one if needed),
    /// with every listed component (owner-only ones included).
    public func captureState() -> NetWorldState {
        let saved = captureCache
        defer { captureCache = saved }
        return capture().state
    }

    /// One snapshot's capture: the full state and what interest management needs.
    struct Captured {
        var state: NetWorldState = [:]
        var priorities: [EntityID: Float] = [:]
        var ids: [EntityID] = []
        var entities: [Entity] = []
        /// World positions (nil: no Transform: relevant to everyone).
        var positions: [Vec3?] = []
        var radii: [Float?] = []
        var indexByID: [EntityID: Int32] = [:]
        /// Entities sent to everyone, and ones with a radius over the default (checked apart from the grid).
        var always: [Int32] = []
        var large: [Int32] = []
        /// Owner-only component names present on an entity, and the entities' owners.
        var ownerOnly: [EntityID: Set<String>] = [:]
        var owned: [NetClientID: [EntityID]] = [:]
        var ownerOf: [EntityID: NetClientID] = [:]
        /// Replicated parent of each replicated child.
        var parents: [Int32: Int32] = [:]
        var grid: NetRelevanceGrid?
        /// The tick each entity's captured value (components, parent, owner) last changed.
        var changeTick: [EntityID: UInt32] = [:]
        /// Per-player phasing (item 12): nil when nothing is phased (no `Phase` and no visibility
        /// rules); else the entities `World.isVisible(_:toPlayer:)` must be asked about.
        var phased: [(id: EntityID, entity: Entity)]?
    }

    /// Each entity's components as last captured: an unchanged (Equatable-equal) component
    /// reuses its bytes instead of encoding again, and the tick it last changed lets a client
    /// whose baseline has that version skip the entity's diff.
    private struct CachedEntity {
        var values: [String: any Component] = [:]
        var state: [String: [UInt8]] = [:]
        var owner: NetClientID?
        var changeTick: UInt32 = 0
        var seen: UInt32 = 0
        /// `Replicated.fields` the values were encoded with.
        var fields: [String: [String]] = [:]
    }
    private var captureCache: [EntityID: CachedEntity] = [:]

    private var audienceCache: [String: ReplicationAudience] = [:]
    private var defaultFieldsCache: [String: [String]?] = [:]

    /// `Replicated.fields(of:)` with the types' `ReplicatedFields` looked up once.
    private func replicatedFields(of name: String, in replicated: Replicated) -> [String]? {
        if let list = replicated.fields[name], !list.isEmpty { return list }
        if let cached = defaultFieldsCache[name] { return cached }
        let value = Replicated.defaultFields(ofComponent: name)
        defaultFieldsCache[name] = .some(value)
        return value
    }

    private func audience(of name: String) -> ReplicationAudience {
        if let cached = audienceCache[name] { return cached }
        let value = Replicated.audience(ofComponent: name)
        audienceCache[name] = value
        return value
    }

    /// One replicated entity's part of a capture: gathered on the main actor, encoded on a job
    /// thread (`encodeCapture`), merged on the main actor in entity order.
    private struct CaptureItem {
        let entity: Entity
        let id: EntityID
        let replicated: Replicated
        let parent: Entity?
        let parentID: EntityID?
        let owner: NetClientID?
        /// The components to send (listed and present), with their `Replicated.fields` and
        /// whether only their owner gets them.
        var components: [(name: String, value: any Component, fields: [String]?, ownerOnly: Bool)] = []
        /// The entity's cache entry before this capture (seen: 0 when it had none).
        var cache: CachedEntity
        /// Filled by `encodeCapture`.
        var encoded: [String: [UInt8]] = [:]
        var ownerOnly: Set<String> = []
        var failures: [(name: String, error: String)] = []
        /// An `Entity` in a component had no id yet: encode again on the main actor (which gives it one).
        var missedID = false
    }

    private func capture() -> Captured {
        var captured = Captured()
        var replicatedEntities: [(Entity, Replicated)] = []
        world.query(Replicated.self) { replicatedEntities.append(($0, $1)) }
        var ownerByEntity = owners
        for (client, player) in players { ownerByEntity[player] = client }
        let settings = relevance
        captured.ids.reserveCapacity(replicatedEntities.count)

        // Gather on the main actor: ids (given in entity order), components, parents, owners.
        var items: [CaptureItem] = []
        items.reserveCapacity(replicatedEntities.count)
        // Each component name's store, looked up once (nil: no such component in the world).
        var readers: [String: ComponentReader?] = [:]
        for (entity, replicated) in replicatedEntities {
            guard let id = world.ensureID(of: entity) else { continue }
            let parent = world.parent(of: entity)
            var item = CaptureItem(entity: entity, id: id, replicated: replicated, parent: parent, parentID: parent.flatMap { world.ensureID(of: $0) },
                                   owner: Self.owner(of: entity, in: ownerByEntity, world: world), cache: captureCache[id] ?? CachedEntity())
            for name in replicated.components where name != NetHierarchy.parentKey {
                let reader: ComponentReader?
                if let known = readers[name] {
                    reader = known
                } else {
                    reader = world.componentReader(named: name)
                    readers[name] = .some(reader)
                }
                guard let component = reader?.component(of: entity) else { continue }
                item.components.append((name, component, replicatedFields(of: name, in: replicated), audience(of: name) == .owner))
            }
            items.append(item)
        }

        // Compare and encode on the job system: each item reads only itself and the id snapshot,
        // so the bytes don't depend on the thread count.
        let world = self.world, ids = world.entityIDTable, tick = self.tick
        items.withUnsafeMutableBufferPointer { buffer in
            jobs.parallelFor(0..<buffer.count, batchSize: 16, name: "net capture") { range in
                let mapping = NetEntityMapping(world: world, ids: ids)
                for i in range { Self.encodeCapture(&buffer[i], mapping: mapping, tick: tick) }
            }
        }

        // Merge in entity order.
        for var item in items {
            if item.missedID {
                // Give the referenced entities ids, then encode again.
                item.encoded = [:]
                item.ownerOnly = []
                item.failures = []
                Self.encodeCapture(&item, mapping: NetEntityMapping(world: world), tick: tick)
            }
            for failure in item.failures where encodeFailures.insert(failure.name).inserted {
                EngineLog.warning("can't encode \(failure.name): \(failure.error)", category: "net")
            }
            let id = item.id, entity = item.entity, replicated = item.replicated, parent = item.parent
            captureCache[id] = item.cache
            captured.changeTick[id] = item.cache.changeTick
            captured.state[id] = item.encoded
            captured.priorities[id] = replicated.priority
            if !item.ownerOnly.isEmpty { captured.ownerOnly[id] = item.ownerOnly }
            if let owner = item.owner {
                captured.ownerOf[id] = owner
                captured.owned[owner, default: []].append(id)
            }
            guard let settings else { continue }
            let index = Int32(captured.ids.count)
            captured.ids.append(id)
            captured.entities.append(entity)
            captured.indexByID[id] = index
            var position: Vec3?
            if let transform = world.get(Transform.self, for: entity) {
                if parent == nil {
                    position = transform.position
                } else {
                    let m = world.worldMatrix(of: entity)
                    position = Vec3(m.c3.x, m.c3.y, m.c3.z)
                }
            }
            captured.positions.append(position)
            // Attachments (a boss's weapon) take the radius of the nearest replicated ancestor that sets one.
            var radius = replicated.relevanceRadius
            var always = replicated.alwaysRelevant
            var ancestor = parent
            var depth = 0
            while radius == nil, !always, let current = ancestor, depth < 64 {
                if let marker = world.get(Replicated.self, for: current) {
                    radius = marker.relevanceRadius
                    always = marker.alwaysRelevant
                }
                ancestor = world.parent(of: current)
                depth += 1
            }
            captured.radii.append(radius)
            if always || position == nil {
                captured.always.append(index)
            } else if let radius, radius > settings.radius {
                captured.large.append(index)
            }
        }
        // Phasing: with visibility rules every entity is asked about, else only phased ones.
        if !world.quests.visibilityRules.isEmpty || world.count(of: Phase.self) > 0 {
            let all = world.quests.visibilityRules.isEmpty == false
            var phased: [(id: EntityID, entity: Entity)] = []
            for (entity, _) in replicatedEntities {
                guard let id = world.id(of: entity), captured.state[id] != nil, all || world.phase(of: entity) != nil else { continue }
                phased.append((id, entity))
            }
            captured.phased = phased
        }
        if captureCache.count > captured.state.count {
            captureCache = captureCache.filter { $0.value.seen == tick }
        }
        if let settings {
            var grid = NetRelevanceGrid(cellSize: settings.cellSize)
            for (i, position) in captured.positions.enumerated() {
                guard let position else { continue }
                grid.insert(Int32(i), at: position)
            }
            captured.grid = grid
            for (i, id) in captured.ids.enumerated() {
                guard let bytes = captured.state[id]?[NetHierarchy.parentKey], let parentID = NetHierarchy.decode(bytes),
                      let p = captured.indexByID[parentID] else { continue }
                captured.parents[Int32(i)] = p
            }
        }
        return captured
    }

    /// One entity's components as bytes, reusing the cached bytes of values that didn't change,
    /// and its cache entry for this tick (runs on a job thread: touches only `item`).
    nonisolated private static func encodeCapture(_ item: inout CaptureItem, mapping: NetEntityMapping, tick: UInt32) {
        var cache = item.cache
        let replicated = item.replicated
        if cache.fields != replicated.fields {
            // Other fields to send: encode everything again.
            cache.values = [:]
            cache.fields = replicated.fields
        }
        var components: [String: [UInt8]] = [:]
        mapping.missed = false
        for (name, component, fields, ownerOnly) in item.components {
            if name != Transform.componentName, let previous = cache.values[name], let bytes = cache.state[name],
               netSameValue(previous, component) {
                components[name] = bytes
            } else {
                do {
                    components[name] = try NetComponentCoder.encode(component, transform: replicated.transform, entities: mapping, fields: fields)
                    cache.values[name] = component
                } catch {
                    item.failures.append((name, "\(error)"))
                    continue
                }
            }
            if ownerOnly { item.ownerOnly.insert(name) }
        }
        if mapping.missed {
            item.missedID = true
            return
        }
        if let parentID = item.parentID { components[NetHierarchy.parentKey] = NetHierarchy.encode(parentID) }
        if cache.seen == 0 || components != cache.state || item.owner != cache.owner { cache.changeTick = tick }
        cache.state = components
        cache.owner = item.owner
        cache.seen = tick
        if cache.values.count > components.count { cache.values = cache.values.filter { components[$0.key] != nil } }
        item.cache = cache
        item.encoded = components
        item.missedID = false
    }

    /// One client's part of a snapshot: what the serial passes found for it (viewpoint, the
    /// `relevantTo` entities as capture indices, the view) and, after the parallel pass, the
    /// bytes to send.
    private struct ClientPlan {
        let c: ClientState
        var viewpoint: Vec3?
        var extra: [Int32] = []
        var view: [EntityID: RelevantEntry] = [:]
        /// Without `relevance`: the state after phasing (nil: the whole capture).
        var phasedState: NetWorldState?
        var output: ClientOutput?
    }

    private struct ClientOutput {
        var packet: [UInt8]
        var rawBytes: Int
        var wireBytes: Int
        var deferred: Int
        var change: NetRelevanceChange?
    }

    /// What every client's snapshot is built from (read only while they are built in parallel).
    private struct SnapshotContext {
        let captured: Captured
        let settings: NetRelevanceSettings?
        let tick: UInt32
        let time: Double
        let sendInterval: Double
        let bandwidthLimit: Int?
        let compression: NetSnapshotCompression
        let historyLength: Int
    }

    /// Where `client` sees from: its `viewpoints` entry, else its player's captured position.
    private func viewpoint(of client: NetClientID, _ captured: Captured) -> Vec3? {
        viewpoints[client] ?? players[client].flatMap { player -> Vec3? in
            guard let id = world.id(of: player), let i = captured.indexByID[id] else {
                return world.get(Transform.self, for: player)?.position
            }
            return captured.positions[Int(i)]
        }
    }

    /// The entities within reach of `viewpoint` (grid and radius, with hysteresis against
    /// `previous`), the large-radius and always-relevant ones and `extra` (`relevantTo`).
    /// Pure, so clients' views are found in parallel; the game's hooks (phasing, `isVisible`)
    /// run after it on the main thread, own entities and parents in `buildSnapshot`.
    nonisolated private static func radiusView(previous: [EntityID: RelevantEntry], viewpoint: Vec3?, extra: [Int32], captured: Captured,
                                               settings: NetRelevanceSettings) -> [EntityID: RelevantEntry] {
        var view: [EntityID: RelevantEntry] = [:]
        view.reserveCapacity(previous.count + 16)
        let grow = 1 + max(0, settings.hysteresis)
        let positions = captured.positions, radii = captured.radii, ids = captured.ids
        func distance(_ i: Int32) -> Float? {
            guard let viewpoint, let position = positions[Int(i)] else { return nil }
            return length(position - viewpoint)
        }
        if let viewpoint, let grid = captured.grid {
            let defaultRadius = settings.radius
            func consider(_ i: Int32) {
                guard let position = positions[Int(i)] else { return }
                let radius = radii[Int(i)] ?? defaultRadius
                let distance = length(position - viewpoint)
                guard distance <= radius * grow else { return }
                let id = ids[Int(i)]
                if distance <= radius || previous[id] != nil {
                    view[id] = RelevantEntry(distance: distance, reason: .radius)
                }
            }
            for cell in grid.cells(near: viewpoint, radius: defaultRadius * grow) {
                for i in cell { consider(i) }
            }
            for i in captured.large { consider(i) }
        }
        for i in captured.always { view[ids[Int(i)]] = RelevantEntry(distance: distance(i), reason: .always) }
        for i in extra { view[ids[Int(i)]] = RelevantEntry(distance: distance(i), reason: .relevantTo) }
        return view
    }

    /// Per-player phasing (item 12): removes what `player` can't see (`World.isVisible(_:toPlayer:)`)
    /// from a client's view, but never its own entities.
    private static func removePhasedOut<Value>(_ view: inout [EntityID: Value], captured: Captured, player: Entity, own: Set<EntityID>,
                                               world: World) {
        guard let phased = captured.phased, world.isAlive(player) else { return }
        for (id, entity) in phased where view[id] != nil && !own.contains(id) {
            if !world.isVisible(entity, toPlayer: player) { view[id] = nil }
        }
    }

    /// What the last snapshot spent, by phase (see `NetServerTimings`).
    public private(set) var lastTimings = NetServerTimings()
    /// The job system `sendSnapshot` builds clients' snapshots on (each client's view, delta,
    /// budget and encoding are independent; packets go out in client order afterwards, so the
    /// bytes don't depend on the thread count). `ENGINE_JOB_THREADS` sizes the shared pool.
    public var jobs: JobSystem = .shared

    /// Captures the state and sends every client its delta.
    public func sendSnapshot(time: Double) {
        now = max(now, time)
        tick += 1
        var mark = monotonicNanoseconds()
        func lap() -> Double {
            let t = monotonicNanoseconds()
            defer { mark = t }
            return Double(t &- mark) / 1e6
        }
        let captured = capture()
        lastCapture = captured
        desyncRecorder?.record(tick: tick, time: time, state: captured.state)
        var timings = NetServerTimings()
        timings.receiveMs = lastTimings.receiveMs
        timings.captureMs = lap()
        let settings = relevance
        var plans: [ClientPlan] = clients.compactMap { clientStates[$0].map { ClientPlan(c: $0) } }

        // Relevance: viewpoints and hooks on the main thread, the grid and radius in parallel.
        for i in plans.indices {
            let c = plans[i].c
            c.own = Set(captured.owned[c.id] ?? [])
            if settings != nil {
                plans[i].viewpoint = viewpoint(of: c.id, captured)
                if let extra = relevantTo[c.id] {
                    plans[i].extra = extra.compactMap { world.id(of: $0).flatMap { captured.indexByID[$0] } }.sorted()
                }
            } else if let player = players[c.id], captured.phased != nil {
                var state = captured.state
                Self.removePhasedOut(&state, captured: captured, player: player, own: c.own, world: world)
                plans[i].phasedState = state
            }
        }
        if let settings {
            plans.withUnsafeMutableBufferPointer { buffer in
                jobs.parallelFor(0..<buffer.count, batchSize: 4, name: "net relevance") { range in
                    for i in range {
                        buffer[i].view = Self.radiusView(previous: buffer[i].c.relevant, viewpoint: buffer[i].viewpoint, extra: buffer[i].extra,
                                                         captured: captured, settings: settings)
                    }
                }
            }
            if captured.phased != nil || isVisible != nil {
                for i in plans.indices {
                    let c = plans[i].c
                    if let player = players[c.id] { Self.removePhasedOut(&plans[i].view, captured: captured, player: player, own: c.own, world: world) }
                    if let isVisible {
                        for id in Array(plans[i].view.keys) where !c.own.contains(id) {
                            if let index = captured.indexByID[id], !isVisible(c.id, captured.entities[Int(index)]) { plans[i].view[id] = nil }
                        }
                    }
                }
            }
        }
        timings.relevanceMs = lap()

        // Each client's delta, budget and encoding, in parallel.
        let context = SnapshotContext(captured: captured, settings: settings, tick: tick, time: time, sendInterval: sendInterval,
                                      bandwidthLimit: bandwidthLimit, compression: compression, historyLength: historyLength)
        plans.withUnsafeMutableBufferPointer { buffer in
            jobs.parallelFor(0..<buffer.count, batchSize: 1, name: "net snapshots") { range in
                for i in range { buffer[i].output = Self.buildSnapshot(&buffer[i], context) }
            }
        }
        timings.encodeMs = lap()

        // Out in client order.
        var changes: [NetRelevanceChange] = []
        for plan in plans {
            guard let output = plan.output else { continue }
            let c = plan.c
            lastSnapshotBytes[c.id] = output.rawBytes
            lastSnapshotWireBytes[c.id] = output.wireBytes
            lastSnapshotDeferred[c.id] = output.deferred
            c.snapshotsSent += 1
            c.snapshotBytesSent += output.packet.count
            sendFragments(output.packet, tick: tick, to: c)
            if let change = output.change { changes.append(change) }
        }
        if !relevanceObservers.isEmpty {
            for change in changes {
                for observer in relevanceObservers { observer(change) }
            }
        }
        timings.sendMs = lap()
        timings.clients = plans.count
        timings.snapshot = true
        lastTimings = timings
    }

    /// One client's snapshot (runs on a job thread: touches only `plan.c` and reads `context`).
    nonisolated private static func buildSnapshot(_ plan: inout ClientPlan, _ context: SnapshotContext) -> ClientOutput {
        let c = plan.c
        let captured = context.captured
        let settings = context.settings
        let tick = context.tick, time = context.time, sendInterval = context.sendInterval
        let (base, baselineTick, covers, merged) = baseline(for: c, tick: tick, historyLength: context.historyLength)
        let baseline = baselineTick == nil ? nil : base.state
        // This client's state: its view, without owner-only components it doesn't own.
        var state: NetWorldState
        if let settings {
            var view = plan.view
            plan.view = [:]
            let viewpoint = plan.viewpoint
            func distance(_ i: Int32) -> Float? {
                guard let viewpoint, let position = captured.positions[Int(i)] else { return nil }
                return length(position - viewpoint)
            }
            for id in c.own {
                guard let i = captured.indexByID[id] else { continue }
                view[id] = RelevantEntry(distance: distance(i), reason: .own)
            }
            // Replicated ancestors go with their children, so hierarchies arrive whole.
            if !captured.parents.isEmpty {
                var pending = Array(view.keys)
                while let id = pending.popLast() {
                    guard let i = captured.indexByID[id], let p = captured.parents[i] else { continue }
                    let parentID = captured.ids[Int(p)]
                    guard view[parentID] == nil else { continue }
                    view[parentID] = RelevantEntry(distance: distance(p), reason: .parent)
                    pending.append(parentID)
                }
            }
            for id in c.relevant.keys where view[id] == nil {
                c.lastSent[id] = nil
                c.heldSent.remove(id)
                c.unannounced.remove(id)
                c.relevanceStats.left += 1
            }
            for id in view.keys where c.relevant[id] == nil {
                c.relevanceStats.entered += 1
                if !c.announced.contains(id) { c.unannounced.insert(id) }
            }
            c.relevant = view
            state = [:]
            state.reserveCapacity(view.count)
            for id in view.keys { state[id] = captured.state[id] }
        } else {
            state = plan.phasedState ?? captured.state
            plan.phasedState = nil
            // Everything is relevant (the debugger reads the capture), but phasing still hides.
            if !c.relevant.isEmpty { c.relevant = [:] }
        }
        if !captured.ownerOnly.isEmpty {
            // Walk whichever is smaller: this client's entities or the ones with owner-only parts.
            let ids = state.count < captured.ownerOnly.count ? Array(state.keys) : Array(captured.ownerOnly.keys)
            for id in ids {
                guard let names = captured.ownerOnly[id], captured.ownerOf[id] != c.id, var components = state[id] else { continue }
                for name in names { components[name] = nil }
                state[id] = components
            }
        }
        // Distance bands: an entity whose band isn't due keeps what the client has (the
        // value in flight, or else the acknowledged one); new entities always go.
        var held: Set<EntityID> = []
        if let settings, !settings.bands.isEmpty {
            let slack = sendInterval * 0.5
            for (id, entry) in c.relevant {
                guard let distance = entry.distance, let last = c.lastSent[id] else { continue }
                let interval = settings.interval(at: distance)
                guard interval > sendInterval, time - last < interval - slack else { continue }
                let known = base.versions[id] ?? 0
                let have: [String: [UInt8]]?
                if let latest = c.latest[id], latest.tick > known { have = latest.value } else { have = base.state[id] }
                guard let have, have != state[id] else { continue }
                state[id] = have
                held.insert(id)
                c.relevanceStats.heldByRate += 1
            }
        }
        var snapshot = delta(state, base: base, baselineTick: baselineTick, changeTick: captured.changeTick, heldSent: c.heldSent,
                             tick: tick, time: time)
        snapshot.mergedTicks = merged
        // Entities the client may show newer than the baseline (from a snapshot not
        // acknowledged yet) with something other than the current value: an empty entry
        // (or a removal by id) makes the current value the newest again.
        var waiting: Set<EntityID> = []
        for (id, latest) in c.latest {
            let target = state[id]
            let known = base.versions[id] ?? 0
            if target == nil, base.state[id] == nil, latest.value == nil, latest.tick <= known || c.acked.contains(latest.tick) {
                c.latest[id] = nil // its removal arrived
                continue
            }
            guard latest.tick > known else { continue } // the baseline has it, or newer
            if latest.value == target {
                // In flight with the current value: it waits for its ack, and goes again
                // once its snapshot is taken as lost (a change is in the delta then).
                if !c.lost(latest.tick, now: time, interval: sendInterval) {
                    waiting.insert(id)
                } else if target == nil, base.state[id] == nil {
                    snapshot.removed.append(id)
                }
                continue
            }
            if target != nil {
                if snapshot.changed[id] == nil { snapshot.changed[id] = [:] }
            } else if base.state[id] == nil {
                snapshot.removed.append(id)
            }
        }
        var deferred = 0
        if let limit = context.bandwidthLimit {
            let budget = Int(Double(limit) * sendInterval / max(0.2, c.compressionRatio))
            let relevant = c.relevant
            let priority: (EntityID) -> Float = { id in
                let base = captured.priorities[id] ?? 1
                guard let settings, let distance = relevant[id]?.distance else { return base }
                return base * settings.weight(at: distance, radius: settings.radius)
            }
            (snapshot, deferred) = prioritized(snapshot, baseline: baseline, priority: priority, waiting: waiting, client: c, budget: budget)
        }
        let next = base.advanced(by: snapshot)
        if state.keys.contains(where: { next.state[$0] == nil }) {
            snapshot.complete = false
            snapshot.pendingGaps = pendingGaps(server: state, client: next.state)
        }
        for id in snapshot.changed.keys { c.latest[id] = (tick, state[id]) }
        for id in snapshot.removed { c.latest[id] = (tick, nil) }
        if settings != nil {
            for id in snapshot.changed.keys {
                if held.contains(id) {
                    c.heldSent.insert(id)
                } else {
                    c.lastSent[id] = time
                    c.heldSent.remove(id)
                }
            }
        }
        c.sent[tick] = ClientState.Sent(state: next, covers: covers, time: time)
        if tick > UInt32(context.historyLength) {
            let old = tick - UInt32(context.historyLength)
            c.sent[old] = nil
            c.acked.remove(old)
        }
        recordComponentBytes(snapshot, baseline: baseline, client: c, time: time, sendInterval: sendInterval)
        c.relevanceStats.lastDroppedByBudget = deferred
        c.relevanceStats.droppedByBudget += deferred
        var change: NetRelevanceChange?
        if let settings { change = relevanceChange(c, base: base, time: time, delay: settings.enterNotificationDelay) }
        let raw = snapshot.encoded(baseline: baseline)
        // Bit 0: zlib.
        var flags: UInt8 = 0
        var body = raw
        let compress = context.compression == .all || (context.compression == .fullSnapshots && snapshot.baselineTick == nil)
        if compress, raw.count > 64 {
            let packed = NetCompression.deflate(raw)
            if packed.count < raw.count {
                flags |= 1
                body = packed
            }
        }
        c.compressionRatio += (Double(body.count) / Double(max(raw.count, 1)) - c.compressionRatio) * 0.2
        var w = ByteWriter()
        w.u8(flags)
        w.u32(c.lastProcessedInput)
        w.bytes(body)
        return ClientOutput(packet: w.data, rawBytes: raw.count, wireBytes: body.count, deferred: deferred, change: change)
    }

    /// The delta from `base` to `state` (as `NetSnapshot.init(state:baseline:)` makes it),
    /// skipping entities whose baseline value is the version captured now: unchanged since the
    /// snapshot that set it (`Captured.changeTick`), so equal without comparing bytes.
    /// (Nonisolated, as is the candidate sort: closures in main-actor code check the executor
    /// on every call, which was a third of a 300-client snapshot.)
    nonisolated private static func delta(_ state: NetWorldState, base: NetVersionedState, baselineTick: UInt32?, changeTick: [EntityID: UInt32],
                                          heldSent: Set<EntityID>, tick: UInt32, time: Double) -> NetSnapshot {
        guard baselineTick != nil else {
            return NetSnapshot(tick: tick, serverTime: time, state: state, baseline: nil, baselineTick: nil)
        }
        var snapshot = NetSnapshot(tick: tick, serverTime: time, state: [:], baseline: nil, baselineTick: nil)
        snapshot.baselineTick = baselineTick
        snapshot.changed.reserveCapacity(state.count)
        for (id, components) in state {
            guard let old = base.state[id] else {
                snapshot.changed[id] = components.mapValues { .some($0) }
                continue
            }
            if let version = base.versions[id], let changed = changeTick[id], changed <= version, !heldSent.contains(id) {
                continue
            }
            var diff: [String: [UInt8]?] = [:]
            for (name, bytes) in components where old[name] != bytes { diff[name] = bytes }
            for name in old.keys where components[name] == nil { diff[name] = .some(nil) }
            if !diff.isEmpty { snapshot.changed[id] = diff }
        }
        snapshot.removed = base.state.keys.filter { state[$0] == nil }.sorted()
        return snapshot
    }

    /// Entities that entered `c`'s view and that it has acknowledged for `delay` seconds, and
    /// ones that left it since the last call; nil when none.
    nonisolated private static func relevanceChange(_ c: ClientState, base: NetVersionedState, time: Double, delay: Double) -> NetRelevanceChange? {
        var entered: [EntityID] = [], left: [EntityID] = []
        for id in c.announced where c.relevant[id] == nil { left.append(id) }
        for id in left { c.announced.remove(id) }
        if c.ackedAt.count > c.unannounced.count { c.ackedAt = c.ackedAt.filter { c.unannounced.contains($0.key) } }
        for id in c.unannounced {
            guard base.state[id] != nil else { continue }
            let since = c.ackedAt[id] ?? time
            if time - since >= delay {
                entered.append(id)
            } else {
                c.ackedAt[id] = since
            }
        }
        for id in entered {
            c.announced.insert(id)
            c.unannounced.remove(id)
            c.ackedAt[id] = nil
        }
        guard !entered.isEmpty || !left.isEmpty else { return nil }
        return NetRelevanceChange(client: c.id, entered: entered.sorted(), left: left.sorted())
    }

    /// Adds what each component and each entity of `snapshot` costs (about) to `c`'s
    /// per-component and per-entity rates.
    nonisolated private static func recordComponentBytes(_ snapshot: NetSnapshot, baseline: NetWorldState?, client c: ClientState, time: Double,
                                                         sendInterval: Double) {
        var bytes: [String: Int] = [:]
        var byEntity: [EntityID: Int] = [:]
        var headers = 0
        for (id, diff) in snapshot.changed {
            let old = baseline?[id]
            let header = (old != nil ? 1 : 17) + 1
            headers += header
            var entityBytes = header
            defer { byEntity[id] = entityBytes }
            for (name, value) in diff {
                var size = 1
                if let value {
                    if name == Transform.componentName, let previous = old?[name],
                       let delta = NetComponentCoder.transformDeltaSize(from: previous, to: value) {
                        size += 1 + min(delta, value.count)
                    } else {
                        size += value.count + (value.count < 128 ? 1 : 2)
                    }
                }
                bytes[name, default: 0] += size
                entityBytes += size
            }
        }
        if headers > 0 { bytes["(entity)"] = headers }
        if !snapshot.removed.isEmpty { bytes["(removed)"] = snapshot.removed.count * 2 }
        let dt = c.lastSnapshotTime.map { time - $0 } ?? sendInterval
        c.lastSnapshotTime = time
        c.componentRates.record(bytes, dt: max(dt, sendInterval * 0.5))
        c.entityRates.record(byEntity, dt: max(dt, sendInterval * 0.5))
        // An entity that left the client starts again from zero when it comes back.
        for id in snapshot.removed { c.entityRates.forget(id) }
    }

    /// The baseline of the next snapshot to `c`: the newest state it acknowledged with the
    /// entities of its other acknowledged snapshots merged where newer; the acknowledged ticks
    /// that state then covers, and the ones merged that changed something (sent in the snapshot).
    nonisolated private static func baseline(for c: ClientState, tick: UInt32, historyLength: Int)
        -> (state: NetVersionedState, tick: UInt32?, covers: Set<UInt32>, merged: [UInt32]) {
        guard let acked = c.ackedTick, let sent = c.sent[acked] else { return (NetVersionedState(), nil, [], []) }
        var state = sent.state
        var covers = sent.covers
        covers.insert(acked)
        var merged: [UInt32] = []
        for t in c.acked.sorted() where t < acked && t + NetVersionedState.mergeWindow >= acked && !covers.contains(t) {
            guard let other = c.sent[t] else { continue }
            if state.merge(carriedBy: other.state, tick: t) { merged.append(t) }
            covers.insert(t)
        }
        if tick > UInt32(historyLength) {
            let horizon = tick - UInt32(historyLength)
            covers = covers.filter { $0 > horizon }
        }
        return (state, acked, covers, merged)
    }

    /// Where the server's entities missing from `client` sort among its ids (see `NetSnapshot.pendingGaps`).
    nonisolated private static func pendingGaps(server: NetWorldState, client: NetWorldState) -> [Int]? {
        var missing: [EntityID] = []
        for id in server.keys where client[id] == nil { missing.append(id) }
        let ids = client.keys.sorted()
        var gaps: Set<Int> = []
        for id in missing {
            var low = 0, high = ids.count
            while low < high {
                let mid = (low + high) / 2
                if ids[mid] < id { low = mid + 1 } else { high = mid }
            }
            gaps.insert(low)
            if gaps.count > NetSnapshot.maxPendingGaps { return nil }
        }
        return gaps.sorted()
    }

    /// The part of `snapshot` that fits `budget` bytes: removals, then changed entities by
    /// accumulated priority (ties by id), skipping ones that don't fit; at least one. Entities
    /// `waiting` for the ack of a snapshot that carried their current value come last and don't
    /// gain priority meanwhile, so a backlog moves on while they are in flight.
    nonisolated private static func prioritized(_ snapshot: NetSnapshot, baseline: NetWorldState?, priority: (EntityID) -> Float, waiting: Set<EntityID>,
                                                client: ClientState, budget: Int) -> (NetSnapshot, deferred: Int) {
        for id in client.priority.keys where snapshot.changed[id] == nil { client.priority[id] = nil }
        // Sorted by one key: waiting ones last, then by priority (ties by id).
        var candidates: [(id: EntityID, key: Double, waiting: Bool)] = []
        candidates.reserveCapacity(snapshot.changed.count)
        for id in snapshot.changed.keys {
            let isWaiting = waiting.contains(id)
            let priority = client.priority[id, default: 0] + (isWaiting ? 0 : priority(id))
            client.priority[id] = priority
            candidates.append((id, Double(priority) - (isWaiting ? 1e30 : 0), isWaiting))
        }
        Self.sortCandidates(&candidates)
        let names = Set(snapshot.changed.values.flatMap(\.keys)).reduce(0) { $0 + $1.utf8.count + 1 }
        var size = 20 + names + snapshot.removed.count * 2
        var chosen: [EntityID: [String: [UInt8]?]] = [:]
        var misses = 0
        for candidate in candidates {
            // Full (or nothing small enough came for a while): the rest wait.
            if !chosen.isEmpty, budget - size < 4 || misses >= 16 { break }
            guard let diff = snapshot.changed[candidate.id] else { continue }
            let cost = NetSnapshot.entrySize(diff, base: baseline?[candidate.id])
            guard (chosen.isEmpty && !candidate.waiting) || size + cost <= budget else {
                misses += 1
                continue
            }
            misses = 0
            chosen[candidate.id] = diff
            client.priority[candidate.id] = nil
            size += cost
        }
        // A parent new to the client goes with the children that refer to it, so entities
        // arrive with their hierarchy (over budget if need be).
        var pending = Array(chosen.keys)
        while let id = pending.popLast() {
            guard let bytes = chosen[id]?[NetHierarchy.parentKey] ?? nil, let parent = NetHierarchy.decode(bytes),
                  chosen[parent] == nil, baseline?[parent] == nil, let diff = snapshot.changed[parent] else { continue }
            chosen[parent] = diff
            client.priority[parent] = nil
            pending.append(parent)
        }
        var limited = snapshot
        limited.changed = chosen
        return (limited, candidates.count - chosen.count)
    }

    nonisolated private static func sortCandidates(_ candidates: inout [(id: EntityID, key: Double, waiting: Bool)]) {
        candidates.sort { $0.key != $1.key ? $0.key > $1.key : $0.id < $1.id }
    }

    private func sendFragments(_ payload: [UInt8], tick: UInt32, to client: ClientState) {
        let size = NetPacket.maxFragmentPayload
        let count = max(1, (payload.count + size - 1) / size)
        guard count <= 255 else {
            EngineLog.warning("snapshot of \(payload.count) bytes is over 255 fragments; not sent", category: "net")
            return
        }
        for index in 0..<count {
            let chunk = payload[(index * size)..<min(payload.count, (index + 1) * size)]
            sendConnected(.snapshotFragment, to: client) { w in
                w.u32(tick)
                w.u8(UInt8(index))
                w.u8(UInt8(count))
                w.bytes(Array(chunk))
            }
        }
    }
}

// MARK: Client

public enum NetClientEvent: Equatable, Sendable {
    case connected(NetClientID)
    case disconnected(NetDisconnectReason)
    /// A reliable message, in the order the server sent them.
    case message([UInt8])
}

public enum NetClientState: Equatable, Sendable {
    case connecting
    case connected(NetClientID)
    case disconnected(NetDisconnectReason)
}

/// One entity in the newest snapshot (what prediction reconciles to).
public struct NetReceivedEntity: Sendable {
    public var tick: UInt32
    public var serverTime: Double
    /// The newest of this client's input commands the server had applied.
    public var inputAck: UInt32
    public var components: [String: [UInt8]]
}

@MainActor
public final class NetClient {
    public let world: World
    public let transport: any NetTransport
    public let server: PeerID
    /// How far behind the newest snapshot the world is shown. Two to three snapshot intervals
    /// ride out a lost snapshot or two without stalling.
    public var interpolationDelay: Double = 0.1
    /// Received states kept for interpolation and as delta baselines.
    public var historyLength = 64
    /// Give up connecting after this long (seconds).
    public var connectTimeout: Double = 5
    /// Disconnect when nothing arrived from the server for this long.
    public var timeout: Double = 5
    /// Longest silence towards the server before a keep-alive goes out.
    public var keepAliveInterval: Double = 0.1
    /// Unacknowledged input commands resent in every packet (newest first): covers this many
    /// fixed steps of consecutive loss.
    public var inputsPerPacket = 16
    /// Entities the game predicts itself: spawned with the server's components, then their
    /// `predictedComponents` are left alone (see `NetCharacterPrediction`).
    public var predictedEntities: Set<EntityID> = []
    public var predictedComponents: Set<String> = [Transform.componentName, CharacterController.componentName]
    /// Despawn the entities with a `Replicated` the client had when the first snapshot arrived
    /// that the server doesn't replicate: the client loaded the same scene, and the server removed
    /// them before this client connected. Each goes once a snapshot shows the server lacks it (a
    /// complete one, or one listing where the entities still on their way sort: works under a
    /// budget that always defers something). Entities the server does have are matched by id.
    public var despawnsUnmatchedEntities = true
    /// Apply snapshots to `world` (false: receive, acknowledge and buffer them only). A zone
    /// client's standby connection to the next zone server runs with false until the handoff
    /// switches to it (`takeOver(from:)`, ACRO_NEEDS 16).
    public var appliesToWorld = true
    /// Which entities replication may create, change or despawn in `world` (nil: all). A zone
    /// server's link to its neighbor (mirroring the neighbor's entities into its own world)
    /// refuses the ones it owns itself. Refused entities are left as they are.
    public var acceptsEntity: ((EntityID) -> Bool)?
    /// Components never applied (a mirror doesn't simulate the neighbor's character controller).
    public var ignoredComponents: Set<String> = []
    /// Called after an entity was applied: the entity, its id, whether it was just created or
    /// matched, and the components the snapshot gave it.
    public var didApply: ((Entity, EntityID, _ fresh: Bool, _ components: [String: [UInt8]]) -> Void)?
    /// Desync replay (the network debugger, NetDesync.swift): each time the world shows a new
    /// tick, records every replicated component it was sent as its world holds it, to compare
    /// with the server's `NetServer.desyncRecorder`.
    public var desyncRecorder: NetDesyncRecorder?
    private var desyncTick: UInt32?

    public struct Stats: Equatable, Sendable {
        /// Snapshots decoded and stored.
        public var snapshots = 0
        /// Snapshots that arrived complete but whose baseline the client no longer had.
        public var missingBaseline = 0
        /// Packets that didn't parse.
        public var malformed = 0
        /// Frames where the render time had caught up with the newest snapshot (nothing to
        /// interpolate towards: the world holds still).
        public var starvedFrames = 0
        /// Snapshot payload bytes received (after compression).
        public var snapshotBytes = 0
    }
    public private(set) var stats = Stats()
    public private(set) var state: NetClientState = .connecting
    public var clientID: NetClientID? {
        if case .connected(let id) = state { return id }
        return nil
    }
    /// The client's own clock: the sum of `update` dts.
    public private(set) var time: Double = 0
    /// The server time the world currently shows; nil until the first snapshot.
    public private(set) var renderTime: Double?
    /// The newest snapshot's tick and server time.
    public private(set) var latestTick: UInt32?
    public var latestServerTime: Double? { states.last?.time }
    public var connectionStats: NetConnectionStats? { connection?.stats }
    /// The newest input command the server had applied, as of the newest snapshot.
    public var latestInputAck: UInt32? { states.last?.inputAck }

    private struct ReceivedState {
        var tick: UInt32
        var time: Double
        var inputAck: UInt32
        /// The state after the snapshot, as the server tracks it (what later deltas build on).
        var state: NetVersionedState
        var baselineTick: UInt32?
        /// What the world shows: each entity's newest value among the snapshots received up to
        /// this one (one not acknowledged yet carries entities `state` lacks), and its tick.
        var display: NetWorldState = [:]
        var displayVersions: [EntityID: UInt32] = [:]
        /// The snapshot said the state has every entity the server replicates, or where the
        /// ones it lacks sort (nil: unknown); see `NetSnapshot.pendingGaps`.
        var complete: Bool
        var pendingGaps: [Int]?
    }
    /// Sorted by tick.
    private var states: [ReceivedState] = []
    private var fragments: [UInt32: [Int: [UInt8]]] = [:]
    private var applied: [EntityID: [String: [UInt8]]] = [:]
    /// Components holding `Entity` handles: the ids they refer to and what each resolved to.
    private var entityReferences: [EntityID: [String: [EntityID: Entity?]]] = [:]
    /// Entities whose parent hasn't arrived (they are roots meanwhile).
    public private(set) var unresolvedParents: Set<EntityID> = []
    private var hierarchyTick: UInt32?
    /// Replicated entities the client had when the first snapshot was applied that replication
    /// hasn't matched (nil: not looked yet); despawned once a snapshot shows the server lacks them.
    private var unmatched: Set<EntityID>?
    var rates = NetRateMeter()
    private let salt: UInt64
    private var token: UInt64?
    /// Connect token, or `.insecureDevelopment`.
    public let security: NetClientSecurity
    /// What the security layer dropped (forged, replayed, stale packets; see `NetSecurityStats`).
    public private(set) var securityStats = NetSecurityStats()
    /// The secure handshake's challenge (server nonce, mac) once it arrived.
    private var challenge: (nonce: [UInt8], mac: [UInt8])?
    private var session: NetSession?
    /// The transport's channel to the server is TLS (wss://): no challenge, no second encryption.
    private let tlsChannel: Bool
    private var lastHandshake: Double = 0
    private var connection: NetConnection?
    private var events: [NetClientEvent] = []
    private var ackDue = false
    private var inputs: [(sequence: UInt32, bytes: [UInt8])] = []
    private var nextInput: UInt32 = 1
    private var inputsDue = false

    /// Starts connecting to `server` (the handshake runs in `update`). `security`: the connect
    /// token from the game's login (`.connectToken`), or `.insecureDevelopment` for a server in
    /// that mode.
    public init(world: World, transport: any NetTransport, server: PeerID, security: NetClientSecurity, salt: UInt64? = nil) {
        self.world = world
        self.transport = transport
        self.server = server
        self.security = security
        var generator = SystemRandomNumberGenerator()
        self.salt = salt ?? generator.next()
        tlsChannel = transport.isChannelSecure(server)
        if !security.isSecure { NetInsecureWarning.client() }
        if security.isSecure, !tlsChannel, !NetCrypto.isAvailable {
            EngineLog.error("NetClient: this build has no packet encryption (WebAssembly); connect to a secure server over wss://",
                            category: "net")
        }
        sendHandshake()
    }

    /// Events waiting for `pollEvents` (without taking them).
    public var pendingEvents: [NetClientEvent] { events }

    /// Takes over the replicated entities `previous` (a connection to another server of the same
    /// world, ACRO_NEEDS 16) applied to the shared `world`: from the next update this client
    /// changes and despawns them as its server says, so entities both servers have (the same
    /// `EntityID`) stay as they are, without a despawn and spawn. `previous` stops applying.
    public func takeOver(from previous: NetClient) {
        precondition(previous.world === world, "takeOver needs a client of the same world")
        for (id, components) in previous.applied where applied[id] == nil { applied[id] = components }
        for (id, references) in previous.entityReferences where entityReferences[id] == nil { entityReferences[id] = references }
        unresolvedParents.formUnion(previous.unresolvedParents)
        predictedEntities.formUnion(previous.predictedEntities)
        unmatched = []
        hierarchyTick = nil
        appliesToWorld = true
        previous.appliesToWorld = false
        previous.applied = [:]
        previous.entityReferences = [:]
    }

    /// Despawns every entity this connection applied to the world and stops applying (a move
    /// into another scene: an instance, ACRO_NEEDS 17).
    public func forgetAppliedEntities() {
        for id in applied.keys.sorted() {
            if let entity = world.entity(for: id), world.isAlive(entity) { world.despawn(entity) }
        }
        applied = [:]
        entityReferences = [:]
        appliesToWorld = false
    }

    /// Events since the last call: connected, disconnected, messages.
    public func pollEvents() -> [NetClientEvent] {
        defer { events = [] }
        return events
    }

    /// Queues a reliable, ordered message to the server (at most 1000 bytes); false if it can't
    /// (not connected, too big).
    @discardableResult
    public func send(message: [UInt8]) -> Bool { connection?.send(message: message) ?? false }

    /// Says goodbye to the server and stops. `close` is what a connection-based transport
    /// (WebSocket) closes the connection with.
    public func disconnect(close reason: NetCloseReason = .normal) {
        if let connection {
            for _ in 0..<3 { sendConnected(.disconnect, connection) { $0.u8(NetDisconnectReason.requested.rawValue) } }
        }
        close(.requested, transportReason: reason)
    }

    /// Queues an input command (sent with the next packets until the server acknowledges it)
    /// and returns its sequence number.
    @discardableResult
    public func sendInput(_ bytes: [UInt8]) -> UInt32 {
        precondition(bytes.count <= NetLimitsInternal.maxInputSize, "input command of \(bytes.count) bytes")
        let sequence = nextInput
        nextInput += 1
        inputs.append((sequence, bytes))
        if inputs.count > NetLimitsInternal.maxQueuedInputs { inputs.removeFirst(inputs.count - NetLimitsInternal.maxQueuedInputs) }
        inputsDue = true
        return sequence
    }

    /// The newest snapshot's state of entity `id`.
    public func newestState(of id: EntityID) -> NetReceivedEntity? {
        guard let last = states.last, let components = last.display[id] else { return nil }
        return NetReceivedEntity(tick: last.tick, serverTime: last.time, inputAck: last.inputAck, components: components)
    }

    /// Advances the clock, runs the handshake, receives snapshots, applies the interpolated
    /// state to `world` and sends acks, inputs and messages. Call once per frame.
    public func update(dt: Double) {
        time += dt
        if case .disconnected = state { return }
        if connection == nil {
            if time >= connectTimeout {
                close(.connectTimedOut)
                return
            }
            if time - lastHandshake >= 0.1 { sendHandshake() }
        }
        receive()
        if let connection, time - connection.lastReceiveTime > timeout {
            close(.timedOut)
            return
        }
        advanceClock(dt: dt)
        if appliesToWorld { apply() }
        flush()
        if let stats = connection?.stats { rates.record(time: time, bytesIn: stats.bytesReceived, bytesOut: stats.bytesSent) }
    }

    /// Received snapshots newer than the render time (what interpolation can still use).
    public var bufferedSnapshotCount: Int {
        guard let renderTime else { return 0 }
        return states.reduce(0) { $0 + ($1.time > renderTime ? 1 : 0) }
    }

    /// Entities replication created or matched in `world`.
    public var replicatedEntityCount: Int { applied.count }

    /// Sends what is due now: a client update when there are inputs, a snapshot ack or
    /// messages, a keep-alive after `keepAliveInterval` of silence.
    public func flush() {
        guard let connection, clientID != nil else { return }
        if inputsDue || ackDue || connection.hasMessagesDue(now: time) {
            let pending = inputs.suffix(min(inputsPerPacket, NetLimitsInternal.maxInputsPerPacket))
            let inputBytes = pending.reduce(0) { $0 + $1.bytes.count + 2 }
            // The newest snapshot, and which of the 32 before it are missing (bits set): the
            // server merges the others into its baselines.
            let newest = latestTick ?? 0
            let have = Set(states.map(\.tick))
            var missing: UInt64 = 0
            for i in 0..<32 where newest > UInt32(i + 1) && !have.contains(newest - UInt32(i + 1)) { missing |= 1 << UInt64(i) }
            sendConnected(.clientUpdate, connection, budget: NetLimits.maxDatagramSize - NetPacket.maxOverhead - 21 - inputBytes) { w in
                w.u32(newest)
                w.varint64(missing)
                w.u32(pending.last?.sequence ?? 0)
                w.varint(pending.count)
                for input in pending {
                    w.varint(input.bytes.count)
                    w.bytes(input.bytes)
                }
            }
            inputsDue = false
            ackDue = false
        } else if time - connection.lastSendTime >= keepAliveInterval {
            sendConnected(.keepAlive, connection)
        }
    }

    private func sendHandshake() {
        lastHandshake = time
        if case .connectToken(let connectToken) = security {
            var packet = NetPacket.make(challenge == nil ? .tokenRequest : .tokenResponse) { w in
                w.u64(connectToken.protocolID)
                w.u64(connectToken.expireTime)
                w.u64(self.salt)
                w.bytes(connectToken.sealedPrivateData)
            }
            if let challenge {
                let inner = NetPacket.make(.tokenResponse) { $0.bytes(challenge.nonce); $0.bytes(challenge.mac) }
                var generator = SystemRandomNumberGenerator()
                let sealed = NetPacketCrypto.seal(inner, key: connectToken.clientToServerKey.bytes, sequence: generator.next(),
                                                  protocolID: connectToken.protocolID)
                packet += sealed.dropFirst(NetPacket.headerSize)
            }
            transport.send(packet, to: server)
            return
        }
        if let token {
            transport.send(NetPacket.padded(NetPacket.make(.challengeResponse) { $0.u64(self.salt); $0.u64(token) }), to: server)
        } else {
            transport.send(NetPacket.padded(NetPacket.make(.connectRequest) { $0.u64(self.salt) }), to: server)
        }
    }

    private func sendConnected(_ kind: NetPacket.Kind, _ connection: NetConnection, budget: Int = NetPacket.connectionHeaderReserve,
                               _ body: (inout ByteWriter) -> Void = { _ in }) {
        var packet = NetPacket.make(kind) { w in
            connection.writeHeader(&w, now: time, budget: budget)
            body(&w)
        }
        if let session { packet = session.seal(packet) }
        connection.didSend(bytes: packet.count, now: time)
        transport.send(packet, to: server)
    }

    private func close(_ reason: NetDisconnectReason, transportReason: NetCloseReason? = nil) {
        if case .disconnected = state { return }
        state = .disconnected(reason)
        // A kick comes with the server closing the connection itself (its close frame says why:
        // kicked, shutting down, update required), so leave that to the server.
        if transportReason != nil || reason != .kicked { transport.closePeer(server, reason: transportReason ?? NetCloseReason(reason)) }
        events.append(.disconnected(reason))
    }

    public func receive() {
        var newest: UInt32?
        for datagram in transport.receive() where datagram.from == server {
            guard var (kind, parsed) = NetPacket.parse(datagram.bytes) else {
                stats.malformed += 1
                continue
            }
            if security.isSecure, kind.isConnected, !tlsChannel {
                guard let session else {
                    securityStats.unexpectedPackets += 1
                    continue
                }
                guard let plain = session.open(datagram.bytes, stats: &securityStats), let (k, r) = NetPacket.parse(plain) else { continue }
                (kind, parsed) = (k, r)
            }
            var reader = parsed
            do {
                if let tick = try handle(kind, &reader, size: datagram.bytes.count) { newest = max(newest ?? 0, tick) }
            } catch {
                stats.malformed += 1
            }
            if case .disconnected = state { return }
        }
        if let newest {
            latestTick = max(latestTick ?? 0, newest)
            ackDue = true
        }
        // Forget incomplete snapshots too old to matter.
        if let latestTick, latestTick > UInt32(historyLength) {
            let cutoff = latestTick - UInt32(historyLength)
            fragments = fragments.filter { $0.key > cutoff }
        }
    }

    /// Handles one packet; returns the tick of a snapshot it completed.
    private func handle(_ kind: NetPacket.Kind, _ r: inout ByteReader, size: Int) throws -> UInt32? {
        switch kind {
        case .tokenChallenge, .tokenDenied:
            guard case .connectToken(let connectToken) = security else {
                securityStats.unexpectedPackets += 1
                return nil
            }
            guard connection == nil else { return nil }
            if tlsChannel {
                // Over TLS only a denial comes, in plaintext.
                guard kind == .tokenDenied, try r.u64() == salt else { return nil }
                close(NetDisconnectReason(rawValue: try r.u8()) ?? .serverFull)
                return nil
            }
            guard let plain = NetPacketCrypto.open(r.data, key: connectToken.serverToClientKey.bytes, protocolID: connectToken.protocolID) else {
                securityStats.forgedPackets += 1
                return nil
            }
            var p = ByteReader(plain)
            p.offset = NetPacket.headerSize
            guard try p.u64() == salt else { return nil }
            if kind == .tokenDenied {
                close(NetDisconnectReason(rawValue: try p.u8()) ?? .serverFull)
                return nil
            }
            let nonce = try p.bytes(NetChallenge.nonceSize)
            let mac = try p.bytes(NetChallenge.macSize)
            guard p.isAtEnd else { throw NetError.malformed("challenge") }
            if challenge == nil {
                challenge = (nonce, mac)
                session = NetSession(c2s: connectToken.clientToServerKey, s2c: connectToken.serverToClientKey, salt: salt, serverNonce: nonce,
                                     protocolID: connectToken.protocolID, isServer: false)
                sendHandshake()
            }
            return nil
        case .challenge, .denied:
            guard !security.isSecure else {
                securityStats.unexpectedPackets += 1
                return nil
            }
            if kind == .denied {
                guard connection == nil, try r.u64() == salt, let reason = NetDisconnectReason(rawValue: try r.u8()) else { return nil }
                close(reason)
                return nil
            }
            guard connection == nil, try r.u64() == salt else { return nil }
            if token == nil {
                token = try r.u64()
                sendHandshake()
            }
            return nil
        case .accepted, .keepAlive, .disconnect, .snapshotFragment:
            if connection == nil {
                guard kind == .accepted, token != nil || session != nil || (tlsChannel && security.isSecure) else { return nil }
                connection = NetConnection(now: time)
            }
            let connection = connection!
            try connection.readHeader(&r, now: time, packetSize: size)
            for message in connection.delivered { events.append(.message(message)) }
            connection.delivered = []
            switch kind {
            case .accepted:
                let id = NetClientID(try r.u32())
                if clientID == nil {
                    state = .connected(id)
                    events.append(.connected(id))
                    ackDue = true // confirms the connection
                }
            case .disconnect:
                close(NetDisconnectReason(rawValue: try r.u8()) ?? .kicked)
            case .snapshotFragment:
                guard clientID != nil else { return nil }
                return try receiveFragment(&r)
            default:
                break
            }
            return nil
        case .connectRequest, .challengeResponse, .clientUpdate, .tokenRequest, .tokenResponse:
            securityStats.unexpectedPackets += 1
            throw NetError.malformed("client-bound kind")
        }
    }

    private func receiveFragment(_ r: inout ByteReader) throws -> UInt32? {
        let tick = try r.u32()
        let index = try r.u8()
        let count = try r.u8()
        guard index < count else { throw NetError.malformed("fragment index") }
        let chunk = r.rest()
        if let latestTick, tick <= latestTick, states.contains(where: { $0.tick == tick }) { return nil } // duplicate
        fragments[tick, default: [:]][Int(index)] = chunk
        guard let parts = fragments[tick], parts.count == Int(count) else { return nil }
        fragments[tick] = nil
        var payload = ByteReader((0..<Int(count)).flatMap { parts[$0] ?? [] })
        let flags = try payload.u8()
        let inputAck = try payload.u32()
        var body = payload.rest()
        if flags & 1 != 0 { body = try NetCompression.inflate(body) }
        stats.snapshotBytes += payload.data.count
        let references = try NetSnapshot.references(of: body)
        // The baseline: the state at the baseline tick, with the merged snapshots' entities.
        var base = NetVersionedState()
        if let baseTick = references.baselineTick {
            guard let state = states.first(where: { $0.tick == baseTick })?.state else {
                stats.missingBaseline += 1
                return nil
            }
            base = state
            for t in references.mergedTicks {
                guard let other = states.first(where: { $0.tick == t })?.state else {
                    stats.missingBaseline += 1
                    return nil
                }
                base.merge(carriedBy: other, tick: t)
            }
        }
        let snapshot = try NetSnapshot(decoding: body, baseline: references.baselineTick == nil ? nil : base.state)
        insert(ReceivedState(tick: snapshot.tick, time: snapshot.serverTime, inputAck: inputAck, state: base.advanced(by: snapshot),
                             baselineTick: snapshot.baselineTick, complete: snapshot.complete, pendingGaps: snapshot.pendingGaps))
        stats.snapshots += 1
        if let newest = states.last?.inputAck { inputs.removeAll { $0.sequence <= newest } }
        return snapshot.tick
    }

    private func insert(_ received: ReceivedState) {
        let index = states.firstIndex { $0.tick > received.tick } ?? states.count
        states.insert(received, at: index)
        // Display states from here on (more than one when a snapshot arrived out of order).
        for i in index..<states.count { updateDisplay(i) }
        if states.count > historyLength { states.removeFirst(states.count - historyLength) }
    }

    /// The display state of `states[i]`: the one before it, with each entity of its state that
    /// is newer (or removed later) than what that showed.
    private func updateDisplay(_ i: Int) {
        let source = states[i].state
        guard i > 0 else {
            states[i].display = source.state
            states[i].displayVersions = source.versions
            return
        }
        var display = states[i - 1].display
        var versions = states[i - 1].displayVersions
        for (id, version) in source.versions where version > versions[id] ?? 0 {
            display[id] = source.state[id]
            versions[id] = version
        }
        // Removals shown long enough ago can go (snapshots that old aren't merged any more).
        if let base = states[i].baselineTick, base > 64, versions.count > display.count {
            versions = versions.filter { $0.value + 64 >= base || display[$0.key] != nil }
        }
        states[i].display = display
        states[i].displayVersions = versions
    }

    private func advanceClock(dt: Double) {
        guard let latest = states.last?.time else { return }
        let target = latest - interpolationDelay
        guard let current = renderTime, abs(target - current) < 0.25 else {
            renderTime = target
            return
        }
        // Run at real speed, steering gently towards the target so the delay holds without
        // visible speed changes (the target jumps by a snapshot interval at a time).
        var next = current + dt
        next += (target - next) * min(1, dt * 2)
        if next >= latest {
            next = latest
            stats.starvedFrames += 1
        }
        renderTime = max(current, next)
    }

    /// What the world holds of each entity's replicated components (see `desyncRecorder`):
    /// encoded as the server encodes them (the same fields of a partial component), the parent
    /// link as its id, a component the world lacks as an empty value. Transforms are taken as
    /// replicated at the tick (the world's is interpolated); predicted and ignored components
    /// are left out.
    private func desyncState(_ display: NetWorldState, ids: [EntityID]) -> NetWorldState {
        let mapping = NetEntityMapping(world: world)
        var state: NetWorldState = [:]
        for id in ids {
            guard let sent = display[id], let entity = world.entity(for: id) else { continue }
            let predicted = predictedEntities.contains(id)
            var values: [String: [UInt8]] = [:]
            for (name, bytes) in sent where !ignoredComponents.contains(name) && !(predicted && predictedComponents.contains(name)) {
                switch name {
                case Transform.componentName:
                    values[name] = bytes
                case NetHierarchy.parentKey:
                    values[name] = world.parent(of: entity).flatMap { world.id(of: $0) }.map(NetHierarchy.encode) ?? []
                default:
                    guard let component = world.component(named: name, of: entity) else {
                        values[name] = []
                        continue
                    }
                    let whole = try? NetComponentCoder.encode(component, transform: .quantized, entities: mapping)
                    if let whole, let fields = NetComponentCoder.partialFields(bytes) {
                        values[name] = (try? NetComponentCoder.partial(whole, keeping: fields)) ?? []
                    } else {
                        values[name] = whole ?? []
                    }
                }
            }
            state[id] = values
        }
        return state
    }

    private func apply() {
        guard let time = renderTime, let firstState = states.first else { return }
        // a: the newest state at or before the render time; b: the next one.
        let bIndex = states.firstIndex { $0.time > time }
        let a = bIndex.map { $0 > 0 ? states[$0 - 1] : firstState } ?? states.last!
        let b = bIndex.map { states[$0] }
        let t: Float = b.map { b in b.time > a.time ? Float((time - a.time) / (b.time - a.time)) : 0 } ?? 0

        // Sorted: spawn order (and so storage and draw order) the same in every run. Everything
        // is spawned first, so components and parents can refer to entities listed after them.
        // An entity the client already has with the id (the same scene loaded) is used as is.
        var ids = a.display.keys.sorted()
        if let acceptsEntity { ids = ids.filter(acceptsEntity) }
        var fresh: Set<EntityID> = []
        for id in ids where world.entity(for: id) == nil || applied[id] == nil {
            if world.entity(for: id) == nil {
                let entity = world.spawn()
                world.setEntityID(id, for: entity)
                // (Despawned behind replication's back: everything is applied again.)
                entityReferences[id] = nil
            }
            applied[id] = [:]
            fresh.insert(id)
        }
        for id in ids {
            let components = a.display[id]!
            guard let entity = world.entity(for: id) else { continue }
            let first = fresh.contains(id)
            let predicted = predictedEntities.contains(id)
            var previous = applied[id] ?? [:]
            for (name, bytes) in components where name != Transform.componentName && name != NetHierarchy.parentKey {
                if predicted && !first && predictedComponents.contains(name) { continue }
                if ignoredComponents.contains(name) { continue }
                // Again when an entity it refers to arrived or was replaced since.
                let references = entityReferences[id]?[name]
                let stale = references?.contains { world.entity(for: $0.key) != $0.value } ?? false
                guard previous[name] != bytes || stale else { continue }
                let mapping = NetEntityMapping(world: world)
                do {
                    let existing = NetComponentCoder.isPartial(bytes) ? world.component(named: name, of: entity) : nil
                    let component = try NetComponentCoder.decode(bytes, as: name, entities: mapping, merging: existing)
                    world.add(component, to: entity)
                    previous[name] = bytes
                    entityReferences[id, default: [:]][name] = mapping.referenced.isEmpty ? nil : mapping.referenced
                } catch {
                    EngineLog.warning("can't decode \(name): \(error)", category: "net")
                }
            }
            for name in previous.keys where components[name] == nil {
                if let type = ComponentRegistry.type(named: name) { world.remove(type, from: entity) }
                previous[name] = nil
                entityReferences[id]?[name] = nil
            }
            applied[id] = previous
            didApply?(entity, id, first, components)
            if predicted && !first && predictedComponents.contains(Transform.componentName) { continue }
            if let bytes = components[Transform.componentName], let from = try? NetComponentCoder.decodeTransform(bytes) {
                var transform = from
                // (Unchanged: exactly the snapshot's value; slerp would renormalize it.)
                if let next = b?.display[id]?[Transform.componentName], next != bytes, let to = try? NetComponentCoder.decodeTransform(next) {
                    transform = Transform.interpolated(from, to, t)
                }
                world.add(transform, to: entity)
            }
        }
        if hierarchyTick != a.tick || !fresh.isEmpty || !unresolvedParents.isEmpty {
            hierarchyTick = a.tick
            applyHierarchy(a.display, ids: ids)
        }
        if let recorder = desyncRecorder, recorder.isRecording, desyncTick != a.tick {
            desyncTick = a.tick
            recorder.record(tick: a.tick, time: a.time, state: desyncState(a.display, ids: ids))
        }
        for id in applied.keys.sorted() where a.display[id] == nil {
            if let acceptsEntity, !acceptsEntity(id) {
                // Not this client's to change any more (a mirror that became the server's own).
                applied[id] = nil
                entityReferences[id] = nil
                unresolvedParents.remove(id)
                continue
            }
            if let entity = world.entity(for: id) {
                // Replicated children still in the state stay (they were moved, or will be).
                for child in world.children(of: entity) where world.id(of: child).map({ a.display[$0] != nil }) == true {
                    world.setParent(child, to: nil)
                }
                world.despawn(entity)
            }
            applied[id] = nil
            entityReferences[id] = nil
            unresolvedParents.remove(id)
        }
        removeUnmatched(a)
    }

    /// Gives every entity in `state` the parent the server gave it: after every entity of the
    /// state exists, so the order entities are listed in doesn't matter. A parent the client
    /// doesn't have (yet) leaves the entity a root until it arrives.
    private func applyHierarchy(_ state: NetWorldState, ids: [EntityID]) {
        var moves: [(child: Entity, parent: Entity?)] = []
        for id in ids {
            guard let entity = world.entity(for: id) else { continue }
            let wanted = state[id]?[NetHierarchy.parentKey].flatMap(NetHierarchy.decode)
            let parent = wanted.flatMap { world.entity(for: $0) }
            if wanted != nil && parent == nil { unresolvedParents.insert(id) } else { unresolvedParents.remove(id) }
            if world.parent(of: entity) != parent { moves.append((entity, parent)) }
        }
        // A move refused because it would make a cycle (two entities swapped places) succeeds
        // once the other one moved; the final arrangement is the server's, so it has none.
        while !moves.isEmpty {
            let before = moves.count
            moves.removeAll { world.setParent($0.child, to: $0.parent) }
            if moves.count == before { break }
        }
    }

    /// Replicated entities the client had (its copy of the scene) that the server doesn't: the
    /// server removed them before this client joined. Each goes once `received` shows the server
    /// lacks it: the state is complete, or the entity sorts where the state misses nothing.
    private func removeUnmatched(_ received: ReceivedState) {
        if unmatched == nil {
            var ids: Set<EntityID> = []
            world.query(Replicated.self) { entity, _ in
                if let id = world.id(of: entity), applied[id] == nil { ids.insert(id) }
            }
            unmatched = ids
        }
        guard var remaining = unmatched, !remaining.isEmpty else { return }
        remaining = remaining.filter { applied[$0] == nil && world.entity(for: $0) != nil }
        defer { unmatched = remaining }
        guard despawnsUnmatchedEntities, received.complete || received.pendingGaps != nil else { return }
        let state = received.state.state
        let gaps = Set(received.pendingGaps ?? [])
        let ids = gaps.isEmpty ? [] : state.keys.sorted()
        for id in remaining.sorted() where state[id] == nil && !predictedEntities.contains(id) {
            if !gaps.isEmpty {
                var low = 0, high = ids.count
                while low < high {
                    let mid = (low + high) / 2
                    if ids[mid] < id { low = mid + 1 } else { high = mid }
                }
                if gaps.contains(low) { continue } // the server may have it, still on its way
            }
            if let entity = world.entity(for: id) { world.despawn(entity) }
            remaining.remove(id)
        }
    }
}

extension Transform {
    /// Position and scale lerped, rotation slerped.
    public static func interpolated(_ a: Transform, _ b: Transform, _ t: Float) -> Transform {
        Transform(position: a.position + (b.position - a.position) * t,
                  rotation: Quat.slerp(a.rotation, b.rotation, t),
                  scale: a.scale + (b.scale - a.scale) * t)
    }
}

/// Whether two component values are equal (both the same Equatable type); false when unknown.
func netSameValue(_ a: any Component, _ b: any Component) -> Bool {
    guard let a = a as? any Equatable else { return false }
    return a.netIsEqual(to: b)
}

extension Equatable {
    fileprivate func netIsEqual(to other: Any) -> Bool { (other as? Self) == self }
}
