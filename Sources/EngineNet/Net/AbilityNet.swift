#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene
import EngineGameplay

// Networked abilities (ACRO_NEEDS 8): the server runs casts (World.cast, EngineScene/Gameplay/
// Abilities); clients send typed requests and show what the server reports.
//
// - A client presses a button: `NetAbilityClient.cast` checks the cast against its mirror, starts
//   the global cooldown and the cast bar locally at once (prediction: the button feels instant at
//   any latency) and sends a `CastRequest`.
// - The server checks it again and casts (`NetAbilityServer`), replying `CastReply` to the sender.
//   Accepted: the prediction stands. Rejected: the client rolls its GCD and cast bar back.
// - Everything that happens goes to every client as events: `CastBarEvent` (cast bars start and
//   stop: success, interrupted with the lockout, cancelled, failed), `AuraEvent` (applied,
//   refreshed, removed), `CombatLogEvent` (every combat log line) and, to the caster's owner
//   only, `CooldownEvent`. Stat changes (an aura's modifiers, mana spent) replicate with
//   `Attributes` / `VisibleStats`, health with `Health`.

// MARK: Messages

/// Client → server: cast an ability.
public struct CastRequest: NetMessage, Equatable {
    /// The client's number for this request (the reply carries it).
    public var request: UInt32
    /// The ability's key (its `.ability` path).
    public var ability: String
    /// The rank (0: the one the caster knows).
    public var rank: UInt8
    public var target: EntityID?
    public var aim: SIMD3<Float>?

    public init(request: UInt32, ability: String, rank: UInt8 = 0, target: EntityID? = nil, aim: SIMD3<Float>? = nil) {
        self.request = request
        self.ability = ability
        self.rank = rank
        self.target = target
        self.aim = aim
    }
}

/// Client → server: stop casting (the player pressed escape or moved).
public struct CastCancelRequest: NetMessage, Equatable {
    public var request: UInt32
    public init(request: UInt32) { self.request = request }
}

/// Server → the requesting client: the cast was accepted (it started) or rejected, and why.
public struct CastReply: NetMessage, Equatable {
    public var request: UInt32
    public var accepted: Bool
    /// A `CastFailure` raw value ("" when accepted).
    public var failure: String
    public var message: String
    /// The server's cast id (cast bar and log events carry it).
    public var castID: UInt32
    public var castTime: Float
    public var gcd: Float
    public var gcdCategory: String
}

/// Server → the clients the caster is relevant to: a cast bar started or stopped.
public struct CastBarEvent: NetMessage, Equatable {
    public enum Kind: UInt8, Codable, Sendable { case start, success, failed, interrupted, cancelled }
    public var kind: Kind
    public var caster: EntityID
    public var castID: UInt32
    public var ability: String
    public var name: String
    public var target: EntityID?
    public var duration: Float
    public var channeled: Bool
    public var school: String
    /// Interrupted: seconds the school is locked out.
    public var lockout: Float
    public var reason: String
}

/// Server → the clients the unit is relevant to: an aura landed, changed or went.
public struct AuraEvent: NetMessage, Equatable {
    public enum Kind: UInt8, Codable, Sendable { case applied, refreshed, removed }
    public var kind: Kind
    public var target: EntityID
    public var auraID: UInt32
    public var key: String
    public var name: String
    public var caster: EntityID?
    public var ability: String
    public var stacks: UInt8
    public var duration: Float
    public var remaining: Float
    public var harmful: Bool
    public var dispelType: String
    /// A `CrowdControl` raw value, or "".
    public var crowdControl: String
    public var icon: String
}

/// Server → the caster's owner: a cooldown started (or a charge was used).
public struct CooldownEvent: NetMessage, Equatable {
    public var caster: EntityID
    public var ability: String
    public var remaining: Float
    public var duration: Float
    /// Charges left (-1: the ability has no charges).
    public var charges: Int8
}

/// One combat log line on the wire.
public struct NetCombatLogLine: Codable, Equatable, Sendable {
    public var sequence: UInt32
    /// Index in `CombatLogKind.allCases`.
    public var kind: UInt8
    public var source: EntityID?
    public var target: EntityID?
    public var ability: String
    public var name: String
    public var aura: String
    public var auraName: String
    public var amount: Float
    public var overflow: Float
    public var school: String
    public var stacks: UInt16
    public var duration: Float
    public var castID: UInt32
    public var reason: String
    public var killed: Bool
}

