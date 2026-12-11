#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
#if canImport(Crypto) && !os(WASI)
import Crypto
#endif
import EngineCore

// Networking (ACRO_NEEDS item 3): connect tokens, per-session keys, authenticated encryption of
// every packet, replay protection and handshake rate limits. See docs/Networking.md,
// "Encrypted, authenticated connections". The cryptography is swift-crypto's (CryptoKit on Apple
// platforms, BoringSSL elsewhere): ChaCha20-Poly1305, HKDF-SHA256 and HMAC-SHA256. Nothing here
// implements a primitive.
//
// Connect token (netcode.io-style). A login service that shares `NetKey` K with the game servers
// issues it to an authenticated player over HTTPS:
//   "ACROTOK1" | protocol id u64 | create time u64 | expire time u64 (unix seconds)
//   | server address count u8 | (length u8, utf8)... | client-to-server key 32 | server-to-client key 32
//   | sealed private part: nonce 12 | ChaCha20-Poly1305(K, 640 bytes) | tag 16
// The private part (client id u64, the server addresses, both keys, user data up to 256 bytes,
// zero padded to 640) is authenticated together with "ACROTOK1", the protocol id and the expire
// time, so none of those can be changed. The client can read the public part (where to connect,
// its keys); only servers can open the private part, without calling anyone.
//
// Handshake (the server keeps no state until the client proved it receives at its address and
// holds the token's keys; no answer is larger than what the client sent):
//   client: tokenRequest  = header | protocol id | expire | salt u64 | sealed private (696 bytes)
//   server: tokenChallenge = header | nonce seq u64 | ChaCha20-Poly1305(s2c key: salt | server nonce 16 | mac 16)
//              mac = HMAC-SHA256(server's random key, peer | salt | server nonce | client id | token nonce | 10 s bucket)
//   client: tokenResponse = the request's fields | nonce seq u64 | ChaCha20-Poly1305(c2s key: server nonce | mac)
//   server: re-validates the token, checks the mac (this bucket or the one before, used once),
//           and creates the client; from here every packet is sealed with the session keys:
//              session key = HKDF-SHA256(token key, salt: salt | server nonce, info: "acro-net c2s" / "s2c")
//           so reconnecting with the same token never reuses a (key, nonce) pair.
// Connected packet: header (magic, version, kind: authenticated, in the clear) | sequence u64
//   | ChaCha20-Poly1305(session key, nonce = sequence, aad = header | protocol id) | tag 16.
// The receiver drops (and counts) packets that fail authentication, repeat a sequence it has
// seen, or are 256 or more behind the newest.
//
// TLS channels (wss://, `NetTransport.isChannelSecure`): TLS already encrypts, authenticates and
// orders the bytes and TCP proves the address, so there the token request is answered with
// `accepted` directly and packets go without the second layer of encryption. WebAssembly builds
// don't link swift-crypto (its resource bundles pull Foundation and ICU's data into the module,
// +43 MB), so browser clients connect to secure servers over wss:// only.

/// The primitives, from swift-crypto where it is linked (`isAvailable`), with plain byte arrays.
enum NetCrypto {
    #if canImport(Crypto) && !os(WASI)
    static let isAvailable = true

    static func seal(_ plain: some DataProtocol, key: [UInt8], nonce: [UInt8], aad: [UInt8]) -> (ciphertext: [UInt8], tag: [UInt8]) {
        // Can't fail: the key is 32 bytes and the nonce 12.
        let box = try! ChaChaPoly.seal(plain, using: SymmetricKey(data: key), nonce: ChaChaPoly.Nonce(data: nonce), authenticating: aad)
        return (Array(box.ciphertext), Array(box.tag))
    }

    static func open(ciphertext: ArraySlice<UInt8>, tag: ArraySlice<UInt8>, key: [UInt8], nonce: [UInt8], aad: [UInt8]) -> [UInt8]? {
        guard let box = try? ChaChaPoly.SealedBox(nonce: ChaChaPoly.Nonce(data: nonce), ciphertext: ciphertext, tag: tag),
              let plain = try? ChaChaPoly.open(box, using: SymmetricKey(data: key), authenticating: aad) else { return nil }
        return Array(plain)
    }

