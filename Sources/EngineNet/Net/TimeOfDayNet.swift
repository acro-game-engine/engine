#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene
import EngineGameplay

// The world's clock online (ACRO_NEEDS item 23): the server owns `TimeOfDay` and sends it as a
// small typed message, so every player sees the same sun, moon and sky.
//
// - `NetTimeOfDayServer` advances the server world's clock (the "timeOfDay" system) and sends
//   `TimeOfDayMessage` to each client when it is verified, to everyone every `interval` seconds
//   (5 by default; about 40 bytes), and at once when the clock jumps (a GM setting the hour, a
//   change of speed or day length).
// - `NetTimeOfDayClient` keeps the newest message and, every frame, eases the client world's
//   clock toward the server's (`TimeOfDay.corrected(toward:elapsed:)`: the server's state advanced by
//   the time since it arrived plus half the round trip; a big difference snaps). The client
//   world keeps advancing its own clock between messages (its "timeOfDay" system), so the sky
//   moves smoothly. A client world without a `TimeOfDay` gets one.
// `NetGameplayServer` / `NetGameplayClient` make both (`NetGameplayServices.timeOfDay`).

/// Server → clients: the world's clock when it was sent.
public struct TimeOfDayMessage: NetMessage, Equatable {
    public var sync: TimeOfDaySync
    public init(sync: TimeOfDaySync) { self.sync = sync }
}

/// Sends the server world's clock to the clients.
@MainActor
public final class NetTimeOfDayServer {
    public let messages: NetServerMessages
    public let world: World
    /// Seconds between periodic syncs.
    public var interval: Double = 5
    /// Messages sent (tests, stats).
    public private(set) var sent = 0

    private var lastSent: TimeOfDay?
    private var lastSendTime: Double = -.infinity
    private var synced = Set<NetClientID>()

    public init(messages: NetServerMessages, world: World) {
        self.messages = messages
        self.world = world
        world.addTimeOfDaySystem()
    }

    /// Sends what is due. Call once per tick after `world.update` (`time`: the server's clock in seconds).
    public func update(time: Double) {
        guard let clock = world.timeOfDay()?.clock else { return }
        let verified = Set(messages.verifiedClients)
        synced.formIntersection(verified)
        let message = TimeOfDayMessage(sync: TimeOfDaySync(clock))
        if Self.jumped(from: lastSent, to: clock, after: time - lastSendTime) || time - lastSendTime >= interval {
            if messages.broadcast(message) { sent += 1 }
            lastSent = clock
            lastSendTime = time
            synced = verified
            return
        }
        for client in verified.subtracting(synced).sorted() where messages.send(message, to: client) {
            synced.insert(client)
            sent += 1
        }
    }

    /// Whether the clock changed by more than running would explain since `previous` was sent
    /// `seconds` ago: a new hour set by hand, or new speed, day length or place.
    public nonisolated static func jumped(from previous: TimeOfDay?, to clock: TimeOfDay, after seconds: Double) -> Bool {
        guard let previous else { return true }
        if previous.speed != clock.speed || previous.dayLength != clock.dayLength || previous.latitude != clock.latitude
            || previous.dayOfYear != clock.dayOfYear || previous.northAngle != clock.northAngle {
            return true
        }
        let expected = previous.advanced(by: Float(max(seconds, 0)))
        return abs(TimeOfDay.hourDifference(from: expected.time, to: clock.time)) > 0.05
    }
}

/// Follows the server's clock on a client world.
@MainActor
public final class NetTimeOfDayClient {
    public let messages: NetClientMessages
    public let world: World
    /// The newest sync and the client time it arrived.
    public private(set) var latest: (sync: TimeOfDaySync, received: Double)?
    /// Fraction of the remaining difference closed per update (at 60 Hz, 0.05 settles in about a second).
    public var rate: Float = 0.05
    private var clock: () -> Double

    public init(messages: NetClientMessages, world: World, clock: @escaping () -> Double = { Double(monotonicNanoseconds()) * 1e-9 }) {
        self.messages = messages
        self.world = world
        self.clock = clock
        world.addTimeOfDaySystem()
        messages.on(TimeOfDayMessage.self) { [unowned self] message in
            receive(message.sync)
        }
    }

    /// Takes a sync (the message handler calls it; tests may too).
    public func receive(_ sync: TimeOfDaySync) {
        let first = latest == nil
        latest = (sync, clock())
        if first { update() }
    }

    /// Eases the world's clock toward the server's. Call once per frame after `messages.update`.
    public func update() {
        guard let latest else { return }
        let rtt = messages.client.connectionStats?.rtt ?? 0
        let elapsed = Float(clock() - latest.received + rtt / 2)
        if let (entity, current) = world.timeOfDay() {
            world.add(current.corrected(toward: latest.sync, elapsed: elapsed, rate: rate), to: entity)
        } else {
            var start = latest.sync.state.advanced(by: elapsed)
            start.startTime = -1
            _ = world.spawn(Name("World Time"), start)
        }
    }
}
