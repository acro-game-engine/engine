#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene
import EngineGameplay

// Networked weapons (Roadmap 6B): the server resolves every shot (World.fireWeapon,
// EngineGameplay/Weapons); clients predict their own and show what the server reports.
//
// - The client's world is a mirror (`world.weapons.isAuthority = false`): its own player's
//   trigger runs the weapon runtime locally, so ammo, recoil, spread and the muzzle effects
//   happen at once at any latency (predicted). Each shot goes to the server as a
//   `WeaponFireRequest`: the aim (recoil in it), the charge, and the time the client's view of
//   the world was at (`NetClient.renderTime`).
// - Lag compensation: the server keeps the last `historyLength` seconds of hurtbox positions and
//   tests a hitscan shot against them as they were at that view time (at most `maxRewind`
//   seconds back), so a player who aimed at what they saw hits it. Projectiles aren't rewound:
//   they fly in the server's present.
// - The server checks the shot (a weapon, its cooldown within `cooldownTolerance`, ammo, an
//   origin near the shooter) and replies `WeaponFireReply` with its magazine and shot count;
//   a refused shot sets the client's magazine back.
// - Everything that happens (shots, hits, impacts, projectiles, reloads, empty clicks) goes to
//   the clients the shooter is relevant to as `WeaponEventsMessage`; a client skips its own
//   player's shots and reloads, which it already showed. Damage replicates with `Health`.
// - Reloads the client starts (by hand or automatically) are sent as `WeaponReloadRequest`.

// MARK: Messages

/// Client → server: the local player fired a shot.
public struct WeaponFireRequest: NetMessage, Equatable {
    public var request: UInt32
    /// The client's shot number (its runtime's count).
    public var shot: UInt64
    public var origin: SIMD3<Float>
    /// The aim with the recoil in it (the server adds the spread).
    public var direction: SIMD3<Float>
    /// Charge weapons: 0…1.
    public var charge: Float
    /// The server time the client's view showed when it fired (0: now, no rewind).
    public var viewTime: Double

    public init(request: UInt32, shot: UInt64, origin: SIMD3<Float>, direction: SIMD3<Float>, charge: Float = 1, viewTime: Double = 0) {
        self.request = request
        self.shot = shot
        self.origin = origin
        self.direction = direction
        self.charge = charge
        self.viewTime = viewTime
    }
}

/// Client → server: the local player started a reload.
public struct WeaponReloadRequest: NetMessage, Equatable {
    public var request: UInt32
    public init(request: UInt32) { self.request = request }
}

/// Server → the shooter: the shot was taken or refused, and the weapon as the server has it.
public struct WeaponFireReply: NetMessage, Equatable {
    public var request: UInt32
    public var accepted: Bool
    /// A `WeaponFireResult.Failure` raw value ("" when accepted).
    public var failure: String
    public var loaded: Int32
    public var shots: UInt64
    /// Seconds the server rewound the hurtboxes.
    public var rewound: Float
}

/// One weapon event on the wire.
public struct NetWeaponEvent: Codable, Equatable, Sendable {
    /// Index in `WeaponEvent.Kind.allCases`.
    public var kind: UInt8
    public var shooter: EntityID
    public var weapon: String
    public var shot: UInt64
    public var pellet: UInt8
    public var origin: SIMD3<Float>
    public var direction: SIMD3<Float>
    /// `fired`: every pellet's direction when there is more than one.
    public var directions: [SIMD3<Float>]
    public var point: SIMD3<Float>
    public var normal: SIMD3<Float>
    public var victim: EntityID?
    public var damage: Float
    public var region: String
    public var killed: Bool
    public var charge: Float
    public var rounds: Int16
    public var finished: Bool
}

/// Server → each client: the weapon events of one update about shooters relevant to it.
public struct WeaponEventsMessage: NetMessage, Equatable {
    public var events: [NetWeaponEvent]
}

// MARK: Server

/// Resolves the clients' shots on the server (with lag compensation) and sends what weapons
/// did to clients. Call `update()` after each `world.update` (and after `messages.update`).
@MainActor
public final class NetWeaponServer {
    public let messages: NetServerMessages
    public let world: World
    /// The furthest back a shot is tested (seconds).
    public var maxRewind: Double = 0.5
    /// Seconds of hurtbox history kept.
    public var historyLength: Double = 0.75
    /// How early (seconds) a shot may arrive before the weapon's cooldown is over: network jitter.
    public var cooldownTolerance: Float = 0.08
    /// The farthest (meters) a shot's origin may be from the shooter's own aim origin.
    public var originTolerance: Float = 3
    public private(set) var accepted = 0
    public private(set) var refused = 0
    /// The last shot's rewind (seconds).
    public private(set) var lastRewind: Double = 0

    private var lastSequence: Int
    private var history: [(time: Double, hurtboxes: [WeaponHurtbox])] = []

