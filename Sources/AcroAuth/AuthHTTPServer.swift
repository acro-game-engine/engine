import Foundation
import Engine
import NIOCore
import NIOPosix
import NIOHTTP1
import NIOSSL

// The account service's HTTPS JSON API (docs/Accounts.md "API"), on SwiftNIO with TLS from
// swift-nio-ssl (BoringSSL, built in: no OpenSSL to install). Either it terminates TLS itself
// (`--cert` / `--key`), or it listens on plain HTTP behind a reverse proxy that does (Caddy, nginx,
// a cloud load balancer): then only the proxy's addresses are trusted for X-Forwarded-For, and the
// port must not be reachable from outside. Requests run on a worker queue (password hashing and
// database calls block); answers go back on the connection's event loop.
//
//   POST   /v1/register                {email, password, device?}  -> 201 AcroSession
//   POST   /v1/verify                  {email, code}               -> AcroSession
//   POST   /v1/login                   {email, password, device?}  -> AcroSession
//   POST   /v1/refresh                 {refreshToken}              -> AcroSession (the old refresh token stops working)
//   POST   /v1/logout                  Bearer                      -> 204
//   POST   /v1/verify/resend           Bearer                      -> 204
//   GET    /v1/realms                                              -> [AcroRealm]
//   POST   /v1/realms/heartbeat        signed by the token key     -> 204
//   GET    /v1/characters              Bearer                      -> [AcroCharacter]
//   POST   /v1/characters              Bearer {realmID, name, race, class, appearance} -> 201 AcroCharacter
//   DELETE /v1/characters/<id>         Bearer                      -> 204
//   POST   /v1/characters/<id>/select  Bearer                      -> AcroSelection (a connect token)
//   GET    /healthz                                                -> {"status":"ok"}
// Errors: {"error": code, "message": text, "retryAfter"?: seconds} with the status (and a
// Retry-After header for 429 / 503).

public struct AuthHTTPServerOptions: Sendable {
    public var host = "0.0.0.0"
    public var port = 8443
    /// PEM certificate chain and private key: serve HTTPS. Without them the server speaks plain
    /// HTTP and must sit behind a TLS-terminating proxy (it logs a warning unless the host is loopback).
    public var certificateChainPath: String?
    public var privateKeyPath: String?
    /// Addresses of reverse proxies whose X-Forwarded-For is believed (its last address is the client's).
    public var trustedProxies: Set<String> = []
    /// Origins allowed to call the API from a browser (CORS); "*" allows any (tokens are sent in a
    /// header, never as cookies, so another site can't use a player's session).
    public var allowedOrigins: [String] = ["*"]
    /// Largest request body accepted.
    public var maxBodyBytes = 64 * 1024
    /// Worker threads for requests.
    public var workers = 8

    public init() {}
}

public final class AuthHTTPServer: @unchecked Sendable {
    public let service: AccountService
    public let options: AuthHTTPServerOptions
    private let group: MultiThreadedEventLoopGroup
    private var channel: Channel?
    /// Runs requests, at most `options.workers` at once. An OperationQueue rather than a
    /// concurrent queue plus a semaphore: requests waiting their turn hold no thread (a burst
    /// of blocked GCD workers could exhaust the process's thread pool).
    private let workers: OperationQueue

    public init(service: AccountService, options: AuthHTTPServerOptions) {
        self.service = service
        self.options = options
        group = MultiThreadedEventLoopGroup(numberOfThreads: 2)
        workers = OperationQueue()
        workers.name = "acro.auth.workers"
        workers.maxConcurrentOperationCount = max(1, options.workers)
    }

    /// The bound port (after `start`; useful with port 0).
    public var port: Int? { channel?.localAddress?.port }
    public var isSecure: Bool { options.certificateChainPath != nil }

