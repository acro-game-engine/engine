// Dedicated servers run on macOS and Linux (POSIX sockets).
#if canImport(Darwin) || canImport(Glibc)
import Foundation
import EngineCore
import EngineMCP
import EngineNet
import EngineScene
import EngineViewport
import EngineKit
import EngineGameUI

// Live operations on a dedicated (or zone) server (ACRO_NEEDS 35, docs/LiveOps.md): the GM tools
// (`gm`, the endpoint, chat commands, the world service's forwarded calls), roles from connect
// tokens, and the Prometheus metrics `GET /metrics` serves.

/// A GM call the world service forwards to a zone server (`GET /v1/gm/call?call=&time=&sig=`).
public struct GMForwardedCall: Codable, Equatable, Sendable {
    public var tool: String
    public var arguments: JSON
    public var actor: MCPPrincipal
    public var via: String

    public init(tool: String, arguments: JSON, actor: MCPPrincipal, via: String) {
        self.tool = tool
        self.arguments = arguments
        self.actor = actor
        self.via = via
    }

    public static let context = "acro-gm-call"

    /// The query string for `GET /v1/gm/call`, signed with the token key.
    public func query(key: NetKey, time: Int = Int(Date().timeIntervalSince1970)) -> String? {
        guard let data = try? JSONEncoder().encode(self) else { return nil }
        let call = data.base64EncodedString().replacingOccurrences(of: "+", with: "-").replacingOccurrences(of: "/", with: "_")
            .replacingOccurrences(of: "=", with: "")
        let sig = NetServiceSignature.sign(key: key, context: Self.context, message: "\(time)|\(call)")
        return "call=\(call)&time=\(time)&sig=\(sig)"
    }

    /// The call in `query`, when its signature and time (60 s) check out.
    public static func verified(_ query: [String: String], key: NetKey, now: Double = Date().timeIntervalSince1970) -> GMForwardedCall? {
        guard let call = query["call"], let time = query["time"], let sig = query["sig"], let t = Double(time), abs(t - now) < 60,
              NetServiceSignature.verify(key: key, context: context, message: "\(time)|\(call)", signature: sig) else { return nil }
        var base64 = call.replacingOccurrences(of: "-", with: "+").replacingOccurrences(of: "_", with: "/")
        while base64.count % 4 != 0 { base64 += "=" }
        guard let data = Data(base64Encoded: base64) else { return nil }
        return try? JSONDecoder().decode(GMForwardedCall.self, from: data)
    }
}

extension DedicatedServer {
    /// The GM service with its stores, roles from connect tokens for the social services, staff
    /// chat commands, and the metrics' collector. The initializer calls it.
    func setUpLiveOps() {
        let stores: any GMAuditStore & ItemHistoryStore
        if let url = GameplayStores.databaseURL(options: options), let opener = LiveOpsStores.opener {
            do {
                stores = try opener(url)
            } catch {
                log.error("gm.storesFailed", ["error": .string("\(error)"), "message": .string("the GM audit log and item history stay in memory")])
                stores = MemoryLiveOpsStore()
            }
        } else if let slot = options.saveSlot,
                  let file = try? FileLiveOpsStore(base: SaveGames(app: options.saveApp).directory.appendingPathComponent(slot)) {
            stores = file
        } else {
            stores = MemoryLiveOpsStore()
        }
        gm = GMService(server: self, audit: stores, history: stores)
        gm.loginURL = options.gm.resolvedLoginURL()
        // Roles come from connect tokens (the account service seals the account's role into them):
        // game masters skip the chat limits, may mute, are understood by every faction.
        let previous = world.social.isGameMaster
        world.social.isGameMaster = { [weak self] entity in
            if previous(entity) { return true }
            guard let self, let client = self.avatars.first(where: { $0.value == entity })?.key else { return false }
            return self.gm.role(of: client).isGameMaster
        }
        gameplay?.social?.commandInterceptor = { [weak self] client, entity, _, text in
            self?.gm.chatCommand(from: client, entity: entity, text: text)
        }
        describeMetrics()
        metrics.collect { [weak self] in MainActor.assumeIsolated { self?.collectMetrics() } }
    }

    func startGMEndpoint() throws -> GMEndpoint {
        try GMEndpoint.start(options: options.gm, name: zone.map { "zone \($0.zone.id)" } ?? name, log: log) { [weak self] tool, arguments, actor in
            guard let self else { return .done(.refused("the server is stopping")) }
            return self.gm.run(tool, arguments, actor: actor)
        }
    }