    public init(messages: NetServerMessages, world: World, rateLimit: NetRateLimit = NetRateLimit(perSecond: 40, burst: 60)) {
        self.messages = messages
        self.world = world
        lastSequence = world.weapons.lastSequence
        messages.on(WeaponFireRequest.self, rateLimit: rateLimit) { [unowned self] request, context in
            try handle(request, context)
        }
        messages.on(WeaponReloadRequest.self, rateLimit: rateLimit) { [unowned self] _, context in
            guard let player = context.player, world.isAlive(player) else { throw NetMessageRejected("no player entity") }
            world.reloadWeapon(player)
        }
    }

    private func handle(_ request: WeaponFireRequest, _ context: NetMessageContext) throws {
        guard let player = context.player, world.isAlive(player) else { throw NetMessageRejected("no player entity") }
        let origin = Vec3(request.origin.x, request.origin.y, request.origin.z)
        let direction = Vec3(request.direction.x, request.direction.y, request.direction.z)
        guard origin.x.isFinite, origin.y.isFinite, origin.z.isFinite, direction.x.isFinite, direction.y.isFinite, direction.z.isFinite,
              length(direction) > 1e-6, request.charge.isFinite, request.viewTime.isFinite else { throw NetMessageRejected("bad aim") }
        func reply(_ result: WeaponFireResult, rewound: Double) {
            let status = world.weaponStatus(of: player)
            context.reply(WeaponFireReply(request: request.request, accepted: result.succeeded, failure: result.failure?.rawValue ?? "",
                                          loaded: Int32(clamping: status?.loaded ?? 0), shots: status?.shots ?? 0, rewound: Float(rewound)))
        }
        // The origin has to be near where the server has the shooter aiming from.
        let m = world.worldMatrix(of: player)
        let base = Vec3(m.c3.x, m.c3.y, m.c3.z)
        if length(origin - world.weaponAim(of: player).origin) > originTolerance && length(origin - base) > originTolerance {
            refused += 1
            reply(WeaponFireResult(failure: .badAim), rewound: 0)
            return
        }
        world.aimWeapon(player, origin: origin, direction: direction)
        let (hurtboxes, rewound) = rewound(to: request.viewTime, now: context.time)
        lastRewind = rewound
        let result = world.fireWeapon(player, origin: origin, direction: direction, charge: request.charge, tolerance: cooldownTolerance,
                                      hurtboxes: hurtboxes)
        if result.succeeded { accepted += 1 } else { refused += 1 }
        reply(result, rewound: rewound)
    }

    /// The hurtboxes as they were at `time` (nil: now), and how far back that is.
    public func rewound(to time: Double, now: Double) -> ([WeaponHurtbox]?, Double) {
        guard time > 0, !history.isEmpty else { return (nil, 0) }
        let target = min(max(time, now - maxRewind), now)
        guard now - target > 1e-4 else { return (nil, 0) }
        // The recorded states around the target, blended per hurtbox.
        guard let after = history.firstIndex(where: { $0.time >= target }) else { return (history.last!.hurtboxes, now - history.last!.time) }
        if after == 0 { return (history[0].hurtboxes, now - history[0].time) }
        let a = history[after - 1], b = history[after]
        let t = Float(b.time - a.time > 1e-9 ? (target - a.time) / (b.time - a.time) : 1)
        let earlier = Dictionary(a.hurtboxes.map { ($0.entity, $0) }, uniquingKeysWith: { first, _ in first })
        let blended = b.hurtboxes.map { later -> WeaponHurtbox in
            guard let old = earlier[later.entity], old.volume.kind == later.volume.kind else { return later }
            var box = later
            box.volume.a = old.volume.a + (later.volume.a - old.volume.a) * t
            box.volume.b = old.volume.b + (later.volume.b - old.volume.b) * t
            return box
        }
        return (blended, now - target)
    }

    /// Records the hurtboxes (lag compensation's history) and sends the events of everything
    /// weapons did since the last call.
    public func update() {
        let now = messages.server.time
        if history.last.map({ now > $0.time }) ?? true {
            history.append((now, world.weaponHurtboxes()))
            if let first = history.firstIndex(where: { $0.time >= now - historyLength }), first > 0 { history.removeFirst(first) }
        }
        let events = Array(world.weapons.events(after: lastSequence))
        lastSequence = world.weapons.lastSequence
        var wire: [(shooter: EntityID, event: NetWeaponEvent)] = []
        for event in events where event.kind != .equipped {
            guard let shooter = world.isAlive(event.shooter) ? world.ensureID(of: event.shooter) : nil else { continue }
            wire.append((shooter, Self.wire(event, shooter: shooter, victim: event.victim.flatMap { world.isAlive($0) ? world.ensureID(of: $0) : nil })))
        }
        messages.send(wire, relevant: { [unowned self] item, client in messages.server.isRelevant(item.shooter, to: client) }) {
            WeaponEventsMessage(events: $0.map(\.event))
        }
    }

