// Networking: the parts of HTTP/3 (RFC 9114), QPACK (RFC 9204) and WebTransport over HTTP/3
// (draft-ietf-webtrans-http3-02, what Chromium speaks) that a WebTransport session with
// datagrams needs, in plain Swift: QUIC variable-length integers, HTTP/3 frames and SETTINGS,
// QPACK header blocks with the static table only (both sides announce no dynamic table) and
// Huffman-decoded strings, the session-close capsule, and HTTP datagrams (RFC 9297: the session's
// quarter stream id, then the payload). QUIC itself is ngtcp2 (CQuic, WebTransportTransport.swift);
// browsers have all of this built in (WebTransportClientTransport+Web.swift).
//
// A session: the client and the server each open a control stream with SETTINGS
// (ENABLE_CONNECT_PROTOCOL, H3_DATAGRAM, ENABLE_WEBTRANSPORT), the client sends an extended
// CONNECT (`:method CONNECT`, `:protocol webtransport`, `:scheme https`, `:authority`, `:path`) on
// a bidirectional stream, the server answers `:status 200`; that stream's id / 4 prefixes every
// datagram of the session. A WT_CLOSE_SESSION capsule (code, reason) on the CONNECT stream and
// its FIN end the session.

/// A WebTransport server's URL: `https://host[:port][/path]`, optionally with the SHA-256 of a
/// self-signed certificate the browser should accept (`#sha256=<64 hex digits>`, passed as
/// `serverCertificateHashes`; the certificate must be ECDSA and valid for at most 14 days).
public struct WebTransportURL: Equatable, Sendable, CustomStringConvertible {
    public var host: String
    public var port: UInt16
    public var path: String
    public var certificateHash: [UInt8]?

    public init(host: String, port: UInt16, path: String = "/", certificateHash: [UInt8]? = nil) {
        self.host = host
        self.port = port
        self.path = path
        self.certificateHash = certificateHash
    }

    public init?(_ text: String) {
        guard text.hasPrefix("https://") else { return nil }
        var rest = Substring(text.dropFirst(8))
        var hash: [UInt8]?
        if let sharp = rest.firstIndex(of: "#") {
            let fragment = rest[rest.index(after: sharp)...]
            rest = rest[..<sharp]
            guard fragment.hasPrefix("sha256="), let bytes = WebTransportURL.hexBytes(fragment.dropFirst(7)), bytes.count == 32 else { return nil }
            hash = bytes
        }
        var path = "/"
        if let slash = rest.firstIndex(of: "/") {
            path = String(rest[slash...])
            rest = rest[..<slash]
        }
        guard !rest.isEmpty, let (host, port) = NetAddress.splitEndpoint(String(rest), defaultPort: 443), !host.isEmpty else { return nil }
        self.init(host: host, port: port, path: path, certificateHash: hash)
    }

    /// The `:authority` (host, and the port unless 443).
    public var authority: String {
        let name = host.contains(":") ? "[\(host)]" : host
        return port == 443 ? name : "\(name):\(port)"
    }

    /// The URL without the hash (what `new WebTransport(...)` takes).
    public var url: String { "https://\(authority)\(path)" }

    public var description: String {
        guard let certificateHash else { return url }
        return url + "#sha256=" + WebTransportURL.hex(certificateHash)
    }

    static func hex(_ bytes: [UInt8]) -> String {
        let digits = Array("0123456789abcdef")
        return String(bytes.flatMap { [digits[Int($0 >> 4)], digits[Int($0 & 15)]] })
    }

    static func hexBytes<S: StringProtocol>(_ text: S) -> [UInt8]? {
        let characters = Array(text.utf8).filter { $0 != UInt8(ascii: ":") }
        guard characters.count % 2 == 0 else { return nil }
        func value(_ c: UInt8) -> UInt8? {
            switch c {
            case 48...57: c - 48
            case 97...102: c - 87
            case 65...70: c - 55
            default: nil
            }
        }
        var out: [UInt8] = []
        var i = 0
        while i < characters.count {
            guard let high = value(characters[i]), let low = value(characters[i + 1]) else { return nil }
            out.append(high << 4 | low)
            i += 2
        }
        return out
    }
}

/// QUIC variable-length integers (RFC 9000 section 16): 1, 2, 4 or 8 bytes, the top two bits of
/// the first byte giving the length.
public enum QUICVarint {
    public static let max: UInt64 = (1 << 62) - 1