    static func hkdf(key: [UInt8], salt: [UInt8], info: [UInt8]) -> [UInt8] {
        HKDF<SHA256>.deriveKey(inputKeyMaterial: SymmetricKey(data: key), salt: salt, info: info, outputByteCount: 32)
            .withUnsafeBytes { Array($0) }
    }

    static func hmac(key: [UInt8], data: [UInt8]) -> [UInt8] {
        Array(HMAC<SHA256>.authenticationCode(for: data, using: SymmetricKey(data: key)))
    }
    #else
    static let isAvailable = false

    static func seal(_ plain: some Collection<UInt8>, key: [UInt8], nonce: [UInt8], aad: [UInt8]) -> (ciphertext: [UInt8], tag: [UInt8]) {
        preconditionFailure("EngineNet was built without swift-crypto (WebAssembly): no packet encryption")
    }

    static func open(ciphertext: ArraySlice<UInt8>, tag: ArraySlice<UInt8>, key: [UInt8], nonce: [UInt8], aad: [UInt8]) -> [UInt8]? { nil }

    static func hkdf(key: [UInt8], salt: [UInt8], info: [UInt8]) -> [UInt8] {
        preconditionFailure("EngineNet was built without swift-crypto (WebAssembly): no packet encryption")
    }

    static func hmac(key: [UInt8], data: [UInt8]) -> [UInt8] {
        preconditionFailure("EngineNet was built without swift-crypto (WebAssembly): no packet encryption")
    }
    #endif
}

/// SHA-256 digests (the editor's updater checks downloads against a release's SHA256SUMS.txt).
/// Not in WebAssembly builds, which have no swift-crypto: `isAvailable` is false and the
/// functions return nil there.
public enum NetDigest {
    #if canImport(Crypto) && !os(WASI)
    public static let isAvailable = true

    /// The SHA-256 of `bytes` (32 bytes).
    public static func sha256(_ bytes: some Collection<UInt8>) -> [UInt8]? { Array(SHA256.hash(data: Array(bytes))) }
    #else
    public static let isAvailable = false

    public static func sha256(_ bytes: some Collection<UInt8>) -> [UInt8]? { nil }
    #endif

    /// The SHA-256 of `bytes` in lowercase hex (64 characters), as `sha256sum` prints it.
    public static func sha256Hex(_ bytes: some Collection<UInt8>) -> String? { sha256(bytes).map(NetHex.encode) }
}

// MARK: Keys and time

/// A 256-bit symmetric key: the key a login service shares with game servers to seal connect
/// tokens, or a token's per-session keys.
public struct NetKey: Sendable, Equatable, CustomStringConvertible {
    public static let size = 32
    public let bytes: [UInt8]

    public init?(bytes: [UInt8]) {
        guard bytes.count == Self.size else { return nil }
        self.bytes = bytes
    }

    /// 64 hex digits (how a server's config or environment usually carries the shared key).
    public init?(hex: String) {
        guard let bytes = NetHex.decode(hex), bytes.count == Self.size else { return nil }
        self.bytes = bytes
    }

    /// A key from the system's cryptographic random number generator.
    public static func random() -> NetKey { NetKey(bytes: NetRandom.bytes(size))! }

    public var hex: String { NetHex.encode(bytes) }
    /// Never prints the key itself.
    public var description: String { "NetKey(…)" }

}

enum NetRandom {
    /// `SystemRandomNumberGenerator` is the platform's CSPRNG (arc4random, getrandom,
    /// BCryptGenRandom, WASI random_get).
    static func bytes(_ count: Int) -> [UInt8] {
        var generator = SystemRandomNumberGenerator()
        var out: [UInt8] = []
        out.reserveCapacity(count + 8)
        while out.count < count { withUnsafeBytes(of: generator.next() as UInt64) { out.append(contentsOf: $0) } }
        return Array(out.prefix(count))
    }
}

