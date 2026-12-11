#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineScene

// Accounts, login and character select (ACRO_NEEDS 15, docs/Accounts.md): the JSON the account
// service (AcroAuth, a separate server process) and its clients (`AcroLoginClient`) exchange, and
// the identity a connect token carries to the game server. Shared by both sides so they can't
// drift; nothing here does cryptography, so web builds use it too.

/// A logged-in session: a short-lived access token (sent as `Authorization: Bearer`) and a
/// long-lived refresh token (kept on the device to log in again without the password). Both are
/// opaque random strings; the service stores only their hashes.
public struct AcroSession: Codable, Equatable, Sendable {
    public var accountID: UInt64
    public var email: String
    public var accessToken: String
    public var refreshToken: String
    /// Seconds the access token is valid for from when it was issued.
    public var expiresIn: Int
    /// Seconds the refresh token is valid for.
    public var refreshExpiresIn: Int
    /// Whether the account still has to verify its email (when the service requires it, nothing
    /// but `verify` works until then).
    public var verified: Bool

    public init(accountID: UInt64, email: String, accessToken: String, refreshToken: String, expiresIn: Int, refreshExpiresIn: Int, verified: Bool) {
        self.accountID = accountID
        self.email = email
        self.accessToken = accessToken
        self.refreshToken = refreshToken
        self.expiresIn = expiresIn
        self.refreshExpiresIn = refreshExpiresIn
        self.verified = verified
    }
}

/// A realm: one game world (a game server or, later, a cluster behind a gateway).
public struct AcroRealm: Codable, Equatable, Sendable {
    public var id: Int
    public var name: String
    /// "online", "offline" or "unknown" (not checked yet).
    public var status: String
    /// Players online, as its last health check or heartbeat said.
    public var population: Int
    /// The server's client cap (0: unknown).
    public var capacity: Int

    public init(id: Int, name: String, status: String, population: Int, capacity: Int) {
        self.id = id
        self.name = name
        self.status = status
        self.population = population
        self.capacity = capacity
    }

    /// "low", "medium", "high" or "full" for a realm list.
    public var load: String {
        guard capacity > 0 else { return population > 0 ? "medium" : "low" }
        let fill = Double(population) / Double(capacity)
        return fill >= 1 ? "full" : fill >= 0.66 ? "high" : fill >= 0.33 ? "medium" : "low"
    }
}

/// One of an account's characters.
public struct AcroCharacter: Codable, Equatable, Sendable {
    public var id: UInt64
    public var realmID: Int
    public var realm: String
    public var name: String
    public var race: String
    public var characterClass: String
    /// The game's appearance description (any JSON object: body, face, colors, ...).
    public var appearance: JSONValue
    /// The key the game server stores this character under (`CharacterRecord`, inventory, quests).
    public var ownerKey: String
    /// Unix seconds, or nil when never played.
    public var lastPlayed: Int?

    public init(id: UInt64, realmID: Int, realm: String, name: String, race: String, characterClass: String,
                appearance: JSONValue = .object([:]), ownerKey: String, lastPlayed: Int? = nil) {
        self.id = id
        self.realmID = realmID
        self.realm = realm
        self.name = name
        self.race = race
        self.characterClass = characterClass
        self.appearance = appearance
        self.ownerKey = ownerKey
        self.lastPlayed = lastPlayed
    }

    enum CodingKeys: String, CodingKey {
        case id, realmID, realm, name, race, characterClass = "class", appearance, ownerKey, lastPlayed
    }
}

/// What a new character is made from.
public struct AcroNewCharacter: Codable, Equatable, Sendable {
    public var realmID: Int
    public var name: String
    public var race: String
    public var characterClass: String
    public var appearance: JSONValue

    public init(realmID: Int, name: String, race: String, characterClass: String, appearance: JSONValue = .object([:])) {
        self.realmID = realmID
        self.name = name
        self.race = race
        self.characterClass = characterClass
        self.appearance = appearance
    }

    enum CodingKeys: String, CodingKey { case realmID, name, race, characterClass = "class", appearance }
}