    /// `GET /v1/gm/call`: a GM call the world service forwards, signed with the token key.
    func forwardedGMCall(_ query: [String: String]) -> ServerHealthEndpoint.Response {
        guard let key = options.resolvedTokenKey(), let call = GMForwardedCall.verified(query, key: key),
              var actor = GMActor(principal: call.actor, via: call.via) else {
            return .init(status: 401, body: #"{"ok":false,"message":"bad signature"}"#)
        }
        actor.via = call.via
        let result: GMResult
        switch gm.run(call.tool, call.arguments, actor: actor) {
        case .done(let done): result = done
        case .pending: result = .refused("\(call.tool) runs at the world service")
        }
        return .init(status: 200, body: result.json.text)
    }

    // MARK: Metrics

    func describeMetrics() {
        let m = metrics
        if let zone { m.constantLabels["zone"] = zone.zone.id }
        m.constantLabels["server"] = name
        m.describe("acro_server_info", .gauge, "1, with the server's name and engine version as labels")
        m.describe("acro_players", .gauge, "Characters playing on this server (avatars)")
        m.describe("acro_clients", .gauge, "Connected clients by transport")
        m.describe("acro_max_clients", .gauge, "--max-clients")
        m.describe("acro_client_connects_total", .counter, "Clients that connected")
        m.describe("acro_client_disconnects_total", .counter, "Clients that left, by reason")
        m.describe("acro_tick_duration_seconds", .histogram, "Wall time of each server tick (simulation, network, gameplay services)")
        m.describe("acro_ticks_total", .counter, "Ticks run")
        m.describe("acro_tick_rate", .gauge, "Ticks per second measured over the current stats window")
        m.describe("acro_tick_overruns_total", .counter, "Times the loop fell more than five ticks behind and skipped ahead")
        m.describe("acro_tick_phase_seconds_total", .counter, "Time per tick phase (simulation, receive, capture, relevance, encode, send, other)")
        m.describe("acro_system_seconds_total", .counter, "Time per world system")
        m.describe("acro_network_bytes_per_second", .gauge, "Bytes per second over all clients, by direction (out, in)")
        m.describe("acro_network_bytes_total", .counter, "Bytes sent to and received from clients (integrated from the per-client rates), by direction")
        m.describe("acro_security_dropped_total", .counter, "Packets the security layer dropped (bad or expired tokens, forgeries, replays, rate-limited handshakes)")
        m.describe("acro_log_problems_total", .counter, "Warnings and errors logged, by level and event")
        m.describe("acro_entities", .gauge, "Entities in the world")
        m.describe("acro_replicated_entities", .gauge, "Replicated entities")
        m.describe("acro_cpu_percent", .gauge, "Process CPU, percent of one core")
        m.describe("acro_memory_bytes", .gauge, "Resident memory (peak on macOS)")
        m.describe("acro_client_rtt_seconds", .gauge, "Clients' round-trip time: mean and max")
        m.describe("acro_db_up", .gauge, "1 when the gameplay database answers")
        m.describe("acro_db_commits_total", .counter, "Store commits")
        m.describe("acro_db_failures_total", .counter, "Store commits that failed")
        m.describe("acro_db_commit_seconds", .gauge, "Mean store commit time over the last 64 commits")
        m.describe("acro_handoffs_total", .counter, "Zone handoffs, by direction (out, in) and outcome (aborted, refused, redirects)")
        m.describe("acro_handoff_seconds", .gauge, "Zone handoff time, last and worst")
        m.describe("acro_zone_mirrors", .gauge, "Mirrored entities from neighbor zones")
        m.describe("acro_chat_lines_total", .counter, "Chat lines players sent, by channel")
        m.describe("acro_social_refused_total", .counter, "Social requests refused (mutes, rate limits, spam)")
        m.describe("acro_gm_actions_total", .counter, "GM tool calls, by action and result")
        m.describe("acro_gm_auth_total", .counter, "GM endpoint authentications, by result")
        m.describe("acro_items_total", .counter, "Item operations: granted, destroyed, looted, refused")
    }

    func collectMetrics() {
        let m = metrics
        let health = health()
        m.set("acro_server_info", 1, labels: ["version": EngineVersion.current, "scene": scene ?? ""])
        m.set("acro_players", Double(avatars.count))
        m.clear("acro_clients")
        for (transport, count) in health.clientsByTransport { m.set("acro_clients", Double(count), labels: ["transport": transport]) }
        m.set("acro_max_clients", Double(options.maxClients))
        m.set("acro_client_connects_total", Double(connects))
        for (reason, count) in disconnectReasons { m.set("acro_client_disconnects_total", Double(count), labels: ["reason": reason]) }
        m.set("acro_ticks_total", Double(tick))
        m.set("acro_tick_rate", health.measuredTickRate)
        m.set("acro_tick_overruns_total", Double(health.overruns))
        for (phase, ms) in profiler.phaseTotalsMs { m.set("acro_tick_phase_seconds_total", ms / 1000, labels: ["phase": phase]) }
        for (system, ms) in profiler.systemTotalsMs { m.set("acro_system_seconds_total", ms / 1000, labels: ["system": system]) }
        m.set("acro_network_bytes_per_second", health.bytesOutPerSecond, labels: ["direction": "out"])
        m.set("acro_network_bytes_per_second", health.bytesInPerSecond, labels: ["direction": "in"])
        let now = Self.monotonic()
        let dt = lastMetricsScrape.map { now - $0 } ?? 0
        lastMetricsScrape = now
        if dt > 0, dt < 600 {
            m.inc("acro_network_bytes_total", by: health.bytesOutPerSecond * dt, labels: ["direction": "out"])
            m.inc("acro_network_bytes_total", by: health.bytesInPerSecond * dt, labels: ["direction": "in"])
        }
        let security = net.securityStats
        m.set("acro_security_dropped_total", Double(security.total))
        for problem in log.problems { m.set("acro_log_problems_total", Double(problem.count), labels: ["level": problem.level, "event": problem.event]) }
        m.set("acro_entities", Double(health.entities))
        m.set("acro_replicated_entities", Double(health.replicatedEntities))
        m.set("acro_cpu_percent", health.cpuPercent)
        m.set("acro_memory_bytes", health.memoryMB * 1_048_576)
        let rtts = net.clients.compactMap { net.statsReport(for: $0)?.rttMs }
        m.set("acro_client_rtt_seconds", rtts.isEmpty ? 0 : rtts.reduce(0, +) / Double(rtts.count) / 1000, labels: ["stat": "mean"])
        m.set("acro_client_rtt_seconds", (rtts.max() ?? 0) / 1000, labels: ["stat": "max"])
        if let db = health.database {
            m.set("acro_db_up", db.status == "ok" ? 1 : 0, labels: ["backend": db.backend])
            m.set("acro_db_commits_total", Double(db.commits ?? 0))
            m.set("acro_db_failures_total", Double(db.failures ?? 0))
            m.set("acro_db_commit_seconds", (db.commitMsMean ?? 0) / 1000)
        }
        if let zone = health.zone {
            m.set("acro_handoffs_total", Double(zone.stats.handoffsOut), labels: ["direction": "out"])
            m.set("acro_handoffs_total", Double(zone.stats.handoffsIn), labels: ["direction": "in"])
            m.set("acro_handoffs_total", Double(zone.stats.aborted), labels: ["direction": "aborted"])
            m.set("acro_handoffs_total", Double(zone.stats.refused), labels: ["direction": "refused"])
            m.set("acro_handoffs_total", Double(zone.stats.redirects), labels: ["direction": "redirects"])
            m.set("acro_handoff_seconds", zone.stats.lastHandoffMs / 1000, labels: ["stat": "last"])
            m.set("acro_handoff_seconds", zone.stats.worstHandoffMs / 1000, labels: ["stat": "worst"])
            m.set("acro_zone_mirrors", Double(zone.mirrors))
        }
        if let social = gameplay?.social {
            for (channel, count) in social.chatLines { m.set("acro_chat_lines_total", Double(count), labels: ["channel": channel]) }
            m.set("acro_social_refused_total", Double(social.stats.refused))
        }
        for (key, count) in gm.counts {
            let parts = key.split(separator: "|").map(String.init)
            m.set("acro_gm_actions_total", Double(count), labels: ["action": parts[0], "result": parts.count > 1 ? parts[1] : ""])
        }
        if let auth = gmEndpoint?.authenticator {
            m.set("acro_gm_auth_total", Double(auth.accepted), labels: ["result": "accepted"])
            m.set("acro_gm_auth_total", Double(auth.refused), labels: ["result": "refused"])
        }
        let items = world.items.stats
        m.set("acro_items_total", Double(items.granted), labels: ["op": "granted"])
        m.set("acro_items_total", Double(items.destroyed), labels: ["op": "destroyed"])
        m.set("acro_items_total", Double(items.looted), labels: ["op": "looted"])
        m.set("acro_items_total", Double(items.refused), labels: ["op": "refused"])
    }
}
#endif
