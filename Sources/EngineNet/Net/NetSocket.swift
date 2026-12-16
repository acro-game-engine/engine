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
import ucrt
#endif

// Networking (ACRO_NEEDS item 4): a thin non-blocking socket over BSD sockets (macOS, Linux)
// and Winsock (Windows), the only file with per-platform socket calls. UDPTransport and the
// WebSocket transports are written against it. Addresses cross it as `NetAddress`, turned into
// the platform's `sockaddr` bytes by `NetAddress.sockaddrBytes(_:)` (tested on every platform
// through `SockaddrLayout`). IPv6 sockets are dual-stack (IPV6_V6ONLY off), so one socket bound
// to `::` serves IPv4 peers too, as IPv4-mapped addresses.

#if canImport(Darwin) || canImport(Glibc) || canImport(Musl) || canImport(Android) || os(Windows)

public struct NetSocketError: Error, CustomStringConvertible, Equatable {
    public var call: String
    public var code: Int32
    public init(_ call: String, _ code: Int32) {
        self.call = call
        self.code = code
    }
    public var description: String { "\(call) failed (error \(code))" }
}

final class NetSocket {
    #if os(Windows)
    typealias Handle = SOCKET
    typealias SockLen = Int32
    static let invalid: Handle = SOCKET.max
    #else
    typealias Handle = Int32
    typealias SockLen = socklen_t
    static let invalid: Handle = -1
    #endif

    enum Kind { case datagram, stream }

    private(set) var handle: Handle
    let family: NetAddress.Family

    /// This platform's sockaddr layout (see `NetAddress.SockaddrLayout`).
    static let layout: NetAddress.SockaddrLayout = {
        #if canImport(Darwin)
        return NetAddress.SockaddrLayout(lengthByte: true, inet: UInt16(AF_INET), inet6: UInt16(AF_INET6))
        #else
        return NetAddress.SockaddrLayout(lengthByte: false, inet: UInt16(AF_INET), inet6: UInt16(AF_INET6))
        #endif
    }()

    /// The last socket error (errno, or WSAGetLastError on Windows).
    static var lastError: Int32 {
        #if os(Windows)
        return WSAGetLastError()
        #else
        return errno
        #endif
    }

    /// Whether `code` means "try again later" (non-blocking call with nothing to do yet).
    static func isWouldBlock(_ code: Int32) -> Bool {
        #if os(Windows)
        return code == 10035 /* WSAEWOULDBLOCK */ || code == 10036 /* WSAEINPROGRESS */ || code == 10037 /* WSAEALREADY */
        #else
        return code == EAGAIN || code == EWOULDBLOCK || code == EINPROGRESS || code == EINTR || code == EALREADY
        #endif
    }

    /// Windows reports an ICMP "port unreachable" for an earlier datagram as an error on a later
    /// UDP receive; it says nothing about the socket.
    static func isTransientDatagramError(_ code: Int32) -> Bool {
        #if os(Windows)
        return code == 10054 /* WSAECONNRESET */ || code == 10040 /* WSAEMSGSIZE */ || code == 10052 /* WSAENETRESET */
        #else
        return code == ECONNREFUSED || code == EMSGSIZE
        #endif
    }

    #if os(Windows)
    private static let startup: Void = {
        var data = WSADATA()
        _ = WSAStartup(0x0202, &data)
    }()
    #endif