/// Server → each client: the combat log lines of one update about entities relevant to it.
public struct CombatLogEvent: NetMessage, Equatable {
    public var lines: [NetCombatLogLine]
}

// MARK: Server

/// Runs ability requests on the server and sends what happens to clients. Call `update()` after
/// each `world.update` (and after `messages.update`).
@MainActor
public final class NetAbilityServer {
    public let messages: NetServerMessages
    public let world: World
    /// Requests that broke no rules but were refused (not enough mana, out of range…).
    public private(set) var refused = 0
    public private(set) var accepted = 0
    private var lastSequence: Int
    private var castsWithBars: Set<Int> = []

    public init(messages: NetServerMessages, world: World, rateLimit: NetRateLimit = NetRateLimit(perSecond: 10, burst: 20)) {
        self.messages = messages
        self.world = world
        lastSequence = world.abilities.lastSequence
        messages.on(CastRequest.self, rateLimit: rateLimit) { [unowned self] request, context in
            try handle(request, context)
        }
        messages.server.addRelevanceObserver { [weak self] change in self?.catchUp(change) }
        messages.on(CastCancelRequest.self, rateLimit: rateLimit) { [unowned self] _, context in
            guard let caster = context.player, world.isAlive(caster) else { throw NetMessageRejected("no player entity") }
            world.cancelCast(of: caster, reason: "cancelled")
        }
    }

    private func handle(_ request: CastRequest, _ context: NetMessageContext) throws {
        guard let caster = context.player, world.isAlive(caster) else { throw NetMessageRejected("no player entity") }
        guard request.ability.utf8.count <= 512 else { throw NetMessageRejected("ability key too long") }
        let target = request.target.flatMap { world.entity(for: $0) }
        let aim = request.aim.map { Vec3($0.x, $0.y, $0.z) }
        if let aim, !(aim.x.isFinite && aim.y.isFinite && aim.z.isFinite) { throw NetMessageRejected("bad aim") }
        let result = world.cast(request.ability, by: caster, target: target, aim: aim, rank: request.rank > 0 ? Int(request.rank) : nil)
        if result.succeeded { accepted += 1 } else { refused += 1 }
        context.reply(CastReply(request: request.request, accepted: result.succeeded, failure: result.failure?.rawValue ?? "", message: result.message,
                                castID: UInt32(clamping: result.castID), castTime: result.castTime, gcd: result.gcd, gcdCategory: result.gcdCategory))
        // Send the events of a cast with a cast bar now, so its start isn't a frame late. An
        // instant cast's lines wait for `update()` (the same tick): flushing per request cost
        // every client a relevance check per line per cast, 50 ms when 100 casts landed in
        // one tick (ACRO_NEEDS 6).
        if result.succeeded, result.castTime > 0 { update() }
    }

    private func id(_ entity: Entity?) -> EntityID? {
        guard let entity, world.isAlive(entity) else { return nil }
        return world.ensureID(of: entity)
    }

