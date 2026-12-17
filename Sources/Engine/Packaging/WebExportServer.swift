#if !os(WASI)
import Foundation
import EngineMCP
#if canImport(Darwin)
import Darwin
#elseif canImport(Glibc)
import Glibc
#elseif canImport(Musl)
import Musl
#endif

// A local static web server for a Web export's folder (GameExporterWeb.swift): what Run, Play in
// Browser and `Editor --build-game --platform web --run` serve the game with (WebRun.swift).
//
// - **Files.** GET and HEAD of the folder's files; `/` and folders serve their index.html. Each
//   connection has its own thread (EngineMCP's `Socket` and `HTTPRequestReader`), keep-alive.
// - **Types.** `.wasm` is `application/wasm` (browsers refuse to compile it otherwise), and the
//   page's other files have their usual types (`mimeType(for:)`).
// - **Caching.** `Cache-Control: no-cache` with an `ETag`: the browser asks again every time and
//   gets 304 when the file hasn't changed, so a re-export is picked up on reload.
// - **Ranges.** A single `Range: bytes=a-b` gets 206 (the loader doesn't need it; media and
//   debuggers might).
// - **Precompressed files.** When `<file>.br` (or `.gz`) is next to a file, at least as new as it,
//   and the request accepts that encoding, it is sent instead with `Content-Encoding`.
// - **Safety.** The path is percent-decoded, and any `..`, backslash or NUL is refused; the file
//   found must still be inside the folder after symlinks are resolved. Hidden files aren't served.
// - **Where.** 127.0.0.1 by default (only this computer); `lan` listens on every interface and
//   `networkURLs` lists the machine's LAN addresses. The port is `port` (default 8080), else the
//   next free one: a port counts as taken when binding fails or something already answers on
//   127.0.0.1 or [::1] there (a browser's `localhost` would reach that instead).

/// Serves a folder over HTTP on this machine (or the local network) until `stop`.
public final class WebExportServer: @unchecked Sendable {
    /// The port tried first.
    public static let defaultPort = 8080
    /// How many ports after the asked one are tried before any free one.
    static let fallbackPorts = 20
    /// Idle keep-alive connections close after this many seconds.
    static let idleTimeout = 30

    /// The folder served (symlinks resolved).
    public let root: URL
    public let port: UInt16
    /// Whether it listens on every interface (the local network), not only 127.0.0.1.
    public let listensOnNetwork: Bool
    /// Each request's line ("GET /index.html 200"), called on connection threads. Off by default.
    public var log: (@Sendable (String) -> Void)?

    private let listener: Socket
    private let lock = NSLock()
    private var stopped = false
    private var connections: [Socket.Handle: Socket] = [:]

    /// Starts serving `root` on `port` (0: any free port; taken: the next free one after it, then
    /// any), on 127.0.0.1, or on every interface with `lan`.
    public static func start(root: URL, port: Int = defaultPort, lan: Bool = false) throws -> WebExportServer {
        var isFolder: ObjCBool = false
        guard FileManager.default.fileExists(atPath: root.path, isDirectory: &isFolder), isFolder.boolValue else {
            throw GameExportError.webServer("Nothing to serve: \(root.path) isn't a folder")
        }
        MCPStdioTransport.ignoreBrokenPipes()
        let host = lan ? "0.0.0.0" : "127.0.0.1"
        let first = min(max(port, 0), Int(UInt16.max))
        var candidates: [UInt16] = first == 0 ? [] : (0...fallbackPorts).compactMap { UInt16(exactly: first + $0) }
        candidates.append(0)
        var lastError: (any Error)?
        for candidate in candidates {
            if candidate != 0, isAnswering(port: candidate) { continue }
            do {
                let socket = try Socket.listen(port: candidate, host: host)
                let server = WebExportServer(root: root, listener: socket, lan: lan)
                server.startAccepting()
                return server
            } catch {
                lastError = error
            }
        }
        throw GameExportError.webServer("Couldn't listen on \(host):\(port) or the ports after it: \(lastError.map { "\($0)" } ?? "no port")")
    }

    /// Whether a server already answers on localhost:`port` (IPv4 or IPv6).
    static func isAnswering(port: UInt16) -> Bool {
        if let socket = try? Socket.connect(host: "127.0.0.1", port: port) {
            socket.close()
            return true
        }
        return Socket.acceptsOnIPv6Loopback(port: port)
    }

