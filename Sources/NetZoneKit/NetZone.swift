#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene
import EngineNet

// A minimal shared zone for checking transports end to end (ACRO_NEEDS item 4): a server that
// gives every client a player entity, and clients that walk their player in a circle and
// watch the others. The native tool (Sources/NetZone) and the browser client
// (Spikes/WebNetClient) both use it, so a UDP client on macOS / Linux / Windows and a WebSocket
// client in a browser can stand in the same zone and see each other move.
//
// Protocol on top of NetServer / NetClient:
// - a client sends its label ("macOS", "web", ...) as a reliable message once connected; the
//   server names its player "<label> #<client id>";
// - inputs are 8 bytes, the player's x and z (Float32, little-endian), applied by the server;
// - players replicate Transform and Name.

public enum NetZone {
    public static let defaultUDPPort: UInt16 = 7777
    public static let defaultWebSocketPort: UInt16 = 7778
    /// The connect tokens' protocol id ("NETZONE1").
    public static let protocolID: UInt64 = 0x3145_4E4F_5A54_454E

    /// A connect token for the zone, minted with the servers' key. Development and checks only:
    /// a real client gets its token from a login service and never holds the key.
    public static func developmentToken(key: NetKey, serverAddress: String) throws -> NetConnectToken {
        var generator = SystemRandomNumberGenerator()
        return try NetConnectTokenIssuer(key: key, protocolID: protocolID)
            .issue(clientID: generator.next(), serverAddresses: [serverAddress], validFor: 300)
    }

    /// Server security with the servers' key (nil: insecure development mode).
    public static func serverSecurity(key: NetKey?) -> NetServerSecurity {
        key.map { .connectTokens(NetConnectTokenValidator(key: $0, protocolID: protocolID)) } ?? .insecureDevelopment
    }
    static let replicated = [Transform.componentName, Name.componentName]

    static func encode(x: Float, z: Float) -> [UInt8] {
        withUnsafeBytes(of: x.bitPattern.littleEndian) { Array($0) } + withUnsafeBytes(of: z.bitPattern.littleEndian) { Array($0) }
    }

    static func decode(_ bytes: [UInt8]) -> (x: Float, z: Float)? {
        guard bytes.count == 8 else { return nil }
        func float(_ at: Int) -> Float {
            Float(bitPattern: UInt32(bytes[at]) | UInt32(bytes[at + 1]) << 8 | UInt32(bytes[at + 2]) << 16 | UInt32(bytes[at + 3]) << 24)
        }
        let x = float(0), z = float(4)
        guard x.isFinite, z.isFinite, abs(x) < 1000, abs(z) < 1000 else { return nil }
        return (x, z)
    }

    /// The zone's server: a player per connected client, moved by its inputs.
    @MainActor
    public final class Server {
        public let world = World()
        public let server: NetServer
        public private(set) var players: [NetClientID: Entity] = [:]
        public private(set) var labels: [NetClientID: String] = [:]
        /// Lines for a log ("#1 connected", ...).
        public var log: (String) -> Void = { _ in }

        public init(transport: any NetTransport, security: NetServerSecurity) {
            server = NetServer(world: world, transport: transport, security: security)
        }

        public func update(time: Double) {
            server.receive(time: time)
            for event in server.pollEvents() {
                switch event {
                case .connected(let id):
                    players[id] = world.spawn(Transform(), Name("player #\(id.value)"), Replicated(components: NetZone.replicated))
                    log("\(id) connected from peer \(server.peer(of: id).map { "\($0)" } ?? "?")")
                case .disconnected(let id, let reason):
                    if let entity = players.removeValue(forKey: id) { world.despawn(entity) }
                    log("\(labels.removeValue(forKey: id) ?? "\(id)") disconnected (\(reason))")
                case .message(let id, let bytes):
                    let label = String(decoding: bytes.prefix(32), as: UTF8.self)
                    labels[id] = label
                    if let entity = players[id] { world.add(Name("\(label) #\(id.value)"), to: entity) }
                    log("\(id) is \(label)")
                }
            }
            for (id, entity) in players {
                for input in server.takeInputs(from: id, max: 16) {
                    guard let (x, z) = NetZone.decode(input.bytes) else { continue }
                    world.modify(Transform.self, for: entity) { $0.position = Vec3(x, 0, z) }
                }
            }
            server.update(time: time)
        }
    }

