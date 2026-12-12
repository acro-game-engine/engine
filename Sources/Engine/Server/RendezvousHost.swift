// The rendezvous server runs on macOS and Linux, like DedicatedServer (POSIX: signals, the health endpoint).
#if canImport(Darwin) || canImport(Glibc)
#if canImport(Darwin)
import Darwin
#else
import Glibc
#endif
import Foundation
import EngineCore
import EngineNet
import EngineKit

// The self-hostable rendezvous and relay server as a process (Roadmap 8B, docs/Server.md
// "Rendezvous and relay server"): a `RendezvousServer` (lobbies, NAT punch-through introductions,
// the relay) polled in a loop, with the dedicated server's health endpoint (`GET /healthz`),
// structured logs and graceful shutdown on SIGTERM / SIGINT. `GameRunner rendezvous` runs it:
//
//   GameRunner rendezvous [--host ::] [--port 7790] [--health-port 8091 | --no-health]
//                         [--log text|json] [--relay-rate <bytes/s>] [--duration <s>]
//
// It needs no game module, scene or GPU. One process serves many games' lobbies (a lobby is
// found by its code only).

/// How a `RendezvousHost` runs (`apply(flag:value:)` reads the command line).
public struct RendezvousHostOptions: Equatable, Sendable {
    public var host = "::"
    public var port: UInt16 = 7790
    public var healthHost = "0.0.0.0"
    /// nil: no health endpoint.
    public var healthPort: UInt16? = 8091
    public var logFormat: ServerLogFormat = .json
    /// Relayed bytes per second per player.
    public var relayBytesPerSecond: Double = 512 * 1024
    /// Seconds without a datagram before a lobby member is dropped (and a host migrates).
    public var memberTimeout: Double = 6
    /// Seconds between `rendezvous.stats` log lines (0: none).
    public var statsInterval: Double = 60
    /// Stop after this many seconds (tests, soak runs).
    public var duration: Double?

    public init() {}

    /// Applies one command-line flag; false when it isn't one of these. Throws for a bad value.
    public mutating func apply(flag: String, value: () throws -> String) throws -> Bool {
        func number(_ text: String) throws -> Double {
            guard let number = Double(text), number >= 0 else { throw ServerError("\(flag) needs a number") }
            return number
        }
        func parsePort(_ text: String) throws -> UInt16 {
            guard let port = UInt16(text) else { throw ServerError("\(flag) needs a port number") }
            return port
        }
        switch flag {
        case "--host": host = try value()
        case "--port": port = try parsePort(value())
        case "--health-host": healthHost = try value()
        case "--health-port": healthPort = try parsePort(value())
        case "--no-health": healthPort = nil
        case "--log":
            guard let format = ServerLogFormat(rawValue: try value()) else { throw ServerError("--log needs text or json") }
            logFormat = format
        case "--relay-rate": relayBytesPerSecond = try number(value())
        case "--member-timeout": memberTimeout = max(try number(value()), 1)
        case "--stats-interval": statsInterval = try number(value())
        case "--duration": duration = try number(value())
        default: return false
        }
        return true
    }
}

/// What the rendezvous server's `GET /healthz` answers.
public struct RendezvousHealth: Codable, Equatable, Sendable {
    /// "ok", or "stopping" (HTTP 503).
    public var status: String
    public var version: String
    public var uptimeSeconds: Double
    public var port: UInt16
    public var registrations: Int
    public var lobbies: Int
    public var lobbyMembers: Int
    public var hostMigrations: Int
    public var introductions: Int
    public var relayedPackets: Int
    public var relayedBytes: Int
    public var relayDropped: Int
}

/// Runs a `RendezvousServer` as a process (see the notes at the top of RendezvousHost.swift).
@MainActor
public final class RendezvousHost {
    public let options: RendezvousHostOptions
    public let server: RendezvousServer
    public let log: ServerLog
    public private(set) var healthEndpoint: ServerHealthEndpoint?
    private var start = 0.0
    private var lastStats = 0.0
    private var stopReason: String?

