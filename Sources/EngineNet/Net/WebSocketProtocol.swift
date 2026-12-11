// Networking (ACRO_NEEDS item 4): the WebSocket protocol (RFC 6455) in plain Swift, shared by
// the server listener (WebSocketServerTransport) and the native client
// (WebSocketClientTransport); browsers speak it themselves. Each NetTransport datagram is one
// binary message. Only what that needs: the HTTP/1.1 upgrade handshake (SHA-1 and base64 for
// Sec-WebSocket-Accept), frames with masking, fragmented messages, ping / pong and close.
// Text messages are ignored; extensions (permessage-deflate) are not negotiated.

public enum WebSocketProtocol {
    /// The subprotocol Acro clients offer (`Sec-WebSocket-Protocol`); servers accept clients
    /// that offer none too.
    public static let subprotocol = "acro.net"
    static let acceptGUID = "258EAFA5-E914-47DA-95CA-C5AB0DC85B11"
    /// Requests longer than this are refused (the upgrade request is a few hundred bytes).
    static let maxHeaderBytes = 8192

    /// `Sec-WebSocket-Accept` for a `Sec-WebSocket-Key`.
    public static func acceptKey(for key: String) -> String {
        base64(sha1(Array((key + acceptGUID).utf8)))
    }

    // MARK: Handshake

    /// A parsed upgrade request.
    public struct UpgradeRequest: Equatable, Sendable {
        public var path: String
        public var key: String
        public var protocols: [String]
        public var host: String?
    }

    public enum HandshakeError: Error, Equatable {
        case incomplete
        case tooLong
        case notUpgrade(String)
    }

    /// Parses an HTTP upgrade request at the start of `bytes`: the request and the number of
    /// bytes it took, `.incomplete` until the blank line arrived.
    public static func parseUpgradeRequest(_ bytes: [UInt8]) throws -> (UpgradeRequest, Int) {
        guard let end = headerEnd(bytes) else {
            throw bytes.count > maxHeaderBytes ? HandshakeError.tooLong : HandshakeError.incomplete
        }
        let lines = String(decoding: bytes[0..<end - 4], as: UTF8.self).split(separator: "\r\n", omittingEmptySubsequences: false)
        guard let first = lines.first else { throw HandshakeError.notUpgrade("empty request") }
        let parts = first.split(separator: " ")
        guard parts.count == 3, parts[0] == "GET", parts[2].hasPrefix("HTTP/1.") else {
            throw HandshakeError.notUpgrade("not a GET request: \(first.prefix(60))")
        }
        let headers = parseHeaders(lines.dropFirst())
        guard headers["upgrade"]?.lowercased() == "websocket" else { throw HandshakeError.notUpgrade("no Upgrade: websocket") }
        guard headers["connection"]?.lowercased().split(separator: ",").contains(where: { $0.trimmed == "upgrade" }) == true else {
            throw HandshakeError.notUpgrade("no Connection: Upgrade")
        }
        guard headers["sec-websocket-version"] == "13" else { throw HandshakeError.notUpgrade("Sec-WebSocket-Version is not 13") }
        guard let key = headers["sec-websocket-key"], !key.isEmpty else { throw HandshakeError.notUpgrade("no Sec-WebSocket-Key") }
        let protocols = (headers["sec-websocket-protocol"] ?? "").split(separator: ",").map { String($0.trimmed) }.filter { !$0.isEmpty }
        return (UpgradeRequest(path: String(parts[1]), key: key, protocols: protocols, host: headers["host"]), end)
    }

    /// The server's `101 Switching Protocols` answer.
    public static func upgradeResponse(for request: UpgradeRequest) -> [UInt8] {
        var text = "HTTP/1.1 101 Switching Protocols\r\nUpgrade: websocket\r\nConnection: Upgrade\r\n"
        text += "Sec-WebSocket-Accept: \(acceptKey(for: request.key))\r\n"
        if request.protocols.contains(subprotocol) { text += "Sec-WebSocket-Protocol: \(subprotocol)\r\n" }
        return Array((text + "\r\n").utf8)
    }

