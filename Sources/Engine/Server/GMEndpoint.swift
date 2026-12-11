// Dedicated servers run on macOS and Linux (POSIX sockets).
#if canImport(Darwin) || canImport(Glibc)
import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import EngineCore
import EngineMCP
import EngineNet
import EngineViewport
import EngineKit
import EngineGameUI

// Live operations (ACRO_NEEDS 35, docs/LiveOps.md "The GM endpoint"): the GM tools as a remote MCP
// server (Streamable HTTP, `/mcp`) on a dedicated server or the world service.
//
// Security:
// - Off unless `--gm-port` is given.
// - Binds 127.0.0.1 unless `--gm-host` says otherwise; any other address needs `--gm-cert` /
//   `--gm-key`: TLS is then terminated by a TLS front (EngineDB registers one over swift-nio-ssl)
//   and the MCP transport itself listens on loopback only.
// - Every request needs `Authorization: Bearer <API key>`: a GM API key from the account service
//   (`AcroLoginServer gm key create`), checked there (`GET /v1/gm/whoami`, cached 30 s) and only
//   for moderators and up; or the console key `ACRO_GM_KEY` (64 hex digits, admin; never on the
//   command line). Neither configured: the endpoint refuses to start.
// - 120 tool calls a minute per principal; failed authentications are slowed down; browsers
//   (`Origin`) are refused; keys are never logged.

public struct GMEndpointOptions: Sendable, Equatable {
    /// The port (nil: no endpoint).
    public var port: UInt16?
    /// The address to listen on (127.0.0.1: this machine only).
    public var host = "127.0.0.1"
    /// PEM certificate chain and key: HTTPS (required for any address but loopback).
    public var certificatePath: String?
    public var keyPath: String?
    /// The account service that checks API keys and bans (also `ACRO_LOGIN_URL`).
    public var loginURL: String?
    /// `Host` names accepted (the endpoint's DNS name); empty: any.
    public var allowedHosts: [String] = []
    /// Tool calls per minute per principal.
    public var callsPerMinute = 120

    public init() {}

    /// The environment variable with the console key.
    public static let consoleKeyVariable = "ACRO_GM_KEY"

    public mutating func apply(flag: String, value: () throws -> String) throws -> Bool {
        switch flag {
        case "--gm-port":
            guard let port = UInt16(try value()) else { throw ServerError("--gm-port needs a port") }
            self.port = port
        case "--gm-host": host = try value()
        case "--gm-cert": certificatePath = try value()
        case "--gm-key": keyPath = try value()
        case "--gm-login": loginURL = try value()
        case "--gm-allowed-host": allowedHosts.append(try value())
        default: return false
        }
        return true
    }

    public static let flags: Set<String> = ["--gm-port", "--gm-host", "--gm-cert", "--gm-key", "--gm-login", "--gm-allowed-host"]

    public var isLoopback: Bool { host == "127.0.0.1" || host == "localhost" }
    public var isSecure: Bool { certificatePath != nil && keyPath != nil }

    /// The account service: `loginURL`, else `ACRO_LOGIN_URL`.
    public func resolvedLoginURL(environment: [String: String] = ProcessInfo.processInfo.environment) -> String? {
        if let loginURL, !loginURL.isEmpty { return loginURL }
        if let url = environment["ACRO_LOGIN_URL"], !url.isEmpty { return url }
        return nil
    }
}

/// A TLS front for the GM endpoint: accepts TLS on a public address and forwards the plaintext
/// bytes to the MCP transport on loopback.
public protocol LiveOpsTLSFront: AnyObject {
    var port: Int { get }
    func close()
}

@MainActor
public enum LiveOpsTLS {
    /// Opens a TLS front (EngineDB registers one over swift-nio-ssl): host, port, certificate chain,
    /// key, the loopback port to forward to, a log.
    public static var frontOpener: ((_ host: String, _ port: Int, _ certificate: String, _ key: String, _ backendPort: Int, _ log: ServerLog) throws
                                     -> any LiveOpsTLSFront)?
}

/// Checks GM API keys (connection threads; see the notes at the top of this file).
public final class GMAuthenticator: @unchecked Sendable {
    public let loginURL: String?
    private let consoleKey: String?
    private let lock = NSLock()
    private var cache: [String: (principal: MCPPrincipal?, until: Double)] = [:]
    private var failures: [Double] = []
    public private(set) var accepted = 0
    public private(set) var refused = 0

    public init(loginURL: String?, consoleKey: String?) {
        self.loginURL = loginURL
        self.consoleKey = consoleKey.flatMap { $0.count >= 32 ? $0 : nil }
    }

    public var isConfigured: Bool { loginURL != nil || consoleKey != nil }