    static func wire(_ e: WeaponEvent, shooter: EntityID, victim: EntityID?) -> NetWeaponEvent {
        func v(_ x: Vec3) -> SIMD3<Float> { SIMD3(x.x, x.y, x.z) }
        return NetWeaponEvent(kind: UInt8(WeaponEvent.Kind.allCases.firstIndex(of: e.kind) ?? 0), shooter: shooter, weapon: e.weapon, shot: e.shot,
                              pellet: UInt8(clamping: e.pellet), origin: v(e.origin), direction: v(e.direction),
                              directions: e.directions.count > 1 ? e.directions.map(v) : [], point: v(e.point), normal: v(e.normal), victim: victim,
                              damage: e.damage, region: e.region, killed: e.killed, charge: e.charge, rounds: Int16(clamping: e.rounds),
                              finished: e.finished)
    }
}

// MARK: Client

/// The client side: the local player's shots are predicted by the mirror world's weapon
/// runtime and sent; other players' shots, and every hit, come from the server's events.
@MainActor
public final class NetWeaponClient {
    public let messages: NetClientMessages
    public let world: World
    /// The local player's entity in the client world (the one that fires).
    public var player: Entity? {
        didSet { world.weapons.localWielder = player }
    }

    public struct Stats: Equatable, Sendable {
        /// Shots shown locally before the server answered.
        public var predicted = 0
        public var confirmed = 0
        /// Shots the server refused (the magazine was set back).
        public var refused = 0
        /// Seconds the server rewound for the last confirmed shot.
        public var lastRewind: Float = 0
    }
    public private(set) var stats = Stats()
    /// Called with each reply.
    public var onReply: ((WeaponFireReply) -> Void)?

    private var nextRequest: UInt32 = 1
    private var pending: Set<UInt32> = []
    private var lastSequence: Int

    public init(messages: NetClientMessages, world: World) {
        self.messages = messages
        self.world = world
        let weapons = world.weapons
        weapons.isAuthority = false
        lastSequence = weapons.lastSequence
        weapons.onPredictedShot = { [unowned self] shooter, plan, origin, _ in
            guard shooter == player else { return }
            send(plan, from: shooter, origin: origin)
        }
        messages.on(WeaponFireReply.self) { [unowned self] reply in receive(reply) }
        messages.on(WeaponEventsMessage.self) { [unowned self] message in receive(message) }
    }

    /// Shots sent and not answered yet.
    public var pendingRequests: Int { pending.count }

    private func send(_ plan: WeaponShotPlan, from shooter: Entity, origin: Vec3) {
        let aim = world.weaponAim(of: shooter)
        let direction = WeaponRuntime.direction(aim.direction, offset: plan.recoil)
        let request = nextRequest
        nextRequest &+= 1
        pending.insert(request)
        stats.predicted += 1
        let message = WeaponFireRequest(request: request, shot: plan.number, origin: SIMD3(origin.x, origin.y, origin.z),
                                        direction: SIMD3(direction.x, direction.y, direction.z), charge: plan.charge,
                                        viewTime: messages.client.renderTime ?? 0)
        if !messages.send(message) { pending.remove(request) }
    }

    /// Sends the reloads the local player started since the last call. Call once per frame
    /// after the world's update.
    public func update() {
        let events = Array(world.weapons.events(after: lastSequence))
        lastSequence = world.weapons.lastSequence
        guard let player else { return }
        for event in events where event.shooter == player && event.predicted && event.kind == .reloadStarted {
            let request = nextRequest
            nextRequest &+= 1
            messages.send(WeaponReloadRequest(request: request))
        }
    }

    private func receive(_ reply: WeaponFireReply) {
        guard pending.remove(reply.request) != nil else { return }
        if reply.accepted {
            stats.confirmed += 1
            stats.lastRewind = reply.rewound
        } else {
            stats.refused += 1
            // Follow the server's weapon: its magazine and shot count (so the spread stays in step).
            if let player, pending.isEmpty { world.correctWeapon(of: player, loaded: Int(reply.loaded), shots: reply.shots) }
        }
        onReply?(reply)
    }

    private func receive(_ message: WeaponEventsMessage) {
        let kinds = WeaponEvent.Kind.allCases
        for wire in message.events {
            guard Int(wire.kind) < kinds.count, let shooter = world.entity(for: wire.shooter) else { continue }
            let kind = kinds[Int(wire.kind)]
            // The local player's own shots, reloads and clicks were shown when they happened.
            if shooter == player, [.fired, .reloadStarted, .reloaded, .empty, .chargeStarted].contains(kind) { continue }
            func v(_ x: SIMD3<Float>) -> Vec3 { Vec3(x.x, x.y, x.z) }
            world.weapons.appendEvent(WeaponEvent(kind: kind, shooter: shooter, weapon: wire.weapon, shot: wire.shot, pellet: Int(wire.pellet),
                                                  origin: v(wire.origin), direction: v(wire.direction),
                                                  directions: wire.directions.isEmpty ? [v(wire.direction)] : wire.directions.map(v),
                                                  point: v(wire.point), normal: v(wire.normal), victim: wire.victim.flatMap { world.entity(for: $0) },
                                                  damage: wire.damage, region: wire.region, killed: wire.killed, charge: wire.charge,
                                                  rounds: Int(wire.rounds), finished: wire.finished))
        }
    }
}
