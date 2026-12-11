#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene
import EngineGameplay

// Multi-zone worlds (ACRO_NEEDS 16, docs/Server.md "Multi-zone worlds"): one world split over
// several zone server processes, each owning a region of the map.
//
// Topology: clients connect **directly** to the zone server that owns their character, with a
// connect token naming that server, and switch servers at a border with a token the current
// zone server issues for the next one (zone servers share the token key). No gateway: a gateway
// would have to terminate every connection's encryption and carry every snapshot, adding a hop
// to all traffic and making one process the bottleneck, while tokens with 1-8 server addresses,
// per-server stateless token checks and per-server interest management already do what it would.
//
// This file is the shared description of such a world (`ZoneWorldConfig`, a JSON file read by
// the zone servers, the world service and the login service) and the messages between zone
// servers and between a zone server and its clients.

/// A rectangle of the map on the XZ plane, `[minX, minZ, maxX, maxZ)` (half-open, so a point on
/// a shared edge belongs to one zone only).
public struct ZoneRect: Codable, Equatable, Sendable {
    public var minX: Float
    public var minZ: Float
    public var maxX: Float
    public var maxZ: Float

    public init(minX: Float, minZ: Float, maxX: Float, maxZ: Float) {
        self.minX = min(minX, maxX)
        self.minZ = min(minZ, maxZ)
        self.maxX = max(minX, maxX)
        self.maxZ = max(minZ, maxZ)
    }

    /// `[minX, minZ, maxX, maxZ]` in JSON.
    public init(from decoder: any Decoder) throws {
        let values = try decoder.singleValueContainer().decode([Float].self)
        guard values.count == 4 else {
            throw DecodingError.dataCorrupted(.init(codingPath: decoder.codingPath, debugDescription: "a zone rect is [minX, minZ, maxX, maxZ]"))
        }
        self.init(minX: values[0], minZ: values[1], maxX: values[2], maxZ: values[3])
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()
        try container.encode([minX, minZ, maxX, maxZ])
    }

    public func contains(x: Float, z: Float) -> Bool { x >= minX && x < maxX && z >= minZ && z < maxZ }

    /// Meters from (x, z) to the rectangle (0 inside).
    public func distance(x: Float, z: Float) -> Float {
        let dx = max(minX - x, 0, x - maxX), dz = max(minZ - z, 0, z - maxZ)
        return (dx * dx + dz * dz).squareRoot()
    }

    /// Meters between two rectangles (0 when they touch or overlap).
    public func distance(to other: ZoneRect) -> Float {
        let dx = max(other.minX - maxX, 0, minX - other.maxX), dz = max(other.minZ - maxZ, 0, minZ - other.maxZ)
        return (dx * dx + dz * dz).squareRoot()
    }
}

/// One zone server: its region, where clients and neighbors reach it, and how to start it.
public struct ZoneDefinition: Codable, Equatable, Sendable {
    /// Unique, short ("west", "elmsbrook-1"): the server's name on the social bus and in presence rows.
    public var id: String
    /// The region it owns: one or more rectangles (a zone, several zones, a strip of a continent).
    public var rects: [ZoneRect]
    /// The public host clients and the other zone servers reach it at.
    public var host: String
    /// UDP port (clients and the server-to-server links).
    public var port: UInt16
    /// WebSocket port for browsers (nil: none).
    public var webSocketPort: UInt16?
    /// The health endpoint's port (`/healthz`).
    public var healthPort: UInt16
    /// Extra command-line arguments the world service passes when it starts this server.
    public var arguments: [String]

    public init(id: String, rects: [ZoneRect], host: String = "127.0.0.1", port: UInt16, webSocketPort: UInt16? = nil, healthPort: UInt16,
                arguments: [String] = []) {
        self.id = id
        self.rects = rects
        self.host = host
        self.port = port
        self.webSocketPort = webSocketPort
        self.healthPort = healthPort
        self.arguments = arguments
    }