    public static func append(_ value: UInt64, to out: inout [UInt8]) {
        precondition(value <= max, "varint out of range")
        switch value {
        case 0..<64: out.append(UInt8(value))
        case 64..<16384: out += [UInt8(0x40 | value >> 8), UInt8(value & 0xFF)]
        case 16384..<(1 << 30): for i in (0..<4).reversed() { out.append(UInt8(truncatingIfNeeded: value >> (8 * UInt64(i))) | (i == 3 ? 0x80 : 0)) }
        default: for i in (0..<8).reversed() { out.append(UInt8(truncatingIfNeeded: value >> (8 * UInt64(i))) | (i == 7 ? 0xC0 : 0)) }
        }
    }

    public static func encode(_ value: UInt64) -> [UInt8] {
        var out: [UInt8] = []
        append(value, to: &out)
        return out
    }

    /// Reads one at `offset` (advanced past it); nil when the bytes end first.
    public static func read(_ bytes: [UInt8], at offset: inout Int) -> UInt64? {
        guard offset < bytes.count else { return nil }
        let length = 1 << Int(bytes[offset] >> 6)
        guard offset + length <= bytes.count else { return nil }
        var value = UInt64(bytes[offset] & 0x3F)
        for i in 1..<length { value = value << 8 | UInt64(bytes[offset + i]) }
        offset += length
        return value
    }
}

public enum HTTP3 {
    // Frame types.
    public static let data: UInt64 = 0x00
    public static let headers: UInt64 = 0x01
    public static let settings: UInt64 = 0x04
    public static let goaway: UInt64 = 0x07
    // Unidirectional stream types.
    public static let controlStream: UInt64 = 0x00
    public static let qpackEncoderStream: UInt64 = 0x02
    public static let qpackDecoderStream: UInt64 = 0x03
    /// WebTransport's own streams (not used: datagrams only) start with these.
    public static let webTransportUniStream: UInt64 = 0x54
    public static let webTransportBidiStream: UInt64 = 0x41
    // Settings.
    public static let settingQPACKMaxTableCapacity: UInt64 = 0x01
    public static let settingQPACKBlockedStreams: UInt64 = 0x07
    public static let settingEnableConnectProtocol: UInt64 = 0x08
    public static let settingH3Datagram: UInt64 = 0x33
    public static let settingEnableWebTransport: UInt64 = 0x2B60_3742
    // Errors (application error codes of the QUIC connection).
    public static let noError: UInt64 = 0x100
    public static let generalProtocolError: UInt64 = 0x101
    public static let requestRejected: UInt64 = 0x10B
    /// WebTransport's session-close capsule: a 32-bit error code, then a UTF-8 reason (at most 1024 bytes).
    public static let closeWebTransportSessionCapsule: UInt64 = 0x2843
    public static let drainWebTransportSessionCapsule: UInt64 = 0x78AE

    /// What both sides announce: extended CONNECT, HTTP datagrams, WebTransport (draft 02); no QPACK dynamic table.
    public static let webTransportSettings: [(UInt64, UInt64)] = [
        (settingEnableConnectProtocol, 1), (settingH3Datagram, 1), (settingEnableWebTransport, 1),
    ]

    public static func frame(_ type: UInt64, _ payload: [UInt8]) -> [UInt8] {
        var out = QUICVarint.encode(type)
        QUICVarint.append(UInt64(payload.count), to: &out)
        return out + payload
    }

    public static func settingsFrame(_ settings: [(UInt64, UInt64)]) -> [UInt8] {
        var payload: [UInt8] = []
        for (id, value) in settings {
            QUICVarint.append(id, to: &payload)
            QUICVarint.append(value, to: &payload)
        }
        return frame(Self.settings, payload)
    }

    public static func parseSettings(_ payload: [UInt8]) -> [UInt64: UInt64]? {
        var settings: [UInt64: UInt64] = [:]
        var offset = 0
        while offset < payload.count {
            guard let id = QUICVarint.read(payload, at: &offset), let value = QUICVarint.read(payload, at: &offset) else { return nil }
            settings[id] = value
        }
        return settings
    }

    /// A capsule (RFC 9297): type, length, value.
    public static func capsule(_ type: UInt64, _ value: [UInt8]) -> [UInt8] { frame(type, value) }

