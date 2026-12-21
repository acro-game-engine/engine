#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
#if os(WASI) && canImport(JavaScriptKit)
import JavaScriptKit
#endif

// The HTTP(S) client the login client uses (docs/Accounts.md). Three ways to send a request, the
// right one picked by `AcroHTTP.standard`:
// - Apple platforms: URLSession (the system's TLS and trust store; no OpenSSL needed).
// - Linux and Windows: `SocketHTTPTransport`, HTTP/1.1 over the engine's own sockets (NetSocket)
//   and, for https://, the TLS that wss:// uses (NetTLS: the system's OpenSSL loaded at run time,
//   certificates checked against the system's roots and the host name). It also runs on macOS
//   for plain http:// (tests).
// - Browsers (WebAssembly): `fetch`, through JavaScriptKit. No cryptography runs in wasm: the
//   browser does TLS.
// Every transport calls its completion once, on any thread (fetch: the browser's event loop).
// URLSession and the socket transport also download large bodies with progress
// (`AcroHTTPDownloadTransport`: the editor's self-update fetches release archives with it).

public struct AcroHTTPRequest: Sendable, Equatable {
    public var method: String
    public var url: String
    public var headers: [String: String]
    public var body: [UInt8]
    /// Seconds before the request fails with `.network`.
    public var timeout: Double

    public init(method: String, url: String, headers: [String: String] = [:], body: [UInt8] = [], timeout: Double = 15) {
        self.method = method
        self.url = url
        self.headers = headers
        self.body = body
        self.timeout = timeout
    }
}

public struct AcroHTTPResponse: Sendable, Equatable {
    public var status: Int
    /// Header names in lowercase.
    public var headers: [String: String]
    public var body: [UInt8]

    public init(status: Int, headers: [String: String] = [:], body: [UInt8] = []) {
        self.status = status
        self.headers = headers
        self.body = body
    }
}

/// Something that sends HTTP requests (see the notes at the top of AcroHTTP.swift).
public protocol AcroHTTPTransport: Sendable {
    func send(_ request: AcroHTTPRequest, completion: @escaping @Sendable (Result<AcroHTTPResponse, AcroLoginError>) -> Void)
}

/// How far a download is: the body's bytes received so far, and its size when the server said
/// (Content-Length). Called from any thread, several times a second while bytes arrive.
public typealias AcroHTTPProgress = @Sendable (_ received: Int, _ expected: Int?) -> Void

/// A transport that can fetch large bodies (a release archive, hundreds of MB) and report how
/// far along it is. `send` keeps its small limit for API answers.
public protocol AcroHTTPDownloadTransport: AcroHTTPTransport {
    /// Like `send`, with a body of up to `maxBytes`, calling `progress` as the body arrives (and
    /// once more with the whole size when it is complete).
    func download(_ request: AcroHTTPRequest, maxBytes: Int, progress: @escaping AcroHTTPProgress,
                  completion: @escaping @Sendable (Result<AcroHTTPResponse, AcroLoginError>) -> Void)
}

extension AcroHTTP {
    /// The largest body `AcroHTTPDownloadTransport.download` takes unless told otherwise (4 GB).
    public static let maxDownloadBytes = 4 << 30
}

public enum AcroHTTP {
    /// This platform's transport. `verifyCertificate: false` accepts any certificate (a local
    /// service with a self-signed one; never for a public one). Browsers always verify.
    public static func standard(verifyCertificate: Bool = true) -> any AcroHTTPTransport {
        #if os(WASI) && canImport(JavaScriptKit)
        return FetchHTTPTransport()
        #elseif canImport(Darwin)
        return URLSessionHTTPTransport(verifyCertificate: verifyCertificate)
        #elseif canImport(Glibc) || canImport(Musl) || os(Windows)
        return SocketHTTPTransport(verifyCertificate: verifyCertificate)
        #else
        return UnavailableHTTPTransport()
        #endif
    }
}

