#if !os(WASI)
import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import EngineNet
import EngineScene
import EngineGameplay
import EngineViewport
import EngineKit
import EngineGameUI

// Live operations (ACRO_NEEDS 35, Roadmap 14B basics, docs/LiveOps.md "Telemetry"): opt-in client
// telemetry. Off unless the player said yes (`TelemetryConsent`: a game's settings screen calls
// `set(true)`, or `--telemetry on` once); `ACRO_TELEMETRY=0` turns it off whatever was chosen. Events
// (session start and end, zone changes, deaths, quest completions, frame-rate buckets, a game's own)
// are batched and sent to the account service (`POST /v1/telemetry`) every 30 s, with an anonymous
// install id (random; `set(false)` forgets it) and a per-run session id: no account, character,
// name, email, address or chat text is sent.

/// The player's telemetry choice, kept in the user data folder (`<app>/telemetry.json`, mode 0600).
public struct TelemetryConsent: Codable, Equatable, Sendable {
    public var enabled: Bool
    /// Random; regenerated after the player turns telemetry off and on again.
    public var installID: String
    public var decidedAt: Double

    public static func url(app: String) -> URL? {
        FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask).first?
            .appendingPathComponent(app).appendingPathComponent("telemetry.json")
    }

    /// The stored choice (nil: never asked, which means off).
    public static func load(app: String) -> TelemetryConsent? {
        guard let url = url(app: app), let data = try? Data(contentsOf: url) else { return nil }
        return try? JSONDecoder().decode(TelemetryConsent.self, from: data)
    }

    /// Stores the player's choice; turning it off forgets the install id.
    @discardableResult
    public static func set(_ enabled: Bool, app: String) -> TelemetryConsent {
        let consent = TelemetryConsent(enabled: enabled, installID: enabled ? (load(app: app)?.installID ?? TelemetryClient.randomID()) : "",
                                       decidedAt: Date().timeIntervalSince1970)
        if let url = url(app: app) {
            try? FileManager.default.createDirectory(at: url.deletingLastPathComponent(), withIntermediateDirectories: true)
            if let data = try? JSONEncoder().encode(consent) {
                FileManager.default.createFile(atPath: url.path, contents: data, attributes: [.posixPermissions: 0o600])
            }
        }
        return consent
    }

    /// Whether telemetry runs: the stored choice, unless `ACRO_TELEMETRY` says otherwise (0: never;
    /// 1: this run, for tests and bots).
    public static func isEnabled(app: String, environment: [String: String] = ProcessInfo.processInfo.environment) -> Bool {
        switch environment["ACRO_TELEMETRY"] {
        case "0", "off", "false": return false
        case "1", "on", "true": return true
        default: return load(app: app)?.enabled == true
        }
    }
}

/// Batches telemetry events and sends them (see the notes at the top of this file).
public final class TelemetryClient: @unchecked Sendable {
    /// The game's client (exported players and GameRunner set it when the player opted in); the
    /// stock clients record frame rates, deaths and quest completions through it.
    public nonisolated(unsafe) static var shared: TelemetryClient?

    public let app: String
    public let version: String
    public let endpoint: URL
    public let installID: String
    public let sessionID: String
    /// Seconds between sends.
    public var flushInterval: Double = 30
    private let started = Date().timeIntervalSince1970
    private let lock = NSLock()
    private var queue: [AcroTelemetryEvent] = []
    private var lastFlush = Date().timeIntervalSince1970
    private var frames = 0
    private var frameTime = 0.0
    public private(set) var sent = 0
    public private(set) var failed = 0

    /// A client for `baseURL` (the account service), or nil when the player hasn't opted in.
    public static func start(app: String, version: String = EngineVersion.current, baseURL: String?,
                             environment: [String: String] = ProcessInfo.processInfo.environment) -> TelemetryClient? {
        guard let baseURL, TelemetryConsent.isEnabled(app: app, environment: environment) else { return nil }
        let stored = TelemetryConsent.load(app: app)?.installID ?? ""
        let install = !stored.isEmpty ? stored : environment["ACRO_TELEMETRY_INSTALL"] ?? randomID()
        let client = TelemetryClient(app: app, version: version, baseURL: baseURL, installID: install)
        client?.record("session.start")
        return client
    }

