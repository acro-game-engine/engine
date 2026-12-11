// Networking (ACRO_NEEDS item 4): IP addresses and endpoints in plain Swift, for every transport.
//
// `NetAddress` is an IPv4 or IPv6 address with a port, parsed and printed without the C library
// (`inet_pton` differs between POSIX and Winsock and doesn't exist on WASI), and turned into the
// bytes of a C `sockaddr_in` / `sockaddr_in6` for each platform's layout (`SockaddrLayout`), so
// the code that builds and reads socket addresses is the same, and tested the same, on macOS,
// Linux and Windows. IPv4 addresses can be written as IPv4-mapped IPv6 (`::ffff:a.b.c.d`), which
// is how a dual-stack IPv6 socket sends to and hears from IPv4 peers.

/// An IPv4 or IPv6 address and a port.
public struct NetAddress: Hashable, Sendable, CustomStringConvertible {
    public enum Family: Sendable, Hashable { case ipv4, ipv6 }

    public var family: Family
    /// 4 bytes (IPv4) or 16 bytes (IPv6), network order.
    public var bytes: [UInt8]
    public var port: UInt16
    /// The IPv6 scope (interface index) for link-local addresses; 0 otherwise.
    public var scopeID: UInt32

    public init(ipv4 bytes: [UInt8], port: UInt16) {
        precondition(bytes.count == 4)
        family = .ipv4
        self.bytes = bytes
        self.port = port
        scopeID = 0
    }

    public init(ipv6 bytes: [UInt8], port: UInt16, scopeID: UInt32 = 0) {
        precondition(bytes.count == 16)
        family = .ipv6
        self.bytes = bytes
        self.port = port
        self.scopeID = scopeID
    }

    public static func loopback(_ family: Family, port: UInt16 = 0) -> NetAddress {
        family == .ipv4 ? NetAddress(ipv4: [127, 0, 0, 1], port: port) : NetAddress(ipv6: Array(repeating: 0, count: 15) + [1], port: port)
    }

    /// `0.0.0.0` or `::`: every interface.
    public static func any(_ family: Family, port: UInt16 = 0) -> NetAddress {
        family == .ipv4 ? NetAddress(ipv4: [0, 0, 0, 0], port: port) : NetAddress(ipv6: Array(repeating: 0, count: 16), port: port)
    }

    /// A numeric address (`127.0.0.1`, `::1`, `[::1]`, `fe80::1%4`, `::ffff:10.0.0.1`), nil if
    /// `host` isn't one (a host name needs `NetAddress.resolve`).
    public init?(host: String, port: UInt16) {
        var text = Substring(host)
        if text.hasPrefix("["), text.hasSuffix("]") { text = text.dropFirst().dropLast() }
        if let v4 = Self.parseIPv4(text) {
            self.init(ipv4: v4, port: port)
            return
        }
        var scope: UInt32 = 0
        if let percent = text.firstIndex(of: "%") {
            guard let value = UInt32(text[text.index(after: percent)...]) else { return nil }
            scope = value
            text = text[..<percent]
        }
        guard let v6 = Self.parseIPv6(text) else { return nil }
        self.init(ipv6: v6, port: port, scopeID: scope)
    }

    /// `host:port`, `[v6]:port`, or a bare host (then `defaultPort`). Host names are kept as
    /// text for `resolve`; nil when the port isn't a number.
    public static func splitEndpoint(_ endpoint: String, defaultPort: UInt16) -> (host: String, port: UInt16)? {
        if endpoint.hasPrefix("[") {
            guard let close = endpoint.firstIndex(of: "]") else { return nil }
            let host = String(endpoint[endpoint.index(after: endpoint.startIndex)..<close])
            let rest = endpoint[endpoint.index(after: close)...]
            if rest.isEmpty { return (host, defaultPort) }
            guard rest.hasPrefix(":"), let port = UInt16(rest.dropFirst()) else { return nil }
            return (host, port)
        }
        let colons = endpoint.filter { $0 == ":" }.count
        if colons == 1, let colon = endpoint.firstIndex(of: ":") {
            guard let port = UInt16(endpoint[endpoint.index(after: colon)...]) else { return nil }
            return (String(endpoint[..<colon]), port)
        }
        return (endpoint, defaultPort) // a bare IPv4 / name, or a bare IPv6 address (several colons)
    }

