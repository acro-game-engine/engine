// Dedicated servers run on macOS and Linux (POSIX sockets: see UDPTransport and ServerHealthEndpoint).
#if canImport(Darwin) || canImport(Glibc)
import Foundation
import EngineCore
import EngineViewport
import EngineScene
import EngineGameplay
import EngineGraphics
import EngineBackends
import EngineText
import EnginePhysics
import EngineAudio
import EngineAssets
import EngineUI
import EngineRendering
import EngineNet

/// One value of a `ServerLog` line's fields.
public enum ServerLogValue: Sendable, Equatable, ExpressibleByStringLiteral, ExpressibleByIntegerLiteral,
                            ExpressibleByFloatLiteral, ExpressibleByBooleanLiteral {
    case string(String)
    case int(Int)
    case double(Double)
    case bool(Bool)

    public init(stringLiteral value: String) { self = .string(value) }
    public init(integerLiteral value: Int) { self = .int(value) }
    public init(floatLiteral value: Double) { self = .double(value) }
    public init(booleanLiteral value: Bool) { self = .bool(value) }

    var json: String {
        switch self {
        case .string(let text): ServerLog.quoted(text)
        case .int(let number): String(number)
        case .double(let number): number.isFinite ? String(format: "%.3f", number) : "null"
        case .bool(let flag): flag ? "true" : "false"
        }
    }

    var text: String {
        switch self {
        case .string(let text): text
        case .int(let number): String(number)
        case .double(let number): String(format: "%.3f", number)
        case .bool(let flag): flag ? "true" : "false"
        }
    }
}

/// How a dedicated server writes its log.
public enum ServerLogFormat: String, Sendable, Codable, CaseIterable {
    /// One JSON object per line (`{"time":…,"level":"info","event":"client.connected","client":1}`),
    /// for log collectors (Docker's json-file driver, journald, Loki, CloudWatch…).
    case json
    /// `2026-12-02T10:00:00.000Z info client.connected client=1`, for people.
    case text
}

/// The structured log of a dedicated server (`DedicatedServer`): an event name and fields per
/// line on standard output, as JSON lines or text. Thread-safe. `captureEngineLog` routes the
/// engine's own messages (`EngineLog`) through it as `engine.log` events.
public final class ServerLog: @unchecked Sendable {
    public let format: ServerLogFormat
    /// Where lines go (standard output by default; tests collect them).
    private let write: @Sendable (String) -> Void
    private let lock = NSLock()
    private let clock: @Sendable () -> Date

    public init(format: ServerLogFormat = .json, clock: @escaping @Sendable () -> Date = { Date() },
                write: (@Sendable (String) -> Void)? = nil) {
        self.format = format
        self.clock = clock
        self.write = write ?? { line in FileHandle.standardOutput.write(Data((line + "\n").utf8)) }
    }

    public func info(_ event: String, _ fields: KeyValuePairs<String, ServerLogValue> = [:]) { log(.info, event, fields) }
    public func warning(_ event: String, _ fields: KeyValuePairs<String, ServerLogValue> = [:]) { log(.warning, event, fields) }
    public func error(_ event: String, _ fields: KeyValuePairs<String, ServerLogValue> = [:]) { log(.error, event, fields) }

    public func log(_ level: EngineLog.Level, _ event: String, _ fields: KeyValuePairs<String, ServerLogValue> = [:]) {
        log(level, event, Array(fields.map { ($0.key, $0.value) }))
    }

    public func log(_ level: EngineLog.Level, _ event: String, _ fields: [(String, ServerLogValue)]) {
        let line = Self.line(level: level, event: event, fields: fields, format: format, time: clock())
        lock.withLock {
            write(line)
            if level >= .warning { problemCounts["\(level.name)|\(event)", default: 0] += 1 }
        }
    }

    private var problemCounts: [String: Int] = [:]

    /// Warnings and errors logged so far, by level ("warning", "error") and event (metrics: `acro_log_problems_total`).
    public var problems: [(level: String, event: String, count: Int)] {
        lock.withLock {
            problemCounts.map { key, count in
                let parts = key.split(separator: "|", maxSplits: 1).map(String.init)
                return (parts[0], parts.count > 1 ? parts[1] : "", count)
            }
        }
    }

    /// Sends `EngineLog` messages (asset warnings, module errors…) here as `engine.log` events.
    public func captureEngineLog() {
        EngineLog.setHandler { [weak self] level, message in
            self?.log(level, "engine.log", [("message", .string(message))])
        }
    }

    static func line(level: EngineLog.Level, event: String, fields: [(String, ServerLogValue)], format: ServerLogFormat, time: Date) -> String {
        let stamp = timestamp(time)
        switch format {
        case .json:
            var parts = ["\"time\":\(quoted(stamp))", "\"level\":\(quoted(level.name))", "\"event\":\(quoted(event))"]
            for (key, value) in fields { parts.append("\(quoted(key)):\(value.json)") }
            return "{" + parts.joined(separator: ",") + "}"
        case .text:
            let rest = fields.map { key, value in
                let text = value.text
                return text.contains(" ") || text.isEmpty ? "\(key)=\(quoted(text))" : "\(key)=\(text)"
            }
            return ([stamp, level.name, event] + rest).joined(separator: " ")
        }
    }

    /// RFC 3339 / ISO 8601 in UTC with milliseconds.
    static func timestamp(_ date: Date) -> String {
        let seconds = date.timeIntervalSince1970
        var whole = time_t(floor(seconds))
        let millis = min(Int((seconds - floor(seconds)) * 1000), 999)
        var parts = tm()
        gmtime_r(&whole, &parts)
        return String(format: "%04d-%02d-%02dT%02d:%02d:%02d.%03dZ", Int(parts.tm_year) + 1900, Int(parts.tm_mon) + 1, Int(parts.tm_mday),
                      Int(parts.tm_hour), Int(parts.tm_min), Int(parts.tm_sec), millis)
    }

    /// A JSON string literal.
    static func quoted(_ text: String) -> String {
        var out = "\""
        for scalar in text.unicodeScalars {
            switch scalar {
            case "\"": out += "\\\""
            case "\\": out += "\\\\"
            case "\n": out += "\\n"
            case "\r": out += "\\r"
            case "\t": out += "\\t"
            case let c where c.value < 0x20: out += String(format: "\\u%04x", c.value)
            default: out.unicodeScalars.append(scalar)
            }
        }
        return out + "\""
    }
}
#endif