    public init?(app: String, version: String = EngineVersion.current, baseURL: String, installID: String, sessionID: String = TelemetryClient.randomID()) {
        let base = baseURL.hasSuffix("/") ? String(baseURL.dropLast()) : baseURL
        guard let url = URL(string: base + "/v1/telemetry") else { return nil }
        self.app = app
        self.version = version
        endpoint = url
        self.installID = installID
        self.sessionID = sessionID
    }

    /// 32 random hex digits.
    public static func randomID() -> String {
        var generator = SystemRandomNumberGenerator()
        return (0..<2).map { _ in
            let n = generator.next() as UInt64
            let s = String(n, radix: 16)
            return String(repeating: "0", count: 16 - s.count) + s
        }.joined()
    }

    /// Queues an event; `data` keeps at most 6 short entries (never player-written text).
    public func record(_ name: String, value: Double? = nil, data: [String: String]? = nil) {
        let event = AcroTelemetryEvent(name: String(name.prefix(AcroTelemetryLimits.nameLength)), t: Date().timeIntervalSince1970 - started, value: value,
                                       data: data.map { Dictionary($0.prefix(AcroTelemetryLimits.dataEntries).map { ($0.key, String($0.value.prefix(64))) },
                                                                   uniquingKeysWith: { a, _ in a }) })
        let full = lock.withLock { () -> Bool in
            queue.append(event)
            if queue.count > 1000 { queue.removeFirst(queue.count - 1000) }
            return queue.count >= 100
        }
        if full { flush() }
    }

    /// Counts a frame; every 10 s records the frame rate's bucket (`fps`, value = the bucket's lower
    /// edge, data `avg`). Sends when the interval passed.
    public func frame(dt: Double) {
        guard dt > 0, dt < 5 else { return }
        frames += 1
        frameTime += dt
        if frameTime >= 10 {
            let fps = Double(frames) / frameTime
            record("fps", value: AcroTelemetryLimits.fpsBucket(fps), data: ["avg": String(Int(fps.rounded()))])
            frames = 0
            frameTime = 0
        }
        if Date().timeIntervalSince1970 - lock.withLock({ lastFlush }) >= flushInterval { flush() }
    }

    /// Records `session.end` and sends what is queued, waiting up to `timeout` seconds.
    public func end(timeout: Double = 3) {
        record("session.end", value: Date().timeIntervalSince1970 - started)
        let done = DispatchSemaphore(value: 0)
        flush { done.signal() }
        _ = done.wait(timeout: .now() + timeout)
    }

    /// Sends the queued events (in the background).
    public func flush(completion: (@Sendable () -> Void)? = nil) {
        let events: [AcroTelemetryEvent] = lock.withLock {
            lastFlush = Date().timeIntervalSince1970
            let batch = Array(queue.prefix(AcroTelemetryLimits.eventsPerBatch))
            queue.removeFirst(batch.count)
            return batch
        }
        guard !events.isEmpty else { completion?(); return }
        let batch = AcroTelemetryBatch(installID: installID, sessionID: sessionID, app: app, version: version, platform: CrashReportUploader.platform, events: events)
        var request = URLRequest(url: endpoint)
        request.httpMethod = "POST"
        request.timeoutInterval = 10
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = try? JSONEncoder().encode(batch)
        URLSession.shared.dataTask(with: request) { [self] _, response, _ in
            let ok = ((response as? HTTPURLResponse)?.statusCode).map { (200..<300).contains($0) } ?? false
            lock.withLock { if ok { sent += events.count } else { failed += events.count } }
            completion?()
        }.resume()
    }
}

/// Turns what a client sees of its player into telemetry events: deaths (its `Health` becoming
/// dead) and quest completions (its quest record's turn-in counts going up). The stock clients call
/// `update` every frame.
@MainActor
public final class TelemetryWorldWatcher {
    private var wasDead = false
    private var completed: [String: Int]?
    /// Sent with deaths (the scene or zone).
    public var zone = ""

    public init() {}

    public func update(world: World, player: Entity?, client: TelemetryClient?) {
        guard let client, let player, world.isAlive(player) else { return }
        let dead = world.get(Health.self, for: player)?.dead ?? false
        if dead && !wasDead { client.record("death", data: zone.isEmpty ? nil : ["zone": zone]) }
        wasDead = dead
        let now = world.questLog(of: player).completed
        if let before = completed {
            for (quest, count) in now where count > (before[quest] ?? 0) { client.record("quest.complete", data: ["quest": quest]) }
        }
        completed = now
    }
}
#endif