    /// The WT_CLOSE_SESSION capsule for `code` and `reason` (cut to 1024 bytes).
    public static func closeSessionCapsule(code: UInt32, reason: String) -> [UInt8] {
        var value = [UInt8(code >> 24), UInt8(code >> 16 & 0xFF), UInt8(code >> 8 & 0xFF), UInt8(code & 0xFF)]
        value += Array(reason.utf8.prefix(1024))
        return capsule(closeWebTransportSessionCapsule, value)
    }

    /// Parses a WT_CLOSE_SESSION capsule's value.
    public static func parseCloseSession(_ value: [UInt8]) -> (code: UInt32, reason: String)? {
        guard value.count >= 4 else { return nil }
        let code = UInt32(value[0]) << 24 | UInt32(value[1]) << 16 | UInt32(value[2]) << 8 | UInt32(value[3])
        return (code, String(decoding: value[4...], as: UTF8.self))
    }

    /// Splits a stream's bytes into frames (or capsules: the same shape) as they arrive.
    public struct FrameReader {
        public private(set) var buffer: [UInt8] = []
        /// Frames longer than this are an error (nothing in a session is big).
        public var maxFrame = 64 * 1024
        public private(set) var failed = false

        public init() {}

        public mutating func append(_ bytes: [UInt8]) { buffer += bytes }

        /// The next complete frame, or nil until more bytes arrive (or after a malformed one: `failed`).
        public mutating func next() -> (type: UInt64, payload: [UInt8])? {
            guard !failed else { return nil }
            var offset = 0
            guard let type = QUICVarint.read(buffer, at: &offset), let length = QUICVarint.read(buffer, at: &offset) else { return nil }
            guard length <= UInt64(maxFrame) else {
                failed = true
                return nil
            }
            guard offset + Int(length) <= buffer.count else { return nil }
            let payload = Array(buffer[offset..<offset + Int(length)])
            buffer.removeFirst(offset + Int(length))
            return (type, payload)
        }

        /// A leading stream-type varint (unidirectional streams), once it has arrived.
        public mutating func takeVarint() -> UInt64? {
            var offset = 0
            guard let value = QUICVarint.read(buffer, at: &offset) else { return nil }
            buffer.removeFirst(offset)
            return value
        }
    }

    /// An HTTP datagram of the session on `sessionStream`: its quarter stream id, then the payload.
    public static func datagram(sessionStream: Int64, _ payload: [UInt8]) -> [UInt8] {
        QUICVarint.encode(UInt64(sessionStream) / 4) + payload
    }

    /// The session stream and payload of an HTTP datagram.
    public static func parseDatagram(_ bytes: [UInt8]) -> (sessionStream: Int64, payload: [UInt8])? {
        var offset = 0
        guard let quarter = QUICVarint.read(bytes, at: &offset), quarter < UInt64(Int64.max / 4) else { return nil }
        return (Int64(quarter * 4), Array(bytes[offset...]))
    }
}

public enum QPACKError: Error, Equatable {
    case malformed(String)
    case dynamicTable
}

/// QPACK header blocks without a dynamic table: static-table references and literals, strings
/// Huffman-coded or not (encoded here without Huffman).
public enum QPACK {
    /// Encodes `fields` (exact static-table matches are indexed, other names referenced when the
    /// table has them, the rest literal).
    public static func encode(_ fields: [(String, String)]) -> [UInt8] {
        var out: [UInt8] = [0, 0] // required insert count 0, base 0
        for (name, value) in fields {
            if let index = staticTable.firstIndex(where: { $0.0 == name && $0.1 == value }) {
                appendInteger(UInt64(index), prefixBits: 6, firstByte: 0xC0, to: &out) // 11xxxxxx: indexed, static
            } else if let index = staticTable.firstIndex(where: { $0.0 == name }) {
                appendInteger(UInt64(index), prefixBits: 4, firstByte: 0x50, to: &out) // 0101xxxx: literal, static name
                appendString(value, prefixBits: 7, firstByte: 0, to: &out)
            } else {
                appendString(name, prefixBits: 3, firstByte: 0x20, to: &out) // 0010xxxx: literal name
                appendString(value, prefixBits: 7, firstByte: 0, to: &out)
            }
        }
        return out
    }

