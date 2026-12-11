import Foundation

// The load test's report (ACRO_NEEDS 34): report.json (everything, with the time series),
// report.md (the summary) and report.html (the summary with charts: inline SVG, no scripts).

public struct LoadReport: Codable, Sendable {
    public struct Phase: Codable, Sendable {
        public var name: String
        public var meanMs: Double
        public var p95Ms: Double
    }

    public struct Server: Codable, Sendable {
        public var name: String
        public var url: String
        /// Over the steady part (after the ramp): the means of the polls' last-200-tick windows,
        /// the worst p95 window, the worst tick.
        public var tickMsMean: Double
        public var tickMsP95: Double
        public var tickMsP95Worst: Double
        public var tickMsMax: Double
        public var measuredTickRate: Double
        public var overruns: Int
        /// Connections (players, standbys and neighbor links on a zone server).
        public var peakClients: Int
        /// Players: a zone's own characters, the world service's sum over zones.
        public var peakPlayers: Int?
        public var cpuPercentMean: Double
        public var cpuPercentMax: Double
        public var memoryMBMax: Double
        public var kbitOutPerSecond: Double
        public var kbitInPerSecond: Double
        public var handoffsOut: Int
        public var handoffsIn: Int
        /// Polls it didn't answer.
        public var downPolls: Int
        public var phasesMs: [Phase]
        public var slowestSystems: [Phase]
        public var samples: [ServerSample]
    }

    public struct Client: Codable, Sendable {
        public var botsRequested: Int
        public var peakPlaying: Int
        public var processes: Int
        public var kbitInPerBot: Double
        public var kbitOutPerBot: Double
        public var snapshotsPerSecondPerBot: Double
        /// The swarm processes' CPU (percent of one core, summed) over the steady part, and per bot.
        public var botCPUPercent: Double
        public var cpuPercentPerBot: Double
        /// Peak resident memory of the swarms (MB), before any bot started, and per bot.
        public var residentMB: Double
        public var baselineMB: Double
        public var mbPerBot: Double
        public var loopMsP95Worst: Double
        public var loopFramesOverBudget: Int
        public var totals: SwarmCounters
        public var latency: [String: LatencySummary]
        public var chatDelivery: [String: LatencySummary]
        public var rtt: LatencySummary
        public var samples: [ClientSample]
    }

    public struct Machine: Codable, Sendable {
        public var host: String
        public var model: String
        public var cores: Int
        public var memoryGB: Double
        public var os: String

        public static func current() -> Machine {
            var model = "?"
            #if canImport(Darwin)
            var size = 0
            sysctlbyname("hw.model", nil, &size, nil, 0)
            if size > 0 {
                var buffer = [CChar](repeating: 0, count: size)
                sysctlbyname("hw.model", &buffer, &size, nil, 0)
                model = String(cString: buffer)
            }
            #endif
            let info = ProcessInfo.processInfo
            return Machine(host: info.hostName, model: model, cores: info.activeProcessorCount,
                           memoryGB: (Double(info.physicalMemory) / 1_073_741_824 * 10).rounded() / 10, os: info.operatingSystemVersionString)
        }
    }

    public var label: String
    public var startedAt: String
    public var bots: Int
    public var rampSeconds: Double
    public var holdSeconds: Double
    public var profiles: String
    public var target: String
    public var machine: Machine
    public var servers: [Server]
    public var client: Client
    /// What limited the run, as far as the numbers tell.
    public var limits: [String]

    // MARK: Reading the numbers

    public func findLimits() -> [String] {
        var notes: [String] = []
        let budget = 50.0
        for s in servers where s.name != "world" {
            if s.tickMsP95Worst > budget { notes.append("\(s.name): tick p95 reached \(f(s.tickMsP95Worst)) ms (budget \(f(budget, 0)) ms at 20 Hz): the server is CPU-bound") }
            if s.overruns > 0 { notes.append("\(s.name): \(s.overruns) overruns (ticks more than five behind)") }
            if s.downPolls > 0 { notes.append("\(s.name): didn't answer \(s.downPolls) health polls") }
        }
        if client.peakPlaying < client.botsRequested {
            notes.append("only \(client.peakPlaying) of \(client.botsRequested) bots were playing at once")
        }
        if client.loopMsP95Worst > 50 || client.loopFramesOverBudget > 100 {
            notes.append("the bot processes fell behind (loop p95 \(f(client.loopMsP95Worst)) ms, \(client.loopFramesOverBudget) frames over 50 ms): the load machine is a limit")
        }
        let disconnects = client.totals.disconnectCount
        if disconnects > 0 { notes.append("\(disconnects) disconnects: " + client.totals.disconnects.sorted { $0.value > $1.value }.map { "\($0.key) \($0.value)" }.joined(separator: ", ")) }
        if client.totals.errorCount > 0 { notes.append("\(client.totals.errorCount) errors: " + client.totals.errors.sorted { $0.value > $1.value }.map { "\($0.key) \($0.value)" }.joined(separator: ", ")) }
        if notes.isEmpty { notes.append("nothing hit a limit: every server held its tick budget and every bot stayed connected") }
        return notes
    }

