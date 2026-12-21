#if canImport(Darwin)
import Darwin
#elseif canImport(Glibc)
import Glibc
#endif
@testable import Engine
import Foundation
import Testing

#if canImport(Darwin) || canImport(Glibc)
/// `AcroHTTPDownloadTransport`: large bodies (over `send`'s 4 MB) with progress, over both the
/// socket transport (Linux, Windows) and URLSession (Apple), against a one-shot local server.
@Suite struct HTTPDownloadTests {
    /// Serves `response` to the first connection, written in 64 KB pieces, then closes it.
    final class OneShotServer: @unchecked Sendable {
        let port: Int
        private let listener: Int32

        init(response: [UInt8]) throws {
            #if canImport(Darwin)
            let listener = socket(AF_INET, SOCK_STREAM, 0)
            #else
            let listener = socket(AF_INET, Int32(SOCK_STREAM.rawValue), 0)
            #endif
            self.listener = listener
            var address = sockaddr_in()
            address.sin_family = sa_family_t(AF_INET)
            address.sin_addr.s_addr = inet_addr("127.0.0.1")
            address.sin_port = 0
            let size = socklen_t(MemoryLayout<sockaddr_in>.size)
            let bound = withUnsafePointer(to: &address) { $0.withMemoryRebound(to: sockaddr.self, capacity: 1) { bind(listener, $0, size) } }
            guard bound == 0, listen(listener, 1) == 0 else { throw CocoaError(.fileReadUnknown) }
            var actual = sockaddr_in()
            var length = size
            _ = withUnsafeMutablePointer(to: &actual) { $0.withMemoryRebound(to: sockaddr.self, capacity: 1) { getsockname(listener, $0, &length) } }
            port = Int(UInt16(bigEndian: actual.sin_port))
            Thread.detachNewThread {
                let connection = accept(listener, nil, nil)
                guard connection >= 0 else { return }
                // The client may hang up mid-body (a refused download): no SIGPIPE for the test process.
                #if canImport(Darwin)
                var on: Int32 = 1
                setsockopt(connection, SOL_SOCKET, SO_NOSIGPIPE, &on, socklen_t(MemoryLayout<Int32>.size))
                let flags: Int32 = 0
                #else
                let flags = Int32(MSG_NOSIGNAL)
                #endif
                // Read the request head before answering.
                var request: [UInt8] = []
                var buffer = [UInt8](repeating: 0, count: 4096)
                while !String(decoding: request, as: UTF8.self).contains("\r\n\r\n") {
                    let n = recv(connection, &buffer, buffer.count, 0)
                    if n <= 0 { break }
                    request += buffer[0..<n]
                }
                var sent = 0
                while sent < response.count {
                    let end = min(sent + 65536, response.count)
                    let n = response[sent..<end].withUnsafeBytes { send(connection, $0.baseAddress, $0.count, flags) }
                    if n <= 0 { break }
                    sent += n
                }
                close(connection)
                close(listener)
            }
        }
    }

    /// Bytes 0, 1, … 250, 0, 1, … (a pattern a truncation or reordering would break).
    static func body(_ count: Int) -> [UInt8] { (0..<count).map { UInt8($0 % 251) } }

    final class Progress: @unchecked Sendable {
        private let lock = NSLock()
        private var calls: [(Int, Int?)] = []
        func record(_ received: Int, _ expected: Int?) { lock.lock(); calls.append((received, expected)); lock.unlock() }
        var all: [(Int, Int?)] { lock.lock(); defer { lock.unlock() }; return calls }
    }

    static func wait(_ transport: any AcroHTTPDownloadTransport, _ url: String, progress: Progress,
                     maxBytes: Int = AcroHTTP.maxDownloadBytes) throws -> AcroHTTPResponse {
        let done = DispatchSemaphore(value: 0)
        nonisolated(unsafe) var outcome: Result<AcroHTTPResponse, AcroLoginError>?
        transport.download(AcroHTTPRequest(method: "GET", url: url, timeout: 30), maxBytes: maxBytes,
                           progress: { progress.record($0, $1) }) { result in
            outcome = result
            done.signal()
        }
        _ = done.wait(timeout: .now() + 90)  // generous: the whole suite runs in parallel
        return try #require(outcome).get()
    }

    @Test func socketTransportDownloadsLargeBodiesWithProgress() throws {
        let body = Self.body(10_000_000)
        let server = try OneShotServer(response: Array("HTTP/1.1 200 OK\r\nContent-Length: \(body.count)\r\n\r\n".utf8) + body)
        let progress = Progress()
        let response = try Self.wait(SocketHTTPTransport(), "http://127.0.0.1:\(server.port)/archive", progress: progress)
        #expect(response.status == 200 && response.body == body)
        let calls = progress.all
        #expect(calls.count > 10, "progress as the body arrives")
        #expect(calls.allSatisfy { $0.1 == body.count })
        #expect(zip(calls, calls.dropFirst()).allSatisfy { $0.0 <= $1.0 }, "never goes back")
        #expect(calls.last?.0 == body.count)
    }

    @Test func socketTransportReadsChunkedBodiesAndKeepsSendsLimit() throws {
        let body = Self.body(300_000)
        var chunked: [UInt8] = Array("HTTP/1.1 200 OK\r\nTransfer-Encoding: chunked\r\n\r\n".utf8)
        for start in stride(from: 0, to: body.count, by: 70_000) {
            let piece = body[start..<min(start + 70_000, body.count)]
            chunked += Array("\(String(piece.count, radix: 16))\r\n".utf8) + piece + [13, 10]
        }
        chunked += Array("0\r\n\r\n".utf8)
        let server = try OneShotServer(response: chunked)
        let progress = Progress()
        let response = try Self.wait(SocketHTTPTransport(), "http://127.0.0.1:\(server.port)/", progress: progress)
        #expect(response.body == body)
        #expect(progress.all.last?.0 == body.count)

        // A body over `maxBytes` fails instead of filling memory.
        let big = Self.body(2_000_000)
        let refusing = try OneShotServer(response: Array("HTTP/1.1 200 OK\r\nContent-Length: \(big.count)\r\n\r\n".utf8) + big)
        #expect(throws: AcroLoginError.self) {
            _ = try Self.wait(SocketHTTPTransport(), "http://127.0.0.1:\(refusing.port)/", progress: Progress(), maxBytes: 1_000_000)
        }
    }

    #if canImport(Darwin)
    @Test func urlSessionTransportDownloadsWithProgress() throws {
        let body = Self.body(6_000_000)
        let server = try OneShotServer(response: Array("HTTP/1.1 200 OK\r\nContent-Length: \(body.count)\r\n\r\n".utf8) + body)
        let progress = Progress()
        let response = try Self.wait(URLSessionHTTPTransport(), "http://127.0.0.1:\(server.port)/archive", progress: progress)
        #expect(response.status == 200 && response.body == body)
        #expect(progress.all.last.map { $0.0 == body.count && $0.1 == body.count } == true)
    }
    #endif
}
#endif