    /// Binds and starts serving.
    public func start() throws {
        var context: NIOSSLContext?
        if let chain = options.certificateChainPath, let key = options.privateKeyPath {
            let certificates = try NIOSSLCertificate.fromPEMFile(chain).map { NIOSSLCertificateSource.certificate($0) }
            var configuration = TLSConfiguration.makeServerConfiguration(certificateChain: certificates, privateKey: .privateKey(try NIOSSLPrivateKey(file: key, format: .pem)))
            configuration.minimumTLSVersion = .tlsv12
            context = try NIOSSLContext(configuration: configuration)
        } else if options.certificateChainPath != nil || options.privateKeyPath != nil {
            throw AuthError(500, "config", "--cert and --key go together")
        }
        let sslContext = context
        let bootstrap = ServerBootstrap(group: group)
            .serverChannelOption(ChannelOptions.backlog, value: 256)
            .serverChannelOption(ChannelOptions.socketOption(.so_reuseaddr), value: 1)
            .childChannelInitializer { [self] channel in
                channel.eventLoop.makeCompletedFuture {
                    if let sslContext { try channel.pipeline.syncOperations.addHandler(NIOSSLServerHandler(context: sslContext)) }
                    try channel.pipeline.syncOperations.configureHTTPServerPipeline(withErrorHandling: true)
                    try channel.pipeline.syncOperations.addHandler(AuthHTTPHandler(server: self))
                }
            }
            .childChannelOption(ChannelOptions.socketOption(.so_reuseaddr), value: 1)
            .childChannelOption(ChannelOptions.maxMessagesPerRead, value: 4)
        channel = try bootstrap.bind(host: options.host, port: options.port).wait()
        let loopback = options.host == "127.0.0.1" || options.host == "::1" || options.host == "localhost"
        service.log.info("auth.listening", ["host": .string(options.host), "port": .int(port ?? 0), "tls": .bool(sslContext != nil),
                                            "trustedProxies": .int(options.trustedProxies.count)])
        if sslContext == nil && !loopback {
            service.log.warning("auth.plaintext", ["message": .string("serving plain HTTP on a public address: put a TLS-terminating proxy in front (docs/Accounts.md \"TLS\") or pass --cert / --key")])
        }
    }

    /// Stops accepting and closes the listener.
    public func stop() {
        try? channel?.close().wait()
        channel = nil
        try? group.syncShutdownGracefully()
    }

    /// Runs until the listener closes.
    public func wait() throws { try channel?.closeFuture.wait() }

    // MARK: Requests

    struct Request {
        var method: HTTPMethod
        var path: String
        var headers: HTTPHeaders
        var body: [UInt8]
        var ip: String?
    }

    struct Response {
        var status: HTTPResponseStatus
        var body: [UInt8]
        var retryAfter: Int?
        var contentType = "application/json; charset=utf-8"

        static func json<T: Encodable>(_ value: T, status: HTTPResponseStatus = .ok) -> Response {
            let encoder = JSONEncoder()
            encoder.outputFormatting = [.sortedKeys]
            return Response(status: status, body: Array((try? encoder.encode(value)) ?? Data("{}".utf8)))
        }

        static func error(_ error: AuthError) -> Response {
            var response = json(AcroErrorBody(error: error.code, message: error.message, retryAfter: error.retryAfter),
                                status: HTTPResponseStatus(statusCode: error.status))
            response.retryAfter = error.retryAfter
            return response
        }

        static let noContent = Response(status: .noContent, body: [])
    }

    func handle(_ request: Request, on eventLoop: EventLoop, reply: @escaping @Sendable (Response) -> Void) {
        workers.addOperation { [self] in
            let response: Response
            let started = Date().timeIntervalSince1970
            do {
                response = try route(request)
            } catch let error as AuthError {
                if error.status >= 500 { service.log.error("auth.failed", ["path": .string(request.path), "error": .string(error.description)]) }
                response = .error(error)
            } catch {
                service.log.error("auth.failed", ["path": .string(request.path), "error": .string("\(error)")])
                response = .error(AuthError.internalError("unexpected"))
            }
            let route = Self.routeLabel(request)
            service.metrics.inc("acro_auth_requests_total", labels: ["route": route, "status": String(response.status.code)])
            service.metrics.observe("acro_auth_request_seconds", Date().timeIntervalSince1970 - started, labels: ["route": route])
            eventLoop.execute { reply(response) }
        }
    }

    private func decode<T: Decodable>(_ type: T.Type, _ request: Request) throws -> T {
        do {
            return try JSONDecoder().decode(type, from: Data(request.body))
        } catch {
            throw AuthError(400, "bad_request", "The request body isn't the JSON this call takes.")
        }
    }

