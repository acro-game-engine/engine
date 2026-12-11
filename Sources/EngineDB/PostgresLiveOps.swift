import Foundation
import Engine
import PostgresNIO
import NIOCore
import NIOPosix
import NIOSSL

// Live operations in PostgreSQL (ACRO_NEEDS 35, docs/LiveOps.md): the GM audit log
// (`acro_gm_audit`, append-only by trigger) and the item history (`acro_item_history`), on a
// connection of their own; and the GM endpoint's TLS front over swift-nio-ssl.

public final class PostgresLiveOpsStore: GMAuditStore, ItemHistoryStore, @unchecked Sendable {
    public let db: GameDatabase
    private let lock = NSLock()

    /// Connects to `url` and applies pending gameplay migrations (the tables are migration 4).
    public init(url: String) throws {
        db = GameDatabase(url: try GameDatabaseURL(url))
        try db.connect()
        try GameDatabaseMigrations.migrate(db)
    }

    private func locked<T>(_ body: () throws -> T) throws -> T {
        lock.lock()
        defer { lock.unlock() }
        if !db.isConnected { try db.connect() }
        return try body()
    }

    public func append(_ e: GMAuditEntry) throws -> Int64 {
        try locked {
            try db.query("""
                INSERT INTO acro_gm_audit (at, actor, actor_name, role, credential, via, action, target, zone, arguments, before, after, result, message)
                VALUES (to_timestamp(\(e.at)), \(e.actor), \(e.actorName), \(e.role), \(e.credential), \(e.via), \(e.action), \(e.target), \(e.zone),
                        \(e.arguments)::jsonb, \(e.before)::jsonb, \(e.after)::jsonb, \(e.result), \(e.message))
                RETURNING id
                """).first?.decode(Int64.self) ?? 0
        }
    }

    public func query(_ q: GMAuditQuery) throws -> [GMAuditEntry] {
        let actor = q.actor.flatMap { $0.isEmpty ? nil : $0 }
        let target = q.target.flatMap { $0.isEmpty ? nil : $0.lowercased() }
        let action = q.action.flatMap { $0.isEmpty ? nil : ($0.hasPrefix("gm.") ? $0 : "gm." + $0) }
        let since = q.since ?? 0
        return try locked {
            try db.query("""
                SELECT id, extract(epoch FROM at)::float8, actor, actor_name, role, credential, via, action, target, zone, arguments::text,
                       before::text, after::text, result, message
                FROM acro_gm_audit
                WHERE (\(actor)::text IS NULL OR actor = \(actor) OR lower(actor_name) = lower(\(actor)))
                  AND (\(target)::text IS NULL OR lower(target) = \(target))
                  AND (\(action)::text IS NULL OR action = \(action))
                  AND at >= to_timestamp(\(since))
                ORDER BY id DESC LIMIT \(Int64(max(1, min(q.limit, 1000))))
                """).map { row in
                    let c = try row.decode((Int64, Double, String, String, String, String, String, String, String, String, String, String?, String?, String,
                                            String).self)
                    return GMAuditEntry(id: c.0, at: c.1, actor: c.2, actorName: c.3, role: c.4, credential: c.5, via: c.6, action: c.7, target: c.8,
                                        zone: c.9, arguments: c.10, before: c.11, after: c.12, result: c.13, message: c.14)
                }
        }
    }

    public func record(_ e: ItemHistoryEntry) throws -> Int64 {
        let properties = String(decoding: (try? JSONEncoder().encode(e.properties)) ?? Data("{}".utf8), as: UTF8.self)
        return try locked {
            try db.query("""
                INSERT INTO acro_item_history (at, owner, item, count, durability, properties, instance, reason)
                VALUES (to_timestamp(\(e.at)), \(e.owner), \(e.item), \(Int32(clamping: e.count)), \(Int32(clamping: e.durability)), \(properties)::jsonb,
                        \(Int64(bitPattern: e.instance)), \(e.reason))
                RETURNING id
                """).first?.decode(Int64.self) ?? 0
        }
    }

    private static let historyColumns = """
        id, extract(epoch FROM at)::float8, owner, item, count, durability, properties::text, instance, reason,
        extract(epoch FROM restored_at)::float8, restored_by
        """

    private static func history(_ row: PostgresRow) throws -> ItemHistoryEntry {
        let c = try row.decode((Int64, Double, String, String, Int32, Int32, String, Int64, String, Double?, String?).self)
        let properties = (try? JSONDecoder().decode([String: String].self, from: Data(c.6.utf8))) ?? [:]
        return ItemHistoryEntry(id: c.0, at: c.1, owner: c.2, item: c.3, count: Int(c.4), durability: Int(c.5), properties: properties,
                                instance: UInt64(bitPattern: c.7), reason: c.8, restoredAt: c.9, restoredBy: c.10)
    }

    public func list(owner: String, limit: Int) throws -> [ItemHistoryEntry] {
        try locked {
            try db.query("""
                SELECT \(unescaped: Self.historyColumns) FROM acro_item_history WHERE owner = \(owner) ORDER BY id DESC LIMIT \(Int64(max(1, min(limit, 1000))))
                """).map(Self.history)
        }
    }

    public func entry(id: Int64) throws -> ItemHistoryEntry? {
        try locked {
            try db.query("SELECT \(unescaped: Self.historyColumns) FROM acro_item_history WHERE id = \(id)").first.map(Self.history)
        }
    }

    public func markRestored(id: Int64, by: String) throws -> Bool {
        try locked {
            try db.query("""
                UPDATE acro_item_history SET restored_at = now(), restored_by = \(by) WHERE id = \(id) AND restored_at IS NULL RETURNING id
                """).first != nil
        }
    }