struct UnavailableHTTPTransport: AcroHTTPTransport {
    func send(_ request: AcroHTTPRequest, completion: @escaping @Sendable (Result<AcroHTTPResponse, AcroLoginError>) -> Void) {
        completion(.failure(.network("no HTTP client on this platform")))
    }
}

/// A URL split into what an HTTP/1.1 request needs.
struct AcroHTTPURL: Equatable {
    var secure: Bool
    var host: String
    var port: UInt16
    /// Path and query ("/v1/login").
    var target: String

    init?(_ text: String) {
        let lower = text.lowercased()
        let rest: Substring
        if lower.hasPrefix("https://") {
            secure = true
            rest = text.dropFirst(8)
        } else if lower.hasPrefix("http://") {
            secure = false
            rest = text.dropFirst(7)
        } else {
            return nil
        }
        let authority = rest.prefix { $0 != "/" && $0 != "?" && $0 != "#" }
        var path = String(rest.dropFirst(authority.count))
        if let hash = path.firstIndex(of: "#") { path = String(path[..<hash]) }
        target = path.isEmpty ? "/" : (path.hasPrefix("?") ? "/" + path : path)
        guard !authority.isEmpty, !authority.contains("@") else { return nil }
        // [v6]:port, host:port, host
        if authority.hasPrefix("[") {
            guard let close = authority.firstIndex(of: "]") else { return nil }
            host = String(authority[authority.index(after: authority.startIndex)..<close])
            let after = authority[authority.index(after: close)...]
            if after.isEmpty { port = secure ? 443 : 80 } else {
                guard after.hasPrefix(":"), let p = UInt16(after.dropFirst()) else { return nil }
                port = p
            }
        } else if let colon = authority.lastIndex(of: ":") {
            host = String(authority[..<colon])
            guard let p = UInt16(authority[authority.index(after: colon)...]) else { return nil }
            port = p
        } else {
            host = String(authority)
            port = secure ? 443 : 80
        }
        guard !host.isEmpty else { return nil }
    }

    /// The Host header.
    var hostHeader: String {
        let name = host.contains(":") ? "[\(host)]" : host
        return port == (secure ? 443 : 80) ? name : "\(name):\(port)"
    }
}

// MARK: Apple: URLSession

#if canImport(Darwin)
public final class URLSessionHTTPTransport: NSObject, AcroHTTPDownloadTransport, URLSessionDelegate, @unchecked Sendable {
    public let verifyCertificate: Bool
    private var session: URLSession!

    public init(verifyCertificate: Bool = true) {
        self.verifyCertificate = verifyCertificate
        super.init()
        let configuration = URLSessionConfiguration.ephemeral
        configuration.httpCookieStorage = nil
        configuration.urlCache = nil
        session = URLSession(configuration: configuration, delegate: self, delegateQueue: nil)
    }

    public func send(_ request: AcroHTTPRequest, completion: @escaping @Sendable (Result<AcroHTTPResponse, AcroLoginError>) -> Void) {
        guard let urlRequest = Self.urlRequest(request) else {
            completion(.failure(.badURL(request.url)))
            return
        }
        session.dataTask(with: urlRequest) { data, response, error in
            completion(Self.response(data, response, error, maxBytes: nil))
        }.resume()
    }

    public func download(_ request: AcroHTTPRequest, maxBytes: Int = AcroHTTP.maxDownloadBytes, progress: @escaping AcroHTTPProgress,
                         completion: @escaping @Sendable (Result<AcroHTTPResponse, AcroLoginError>) -> Void) {
        guard let urlRequest = Self.urlRequest(request) else {
            completion(.failure(.badURL(request.url)))
            return
        }
        // The task's byte counts, read ten times a second while it runs.
        let timer = DispatchSource.makeTimerSource(queue: .global(qos: .utility))
        let task = session.dataTask(with: urlRequest) { data, response, error in
            timer.cancel()
            let result = Self.response(data, response, error, maxBytes: maxBytes)
            if case .success(let answer) = result { progress(answer.body.count, answer.body.count) }
            completion(result)
        }
        timer.schedule(deadline: .now() + 0.1, repeating: 0.1)
        timer.setEventHandler { [weak task] in
            guard let task, task.state == .running else { return }
            let expected = task.countOfBytesExpectedToReceive
            progress(Int(task.countOfBytesReceived), expected > 0 ? Int(expected) : nil)
        }
        timer.resume()
        task.resume()
    }

