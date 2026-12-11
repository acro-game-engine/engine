#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene
import EngineGameplay

// Networked targeting, threat and combat state (ACRO_NEEDS 9). The server decides; clients ask
// and show.
//
// - A player selects a unit (click, tab): `NetTargetClient.setTarget` / `tab` select it in the
//   client world at once (the target frame doesn't wait for a round trip) and send a
//   `TargetRequest`. The server validates it (`World.setTarget`: a unit within
//   `targeting.maxTargetDistance`) and sets the player's `Target`, replying `TargetReply`; a
//   refusal puts the client back on the server's target.
// - `Target` is a replicated component: list it in `Replicated.components` and every client sees
//   each player's and each NPC's target (an NPC's follows its threat victim on the server).
// - `NetTargetServer.update()` sends each NPC's threat table when it changes (`ThreatListEvent`,
//   at most every `threatInterval` seconds per NPC; an empty one when the table goes) and units
//   entering and leaving combat (`CombatStateEvent`), so clients can draw threat meters and
//   combat indicators. `Attributes.inCombat` replicates with `Attributes` to the owner as well.

// MARK: Messages

/// Client → server: select `target` (nil clears) as the player's target, or focus target.
public struct TargetRequest: NetMessage, Equatable {
    public var request: UInt32
    public var target: EntityID?
    public var focus: Bool

    public init(request: UInt32, target: EntityID?, focus: Bool = false) {
        self.request = request
        self.target = target
        self.focus = focus
    }
}

/// Server → the requesting client: whether the target was set, and the player's target now.
public struct TargetReply: NetMessage, Equatable {
    public var request: UInt32
    public var accepted: Bool
    /// A `TargetFailure` raw value ("" when accepted).
    public var failure: String
    public var focus: Bool
    /// The player's target (or focus) on the server now.
    public var target: EntityID?
}

/// Server → the clients the NPC is relevant to: its threat table (no units: it has none any more).
public struct ThreatListEvent: NetMessage, Equatable {
    public var npc: EntityID
    public var victim: EntityID?
    public var fixate: EntityID?
    public var fixateRemaining: Float
    /// Highest threat first.
    public var units: [EntityID]
    public var threat: [Float]
}

/// Server → the clients each unit is relevant to: units that entered (`inCombat` true) or left combat.
public struct CombatStateEvent: NetMessage, Equatable {
    public var units: [EntityID]
    public var inCombat: [Bool]
}

// MARK: Server

/// Handles target requests and sends threat tables and combat state. Call `update()` after each
/// `world.update` (and after `messages.update`).
@MainActor
public final class NetTargetServer {
    public let messages: NetServerMessages
    public let world: World
    /// Seconds between threat table updates of one NPC (changes in between wait).
    public var threatInterval: Double = 0.25
    public private(set) var accepted = 0
    public private(set) var refused = 0
    private var sentTables: [EntityID: ThreatListEvent] = [:]
    private var sentAt: [EntityID: Double] = [:]
    private var sentCombat: Set<EntityID> = []
    private var lastRevision = -1
    private var deferred = false

    public init(messages: NetServerMessages, world: World, rateLimit: NetRateLimit = NetRateLimit(perSecond: 10, burst: 20)) {
        self.messages = messages
        self.world = world
        messages.server.addRelevanceObserver { [weak self] change in self?.catchUp(change) }
        messages.on(TargetRequest.self, rateLimit: rateLimit) { [unowned self] request, context in
            try handle(request, context)
        }
    }

    /// A client that just got units (they came into its relevance) learns their threat tables
    /// and combat state, sent before it had them.
    private func catchUp(_ change: NetRelevanceChange) {
        guard messages.isVerified(change.client) else { return }
        var fighting: [EntityID] = []
        for id in change.entered {
            if let table = sentTables[id] { messages.send(table, to: change.client) }
            if sentCombat.contains(id) { fighting.append(id) }
        }
        if !fighting.isEmpty { messages.send(CombatStateEvent(units: fighting, inCombat: fighting.map { _ in true }), to: change.client) }
    }