    /// This address as IPv6: IPv4 becomes IPv4-mapped (`::ffff:a.b.c.d`), for a dual-stack socket.
    public var mappedToIPv6: NetAddress {
        guard family == .ipv4 else { return self }
        return NetAddress(ipv6: Array(repeating: 0, count: 10) + [0xFF, 0xFF] + bytes, port: port)
    }

    /// An IPv4-mapped IPv6 address as IPv4 (what a dual-stack socket reports for IPv4 peers);
    /// anything else unchanged.
    public var unmapped: NetAddress {
        guard family == .ipv6, bytes[0..<10].allSatisfy({ $0 == 0 }), bytes[10] == 0xFF, bytes[11] == 0xFF else { return self }
        return NetAddress(ipv4: Array(bytes[12..<16]), port: port)
    }

    public var isLoopback: Bool {
        switch family {
        case .ipv4: return bytes[0] == 127
        case .ipv6: return bytes == Self.loopback(.ipv6).bytes || (unmapped.family == .ipv4 && unmapped.isLoopback)
        }
    }

    /// The address without the port (`127.0.0.1`, `::1`, `fe80::1%4`).
    public var host: String {
        switch family {
        case .ipv4: return bytes.map(String.init).joined(separator: ".")
        case .ipv6: return Self.formatIPv6(bytes) + (scopeID != 0 ? "%\(scopeID)" : "")
        }
    }

    /// `127.0.0.1:7777` or `[::1]:7777`.
    public var description: String { family == .ipv4 ? "\(host):\(port)" : "[\(host)]:\(port)" }

    // MARK: sockaddr bytes

    /// How a platform lays out `sockaddr_in` / `sockaddr_in6`. Both start with the address
    /// family: BSD (macOS) has a length byte and a one-byte family, Linux and Windows a 16-bit
    /// family in host order (little-endian on every supported CPU). Then the port (big-endian),
    /// and for IPv4 the address and 8 zero bytes (16 in all); for IPv6 the flow info, the
    /// address and the scope id (28 in all). The family numbers differ: AF_INET6 is 30 on macOS,
    /// 10 on Linux and 23 on Windows.
    public struct SockaddrLayout: Sendable, Equatable {
        public var lengthByte: Bool
        public var inet: UInt16
        public var inet6: UInt16
        public init(lengthByte: Bool, inet: UInt16, inet6: UInt16) {
            self.lengthByte = lengthByte
            self.inet = inet
            self.inet6 = inet6
        }
        public static let bsd = SockaddrLayout(lengthByte: true, inet: 2, inet6: 30)
        public static let linux = SockaddrLayout(lengthByte: false, inet: 2, inet6: 10)
        public static let windows = SockaddrLayout(lengthByte: false, inet: 2, inet6: 23)
    }

    /// The `sockaddr_in` (16 bytes) or `sockaddr_in6` (28 bytes) for this address.
    public func sockaddrBytes(_ layout: SockaddrLayout) -> [UInt8] {
        var out: [UInt8] = []
        let size = family == .ipv4 ? 16 : 28
        let familyValue = family == .ipv4 ? layout.inet : layout.inet6
        if layout.lengthByte {
            out += [UInt8(size), UInt8(familyValue)]
        } else {
            out += [UInt8(familyValue & 0xFF), UInt8(familyValue >> 8)]
        }
        out += [UInt8(port >> 8), UInt8(port & 0xFF)]
        if family == .ipv4 {
            out += bytes + [UInt8](repeating: 0, count: 8)
        } else {
            out += [0, 0, 0, 0] + bytes
            withUnsafeBytes(of: scopeID.littleEndian) { out += $0 } // host order (little-endian)
        }
        return out
    }