    func f(_ v: Double, _ digits: Int = 1) -> String { String(format: "%.\(digits)f", v) }

    // MARK: Writing

    public func write(to directory: String) throws {
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys, .withoutEscapingSlashes]
        try encoder.encode(self).write(to: URL(fileURLWithPath: "\(directory)/report.json"))
        try markdown().write(toFile: "\(directory)/report.md", atomically: true, encoding: .utf8)
        try html().write(toFile: "\(directory)/report.html", atomically: true, encoding: .utf8)
    }

    public func markdown() -> String {
        var md = "# Load test\(label.isEmpty ? "" : ": \(label)")\n\n"
        md += "\(startedAt) · \(bots) bots (\(profiles)) · ramp \(f(rampSeconds, 0)) s, hold \(f(holdSeconds, 0)) s · "
        md += "\(machine.model), \(machine.cores) cores, \(f(machine.memoryGB, 0)) GB\n\nTarget: `\(target)`\n\n"
        md += "## What limited it\n\n" + limits.map { "- \($0)" }.joined(separator: "\n") + "\n\n"
        md += "## Servers (steady part, after the ramp)\n\n"
        md += "| Server | Peak players / connections | Tick mean | p95 (mean / worst) | max | Tick rate | CPU mean / max | Memory | Out | In | Handoffs out / in |\n"
        md += "|---|---|---|---|---|---|---|---|---|---|---|\n"
        for s in servers where s.name != "world" {
            md += "| \(s.name) | \(s.peakPlayers.map(String.init) ?? "-") / \(s.peakClients) | \(f(s.tickMsMean, 2)) ms | \(f(s.tickMsP95, 2)) / \(f(s.tickMsP95Worst, 2)) ms | \(f(s.tickMsMax)) ms | "
            md += "\(f(s.measuredTickRate)) | \(f(s.cpuPercentMean))% / \(f(s.cpuPercentMax))% | \(f(s.memoryMBMax)) MB | \(f(s.kbitOutPerSecond, 0)) kbit/s | "
            md += "\(f(s.kbitInPerSecond, 0)) kbit/s | \(s.handoffsOut) / \(s.handoffsIn) |\n"
        }
        for s in servers where s.name == "world" {
            md += "\nWorld service: peak \(s.peakPlayers ?? s.peakClients) players over its zones, \(s.samples.filter(\.up).count) of \(s.samples.count) health polls answered.\n"
        }
        for s in servers where !s.phasesMs.isEmpty {
            md += "\n\(s.name) phases (mean / p95 ms): " + s.phasesMs.map { "\($0.name) \(f($0.meanMs, 2)) / \(f($0.p95Ms, 2))" }.joined(separator: ", ")
            md += "; slowest systems: " + s.slowestSystems.prefix(5).map { "\($0.name) \(f($0.meanMs, 2)) / \(f($0.p95Ms, 2))" }.joined(separator: ", ") + "\n"
        }
        let c = client
        md += "\n## Clients\n\n"
        md += "| | |\n|---|---|\n"
        md += "| Bots playing at peak | \(c.peakPlaying) of \(c.botsRequested), in \(c.processes) processes |\n"
        md += "| Bandwidth per bot | \(f(c.kbitInPerBot)) kbit/s down, \(f(c.kbitOutPerBot)) kbit/s up |\n"
        md += "| Snapshots per bot | \(f(c.snapshotsPerSecondPerBot)) /s |\n"
        md += "| RTT | mean \(f(c.rtt.meanMs)) ms, p95 \(f(c.rtt.p95Ms)) ms, max \(f(c.rtt.maxMs)) ms |\n"
        md += "| Bot CPU | \(f(c.botCPUPercent))% of one core in all, \(f(c.cpuPercentPerBot, 2))% per bot |\n"
        md += "| Bot memory | \(f(c.residentMB)) MB peak (\(f(c.baselineMB)) MB before any bot), \(f(c.mbPerBot, 2)) MB per bot |\n"
        md += "| Bot loop | p95 \(f(c.loopMsP95Worst)) ms worst, \(c.loopFramesOverBudget) frames over 50 ms |\n"
        let t = c.totals
        md += "| Connects / reconnects / zone switches / redirects | \(t.connects) / \(t.reconnects) / \(t.zoneSwitches) / \(t.redirects) |\n"
        md += "| Disconnects | \(t.disconnectCount)\(t.disconnects.isEmpty ? "" : " (" + t.disconnects.map { "\($0.key) \($0.value)" }.joined(separator: ", ") + ")") |\n"
        md += "| Errors | \(t.errorCount)\(t.errors.isEmpty ? "" : " (" + t.errors.map { "\($0.key) \($0.value)" }.joined(separator: ", ") + ")") |\n"
        md += "| Gameplay | \(t.kills) kills, \(t.lootWindows) loot windows, \(t.itemsLooted) items looted, \(t.equipped) equipped, "
        md += "\(t.questsAccepted) quests accepted, \(t.questsTurnedIn) turned in, \(t.groupsJoined) groups joined, \(t.guildsJoined) guild joins, \(t.deaths) deaths |\n"
        md += "\n### Request latency (send to reply)\n\n| Request | Sent | Replies | mean | p50 | p95 | p99 | max | Refused |\n|---|---|---|---|---|---|---|---|---|\n"
        for kind in Set(c.latency.keys).union(t.requests.keys).sorted() {
            let l = c.latency[kind]
            let refused = t.refusals.filter { $0.key.hasPrefix(kind + ".") }.values.reduce(0, +)
            md += "| \(kind) | \(kind == "connect" ? t.connects + t.reconnects : t.requests[kind] ?? 0) | \(l?.count ?? 0) | \(f(l?.meanMs ?? 0)) | \(f(l?.p50Ms ?? 0)) | \(f(l?.p95Ms ?? 0)) | \(f(l?.p99Ms ?? 0)) | \(f(l?.maxMs ?? 0)) | \(refused) |\n"
        }
        if !c.chatDelivery.isEmpty {
            md += "\n### Chat delivery (sender to receiver)\n\n| Channel | Sent | Received | mean | p95 | max |\n|---|---|---|---|---|---|\n"
            for channel in c.chatDelivery.keys.sorted() {
                let l = c.chatDelivery[channel]!
                md += "| \(channel) | \(t.chatSent[channel] ?? 0) | \(t.chatReceived[channel] ?? 0) | \(f(l.meanMs)) | \(f(l.p95Ms)) | \(f(l.maxMs)) |\n"
            }
        }
        if !t.refusals.isEmpty {
            md += "\nRefusals: " + t.refusals.sorted { $0.value > $1.value }.prefix(12).map { "\($0.key) \($0.value)" }.joined(separator: ", ") + "\n"
        }
        if !t.scriptFailures.isEmpty {
            md += "\nScript: \(t.scriptSteps) steps; failures: " + t.scriptFailures.map { "\($0.key) \($0.value)" }.joined(separator: ", ") + "\n"
        }
        md += "\nActivities started: " + t.activities.sorted { $0.key < $1.key }.map { "\($0.key) \($0.value)" }.joined(separator: ", ") + "\n"
        return md
    }

    // MARK: HTML

    /// A line chart: series of (t, value) in one SVG.
    static func chart(_ title: String, unit: String, series: [(String, [(Double, Double)])], budget: Double? = nil) -> String {
        let width = 720.0, height = 220.0, left = 48.0, bottom = 24.0, top = 12.0, right = 12.0
        let points = series.flatMap { $0.1 }
        guard !points.isEmpty else { return "" }
        let maxT = max(points.map(\.0).max() ?? 1, 1)
        var maxV = max(points.map(\.1).max() ?? 1, budget ?? 0) * 1.1
        if maxV <= 0 { maxV = 1 }
        func x(_ t: Double) -> Double { left + t / maxT * (width - left - right) }
        func y(_ v: Double) -> Double { top + (1 - v / maxV) * (height - top - bottom) }
        let colors = ["#2a6fdb", "#d9822b", "#3a9e5c", "#b0413e", "#7b5ea7", "#4a9fb5", "#8c8c3a", "#c25d9a"]
        var svg = "<figure><figcaption>\(title)</figcaption><svg viewBox=\"0 0 \(Int(width)) \(Int(height))\" role=\"img\" aria-label=\"\(title)\">"
        for i in 0...4 {
            let v = maxV * Double(i) / 4
            svg += "<line class=\"grid\" x1=\"\(left)\" x2=\"\(width - right)\" y1=\"\(y(v))\" y2=\"\(y(v))\"/>"
            svg += "<text class=\"axis\" x=\"\(left - 6)\" y=\"\(y(v) + 4)\" text-anchor=\"end\">\(String(format: v >= 100 ? "%.0f" : "%.1f", v))</text>"
        }
        for i in 0...5 {
            let t = maxT * Double(i) / 5
            svg += "<text class=\"axis\" x=\"\(x(t))\" y=\"\(height - 6)\" text-anchor=\"middle\">\(Int(t)) s</text>"
        }
        if let budget {
            svg += "<line class=\"budget\" x1=\"\(left)\" x2=\"\(width - right)\" y1=\"\(y(budget))\" y2=\"\(y(budget))\"/>"
        }
        for (i, (name, values)) in series.enumerated() where !values.isEmpty {
            let path = values.map { String(format: "%.1f,%.1f", x($0.0), y($0.1)) }.joined(separator: " ")
            svg += "<polyline fill=\"none\" stroke=\"\(colors[i % colors.count])\" stroke-width=\"2\" points=\"\(path)\"><title>\(name)</title></polyline>"
        }
        svg += "</svg><div class=\"legend\">" + series.enumerated().map { (i, s) in
            "<span><i style=\"background:\(colors[i % colors.count])\"></i>\(s.0)</span>"
        }.joined() + (budget != nil ? "<span><i class=\"b\"></i>budget</span>" : "") + " <em>\(unit)</em></div></figure>"
        return svg
    }

    public func html() -> String {
        let zones = servers.filter { $0.name != "world" }
        var charts = ""
        charts += Self.chart("Server tick p95 (last 200 ticks)", unit: "ms",
                             series: zones.map { s in (s.name, s.samples.compactMap { o in o.tickMsP95.map { (o.t, $0) } }) }, budget: 50)
        charts += Self.chart("Server tick max (last 200 ticks)", unit: "ms",
                             series: zones.map { s in (s.name, s.samples.compactMap { o in o.tickMsMax.map { (o.t, $0) } }) }, budget: 50)
        charts += Self.chart("Server tick mean", unit: "ms",
                             series: zones.map { s in (s.name, s.samples.compactMap { o in o.tickMsMean.map { (o.t, $0) } }) })
        charts += Self.chart("Clients per server", unit: "clients",
                             series: zones.map { s in (s.name, s.samples.compactMap { o in o.clients.map { (o.t, Double($0)) } }) }
                                + [("bots playing", client.samples.map { ($0.t, Double($0.playing)) })])
        charts += Self.chart("Server bandwidth out", unit: "kbit/s",
                             series: zones.map { s in (s.name, s.samples.compactMap { o in o.bytesOutPerSecond.map { (o.t, $0 * 8 / 1000) } }) })
        charts += Self.chart("Server CPU", unit: "% of one core",
                             series: zones.map { s in (s.name, s.samples.compactMap { o in o.cpuPercent.map { (o.t, $0) } }) })
        charts += Self.chart("Bandwidth per bot", unit: "kbit/s",
                             series: [("down", client.samples.map { ($0.t, $0.kbitInPerBot) }), ("up", client.samples.map { ($0.t, $0.kbitOutPerBot) })])
        charts += Self.chart("Client latency p95", unit: "ms",
                             series: [("RTT", client.samples.map { ($0.t, $0.rttMsP95) }), ("cast reply", client.samples.map { ($0.t, $0.castMsP95) })])
        charts += Self.chart("Errors, disconnects and refusals per poll", unit: "count",
                             series: [("errors", client.samples.map { ($0.t, Double($0.errors)) }), ("disconnects", client.samples.map { ($0.t, Double($0.disconnects)) }),
                                      ("refusals", client.samples.map { ($0.t, Double($0.refusals)) })])
        charts += Self.chart("Load machine: bot processes", unit: "% CPU / MB",
                             series: [("CPU %", client.samples.map { ($0.t, $0.botCPUPercent) }), ("memory MB", client.samples.map { ($0.t, $0.botResidentMB) })])
        let body = Self.markdownToHTML(markdown())
        return """
        <!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
        <title>Load Test Report</title><style>
        :root { --bg: #fbfbfa; --fg: #1d1d1b; --muted: #6b6b66; --line: #e2e1dc; --grid: #ecebe6; }
        @media (prefers-color-scheme: dark) { :root { --bg: #161615; --fg: #ecebe6; --muted: #a3a29b; --line: #34332f; --grid: #2a2a27; } }
        body { background: var(--bg); color: var(--fg); font: 15px/1.5 -apple-system, system-ui, sans-serif; max-width: 980px; margin: 0 auto; padding: 16px; }
        table { border-collapse: collapse; margin: 8px 0 16px; font-size: 13px; display: block; overflow-x: auto; }
        th, td { border-bottom: 1px solid var(--line); padding: 4px 10px; text-align: left; white-space: nowrap; }
        code { font-size: 12px; } figure { margin: 18px 0; } figcaption { font-weight: 600; margin-bottom: 4px; }
        svg { width: 100%; height: auto; } .grid { stroke: var(--grid); } .budget { stroke: #b0413e; stroke-dasharray: 4 4; }
        .axis { fill: var(--muted); font-size: 11px; } .legend { font-size: 12px; color: var(--muted); }
        .legend span { margin-right: 14px; } .legend i { display: inline-block; width: 10px; height: 3px; margin-right: 5px; vertical-align: middle; }
        .legend i.b { border-top: 2px dashed #b0413e; height: 0; }
        </style></head><body>
        \(body)
        <h2>Over time</h2>
        \(charts)
        </body></html>
        """
    }

    /// Enough Markdown for the summary: headings, tables, lists, paragraphs, `code`.
    static func markdownToHTML(_ md: String) -> String {
        func inline(_ s: String) -> String {
            var t = s.replacingOccurrences(of: "&", with: "&amp;").replacingOccurrences(of: "<", with: "&lt;").replacingOccurrences(of: ">", with: "&gt;")
            while let a = t.range(of: "`"), let b = t.range(of: "`", range: a.upperBound..<t.endIndex) {
                t.replaceSubrange(a.lowerBound..<b.upperBound, with: "<code>" + t[a.upperBound..<b.lowerBound] + "</code>")
            }
            return t
        }
        var out = ""
        var inTable = false, inList = false
        for line in md.split(separator: "\n", omittingEmptySubsequences: false).map(String.init) {
            if line.hasPrefix("|") {
                if line.hasPrefix("|---") { continue }
                let cells = line.split(separator: "|", omittingEmptySubsequences: false).dropFirst().dropLast().map { inline($0.trimmingCharacters(in: .whitespaces)) }
                if !inTable {
                    out += "<table><tr>" + cells.map { "<th>\($0)</th>" }.joined() + "</tr>"
                    inTable = true
                } else {
                    out += "<tr>" + cells.map { "<td>\($0)</td>" }.joined() + "</tr>"
                }
                continue
            }
            if inTable {
                out += "</table>"
                inTable = false
            }
            if line.hasPrefix("- ") {
                if !inList { out += "<ul>"; inList = true }
                out += "<li>\(inline(String(line.dropFirst(2))))</li>"
                continue
            }
            if inList { out += "</ul>"; inList = false }
            if line.hasPrefix("### ") { out += "<h3>\(inline(String(line.dropFirst(4))))</h3>" } else if line.hasPrefix("## ") {
                out += "<h2>\(inline(String(line.dropFirst(3))))</h2>"
            } else if line.hasPrefix("# ") { out += "<h1>\(inline(String(line.dropFirst(2))))</h1>" } else if !line.isEmpty { out += "<p>\(inline(line))</p>" }
        }
        if inTable { out += "</table>" }
        if inList { out += "</ul>" }
        return out
    }
}