    private static func urlRequest(_ request: AcroHTTPRequest) -> URLRequest? {
        guard let url = URL(string: request.url), url.scheme == "http" || url.scheme == "https" else { return nil }
        var urlRequest = URLRequest(url: url, cachePolicy: .reloadIgnoringLocalCacheData, timeoutInterval: request.timeout)
        urlRequest.httpMethod = request.method
        for (name, value) in request.headers { urlRequest.setValue(value, forHTTPHeaderField: name) }
        if !request.body.isEmpty { urlRequest.httpBody = Data(request.body) }
        return urlRequest
    }

    private static func response(_ data: Data?, _ response: URLResponse?, _ error: (any Error)?,
                                 maxBytes: Int?) -> Result<AcroHTTPResponse, AcroLoginError> {
        if let error { return .failure(.network(error.localizedDescription)) }
        guard let http = response as? HTTPURLResponse else { return .failure(.network("no HTTP response")) }
        if let maxBytes, let data, data.count > maxBytes { return .failure(.network("answer over \(maxBytes) bytes")) }
        var headers: [String: String] = [:]
        for (name, value) in http.allHeaderFields {
            if let name = name as? String, let value = value as? String { headers[name.lowercased()] = value }
        }
        return .success(AcroHTTPResponse(status: http.statusCode, headers: headers, body: data.map { [UInt8]($0) } ?? []))
    }

    public func urlSession(_ session: URLSession, didReceive challenge: URLAuthenticationChallenge,
                           completionHandler: @escaping @Sendable (URLSession.AuthChallengeDisposition, URLCredential?) -> Void) {
        if !verifyCertificate, challenge.protectionSpace.authenticationMethod == NSURLAuthenticationMethodServerTrust,
           let trust = challenge.protectionSpace.serverTrust {
            completionHandler(.useCredential, URLCredential(trust: trust))
        } else {
            completionHandler(.performDefaultHandling, nil)
        }
    }
}
#endif

// MARK: Sockets (Linux, Windows; plain http:// on macOS too)

#if canImport(Darwin) || canImport(Glibc) || canImport(Musl) || canImport(Android) || os(Windows)
/// HTTP/1.1 over NetSocket (and NetTLS for https://), one connection per request, run on a
/// background thread. Bodies up to 4 MB (`download`: up to its `maxBytes`).
public struct SocketHTTPTransport: AcroHTTPDownloadTransport {
    public let verifyCertificate: Bool
    public static let maxResponseBytes = 4 << 20

    public init(verifyCertificate: Bool = true) { self.verifyCertificate = verifyCertificate }

    public func send(_ request: AcroHTTPRequest, completion: @escaping @Sendable (Result<AcroHTTPResponse, AcroLoginError>) -> Void) {
        let verify = verifyCertificate
        DispatchQueue.global(qos: .userInitiated).async {
            completion(Result { try Self.perform(request, verifyCertificate: verify) }.mapError { $0 as? AcroLoginError ?? .network("\($0)") })
        }
    }

    public func download(_ request: AcroHTTPRequest, maxBytes: Int = AcroHTTP.maxDownloadBytes, progress: @escaping AcroHTTPProgress,
                         completion: @escaping @Sendable (Result<AcroHTTPResponse, AcroLoginError>) -> Void) {
        let verify = verifyCertificate
        // userInitiated, as send: someone is watching its progress (at utility a busy machine starved it).
        DispatchQueue.global(qos: .userInitiated).async {
            completion(Result {
                try Self.perform(request, verifyCertificate: verify, maxBytes: maxBytes, progress: progress)
            }.mapError { $0 as? AcroLoginError ?? .network("\($0)") })
        }
    }