    /// Reads a `sockaddr_in` / `sockaddr_in6`; nil for other families or short buffers.
    public init?(sockaddr raw: UnsafeRawBufferPointer, layout: SockaddrLayout) {
        guard raw.count >= 8 else { return nil }
        let familyValue = layout.lengthByte ? UInt16(raw[1]) : UInt16(raw[0]) | UInt16(raw[1]) << 8
        let port = UInt16(raw[2]) << 8 | UInt16(raw[3])
        if familyValue == layout.inet, raw.count >= 8 {
            self.init(ipv4: Array(raw[4..<8]), port: port)
        } else if familyValue == layout.inet6, raw.count >= 28 {
            let scope = UInt32(raw[24]) | UInt32(raw[25]) << 8 | UInt32(raw[26]) << 16 | UInt32(raw[27]) << 24
            self.init(ipv6: Array(raw[8..<24]), port: port, scopeID: scope)
        } else {
            return nil
        }
    }

    // MARK: Parsing and printing

    static func parseIPv4<S: StringProtocol>(_ text: S) -> [UInt8]? {
        let parts = text.split(separator: ".", omittingEmptySubsequences: false)
        guard parts.count == 4 else { return nil }
        var out: [UInt8] = []
        for part in parts {
            guard !part.isEmpty, part.count <= 3, part.allSatisfy({ $0.isASCII && $0.isNumber }),
                  let value = UInt8(part) else { return nil }
            out.append(value)
        }
        return out
    }

    static func parseIPv6<S: StringProtocol>(_ text: S) -> [UInt8]? {
        guard text.contains(":") else { return nil }
        // Split at "::" (at most once) into the groups before and after the gap.
        let chars = Array(text)
        var halves: [String] = []
        var current = ""
        var index = 0
        while index < chars.count {
            if chars[index] == ":", index + 1 < chars.count, chars[index + 1] == ":" {
                halves.append(current)
                current = ""
                index += 2
            } else {
                current.append(chars[index])
                index += 1
            }
        }
        halves.append(current)
        guard halves.count <= 2 else { return nil }
        func groups(_ part: String, allowIPv4Tail: Bool) -> [UInt8]? {
            if part.isEmpty { return [] }
            let pieces = part.split(separator: ":", omittingEmptySubsequences: false)
            var out: [UInt8] = []
            for (index, piece) in pieces.enumerated() {
                if index == pieces.count - 1, allowIPv4Tail, piece.contains(".") {
                    guard let v4 = parseIPv4(piece) else { return nil }
                    out += v4
                    continue
                }
                guard (1...4).contains(piece.count), let value = UInt16(piece, radix: 16) else { return nil }
                out += [UInt8(value >> 8), UInt8(value & 0xFF)]
            }
            return out
        }
        if halves.count == 1 {
            guard let all = groups(halves[0], allowIPv4Tail: true), all.count == 16 else { return nil }
            return all
        }
        guard let head = groups(halves[0], allowIPv4Tail: false), let tail = groups(halves[1], allowIPv4Tail: true),
              head.count + tail.count <= 14 else { return nil }
        return head + [UInt8](repeating: 0, count: 16 - head.count - tail.count) + tail
    }

    /// RFC 5952: lowercase, leading zeros dropped, the longest run of two or more zero groups
    /// as `::` (the first if tied), IPv4-mapped addresses with a dotted tail.
    static func formatIPv6(_ bytes: [UInt8]) -> String {
        if bytes[0..<10].allSatisfy({ $0 == 0 }), bytes[10] == 0xFF, bytes[11] == 0xFF {
            return "::ffff:" + bytes[12..<16].map(String.init).joined(separator: ".")
        }
        let groups = (0..<8).map { UInt16(bytes[$0 * 2]) << 8 | UInt16(bytes[$0 * 2 + 1]) }
        var bestStart = -1, bestLength = 0, start = -1
        for index in 0...8 {
            if index < 8, groups[index] == 0 {
                if start < 0 { start = index }
            } else if start >= 0 {
                if index - start > bestLength { bestStart = start; bestLength = index - start }
                start = -1
            }
        }
        if bestLength < 2 { return groups.map { String($0, radix: 16) }.joined(separator: ":") }
        let head = groups[0..<bestStart].map { String($0, radix: 16) }.joined(separator: ":")
        let tail = groups[(bestStart + bestLength)...].map { String($0, radix: 16) }.joined(separator: ":")
        return head + "::" + tail
    }
}
