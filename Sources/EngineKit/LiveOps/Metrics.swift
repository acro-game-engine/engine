import EngineViewport
import EngineCore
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
#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif

#if !os(WASI)
// Live operations (ACRO_NEEDS 35, docs/LiveOps.md "Metrics"): Prometheus metrics for the zone
// servers, the world service and the login service. A small registry of counters, gauges and
// histograms with labels, rendered in the Prometheus text exposition format (0.0.4) by each
// service's `GET /metrics`. Thread-safe (the login service counts from its worker threads).
//
//   let metrics = MetricsRegistry()
//   metrics.describe("acro_ticks_total", .counter, "Simulation ticks run")
//   metrics.inc("acro_ticks_total")
//   metrics.observe("acro_tick_duration_seconds", 0.012)               // a histogram
//   metrics.set("acro_players", 42, labels: ["zone": "west"])          // a gauge
//   metrics.render()                                                  // the text Prometheus scrapes

public final class MetricsRegistry: @unchecked Sendable {
    public enum Kind: String, Sendable {
        case counter, gauge, histogram
    }

    /// Default histogram buckets for durations in seconds (1 ms … 1 s).
    public static let durationBuckets: [Double] = [0.001, 0.0025, 0.005, 0.01, 0.02, 0.03, 0.04, 0.05, 0.075, 0.1, 0.25, 0.5, 1]

    private struct Series {
        var value: Double = 0
        var buckets: [Double] = []
        var count: Double = 0
        var sum: Double = 0
    }

    private struct Family {
        var kind: Kind
        var help: String
        var buckets: [Double]
        var series: [String: (labels: [(String, String)], series: Series)] = [:]
    }

    private var families: [String: Family] = [:]
    private var order: [String] = []
    private let lock = NSLock()
    /// Called before rendering (outside the lock) to refresh gauges from live state.
    private var collectors: [() -> Void] = []
    /// Labels every series gets (`zone`, `realm`), added when rendering.
    public var constantLabels: [String: String] = [:]

    public init() {}

    /// Declares a metric (its type and help line). Using a name first declares it with an empty help.
    public func describe(_ name: String, _ kind: Kind, _ help: String, buckets: [Double] = MetricsRegistry.durationBuckets) {
        lock.lock()
        defer { lock.unlock() }
        declare(name, kind, help, buckets)
    }

    /// Runs `body` before every `render` (to set gauges from the live state).
    public func collect(_ body: @escaping () -> Void) {
        lock.lock()
        collectors.append(body)
        lock.unlock()
    }

    /// Adds `by` to a counter.
    public func inc(_ name: String, by amount: Double = 1, labels: [String: String] = [:]) {
        update(name, .counter, labels) { $0.value += max(0, amount) }
    }

    /// Sets a gauge (or a counter that is mirrored from a running total).
    public func set(_ name: String, _ value: Double, labels: [String: String] = [:]) {
        lock.lock()
        let kind = families[name]?.kind ?? .gauge
        lock.unlock()
        update(name, kind, labels) { $0.value = value.isFinite ? value : 0 }
    }

    /// Adds an observation to a histogram.
    public func observe(_ name: String, _ value: Double, labels: [String: String] = [:]) {
        lock.lock()
        defer { lock.unlock() }
        declare(name, .histogram, "", Self.durationBuckets)
        let bounds = families[name]!.buckets
        let key = Self.key(labels)
        var entry = families[name]!.series[key] ?? (Self.sorted(labels), Series(buckets: Array(repeating: 0, count: bounds.count)))
        for (i, bound) in bounds.enumerated() where value <= bound { entry.series.buckets[i] += 1 }
        entry.series.count += 1
        entry.series.sum += value.isFinite ? value : 0
        families[name]!.series[key] = entry
    }

    /// Forgets every series of `name` (gauges whose label sets come and go: per zone, per system).
    public func clear(_ name: String) {
        lock.lock()
        families[name]?.series.removeAll()
        lock.unlock()
    }

    /// A counter's or gauge's value (tests).
    public func value(_ name: String, labels: [String: String] = [:]) -> Double? {
        lock.lock()
        defer { lock.unlock() }
        guard let family = families[name], let entry = family.series[Self.key(labels)] else { return nil }
        return family.kind == .histogram ? entry.series.count : entry.series.value
    }