public enum NetClock {
    /// Seconds since 1970 (connect token times).
    public static func unixTime() -> UInt64 { UInt64(max(0, Date().timeIntervalSince1970)) }
}

public enum NetSecurityError: Error, Equatable, CustomStringConvertible {
    case invalidToken(String)
    /// Built without swift-crypto (WebAssembly): tokens can be used, not issued or validated.
    case cryptographyUnavailable

    public var description: String {
        switch self {
        case .invalidToken(let why): "invalid connect token (\(why))"
        case .cryptographyUnavailable: "built without swift-crypto (WebAssembly): can't issue or validate connect tokens"
        }
    }
}

enum NetHex {
    static func encode(_ bytes: [UInt8]) -> String {
        let digits = Array("0123456789abcdef".utf8)
        var out: [UInt8] = []
        out.reserveCapacity(bytes.count * 2)
        for b in bytes { out.append(digits[Int(b >> 4)]); out.append(digits[Int(b & 15)]) }
        return String(decoding: out, as: UTF8.self)
    }

    static func decode(_ hex: String) -> [UInt8]? {
        let digits = Array(hex.utf8)
        guard digits.count % 2 == 0 else { return nil }
        func value(_ c: UInt8) -> UInt8? {
            switch c {
            case 48...57: c - 48
            case 97...102: c - 87
            case 65...70: c - 55
            default: nil
            }
        }
        var bytes: [UInt8] = []
        bytes.reserveCapacity(digits.count / 2)
        for i in stride(from: 0, to: digits.count, by: 2) {
            guard let hi = value(digits[i]), let lo = value(digits[i + 1]) else { return nil }
            bytes.append(hi << 4 | lo)
        }
        return bytes
    }
}

// MARK: Connect tokens

/// What a client holds to connect to a secure server: where to connect, its session keys, and a
/// private part only servers can open. Issued by `NetConnectTokenIssuer` (the login service);
/// sent to the client as bytes (`encoded()`) over an already secure channel (HTTPS), since the
/// keys are in it.
public struct NetConnectToken: Sendable, Equatable {
    static let versionInfo: [UInt8] = Array("ACROTOK1".utf8)
    static let privateSize = 640
    static let nonceSize = 12
    static let tagSize = 16
    static let sealedSize = nonceSize + privateSize + tagSize
    public static let maxUserData = 256
    public static let maxServerAddresses = 8
    /// The server addresses' encoded size (a length byte and the UTF-8 of each) is at most this.
    public static let maxServerAddressBytes = 256

    public var protocolID: UInt64
    /// Unix seconds.
    public var createTime: UInt64
    /// Unix seconds; servers refuse the token from then on.
    public var expireTime: UInt64
    /// Where the client may connect ("host:port"), in order of preference.
    public var serverAddresses: [String]
    public var clientToServerKey: NetKey
    public var serverToClientKey: NetKey
    /// The private part, sealed with the login service's key: opaque to the client.
    public var sealedPrivateData: [UInt8]

    public func encoded() -> [UInt8] {
        var w = ByteWriter()
        w.bytes(Self.versionInfo)
        w.u64(protocolID)
        w.u64(createTime)
        w.u64(expireTime)
        Self.writeAddresses(serverAddresses, &w)
        w.bytes(clientToServerKey.bytes)
        w.bytes(serverToClientKey.bytes)
        w.bytes(sealedPrivateData)
        return w.data
    }

    /// `encoded()` as hex digits (for a URL parameter or a command line).
    public var hex: String { NetHex.encode(encoded()) }

    public init(hex: String) throws {
        guard let bytes = NetHex.decode(hex) else { throw NetSecurityError.invalidToken("hex") }
        try self.init(decoding: bytes)
    }