    /// Decodes a header block; throws on dynamic-table references (never announced) and malformed blocks.
    public static func decode(_ block: [UInt8]) throws -> [(String, String)] {
        var offset = 0
        let insertCount = try readInteger(block, &offset, prefixBits: 8)
        _ = try readInteger(block, &offset, prefixBits: 7) // delta base
        guard insertCount == 0 else { throw QPACKError.dynamicTable }
        var fields: [(String, String)] = []
        while offset < block.count {
            let first = block[offset]
            if first & 0x80 != 0 { // indexed field line
                guard first & 0x40 != 0 else { throw QPACKError.dynamicTable }
                let index = try readInteger(block, &offset, prefixBits: 6)
                guard index < UInt64(staticTable.count) else { throw QPACKError.malformed("static index \(index)") }
                fields.append(staticTable[Int(index)])
            } else if first & 0x40 != 0 { // literal with name reference
                guard first & 0x10 != 0 else { throw QPACKError.dynamicTable }
                let index = try readInteger(block, &offset, prefixBits: 4)
                guard index < UInt64(staticTable.count) else { throw QPACKError.malformed("static index \(index)") }
                fields.append((staticTable[Int(index)].0, try readString(block, &offset, prefixBits: 7)))
            } else if first & 0x20 != 0 { // literal with literal name
                let name = try readString(block, &offset, prefixBits: 3)
                fields.append((name, try readString(block, &offset, prefixBits: 7)))
            } else {
                throw QPACKError.dynamicTable // post-base references
            }
        }
        return fields
    }

    static func appendInteger(_ value: UInt64, prefixBits: Int, firstByte: UInt8, to out: inout [UInt8]) {
        let limit = UInt64(1 << prefixBits) - 1
        if value < limit {
            out.append(firstByte | UInt8(value))
            return
        }
        out.append(firstByte | UInt8(limit))
        var rest = value - limit
        while rest >= 128 {
            out.append(UInt8(rest & 0x7F) | 0x80)
            rest >>= 7
        }
        out.append(UInt8(rest))
    }

    static func appendString(_ text: String, prefixBits: Int, firstByte: UInt8, to out: inout [UInt8]) {
        let bytes = Array(text.utf8)
        appendInteger(UInt64(bytes.count), prefixBits: prefixBits, firstByte: firstByte, to: &out) // H = 0
        out += bytes
    }

    static func readInteger(_ bytes: [UInt8], _ offset: inout Int, prefixBits: Int) throws -> UInt64 {
        guard offset < bytes.count else { throw QPACKError.malformed("truncated integer") }
        let limit = UInt64(1 << prefixBits) - 1
        var value = UInt64(bytes[offset]) & limit
        offset += 1
        guard value == limit else { return value }
        var shift: UInt64 = 0
        while true {
            guard offset < bytes.count, shift < 56 else { throw QPACKError.malformed("integer") }
            let byte = bytes[offset]
            offset += 1
            value += UInt64(byte & 0x7F) << shift
            shift += 7
            if byte & 0x80 == 0 { return value }
        }
    }

    /// A string whose Huffman flag is the bit above the length's prefix.
    static func readString(_ bytes: [UInt8], _ offset: inout Int, prefixBits: Int) throws -> String {
        guard offset < bytes.count else { throw QPACKError.malformed("truncated string") }
        let huffman = bytes[offset] & UInt8(1 << prefixBits) != 0
        let length = try readInteger(bytes, &offset, prefixBits: prefixBits)
        guard length <= UInt64(bytes.count - offset) else { throw QPACKError.malformed("string length") }
        let raw = Array(bytes[offset..<offset + Int(length)])
        offset += Int(length)
        return String(decoding: huffman ? try huffmanDecode(raw) : raw, as: UTF8.self)
    }

    /// Decodes HPACK / QPACK Huffman (RFC 7541 appendix B).
    public static func huffmanDecode(_ bytes: [UInt8]) throws -> [UInt8] {
        var out: [UInt8] = []
        var code: UInt32 = 0
        var bits = 0
        for byte in bytes {
            for i in (0..<8).reversed() {
                code = code << 1 | UInt32(byte >> UInt8(i) & 1)
                bits += 1
                if let symbol = huffmanSymbols[HuffmanKey(bits: bits, code: code)] {
                    guard symbol < 256 else { throw QPACKError.malformed("Huffman EOS") }
                    out.append(UInt8(symbol))
                    code = 0
                    bits = 0
                } else if bits > 30 {
                    throw QPACKError.malformed("Huffman code")
                }
            }
        }
        // Padding: at most 7 bits, all ones (a prefix of EOS).
        guard bits <= 7, code == (1 << UInt32(bits)) - 1 else { throw QPACKError.malformed("Huffman padding") }
        return out
    }