    /// Sends the events of everything logged since the last call.
    public func update() {
        let entries = Array(world.abilities.entries(after: lastSequence))
        lastSequence = world.abilities.lastSequence
        guard !entries.isEmpty else { return }
        var lines: [NetCombatLogLine] = []
        for entry in entries {
            switch entry.kind {
            case .castStart where entry.duration > 0:
                guard let caster = id(entry.source) else { break }
                castsWithBars.insert(entry.castID)
                let channeled = world.castState(of: entry.source!)?.channeled ?? false
                messages.send(CastBarEvent(kind: .start, caster: caster, castID: UInt32(clamping: entry.castID), ability: entry.ability,
                                                name: entry.name, target: id(entry.target), duration: entry.duration, channeled: channeled,
                                                school: entry.school, lockout: 0, reason: ""), toClientsRelevantTo: caster)
            case .castSuccess, .castFailed, .castInterrupted, .castCancelled:
                guard castsWithBars.remove(entry.castID) != nil, let caster = id(entry.source) else { break }
                let kind: CastBarEvent.Kind = entry.kind == .castSuccess ? .success : entry.kind == .castFailed ? .failed
                    : entry.kind == .castInterrupted ? .interrupted : .cancelled
                messages.send(CastBarEvent(kind: kind, caster: caster, castID: UInt32(clamping: entry.castID), ability: entry.ability,
                                                name: entry.name, target: id(entry.target), duration: entry.duration, channeled: false,
                                                school: entry.school, lockout: entry.kind == .castInterrupted ? entry.duration : 0, reason: entry.reason),
                              toClientsRelevantTo: caster)
            case .auraApplied, .auraRefreshed:
                guard let unit = entry.target, let target = id(unit),
                      let aura = world.auras(on: unit).first(where: { $0.id == entry.auraID }) else { break }
                messages.send(auraEvent(entry.kind == .auraApplied ? .applied : .refreshed, aura, on: target), toClientsRelevantTo: target)
            case .auraRemoved, .auraExpired, .auraDispelled:
                guard let target = id(entry.target) else { break }
                messages.send(AuraEvent(kind: .removed, target: target, auraID: UInt32(clamping: entry.auraID), key: entry.aura,
                                        name: entry.auraName, caster: nil, ability: entry.ability, stacks: 0, duration: 0, remaining: 0,
                                        harmful: false, dispelType: "", crowdControl: "", icon: ""), toClientsRelevantTo: target)
            case .cooldown:
                guard let source = entry.source, let caster = id(source) else { break }
                if let client = messages.players.first(where: { $0.value == source })?.key {
                    let max = world.abilities.ability(entry.ability)?.charges ?? 1
                    messages.send(CooldownEvent(caster: caster, ability: entry.ability, remaining: entry.amount, duration: entry.duration,
                                                charges: max > 1 ? Int8(clamping: entry.stacks) : -1), to: client)
                }
                continue   // private: not in everyone's log
            default:
                break
            }
            lines.append(NetCombatLogLine(sequence: UInt32(clamping: entry.sequence),
                                          kind: UInt8(CombatLogKind.allCases.firstIndex(of: entry.kind) ?? 0), source: id(entry.source),
                                          target: id(entry.target), ability: entry.ability, name: entry.name, aura: entry.aura,
                                          auraName: entry.auraName, amount: entry.amount, overflow: entry.overflow, school: entry.school,
                                          stacks: UInt16(clamping: entry.stacks), duration: entry.duration, castID: UInt32(clamping: entry.castID),
                                          reason: entry.reason, killed: entry.killed))
        }
        // Each client gets the lines about entities relevant to it (all without interest management).
        let server = messages.server
        messages.send(lines, relevant: { line, client in
            (line.source.map { server.isRelevant($0, to: client) } ?? false) || (line.target.map { server.isRelevant($0, to: client) } ?? false)
        }, CombatLogEvent.init(lines:))
    }

    private func auraEvent(_ kind: AuraEvent.Kind, _ aura: AuraInstance, on target: EntityID) -> AuraEvent {
        AuraEvent(kind: kind, target: target, auraID: UInt32(clamping: aura.id), key: aura.key, name: aura.name, caster: id(aura.caster),
                  ability: aura.ability, stacks: UInt8(clamping: aura.stacks), duration: aura.duration, remaining: aura.remaining,
                  harmful: aura.harmful, dispelType: aura.definition.dispelType, crowdControl: aura.crowdControl?.rawValue ?? "",
                  icon: aura.definition.icon)
    }

    /// `unit`'s cast in progress started on another server (a zone handoff, ACRO_NEEDS 16): its end
    /// is sent to clients like that of a cast with a bar started here.
    public func adoptCast(of unit: Entity) {
        if let cast = world.castState(of: unit), cast.duration > 0 { castsWithBars.insert(cast.id) }
    }

    /// Sends `client` the auras and cast bars of `units` as they are now (a client that switched
    /// to this server in a zone handoff, ACRO_NEEDS 16).
    public func catchUp(client: NetClientID, units: [EntityID]) {
        catchUp(NetRelevanceChange(client: client, entered: units, left: []))
    }

    /// A client that just got entities (they came into its relevance) learns their auras and
    /// cast bars, which went out before it had them.
    private func catchUp(_ change: NetRelevanceChange) {
        guard messages.isVerified(change.client) else { return }
        for unitID in change.entered {
            guard let unit = world.entity(for: unitID), world.isAlive(unit) else { continue }
            for aura in world.auras(on: unit) {
                messages.send(auraEvent(.applied, aura, on: unitID), to: change.client)
            }
            if let cast = world.castState(of: unit), cast.duration > 0, castsWithBars.contains(cast.id) {
                messages.send(CastBarEvent(kind: .start, caster: unitID, castID: UInt32(clamping: cast.id), ability: cast.ability, name: cast.name,
                                           target: id(cast.target), duration: max(cast.duration - cast.elapsed, 0), channeled: cast.channeled,
                                           school: cast.school, lockout: 0, reason: ""), to: change.client)
            }
        }
    }
}

