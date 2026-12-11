#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineScene

// The client of the account service (ACRO_NEEDS 15, docs/Accounts.md): register, log in, list,
// create, delete and select characters, the last returning a connect token for the realm's game
// server. Native and web clients use the same API; requests go through `AcroHTTP.standard`
// (URLSession, the engine's sockets with NetTLS, or the browser's fetch). No cryptography runs
// here, so web builds have it too.
//
// Two ways to call it:
// - with a completion, from a game loop: the answer is queued and delivered by `poll()`, which
//   the game calls once a frame (on every platform, so the UI code is the same in a browser);
// - `async` (native only): `let session = try await client.login(email:password:)`.
//
// The session's refresh token can be remembered on the device (`AcroLoginSessionStore`: a file
// in the game's user data folder; IndexedDB-backed in browsers), so the next start logs in
// without the password. Tokens are never logged.

public enum AcroLoginError: Error, Equatable, Sendable, CustomStringConvertible {
    case badURL(String)
    case badRequest(String)
    /// The service couldn't be reached or the connection broke.
    case network(String)
    /// The service answered with an error (`code`: "invalid_credentials", "rate_limited", "banned", ...).
    case service(status: Int, code: String, message: String, retryAfter: Int?)
    /// The answer wasn't what the API promises.
    case malformed(String)
    /// The call needs a session (log in first).
    case notLoggedIn

    public var description: String {
        switch self {
        case .badURL(let url): "'\(url)' isn't an http:// or https:// URL"
        case .badRequest(let why): why
        case .network(let why): "Can't reach the login service: \(why)"
        case .service(_, _, let message, _): message
        case .malformed(let why): "Unexpected answer from the login service: \(why)"
        case .notLoggedIn: "Not logged in"
        }
    }

    /// The service's error code, if it answered with one.
    public var code: String? {
        if case .service(_, let code, _, _) = self { return code }
        return nil
    }
}

/// The login client. See the notes at the top of AcroLoginClient.swift.
@MainActor
public final class AcroLoginClient {
    /// The service's base URL ("https://login.example.com"; the API is under /v1).
    public let baseURL: String
    public let transport: any AcroHTTPTransport
    /// The current session (after register, login or refresh).
    public private(set) var session: AcroSession?
    /// Where the session's refresh token is remembered (nil: not remembered).
    public var store: AcroLoginSessionStore?
    /// A name for this device, sent with logins.
    public var deviceName: String?

    private let inbox = AcroLoginInbox()

    public init(baseURL: String, transport: (any AcroHTTPTransport)? = nil, store: AcroLoginSessionStore? = nil) {
        var base = baseURL
        while base.hasSuffix("/") { base.removeLast() }
        self.baseURL = base
        self.transport = transport ?? AcroHTTP.standard()
        self.store = store
    }

    /// Delivers the answers that arrived since the last call (completions run here). Call once a frame.
    public func poll() {
        for delivery in inbox.take() { delivery() }
    }

    /// Whether requests are waiting for answers.
    public var isBusy: Bool { inbox.outstanding > 0 }

    // MARK: Calls with completions (delivered by poll)

    public func register(email: String, password: String, completion: @escaping @MainActor (Result<AcroSession, AcroLoginError>) -> Void) {
        call("POST", "/v1/register", body: AcroLoginRequests.Credentials(email: email, password: password, device: deviceName), auth: false) {
            [weak self] (result: Result<AcroSession, AcroLoginError>) in
            if case .success(let session) = result { self?.adopt(session) }
            completion(result)
        }
    }

    public func login(email: String, password: String, completion: @escaping @MainActor (Result<AcroSession, AcroLoginError>) -> Void) {
        call("POST", "/v1/login", body: AcroLoginRequests.Credentials(email: email, password: password, device: deviceName), auth: false) {
            [weak self] (result: Result<AcroSession, AcroLoginError>) in
            if case .success(let session) = result { self?.adopt(session) }
            completion(result)
        }
    }