    public init(decoding bytes: [UInt8]) throws {
        var r = ByteReader(bytes)
        do {
            guard try r.bytes(8) == Self.versionInfo else { throw NetSecurityError.invalidToken("version") }
            protocolID = try r.u64()
            createTime = try r.u64()
            expireTime = try r.u64()
            serverAddresses = try Self.readAddresses(&r)
            clientToServerKey = NetKey(bytes: try r.bytes(NetKey.size))!
            serverToClientKey = NetKey(bytes: try r.bytes(NetKey.size))!
            sealedPrivateData = try r.bytes(Self.sealedSize)
        } catch let error as NetSecurityError {
            throw error
        } catch {
            throw NetSecurityError.invalidToken("truncated")
        }
        guard r.isAtEnd else { throw NetSecurityError.invalidToken("trailing bytes") }
    }

    init(protocolID: UInt64, createTime: UInt64, expireTime: UInt64, serverAddresses: [String],
         clientToServerKey: NetKey, serverToClientKey: NetKey, sealedPrivateData: [UInt8]) {
        self.protocolID = protocolID
        self.createTime = createTime
        self.expireTime = expireTime
        self.serverAddresses = serverAddresses
        self.clientToServerKey = clientToServerKey
        self.serverToClientKey = serverToClientKey
        self.sealedPrivateData = sealedPrivateData
    }

    static func writeAddresses(_ addresses: [String], _ w: inout ByteWriter) {
        w.u8(UInt8(addresses.count))
        for address in addresses {
            w.u8(UInt8(address.utf8.count))
            w.bytes(Array(address.utf8))
        }
    }

    static func readAddresses(_ r: inout ByteReader) throws -> [String] {
        let count = Int(try r.u8())
        guard count >= 1, count <= maxServerAddresses else { throw NetSecurityError.invalidToken("address count") }
        var addresses: [String] = []
        for _ in 0..<count {
            let bytes = try r.bytes(Int(try r.u8()))
            let address = String(decoding: bytes, as: UTF8.self)
            guard !bytes.isEmpty, Array(address.utf8) == bytes else { throw NetSecurityError.invalidToken("address") }
            addresses.append(address)
        }
        return addresses
    }

    static func additionalData(protocolID: UInt64, expireTime: UInt64) -> [UInt8] {
        var w = ByteWriter()
        w.bytes(versionInfo)
        w.u64(protocolID)
        w.u64(expireTime)
        return w.data
    }
}

/// What a server learns from a valid token.
public struct NetConnectTokenContents: Sendable, Equatable {
    /// The id the login service gave this player (an account or character id), unique among the
    /// clients of one server: a second connection with the same id is refused while the first lasts.
    public var clientID: UInt64
    public var serverAddresses: [String]
    /// Up to 256 bytes the login service chose to pass (a character id, a shard, flags).
    public var userData: [UInt8]
    /// Unix seconds.
    public var expireTime: UInt64
    var clientToServerKey: NetKey
    var serverToClientKey: NetKey
    /// The token's nonce (identifies this token).
    var tokenNonce: [UInt8]
}

/// Issues connect tokens: the future login service (ACRO_NEEDS item 15), tests and local tools.
public struct NetConnectTokenIssuer: Sendable {
    /// The key shared with the game servers.
    public let key: NetKey
    /// The game's protocol id: servers only accept tokens with theirs.
    public let protocolID: UInt64

    public init(key: NetKey, protocolID: UInt64) {
        self.key = key
        self.protocolID = protocolID
    }