// MARK: Client

/// The client side: predicts the local player's cast start and global cooldown, sends requests,
/// reconciles on the server's reply and mirrors cast bars, auras, cooldowns and the combat log
/// from the server's events into the client world (`world.abilities`, `isAuthority = false`).
@MainActor
public final class NetAbilityClient {
    public let messages: NetClientMessages
    public let world: World
    /// The local player's entity in the client world (the one casts come from).
    public var player: Entity?
    /// Check casts against the mirror before sending (failing ones aren't sent, as a server
    /// would refuse them); false sends every press.
    public var checksLocally = true

    public struct Stats: Equatable, Sendable {
        /// Casts started locally before the server answered.
        public var predicted = 0
        public var confirmed = 0
        /// Predictions the server refused (rolled back).
        public var rolledBack = 0
        /// Seconds from the press to the server's reply, last and largest.
        public var lastReplyDelay: Double = 0
        public var maxReplyDelay: Double = 0
    }
    public private(set) var stats = Stats()
    /// Called with each reply (accepted or not) and the request's ability.
    public var onReply: ((CastReply, String) -> Void)?

    struct Pending {
        var ability: String
        var sentAt: Double
        var localCast: Int?
        var gcdCategory: String
        var gcd: Float
    }
    private var pending: [UInt32: Pending] = [:]
    private var nextRequest: UInt32 = 1
    /// Server cast id → the local cast it confirmed.
    private var confirmedCasts: [UInt32: Int] = [:]

    public init(messages: NetClientMessages, world: World) {
        self.messages = messages
        self.world = world
        world.abilities.isAuthority = false
        world.abilities.onPredictedCancel = { [unowned self] cast, _ in
            messages.send(CastCancelRequest(request: UInt32(clamping: cast.id)))
        }
        messages.on(CastReply.self) { [unowned self] reply in receive(reply) }
        messages.on(CastBarEvent.self) { [unowned self] event in receive(event) }
        messages.on(AuraEvent.self) { [unowned self] event in receive(event) }
        messages.on(CooldownEvent.self) { [unowned self] event in receive(event) }
        messages.on(CombatLogEvent.self) { [unowned self] event in receive(event) }
    }

    /// Presses an ability button: checks it locally (unless `checksLocally` is off), starts the
    /// GCD and the cast bar at once and sends the request. Returns the local result.
    @discardableResult
    public func cast(_ ability: String, target: Entity? = nil, aim: Vec3? = nil, rank: Int? = nil) -> CastResult {
        guard let player, world.isAlive(player) else { return .failed(.dead, "no player entity") }
        let result: CastResult
        if checksLocally {
            result = world.cast(ability, by: player, target: target, aim: aim, rank: rank)
            guard result.succeeded else { return result }
        } else {
            result = world.cast(ability, by: player, target: target, aim: aim, rank: rank)
        }
        let request = nextRequest
        nextRequest &+= 1
        let local = world.castState(of: player)
        pending[request] = Pending(ability: ability, sentAt: messages.client.time, localCast: local?.id == result.castID ? local?.id : nil,
                                   gcdCategory: result.gcdCategory, gcd: result.gcd)
        if result.succeeded { stats.predicted += 1 }
        let message = CastRequest(request: request, ability: ability, rank: UInt8(clamping: rank ?? 0),
                                  target: target.flatMap { world.id(of: $0) }, aim: aim.map { SIMD3($0.x, $0.y, $0.z) })
        if !messages.send(message) {
            pending[request] = nil
            rollBack(Pending(ability: ability, sentAt: 0, localCast: local?.id, gcdCategory: result.gcdCategory, gcd: result.gcd))
            return .failed(.incapacitated, "not connected")
        }
        return result
    }

    /// Stops the local player's cast now and asks the server to stop it.
    public func cancelCast() {
        guard let player, let cast = world.castState(of: player) else { return }
        world.abilities.timers[player]?.cast = nil
        messages.send(CastCancelRequest(request: UInt32(clamping: cast.id)))
    }

    /// Requests not answered yet.
    public var pendingRequests: Int { pending.count }

    private func entity(_ id: EntityID?) -> Entity? { id.flatMap { world.entity(for: $0) } }