    public func authenticate(_ authorization: String) -> MCPPrincipal? {
        let parts = authorization.split(separator: " ", maxSplits: 1)
        guard parts.count == 2, parts[0].lowercased() == "bearer" else { return count(nil) }
        let key = parts[1].trimmingCharacters(in: .whitespaces)
        guard key.count >= 16, key.count <= 128 else { return count(nil) }
        let now = Date().timeIntervalSince1970
        if let consoleKey, Self.constantTimeEqual(key, consoleKey) {
            return count(MCPPrincipal(id: "console", name: "console", role: AcroRole.admin.rawValue, credential: "console"))
        }
        if let cached = lock.withLock({ cache[key] }), cached.until > now { return count(cached.principal) }
        guard let loginURL else { return count(nil) }
        // 30 failures a minute pause new lookups at the login server (keys are 256 bits; this only
        // slows noise and spares the login server). The console key and keys verified in the last
        // 30 s are checked above, so a flood of bad keys can't lock out a GM who is working.
        let tooMany = lock.withLock { () -> Bool in
            failures = failures.filter { now - $0 < 60 }
            return failures.count >= 30
        }
        if tooMany { return count(nil) }
        let principal = Self.whoami(loginURL: loginURL, key: key)
        lock.withLock {
            if cache.count > 1000 { cache = cache.filter { $0.value.until > now } }
            cache[key] = (principal, now + (principal == nil ? 10 : 30))
        }
        return count(principal)
    }

    private func count(_ principal: MCPPrincipal?) -> MCPPrincipal? {
        lock.withLock {
            if principal == nil {
                refused += 1
                failures.append(Date().timeIntervalSince1970)
            } else {
                accepted += 1
            }
        }
        return principal
    }

    /// `GET /v1/gm/whoami` with the key: its account and role, or nil (unknown, revoked, expired, or a player).
    static func whoami(loginURL: String, key: String) -> MCPPrincipal? {
        let base = loginURL.hasSuffix("/") ? String(loginURL.dropLast()) : loginURL
        guard let url = URL(string: base + "/v1/gm/whoami") else { return nil }
        var request = URLRequest(url: url)
        request.timeoutInterval = 4
        request.setValue("Bearer \(key)", forHTTPHeaderField: "Authorization")
        let box = LiveOpsBox<AcroStaffIdentity>()
        let done = DispatchSemaphore(value: 0)
        URLSession.shared.dataTask(with: request) { data, response, _ in
            if (response as? HTTPURLResponse)?.statusCode == 200, let data, let identity = try? JSONDecoder().decode(AcroStaffIdentity.self, from: data) {
                box.set(identity)
            }
            done.signal()
        }.resume()
        _ = done.wait(timeout: .now() + 5)
        guard let identity = box.value, identity.role.isStaff else { return nil }
        return MCPPrincipal(id: String(identity.accountID), name: identity.email, role: identity.role.rawValue, credential: "key \(identity.keyID)")
    }

    static func constantTimeEqual(_ a: String, _ b: String) -> Bool {
        let x = Array(a.utf8), y = Array(b.utf8)
        guard x.count == y.count else { return false }
        return zip(x, y).reduce(0) { $0 | ($1.0 ^ $1.1) } == 0
    }
}

/// A value set on another thread.
public final class LiveOpsBox<Value>: @unchecked Sendable {
    private let lock = NSLock()
    private var stored: Value?
    public init() {}
    public func set(_ value: Value) { lock.withLock { stored = value } }
    public var value: Value? { lock.withLock { stored } }
}

/// The GM tools as MCP tools, run through `run` (a `GMService`, or the world service's router).
@MainActor
public final class GMToolProvider: MCPToolProvider {
    public let run: @MainActor (String, JSON, GMActor) -> GMOutcome
    public var callsPerMinute: Int
    private var calls: [String: [Double]] = [:]

    public init(callsPerMinute: Int = 120, run: @escaping @MainActor (String, JSON, GMActor) -> GMOutcome) {
        self.run = run
        self.callsPerMinute = callsPerMinute
    }

    public var tools: [MCPTool] { GMTools.all.map(\.mcpTool) }

    public func callTool(_ name: String, arguments: JSON, context: MCPCallContext) -> MCPToolOutcome {
        guard let principal = context.session.principal, let actor = GMActor(principal: principal) else {
            return .result(.error("this session isn't authenticated"))
        }
        let now = Date().timeIntervalSince1970
        var recent = (calls[principal.id] ?? []).filter { now - $0 < 60 }
        guard recent.count < callsPerMinute else { return .result(.error("rate limited: \(callsPerMinute) GM calls a minute")) }
        recent.append(now)
        calls[principal.id] = recent
        switch run(name, arguments, actor) {
        case .done(let result): return .result(result.mcpResult)
        case .pending(let poll): return .pending { _ in poll()?.mcpResult }
        }
    }
}

