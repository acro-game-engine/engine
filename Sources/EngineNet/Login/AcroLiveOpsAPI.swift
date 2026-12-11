#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif

// Live operations (ACRO_NEEDS 35, docs/LiveOps.md): the JSON the account service, the GM tools and
// clients exchange for roles and API keys, bans, crash reports and telemetry. Shared by both sides
// (like AcroLoginAPI.swift); nothing here does cryptography, so web builds use it too.

/// Who a GM API key (or a staff session) belongs to: `GET /v1/gm/whoami`.
public struct AcroStaffIdentity: Codable, Equatable, Sendable {
    public var accountID: UInt64
    /// Masked (`a***@example.com`).
    public var email: String
    public var role: AcroRole
    /// The API key's id (0 for a session).
    public var keyID: Int64

    public init(accountID: UInt64, email: String, role: AcroRole, keyID: Int64) {
        self.accountID = accountID
        self.email = email
        self.role = role
        self.keyID = keyID
    }
}

/// A new GM API key (`POST /v1/gm/keys`, `AcroLoginServer gm key create`): shown once, stored hashed.
public struct AcroAPIKey: Codable, Equatable, Sendable {
    public var id: Int64
    public var key: String
    public var name: String
    public var expiresAt: Int?

    public init(id: Int64, key: String, name: String, expiresAt: Int?) {
        self.id = id
        self.key = key
        self.name = name
        self.expiresAt = expiresAt
    }
}

/// `POST /v1/gm/keys`: a name for the new key and how many days it lasts (default 90; nil body field).
public struct AcroNewAPIKeyRequest: Codable, Equatable, Sendable {
    public var name: String
    public var days: Int?

    public init(name: String, days: Int? = 90) {
        self.name = name
        self.days = days
    }
}

/// `POST /v1/gm/unban`: the bans of the account owning `character`, or the ban `banID`.
public struct AcroUnbanRequest: Codable, Equatable, Sendable {
    public var character: String?
    public var banID: Int64?

    public init(character: String? = nil, banID: Int64? = nil) {
        self.character = character
        self.banID = banID
    }
}

/// A ban asked for by a GM tool (`POST /v1/gm/bans`): an account by character name, email or id.
public struct AcroBanRequest: Codable, Equatable, Sendable {
    public var character: String?
    public var email: String?
    public var accountID: UInt64?
    public var reason: String
    /// Nil: until lifted.
    public var hours: Double?

    public init(character: String? = nil, email: String? = nil, accountID: UInt64? = nil, reason: String, hours: Double? = nil) {
        self.character = character
        self.email = email
        self.accountID = accountID
        self.reason = reason
        self.hours = hours
    }
}

/// What `POST /v1/gm/bans` and `POST /v1/gm/unban` answer.
public struct AcroBanResult: Codable, Equatable, Sendable {
    public var banID: Int64
    public var accountID: UInt64
    public var lifted: Int

    public init(banID: Int64, accountID: UInt64, lifted: Int = 0) {
        self.banID = banID
        self.accountID = accountID
        self.lifted = lifted
    }
}

/// A client crash (`POST /v1/crash`): a native crash handler's backtrace (`CrashReporter`) or a web
/// page's `window.onerror` / `unhandledrejection`. The service caps every field and the body.
public struct AcroCrashReport: Codable, Equatable, Sendable {
    /// The game or app ("SampleGame", "GameRunner").
    public var app: String
    public var version: String
    /// "macos", "linux", "windows", "web".
    public var platform: String
    /// The OS or browser version string.
    public var os: String
    /// "signal", "fatal", "js", "test".
    public var kind: String
    /// The signal name or the JavaScript error's message.
    public var message: String
    /// Backtrace lines or the JavaScript stack.
    public var backtrace: String
    /// Unix seconds when it crashed.
    public var time: Double
    /// The session that crashed (random per run; no account or player id).
    public var sessionID: String

    public init(app: String, version: String, platform: String, os: String, kind: String, message: String, backtrace: String, time: Double,
                sessionID: String) {
        self.app = app
        self.version = version
        self.platform = platform
        self.os = os
        self.kind = kind
        self.message = message
        self.backtrace = backtrace
        self.time = time
        self.sessionID = sessionID
    }
}

/// A stored crash report as `GET /v1/gm/crashes` lists it.
public struct AcroStoredCrash: Codable, Equatable, Sendable {
    public var id: Int64
    public var receivedAt: Double
    public var report: AcroCrashReport

    public init(id: Int64, receivedAt: Double, report: AcroCrashReport) {
        self.id = id
        self.receivedAt = receivedAt
        self.report = report
    }
}

/// One opt-in telemetry event (docs/LiveOps.md "Telemetry"). `name`: `session.start`,
/// `session.end`, `zone.change`, `death`, `quest.complete`, `fps` (value: the bucket's lower edge),
/// or a game's own. `data`: a few short strings (zone, quest id); never free text from players.
public struct AcroTelemetryEvent: Codable, Equatable, Sendable {
    public var name: String
    /// Seconds since the session started.
    public var t: Double
    public var value: Double?
    public var data: [String: String]?

    public init(name: String, t: Double, value: Double? = nil, data: [String: String]? = nil) {
        self.name = name
        self.t = t
        self.value = value
        self.data = data
    }
}

/// A batch of telemetry events (`POST /v1/telemetry`): an anonymous install id (random, resettable),
/// a per-run session id, and the build. No account, character, email or address is sent or stored.
public struct AcroTelemetryBatch: Codable, Equatable, Sendable {
    public var installID: String
    public var sessionID: String
    public var app: String
    public var version: String
    public var platform: String
    public var events: [AcroTelemetryEvent]

    public init(installID: String, sessionID: String, app: String, version: String, platform: String, events: [AcroTelemetryEvent]) {
        self.installID = installID
        self.sessionID = sessionID
        self.app = app
        self.version = version
        self.platform = platform
        self.events = events
    }
}

/// Telemetry limits both sides apply.
public enum AcroTelemetryLimits {
    public static let eventsPerBatch = 200
    public static let nameLength = 48
    public static let dataEntries = 6
    public static let dataLength = 64
    /// The FPS buckets' lower edges (a frame-rate sample goes in the highest one it reaches).
    public static let fpsBuckets: [Double] = [0, 15, 30, 45, 60, 90, 120]

    public static func fpsBucket(_ fps: Double) -> Double { fpsBuckets.last { fps >= $0 } ?? 0 }
}
