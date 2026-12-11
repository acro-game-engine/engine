import EngineViewport
import EngineCore
import EngineScene
import EngineGameplay
import EngineGraphics
import EngineBackends
import EngineText
import EnginePhysics
import EngineAudio
import EngineAssets
import EngineUI
import EngineRendering
import EngineNet
// Dedicated servers run on macOS and Linux (POSIX sockets).
#if canImport(Darwin) || canImport(Glibc)
#if canImport(Darwin)
import Darwin
#else
import Glibc
#endif
import Foundation

/// A tiny HTTP/1.0 endpoint for a dedicated server's health checks (`GET /healthz`), served
/// from the server's own tick: `poll` accepts, reads and answers without blocking, so it needs
/// no thread and costs nothing between requests. Not a general web server: one request per
/// connection, requests up to 4 KB, at most 32 connections waiting, each dropped after 2 s
/// without a complete request.
public final class ServerHealthEndpoint {
    /// What a request gets: status code, content type and body.
    public struct Response: Equatable, Sendable {
        public var status: Int
        public var contentType: String
        public var body: String

        public init(status: Int, contentType: String = "application/json", body: String) {
            self.status = status
            self.contentType = contentType
            self.body = body
        }
    }

    public let port: UInt16
    private var listener: Int32
    private var pending: [(fd: Int32, data: [UInt8], deadline: Double)] = []
    /// Requests answered so far.
    public private(set) var requests = 0
    /// Pass the query string with the path (`/v1/locate?owner=…`; the world service). Off: it is cut.
    public var keepsQuery = false

    /// Listens on `host`:`port` ("0.0.0.0" for every interface; port 0 picks a free one).
    public init(host: String = "0.0.0.0", port: UInt16) throws {
        #if canImport(Glibc)
        let fd = socket(AF_INET, Int32(SOCK_STREAM.rawValue), 0)
        #else
        let fd = socket(AF_INET, SOCK_STREAM, 0)
        #endif
        guard fd >= 0 else { throw ServerError("health endpoint: socket() failed (errno \(errno))") }
        var yes: Int32 = 1
        setsockopt(fd, SOL_SOCKET, SO_REUSEADDR, &yes, socklen_t(MemoryLayout<Int32>.size))
        var address = try Self.address(host: host, port: port)
        let bound = withUnsafePointer(to: &address) {
            $0.withMemoryRebound(to: sockaddr.self, capacity: 1) { bind(fd, $0, socklen_t(MemoryLayout<sockaddr_in>.size)) }
        }
        guard bound == 0 else {
            let code = errno
            closeDescriptor(fd)
            throw ServerError("health endpoint: can't listen on \(host):\(port) (errno \(code)\(code == EADDRINUSE ? ", address in use" : ""))")
        }
        guard listen(fd, 16) == 0 else {
            closeDescriptor(fd)
            throw ServerError("health endpoint: listen() failed (errno \(errno))")
        }
        _ = fcntl(fd, F_SETFL, fcntl(fd, F_GETFL) | O_NONBLOCK)
        var actual = sockaddr_in()
        var length = socklen_t(MemoryLayout<sockaddr_in>.size)
        _ = withUnsafeMutablePointer(to: &actual) {
            $0.withMemoryRebound(to: sockaddr.self, capacity: 1) { getsockname(fd, $0, &length) }
        }
        listener = fd
        self.port = UInt16(bigEndian: actual.sin_port)
    }

    deinit { close() }

    /// Accepts waiting connections, reads what arrived and answers complete requests with
    /// `respond(method, path)`. Never blocks. Call once per tick.
    public func poll(now: Double, respond: (_ method: String, _ path: String) -> Response) {
        guard listener >= 0 else { return }
        while pending.count < 32 {
            let fd = accept(listener, nil, nil)
            guard fd >= 0 else { break }
            _ = fcntl(fd, F_SETFL, fcntl(fd, F_GETFL) | O_NONBLOCK)
            #if canImport(Darwin)
            var yes: Int32 = 1
            setsockopt(fd, SOL_SOCKET, SO_NOSIGPIPE, &yes, socklen_t(MemoryLayout<Int32>.size))
            #endif
            pending.append((fd, [], now + 2))
        }
        var keep: [(fd: Int32, data: [UInt8], deadline: Double)] = []
        for var connection in pending {
            var buffer = [UInt8](repeating: 0, count: 4096)
            var closed = false
            while connection.data.count < 4096 {
                let count = buffer.withUnsafeMutableBytes { recv(connection.fd, $0.baseAddress, $0.count, 0) }
                if count > 0 {
                    connection.data += buffer[0..<count]
                } else {
                    closed = count == 0
                    break
                }
            }
            if let request = Self.requestLine(connection.data, keepsQuery: keepsQuery) {
                let response = respond(request.method, request.path)
                Self.send(response, to: connection.fd)
                requests += 1
                closeDescriptor(connection.fd)
            } else if closed || connection.data.count >= 4096 || now >= connection.deadline {
                closeDescriptor(connection.fd)
            } else {
                keep.append(connection)
            }
        }
        pending = keep
    }

    /// Stops listening and drops waiting connections.
    public func close() {
        for connection in pending { closeDescriptor(connection.fd) }
        pending.removeAll()
        if listener >= 0 {
            closeDescriptor(listener)
            listener = -1
        }
    }

