#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene
import EngineGameplay

// Weather online (ACRO_NEEDS item 25): the server owns each zone's weather and sends it as a
// small typed message, like the clock (TimeOfDayNet.swift).
//
// - `NetWeatherServer` sends `WeatherMessage` (every zone its world's `WeatherVolume`s name: its
//   own and the border neighbors it mirrors, each with the type now, the one it is blending
//   from, start, end and transition, plus the server's weather clock) to each client when it is
//   verified, to everyone every `interval` seconds (30) and at once when a zone's type changes
//   or a GM forces one (`world.weather.force`). The schedule is deterministic (seed + zone +
//   time, `WeatherSchedule`), so zone servers agree on a zone's weather without talking, and a
//   player crossing a border sees no jump.
// - `NetWeatherClient` puts the zones in `world.weather.replicated` and sets its clock offset to
//   the server's (half the round trip included); the client blends the transitions and the
//   zone borders itself every frame.
// `NetGameplayServer` / `NetGameplayClient` make both (`NetGameplayServices.weather`).

/// Server → clients: the zones' weather and the server's weather clock when it was sent.
public struct WeatherMessage: NetMessage, Equatable {
    public var serverTime: Double
    public var zones: [ZoneWeather]
    public init(serverTime: Double, zones: [ZoneWeather]) {
        self.serverTime = serverTime
        self.zones = zones
    }
}

/// Sends the server world's zone weather to the clients.
@MainActor
public final class NetWeatherServer {
    public let messages: NetServerMessages
    public let world: World
    /// Seconds between periodic syncs.
    public var interval: Double = 30
    /// Messages sent (tests, stats).
    public private(set) var sent = 0

    private var lastSent: [String: ZoneWeather] = [:]
    private var lastSendTime: Double = -.infinity
    private var synced = Set<NetClientID>()

    public init(messages: NetServerMessages, world: World) {
        self.messages = messages
        self.world = world
    }

    /// The message describing the world's zones now.
    public func message() -> WeatherMessage {
        let weather = world.weather
        let now = weather.now
        let zones = weather.zones().map { weather.state(zone: $0.zone, profileKey: $0.profile, at: now) }
        return WeatherMessage(serverTime: now, zones: zones)
    }

    /// Sends what is due. Call once per tick (`time`: the server's monotonic clock in seconds).
    public func update(time: Double) {
        guard world.existingStore(WeatherVolume.self) != nil else { return }
        let verified = Set(messages.verifiedClients)
        synced.formIntersection(verified)
        let message = message()
        guard !message.zones.isEmpty else { return }
        let byZone = Dictionary(message.zones.map { ($0.zone, $0) }, uniquingKeysWith: { a, _ in a })
        let changed = byZone.contains { zone, state in
            guard let old = lastSent[zone] else { return true }
            return old.type != state.type || old.start != state.start || old.forced != state.forced
        }
        if changed || time - lastSendTime >= interval {
            if messages.broadcast(message) { sent += 1 }
            lastSent = byZone
            lastSendTime = time
            synced = verified
            return
        }
        for client in verified.subtracting(synced).sorted() where messages.send(message, to: client) {
            synced.insert(client)
            sent += 1
        }
    }
}

/// Follows the server's zone weather on a client world.
@MainActor
public final class NetWeatherClient {
    public let messages: NetClientMessages
    public let world: World
    /// The newest message.
    public private(set) var latest: WeatherMessage?
    private var clock: () -> Double

    public init(messages: NetClientMessages, world: World, clock: @escaping () -> Double = { Date().timeIntervalSince1970 }) {
        self.messages = messages
        self.world = world
        self.clock = clock
        messages.on(WeatherMessage.self) { [unowned self] message in
            receive(message)
        }
    }

    /// Takes a message (the handler calls it; tests may too).
    public func receive(_ message: WeatherMessage, rtt: Double? = nil) {
        latest = message
        let weather = world.weather
        weather.clock = clock
        let roundTrip = rtt ?? messages.client.connectionStats?.rtt ?? 0
        weather.clockOffset = message.serverTime + roundTrip / 2 - clock()
        for zone in message.zones { weather.replicated[zone.zone] = zone }
    }
}