    private func account(_ request: Request) throws -> AuthenticatedAccount {
        guard let header = request.headers.first(name: "Authorization"), header.lowercased().hasPrefix("bearer ") else { throw AuthError.unauthorized }
        return try service.authenticate(accessToken: String(header.dropFirst(7)).trimmingCharacters(in: .whitespaces))
    }

    func route(_ request: Request) throws -> Response {
        let path = request.path.split(separator: "?", maxSplits: 1).first.map(String.init) ?? request.path
        let parts = path.split(separator: "/").map(String.init)
        let device = request.headers.first(name: "User-Agent").map { String($0.prefix(64)) }
        switch (request.method, parts) {
        case (.GET, ["healthz"]):
            return .json(["status": "ok"])
        case (.GET, ["metrics"]):
            return try metrics(request)
        case (.GET, ["v1", "gm", "whoami"]):
            return .json(try service.staffIdentity(bearer: bearer(request) ?? ""))
        case (.POST, ["v1", "gm", "keys"]):
            let staff = try service.staffIdentity(bearer: bearer(request) ?? "")
            guard staff.keyID == 0 else { throw AuthError(403, "forbidden", "Make keys with a login session, not another key.") }
            let body = try decode(AcroNewAPIKeyRequest.self, request)
            return .json(try service.createAPIKey(accountID: staff.accountID, name: body.name, days: body.days ?? 90), status: .created)
        case (.POST, ["v1", "gm", "bans"]):
            let staff = try staffCaller(request)
            return .json(try service.gmBan(try decode(AcroBanRequest.self, request), by: staff))
        case (.POST, ["v1", "gm", "unban"]):
            let staff = try staffCaller(request)
            let body = try decode(AcroUnbanRequest.self, request)
            return .json(try service.gmUnban(character: body.character, banID: body.banID, by: staff))
        case (.GET, ["v1", "gm", "crashes"]):
            _ = try staffCaller(request)
            let query = Self.query(request.path)
            return .json(try service.crashes(limit: query["limit"].flatMap { Int($0) } ?? 50, app: query["app"]))
        case (.POST, ["v1", "crash"]):
            let id = try service.storeCrash(try decode(AcroCrashReport.self, request), ip: request.ip)
            return .json(["id": id], status: .created)
        case (.POST, ["v1", "telemetry"]):
            let stored = try service.storeTelemetry(try decode(AcroTelemetryBatch.self, request), ip: request.ip)
            return .json(["stored": stored])
        case (.POST, ["v1", "register"]):
            let body = try decode(AcroLoginRequests.Credentials.self, request)
            return .json(try service.register(email: body.email, password: body.password, ip: request.ip, device: body.device ?? device), status: .created)
        case (.POST, ["v1", "verify"]):
            let body = try decode(AcroLoginRequests.Verify.self, request)
            return .json(try service.verify(email: body.email, code: body.code, ip: request.ip, device: device))
        case (.POST, ["v1", "verify", "resend"]):
            try service.resendVerification(account: try account(request))
            return .noContent
        case (.POST, ["v1", "login"]):
            let body = try decode(AcroLoginRequests.Credentials.self, request)
            return .json(try service.login(email: body.email, password: body.password, ip: request.ip, device: body.device ?? device))
        case (.POST, ["v1", "refresh"]):
            let body = try decode(AcroLoginRequests.Refresh.self, request)
            return .json(try service.refresh(refreshToken: body.refreshToken, ip: request.ip, device: device))
        case (.POST, ["v1", "logout"]):
            try service.logout(try account(request))
            return .noContent
        case (.GET, ["v1", "realms"]):
            return .json(try service.realms())
        case (.POST, ["v1", "realms", "heartbeat"]):
            try service.heartbeat(body: request.body, signature: request.headers.first(name: "X-Acro-Signature") ?? "")
            return .noContent
        case (.GET, ["v1", "characters"]):
            return .json(try service.characters(of: try account(request)))
        case (.POST, ["v1", "characters"]):
            let account = try account(request)
            let body = try decode(AcroNewCharacter.self, request)
            return .json(try service.createCharacter(body, for: account, ip: request.ip), status: .created)
        case (.DELETE, let p) where p.count == 3 && p[0] == "v1" && p[1] == "characters":
            guard let id = UInt64(p[2]) else { throw AuthError.notFound }
            try service.deleteCharacter(id: id, for: try account(request), ip: request.ip)
            return .noContent
        case (.POST, let p) where p.count == 4 && p[0] == "v1" && p[1] == "characters" && p[3] == "select":
            guard let id = UInt64(p[2]) else { throw AuthError.notFound }
            return .json(try service.select(characterID: id, for: try account(request), ip: request.ip))
        default:
            throw AuthError(404, "not_found", "No such API call.")
        }
    }