    /// What a client saw of another player.
    public struct Sighting: Sendable, Equatable {
        public var name: String
        public var first: Vec3
        public var latest: Vec3
        /// Total distance between consecutive observed positions.
        public var travelled: Float
        public var updates: Int
    }

    /// A zone client: walks its player round a circle and records the other players.
    @MainActor
    public final class Client {
        public let world = World()
        public let client: NetClient
        public let label: String
        public private(set) var time: Double = 0
        /// Other players by name.
        public private(set) var others: [String: Sighting] = [:]
        private var labelSent = false
        private let phase: Float

        public init(transport: any NetTransport, server: PeerID, label: String, security: NetClientSecurity) {
            client = NetClient(world: world, transport: transport, server: server, security: security)
            client.interpolationDelay = 0.1
            self.label = label
            var hash: UInt32 = 2_166_136_261
            for byte in label.utf8 { hash = (hash ^ UInt32(byte)) &* 16_777_619 }
            phase = Float(hash % 628) / 100
        }

        /// This client's player position at `time` (a 3 m circle, one turn per 4 s).
        public func target(at time: Double) -> (x: Float, z: Float) {
            let angle = Float(time) * (2 * .pi / 4) + phase
            return (3 * cos(angle), 3 * sin(angle))
        }

        public var ownName: String? { client.clientID.map { "\(label) #\($0.value)" } }

        public func update(dt: Double) {
            time += dt
            client.update(dt: dt)
            if client.clientID != nil, !labelSent {
                labelSent = client.send(message: Array(label.utf8))
            }
            if client.clientID != nil {
                let (x, z) = target(at: time)
                client.sendInput(NetZone.encode(x: x, z: z))
            }
            guard let id = client.clientID else { return }
            world.query(Name.self) { entity, name in
                // Players named by their label (not "player #n" yet), other than this one.
                guard !name.value.hasPrefix("player #"), !name.value.hasSuffix(" #\(id.value)"), name.value.contains(" #"),
                      let transform = world.get(Transform.self, for: entity) else { return }
                let position = transform.position
                if var sighting = others[name.value] {
                    let step = length(position - sighting.latest)
                    if step < 1 { sighting.travelled += step } // (not the first jump onto the circle)
                    sighting.latest = position
                    sighting.updates += 1
                    others[name.value] = sighting
                } else {
                    others[name.value] = Sighting(name: name.value, first: position, latest: position, travelled: 0, updates: 1)
                }
            }
        }

        /// Other players seen to walk at least `distance` meters.
        public func movingOthers(atLeast distance: Float = 2) -> [String] {
            others.values.filter { $0.travelled >= distance }.map(\.name).sorted()
        }

        /// One line of JSON: the state and what was seen.
        public func reportJSON() -> String {
            let state: String
            switch client.state {
            case .connecting: state = "connecting"
            case .connected(let id): state = "connected #\(id.value)"
            case .disconnected(let reason): state = "disconnected \(reason)"
            }
            let entries = others.values.sorted { $0.name < $1.name }.map {
                "{\"name\":\"\($0.name)\",\"travelled\":\(($0.travelled * 100).rounded() / 100),\"x\":\(($0.latest.x * 100).rounded() / 100),\"z\":\(($0.latest.z * 100).rounded() / 100)}"
            }
            return "{\"label\":\"\(label)\",\"time\":\((time * 10).rounded() / 10),\"state\":\"\(state)\",\"others\":[\(entries.joined(separator: ","))]}"
        }
    }
}