    /// An HTTP error answer (then the server closes the connection).
    public static func errorResponse(status: String, message: String) -> [UInt8] {
        let body = message + "\n"
        return Array("HTTP/1.1 \(status)\r\nContent-Type: text/plain\r\nContent-Length: \(body.utf8.count)\r\nConnection: close\r\n\r\n\(body)".utf8)
    }

    /// The client's upgrade request.
    public static func upgradeRequest(host: String, path: String, key: String) -> [UInt8] {
        Array(("GET \(path) HTTP/1.1\r\nHost: \(host)\r\nUpgrade: websocket\r\nConnection: Upgrade\r\n"
            + "Sec-WebSocket-Key: \(key)\r\nSec-WebSocket-Version: 13\r\nSec-WebSocket-Protocol: \(subprotocol)\r\n\r\n").utf8)
    }

    /// Checks the server's answer at the start of `bytes`; the number of bytes it took.
    public static func parseUpgradeResponse(_ bytes: [UInt8], key: String) throws -> Int {
        guard let end = headerEnd(bytes) else {
            throw bytes.count > maxHeaderBytes ? HandshakeError.tooLong : HandshakeError.incomplete
        }
        let lines = String(decoding: bytes[0..<end - 4], as: UTF8.self).split(separator: "\r\n", omittingEmptySubsequences: false)
        guard let first = lines.first, first.split(separator: " ").dropFirst().first == "101" else {
            throw HandshakeError.notUpgrade("server answered \(lines.first.map(String.init) ?? "nothing")")
        }
        let headers = parseHeaders(lines.dropFirst())
        guard headers["sec-websocket-accept"] == acceptKey(for: key) else { throw HandshakeError.notUpgrade("wrong Sec-WebSocket-Accept") }
        return end
    }

    static func headerEnd(_ bytes: [UInt8]) -> Int? {
        guard bytes.count >= 4 else { return nil }
        for index in 3..<min(bytes.count, maxHeaderBytes + 4) where
            bytes[index - 3] == 13 && bytes[index - 2] == 10 && bytes[index - 1] == 13 && bytes[index] == 10 {
            return index + 1
        }
        return nil
    }

    static func parseHeaders<S: Sequence>(_ lines: S) -> [String: String] where S.Element == Substring {
        var headers: [String: String] = [:]
        for line in lines {
            guard let colon = line.firstIndex(of: ":") else { continue }
            let name = line[..<colon].trimmed.lowercased()
            let value = String(line[line.index(after: colon)...].trimmed)
            headers[name] = headers[name].map { "\($0), \(value)" } ?? value
        }
        return headers
    }

    // MARK: Frames

    public enum Opcode: UInt8, Sendable {
        case continuation = 0x0, text = 0x1, binary = 0x2, close = 0x8, ping = 0x9, pong = 0xA
    }

    /// One frame: `masked` frames (client to server) are written with `maskKey`.
    public static func frame(_ opcode: Opcode, _ payload: [UInt8], fin: Bool = true, maskKey: [UInt8]? = nil) -> [UInt8] {
        var out: [UInt8] = [(fin ? 0x80 : 0) | opcode.rawValue]
        let maskBit: UInt8 = maskKey == nil ? 0 : 0x80
        if payload.count < 126 {
            out.append(maskBit | UInt8(payload.count))
        } else if payload.count <= 0xFFFF {
            out += [maskBit | 126, UInt8(payload.count >> 8), UInt8(payload.count & 0xFF)]
        } else {
            out.append(maskBit | 127)
            for shift in stride(from: 56, through: 0, by: -8) { out.append(UInt8((UInt64(payload.count) >> UInt64(shift)) & 0xFF)) }
        }
        if let maskKey {
            precondition(maskKey.count == 4)
            out += maskKey
            out.reserveCapacity(out.count + payload.count)
            for (index, byte) in payload.enumerated() { out.append(byte ^ maskKey[index & 3]) }
        } else {
            out += payload
        }
        return out
    }