    /// Sends `request` and waits for the whole answer (blocks the calling thread): a body of up to
    /// `maxBytes`, reporting its progress to `progress`.
    static func perform(_ request: AcroHTTPRequest, verifyCertificate: Bool, maxBytes: Int = maxResponseBytes,
                        progress: AcroHTTPProgress? = nil) throws -> AcroHTTPResponse {
        guard let url = AcroHTTPURL(request.url) else { throw AcroLoginError.badURL(request.url) }
        let deadline = Date().addingTimeInterval(request.timeout)
        func checkTime() throws { if Date() > deadline { throw AcroLoginError.network("\(url.host): timed out") } }
        let addresses: [NetAddress]
        do { addresses = try NetAddress.resolve(host: url.host, port: url.port) } catch { throw AcroLoginError.network("\(url.host): \(error)") }
        var socket: NetSocket?
        var lastError = "no address"
        for address in addresses {
            do {
                let candidate = try NetSocket(family: address.family, kind: .stream)
                try candidate.connect(address)
                connecting: while true {
                    switch candidate.connectState {
                    case .connected: break connecting
                    case .failed(let code): throw NetSocketError("connect to \(address)", code)
                    case .connecting:
                        try checkTime()
                        NetSocket.pause(milliseconds: 2)
                    }
                }
                socket = candidate
                break
            } catch let error as AcroLoginError {
                throw error
            } catch {
                lastError = "\(error)"
            }
        }
        guard let socket else { throw AcroLoginError.network("\(url.host):\(url.port): \(lastError)") }
        defer { socket.close() }
        var tls: NetTLSSession?
        if url.secure {
            do {
                tls = try NetTLSSession(context: NetTLSContext.client(verify: verifyCertificate), socket: socket, serverName: url.host)
            } catch {
                throw AcroLoginError.network("TLS: \(error)")
            }
            handshake: while true {
                switch tls!.handshake() {
                case .done: break handshake
                case .failed(let why): throw AcroLoginError.network("TLS handshake with \(url.host) failed: \(why)")
                case .pending:
                    try checkTime()
                    NetSocket.pause(milliseconds: 2)
                }
            }
        }
        defer { tls?.close() }
        // The request.
        var head = "\(request.method) \(url.target) HTTP/1.1\r\nHost: \(url.hostHeader)\r\nConnection: close\r\n"
        var headers = request.headers
        headers["Content-Length"] = "\(request.body.count)"
        for (name, value) in headers.sorted(by: { $0.key < $1.key }) {
            guard !name.contains(where: { $0 == "\r" || $0 == "\n" || $0 == ":" }), !value.contains(where: { $0 == "\r" || $0 == "\n" }) else {
                throw AcroLoginError.badRequest("header \(name) has a line break")
            }
            head += "\(name): \(value)\r\n"
        }
        head += "\r\n"
        var outgoing = Array(head.utf8) + request.body
        var sent = 0
        while sent < outgoing.count {
            let result = outgoing[sent...].withUnsafeBytes { bytes in tls?.write(bytes) ?? socket.send(bytes) }
            switch result {
            case .bytes(let count): sent += count
            case .wouldBlock:
                try checkTime()
                NetSocket.pause(milliseconds: 1)
            case .closed: throw AcroLoginError.network("\(url.host) closed the connection")
            }
        }
        outgoing = []
        // The answer: read until the body is complete or the server closes. The head is read
        // once; after it only the byte count is checked, so a large body stays linear.
        var incoming: [UInt8] = []
        var buffer = [UInt8](repeating: 0, count: 65536)
        var answerHead: (end: Int, status: Int, headers: [String: String])?
        var parsed: AcroHTTPResponse?
        let limit = maxBytes + Self.maxHeadBytes
        reading: while true {
            let result = buffer.withUnsafeMutableBytes { bytes in tls?.read(into: bytes) ?? socket.receive(into: bytes) }
            switch result {
            case .bytes(let count):
                let searchFrom = max(incoming.count - 3, 0)
                incoming += buffer[0..<count]
                guard incoming.count <= limit else { throw AcroLoginError.network("answer over \(maxBytes) bytes") }
                if answerHead == nil, let end = Self.headEnd(incoming, from: searchFrom) {
                    answerHead = try Self.parseHead(incoming[0..<end])
                    answerHead!.end = end + 4
                }
                guard let head = answerHead else {
                    if incoming.count > Self.maxHeadBytes { throw AcroLoginError.network("HTTP head over \(Self.maxHeadBytes) bytes") }
                    continue
                }
                let received = incoming.count - head.end
                let length = head.headers["content-length"].flatMap { Int($0) }
                progress?(received, length)
                let chunked = head.headers["transfer-encoding"]?.lowercased().contains("chunked") == true
                // Parse once the body can be complete: its length reached, the last chunk seen, or no body.
                let mayBeComplete = chunked ? incoming.suffix(5).elementsEqual([48, 13, 10, 13, 10])
                    : length.map { received >= $0 } ?? (head.status == 204 || head.status == 304)
                if mayBeComplete, let complete = try Self.parse(incoming, final: false) {
                    parsed = complete
                    break reading
                }
            case .wouldBlock:
                try checkTime()
                NetSocket.pause(milliseconds: 1)
            case .closed:
                parsed = try Self.parse(incoming, final: true)
                break reading
            }
        }
        guard let parsed else { throw AcroLoginError.network("\(url.host) closed the connection before answering") }
        if progress != nil { progress?(parsed.body.count, parsed.body.count) }
        return parsed
    }

