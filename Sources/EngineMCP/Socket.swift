import Foundation
#if canImport(Darwin)
import Darwin
#elseif canImport(Glibc)
import Glibc
#elseif canImport(Android)
import Android
#elseif canImport(Musl)
import Musl
#elseif os(Windows)
import WinSDK
#endif

// A blocking TCP socket over BSD sockets (macOS, Linux) or Winsock (Windows): just what a
// loopback HTTP server needs. Each connection is served by its own thread.

package enum SocketError: Error, CustomStringConvertible {
    case failed(String, Int32)

    package var description: String {
        switch self {
        case .failed(let call, let code): "\(call) failed (error \(code))"
        }
    }
}

package struct Socket: @unchecked Sendable {
    #if os(Windows)
    package typealias Handle = SOCKET
    static let invalid: Handle = SOCKET.max
    #else
    package typealias Handle = Int32
    static let invalid: Handle = -1
    #endif

    package let handle: Handle

    package init(handle: Handle) {
        self.handle = handle
    }

    private static var lastError: Int32 {
        #if os(Windows)
        WSAGetLastError()
        #else
        errno
        #endif
    }

    /// A socket listening on 127.0.0.1:`port` (0: any free port).
    /// Listens on `host` (an IPv4 address; 127.0.0.1 by default: nothing off the machine connects)
    /// and `port` (0: any free port).
    package static func listen(port: UInt16, host: String = "127.0.0.1") throws -> Socket {
        #if os(Windows)
        var wsa = WSADATA()
        _ = WSAStartup(0x0202, &wsa)
        let handle = WinSDK.socket(AF_INET, SOCK_STREAM, IPPROTO_TCP.rawValue)
        #elseif canImport(Glibc) || canImport(Musl)
        let handle = socket(AF_INET, Int32(SOCK_STREAM.rawValue), 0)
        #else
        let handle = socket(AF_INET, SOCK_STREAM, 0)
        #endif
        guard handle != invalid else { throw SocketError.failed("socket", lastError) }
        let socket = Socket(handle: handle)
        #if !os(Windows)
        // Lets a restarted editor take its port back while old connections are in TIME_WAIT.
        // (On Windows SO_REUSEADDR would let another process steal a port in use.)
        var yes: Int32 = 1
        setsockopt(handle, SOL_SOCKET, SO_REUSEADDR, &yes, socklen_t(MemoryLayout<Int32>.size))
        #endif

        var address = sockaddr_in()
        #if canImport(Darwin)
        address.sin_len = UInt8(MemoryLayout<sockaddr_in>.size)
        #endif
        address.sin_family = sa_family_t(AF_INET)
        address.sin_port = port.bigEndian
        guard let ipv4 = Self.ipv4(host) else {
            socket.close()
            throw SocketError.failed("'\(host)' isn't an IPv4 address", 0)
        }
        #if os(Windows)
        address.sin_addr.S_un.S_addr = ipv4.bigEndian
        #else
        address.sin_addr.s_addr = ipv4.bigEndian
        #endif
        let bound = withUnsafePointer(to: &address) {
            $0.withMemoryRebound(to: sockaddr.self, capacity: 1) {
                bind(handle, $0, socklen_t(MemoryLayout<sockaddr_in>.size))
            }
        }
        guard bound == 0 else {
            let code = lastError
            socket.close()
            throw SocketError.failed("bind to \(host):\(port)", code)
        }
        #if os(Windows)
        let listening = WinSDK.listen(handle, 64)
        #else
        let listening = cListen(handle, 64)
        #endif
        guard listening == 0 else {
            let code = lastError
            socket.close()
            throw SocketError.failed("listen", code)
        }
        return socket
    }

    /// `host` ("192.168.1.5") as a host-order IPv4 address, or nil.
    static func ipv4(_ host: String) -> UInt32? {
        let parts = host.split(separator: ".", omittingEmptySubsequences: false).map { UInt32($0) }
        guard parts.count == 4, parts.allSatisfy({ $0 != nil && $0! < 256 }) else { return nil }
        return parts.reduce(0) { $0 << 8 | $1! }
    }

    /// A connection to `host` (an IPv4 address) : `port`; throws when nothing accepts it.
    package static func connect(host: String = "127.0.0.1", port: UInt16) throws -> Socket {
        #if os(Windows)
        var wsa = WSADATA()
        _ = WSAStartup(0x0202, &wsa)
        let handle = WinSDK.socket(AF_INET, SOCK_STREAM, IPPROTO_TCP.rawValue)
        #elseif canImport(Glibc) || canImport(Musl)
        let handle = socket(AF_INET, Int32(SOCK_STREAM.rawValue), 0)
        #else
        let handle = socket(AF_INET, SOCK_STREAM, 0)
        #endif
        guard handle != invalid else { throw SocketError.failed("socket", lastError) }
        let socket = Socket(handle: handle)
        guard let ipv4 = ipv4(host) else {
            socket.close()
            throw SocketError.failed("'\(host)' isn't an IPv4 address", 0)
        }
        var address = sockaddr_in()
        #if canImport(Darwin)
        address.sin_len = UInt8(MemoryLayout<sockaddr_in>.size)
        #endif
        address.sin_family = sa_family_t(AF_INET)
        address.sin_port = port.bigEndian
        #if os(Windows)
        address.sin_addr.S_un.S_addr = ipv4.bigEndian
        #else
        address.sin_addr.s_addr = ipv4.bigEndian
        #endif
        let connected = withUnsafePointer(to: &address) {
            $0.withMemoryRebound(to: sockaddr.self, capacity: 1) {
                cConnect(handle, $0, socklen_t(MemoryLayout<sockaddr_in>.size))
            }
        }
        guard connected == 0 else {
            let code = lastError
            socket.close()
            throw SocketError.failed("connect to \(host):\(port)", code)
        }
        #if canImport(Darwin)
        var yes: Int32 = 1
        setsockopt(handle, SOL_SOCKET, SO_NOSIGPIPE, &yes, socklen_t(MemoryLayout<Int32>.size))
        #endif
        return socket
    }

    /// Whether something accepts connections on the IPv6 loopback address [::1]:`port` (a server
    /// there takes `localhost` from browsers that try IPv6 first). False on Windows.
    package static func acceptsOnIPv6Loopback(port: UInt16) -> Bool {
        #if os(Windows)
        return false
        #else
        #if canImport(Glibc) || canImport(Musl)
        let handle = socket(AF_INET6, Int32(SOCK_STREAM.rawValue), 0)
        #else
        let handle = socket(AF_INET6, SOCK_STREAM, 0)
        #endif
        guard handle != invalid else { return false }
        defer { _ = cClose(handle) }
        var address = sockaddr_in6()
        #if canImport(Darwin)
        address.sin6_len = UInt8(MemoryLayout<sockaddr_in6>.size)
        #endif
        address.sin6_family = sa_family_t(AF_INET6)
        address.sin6_port = port.bigEndian
        address.sin6_addr = in6addr_loopback
        let connected = withUnsafePointer(to: &address) {
            $0.withMemoryRebound(to: sockaddr.self, capacity: 1) {
                cConnect(handle, $0, socklen_t(MemoryLayout<sockaddr_in6>.size))
            }
        }
        return connected == 0
        #endif
    }

    /// The local port (after binding to port 0).
    package var port: UInt16 {
        var address = sockaddr_in()
        var length = socklen_t(MemoryLayout<sockaddr_in>.size)
        let result = withUnsafeMutablePointer(to: &address) {
            $0.withMemoryRebound(to: sockaddr.self, capacity: 1) { getsockname(handle, $0, &length) }
        }
        return result == 0 ? UInt16(bigEndian: address.sin_port) : 0
    }

    /// Waits for a connection; nil once the socket was closed.
    package func accept() -> Socket? {
        #if os(Windows)
        let client = WinSDK.accept(handle, nil, nil)
        #else
        let client = cAccept(handle, nil, nil)
        #endif
        guard client != Self.invalid else { return nil }
        let socket = Socket(handle: client)
        #if canImport(Darwin)
        var yes: Int32 = 1
        setsockopt(client, SOL_SOCKET, SO_NOSIGPIPE, &yes, socklen_t(MemoryLayout<Int32>.size))
        #endif
        return socket
    }

    /// Makes `receive` give up after `seconds` without data.
    package func setReceiveTimeout(_ seconds: Int) {
        #if os(Windows)
        var milliseconds = DWORD(seconds * 1000)
        _ = withUnsafePointer(to: &milliseconds) {
            $0.withMemoryRebound(to: CChar.self, capacity: MemoryLayout<DWORD>.size) {
                setsockopt(handle, SOL_SOCKET, SO_RCVTIMEO, $0, Int32(MemoryLayout<DWORD>.size))
            }
        }
        #else
        var timeout = timeval(tv_sec: seconds, tv_usec: 0)
        setsockopt(handle, SOL_SOCKET, SO_RCVTIMEO, &timeout, socklen_t(MemoryLayout<timeval>.size))
        #endif
    }

    /// Reads what is available (blocking until something is): nil at end of stream, on an
    /// error or after the receive timeout.
    package func receive(maxLength: Int = 64 * 1024) -> Data? {
        var buffer = [UInt8](repeating: 0, count: maxLength)
        let count = buffer.withUnsafeMutableBytes { raw -> Int in
            #if os(Windows)
            Int(recv(handle, raw.baseAddress?.assumingMemoryBound(to: CChar.self), Int32(maxLength), 0))
            #else
            recv(handle, raw.baseAddress, maxLength, 0)
            #endif
        }
        return count > 0 ? Data(buffer[0..<count]) : nil
    }

    /// Writes all of `data`; false if the connection broke.
    @discardableResult
    package func send(_ data: Data) -> Bool {
        data.withUnsafeBytes { raw -> Bool in
            var offset = 0
            while offset < raw.count {
                let pointer = raw.baseAddress! + offset
                #if os(Windows)
                let sent = Int(WinSDK.send(handle, pointer.assumingMemoryBound(to: CChar.self), Int32(raw.count - offset), 0))
                #elseif canImport(Glibc) || canImport(Musl) || canImport(Android)
                let sent = cSend(handle, pointer, raw.count - offset, Int32(MSG_NOSIGNAL))
                #else
                let sent = cSend(handle, pointer, raw.count - offset, 0)
                #endif
                if sent <= 0 { return false }
                offset += sent
            }
            return true
        }
    }

    package func close() {
        #if os(Windows)
        _ = closesocket(handle)
        #else
        _ = shutdown(handle, Int32(SHUT_RDWR))
        _ = cClose(handle)
        #endif
    }
}

#if os(Windows)
private typealias socklen_t = Int32
private let cConnect = WinSDK.connect
private typealias sa_family_t = ADDRESS_FAMILY
#else
// The C functions under names that don't collide with `Socket`'s methods.
#if canImport(Darwin)
private let cListen = Darwin.listen
private let cAccept = Darwin.accept
private let cSend = Darwin.send
private let cClose = Darwin.close
private let cConnect = Darwin.connect
#elseif canImport(Glibc)
private let cListen = Glibc.listen
private let cAccept = Glibc.accept
private let cSend = Glibc.send
private let cClose = Glibc.close
private let cConnect = Glibc.connect
#elseif canImport(Android)
private let cListen = Android.listen
private let cAccept = Android.accept
private let cSend = Android.send
private let cClose = Android.close
private let cConnect = Android.connect
#elseif canImport(Musl)
private let cListen = Musl.listen
private let cAccept = Musl.accept
private let cSend = Musl.send
private let cClose = Musl.close
private let cConnect = Musl.connect
#endif
#endif