    /// Logs in again with a refresh token (the remembered one when nil). A refresh token works once:
    /// the answer carries the next one.
    public func refresh(token: String? = nil, completion: @escaping @MainActor (Result<AcroSession, AcroLoginError>) -> Void) {
        guard let refreshToken = token ?? session?.refreshToken ?? store?.load(service: baseURL)?.refreshToken else {
            completion(.failure(.notLoggedIn))
            return
        }
        call("POST", "/v1/refresh", body: AcroLoginRequests.Refresh(refreshToken: refreshToken), auth: false) {
            [weak self] (result: Result<AcroSession, AcroLoginError>) in
            switch result {
            case .success(let session): self?.adopt(session)
            case .failure(let error) where error.code != nil:
                // The service refused it (expired, revoked, reused): forget it.
                self?.forget()
            case .failure: break
            }
            completion(result)
        }
    }

    public func verify(email: String, code: String, completion: @escaping @MainActor (Result<Void, AcroLoginError>) -> Void) {
        call("POST", "/v1/verify", body: AcroLoginRequests.Verify(email: email, code: code), auth: false) {
            [weak self] (result: Result<AcroSession, AcroLoginError>) in
            if case .success(let session) = result { self?.adopt(session) }
            completion(result.map { _ in () })
        }
    }

    /// Ends the session on the service and forgets it here.
    public func logout(completion: @escaping @MainActor (Result<Void, AcroLoginError>) -> Void) {
        guard session != nil else {
            forget()
            completion(.success(()))
            return
        }
        call("POST", "/v1/logout", body: Optional<AcroLoginRequests.Refresh>.none, auth: true) { [weak self] (result: Result<AcroEmpty, AcroLoginError>) in
            self?.forget()
            completion(result.map { _ in () })
        }
    }

    public func realms(completion: @escaping @MainActor (Result<[AcroRealm], AcroLoginError>) -> Void) {
        call("GET", "/v1/realms", body: Optional<AcroEmpty>.none, auth: false, completion: completion)
    }

    public func characters(completion: @escaping @MainActor (Result<[AcroCharacter], AcroLoginError>) -> Void) {
        call("GET", "/v1/characters", body: Optional<AcroEmpty>.none, auth: true, completion: completion)
    }

    public func createCharacter(_ character: AcroNewCharacter, completion: @escaping @MainActor (Result<AcroCharacter, AcroLoginError>) -> Void) {
        call("POST", "/v1/characters", body: character, auth: true, completion: completion)
    }

    public func deleteCharacter(id: UInt64, completion: @escaping @MainActor (Result<Void, AcroLoginError>) -> Void) {
        call("DELETE", "/v1/characters/\(id)", body: Optional<AcroEmpty>.none, auth: true) { (result: Result<AcroEmpty, AcroLoginError>) in
            completion(result.map { _ in () })
        }
    }

    /// Selects a character to play: a connect token for its realm's game server.
    public func select(characterID: UInt64, completion: @escaping @MainActor (Result<AcroSelection, AcroLoginError>) -> Void) {
        call("POST", "/v1/characters/\(characterID)/select", body: Optional<AcroEmpty>.none, auth: true, completion: completion)
    }

    // MARK: async (native)

    #if !os(WASI)
    public func register(email: String, password: String) async throws -> AcroSession {
        let session: AcroSession = try await request("POST", "/v1/register", body: AcroLoginRequests.Credentials(email: email, password: password, device: deviceName), auth: false)
        adopt(session)
        return session
    }

    public func login(email: String, password: String) async throws -> AcroSession {
        let session: AcroSession = try await request("POST", "/v1/login", body: AcroLoginRequests.Credentials(email: email, password: password, device: deviceName), auth: false)
        adopt(session)
        return session
    }