/// The remote MCP endpoint (see the notes at the top of this file).
@MainActor
public final class GMEndpoint {
    public let mcp: MCPServer
    public let provider: GMToolProvider
    public let authenticator: GMAuthenticator
    private let transport: MCPHTTPTransport
    private let front: (any LiveOpsTLSFront)?
    public let options: GMEndpointOptions

    /// The URL GM clients use (`claude mcp add --transport http acro-gm <url> --header "Authorization: Bearer <key>"`).
    public var url: String {
        let host = options.isLoopback ? "127.0.0.1" : options.host
        if let front { return "https://\(host):\(front.port)/mcp" }
        return "http://\(host):\(transport.port)/mcp"
    }

    public var port: Int { front?.port ?? Int(transport.port) }

    /// Starts the endpoint; refuses an insecure or unauthenticated configuration.
    public static func start(options: GMEndpointOptions, name: String, log: ServerLog,
                             environment: [String: String] = ProcessInfo.processInfo.environment,
                             run: @escaping @MainActor (String, JSON, GMActor) -> GMOutcome) throws -> GMEndpoint {
        guard let port = options.port else { throw ServerError("the GM endpoint needs --gm-port") }
        if options.certificatePath != nil || options.keyPath != nil, !options.isSecure { throw ServerError("--gm-cert and --gm-key go together") }
        if !options.isLoopback && !options.isSecure {
            throw ServerError("the GM endpoint only listens on \(options.host) with TLS (--gm-cert / --gm-key); without them it stays on 127.0.0.1")
        }
        let consoleKey = environment[GMEndpointOptions.consoleKeyVariable].flatMap { $0.isEmpty ? nil : $0 }
        if let consoleKey, consoleKey.count < 32 { throw ServerError("\(GMEndpointOptions.consoleKeyVariable) must be at least 32 characters (openssl rand -hex 32)") }
        let authenticator = GMAuthenticator(loginURL: options.resolvedLoginURL(environment: environment), consoleKey: consoleKey)
        guard authenticator.isConfigured else {
            throw ServerError("the GM endpoint needs a way to check keys: --gm-login <account service URL> (GM API keys) or \(GMEndpointOptions.consoleKeyVariable)")
        }
        let mcp = MCPServer(info: .init(name: "acro-gm", title: "Acro GM tools (\(name))", version: EngineVersion.current),
                            instructions: "Game master tools for a live Acro realm. Every action is checked against your role and written to the audit log (gm.audit).")
        mcp.log = { message in log.info("gm.mcp", ["message": .string(message)]) }
        let provider = GMToolProvider(callsPerMinute: options.callsPerMinute, run: run)
        mcp.tools = provider
        let access = MCPHTTPAccess(host: options.isSecure ? "127.0.0.1" : (options.isLoopback ? "127.0.0.1" : options.host),
                                   allowedHosts: Set(options.allowedHosts)) { authorization in authenticator.authenticate(authorization) }
        let transport = try MCPHTTPTransport.start(inbox: mcp.inbox, port: options.isSecure ? 0 : port, access: access)
        transport.log = { message in log.info("gm.http", ["message": .string(message)]) }
        var front: (any LiveOpsTLSFront)?
        if options.isSecure, let certificate = options.certificatePath, let key = options.keyPath {
            guard let opener = LiveOpsTLS.frontOpener else {
                transport.stop()
                throw ServerError("TLS for the GM endpoint needs a server built with EngineDB (GameRunner, an exported server)")
            }
            do {
                front = try opener(options.host, Int(port), certificate, key, Int(transport.port), log)
            } catch {
                transport.stop()
                throw error
            }
        }
        let endpoint = GMEndpoint(mcp: mcp, provider: provider, authenticator: authenticator, transport: transport, front: front, options: options)
        log.info("gm.listening", ["url": .string(endpoint.url), "tls": .bool(front != nil), "keys": .string(authenticator.loginURL != nil ? "account service" : "console")])
        return endpoint
    }

    private init(mcp: MCPServer, provider: GMToolProvider, authenticator: GMAuthenticator, transport: MCPHTTPTransport, front: (any LiveOpsTLSFront)?,
                 options: GMEndpointOptions) {
        self.mcp = mcp
        self.provider = provider
        self.authenticator = authenticator
        self.transport = transport
        self.front = front
        self.options = options
    }

    /// Runs queued requests. Call once per tick.
    public func pump() { mcp.pump() }

    public func close() {
        front?.close()
        transport.stop()
    }
}
#endif