    private init(root: URL, listener: Socket, lan: Bool) {
        self.root = root.resolvingSymlinksInPath().standardizedFileURL
        self.listener = listener
        self.listensOnNetwork = lan
        port = listener.port
    }

    deinit { stop() }

    /// `http://localhost:<port>/`: this computer's address of the game (a secure context, so WebGPU works).
    public var localURL: String { "http://localhost:\(port)/" }

    /// The game's addresses on the local network (`http://192.168.1.5:<port>/`), when it listens there.
    public var networkURLs: [String] {
        listensOnNetwork ? Self.lanAddresses().map { "http://\($0):\(port)/" } : []
    }

    /// `localURL`, then `networkURLs`.
    public var urls: [String] { [localURL] + networkURLs }

    public var isRunning: Bool { lock.withLock { !stopped } }

    /// Stops listening and closes the open connections.
    public func stop() {
        let open: [Socket]? = lock.withLock {
            guard !stopped else { return nil }
            stopped = true
            defer { connections.removeAll() }
            return Array(connections.values)
        }
        guard let open else { return }
        listener.close()
        for socket in open { socket.close() }
    }

    private func startAccepting() {
        let thread = Thread { [self] in
            while let connection = listener.accept() {
                let accepted = lock.withLock { () -> Bool in
                    guard !stopped else { return false }
                    connections[connection.handle] = connection
                    return true
                }
                guard accepted else {
                    connection.close()
                    break
                }
                let worker = Thread { [self] in
                    serve(connection)
                    let owned = lock.withLock { connections.removeValue(forKey: connection.handle) != nil }
                    if owned { connection.close() }
                }
                worker.name = "Web export server connection"
                worker.start()
            }
        }
        thread.name = "Web export server"
        thread.start()
    }

    // MARK: Requests

    private func serve(_ socket: Socket) {
        socket.setReceiveTimeout(Self.idleTimeout)
        var reader = HTTPRequestReader(socket: socket)
        while isRunning {
            let request: HTTPRequest
            switch reader.next() {
            case .request(let r): request = r
            case .closed: return
            case .malformed(let status, let message):
                _ = Self.send(Response(status: status, text: message), body: nil, to: socket, keepAlive: false)
                return
            }
            let keepAlive = request.header("connection")?.lowercased() != "close" && request.version != "HTTP/1.0"
            let (response, file) = respond(to: request)
            log?("\(request.method) \(request.path) \(response.status)")
            guard Self.send(response, body: request.method == "HEAD" ? nil : file, to: socket, keepAlive: keepAlive), keepAlive else { return }
        }
    }

    /// A response's status and headers, and its body when it isn't a file's bytes.
    struct Response {
        var status: Int
        var headers: [(String, String)] = []
        var body = Data()
        /// The bytes sent (Content-Length): `body`'s, or the file range's.
        var length: Int = 0

        init(status: Int, headers: [(String, String)] = [], body: Data = Data()) {
            self.status = status
            self.headers = headers
            self.body = body
            length = body.count
        }

        init(status: Int, text: String) {
            self.init(status: status, headers: [("Content-Type", "text/plain; charset=utf-8")], body: Data(text.utf8))
        }

        func header(_ name: String) -> String? { headers.first { $0.0.lowercased() == name.lowercased() }?.1 }
    }

    /// A file's bytes to send: `range` of the file at `url`.
    struct FileBody {
        var url: URL
        var range: Range<Int>
    }