    private func handle(_ request: TargetRequest, _ context: NetMessageContext) throws {
        guard let player = context.player, world.isAlive(player) else { throw NetMessageRejected("no player entity") }
        var failure: TargetFailure?
        if let id = request.target {
            if let unit = world.entity(for: id) {
                failure = world.setTarget(unit, for: player, focus: request.focus)
            } else {
                failure = .gone
            }
        } else {
            failure = world.setTarget(nil, for: player, focus: request.focus)
        }
        if failure == nil { accepted += 1 } else { refused += 1 }
        let now = request.focus ? world.focusTarget(of: player) : world.target(of: player)
        context.reply(TargetReply(request: request.request, accepted: failure == nil, failure: failure?.rawValue ?? "", focus: request.focus,
                                  target: now.flatMap { world.id(of: $0) }))
    }

    private func id(_ entity: Entity?) -> EntityID? {
        guard let entity, world.isAlive(entity) else { return nil }
        return world.ensureID(of: entity)
    }

    /// Sends threat tables that changed and units that entered or left combat.
    public func update() {
        let state = world.targeting
        let now = state.time
        if state.revision != lastRevision || deferred {
            lastRevision = state.revision
            deferred = false
            var current: [EntityID: ThreatListEvent] = [:]
            for (npc, table) in state.tables {
                guard let npcID = id(npc) else { continue }
                let sorted = table.sorted.compactMap { entry in id(entry.unit).map { ($0, entry.threat) } }
                current[npcID] = ThreatListEvent(npc: npcID, victim: id(table.victim), fixate: id(table.fixate?.unit),
                                                 fixateRemaining: table.fixate?.remaining ?? 0, units: sorted.map(\.0), threat: sorted.map(\.1))
            }
            for (npcID, event) in current.sorted(by: { $0.key < $1.key }) {
                var a = event, b = sentTables[npcID]
                a.fixateRemaining = 0
                b?.fixateRemaining = 0
                guard a != b else { continue }
                if let at = sentAt[npcID], now - at < threatInterval {
                    deferred = true   // sent a moment ago: again on a later update
                    continue
                }
                messages.send(event, toClientsRelevantTo: npcID)
                sentTables[npcID] = event
                sentAt[npcID] = now
            }
            for npcID in sentTables.keys.sorted() where current[npcID] == nil {
                messages.send(ThreatListEvent(npc: npcID, victim: nil, fixate: nil, fixateRemaining: 0, units: [], threat: []),
                              toClientsRelevantTo: npcID)
                sentTables[npcID] = nil
                sentAt[npcID] = nil
            }
        }
        let combat = Set(state.inCombat.compactMap { id($0) })
        if combat != sentCombat {
            let entered = combat.subtracting(sentCombat).sorted(), left = sentCombat.subtracting(combat).sorted()
            let changes = entered.map { ($0, true) } + left.map { ($0, false) }
            let server = messages.server
            messages.send(changes, relevant: { server.isRelevant($0.0, to: $1) }) { picked in
                CombatStateEvent(units: picked.map(\.0), inCombat: picked.map(\.1))
            }
            sentCombat = combat
        }
    }
}

// MARK: Client

/// The client side: selects targets at once and asks the server, keeping the selection over
/// replicated snapshots until the server agrees (or refuses), and mirrors threat tables and
/// combat state into the client world (`world.targeting`, `isAuthority = false`).
@MainActor
public final class NetTargetClient {
    public let messages: NetClientMessages
    public let world: World
    /// The local player's entity in the client world.
    public var player: Entity?
    /// Called with each reply.
    public var onReply: ((TargetReply) -> Void)?
    /// Seconds a selection is kept over snapshots that don't show it yet.
    public var predictionTimeout: Double = 2

    struct Pending {
        var focus: Bool
        var target: EntityRef
        var sentAt: Double
        var answered: Bool
    }
    private var pending: [UInt32: Pending] = [:]
    private var nextRequest: UInt32 = 1