    /// A non-blocking socket. IPv6 sockets are dual-stack where the system allows it.
    init(family: NetAddress.Family, kind: Kind) throws {
        #if os(Windows)
        _ = Self.startup
        let domain = family == .ipv4 ? AF_INET : AF_INET6
        let handle = kind == .datagram ? WinSDK.socket(domain, SOCK_DGRAM, IPPROTO_UDP.rawValue)
                                       : WinSDK.socket(domain, SOCK_STREAM, IPPROTO_TCP.rawValue)
        #elseif canImport(Darwin)
        let domain = family == .ipv4 ? AF_INET : AF_INET6
        let handle = kind == .datagram ? Darwin.socket(domain, SOCK_DGRAM, IPPROTO_UDP) : Darwin.socket(domain, SOCK_STREAM, IPPROTO_TCP)
        #elseif canImport(Android)
        let domain = family == .ipv4 ? AF_INET : AF_INET6
        let handle = kind == .datagram ? Android.socket(domain, SOCK_DGRAM, Int32(IPPROTO_UDP)) : Android.socket(domain, SOCK_STREAM, Int32(IPPROTO_TCP))
        #else
        let domain = family == .ipv4 ? AF_INET : AF_INET6
        let handle = kind == .datagram ? socket(domain, Int32(SOCK_DGRAM.rawValue), Int32(IPPROTO_UDP))
                                       : socket(domain, Int32(SOCK_STREAM.rawValue), Int32(IPPROTO_TCP))
        #endif
        guard handle != Self.invalid else { throw NetSocketError("socket", Self.lastError) }
        self.handle = handle
        self.family = family
        kindIsStream = kind == .stream
        if family == .ipv6 { _ = setOption(level: 41 /* IPPROTO_IPV6 */, option: Self.ipv6OnlyOption, value: 0) }
        if kind == .stream {
            _ = setOption(level: 6 /* IPPROTO_TCP */, option: 1 /* TCP_NODELAY */, value: 1)
            #if canImport(Darwin)
            _ = setOption(level: SOL_SOCKET, option: SO_NOSIGPIPE, value: 1)
            #endif
        }
        #if os(Windows)
        if kind == .datagram {
            // SIO_UDP_CONNRESET off: an ICMP port unreachable must not fail later receives.
            var off: Int32 = 0
            var returned: DWORD = 0
            _ = WSAIoctl(handle, DWORD(0x9800_000C), &off, DWORD(4), nil, 0, &returned, nil, nil)
        }
        #endif
        try setNonBlocking()
    }

    private init(accepted handle: Handle, family: NetAddress.Family) {
        self.handle = handle
        self.family = family
    }

    deinit { close() }

    #if os(Windows)
    private static let ipv6OnlyOption: Int32 = 27
    #else
    private static let ipv6OnlyOption: Int32 = IPV6_V6ONLY
    #endif

    @discardableResult
    func setOption(level: Int32, option: Int32, value: Int32) -> Bool {
        var value = value
        #if os(Windows)
        return withUnsafePointer(to: &value) {
            $0.withMemoryRebound(to: CChar.self, capacity: 4) { setsockopt(handle, level, option, $0, 4) }
        } == 0
        #else
        return setsockopt(handle, level, option, &value, SockLen(4)) == 0
        #endif
    }

    private func setNonBlocking() throws {
        #if os(Windows)
        var mode: u_long = 1
        guard ioctlsocket(handle, Int32(bitPattern: 0x8004_667E) /* FIONBIO */, &mode) == 0 else {
            throw NetSocketError("ioctlsocket", Self.lastError)
        }
        #else
        guard fcntl(handle, F_SETFL, fcntl(handle, F_GETFL) | O_NONBLOCK) == 0 else { throw NetSocketError("fcntl", Self.lastError) }
        #endif
    }

    func close() {
        guard handle != Self.invalid else { return }
        #if os(Windows)
        _ = closesocket(handle)
        #elseif canImport(Darwin)
        _ = Darwin.close(handle)
        #elseif canImport(Glibc)
        _ = Glibc.close(handle)
        #elseif canImport(Android)
        _ = Android.close(handle)
        #else
        _ = Musl.close(handle)
        #endif
        handle = Self.invalid
    }

    var isOpen: Bool { handle != Self.invalid }

    /// `address` in this socket's family: IPv4 is mapped for an IPv6 socket; nil when it can't be
    /// (an IPv6 address for an IPv4 socket).
    func native(_ address: NetAddress) -> NetAddress? {
        if address.family == family { return address }
        if family == .ipv6 { return address.mappedToIPv6 }
        let unmapped = address.unmapped
        return unmapped.family == .ipv4 ? unmapped : nil
    }

    /// Calls `body` with `address` as a C sockaddr (in an aligned buffer).
    private func withSockaddr<T>(_ address: NetAddress, _ body: (UnsafePointer<sockaddr>, SockLen) -> T) -> T {
        let bytes = address.sockaddrBytes(Self.layout)
        let raw = UnsafeMutableRawPointer.allocate(byteCount: 128, alignment: 8)
        defer { raw.deallocate() }
        raw.initializeMemory(as: UInt8.self, repeating: 0, count: 128)
        bytes.withUnsafeBytes { raw.copyMemory(from: $0.baseAddress!, byteCount: bytes.count) }
        return body(UnsafePointer(raw.bindMemory(to: sockaddr.self, capacity: 1)), SockLen(bytes.count))
    }