    public func refresh(token: String? = nil) async throws -> AcroSession {
        guard let refreshToken = token ?? session?.refreshToken ?? store?.load(service: baseURL)?.refreshToken else { throw AcroLoginError.notLoggedIn }
        do {
            let session: AcroSession = try await request("POST", "/v1/refresh", body: AcroLoginRequests.Refresh(refreshToken: refreshToken), auth: false)
            adopt(session)
            return session
        } catch let error as AcroLoginError where error.code != nil {
            forget()
            throw error
        }
    }

    @discardableResult
    public func verify(email: String, code: String) async throws -> AcroSession {
        let session: AcroSession = try await request("POST", "/v1/verify", body: AcroLoginRequests.Verify(email: email, code: code), auth: false)
        adopt(session)
        return session
    }

    public func logout() async throws {
        defer { forget() }
        guard session != nil else { return }
        let _: AcroEmpty = try await request("POST", "/v1/logout", body: Optional<AcroEmpty>.none, auth: true)
    }

    public func realms() async throws -> [AcroRealm] { try await request("GET", "/v1/realms", body: Optional<AcroEmpty>.none, auth: false) }
    public func characters() async throws -> [AcroCharacter] { try await request("GET", "/v1/characters", body: Optional<AcroEmpty>.none, auth: true) }
    public func createCharacter(_ character: AcroNewCharacter) async throws -> AcroCharacter { try await request("POST", "/v1/characters", body: character, auth: true) }
    public func deleteCharacter(id: UInt64) async throws {
        let _: AcroEmpty = try await request("DELETE", "/v1/characters/\(id)", body: Optional<AcroEmpty>.none, auth: true)
    }
    public func select(characterID: UInt64) async throws -> AcroSelection {
        try await request("POST", "/v1/characters/\(characterID)/select", body: Optional<AcroEmpty>.none, auth: true)
    }

    private func request<Body: Encodable, Answer: Decodable & Sendable>(_ method: String, _ path: String, body: Body?, auth: Bool) async throws -> Answer {
        let request = try makeRequest(method, path, body: body, auth: auth)
        let transport = self.transport
        let response: AcroHTTPResponse = try await withCheckedThrowingContinuation { continuation in
            transport.send(request) { continuation.resume(with: $0) }
        }
        return try Self.decode(response).get()
    }
    #endif

    // MARK: Plumbing

    /// Uses `session` from now on and remembers its refresh token.
    public func adopt(_ session: AcroSession) {
        self.session = session
        store?.save(AcroRememberedLogin(service: baseURL, email: session.email, refreshToken: session.refreshToken))
    }

    /// Forgets the session here and on the device (not on the service: see `logout`).
    public func forget() {
        session = nil
        store?.clear(service: baseURL)
    }

    /// The remembered login on this device, if any (to show "Continue as …").
    public var remembered: AcroRememberedLogin? { store?.load(service: baseURL) }

    private func makeRequest<Body: Encodable>(_ method: String, _ path: String, body: Body?, auth: Bool) throws -> AcroHTTPRequest {
        var headers = ["Accept": "application/json"]
        if auth {
            guard let token = session?.accessToken else { throw AcroLoginError.notLoggedIn }
            headers["Authorization"] = "Bearer \(token)"
        }
        var bytes: [UInt8] = []
        if let body {
            headers["Content-Type"] = "application/json"
            bytes = Array(try JSONEncoder().encode(body))
        }
        return AcroHTTPRequest(method: method, url: baseURL + path, headers: headers, body: bytes)
    }

    private func call<Body: Encodable, Answer: Decodable & Sendable>(_ method: String, _ path: String, body: Body?, auth: Bool,
                                                                     completion: @escaping @MainActor (Result<Answer, AcroLoginError>) -> Void) {
        let request: AcroHTTPRequest
        do {
            request = try makeRequest(method, path, body: body, auth: auth)
        } catch {
            completion(.failure(error as? AcroLoginError ?? .badRequest("\(error)")))
            return
        }
        let inbox = self.inbox
        inbox.started()
        transport.send(request) { result in
            let decoded: Result<Answer, AcroLoginError> = result.flatMap { Self.decode($0) }
            inbox.deliver { MainActor.assumeIsolated { completion(decoded) } }
        }
    }