    /// A token for `clientID` that `serverAddresses` accept for `validFor` seconds from `now`
    /// (unix seconds). Fresh random session keys every time.
    public func issue(clientID: UInt64, serverAddresses: [String], userData: [UInt8] = [], validFor: UInt64 = 45,
                      now: UInt64 = NetClock.unixTime()) throws -> NetConnectToken {
        guard NetCrypto.isAvailable else { throw NetSecurityError.cryptographyUnavailable }
        guard (1...NetConnectToken.maxServerAddresses).contains(serverAddresses.count),
              serverAddresses.allSatisfy({ !$0.utf8.isEmpty && $0.utf8.count <= 255 }),
              serverAddresses.reduce(1, { $0 + 1 + $1.utf8.count }) <= NetConnectToken.maxServerAddressBytes else {
            throw NetSecurityError.invalidToken("1-\(NetConnectToken.maxServerAddresses) server addresses, \(NetConnectToken.maxServerAddressBytes) bytes in all")
        }
        guard userData.count <= NetConnectToken.maxUserData else { throw NetSecurityError.invalidToken("user data over \(NetConnectToken.maxUserData) bytes") }
        let c2s = NetKey.random()
        let s2c = NetKey.random()
        let expire = now + validFor
        var w = ByteWriter()
        w.u64(clientID)
        NetConnectToken.writeAddresses(serverAddresses, &w)
        w.bytes(c2s.bytes)
        w.bytes(s2c.bytes)
        w.u16(UInt16(userData.count))
        w.bytes(userData)
        var plain = w.data
        plain += [UInt8](repeating: 0, count: NetConnectToken.privateSize - plain.count)
        let nonce = NetRandom.bytes(NetConnectToken.nonceSize)
        let box = NetCrypto.seal(plain, key: key.bytes, nonce: nonce,
                                 aad: NetConnectToken.additionalData(protocolID: protocolID, expireTime: expire))
        return NetConnectToken(protocolID: protocolID, createTime: now, expireTime: expire, serverAddresses: serverAddresses,
                               clientToServerKey: c2s, serverToClientKey: s2c, sealedPrivateData: nonce + box.ciphertext + box.tag)
    }
}

/// Opens and checks connect tokens on a game server, with only the shared key (no call to the
/// login service).
public struct NetConnectTokenValidator: Sendable {
    public enum Rejection: Error, Equatable, Sendable {
        case wrongProtocol
        case expired
        /// Not sealed with this key, or changed since.
        case forged
        /// Doesn't list any of this server's addresses.
        case wrongServer
        case malformed
    }

    public let key: NetKey
    public let protocolID: UInt64
    /// This server's public addresses as the login service writes them ("host:port"); a token
    /// must list one of them. nil accepts any (fine while every server of the game shares the key
    /// and any of them may take any player; set it once tokens name servers).
    public var serverAddresses: Set<String>?
    /// Unix seconds now (tests override it).
    public var clock: @Sendable () -> UInt64

    public init(key: NetKey, protocolID: UInt64, serverAddresses: Set<String>? = nil,
                clock: @escaping @Sendable () -> UInt64 = { NetClock.unixTime() }) {
        self.key = key
        self.protocolID = protocolID
        self.serverAddresses = serverAddresses
        self.clock = clock
    }

    /// Checks a whole token (tests, tools); servers check the fields a request carries.
    public func validate(_ token: NetConnectToken) -> Result<NetConnectTokenContents, Rejection> {
        validate(protocolID: token.protocolID, expireTime: token.expireTime, sealed: token.sealedPrivateData)
    }

    func validate(protocolID: UInt64, expireTime: UInt64, sealed: [UInt8]) -> Result<NetConnectTokenContents, Rejection> {
        guard protocolID == self.protocolID else { return .failure(.wrongProtocol) }
        guard expireTime > clock() else { return .failure(.expired) }
        guard sealed.count == NetConnectToken.sealedSize else { return .failure(.malformed) }
        let nonce = Array(sealed[0..<NetConnectToken.nonceSize])
        guard let plain = NetCrypto.open(ciphertext: sealed[NetConnectToken.nonceSize..<(sealed.count - NetConnectToken.tagSize)],
                                         tag: sealed[(sealed.count - NetConnectToken.tagSize)...], key: key.bytes, nonce: nonce,
                                         aad: NetConnectToken.additionalData(protocolID: protocolID, expireTime: expireTime)) else {
            return .failure(.forged)
        }
        // Authenticated, so written by the issuer; still parsed defensively.
        var r = ByteReader(plain)
        guard let clientID = try? r.u64(), let addresses = try? NetConnectToken.readAddresses(&r),
              let c2s = (try? r.bytes(NetKey.size)).flatMap(NetKey.init(bytes:)),
              let s2c = (try? r.bytes(NetKey.size)).flatMap(NetKey.init(bytes:)),
              let userDataSize = try? r.u16(), Int(userDataSize) <= NetConnectToken.maxUserData,
              let userData = try? r.bytes(Int(userDataSize)) else { return .failure(.malformed) }
        if let mine = serverAddresses, !addresses.contains(where: mine.contains) { return .failure(.wrongServer) }
        return .success(NetConnectTokenContents(clientID: clientID, serverAddresses: addresses, userData: userData, expireTime: expireTime,
                                                clientToServerKey: c2s, serverToClientKey: s2c, tokenNonce: nonce))
    }
}