    private func receive(_ reply: CastReply) {
        guard let request = pending.removeValue(forKey: reply.request) else { return }
        let delay = messages.client.time - request.sentAt
        stats.lastReplyDelay = delay
        stats.maxReplyDelay = max(stats.maxReplyDelay, delay)
        if reply.accepted {
            stats.confirmed += 1
            if let local = request.localCast { confirmedCasts[reply.castID] = local }
            // The server's GCD wins (a haste change, an ability override).
            if let player, reply.gcd > 0, !reply.gcdCategory.isEmpty, request.gcd != reply.gcd {
                world.abilities.timers[player]?.gcd[reply.gcdCategory] = max(reply.gcd - Float(delay), 0)
            }
        } else {
            stats.rolledBack += 1
            rollBack(request)
            if let player {
                world.abilities.appendLog(CombatLogEntry(kind: .castFailed, source: player, ability: request.ability,
                                                         name: world.abilities.ability(request.ability)?.name ?? "", reason: reply.failure))
            }
        }
        onReply?(reply, request.ability)
    }

    /// Undoes a refused prediction: the GCD it started and its cast bar.
    private func rollBack(_ request: Pending) {
        guard let player else { return }
        if !request.gcdCategory.isEmpty, request.gcd > 0 { world.abilities.timers[player]?.gcd[request.gcdCategory] = nil }
        if let local = request.localCast, world.castState(of: player)?.id == local { world.abilities.timers[player]?.cast = nil }
    }

    private func receive(_ event: CastBarEvent) {
        guard let caster = entity(event.caster) else { return }
        let isLocal = caster == player
        switch event.kind {
        case .start:
            if isLocal, confirmedCasts[event.castID] != nil || world.castState(of: caster)?.predicted == true { return }
            world.abilities.timers[caster, default: CasterTimers()].cast =
                ActiveCast(id: Int(event.castID), ability: event.ability, name: event.name, rank: 1, target: entity(event.target), aim: nil,
                           elapsed: 0, duration: event.duration, channeled: event.channeled, ticks: 0, ticksDone: 0, pushbacks: 0,
                           interruptible: true, school: event.school, castWhileMoving: true, predicted: false)
        case .success, .failed, .interrupted, .cancelled:
            let local = confirmedCasts.removeValue(forKey: event.castID)
            if let cast = world.castState(of: caster), cast.id == Int(event.castID) || (isLocal && cast.id == local) {
                world.abilities.timers[caster]?.cast = nil
            }
            if event.kind == .interrupted, event.lockout > 0 {
                world.abilities.timers[caster, default: CasterTimers()].lockouts[event.school] = event.lockout
            }
        }
    }

    private func receive(_ event: AuraEvent) {
        guard let unit = entity(event.target) else { return }
        switch event.kind {
        case .applied, .refreshed:
            var definition = AuraDefinition(id: event.key, name: event.name, icon: event.icon, duration: event.duration, harmful: event.harmful,
                                            dispelType: event.dispelType)
            definition.crowdControl = CrowdControl(rawValue: event.crowdControl)
            world.mirrorAura(AuraInstance(id: Int(event.auraID), key: event.key, name: event.name, caster: entity(event.caster), ability: event.ability,
                                          rank: 1, duration: event.duration, remaining: event.remaining, stacks: Int(event.stacks), sinceTick: 0,
                                          tickAmounts: [], definition: definition, school: ""), on: unit)
        case .removed:
            world.unmirrorAura(id: Int(event.auraID), from: unit)
        }
    }

    private func receive(_ event: CooldownEvent) {
        guard let caster = entity(event.caster) else { return }
        var timers = world.abilities.timers[caster] ?? CasterTimers()
        timers.cooldowns[event.ability] = event.remaining > 0 ? event.remaining : nil
        timers.cooldownDurations[event.ability] = event.duration
        timers.charges[event.ability] = event.charges >= 0 ? Int(event.charges) : nil
        world.abilities.timers[caster] = timers
    }

    private func receive(_ event: CombatLogEvent) {
        for line in event.lines {
            let kinds = CombatLogKind.allCases
            guard Int(line.kind) < kinds.count else { continue }
            world.abilities.appendLog(CombatLogEntry(kind: kinds[Int(line.kind)], source: entity(line.source), target: entity(line.target),
                                                     ability: line.ability, name: line.name, aura: line.aura, auraName: line.auraName,
                                                     amount: line.amount, overflow: line.overflow, school: line.school, stacks: Int(line.stacks),
                                                     duration: line.duration, castID: Int(line.castID), reason: line.reason, killed: line.killed))
        }
    }
}