    /// The response to `request` and the file part it sends, if any.
    func respond(to request: HTTPRequest) -> (Response, FileBody?) {
        guard request.method == "GET" || request.method == "HEAD" else {
            return (Response(status: 405, headers: [("Allow", "GET, HEAD")]), nil)
        }
        guard let file = Self.resolve(path: request.path, in: root) else { return (Response(status: 404, text: "Not found"), nil) }
        let fm = FileManager.default
        guard let attributes = try? fm.attributesOfItem(atPath: file.path),
              let size = (attributes[.size] as? NSNumber)?.intValue else { return (Response(status: 404, text: "Not found"), nil) }
        let modified = attributes[.modificationDate] as? Date ?? .distantPast
        var headers: [(String, String)] = [("Content-Type", Self.mimeType(for: file.lastPathComponent)), ("Cache-Control", "no-cache")]

        // A precompressed sibling the browser accepts (not with a range: ranges are of the file itself).
        var body = file, bodySize = size, bodyModified = modified
        let accepted = Self.acceptedEncodings(request.header("accept-encoding"))
        if request.header("range") == nil {
            for (encoding, suffix) in [("br", ".br"), ("gzip", ".gz")] where accepted.contains(encoding) {
                let sibling = URL(fileURLWithPath: file.path + suffix)
                guard let siblingAttributes = try? fm.attributesOfItem(atPath: sibling.path),
                      let siblingSize = (siblingAttributes[.size] as? NSNumber)?.intValue,
                      let siblingModified = siblingAttributes[.modificationDate] as? Date, siblingModified >= modified else { continue }
                body = sibling
                bodySize = siblingSize
                bodyModified = siblingModified
                headers.append(("Content-Encoding", encoding))
                break
            }
            headers.append(("Vary", "Accept-Encoding"))
        }
        let etag = "\"\(String(bodySize, radix: 16))-\(String(Int(bodyModified.timeIntervalSince1970 * 1000), radix: 16))\""
        headers.append(("ETag", etag))
        if let match = request.header("if-none-match"), match.split(separator: ",").contains(where: { $0.trimmingCharacters(in: .whitespaces) == etag }) {
            return (Response(status: 304, headers: headers.filter { $0.0 != "Content-Type" }), nil)
        }
        headers.append(("Accept-Ranges", "bytes"))
        if let rangeHeader = request.header("range") {
            guard let range = Self.byteRange(rangeHeader, size: size) else {
                return (Response(status: 416, headers: [("Content-Range", "bytes */\(size)")]), nil)
            }
            headers.append(("Content-Range", "bytes \(range.lowerBound)-\(range.upperBound - 1)/\(size)"))
            var response = Response(status: 206, headers: headers)
            response.length = range.count
            return (response, FileBody(url: file, range: range))
        }
        var response = Response(status: 200, headers: headers)
        response.length = bodySize
        return (response, FileBody(url: body, range: 0..<bodySize))
    }

    /// Writes `response` (and the file part) to `socket`; false when the connection broke.
    static func send(_ response: Response, body file: FileBody?, to socket: Socket, keepAlive: Bool) -> Bool {
        var text = "HTTP/1.1 \(response.status) \(HTTPResponse.reason(response.status))\r\n"
        for (name, value) in response.headers { text += "\(name): \(value)\r\n" }
        // A 304 has no body and no length; HEAD gives the length the GET would send.
        if response.status != 304 { text += "Content-Length: \(response.length)\r\n" }
        text += "Connection: \(keepAlive ? "keep-alive" : "close")\r\n\r\n"
        var head = Data(text.utf8)
        guard let file else {
            head.append(response.body)
            return socket.send(head)
        }
        guard socket.send(head) else { return false }
        guard let handle = try? FileHandle(forReadingFrom: file.url) else { return false }
        defer { try? handle.close() }
        do {
            try handle.seek(toOffset: UInt64(file.range.lowerBound))
            var left = file.range.count
            while left > 0 {
                guard let chunk = try handle.read(upToCount: min(left, 1 << 20)), !chunk.isEmpty else { return false }
                guard socket.send(chunk) else { return false }
                left -= chunk.count
            }
        } catch {
            return false
        }
        return true
    }

    // MARK: Helpers

    /// The file a request path names inside `root`, or nil: percent-decoded, `/` and folders
    /// to their index.html; refused when it has `..`, `.` segments, backslashes, NULs or hidden
    /// files, or leads outside `root` through a symlink.
    static func resolve(path: String, in root: URL) -> URL? {
        guard let decoded = path.removingPercentEncoding, decoded.hasPrefix("/"),
              !decoded.contains("\\"), !decoded.contains("\0") else { return nil }
        let segments = decoded.split(separator: "/", omittingEmptySubsequences: true)
        guard segments.allSatisfy({ $0 != ".." && $0 != "." && !$0.hasPrefix(".") }) else { return nil }
        let base = root.resolvingSymlinksInPath().standardizedFileURL
        var file = segments.reduce(base) { $0.appendingPathComponent(String($1)) }
        var isFolder: ObjCBool = false
        guard FileManager.default.fileExists(atPath: file.path, isDirectory: &isFolder) else { return nil }
        if isFolder.boolValue {
            file = file.appendingPathComponent("index.html")
            guard FileManager.default.fileExists(atPath: file.path, isDirectory: &isFolder), !isFolder.boolValue else { return nil }
        }
        let resolved = file.resolvingSymlinksInPath().standardizedFileURL.path
        guard resolved.hasPrefix(base.path + "/") else { return nil }
        return URL(fileURLWithPath: resolved)
    }