    /// Reads a C sockaddr written by a call into a 128-byte buffer.
    private static func withAddressBuffer<T>(_ body: (UnsafeMutablePointer<sockaddr>, UnsafeMutablePointer<SockLen>) -> T) -> (T, NetAddress?) {
        let raw = UnsafeMutableRawPointer.allocate(byteCount: 128, alignment: 8)
        defer { raw.deallocate() }
        raw.initializeMemory(as: UInt8.self, repeating: 0, count: 128)
        var length = SockLen(128)
        let result = body(raw.bindMemory(to: sockaddr.self, capacity: 1), &length)
        let address = NetAddress(sockaddr: UnsafeRawBufferPointer(start: raw, count: min(Int(length), 128)), layout: layout)
        return (result, address?.unmapped)
    }

    func bind(_ address: NetAddress) throws {
        guard let address = native(address) else { throw NetSocketError("bind \(address) on an IPv4 socket", 0) }
        #if !os(Windows)
        if kindIsStream { _ = setOption(level: SOL_SOCKET, option: SO_REUSEADDR, value: 1) }
        #endif
        let result = withSockaddr(address) { pointer, length in
            #if os(Windows)
            WinSDK.bind(handle, pointer, length)
            #elseif canImport(Darwin)
            Darwin.bind(handle, pointer, length)
            #elseif canImport(Glibc)
            Glibc.bind(handle, pointer, length)
            #elseif canImport(Android)
            Android.bind(handle, pointer, length)
            #else
            Musl.bind(handle, pointer, length)
            #endif
        }
        guard result == 0 else { throw NetSocketError("bind \(address)", Self.lastError) }
    }

    /// Set for stream sockets before `bind` so a restarted server can take its port back.
    var kindIsStream = false

    func listen(backlog: Int32 = 64) throws {
        #if os(Windows)
        let result = WinSDK.listen(handle, backlog)
        #elseif canImport(Darwin)
        let result = Darwin.listen(handle, backlog)
        #elseif canImport(Glibc)
        let result = Glibc.listen(handle, backlog)
        #elseif canImport(Android)
        let result = Android.listen(handle, backlog)
        #else
        let result = Musl.listen(handle, backlog)
        #endif
        guard result == 0 else { throw NetSocketError("listen", Self.lastError) }
    }

    /// The address this socket is bound to (its port after binding port 0).
    var localAddress: NetAddress? {
        let (result, address) = Self.withAddressBuffer { pointer, length in getsockname(handle, pointer, length) }
        return result == 0 ? address : nil
    }

    /// A pending connection, or nil when none is waiting.
    func accept() -> (NetSocket, NetAddress)? {
        let (client, address) = Self.withAddressBuffer { pointer, length -> Handle in
            #if os(Windows)
            WinSDK.accept(handle, pointer, length)
            #elseif canImport(Darwin)
            Darwin.accept(handle, pointer, length)
            #elseif canImport(Glibc)
            Glibc.accept(handle, pointer, length)
            #elseif canImport(Android)
            Android.accept(handle, pointer, length)
            #else
            Musl.accept(handle, pointer, length)
            #endif
        }
        guard client != Self.invalid else { return nil }
        let socket = NetSocket(accepted: client, family: family)
        socket.kindIsStream = true
        // Linux doesn't pass O_NONBLOCK on to accepted sockets.
        do { try socket.setNonBlocking() } catch { return nil }
        _ = socket.setOption(level: 6, option: 1, value: 1) // TCP_NODELAY
        #if canImport(Darwin)
        _ = socket.setOption(level: SOL_SOCKET, option: SO_NOSIGPIPE, value: 1)
        #endif
        return (socket, address ?? NetAddress.any(family))
    }