    /// Encodes HPACK / QPACK Huffman (for tests).
    public static func huffmanEncode(_ bytes: [UInt8]) -> [UInt8] {
        var out: [UInt8] = []
        var accumulator: UInt64 = 0
        var bits = 0
        for byte in bytes {
            let (length, code) = huffmanCodes[Int(byte)]
            accumulator = accumulator << UInt64(length) | UInt64(code)
            bits += length
            while bits >= 8 {
                out.append(UInt8(truncatingIfNeeded: accumulator >> UInt64(bits - 8)))
                bits -= 8
            }
        }
        if bits > 0 { out.append(UInt8(truncatingIfNeeded: accumulator << UInt64(8 - bits)) | UInt8(0xFF >> bits)) }
        return out
    }

    private struct HuffmanKey: Hashable {
        var bits: Int
        var code: UInt32
    }

    private static let huffmanSymbols: [HuffmanKey: Int] = {
        var map: [HuffmanKey: Int] = [:]
        for (symbol, entry) in huffmanCodes.enumerated() { map[HuffmanKey(bits: entry.0, code: entry.1)] = symbol }
        return map
    }()

    /// RFC 7541 appendix B: (bit length, code) per symbol, 256 = EOS.
    static let huffmanCodes: [(Int, UInt32)] = [
        (13, 0x1FF8), (23, 0x7FFFD8), (28, 0xFFFFFE2), (28, 0xFFFFFE3), (28, 0xFFFFFE4), (28, 0xFFFFFE5), (28, 0xFFFFFE6), (28, 0xFFFFFE7),
        (28, 0xFFFFFE8), (24, 0xFFFFEA), (30, 0x3FFFFFFC), (28, 0xFFFFFE9), (28, 0xFFFFFEA), (30, 0x3FFFFFFD), (28, 0xFFFFFEB), (28, 0xFFFFFEC),
        (28, 0xFFFFFED), (28, 0xFFFFFEE), (28, 0xFFFFFEF), (28, 0xFFFFFF0), (28, 0xFFFFFF1), (28, 0xFFFFFF2), (30, 0x3FFFFFFE), (28, 0xFFFFFF3),
        (28, 0xFFFFFF4), (28, 0xFFFFFF5), (28, 0xFFFFFF6), (28, 0xFFFFFF7), (28, 0xFFFFFF8), (28, 0xFFFFFF9), (28, 0xFFFFFFA), (28, 0xFFFFFFB),
        (6, 0x14), (10, 0x3F8), (10, 0x3F9), (12, 0xFFA), (13, 0x1FF9), (6, 0x15), (8, 0xF8), (11, 0x7FA),
        (10, 0x3FA), (10, 0x3FB), (8, 0xF9), (11, 0x7FB), (8, 0xFA), (6, 0x16), (6, 0x17), (6, 0x18),
        (5, 0x0), (5, 0x1), (5, 0x2), (6, 0x19), (6, 0x1A), (6, 0x1B), (6, 0x1C), (6, 0x1D),
        (6, 0x1E), (6, 0x1F), (7, 0x5C), (8, 0xFB), (15, 0x7FFC), (6, 0x20), (12, 0xFFB), (10, 0x3FC),
        (13, 0x1FFA), (6, 0x21), (7, 0x5D), (7, 0x5E), (7, 0x5F), (7, 0x60), (7, 0x61), (7, 0x62),
        (7, 0x63), (7, 0x64), (7, 0x65), (7, 0x66), (7, 0x67), (7, 0x68), (7, 0x69), (7, 0x6A),
        (7, 0x6B), (7, 0x6C), (7, 0x6D), (7, 0x6E), (7, 0x6F), (7, 0x70), (7, 0x71), (7, 0x72),
        (8, 0xFC), (7, 0x73), (8, 0xFD), (13, 0x1FFB), (19, 0x7FFF0), (13, 0x1FFC), (14, 0x3FFC), (6, 0x22),
        (15, 0x7FFD), (5, 0x3), (6, 0x23), (5, 0x4), (6, 0x24), (5, 0x5), (6, 0x25), (6, 0x26),
        (6, 0x27), (5, 0x6), (7, 0x74), (7, 0x75), (6, 0x28), (6, 0x29), (6, 0x2A), (5, 0x7),
        (6, 0x2B), (7, 0x76), (6, 0x2C), (5, 0x8), (5, 0x9), (6, 0x2D), (7, 0x77), (7, 0x78),
        (7, 0x79), (7, 0x7A), (7, 0x7B), (15, 0x7FFE), (11, 0x7FC), (14, 0x3FFD), (13, 0x1FFD), (28, 0xFFFFFFC),
        (20, 0xFFFE6), (22, 0x3FFFD2), (20, 0xFFFE7), (20, 0xFFFE8), (22, 0x3FFFD3), (22, 0x3FFFD4), (22, 0x3FFFD5), (23, 0x7FFFD9),
        (22, 0x3FFFD6), (23, 0x7FFFDA), (23, 0x7FFFDB), (23, 0x7FFFDC), (23, 0x7FFFDD), (23, 0x7FFFDE), (24, 0xFFFFEB), (23, 0x7FFFDF),
        (24, 0xFFFFEC), (24, 0xFFFFED), (22, 0x3FFFD7), (23, 0x7FFFE0), (24, 0xFFFFEE), (23, 0x7FFFE1), (23, 0x7FFFE2), (23, 0x7FFFE3),
        (23, 0x7FFFE4), (21, 0x1FFFDC), (22, 0x3FFFD8), (23, 0x7FFFE5), (22, 0x3FFFD9), (23, 0x7FFFE6), (23, 0x7FFFE7), (24, 0xFFFFEF),
        (22, 0x3FFFDA), (21, 0x1FFFDD), (20, 0xFFFE9), (22, 0x3FFFDB), (22, 0x3FFFDC), (23, 0x7FFFE8), (23, 0x7FFFE9), (21, 0x1FFFDE),
        (23, 0x7FFFEA), (22, 0x3FFFDD), (22, 0x3FFFDE), (24, 0xFFFFF0), (21, 0x1FFFDF), (22, 0x3FFFDF), (23, 0x7FFFEB), (23, 0x7FFFEC),
        (21, 0x1FFFE0), (21, 0x1FFFE1), (22, 0x3FFFE0), (21, 0x1FFFE2), (23, 0x7FFFED), (22, 0x3FFFE1), (23, 0x7FFFEE), (23, 0x7FFFEF),
        (20, 0xFFFEA), (22, 0x3FFFE2), (22, 0x3FFFE3), (22, 0x3FFFE4), (23, 0x7FFFF0), (22, 0x3FFFE5), (22, 0x3FFFE6), (23, 0x7FFFF1),
        (26, 0x3FFFFE0), (26, 0x3FFFFE1), (20, 0xFFFEB), (19, 0x7FFF1), (22, 0x3FFFE7), (23, 0x7FFFF2), (22, 0x3FFFE8), (25, 0x1FFFFEC),
        (26, 0x3FFFFE2), (26, 0x3FFFFE3), (26, 0x3FFFFE4), (27, 0x7FFFFDE), (27, 0x7FFFFDF), (26, 0x3FFFFE5), (24, 0xFFFFF1), (25, 0x1FFFFED),
        (19, 0x7FFF2), (21, 0x1FFFE3), (26, 0x3FFFFE6), (27, 0x7FFFFE0), (27, 0x7FFFFE1), (26, 0x3FFFFE7), (27, 0x7FFFFE2), (24, 0xFFFFF2),
        (21, 0x1FFFE4), (21, 0x1FFFE5), (26, 0x3FFFFE8), (26, 0x3FFFFE9), (28, 0xFFFFFFD), (27, 0x7FFFFE3), (27, 0x7FFFFE4), (27, 0x7FFFFE5),
        (20, 0xFFFEC), (24, 0xFFFFF3), (20, 0xFFFED), (21, 0x1FFFE6), (22, 0x3FFFE9), (21, 0x1FFFE7), (21, 0x1FFFE8), (23, 0x7FFFF3),
        (22, 0x3FFFEA), (22, 0x3FFFEB), (25, 0x1FFFFEE), (25, 0x1FFFFEF), (24, 0xFFFFF4), (24, 0xFFFFF5), (26, 0x3FFFFEA), (23, 0x7FFFF4),
        (26, 0x3FFFFEB), (27, 0x7FFFFE6), (26, 0x3FFFFEC), (26, 0x3FFFFED), (27, 0x7FFFFE7), (27, 0x7FFFFE8), (27, 0x7FFFFE9), (27, 0x7FFFFEA),
        (27, 0x7FFFFEB), (28, 0xFFFFFFE), (27, 0x7FFFFEC), (27, 0x7FFFFED), (27, 0x7FFFFEE), (27, 0x7FFFFEF), (27, 0x7FFFFF0), (26, 0x3FFFFEE),
        (30, 0x3FFFFFFF),
    ]