    /// The Prometheus text format.
    public func render() -> String {
        lock.lock()
        let collectors = self.collectors
        lock.unlock()
        for collector in collectors { collector() }
        lock.lock()
        defer { lock.unlock() }
        var out = ""
        let constant = Self.sorted(constantLabels)
        for name in order {
            guard let family = families[name] else { continue }
            if !family.help.isEmpty { out += "# HELP \(name) \(Self.escapeHelp(family.help))\n" }
            out += "# TYPE \(name) \(family.kind.rawValue)\n"
            for key in family.series.keys.sorted() {
                guard let entry = family.series[key] else { continue }
                let labels = constant.filter { c in !entry.labels.contains { $0.0 == c.0 } } + entry.labels
                switch family.kind {
                case .counter, .gauge:
                    out += "\(name)\(Self.format(labels)) \(Self.number(entry.series.value))\n"
                case .histogram:
                    for (i, bound) in family.buckets.enumerated() {
                        out += "\(name)_bucket\(Self.format(labels + [("le", Self.number(bound))])) \(Self.number(entry.series.buckets[i]))\n"
                    }
                    out += "\(name)_bucket\(Self.format(labels + [("le", "+Inf")])) \(Self.number(entry.series.count))\n"
                    out += "\(name)_sum\(Self.format(labels)) \(Self.number(entry.series.sum))\n"
                    out += "\(name)_count\(Self.format(labels)) \(Self.number(entry.series.count))\n"
                }
            }
        }
        return out
    }

    /// The content type of `render()`.
    public static let contentType = "text/plain; version=0.0.4; charset=utf-8"

    // MARK: Plumbing

    private func declare(_ name: String, _ kind: Kind, _ help: String, _ buckets: [Double]) {
        if var family = families[name] {
            if !help.isEmpty { family.help = help }
            families[name] = family
            return
        }
        families[name] = Family(kind: kind, help: help, buckets: buckets.sorted())
        order.append(name)
    }

    private func update(_ name: String, _ kind: Kind, _ labels: [String: String], _ body: (inout Series) -> Void) {
        lock.lock()
        defer { lock.unlock() }
        declare(name, kind, "", Self.durationBuckets)
        let key = Self.key(labels)
        var entry = families[name]!.series[key] ?? (Self.sorted(labels), Series())
        body(&entry.series)
        families[name]!.series[key] = entry
    }

    private static func sorted(_ labels: [String: String]) -> [(String, String)] {
        labels.sorted { $0.key < $1.key }.map { ($0.key, $0.value) }
    }

    private static func key(_ labels: [String: String]) -> String {
        sorted(labels).map { "\($0.0)=\($0.1)" }.joined(separator: "\u{1}")
    }

    static func format(_ labels: [(String, String)]) -> String {
        guard !labels.isEmpty else { return "" }
        return "{" + labels.map { "\(sanitize($0.0))=\"\(escapeValue($0.1))\"" }.joined(separator: ",") + "}"
    }

    /// Label names: letters, digits and underscores, not starting with a digit.
    static func sanitize(_ name: String) -> String {
        var out = String(name.map { $0.isLetter || $0.isNumber || $0 == "_" ? $0 : "_" })
        if let first = out.first, first.isNumber { out = "_" + out }
        return out
    }

    static func escapeValue(_ value: String) -> String {
        value.replacingOccurrences(of: "\\", with: "\\\\").replacingOccurrences(of: "\"", with: "\\\"").replacingOccurrences(of: "\n", with: "\\n")
    }

    static func escapeHelp(_ value: String) -> String {
        value.replacingOccurrences(of: "\\", with: "\\\\").replacingOccurrences(of: "\n", with: "\\n")
    }

    static func number(_ value: Double) -> String {
        if value.isNaN { return "NaN" }
        if value.isInfinite { return value > 0 ? "+Inf" : "-Inf" }
        if value == value.rounded(), abs(value) < 1e15 { return String(Int64(value)) }
        return String(value)
    }
}
#endif