    /// A close frame's payload: the status code and a reason.
    public static func closePayload(code: UInt16, reason: String = "") -> [UInt8] {
        [UInt8(code >> 8), UInt8(code & 0xFF)] + Array(reason.utf8.prefix(120))
    }

    public enum FrameError: Error, Equatable {
        /// Close with 1002 (protocol error).
        case protocolError(String)
        /// Close with 1009 (message too big).
        case tooBig
    }

    /// Reads frames from a byte stream and puts messages back together.
    public struct FrameReader: Sendable {
        public enum Event: Equatable, Sendable {
            case binary([UInt8])
            case text([UInt8])
            case ping([UInt8])
            case pong([UInt8])
            case close(code: UInt16?, reason: String)
        }

        /// Whether frames must be masked (a server reading a client) or must not be (a client
        /// reading a server).
        public let expectMasked: Bool
        public let maxMessageSize: Int
        private var buffer: [UInt8] = []
        private var start = 0
        private var partial: [UInt8]?
        private var partialOpcode: Opcode = .binary

        public init(expectMasked: Bool, maxMessageSize: Int) {
            self.expectMasked = expectMasked
            self.maxMessageSize = maxMessageSize
        }

        public mutating func append<C: Collection>(_ bytes: C) where C.Element == UInt8 {
            buffer.append(contentsOf: bytes)
        }

        /// The next complete event, nil when more bytes are needed.
        public mutating func next() throws -> Event? {
            while true {
                let available = buffer.count - start
                guard available >= 2 else { return nil }
                let b0 = buffer[start], b1 = buffer[start + 1]
                guard b0 & 0x70 == 0 else { throw FrameError.protocolError("reserved bits set (no extensions negotiated)") }
                guard let opcode = Opcode(rawValue: b0 & 0x0F) else { throw FrameError.protocolError("opcode \(b0 & 0x0F)") }
                let fin = b0 & 0x80 != 0
                let masked = b1 & 0x80 != 0
                guard masked == expectMasked else {
                    throw FrameError.protocolError(expectMasked ? "unmasked client frame" : "masked server frame")
                }
                var length = UInt64(b1 & 0x7F)
                var offset = 2
                if length == 126 {
                    guard available >= 4 else { return nil }
                    length = UInt64(buffer[start + 2]) << 8 | UInt64(buffer[start + 3])
                    offset = 4
                } else if length == 127 {
                    guard available >= 10 else { return nil }
                    length = (0..<8).reduce(UInt64(0)) { $0 << 8 | UInt64(buffer[start + 2 + $1]) }
                    offset = 10
                }
                let control = opcode.rawValue & 0x8 != 0
                if control, length > 125 || !fin { throw FrameError.protocolError("bad control frame") }
                guard length <= UInt64(maxMessageSize) else { throw FrameError.tooBig }
                let maskOffset = offset
                if masked { offset += 4 }
                guard available >= offset + Int(length) else { return nil }
                var payload = Array(buffer[(start + offset)..<(start + offset + Int(length))])
                if masked {
                    let key = buffer[(start + maskOffset)..<(start + maskOffset + 4)].map { $0 }
                    for index in payload.indices { payload[index] ^= key[index & 3] }
                }
                start += offset + Int(length)
                compact()
                switch opcode {
                case .ping: return .ping(payload)
                case .pong: return .pong(payload)
                case .close:
                    let code = payload.count >= 2 ? UInt16(payload[0]) << 8 | UInt16(payload[1]) : nil
                    return .close(code: code, reason: String(decoding: payload.dropFirst(2), as: UTF8.self))
                case .continuation:
                    guard partial != nil else { throw FrameError.protocolError("continuation without a message") }
                    partial! += payload
                    guard partial!.count <= maxMessageSize else { throw FrameError.tooBig }
                    if fin {
                        let message = partial!
                        partial = nil
                        return partialOpcode == .text ? .text(message) : .binary(message)
                    }
                case .binary, .text:
                    guard partial == nil else { throw FrameError.protocolError("new message inside a fragmented one") }
                    if fin { return opcode == .text ? .text(payload) : .binary(payload) }
                    partial = payload
                    partialOpcode = opcode
                }
            }
        }