/// The answer to selecting a character: a connect token for the realm's game server.
public struct AcroSelection: Codable, Equatable, Sendable {
    public var character: AcroCharacter
    /// The connect token (`NetConnectToken.hex`): pass it to `NetClient` / `--token`.
    public var token: String
    /// Where to connect, in order of preference (the realm's addresses: `host:7777`, `wss://host:7778`, ...).
    public var servers: [String]
    /// Unix seconds after which the token no longer opens a connection (connect before then; select again after).
    public var expiresAt: Int

    public init(character: AcroCharacter, token: String, servers: [String], expiresAt: Int) {
        self.character = character
        self.token = token
        self.servers = servers
        self.expiresAt = expiresAt
    }

    /// The decoded connect token.
    public func connectToken() throws -> NetConnectToken { try NetConnectToken(hex: token) }

    /// The server to connect to: the first address this client can use. Browsers need wss://
    /// (WebSocket over TLS: no packet encryption in wasm) or WebTransport; native clients take
    /// the first one (UDP is listed first by convention).
    public func server(forBrowser: Bool) -> NetServerAddress? {
        let parsed = servers.compactMap(NetServerAddress.init)
        guard forBrowser else { return parsed.first }
        return parsed.first { $0.isWebTransport } ?? parsed.first { $0.isWebSocket }
    }
}

/// An error answer: `{"error": "<code>", "message": "..."}` with an HTTP status.
public struct AcroErrorBody: Codable, Equatable, Sendable {
    public var error: String
    public var message: String
    /// Seconds to wait before trying again (rate limits, lockouts).
    public var retryAfter: Int?

    public init(error: String, message: String, retryAfter: Int? = nil) {
        self.error = error
        self.message = message
        self.retryAfter = retryAfter
    }
}

/// Requests' bodies.
public enum AcroLoginRequests {
    public struct Credentials: Codable, Sendable {
        public var email: String
        public var password: String
        /// A name for the device ("MacBook", "Chrome"); shown in session lists, never trusted.
        public var device: String?
        public init(email: String, password: String, device: String? = nil) {
            self.email = email
            self.password = password
            self.device = device
        }
    }

    public struct Refresh: Codable, Sendable {
        public var refreshToken: String
        public init(refreshToken: String) { self.refreshToken = refreshToken }
    }

    public struct Verify: Codable, Sendable {
        public var email: String
        public var code: String
        public init(email: String, code: String) {
            self.email = email
            self.code = code
        }
    }
}

/// Who a connect token from the account service is for: put in the token's (sealed) user data,
/// read by the game server (`DedicatedServer` uses `ownerKey` as the owner of the player's
/// character, inventory and quests). The client can't read or change it.
///
/// Encoding: `"ACID"` | version (1, or 2 with an appearance) | account id u64 | character id u64 |
/// realm u32 | owner key (u8 length, utf8) | character name (u8 length, utf8) | version 2: the
/// character's appearance (u8 length, `CharacterAppearance.compactBytes`) [| role u8],
/// little-endian; at most 256 bytes. The trailing role byte is optional (absent: player), so tokens
/// from before roles (either version) still read, and servers from before roles ignore it.
public struct NetTokenIdentity: Equatable, Sendable {
    public var accountID: UInt64
    public var characterID: UInt64
    public var realmID: UInt32
    public var ownerKey: String
    public var characterName: String
    /// The character's appearance in its compact form (`CharacterAppearance(compactBytes:)`);
    /// empty: none. The game server puts it on the player's character.
    public var appearance: [UInt8]
    /// The account's role when the token was issued (`AcroRole`, docs/LiveOps.md "Roles").
    public var role: AcroRole

    public init(accountID: UInt64, characterID: UInt64, realmID: UInt32, ownerKey: String, characterName: String, appearance: [UInt8] = [],
                role: AcroRole = .player) {
        self.accountID = accountID
        self.characterID = characterID
        self.realmID = realmID
        self.ownerKey = ownerKey
        self.characterName = characterName
        self.appearance = appearance
        self.role = role
    }