    /// The Content-Type of a file called `name`.
    public static func mimeType(for name: String) -> String {
        switch (name as NSString).pathExtension.lowercased() {
        case "html", "htm": "text/html; charset=utf-8"
        case "js", "mjs": "text/javascript; charset=utf-8"
        case "css": "text/css; charset=utf-8"
        case "json", "map": "application/json; charset=utf-8"
        case "wasm": "application/wasm"
        case "txt", "md", "wgsl", "gles", "glsl": "text/plain; charset=utf-8"
        case "png": "image/png"
        case "jpg", "jpeg": "image/jpeg"
        case "gif": "image/gif"
        case "webp": "image/webp"
        case "svg": "image/svg+xml"
        case "ico": "image/x-icon"
        case "ttf": "font/ttf"
        case "otf": "font/otf"
        case "woff": "font/woff"
        case "woff2": "font/woff2"
        case "ogg": "audio/ogg"
        case "mp3": "audio/mpeg"
        case "wav": "audio/wav"
        case "mp4": "video/mp4"
        case "webm": "video/webm"
        case "webmanifest": "application/manifest+json"
        default: "application/octet-stream"
        }
    }

    /// The encodings an `Accept-Encoding` header accepts ("br", "gzip"; q=0 ones left out).
    static func acceptedEncodings(_ header: String?) -> Set<String> {
        var accepted: Set<String> = []
        for item in (header ?? "").split(separator: ",") {
            let parts = item.split(separator: ";").map { $0.trimmingCharacters(in: .whitespaces).lowercased() }
            guard let name = parts.first, !name.isEmpty else { continue }
            if parts.dropFirst().contains(where: { $0.hasPrefix("q=") && (Double($0.dropFirst(2)) ?? 1) == 0 }) { continue }
            accepted.insert(name)
        }
        return accepted
    }

    /// The byte range of a single-range `Range` header ("bytes=0-99", "bytes=100-", "bytes=-50")
    /// in a file of `size` bytes, or nil when it isn't satisfiable (or has several ranges).
    static func byteRange(_ header: String, size: Int) -> Range<Int>? {
        let spec = header.trimmingCharacters(in: .whitespaces)
        guard spec.lowercased().hasPrefix("bytes="), size > 0 else { return nil }
        let value = spec.dropFirst("bytes=".count)
        guard !value.contains(","), let dash = value.firstIndex(of: "-") else { return nil }
        let start = value[..<dash].trimmingCharacters(in: .whitespaces), end = value[value.index(after: dash)...].trimmingCharacters(in: .whitespaces)
        if start.isEmpty {
            guard let suffix = Int(end), suffix > 0 else { return nil }
            return max(0, size - suffix)..<size
        }
        guard let first = Int(start), first >= 0, first < size else { return nil }
        if end.isEmpty { return first..<size }
        guard let last = Int(end), last >= first else { return nil }
        return first..<(min(last, size - 1) + 1)
    }

    /// This machine's IPv4 addresses on its networks (not loopback or link-local), e.g. ["192.168.1.5"].
    public static func lanAddresses() -> [String] {
        #if canImport(Darwin) || canImport(Glibc) || canImport(Musl)
        var list: UnsafeMutablePointer<ifaddrs>?
        guard getifaddrs(&list) == 0, let first = list else { return [] }
        defer { freeifaddrs(list) }
        var addresses: [String] = []
        var entry: UnsafeMutablePointer<ifaddrs>? = first
        while let current = entry {
            defer { entry = current.pointee.ifa_next }
            let flags = Int32(current.pointee.ifa_flags)
            guard let address = current.pointee.ifa_addr, address.pointee.sa_family == sa_family_t(AF_INET),
                  flags & Int32(IFF_UP) != 0, flags & Int32(IFF_LOOPBACK) == 0 else { continue }
            var ipv4 = address.withMemoryRebound(to: sockaddr_in.self, capacity: 1) { $0.pointee.sin_addr }
            var buffer = [CChar](repeating: 0, count: Int(INET_ADDRSTRLEN))
            guard inet_ntop(AF_INET, &ipv4, &buffer, socklen_t(buffer.count)) != nil else { continue }
            let text = String(cString: buffer)
            if text.hasPrefix("169.254.") || addresses.contains(text) { continue }
            addresses.append(text)
        }
        return addresses
        #else
        return []
        #endif
    }
}
#endif