    public func clearRestored(id: Int64) throws {
        try locked {
            _ = try db.query("UPDATE acro_item_history SET restored_at = NULL, restored_by = NULL WHERE id = \(id)")
        }
    }
}

// MARK: The GM endpoint's TLS front

/// Accepts TLS on a public address and forwards the plaintext to the GM endpoint's MCP transport on
/// loopback, byte for byte (`LiveOpsTLS.frontOpener`). At most 16 connections per address at once
/// and 600 new ones a minute per address (a client without keep-alive opens one per request).
public final class NIOLiveOpsTLSFront: LiveOpsTLSFront, @unchecked Sendable {
    private let group = MultiThreadedEventLoopGroup(numberOfThreads: 1)
    private var channel: Channel?
    public private(set) var port: Int = 0
    let limits = ConnectionLimits()

    public init(host: String, port: Int, certificate: String, key: String, backendPort: Int, log: ServerLog) throws {
        let chain = try NIOSSLCertificate.fromPEMFile(certificate).map { NIOSSLCertificateSource.certificate($0) }
        var configuration = TLSConfiguration.makeServerConfiguration(certificateChain: chain, privateKey: .privateKey(try NIOSSLPrivateKey(file: key, format: .pem)))
        configuration.minimumTLSVersion = .tlsv12
        let context = try NIOSSLContext(configuration: configuration)
        let group = self.group
        let limits = self.limits
        let bootstrap = ServerBootstrap(group: group)
            .serverChannelOption(ChannelOptions.backlog, value: 64)
            .serverChannelOption(ChannelOptions.socketOption(.so_reuseaddr), value: 1)
            .childChannelInitializer { inbound in
                let peer = inbound.remoteAddress?.ipAddress ?? "?"
                guard limits.open(peer) else {
                    log.warning("gm.tlsRefused", ["peer": .string(peer), "reason": .string("too many connections")])
                    return inbound.close()
                }
                inbound.closeFuture.whenComplete { _ in limits.close(peer) }
                return inbound.eventLoop.makeCompletedFuture {
                    try inbound.pipeline.syncOperations.addHandler(NIOSSLServerHandler(context: context))
                }.flatMap {
                    ClientBootstrap(group: inbound.eventLoop).connect(host: "127.0.0.1", port: backendPort).flatMap { outbound in
                        let (a, b) = GlueHandler.pair()
                        return inbound.pipeline.addHandler(a).and(outbound.pipeline.addHandler(b)).map { _ in }
                    }
                }
            }
        let bound = try bootstrap.bind(host: host, port: port).wait()
        channel = bound
        self.port = bound.localAddress?.port ?? port
    }

    public func close() {
        try? channel?.close().wait()
        channel = nil
        try? group.syncShutdownGracefully()
    }

    /// Per-address connection counts.
    final class ConnectionLimits: @unchecked Sendable {
        private let lock = NSLock()
        private var open: [String: Int] = [:]
        private var recent: [String: [Double]] = [:]

        func open(_ peer: String) -> Bool {
            lock.lock()
            defer { lock.unlock() }
            let now = Date().timeIntervalSince1970
            let times = (recent[peer] ?? []).filter { now - $0 < 60 }
            guard (open[peer] ?? 0) < 16, times.count < 600 else { return false }
            recent[peer] = times + [now]
            open[peer, default: 0] += 1
            if recent.count > 10_000 { recent = recent.filter { !$0.value.isEmpty && now - $0.value.last! < 60 } }
            return true
        }

        func close(_ peer: String) {
            lock.lock()
            defer { lock.unlock() }
            open[peer] = max(0, (open[peer] ?? 1) - 1)
            if open[peer] == 0 { open[peer] = nil }
        }
    }
}

/// Two handlers that pass bytes between two channels (SwiftNIO's "glue" pattern), closing both
/// when either closes.
final class GlueHandler: ChannelDuplexHandler, @unchecked Sendable {
    typealias InboundIn = NIOAny
    typealias OutboundIn = NIOAny
    typealias OutboundOut = NIOAny

    private var partner: GlueHandler?
    private var context: ChannelHandlerContext?
    private var pendingRead = false

    static func pair() -> (GlueHandler, GlueHandler) {
        let a = GlueHandler(), b = GlueHandler()
        a.partner = b
        b.partner = a
        return (a, b)
    }

    func handlerAdded(context: ChannelHandlerContext) {
        self.context = context
        partner?.partnerBecameWritable()
    }

    func handlerRemoved(context: ChannelHandlerContext) {
        self.context = nil
        partner = nil
    }

    private func partnerWrite(_ data: NIOAny) { context?.write(data, promise: nil) }
    private func partnerFlush() { context?.flush() }
    private func partnerClose() { context?.close(promise: nil) }
    private var partnerWritable: Bool { context?.channel.isWritable ?? false }
    private func partnerBecameWritable() {
        if pendingRead {
            pendingRead = false
            context?.read()
        }
    }

    func channelRead(context: ChannelHandlerContext, data: NIOAny) { partner?.partnerWrite(data) }
    func channelReadComplete(context: ChannelHandlerContext) { partner?.partnerFlush() }
    func channelInactive(context: ChannelHandlerContext) { partner?.partnerClose() }
    func errorCaught(context: ChannelHandlerContext, error: Error) { context.close(promise: nil) }

    func channelWritabilityChanged(context: ChannelHandlerContext) {
        if context.channel.isWritable { partner?.partnerBecameWritable() }
    }

    func read(context: ChannelHandlerContext) {
        if let partner, partner.partnerWritable { context.read() } else { pendingRead = true }
    }
}