    /// The method and path of a complete request (its headers ended), or nil.
    static func requestLine(_ data: [UInt8], keepsQuery: Bool = false) -> (method: String, path: String)? {
        let text = String(decoding: data, as: UTF8.self)
        guard text.contains("\r\n\r\n") || text.contains("\n\n") else { return nil }
        let first = text.split(whereSeparator: \.isNewline).first.map(String.init) ?? ""
        let words = first.split(separator: " ")
        guard words.count >= 2 else { return ("", "") }
        var path = String(words[1])
        if !keepsQuery, let query = path.firstIndex(of: "?") { path = String(path[..<query]) }
        return (String(words[0]), path)
    }

    static func send(_ response: Response, to fd: Int32) {
        let reason = [200: "OK", 400: "Bad Request", 401: "Unauthorized", 404: "Not Found", 405: "Method Not Allowed", 409: "Conflict",
                      503: "Service Unavailable"][response.status] ?? "Status"
        let body = Array(response.body.utf8)
        let head = "HTTP/1.0 \(response.status) \(reason)\r\nContent-Type: \(response.contentType)\r\nContent-Length: \(body.count)\r\n"
            + "Cache-Control: no-store\r\nConnection: close\r\n\r\n"
        let bytes = Array(head.utf8) + body
        var sent = 0
        var attempts = 0
        while sent < bytes.count && attempts < 100 {
            #if canImport(Glibc)
            let count = bytes[sent...].withUnsafeBytes { Glibc.send(fd, $0.baseAddress, $0.count, Int32(MSG_NOSIGNAL)) }
            #else
            let count = bytes[sent...].withUnsafeBytes { Darwin.send(fd, $0.baseAddress, $0.count, 0) }
            #endif
            if count > 0 { sent += count } else { attempts += 1; usleep(1000) }
        }
    }

    static func address(host: String, port: UInt16) throws -> sockaddr_in {
        var address = sockaddr_in()
        #if canImport(Darwin)
        address.sin_len = UInt8(MemoryLayout<sockaddr_in>.size)
        #endif
        address.sin_family = sa_family_t(AF_INET)
        address.sin_port = port.bigEndian
        let name = host == "localhost" ? "127.0.0.1" : host
        guard inet_pton(AF_INET, name, &address.sin_addr) == 1 else { throw ServerError("'\(host)' isn't an IPv4 address") }
        return address
    }

    // MARK: Client

    /// `GET path` from `host`:`port` with a timeout: the status and body, or nil when nothing
    /// answered. For `--check-health` (a Docker HEALTHCHECK without curl) and tests.
    public static func get(host: String = "127.0.0.1", port: UInt16, path: String = "/healthz",
                           timeout: Double = 2) -> (status: Int, body: String)? {
        #if canImport(Glibc)
        let fd = socket(AF_INET, Int32(SOCK_STREAM.rawValue), 0)
        #else
        let fd = socket(AF_INET, SOCK_STREAM, 0)
        #endif
        guard fd >= 0, var address = try? address(host: host, port: port) else { return nil }
        defer { closeDescriptor(fd) }
        var time = timeval()
        time.tv_sec = .init(timeout)
        time.tv_usec = .init((timeout - floor(timeout)) * 1_000_000)
        setsockopt(fd, SOL_SOCKET, SO_RCVTIMEO, &time, socklen_t(MemoryLayout<timeval>.size))
        setsockopt(fd, SOL_SOCKET, SO_SNDTIMEO, &time, socklen_t(MemoryLayout<timeval>.size))
        #if canImport(Darwin)
        var yes: Int32 = 1
        setsockopt(fd, SOL_SOCKET, SO_NOSIGPIPE, &yes, socklen_t(MemoryLayout<Int32>.size))
        #endif
        let connected = withUnsafePointer(to: &address) {
            $0.withMemoryRebound(to: sockaddr.self, capacity: 1) { connect(fd, $0, socklen_t(MemoryLayout<sockaddr_in>.size)) }
        }
        guard connected == 0 else { return nil }
        let request = Array("GET \(path) HTTP/1.0\r\nHost: \(host)\r\n\r\n".utf8)
        #if canImport(Glibc)
        guard request.withUnsafeBytes({ Glibc.send(fd, $0.baseAddress, $0.count, Int32(MSG_NOSIGNAL)) }) == request.count else { return nil }
        #else
        guard request.withUnsafeBytes({ Darwin.send(fd, $0.baseAddress, $0.count, 0) }) == request.count else { return nil }
        #endif
        var response: [UInt8] = []
        var buffer = [UInt8](repeating: 0, count: 4096)
        while response.count < 1 << 20 {
            let count = buffer.withUnsafeMutableBytes { recv(fd, $0.baseAddress, $0.count, 0) }
            guard count > 0 else { break }
            response += buffer[0..<count]
        }
        let text = String(decoding: response, as: UTF8.self)
        guard let statusLine = text.split(separator: "\r\n").first, statusLine.hasPrefix("HTTP/"),
              let status = statusLine.split(separator: " ").dropFirst().first.flatMap({ Int($0) }) else { return nil }
        let body = text.range(of: "\r\n\r\n").map { String(text[$0.upperBound...]) } ?? ""
        return (status, body)
    }
}

/// `close(2)` (the endpoint's own `close()` hides the global one inside the class).
@inline(__always) func closeDescriptor(_ fd: Int32) {
    #if canImport(Darwin)
    _ = Darwin.close(fd)
    #else
    _ = Glibc.close(fd)
    #endif
}

/// A dedicated server's error, with a message for its log.
public struct ServerError: Error, CustomStringConvertible, Equatable {
    public let description: String
    public init(_ description: String) { self.description = description }
}
#endif