// MARK: Modes

/// How a server admits clients. New servers use connect tokens; `.insecureDevelopment` is the
/// old plaintext protocol for local development and tests (logs a warning).
public enum NetServerSecurity: Sendable {
    /// Only clients with a valid connect token connect; every packet after the handshake is
    /// encrypted and authenticated with the token's session keys.
    case connectTokens(NetConnectTokenValidator)
    /// No tokens, no encryption: anyone who can reach the port connects, and anyone on the path
    /// can read and forge packets. Local development and tests only.
    case insecureDevelopment

    public var isSecure: Bool {
        if case .connectTokens = self { return true }
        return false
    }
}

/// How a client connects: with the connect token its login gave it, or (to an insecure server)
/// without one.
public enum NetClientSecurity: Sendable {
    case connectToken(NetConnectToken)
    /// Plaintext, to a `.insecureDevelopment` server. Local development and tests only.
    case insecureDevelopment

    public var isSecure: Bool {
        if case .connectToken = self { return true }
        return false
    }
}

/// What the security layer dropped (silently: none of these get an answer).
public struct NetSecurityStats: Equatable, Sendable {
    /// Tokens not sealed with the server's key, changed, malformed, for another protocol or server.
    public var rejectedTokens = 0
    public var expiredTokens = 0
    /// Encrypted packets that failed authentication: modified, forged, truncated, wrong key.
    public var forgedPackets = 0
    /// Packets whose sequence was already received.
    public var replayedPackets = 0
    /// Packets 256 or more sequences behind the newest received.
    public var stalePackets = 0
    /// Handshake packets over a sender's rate limit.
    public var rateLimited = 0
    /// Challenge responses with a wrong, expired or reused challenge.
    public var rejectedChallenges = 0
    /// Token requests for a client id that is already connected.
    public var duplicateClients = 0
    /// Packets of the other mode (plaintext handshakes at a secure server or the reverse) or of
    /// kinds this side never receives.
    public var unexpectedPackets = 0

    public init() {}

    public var total: Int {
        rejectedTokens + expiredTokens + forgedPackets + replayedPackets + stalePackets + rateLimited + rejectedChallenges
            + duplicateClients + unexpectedPackets
    }
}

// MARK: Packet encryption

/// The receive side's replay protection: a sequence is accepted once, and only while it is
/// fewer than `size` behind the newest accepted.
struct NetReplayWindow {
    static let size = 256
    private var newest: UInt64 = 0
    private var received = [UInt64](repeating: .max, count: size)

    enum Verdict { case fresh, replayed, stale }

    func check(_ sequence: UInt64) -> Verdict {
        if sequence == .max { return .stale }
        if sequence &+ UInt64(Self.size) <= newest, newest >= UInt64(Self.size) { return .stale }
        return received[Int(sequence % UInt64(Self.size))] == sequence ? .replayed : .fresh
    }

    /// Call only for packets that authenticated.
    mutating func record(_ sequence: UInt64) {
        if sequence > newest { newest = sequence }
        received[Int(sequence % UInt64(Self.size))] = sequence
    }
}