    /// Starts connecting (non-blocking); `connectState` says when it's done.
    func connect(_ address: NetAddress) throws {
        guard let address = native(address) else { throw NetSocketError("connect to \(address) from an IPv4 socket", 0) }
        let result = withSockaddr(address) { pointer, length in
            #if os(Windows)
            WinSDK.connect(handle, pointer, length)
            #elseif canImport(Darwin)
            Darwin.connect(handle, pointer, length)
            #elseif canImport(Glibc)
            Glibc.connect(handle, pointer, length)
            #elseif canImport(Android)
            Android.connect(handle, pointer, length)
            #else
            Musl.connect(handle, pointer, length)
            #endif
        }
        if result != 0 {
            let code = Self.lastError
            guard Self.isWouldBlock(code) else { throw NetSocketError("connect to \(address)", code) }
        }
    }

    enum ConnectState: Equatable { case connecting, connected, failed(Int32) }

    /// Whether a `connect` finished: polls for writability without waiting.
    var connectState: ConnectState {
        #if os(Windows)
        var entry = WSAPOLLFD(fd: handle, events: 0x0010 /* POLLWRNORM */, revents: 0)
        let ready = WSAPoll(&entry, 1, 0)
        #else
        var entry = pollfd(fd: handle, events: Int16(POLLOUT), revents: 0)
        let ready = Self.poll(&entry, 1, 0)
        #endif
        if ready < 0 { return .failed(Self.lastError) }
        if ready == 0 { return .connecting }
        var error: Int32 = 0
        var length = SockLen(4)
        #if os(Windows)
        _ = withUnsafeMutablePointer(to: &error) {
            $0.withMemoryRebound(to: CChar.self, capacity: 4) { getsockopt(handle, SOL_SOCKET, SO_ERROR, $0, &length) }
        }
        #else
        _ = getsockopt(handle, SOL_SOCKET, SO_ERROR, &error, &length)
        #endif
        return error == 0 ? .connected : .failed(error)
    }

    #if !os(Windows)
    #if canImport(Darwin)
    private static let poll = Darwin.poll
    #elseif canImport(Glibc)
    private static let poll = Glibc.poll
    #elseif canImport(Android)
    private static let poll = Android.poll
    #else
    private static let poll = Musl.poll
    #endif
    #endif

    /// Sleeps the calling thread (a drain loop between polls).
    static func pause(milliseconds: Int) {
        #if os(Windows)
        Sleep(DWORD(milliseconds))
        #else
        usleep(UInt32(milliseconds * 1000))
        #endif
    }

    // MARK: Datagrams

    /// Sends one datagram; false when the system refused it (full buffer, unreachable).
    @discardableResult
    func send(_ bytes: UnsafeRawBufferPointer, to address: NetAddress) -> Bool {
        guard let address = native(address) else { return false }
        let sent = withSockaddr(address) { pointer, length -> Int in
            #if os(Windows)
            Int(sendto(handle, bytes.baseAddress?.assumingMemoryBound(to: CChar.self), Int32(bytes.count), 0, pointer, length))
            #elseif canImport(Android)
            // Bionic's sendto takes a non-optional buffer; an empty datagram reads nothing from it.
            sendto(handle, bytes.baseAddress ?? UnsafeRawPointer(bitPattern: 1)!, bytes.count, Int32(MSG_NOSIGNAL), pointer, length)
            #else
            sendto(handle, bytes.baseAddress, bytes.count, 0, pointer, length)
            #endif
        }
        return sent == bytes.count
    }

    enum DatagramResult {
        case datagram(Int, NetAddress)
        /// Nothing left to read.
        case empty
        /// An error for one datagram (Windows' ICMP reports); keep reading.
        case skipped
    }

    func receiveDatagram(into buffer: UnsafeMutableRawBufferPointer) -> DatagramResult {
        let (count, address) = Self.withAddressBuffer { pointer, length -> Int in
            #if os(Windows)
            Int(recvfrom(handle, buffer.baseAddress?.assumingMemoryBound(to: CChar.self), Int32(buffer.count), 0, pointer, length))
            #else
            recvfrom(handle, buffer.baseAddress, buffer.count, 0, pointer, length)
            #endif
        }
        if count < 0 {
            return Self.isTransientDatagramError(Self.lastError) ? .skipped : .empty
        }
        guard let address else { return .skipped }
        return .datagram(count, address)
    }

    // MARK: Streams

    enum StreamResult: Equatable {
        case bytes(Int)
        case wouldBlock
        /// The peer closed the connection, or it broke.
        case closed
    }