    /// RFC 9204 appendix A.
    public static let staticTable: [(String, String)] = [
        (":authority", ""), (":path", "/"), ("age", "0"), ("content-disposition", ""),
        ("content-length", "0"), ("cookie", ""), ("date", ""), ("etag", ""),
        ("if-modified-since", ""), ("if-none-match", ""), ("last-modified", ""), ("link", ""),
        ("location", ""), ("referer", ""), ("set-cookie", ""), (":method", "CONNECT"),
        (":method", "DELETE"), (":method", "GET"), (":method", "HEAD"), (":method", "OPTIONS"),
        (":method", "POST"), (":method", "PUT"), (":scheme", "http"), (":scheme", "https"),
        (":status", "103"), (":status", "200"), (":status", "304"), (":status", "404"),
        (":status", "503"), ("accept", "*/*"), ("accept", "application/dns-message"), ("accept-encoding", "gzip, deflate, br"),
        ("accept-ranges", "bytes"), ("access-control-allow-headers", "cache-control"), ("access-control-allow-headers", "content-type"), ("access-control-allow-origin", "*"),
        ("cache-control", "max-age=0"), ("cache-control", "max-age=2592000"), ("cache-control", "max-age=604800"), ("cache-control", "no-cache"),
        ("cache-control", "no-store"), ("cache-control", "public, max-age=31536000"), ("content-encoding", "br"), ("content-encoding", "gzip"),
        ("content-type", "application/dns-message"), ("content-type", "application/javascript"), ("content-type", "application/json"), ("content-type", "application/x-www-form-urlencoded"),
        ("content-type", "image/gif"), ("content-type", "image/jpeg"), ("content-type", "image/png"), ("content-type", "text/css"),
        ("content-type", "text/html; charset=utf-8"), ("content-type", "text/plain"), ("content-type", "text/plain;charset=utf-8"), ("range", "bytes=0-"),
        ("strict-transport-security", "max-age=31536000"), ("strict-transport-security", "max-age=31536000; includesubdomains"), ("strict-transport-security", "max-age=31536000; includesubdomains; preload"), ("vary", "accept-encoding"),
        ("vary", "origin"), ("x-content-type-options", "nosniff"), ("x-xss-protection", "1; mode=block"), (":status", "100"),
        (":status", "204"), (":status", "206"), (":status", "302"), (":status", "400"),
        (":status", "403"), (":status", "421"), (":status", "425"), (":status", "500"),
        ("accept-language", ""), ("access-control-allow-credentials", "FALSE"), ("access-control-allow-credentials", "TRUE"), ("access-control-allow-headers", "*"),
        ("access-control-allow-methods", "get"), ("access-control-allow-methods", "get, post, options"), ("access-control-allow-methods", "options"), ("access-control-expose-headers", "content-length"),
        ("access-control-request-headers", "content-type"), ("access-control-request-method", "get"), ("access-control-request-method", "post"), ("alt-svc", "clear"),
        ("authorization", ""), ("content-security-policy", "script-src 'none'; object-src 'none'; base-uri 'none'"), ("early-data", "1"), ("expect-ct", ""),
        ("forwarded", ""), ("if-range", ""), ("origin", ""), ("purpose", "prefetch"),
        ("server", ""), ("timing-allow-origin", "*"), ("upgrade-insecure-requests", "1"), ("user-agent", ""),
        ("x-forwarded-for", ""), ("x-frame-options", "deny"), ("x-frame-options", "sameorigin"),
    ]
}