    public init(messages: NetClientMessages, world: World) {
        self.messages = messages
        self.world = world
        world.targeting.isAuthority = false
        messages.on(TargetReply.self) { [unowned self] reply in receive(reply) }
        messages.on(ThreatListEvent.self) { [unowned self] event in receive(event) }
        messages.on(CombatStateEvent.self) { [unowned self] event in receive(event) }
    }

    /// Selects `unit` (nil clears) as the player's target (or focus) now and asks the server.
    /// Returns why not when the mirror already knows it can't be targeted (nothing is sent).
    @discardableResult
    public func setTarget(_ unit: Entity?, focus: Bool = false) -> TargetFailure? {
        guard let player, world.isAlive(player) else { return .gone }
        if let failure = world.setTarget(unit, for: player, focus: focus) { return failure }
        let now = focus ? world.get(Target.self, for: player)?.focus : world.get(Target.self, for: player)?.current
        let request = nextRequest
        nextRequest &+= 1
        // Newer requests for the same slot replace older predictions.
        pending = pending.filter { $0.value.focus != focus }
        pending[request] = Pending(focus: focus, target: now ?? .none, sentAt: messages.client.time, answered: false)
        messages.send(TargetRequest(request: request, target: now?.id, focus: focus))
        return nil
    }

    /// Tab: picks the next unit in front of the camera in the client world (as the server
    /// would) and asks for it. Returns it (nil: nothing to pick).
    @discardableResult
    public func tab(eye: Vec3, forward: Vec3, range: Float? = nil, angle: Float? = nil) -> Entity? {
        guard let player else { return nil }
        let before = world.target(of: player)
        guard let next = world.tabTarget(for: player, eye: eye, forward: forward, range: range, angle: angle) else { return nil }
        if before != next || pending.isEmpty { setTarget(next) }
        return next
    }

    /// Requests not answered yet.
    public var pendingRequests: Int { pending.values.filter { !$0.answered }.count }

    /// Keeps predicted selections over snapshots that don't show them yet. Call after the
    /// client applies snapshots (after `client.update`) each frame.
    public func update() {
        guard let player, world.isAlive(player) else { return }
        let now = messages.client.time
        for (request, p) in pending {
            let shown = world.get(Target.self, for: player).map { p.focus ? $0.focus : $0.current } ?? .none
            if (shown == p.target && p.answered) || now - p.sentAt > predictionTimeout {
                pending[request] = nil
                continue
            }
            if shown != p.target {
                var target = world.get(Target.self, for: player) ?? Target()
                if p.focus { target.focus = p.target } else { target.current = p.target }
                world.add(target, to: player)
            }
        }
    }

    private func receive(_ reply: TargetReply) {
        if var p = pending[reply.request] {
            if reply.accepted {
                p.answered = true
                pending[reply.request] = p
            } else {
                pending[reply.request] = nil
                if let player, world.isAlive(player) {
                    var target = world.get(Target.self, for: player) ?? Target()
                    let ref = EntityRef(reply.target)
                    if reply.focus { target.focus = ref } else { target.current = ref }
                    world.add(target, to: player)
                }
            }
        }
        onReply?(reply)
    }

    private func receive(_ event: ThreatListEvent) {
        guard let npc = world.entity(for: event.npc) else { return }
        guard !event.units.isEmpty else { return world.targeting.mirrorTable(nil, for: npc) }
        var entries: [ThreatEntry] = []
        for (i, id) in event.units.enumerated() where i < event.threat.count {
            if let unit = world.entity(for: id) { entries.append(ThreatEntry(unit: unit, threat: event.threat[i])) }
        }
        let fixate = event.fixate.flatMap { world.entity(for: $0) }.map { ThreatFixate(unit: $0, remaining: event.fixateRemaining) }
        world.targeting.mirrorTable(ThreatTable(entries: entries, victim: event.victim.flatMap { world.entity(for: $0) }, fixate: fixate), for: npc)
    }

    private func receive(_ event: CombatStateEvent) {
        for (i, id) in event.units.enumerated() where i < event.inCombat.count {
            if let unit = world.entity(for: id) { world.targeting.mirrorCombat(unit, event.inCombat[i]) }
        }
    }
}