    static let magic: [UInt8] = Array("ACID".utf8)

    /// The owner key the account service gives a character: `character-<id>`.
    public static func ownerKey(characterID: UInt64) -> String { "character-\(characterID)" }

    public func encoded() -> [UInt8] {
        var w = ByteWriter()
        w.bytes(Self.magic)
        let look = appearance.count <= 160 ? appearance : []
        w.u8(look.isEmpty ? 1 : 2)
        w.u64(accountID)
        w.u64(characterID)
        w.u32(realmID)
        let owner = Array(ownerKey.utf8.prefix(100))
        w.u8(UInt8(owner.count))
        w.bytes(owner)
        let name = Array(characterName.utf8.prefix(100))
        w.u8(UInt8(name.count))
        w.bytes(name)
        if !look.isEmpty {
            w.u8(UInt8(look.count))
            w.bytes(look)
        }
        if role != .player { w.u8(role.rank) }
        return w.data
    }

    /// The identity in a token's user data, or nil when it holds something else.
    public init?(userData: [UInt8]) {
        var r = ByteReader(userData)
        guard let magic = try? r.bytes(4), magic == Self.magic, let version = try? r.u8(), version == 1 || version == 2,
              let account = try? r.u64(), let character = try? r.u64(), let realm = try? r.u32(),
              let ownerLength = try? r.u8(), let owner = try? r.bytes(Int(ownerLength)),
              let nameLength = try? r.u8(), let name = try? r.bytes(Int(nameLength)),
              let ownerKey = String(acroUTF8: owner), !ownerKey.isEmpty,
              let characterName = String(acroUTF8: name) else { return nil }
        var appearance: [UInt8] = []
        if version == 2 {
            guard let count = try? r.u8(), let bytes = try? r.bytes(Int(count)) else { return nil }
            appearance = bytes
        }
        let role = (try? r.u8()).flatMap { AcroRole(rank: $0) } ?? .player
        self.init(accountID: account, characterID: character, realmID: realm, ownerKey: ownerKey, characterName: characterName, appearance: appearance,
                  role: role)
    }
}

/// An account's role (docs/LiveOps.md "Roles"), stored by the account service and sealed into
/// connect tokens so game servers know a moderator or game master without asking. Each role can do
/// what the ones below it can.
public enum AcroRole: String, Codable, CaseIterable, Comparable, Sendable {
    case player, moderator
    case gameMaster = "gm"
    case admin

    public var rank: UInt8 {
        switch self {
        case .player: 0
        case .moderator: 1
        case .gameMaster: 2
        case .admin: 3
        }
    }

    public init?(rank: UInt8) {
        guard let role = Self.allCases.first(where: { $0.rank == rank }) else { return nil }
        self = role
    }

    /// "gm", "GM", "gamemaster", "game-master", "mod" and the raw values.
    public init?(name: String) {
        let key = name.lowercased().replacingOccurrences(of: "-", with: "").replacingOccurrences(of: "_", with: "")
        if let role = AcroRole(rawValue: key) { self = role; return }
        switch key {
        case "gamemaster": self = .gameMaster
        case "mod": self = .moderator
        default: return nil
        }
    }

    public static func < (a: AcroRole, b: AcroRole) -> Bool { a.rank < b.rank }

    /// Moderators and up (chat moderation, kicks, inspection).
    public var isStaff: Bool { self >= .moderator }
    /// Game masters and admins: the world-changing GM tools, and the social services' `gameMaster`.
    public var isGameMaster: Bool { self >= .gameMaster }
}

extension String {
    /// `bytes` as UTF-8, or nil when they aren't valid UTF-8.
    init?(acroUTF8 bytes: [UInt8]) {
        var decoded = ""
        var iterator = bytes.makeIterator()
        var codec = UTF8()
        while true {
            switch codec.decode(&iterator) {
            case .scalarValue(let scalar): decoded.unicodeScalars.append(scalar)
            case .emptyInput: self = decoded; return
            case .error: return nil
            }
        }
    }
}