    /// The longest status line and headers taken.
    static let maxHeadBytes = 64 * 1024

    /// Where the blank line after the headers starts, looking from `from`.
    static func headEnd(_ bytes: [UInt8], from: Int) -> Int? {
        guard bytes.count >= 4 else { return nil }
        var i = from
        while i <= bytes.count - 4 {
            if bytes[i] == 13, bytes[i + 1] == 10, bytes[i + 2] == 13, bytes[i + 3] == 10 { return i }
            i += 1
        }
        return nil
    }

    /// The status and headers (names lowercased) of a response head (without the blank line).
    static func parseHead(_ bytes: ArraySlice<UInt8>) throws -> (end: Int, status: Int, headers: [String: String]) {
        let lines = String(decoding: bytes, as: UTF8.self).components(separatedBy: "\r\n")
        let statusParts = lines.first?.split(separator: " ", maxSplits: 2) ?? []
        guard statusParts.count >= 2, statusParts[0].hasPrefix("HTTP/1."), let status = Int(statusParts[1]) else {
            throw AcroLoginError.network("malformed HTTP status line")
        }
        var headers: [String: String] = [:]
        for line in lines.dropFirst() {
            guard let colon = line.firstIndex(of: ":") else { continue }
            headers[line[..<colon].trimmingCharacters(in: .whitespaces).lowercased()] = line[line.index(after: colon)...].trimmingCharacters(in: .whitespaces)
        }
        return (bytes.count, status, headers)
    }