    private enum CodingKeys: String, CodingKey { case id, rects, host, port, webSocketPort, healthPort, arguments }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(id: try c.decode(String.self, forKey: .id), rects: try c.decode([ZoneRect].self, forKey: .rects),
                  host: try c.decodeIfPresent(String.self, forKey: .host) ?? "127.0.0.1", port: try c.decode(UInt16.self, forKey: .port),
                  webSocketPort: try c.decodeIfPresent(UInt16.self, forKey: .webSocketPort),
                  healthPort: try c.decode(UInt16.self, forKey: .healthPort), arguments: try c.decodeIfPresent([String].self, forKey: .arguments) ?? [])
    }

    /// The addresses that go into connect tokens for it: UDP first (native clients), then WebSocket.
    public var addresses: [String] {
        let h = host.contains(":") ? "[\(host)]" : host
        return ["\(h):\(port)"] + (webSocketPort.map { ["ws://\(h):\($0)/"] } ?? [])
    }

    /// The address the other zone servers' links connect to (UDP).
    public var linkAddress: NetServerAddress { .udp(host: host, port: port) }

    public var healthURL: String { "http://\(host.contains(":") ? "[\(host)]" : host):\(healthPort)/healthz" }

    public func contains(x: Float, z: Float) -> Bool { rects.contains { $0.contains(x: x, z: z) } }
    public func distance(x: Float, z: Float) -> Float { rects.map { $0.distance(x: x, z: z) }.min() ?? .infinity }
    public func distance(to other: ZoneDefinition) -> Float {
        var best = Float.infinity
        for a in rects { for b in other.rects { best = min(best, a.distance(to: b)) } }
        return best
    }
}

/// The world service's settings in the world file.
public struct ZoneWorldServiceConfig: Codable, Equatable, Sendable {
    /// Its HTTP port (`/healthz`, `/v1/status`, `/v1/locate`, `/v1/reconnect`).
    public var port: UInt16
    public var host: String
    /// The command that starts a zone server; the world service appends `--world <file> --zone <id>`
    /// and the zone's `arguments` (e.g. `[".build/debug/GameRunner", "SampleGame", "World.scene", "--server", "--avatars"]`).
    public var serverCommand: [String]
    /// Restart a zone server that exits (crash, kill) after this many seconds (nil: don't).
    public var restartDelay: Double?
    /// The login service to send realm heartbeats to (`POST /v1/realms/heartbeat`), if any.
    public var loginURL: String?

    public init(port: UInt16 = 9090, host: String = "127.0.0.1", serverCommand: [String] = [], restartDelay: Double? = 1, loginURL: String? = nil) {
        self.port = port
        self.host = host
        self.serverCommand = serverCommand
        self.restartDelay = restartDelay
        self.loginURL = loginURL
    }

    private enum CodingKeys: String, CodingKey { case port, host, serverCommand, restartDelay, loginURL }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self), d = Self()
        self.init(port: try c.decodeIfPresent(UInt16.self, forKey: .port) ?? d.port, host: try c.decodeIfPresent(String.self, forKey: .host) ?? d.host,
                  serverCommand: try c.decodeIfPresent([String].self, forKey: .serverCommand) ?? [],
                  restartDelay: c.contains(.restartDelay) ? try c.decodeIfPresent(Double.self, forKey: .restartDelay) : d.restartDelay,
                  loginURL: try c.decodeIfPresent(String.self, forKey: .loginURL))
    }

    public var url: String { "http://\(host.contains(":") ? "[\(host)]" : host):\(port)" }
}

/// A multi-zone world (`world.json`): the realm, its zones and the border overlap.
public struct ZoneWorldConfig: Codable, Equatable, Sendable {
    /// The realm's name (as the login service knows it).
    public var realm: String
    /// Entities within this many meters of a neighbor's region are mirrored to it (read-only),
    /// so players near a border see across it. ~100 m.
    public var overlap: Float
    /// A player hands off once it is this far inside the next zone (no ping-pong on the line).
    public var handoffMargin: Float
    public var zones: [ZoneDefinition]
    public var worldService: ZoneWorldServiceConfig
    /// Instanced maps and the processes that host them (ACRO_NEEDS 17; docs/Server.md "Instances").
    public var instances: InstanceWorldConfig?

    public init(realm: String = "World", overlap: Float = 100, handoffMargin: Float = 3, zones: [ZoneDefinition],
                worldService: ZoneWorldServiceConfig = ZoneWorldServiceConfig(), instances: InstanceWorldConfig? = nil) {
        self.realm = realm
        self.overlap = overlap
        self.handoffMargin = handoffMargin
        self.zones = zones
        self.worldService = worldService
        self.instances = instances
    }