    func send(_ bytes: UnsafeRawBufferPointer) -> StreamResult {
        guard !bytes.isEmpty else { return .bytes(0) }
        #if os(Windows)
        let sent = Int(WinSDK.send(handle, bytes.baseAddress?.assumingMemoryBound(to: CChar.self), Int32(bytes.count), 0))
        #elseif canImport(Darwin)
        let sent = Darwin.send(handle, bytes.baseAddress, bytes.count, 0)
        #elseif canImport(Glibc)
        let sent = Glibc.send(handle, bytes.baseAddress, bytes.count, Int32(MSG_NOSIGNAL))
        #elseif canImport(Android)
        let sent = Android.send(handle, bytes.baseAddress!, bytes.count, Int32(MSG_NOSIGNAL))
        #else
        let sent = Musl.send(handle, bytes.baseAddress, bytes.count, Int32(MSG_NOSIGNAL))
        #endif
        if sent >= 0 { return .bytes(sent) }
        return Self.isWouldBlock(Self.lastError) ? .wouldBlock : .closed
    }

    func receive(into buffer: UnsafeMutableRawBufferPointer) -> StreamResult {
        #if os(Windows)
        let count = Int(WinSDK.recv(handle, buffer.baseAddress?.assumingMemoryBound(to: CChar.self), Int32(buffer.count), 0))
        #elseif canImport(Darwin)
        let count = Darwin.recv(handle, buffer.baseAddress, buffer.count, 0)
        #elseif canImport(Glibc)
        let count = Glibc.recv(handle, buffer.baseAddress, buffer.count, 0)
        #elseif canImport(Android)
        let count = Android.recv(handle, buffer.baseAddress, buffer.count, 0)
        #else
        let count = Musl.recv(handle, buffer.baseAddress, buffer.count, 0)
        #endif
        if count > 0 { return .bytes(count) }
        if count == 0 { return .closed }
        return Self.isWouldBlock(Self.lastError) ? .wouldBlock : .closed
    }

    /// The raw descriptor for TLS libraries (`SSL_set_fd` takes an int; Winsock handles fit).
    var descriptor: Int32 {
        #if os(Windows)
        return Int32(truncatingIfNeeded: handle)
        #else
        return handle
        #endif
    }
}

extension NetAddress.SockaddrLayout {
    /// This platform's layout.
    public static var current: NetAddress.SockaddrLayout { NetSocket.layout }
}

// MARK: Name resolution

extension NetAddress {
    /// `host` as addresses: a numeric address directly, else the system resolver's answers
    /// (IPv6 and IPv4, in its order of preference). Blocks while the resolver works.
    public static func resolve(host: String, port: UInt16) throws -> [NetAddress] {
        if let numeric = NetAddress(host: host, port: port) { return [numeric] }
        let name = host == "localhost" ? "localhost" : host
        #if os(Windows)
        _ = NetSocket.startupForResolver
        #endif
        var hints = addrinfo()
        hints.ai_family = 0 // AF_UNSPEC
        #if os(Windows)
        hints.ai_socktype = SOCK_DGRAM
        #elseif canImport(Darwin) || canImport(Android)
        hints.ai_socktype = SOCK_DGRAM
        #else
        hints.ai_socktype = Int32(SOCK_DGRAM.rawValue)
        #endif
        var result: UnsafeMutablePointer<addrinfo>?
        let status = getaddrinfo(name, nil, &hints, &result)
        guard status == 0 else { throw NetSocketError("resolve \(host)", Int32(status)) }
        defer { freeaddrinfo(result) }
        var addresses: [NetAddress] = []
        var entry = result
        while let info = entry {
            if let pointer = info.pointee.ai_addr {
                let raw = UnsafeRawBufferPointer(start: UnsafeRawPointer(pointer), count: Int(info.pointee.ai_addrlen))
                if var address = NetAddress(sockaddr: raw, layout: NetSocket.layout) {
                    address.port = port
                    if !addresses.contains(address) { addresses.append(address) }
                }
            }
            entry = info.pointee.ai_next
        }
        guard !addresses.isEmpty else { throw NetSocketError("resolve \(host)", 0) }
        return addresses
    }
}

#if os(Windows)
extension NetSocket {
    static let startupForResolver: Void = {
        var data = WSADATA()
        _ = WSAStartup(0x0202, &data)
    }()
}
#endif

#endif