    /// The response in `bytes` once it is complete (nil: wait for more). `final`: the connection
    /// closed, so a body without a length ends here.
    static func parse(_ bytes: [UInt8], final: Bool) throws -> AcroHTTPResponse? {
        guard let end = headEnd(bytes, from: 0) else {
            if final { throw AcroLoginError.network("malformed HTTP answer") }
            return nil
        }
        let (_, status, headers) = try parseHead(bytes[0..<end])
        let body = Array(bytes[(end + 4)...])
        if headers["transfer-encoding"]?.lowercased().contains("chunked") == true {
            var decoded: [UInt8] = []
            var offset = 0
            while true {
                guard let lineEnd = (offset..<max(offset, body.count - 1)).first(where: { body[$0] == 13 && body[$0 + 1] == 10 }) else {
                    if final { throw AcroLoginError.network("truncated chunked body") }
                    return nil
                }
                let sizeText = String(decoding: body[offset..<lineEnd], as: UTF8.self).split(separator: ";").first.map(String.init) ?? ""
                guard let size = Int(sizeText.trimmingCharacters(in: .whitespaces), radix: 16) else { throw AcroLoginError.network("bad chunk size") }
                let start = lineEnd + 2
                if size == 0 { return AcroHTTPResponse(status: status, headers: headers, body: decoded) }
                guard body.count >= start + size + 2 else {
                    if final { throw AcroLoginError.network("truncated chunked body") }
                    return nil
                }
                decoded += body[start..<start + size]
                offset = start + size + 2
            }
        }
        if let lengthText = headers["content-length"] {
            guard let length = Int(lengthText), length >= 0 else { throw AcroLoginError.network("bad Content-Length") }
            if body.count >= length { return AcroHTTPResponse(status: status, headers: headers, body: Array(body[0..<length])) }
            if final { throw AcroLoginError.network("truncated body") }
            return nil
        }
        // No length: the body ends when the connection does (no body for 204 / 304).
        if status == 204 || status == 304 { return AcroHTTPResponse(status: status, headers: headers) }
        return final ? AcroHTTPResponse(status: status, headers: headers, body: body) : nil
    }
}
#endif

// MARK: Browsers: fetch

#if os(WASI) && canImport(JavaScriptKit)
/// The browser's `fetch`. Runs on the page's event loop (between frames); the completion runs there.
public struct FetchHTTPTransport: AcroHTTPTransport {
    public init() {}

    /// Closures waiting for a promise, by request (JavaScriptKit closures must stay alive until called).
    @MainActor private static var pending: [Int: [JSClosure]] = [:]
    @MainActor private static var nextID = 0

    public func send(_ request: AcroHTTPRequest, completion: @escaping @Sendable (Result<AcroHTTPResponse, AcroLoginError>) -> Void) {
        MainActor.assumeIsolated { Self.start(request, completion: completion) }
    }

    @MainActor private static func start(_ request: AcroHTTPRequest, completion: @escaping @Sendable (Result<AcroHTTPResponse, AcroLoginError>) -> Void) {
        guard let fetch = JSObject.global.fetch.function, let objectType = JSObject.global.Object.function else {
            completion(.failure(.network("this browser has no fetch")))
            return
        }
        nextID += 1
        let id = nextID
        let options = objectType.new()
        options.method = .string(request.method)
        options.cache = .string("no-store")
        options.credentials = .string("omit")
        let headers = objectType.new()
        for (name, value) in request.headers { headers[name] = .string(value) }
        options.headers = .object(headers)
        if !request.body.isEmpty { options.body = .string(String(decoding: request.body, as: UTF8.self)) }
        var status = 0
        var responseHeaders: [String: String] = [:]
        func finish(_ result: Result<AcroHTTPResponse, AcroLoginError>) {
            pending[id] = nil
            completion(result)
        }
        let onText = JSClosure { arguments in
            let text = arguments.first?.string ?? ""
            finish(.success(AcroHTTPResponse(status: status, headers: responseHeaders, body: Array(text.utf8))))
            return .undefined
        }
        let onFailure = JSClosure { arguments in
            let message = arguments.first?.object?.message.string ?? arguments.first?.string ?? "fetch failed"
            finish(.failure(.network(message)))
            return .undefined
        }
        let onResponse = JSClosure { arguments in
            guard let response = arguments.first?.object, let textPromise = response.text!().object else {
                finish(.failure(.network("fetch gave no response")))
                return .undefined
            }
            status = Int(response.status.number ?? 0)
            if let retry = response.headers.object?.get!("retry-after").string { responseHeaders["retry-after"] = retry }
            _ = textPromise.then!(onText, onFailure)
            return .undefined
        }
        pending[id] = [onResponse, onText, onFailure]
        guard let promise = fetch(request.url, options).object else {
            finish(.failure(.network("fetch failed to start")))
            return
        }
        _ = promise.then!(onResponse, onFailure)
    }
}
#endif
