import Foundation
import Engine
import PostgresNIO

// The social bus between processes (ACRO_NEEDS 16 and 18): zone servers' `SocialNode`s and the
// world service's `SocialHub` exchange `SocialEnvelope`s over PostgreSQL LISTEN/NOTIFY on the
// gameplay database they already share, so there is no broker to run, secure or keep alive:
// the database's own authentication and TLS cover it.
//
// - Each node listens on its own channel (`acro_bus_<node>`); `send` is `pg_notify(channel, json)`
//   on a connection of its own (outside the stores' transactions, so it goes at once).
// - A NOTIFY payload is at most 8000 bytes: bigger envelopes go into `acro_bus_messages` and the
//   notification carries "@<id>" (swept after five minutes).
// - Notifications arrive on the listening connection's event loop and wait in a queue until
//   `poll()` (every tick, on the main actor) hands them to the receivers, in order per sender.
// - At most once: an envelope sent while a listener's connection is down is lost (chat lines,
//   presence refreshes; the next presence and group frames repair state). The listener
//   reconnects and listens again within a second.

@MainActor
public final class PostgresSocialBus: SocialBus {
    public let url: GameDatabaseURL
    private let sender: GameDatabase
    private let listener: GameDatabase
    private let queue = NotificationQueue()
    private var receivers: [String: @MainActor (SocialEnvelope) -> Void] = [:]
    private var listening: Set<String> = []
    private var lastReconnect = 0.0
    private var lastSweep = 0.0

    public struct Stats: Equatable, Sendable {
        public var sent = 0
        public var received = 0
        public var spilled = 0
        public var dropped = 0
        public var reconnects = 0
        public var bytes = 0
    }
    public private(set) var stats = Stats()

    /// Connects both connections now (throws when the database is unreachable).
    public init(url: String) throws {
        self.url = try GameDatabaseURL(url)
        sender = GameDatabase(url: self.url)
        listener = GameDatabase(url: self.url)
        try sender.connect()
        try listener.connect()
    }

    public static func channel(_ node: String) -> String {
        "acro_bus_" + String(node.lowercased().map { $0.isLetter || $0.isNumber ? $0 : "_" }.prefix(48))
    }

    public func attach(_ node: String, receive: @escaping @MainActor (SocialEnvelope) -> Void) {
        receivers[node] = receive
        listen(node)
    }

    public func detach(_ node: String) {
        receivers[node] = nil
        let channel = Self.channel(node)
        if listening.remove(channel) != nil { _ = try? listener.query(PostgresQuery(unsafeSQL: "UNLISTEN \"\(channel)\"")) }
    }

    private func listen(_ node: String) {
        let channel = Self.channel(node)
        guard !listening.contains(channel) else { return }
        do {
            let queue = self.queue
            try listener.listen(channel) { payload in queue.append(channel, payload) }
            listening.insert(channel)
        } catch {
            EngineLog.warning("social bus: can't listen on \(channel): \(GameDatabase.describe(error))", category: "net")
        }
    }

    public func send(_ envelope: SocialEnvelope) {
        let data: Data
        do { data = try JSONEncoder().encode(envelope) } catch {
            stats.dropped += 1
            return
        }
        let text = String(decoding: data, as: UTF8.self)
        let channel = Self.channel(envelope.to)
        do {
            if data.count > 7_900 {
                let id = try sender.query("INSERT INTO acro_bus_messages (channel, payload) VALUES (\(channel), \(text)) RETURNING id").first?.decode(Int64.self) ?? 0
                try sender.query("SELECT pg_notify(\(channel), \("@\(id)"))")
                stats.spilled += 1
            } else {
                try sender.query("SELECT pg_notify(\(channel), \(text))")
            }
            stats.sent += 1
            stats.bytes += data.count
        } catch {
            stats.dropped += 1
            EngineLog.warning("social bus: send to \(envelope.to) failed: \(GameDatabase.describe(error))", category: "net")
        }
    }

    public func poll() {
        let now = Date().timeIntervalSince1970
        if !listener.isConnected, now - lastReconnect >= 1 {
            lastReconnect = now
            listening.removeAll()
            if (try? listener.connect()) != nil {
                stats.reconnects += 1
                for node in receivers.keys.sorted() { listen(node) }
            }
        }
        if now - lastSweep >= 60 {
            lastSweep = now
            _ = try? sender.query("DELETE FROM acro_bus_messages WHERE created_at < now() - interval '5 minutes'")
        }
        for (channel, payload) in queue.take() {
            var text = payload
            if payload.hasPrefix("@"), let id = Int64(payload.dropFirst()) {
                guard let stored = try? sender.query("SELECT payload FROM acro_bus_messages WHERE id = \(id)").first?.decode(String.self) else {
                    stats.dropped += 1
                    continue
                }
                text = stored
            }
            guard let envelope = try? JSONDecoder().decode(SocialEnvelope.self, from: Data(text.utf8)) else {
                stats.dropped += 1
                continue
            }
            guard Self.channel(envelope.to) == channel, let receive = receivers[envelope.to] else {
                stats.dropped += 1
                continue
            }
            stats.received += 1
            receive(envelope)
        }
    }

    public func close() {
        listener.close()
        sender.close()
    }
}

/// Notifications from the event loop, taken on the main actor.
final class NotificationQueue: @unchecked Sendable {
    private let lock = NSLock()
    private var items: [(String, String)] = []

    func append(_ channel: String, _ payload: String) {
        lock.lock()
        items.append((channel, payload))
        lock.unlock()
    }

    func take() -> [(String, String)] {
        lock.lock()
        defer { lock.unlock() }
        let out = items
        items = []
        return out
    }
}