    private func bearer(_ request: Request) -> String? {
        guard let header = request.headers.first(name: "Authorization"), header.lowercased().hasPrefix("bearer ") else { return nil }
        return String(header.dropFirst(7)).trimmingCharacters(in: .whitespaces)
    }

    /// A staff member's bearer credential, or a game server's signed request (docs/LiveOps.md).
    private func staffCaller(_ request: Request) throws -> AcroStaffIdentity {
        let path = request.path
        return try service.staffCaller(bearer: bearer(request), signature: request.headers.first(name: "X-Acro-Signature"),
                                       method: request.method.rawValue, path: path, body: request.body)
    }

    /// `GET /metrics`: from loopback or a private network, or with `Authorization: Bearer $ACRO_METRICS_TOKEN`.
    private func metrics(_ request: Request) throws -> Response {
        let token = ProcessInfo.processInfo.environment["ACRO_METRICS_TOKEN"].flatMap { $0.isEmpty ? nil : $0 }
        let allowed: Bool
        if let token, let given = bearer(request) {
            allowed = AccountService.constantTimeEqual(given, token)
        } else {
            allowed = token == nil && Self.isPrivate(request.ip ?? "")
        }
        guard allowed else { throw AuthError(403, "forbidden", "Metrics are served to private networks (or with ACRO_METRICS_TOKEN).") }
        service.collectDatabaseMetrics()
        return Response(status: .ok, body: Array(service.metrics.render().utf8), contentType: MetricsRegistry.contentType)
    }

    /// Loopback, RFC 1918, link-local, CGNAT and unique-local addresses.
    static func isPrivate(_ ip: String) -> Bool {
        let address = ip.hasPrefix("::ffff:") ? String(ip.dropFirst(7)) : ip
        if address == "::1" || address.lowercased().hasPrefix("fc") || address.lowercased().hasPrefix("fd") || address.lowercased().hasPrefix("fe80") { return true }
        let parts = address.split(separator: ".").compactMap { Int($0) }
        guard parts.count == 4 else { return false }
        switch (parts[0], parts[1]) {
        case (127, _), (10, _), (192, 168), (169, 254): return true
        case (172, 16...31): return true
        case (100, 64...127): return true
        default: return false
        }
    }

    static func query(_ path: String) -> [String: String] {
        guard let q = path.firstIndex(of: "?") else { return [:] }
        var out: [String: String] = [:]
        for pair in path[path.index(after: q)...].split(separator: "&") {
            let kv = pair.split(separator: "=", maxSplits: 1).map(String.init)
            if let key = kv.first?.removingPercentEncoding { out[key] = kv.count > 1 ? kv[1].removingPercentEncoding : "" }
        }
        return out
    }

    /// The route for metrics labels, with ids replaced ("POST /v1/characters/:id/select").
    static func routeLabel(_ request: Request) -> String {
        let path = request.path.split(separator: "?", maxSplits: 1).first.map(String.init) ?? request.path
        let parts = path.split(separator: "/").map { $0.allSatisfy(\.isNumber) ? ":id" : String($0) }
        let known = ["healthz", "metrics", "v1", "register", "verify", "resend", "login", "refresh", "logout", "realms", "heartbeat", "characters", ":id",
                     "select", "gm", "whoami", "keys", "bans", "unban", "crashes", "crash", "telemetry"]
        guard parts.allSatisfy({ known.contains($0) }) else { return "other" }
        return "\(request.method.rawValue) /" + parts.joined(separator: "/")
    }

    /// The client's address: the connection's, or X-Forwarded-For's last hop when the connection is a trusted proxy.
    func clientAddress(remote: String?, headers: HTTPHeaders) -> String? {
        guard let remote else { return nil }
        let normalized = remote.hasPrefix("::ffff:") ? String(remote.dropFirst(7)) : remote
        guard options.trustedProxies.contains(normalized) || options.trustedProxies.contains(remote),
              let forwarded = headers["X-Forwarded-For"].last?.split(separator: ",").last?.trimmingCharacters(in: .whitespaces),
              NetAddress(host: forwarded, port: 0) != nil else { return normalized }
        return forwarded
    }