enum NetPacketCrypto {
    /// Sequence u64 and the Poly1305 tag.
    static let overhead = 8 + 16

    static func nonce(_ sequence: UInt64) -> [UInt8] {
        var bytes = [UInt8](repeating: 0, count: 12)
        for i in 0..<8 { bytes[4 + i] = UInt8(truncatingIfNeeded: sequence >> (8 * UInt64(i))) }
        return bytes
    }

    static func additionalData(header: ArraySlice<UInt8>, protocolID: UInt64) -> [UInt8] {
        var w = ByteWriter()
        w.bytes(Array(header))
        w.u64(protocolID)
        return w.data
    }

    /// `packet` is a plaintext packet (4-byte header, body); returns header | sequence |
    /// ciphertext | tag.
    static func seal(_ packet: [UInt8], key: [UInt8], sequence: UInt64, protocolID: UInt64) -> [UInt8] {
        let header = packet.prefix(NetPacket.headerSize)
        let box = NetCrypto.seal(packet.dropFirst(NetPacket.headerSize), key: key, nonce: nonce(sequence),
                                 aad: additionalData(header: header, protocolID: protocolID))
        var w = ByteWriter()
        w.bytes(Array(header))
        w.u64(sequence)
        w.bytes(box.ciphertext)
        w.bytes(box.tag)
        return w.data
    }

    /// The sequence of an encrypted packet (nil: too short to be one).
    static func sequence(of packet: [UInt8]) -> UInt64? {
        guard packet.count >= NetPacket.headerSize + overhead else { return nil }
        var r = ByteReader(packet)
        r.offset = NetPacket.headerSize
        return try? r.u64()
    }

    /// The plaintext packet (header and body), or nil if it doesn't authenticate.
    static func open(_ packet: [UInt8], key: [UInt8], protocolID: UInt64) -> [UInt8]? {
        guard let sequence = sequence(of: packet) else { return nil }
        let header = packet.prefix(NetPacket.headerSize)
        let start = NetPacket.headerSize + 8
        guard let body = NetCrypto.open(ciphertext: packet[start..<(packet.count - 16)], tag: packet[(packet.count - 16)...], key: key,
                                        nonce: nonce(sequence), aad: additionalData(header: header, protocolID: protocolID))
        else { return nil }
        return Array(header) + body
    }

    static func sessionKey(_ tokenKey: NetKey, salt: UInt64, serverNonce: [UInt8], direction: String) -> [UInt8] {
        var w = ByteWriter()
        w.u64(salt)
        w.bytes(serverNonce)
        return NetCrypto.hkdf(key: tokenKey.bytes, salt: w.data, info: Array("acro-net \(direction)".utf8))
    }
}

/// One connection's encryption state: the session keys, the send sequence and the replay window.
final class NetSession {
    let sendKey: [UInt8]
    let receiveKey: [UInt8]
    let protocolID: UInt64
    private var sendSequence: UInt64 = 0
    private var window = NetReplayWindow()

    init(sendKey: [UInt8], receiveKey: [UInt8], protocolID: UInt64) {
        self.sendKey = sendKey
        self.receiveKey = receiveKey
        self.protocolID = protocolID
    }

    /// The session of a token's connection (`isServer` picks the direction of each key).
    convenience init(c2s: NetKey, s2c: NetKey, salt: UInt64, serverNonce: [UInt8], protocolID: UInt64, isServer: Bool) {
        let c2sKey = NetPacketCrypto.sessionKey(c2s, salt: salt, serverNonce: serverNonce, direction: "c2s")
        let s2cKey = NetPacketCrypto.sessionKey(s2c, salt: salt, serverNonce: serverNonce, direction: "s2c")
        self.init(sendKey: isServer ? s2cKey : c2sKey, receiveKey: isServer ? c2sKey : s2cKey, protocolID: protocolID)
    }

    func seal(_ packet: [UInt8]) -> [UInt8] {
        defer { sendSequence += 1 }
        return NetPacketCrypto.seal(packet, key: sendKey, sequence: sendSequence, protocolID: protocolID)
    }