        private mutating func compact() {
            if start == buffer.count {
                buffer.removeAll(keepingCapacity: true)
                start = 0
            } else if start > 65536 {
                buffer.removeFirst(start)
                start = 0
            }
        }
    }

    // MARK: SHA-1 and base64

    /// SHA-1 (FIPS 180-4), only for the handshake's accept key (not for security).
    public static func sha1(_ message: [UInt8]) -> [UInt8] {
        var h: [UInt32] = [0x6745_2301, 0xEFCD_AB89, 0x98BA_DCFE, 0x1032_5476, 0xC3D2_E1F0]
        var data = message
        let bitLength = UInt64(message.count) * 8
        data.append(0x80)
        while data.count % 64 != 56 { data.append(0) }
        for shift in stride(from: 56, through: 0, by: -8) { data.append(UInt8((bitLength >> UInt64(shift)) & 0xFF)) }
        var w = [UInt32](repeating: 0, count: 80)
        for chunk in stride(from: 0, to: data.count, by: 64) {
            for i in 0..<16 {
                w[i] = UInt32(data[chunk + i * 4]) << 24 | UInt32(data[chunk + i * 4 + 1]) << 16
                    | UInt32(data[chunk + i * 4 + 2]) << 8 | UInt32(data[chunk + i * 4 + 3])
            }
            for i in 16..<80 {
                let x = w[i - 3] ^ w[i - 8] ^ w[i - 14] ^ w[i - 16]
                w[i] = x << 1 | x >> 31
            }
            var a = h[0], b = h[1], c = h[2], d = h[3], e = h[4]
            for i in 0..<80 {
                let f: UInt32, k: UInt32
                switch i {
                case 0..<20: f = (b & c) | (~b & d); k = 0x5A82_7999
                case 20..<40: f = b ^ c ^ d; k = 0x6ED9_EBA1
                case 40..<60: f = (b & c) | (b & d) | (c & d); k = 0x8F1B_BCDC
                default: f = b ^ c ^ d; k = 0xCA62_C1D6
                }
                let temp = (a << 5 | a >> 27) &+ f &+ e &+ k &+ w[i]
                e = d
                d = c
                c = b << 30 | b >> 2
                b = a
                a = temp
            }
            h[0] &+= a; h[1] &+= b; h[2] &+= c; h[3] &+= d; h[4] &+= e
        }
        return h.flatMap { [UInt8($0 >> 24), UInt8(($0 >> 16) & 0xFF), UInt8(($0 >> 8) & 0xFF), UInt8($0 & 0xFF)] }
    }

    public static func base64(_ bytes: [UInt8]) -> String {
        let table = Array("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/".utf8)
        var out: [UInt8] = []
        var index = 0
        while index < bytes.count {
            let b0 = UInt32(bytes[index])
            let b1 = index + 1 < bytes.count ? UInt32(bytes[index + 1]) : 0
            let b2 = index + 2 < bytes.count ? UInt32(bytes[index + 2]) : 0
            let triple = b0 << 16 | b1 << 8 | b2
            out.append(table[Int(triple >> 18) & 63])
            out.append(table[Int(triple >> 12) & 63])
            out.append(index + 1 < bytes.count ? table[Int(triple >> 6) & 63] : UInt8(ascii: "="))
            out.append(index + 2 < bytes.count ? table[Int(triple) & 63] : UInt8(ascii: "="))
            index += 3
        }
        return String(decoding: out, as: UTF8.self)
    }
}

extension StringProtocol {
    fileprivate var trimmed: Substring {
        var slice = Substring(self)
        while let first = slice.first, first == " " || first == "\t" { slice = slice.dropFirst() }
        while let last = slice.last, last == " " || last == "\t" { slice = slice.dropLast() }
        return slice
    }
}