    /// An answer's body as `Answer`, or the service's error.
    nonisolated static func decode<Answer: Decodable>(_ response: AcroHTTPResponse) -> Result<Answer, AcroLoginError> {
        let data = Data(response.body)
        guard (200..<300).contains(response.status) else {
            if let error = try? JSONDecoder().decode(AcroErrorBody.self, from: data) {
                return .failure(.service(status: response.status, code: error.error, message: error.message,
                                         retryAfter: error.retryAfter ?? response.headers["retry-after"].flatMap { Int($0) }))
            }
            return .failure(.service(status: response.status, code: "http_\(response.status)", message: "The login service answered \(response.status)", retryAfter: nil))
        }
        if Answer.self == AcroEmpty.self { return .success(AcroEmpty() as! Answer) }
        do {
            return .success(try JSONDecoder().decode(Answer.self, from: data))
        } catch {
            return .failure(.malformed("\(error)"))
        }
    }
}

/// An empty answer or body.
public struct AcroEmpty: Codable, Sendable {
    public init() {}
}

/// Answers waiting for `poll` (filled from any thread).
final class AcroLoginInbox: @unchecked Sendable {
    #if !os(WASI)
    private let lock = NSLock()
    #endif
    private var queue: [() -> Void] = []
    private var running = 0

    private func locked<T>(_ body: () -> T) -> T {
        #if os(WASI)
        return body()
        #else
        lock.lock()
        defer { lock.unlock() }
        return body()
        #endif
    }

    var outstanding: Int { locked { running } }
    func started() { locked { running += 1 } }
    func deliver(_ delivery: @escaping () -> Void) { locked { queue.append(delivery); running -= 1 } }
    func take() -> [() -> Void] { locked { defer { queue = [] }; return queue } }
}

// MARK: Remembering the session on the device

/// What is remembered of a login: the service, the email (to fill in the form) and the refresh token.
public struct AcroRememberedLogin: Codable, Equatable, Sendable {
    public var service: String
    public var email: String
    public var refreshToken: String

    public init(service: String, email: String, refreshToken: String) {
        self.service = service
        self.email = email
        self.refreshToken = refreshToken
    }
}

/// Keeps the refresh token per login service in a file in the game's user data folder
/// (`UserData.directory(app:)/login-sessions.json`; in a browser that folder is kept in IndexedDB).
/// The file holds a secret: on macOS and Linux it is readable by the user only.
public struct AcroLoginSessionStore: Sendable {
    public let file: URL

    public init(file: URL) { self.file = file }

    /// The store in `app`'s user data folder.
    public init(app: String) { self.init(file: UserData.directory(app: app).appendingPathComponent("login-sessions.json")) }

    public func load(service: String) -> AcroRememberedLogin? {
        all()[service]
    }

    public func save(_ login: AcroRememberedLogin) {
        var logins = all()
        logins[login.service] = login
        write(logins)
    }

    public func clear(service: String) {
        var logins = all()
        guard logins.removeValue(forKey: service) != nil else { return }
        write(logins)
    }

    private func all() -> [String: AcroRememberedLogin] {
        guard let data = try? Data(contentsOf: file) else { return [:] }
        return (try? JSONDecoder().decode([String: AcroRememberedLogin].self, from: data)) ?? [:]
    }

    private func write(_ logins: [String: AcroRememberedLogin]) {
        guard let data = try? JSONEncoder().encode(logins) else { return }
        do {
            try AtomicFile.write(data, to: file)
            #if !os(WASI) && !os(Windows)
            try? FileManager.default.setAttributes([.posixPermissions: 0o600], ofItemAtPath: file.path)
            #endif
            UserData.changed()
        } catch {
            // Not remembered: the player logs in with the password next time.
        }
    }
}