    /// CORS headers for a browser's `Origin`.
    func corsHeaders(origin: String?) -> [(String, String)] {
        guard let origin else { return [] }
        if options.allowedOrigins.contains("*") { return [("Access-Control-Allow-Origin", "*")] }
        return options.allowedOrigins.contains(origin) ? [("Access-Control-Allow-Origin", origin), ("Vary", "Origin")] : []
    }
}

/// One connection: collects a request (head and body), hands it to the server, writes the answer.
final class AuthHTTPHandler: ChannelInboundHandler, @unchecked Sendable {
    typealias InboundIn = HTTPServerRequestPart
    typealias OutboundOut = HTTPServerResponsePart

    private let server: AuthHTTPServer
    private var head: HTTPRequestHead?
    private var body: [UInt8] = []
    private var tooLarge = false

    init(server: AuthHTTPServer) { self.server = server }

    func channelRead(context: ChannelHandlerContext, data: NIOAny) {
        switch unwrapInboundIn(data) {
        case .head(let requestHead):
            head = requestHead
            body = []
            tooLarge = false
        case .body(var buffer):
            if body.count + buffer.readableBytes > server.options.maxBodyBytes {
                tooLarge = true
            } else if let bytes = buffer.readBytes(length: buffer.readableBytes) {
                body += bytes
            }
        case .end:
            guard let head else { return }
            self.head = nil
            let origin = head.headers.first(name: "Origin")
            let keepAlive = head.isKeepAlive
            let channel = context.channel
            let send: @Sendable (AuthHTTPServer.Response) -> Void = { [server] response in
                AuthHTTPHandler.write(response, to: channel, keepAlive: keepAlive, extra: server.corsHeaders(origin: origin), secure: server.isSecure)
            }
            if head.method == .OPTIONS {
                var response = AuthHTTPServer.Response.noContent
                response.status = .noContent
                AuthHTTPHandler.write(response, to: channel, keepAlive: keepAlive,
                                      extra: server.corsHeaders(origin: origin) + [("Access-Control-Allow-Methods", "GET, POST, DELETE, OPTIONS"),
                                                                                    ("Access-Control-Allow-Headers", "Authorization, Content-Type"),
                                                                                    ("Access-Control-Max-Age", "600")], secure: server.isSecure)
                return
            }
            if tooLarge {
                send(.error(AuthError(413, "too_large", "The request is too large.")))
                return
            }
            let ip = server.clientAddress(remote: channel.remoteAddress?.ipAddress, headers: head.headers)
            let request = AuthHTTPServer.Request(method: head.method, path: head.uri, headers: head.headers, body: body, ip: ip)
            body = []
            server.handle(request, on: context.eventLoop, reply: send)
        }
    }

    static func write(_ response: AuthHTTPServer.Response, to channel: Channel, keepAlive: Bool, extra: [(String, String)], secure: Bool) {
        var headers = HTTPHeaders()
        headers.add(name: "Content-Type", value: response.contentType)
        headers.add(name: "Content-Length", value: "\(response.body.count)")
        headers.add(name: "Cache-Control", value: "no-store")
        headers.add(name: "X-Content-Type-Options", value: "nosniff")
        if secure { headers.add(name: "Strict-Transport-Security", value: "max-age=31536000") }
        if let retry = response.retryAfter { headers.add(name: "Retry-After", value: "\(retry)") }
        headers.add(name: "Connection", value: keepAlive ? "keep-alive" : "close")
        for (name, value) in extra { headers.add(name: name, value: value) }
        let head = HTTPResponseHead(version: .http1_1, status: response.status, headers: headers)
        channel.write(HTTPServerResponsePart.head(head), promise: nil)
        if !response.body.isEmpty {
            var buffer = channel.allocator.buffer(capacity: response.body.count)
            buffer.writeBytes(response.body)
            channel.write(HTTPServerResponsePart.body(.byteBuffer(buffer)), promise: nil)
        }
        channel.writeAndFlush(HTTPServerResponsePart.end(nil)).whenComplete { _ in
            if !keepAlive { channel.close(promise: nil) }
        }
    }
}