    private enum CodingKeys: String, CodingKey { case realm, overlap, handoffMargin, zones, worldService, instances }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(realm: try c.decodeIfPresent(String.self, forKey: .realm) ?? "World",
                  overlap: try c.decodeIfPresent(Float.self, forKey: .overlap) ?? 100,
                  handoffMargin: try c.decodeIfPresent(Float.self, forKey: .handoffMargin) ?? 3,
                  zones: try c.decode([ZoneDefinition].self, forKey: .zones),
                  worldService: try c.decodeIfPresent(ZoneWorldServiceConfig.self, forKey: .worldService) ?? ZoneWorldServiceConfig(),
                  instances: try c.decodeIfPresent(InstanceWorldConfig.self, forKey: .instances))
    }

    /// Reads and checks a world file.
    public static func load(path: String) throws -> ZoneWorldConfig {
        let data: Data
        do { data = try Data(contentsOf: URL(fileURLWithPath: path)) } catch { throw ZoneConfigError("can't read \(path): \(error.localizedDescription)") }
        let config: ZoneWorldConfig
        do { config = try JSONDecoder().decode(ZoneWorldConfig.self, from: data) } catch { throw ZoneConfigError("\(path): \(error)") }
        try config.validate()
        return config
    }

    /// Unique ids, at least one rectangle each, no two zones claiming the same ground, addresses that fit a token.
    public func validate() throws {
        guard !zones.isEmpty else { throw ZoneConfigError("a world needs at least one zone") }
        var ids: Set<String> = []
        for zone in zones {
            guard !zone.id.isEmpty, zone.id.utf8.count <= 40, zone.id.allSatisfy({ $0.isLetter || $0.isNumber || $0 == "-" || $0 == "_" }) else {
                throw ZoneConfigError("zone id '\(zone.id)': 1-40 letters, digits, - or _")
            }
            guard ids.insert(zone.id).inserted else { throw ZoneConfigError("zone id '\(zone.id)' is used twice") }
            guard !zone.rects.isEmpty else { throw ZoneConfigError("zone '\(zone.id)' has no rects") }
            guard zone.addresses.reduce(0, { $0 + $1.utf8.count + 1 }) <= 256 else { throw ZoneConfigError("zone '\(zone.id)': addresses too long for a token") }
        }
        for (i, a) in zones.enumerated() {
            for b in zones[(i + 1)...] {
                for ra in a.rects {
                    for rb in b.rects where ra.minX < rb.maxX && rb.minX < ra.maxX && ra.minZ < rb.maxZ && rb.minZ < ra.maxZ {
                        throw ZoneConfigError("zones '\(a.id)' and '\(b.id)' overlap; regions must partition the map (the border overlap is `overlap`)")
                    }
                }
            }
        }
        guard overlap >= 0, handoffMargin >= 0, handoffMargin < max(overlap, 1) else {
            throw ZoneConfigError("overlap must be ≥ 0 and handoffMargin smaller than it")
        }
        if let problem = instances?.problems.first { throw ZoneConfigError("instances: \(problem)") }
    }

    public func zone(id: String) -> ZoneDefinition? { zones.first { $0.id == id } }

    /// The zone owning the point (x, z): the one containing it, else the nearest (the map's edge).
    public func zone(at x: Float, _ z: Float) -> ZoneDefinition {
        zones.first { $0.contains(x: x, z: z) } ?? zones.min { $0.distance(x: x, z: z) < $1.distance(x: x, z: z) }!
    }

    public func zone(at position: Vec3) -> ZoneDefinition { zone(at: position.x, position.z) }

    /// Zones within `overlap` of `id`'s region (they mirror each other's border entities).
    public func neighbors(of id: String) -> [ZoneDefinition] {
        guard let zone = zone(id: id) else { return [] }
        return zones.filter { $0.id != id && $0.distance(to: zone) <= overlap }
    }
}

public struct ZoneConfigError: Error, CustomStringConvertible, Equatable {
    public let description: String
    public init(_ description: String) { self.description = description }
}

// MARK: Messages