    /// The plaintext packet, or nil (counted in `stats`) if it is forged, replayed or stale.
    func open(_ packet: [UInt8], stats: inout NetSecurityStats) -> [UInt8]? {
        guard let sequence = NetPacketCrypto.sequence(of: packet) else {
            stats.forgedPackets += 1
            return nil
        }
        switch window.check(sequence) {
        case .stale:
            stats.stalePackets += 1
            return nil
        case .replayed:
            stats.replayedPackets += 1
            return nil
        case .fresh:
            break
        }
        guard let plain = NetPacketCrypto.open(packet, key: receiveKey, protocolID: protocolID) else {
            stats.forgedPackets += 1
            return nil
        }
        window.record(sequence)
        return plain
    }
}

// MARK: Handshake rate limit

/// Token buckets per sender for handshake packets; the table is bounded (senders idle long
/// enough to have a full bucket again are forgotten first; when it is full of active senders,
/// new ones are refused).
struct NetHandshakeLimiter {
    var limit: NetRateLimit
    var maxTracked = 16_384
    private var buckets: [PeerID: (tokens: Double, time: Double)] = [:]

    init(limit: NetRateLimit) { self.limit = limit }

    mutating func allow(_ peer: PeerID, now: Double) -> Bool {
        if var bucket = buckets[peer] {
            bucket.tokens = min(limit.burst, bucket.tokens + max(0, now - bucket.time) * limit.perSecond)
            bucket.time = now
            guard bucket.tokens >= 1 else {
                buckets[peer] = bucket
                return false
            }
            bucket.tokens -= 1
            buckets[peer] = bucket
            return true
        }
        if buckets.count >= maxTracked {
            let refill = limit.perSecond > 0 ? limit.burst / limit.perSecond : .infinity
            buckets = buckets.filter { now - $0.value.time < refill }
            guard buckets.count < maxTracked else { return false }
        }
        buckets[peer] = (limit.burst - 1, now)
        return limit.burst >= 1
    }

    var trackedCount: Int { buckets.count }
}

// MARK: Challenge

enum NetChallenge {
    static let nonceSize = 16
    static let macSize = 16

    static func mac(key: [UInt8], peer: PeerID, salt: UInt64, serverNonce: [UInt8], clientID: UInt64, tokenNonce: [UInt8],
                    bucket: UInt64) -> [UInt8] {
        var w = ByteWriter()
        w.u64(peer.value)
        w.u64(salt)
        w.bytes(serverNonce)
        w.u64(clientID)
        w.bytes(tokenNonce)
        w.u64(bucket)
        return Array(NetCrypto.hmac(key: key, data: w.data).prefix(macSize))
    }

    /// Identifies one challenge (to admit it once).
    static func usedKey(salt: UInt64, serverNonce: [UInt8]) -> [UInt8] {
        var w = ByteWriter()
        w.u64(salt)
        w.bytes(serverNonce)
        return w.data
    }
}

/// Compares secrets without an early exit.
func constantTimeEqual(_ a: [UInt8], _ b: [UInt8]) -> Bool {
    guard a.count == b.count else { return false }
    var difference: UInt8 = 0
    for i in 0..<a.count { difference |= a[i] ^ b[i] }
    return difference == 0
}

/// Logs the insecure-mode warning once per process and side.
enum NetInsecureWarning {
    nonisolated(unsafe) private static var warnedServer = false
    nonisolated(unsafe) private static var warnedClient = false

    static func server() {
        guard !warnedServer else { return }
        warnedServer = true
        EngineLog.warning("NetServer in INSECURE development mode: no connect tokens, no encryption. Anyone who can reach it connects "
                          + "and anyone on the path can read and forge packets. Use .connectTokens for anything public.", category: "net")
    }

    static func client() {
        guard !warnedClient else { return }
        warnedClient = true
        EngineLog.warning("NetClient in INSECURE development mode (plaintext, no connect token).", category: "net")
    }
}
