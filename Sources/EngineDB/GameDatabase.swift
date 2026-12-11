import Foundation
import PostgresNIO

// One PostgreSQL connection, used synchronously from the server's main thread (the gameplay
// stores' protocols are synchronous: a World request commits before it answers). Each call runs on
// PostgresNIO's event loop and the caller waits for it; a transaction is a few round trips (well
// under a millisecond each on a local network). A dropped connection is reopened on the next call.

/// Where the database is: `postgres://user:password@host:5432/database?sslmode=disable|prefer|require`.
public struct GameDatabaseURL: Equatable, Sendable, CustomStringConvertible {
    public enum TLSMode: String, Sendable { case disable, prefer, require }
    public var host: String
    public var port: Int
    public var user: String
    public var password: String?
    public var database: String
    public var tls: TLSMode

    public init(host: String = "127.0.0.1", port: Int = 5432, user: String = "postgres", password: String? = nil, database: String = "postgres",
                tls: TLSMode = .disable) {
        self.host = host
        self.port = port
        self.user = user
        self.password = password
        self.database = database
        self.tls = tls
    }

    public init(_ string: String) throws {
        guard let components = URLComponents(string: string), let scheme = components.scheme, scheme == "postgres" || scheme == "postgresql" else {
            throw GameDatabaseError("a database URL looks like postgres://user:password@host:5432/database, not '\(GameDatabaseURL.redact(string))'")
        }
        self.init()
        host = components.host.flatMap { $0.isEmpty ? nil : $0 } ?? "127.0.0.1"
        port = components.port ?? 5432
        user = components.user.flatMap { $0.removingPercentEncoding } ?? "postgres"
        password = components.password.flatMap { $0.removingPercentEncoding }
        let path = components.path.hasPrefix("/") ? String(components.path.dropFirst()) : components.path
        database = path.isEmpty ? user : path
        if let mode = components.queryItems?.first(where: { $0.name == "sslmode" })?.value {
            guard let parsed = TLSMode(rawValue: mode == "verify-full" ? "require" : mode) else {
                throw GameDatabaseError("sslmode is disable, prefer or require, not '\(mode)'")
            }
            tls = parsed
        }
    }

    /// The URL without its password.
    public var description: String { "postgres://\(user)\(password == nil ? "" : ":***")@\(host):\(port)/\(database)?sslmode=\(tls.rawValue)" }

    static func redact(_ string: String) -> String {
        guard let at = string.range(of: "@"), let scheme = string.range(of: "://"), scheme.upperBound < at.lowerBound,
              let colon = string[scheme.upperBound..<at.lowerBound].firstIndex(of: ":") else { return string }
        return String(string[..<colon]) + ":***" + String(string[at.lowerBound...])
    }
}

public struct GameDatabaseError: Error, Equatable, Sendable, CustomStringConvertible {
    public var message: String
    public init(_ message: String) { self.message = message }
    public var description: String { message }
}

/// A synchronous PostgreSQL connection (reopened when it drops).
public final class GameDatabase: @unchecked Sendable {
    public let url: GameDatabaseURL
    /// How long a connect may take before it fails (seconds).
    public var connectTimeout: Int64 = 3
    private let group: MultiThreadedEventLoopGroup
    private var connection: PostgresConnection?
    private var logger: Logger
    private var nextID = 1
    /// Statements run since start (for tests and health).
    public private(set) var statements = 0

    public init(url: GameDatabaseURL) {
        self.url = url
        group = MultiThreadedEventLoopGroup(numberOfThreads: 1)
        logger = Logger(label: "acro.db")
        logger.logLevel = .critical
    }

    deinit {
        try? connection?.close().wait()
        try? group.syncShutdownGracefully()
    }

    /// Connects now (otherwise the first query does).
    public func connect() throws {
        _ = try open()
    }

    public var isConnected: Bool { connection.map { !$0.isClosed } ?? false }

    private func open() throws -> PostgresConnection {
        if let connection, !connection.isClosed { return connection }
        connection = nil
        var configuration = PostgresConnection.Configuration(host: url.host, port: url.port, username: url.user, password: url.password,
                                                             database: url.database, tls: .disable)
        switch url.tls {
        case .disable: break
        case .prefer: configuration.tls = .prefer(try NIOSSLContext(configuration: .makeClientConfiguration()))
        case .require: configuration.tls = .require(try NIOSSLContext(configuration: .makeClientConfiguration()))
        }
        configuration.options.connectTimeout = .seconds(connectTimeout)
        nextID += 1
        do {
            let opened = try PostgresConnection.connect(on: group.next(), configuration: configuration, id: nextID, logger: logger).wait()
            connection = opened
            return opened
        } catch {
            throw GameDatabaseError("can't connect to \(url): \(Self.describe(error))")
        }
    }

    /// Closes the connection.
    public func close() {
        try? connection?.close().wait()
        connection = nil
    }

    /// Runs `query` and returns its rows.
    @discardableResult
    public func query(_ query: PostgresQuery) throws -> PostgresQueryResult {
        let connection = try open()
        statements += 1
        do {
            return try connection.query(query, logger: logger).wait()
        } catch {
            if connection.isClosed { self.connection = nil }
            throw error
        }
    }

    /// Listens on `channel` (LISTEN/NOTIFY): `handler` gets each notification's payload, on the
    /// connection's event loop thread (queue it for the main actor). Lost when the connection
    /// drops: call again after reconnecting (`isConnected`).
    public func listen(_ channel: String, handler: @escaping @Sendable (String) -> Void) throws {
        precondition(channel.allSatisfy { $0.isLetter || $0.isNumber || $0 == "_" }, "a plain channel name")
        let connection = try open()
        connection.addListener(channel: channel) { _, notification in handler(notification.payload) }
        try query(PostgresQuery(unsafeSQL: "LISTEN \"\(channel)\""))
    }

    /// Runs `body` in a transaction: COMMIT when it returns, ROLLBACK when it throws (the error is rethrown).
    public func transaction<T>(_ body: (GameDatabase) throws -> T) throws -> T {
        try query("BEGIN")
        do {
            let value = try body(self)
            try query("COMMIT")
            return value
        } catch {
            if isConnected { _ = try? query("ROLLBACK") }
            throw error
        }
    }

    /// A readable message for a PostgresNIO error (the server's message and SQLSTATE when it sent one).
    public static func describe(_ error: any Error) -> String {
        if let psql = error as? PSQLError {
            if let server = psql.serverInfo, let message = server[.message] {
                return "\(message) (SQLSTATE \(server[.sqlState] ?? "?"))"
            }
            return "\(psql.code)"
        }
        return "\(error)"
    }

    /// The SQLSTATE of a server error (23505: unique violation).
    public static func sqlState(_ error: any Error) -> String? { (error as? PSQLError)?.serverInfo?[.sqlState] }
}