/// Zone server → its client: a token for the neighbor `zone`, whose border the player is near.
/// The client opens a standby connection with it (receiving, not showing) so it can switch
/// without a gap when the handoff commits.
public struct ZoneStandbyOffer: NetMessage, Equatable {
    public static var netEncoding: NetMessageEncoding { .keyed }
    public var zone: String
    public var addresses: [String]
    /// The encoded connect token (`NetConnectToken.encoded()`).
    public var token: [UInt8]
    public init(zone: String, addresses: [String], token: [UInt8]) {
        self.zone = zone
        self.addresses = addresses
        self.token = token
    }
}

/// Zone server → its client: connect to `zone` instead (the character is owned there, or this
/// server can't take it); a fresh token for it. The client reconnects (a short load) and drops
/// this connection.
public struct ZoneRedirect: NetMessage, Equatable {
    public static var netEncoding: NetMessageEncoding { .keyed }
    public var zone: String
    public var addresses: [String]
    public var token: [UInt8]
    public var reason: String
    public init(zone: String, addresses: [String], token: [UInt8], reason: String) {
        self.zone = zone
        self.addresses = addresses
        self.token = token
        self.reason = reason
    }
}

/// The raw (untyped) control messages of zone handoffs, on the reliable channel. Raw so a client
/// can find `switchNow` among a standby connection's events before any typed handler runs.
public enum ZoneControl: Equatable, Sendable {
    /// Next zone server → client, on its standby connection: the handoff committed (`epoch`); this
    /// connection is the one now. Everything after it on this connection is for the player.
    case switchNow(zone: String, epoch: UInt64)
    /// Link client → zone server: "I am zone `zone`'s link" (first message on a link).
    case linkHello(zone: String)
    /// Source → target (link): `owner`'s handoff to you is committed in the store at `epoch`
    /// (presence `transferring`); `entity` is its id (your mirror of it).
    case prepare(owner: String, epoch: UInt64, entity: EntityID)
    /// Target → source: taken (presence active on the target at `epoch`).
    case accepted(owner: String, epoch: UInt64)
    /// Target → source: not taken (the presence row didn't match).
    case refused(owner: String, epoch: UInt64, reason: String)
    /// Target → source: `owner`'s standby connection is up (the handoff can go once it crosses).
    case standbyReady(owner: String)

    static let magic: [UInt8] = [0x41, 0x5A] // "AZ" (never the typed messages' 0xA7)

    public func encoded() -> [UInt8] {
        var w = ByteWriter()
        w.bytes(Self.magic)
        func string(_ s: String) {
            let bytes = Array(s.utf8.prefix(400))
            w.u16(UInt16(bytes.count))
            w.bytes(bytes)
        }
        switch self {
        case .switchNow(let zone, let epoch):
            w.u8(1); string(zone); w.u64(epoch)
        case .linkHello(let zone):
            w.u8(2); string(zone)
        case .prepare(let owner, let epoch, let entity):
            w.u8(3); string(owner); w.u64(epoch); w.u64(entity.high); w.u64(entity.low)
        case .accepted(let owner, let epoch):
            w.u8(4); string(owner); w.u64(epoch)
        case .refused(let owner, let epoch, let reason):
            w.u8(5); string(owner); w.u64(epoch); string(reason)
        case .standbyReady(let owner):
            w.u8(6); string(owner)
        }
        return w.data
    }

    public init?(decoding bytes: [UInt8]) {
        guard bytes.count >= 3, bytes[0] == Self.magic[0], bytes[1] == Self.magic[1] else { return nil }
        var r = ByteReader(bytes)
        r.offset = 2
        func string() throws -> String {
            let count = Int(try r.u16())
            return String(decoding: try r.bytes(count), as: UTF8.self)
        }
        do {
            switch try r.u8() {
            case 1: self = .switchNow(zone: try string(), epoch: try r.u64())
            case 2: self = .linkHello(zone: try string())
            case 3:
                let owner = try string(), epoch = try r.u64()
                self = .prepare(owner: owner, epoch: epoch, entity: EntityID(high: try r.u64(), low: try r.u64()))
            case 4: self = .accepted(owner: try string(), epoch: try r.u64())
            case 5:
                let owner = try string(), epoch = try r.u64()
                self = .refused(owner: owner, epoch: epoch, reason: try string())
            case 6: self = .standbyReady(owner: try string())
            default: return nil
            }
        } catch {
            return nil
        }
    }
}