    public init(options: RendezvousHostOptions = RendezvousHostOptions(), log: ServerLog? = nil) throws {
        self.options = options
        self.log = log ?? ServerLog(format: options.logFormat)
        let transport: UDPTransport
        do {
            transport = options.host == "::" ? try UDPTransport.dualStack(port: options.port) : try UDPTransport(host: options.host, port: options.port)
        } catch {
            throw ServerError("rendezvous: can't bind UDP \(options.host):\(options.port) (\(error))")
        }
        var serverOptions = RendezvousServer.Options()
        serverOptions.relayBytesPerSecond = options.relayBytesPerSecond
        var lobbyOptions = LobbyServer.Options()
        lobbyOptions.memberTimeout = options.memberTimeout
        server = RendezvousServer(transport: transport, options: serverOptions, lobbyOptions: lobbyOptions)
        if let port = options.healthPort { healthEndpoint = try ServerHealthEndpoint(host: options.healthHost, port: port) }
        start = DedicatedServer.monotonic()
        lastStats = start
    }

    /// The UDP port (the one bound, after port 0).
    public var port: UInt16 { server.port }

    /// One pass: datagrams, timeouts, health checks.
    public func step() {
        let now = DedicatedServer.monotonic()
        server.poll(now: now)
        healthEndpoint?.poll(now: now) { method, path in response(method: method, path: path) }
        if options.statsInterval > 0, now - lastStats >= options.statsInterval {
            lastStats = now
            let stats = server.stats
            log.info("rendezvous.stats", ["registrations": .int(stats.registrations), "lobbies": .int(stats.lobbies),
                                          "members": .int(stats.lobbyMembers), "relayedPackets": .int(stats.relayedPackets),
                                          "relayedBytes": .int(stats.relayedBytes), "relayDropped": .int(stats.relayDropped)])
        }
    }

    public func health() -> RendezvousHealth {
        let stats = server.stats
        return RendezvousHealth(status: stopReason == nil ? "ok" : "stopping", version: EngineVersion.current,
                                uptimeSeconds: (DedicatedServer.monotonic() - start).rounded(toPlaces: 1), port: port,
                                registrations: stats.registrations, lobbies: stats.lobbies, lobbyMembers: stats.lobbyMembers,
                                hostMigrations: stats.hostMigrations, introductions: stats.introductions,
                                relayedPackets: stats.relayedPackets, relayedBytes: stats.relayedBytes, relayDropped: stats.relayDropped)
    }

    /// The health endpoint's answer to `method path`.
    public func response(method: String, path: String) -> ServerHealthEndpoint.Response {
        guard method == "GET" || method == "HEAD" else { return .init(status: 405, body: "{\"error\":\"GET only\"}") }
        switch path {
        case "/healthz", "/health", "/":
            let health = self.health()
            let encoder = JSONEncoder()
            encoder.outputFormatting = [.sortedKeys, .withoutEscapingSlashes]
            let body = (try? encoder.encode(health)).map { String(decoding: $0, as: UTF8.self) } ?? "{}"
            return .init(status: health.status == "ok" ? 200 : 503, body: body)
        default:
            return .init(status: 404, body: "{\"error\":\"not found\",\"endpoints\":[\"/healthz\"]}")
        }
    }

    /// Serves until a signal, `requestStop` or `options.duration`. Polls about every millisecond
    /// (relayed traffic shouldn't wait for a tick). Returns the exit status.
    public func run() -> Int32 {
        ServerSignals.install()
        var fields: [(String, ServerLogValue)] = [("version", .string(EngineVersion.current)), ("host", .string(options.host)),
                                                  ("port", .int(Int(port)))]
        if let health = healthEndpoint { fields.append(("healthPort", .int(Int(health.port)))) }
        log.log(.info, "rendezvous.started", fields)
        while stopReason == nil {
            if let signal = ServerSignals.take() { requestStop(reason: signal); break }
            if let duration = options.duration, DedicatedServer.monotonic() - start >= duration { requestStop(reason: "duration elapsed"); break }
            step()
            usleep(1000)
        }
        healthEndpoint?.poll(now: DedicatedServer.monotonic()) { method, path in response(method: method, path: path) }
        let stats = server.stats
        log.info("rendezvous.stopped", ["reason": .string(stopReason ?? "shutdown"), "lobbies": .int(stats.lobbies),
                                        "relayedPackets": .int(stats.relayedPackets)])
        healthEndpoint?.close()
        return 0
    }

    public func requestStop(reason: String) {
        if stopReason == nil { stopReason = reason }
    }
}
#endif
