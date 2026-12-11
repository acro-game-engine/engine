#if !os(WASI)
import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import EngineCore
import EngineNet
import EngineViewport
import EngineKit
import EngineGameUI

// Live operations (ACRO_NEEDS 35, docs/LiveOps.md "Crash reports"): crash reports from game
// clients reach the account service. The engine's `CrashReporter` (EngineCore) already catches
// fatal signals and `engineFatal` on macOS, Linux and Windows and writes a text report (reason,
// backtrace, engine and GPU info, the last log lines). `CrashReportUploader.prepare` points it at
// the game's own folder (`<user data>/<app>/crashes`), installs it (also for headless clients that
// never make an `Engine`) and tags reports with the app, version and session; the next start
// uploads what an earlier run left (`POST /v1/crash`) and deletes each report the service took.
// Web builds report from JavaScript (window.onerror / unhandledrejection, Web/index.html).

public enum CrashReportUploader {
    public static var platform: String {
        #if os(macOS)
        return "macos"
        #elseif os(Linux)
        return "linux"
        #elseif os(Windows)
        return "windows"
        #else
        return "other"
        #endif
    }

    /// The folder a game's reports go to.
    public static func directory(app: String) -> URL? {
        FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask).first?
            .appendingPathComponent(app).appendingPathComponent("crashes")
    }

    /// Points the engine's crash reporter at `app`'s folder (unless `ENGINE_CRASH_DIR` says
    /// otherwise), installs it, tags reports, and uploads reports earlier runs left to
    /// `reportURL` (nil: they wait). Returns the folder.
    @discardableResult
    public static func prepare(app: String, version: String = EngineVersion.current, reportURL: String?,
                               sessionID: String = TelemetryClient.randomID(), wait: Double = 3) -> URL {
        #if !os(Windows)
        if ProcessInfo.processInfo.environment["ENGINE_CRASH_DIR"]?.isEmpty ?? true, let folder = directory(app: app) {
            setenv("ENGINE_CRASH_DIR", folder.path, 1)
        }
        #endif
        let folder = CrashReporter.directory
        try? FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
        CrashReporter.setInfo("app", app)
        CrashReporter.setInfo("version", version)
        CrashReporter.setInfo("platform", platform)
        CrashReporter.setInfo("session", sessionID)
        CrashReporter.install()
        if let reportURL, !pendingReports(in: folder).isEmpty {
            // Waits a moment (a client that exits at once still sends them), at most `wait` seconds.
            let done = DispatchSemaphore(value: 0)
            uploadPending(to: reportURL, directory: folder) { _ in done.signal() }
            _ = done.wait(timeout: .now() + wait)
        }
        return folder
    }

    /// Crashes the process on purpose (`--crash-test`, `ACRO_CRASH_TEST`): the end-to-end check.
    public static func crashForTesting() -> Never {
        CrashReporter.setInfo("test", "--crash-test")
        let pointer = UnsafeMutablePointer<Int>(bitPattern: 8)!
        pointer.pointee = 42
        fatalError("unreachable")
    }

    /// A report file as the service takes it (nil: not a report).
    public static func parse(_ text: String, modified: Double) -> AcroCrashReport? {
        guard text.hasPrefix("Engine crash report") else { return nil }
        var fields: [String: String] = [:]
        var section = ""
        var backtrace: [String] = []
        var engine: [String: String] = [:]
        for raw in text.split(separator: "\n", omittingEmptySubsequences: false) {
            let line = String(raw)
            if line == "Engine" || line == "Backtrace" || line == "Last log lines" { section = line; continue }
            if line.hasPrefix("  ") {
                let body = String(line.dropFirst(2))
                if section == "Backtrace" { backtrace.append(body) }
                if section == "Engine", let colon = body.firstIndex(of: ":") {
                    engine[String(body[..<colon])] = body[body.index(after: colon)...].trimmingCharacters(in: .whitespaces)
                }
            } else if section.isEmpty, let colon = line.firstIndex(of: ":") {
                fields[String(line[..<colon])] = line[line.index(after: colon)...].trimmingCharacters(in: .whitespaces)
            }
        }
        let date = fields["Date"].flatMap { ISO8601DateFormatter().date(from: $0) }?.timeIntervalSince1970 ?? modified
        return AcroCrashReport(app: engine["app"] ?? fields["Process"]?.split(separator: " ").first.map(String.init) ?? "unknown",
                               version: engine["version"] ?? "", platform: engine["platform"] ?? platform, os: fields["OS"] ?? "",
                               kind: engine["test"] != nil ? "test" : "signal", message: fields["Reason"] ?? "crash",
                               backtrace: backtrace.joined(separator: "\n"), time: date, sessionID: engine["session"] ?? "")
    }

    /// The reports in `directory` other than this process's own.
    public static func pendingReports(in directory: URL) -> [(url: URL, report: AcroCrashReport)] {
        guard let files = try? FileManager.default.contentsOfDirectory(at: directory, includingPropertiesForKeys: [.contentModificationDateKey]) else { return [] }
        let mine = CrashReporter.lastReportURL?.standardizedFileURL
        return files.filter { $0.lastPathComponent.hasPrefix("crash-") && $0.pathExtension == "txt" && $0.standardizedFileURL != mine }
            .sorted { $0.lastPathComponent < $1.lastPathComponent }
            .compactMap { file in
                let modified = (try? file.resourceValues(forKeys: [.contentModificationDateKey]).contentModificationDate)?.timeIntervalSince1970 ?? 0
                guard let text = try? String(contentsOf: file, encoding: .utf8), let report = parse(text, modified: modified) else { return nil }
                return (file, report)
            }
    }

    /// Sends up to 10 pending reports to `reportURL`'s `/v1/crash` in the background; each is
    /// deleted once the service took it (or refused it as malformed); reports older than 14 days
    /// are deleted unsent. `completion` gets the number sent.
    public static func uploadPending(to reportURL: String, directory: URL, completion: (@Sendable (Int) -> Void)? = nil) {
        let reports = pendingReports(in: directory).prefix(10)
        let base = reportURL.hasSuffix("/") ? String(reportURL.dropLast()) : reportURL
        guard !reports.isEmpty, let url = URL(string: base + "/v1/crash") else { completion?(0); return }
        let group = DispatchGroup()
        let sent = LiveOpsCounter()
        for (file, report) in reports {
            if Date().timeIntervalSince1970 - report.time > 14 * 86400 {
                try? FileManager.default.removeItem(at: file)
                continue
            }
            var request = URLRequest(url: url)
            request.httpMethod = "POST"
            request.timeoutInterval = 10
            request.setValue("application/json", forHTTPHeaderField: "Content-Type")
            request.httpBody = try? JSONEncoder().encode(report)
            group.enter()
            URLSession.shared.dataTask(with: request) { _, response, _ in
                if let status = (response as? HTTPURLResponse)?.statusCode, (200..<300).contains(status) || status == 400 || status == 413 {
                    try? FileManager.default.removeItem(at: file)
                    if (200..<300).contains(status) { sent.add() }
                }
                group.leave()
            }.resume()
        }
        group.notify(queue: .global()) { completion?(sent.value) }
    }
}

/// A count shared across threads.
final class LiveOpsCounter: @unchecked Sendable {
    private let lock = NSLock()
    private var count = 0
    func add() { lock.lock(); count += 1; lock.unlock() }
    var value: Int { lock.lock(); defer { lock.unlock() }; return count }
}
#endif