/// The identity a zone server's link presents in its connect token's user data (so a player
/// can't pose as a link): `NetTokenIdentity` with this owner prefix and the zone's id.
public enum ZoneLinkIdentity {
    public static let ownerPrefix = "zone-link:"
    /// Token client ids of links (never an account's: those are small).
    public static func clientID(zone: String) -> UInt64 {
        var hash: UInt64 = 0xCBF2_9CE4_8422_2325
        for byte in zone.utf8 { hash = (hash ^ UInt64(byte)) &* 0x0100_0000_01B3 }
        return 0xF000_0000_0000_0000 | (hash & 0x0FFF_FFFF_FFFF_FFFF)
    }
    public static func identity(zone: String) -> NetTokenIdentity {
        NetTokenIdentity(accountID: clientID(zone: zone), characterID: 0, realmID: 0, ownerKey: ownerPrefix + zone, characterName: zone)
    }
    /// The zone a token's user data names as a link, or nil.
    public static func zone(userData: [UInt8]) -> String? {
        guard let identity = NetTokenIdentity(userData: userData), identity.ownerKey.hasPrefix(ownerPrefix) else { return nil }
        return String(identity.ownerKey.dropFirst(ownerPrefix.count))
    }
}

/// HMAC-SHA256 under the shared token key, for requests between the game's services (the login
/// service asking the world service where a character is): hex, bound to a context string.
public enum NetServiceSignature {
    public static var isAvailable: Bool { NetCrypto.isAvailable }

    public static func sign(key: NetKey, context: String, message: String) -> String {
        NetHex.encode(NetCrypto.hmac(key: key.bytes, data: Array(context.utf8) + [0] + Array(message.utf8)))
    }

    public static func verify(key: NetKey, context: String, message: String, signature: String) -> Bool {
        let expected = Array(sign(key: key, context: context, message: message).utf8), given = Array(signature.lowercased().utf8)
        guard expected.count == given.count else { return false }
        var difference: UInt8 = 0
        for i in expected.indices { difference |= expected[i] ^ given[i] }
        return difference == 0
    }
}

extension NetServiceSignature {
    /// The signature of a realm heartbeat to the login service (`POST /v1/realms/heartbeat`'s
    /// `X-Acro-Signature`, as `AccountService.heartbeatSignature` checks it).
    public static func heartbeat(body: [UInt8], key: NetKey) -> String {
        NetHex.encode(NetCrypto.hmac(key: key.bytes, data: Array("acro-realm-heartbeat".utf8) + body))
    }
}

/// A mark a zone server appends to the user data of the tokens it issues for a neighbor (after the
/// `NetTokenIdentity`, whose parser ignores what follows; sealed in the token, so a client can't
/// add it): this connection is a **standby** for a handoff from `zone`, not a login.
public enum ZoneTokenMark {
    static let tag: [UInt8] = [0x5A, 0x53] // "ZS"

    /// `userData` with the standby mark for a handoff from `zone` (unchanged when it wouldn't fit).
    public static func standby(_ userData: [UInt8], from zone: String) -> [UInt8] {
        guard let identity = NetTokenIdentity(userData: userData) else { return userData }
        let base = identity.encoded(), name = Array(zone.utf8.prefix(40))
        let marked = base + tag + [UInt8(name.count)] + name
        return marked.count <= 256 ? marked : base
    }

    /// The zone a standby token came from, or nil (a login token).
    public static func standbySource(_ userData: [UInt8]) -> String? {
        guard let identity = NetTokenIdentity(userData: userData) else { return nil }
        let rest = Array(userData.dropFirst(identity.encoded().count))
        guard rest.count >= 3, Array(rest[0..<2]) == tag, rest.count == 3 + Int(rest[2]) else { return nil }
        return String(decoding: rest[3...], as: UTF8.self)
    }

    /// `userData` without a mark (what a redirect or reconnect token carries).
    public static func plain(_ userData: [UInt8]) -> [UInt8] { NetTokenIdentity(userData: userData)?.encoded() ?? userData }
}
