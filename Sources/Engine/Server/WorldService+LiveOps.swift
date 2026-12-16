#if (canImport(Darwin) && !os(iOS)) || canImport(Glibc)  // Like WorldService: not on iOS.
import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import EngineCore
import EngineMCP
import EngineNet
import EngineGameplay
import EngineViewport
import EngineKit
import EngineGameUI

// Live operations at the world service (ACRO_NEEDS 35, docs/LiveOps.md): one GM endpoint for the
// realm. Each call is routed by its tool's `GMRouting`: to the zone server hosting the player (found
// by asking every zone that is up), the zone owning a position, every zone in turn, or handled here
// (bans and crash reports at the account service, the audit log, the player list, announcements
// through a zone's node and the hub). Zone servers get the call signed with the token key
// (`GET /v1/gm/call` on their health port) and run and audit it themselves.

extension WorldService {
    func setUpLiveOps() {
        metrics.constantLabels["realm"] = config.realm
        metrics.describe("acro_world_info", .gauge, "1, with the realm and engine version")
        metrics.describe("acro_world_zone_up", .gauge, "1 while a zone server answers its health checks")
        metrics.describe("acro_world_zone_players", .gauge, "Players per zone server (from its /healthz)")
        metrics.describe("acro_world_zone_restarts_total", .counter, "Zone server restarts")
        metrics.describe("acro_world_zone_crashes_total", .counter, "Zone servers that exited without being asked")
        metrics.describe("acro_world_players", .gauge, "Players over all zones")
        metrics.describe("acro_world_hub_online", .gauge, "Characters online at the social hub, per node")
        metrics.describe("acro_world_uptime_seconds", .gauge, "Seconds since the world service started")
        metrics.describe("acro_world_instances", .gauge, "Running instances (ACRO_NEEDS 17), by kind and state")
        metrics.describe("acro_world_instance_players", .gauge, "Players inside instances, by kind")
        metrics.describe("acro_world_instance_hosts", .gauge, "Instance host processes reporting, by kind of host (shared, dedicated)")
        metrics.describe("acro_world_queue_players", .gauge, "Players waiting in each instance queue")
        metrics.describe("acro_world_queue_wait_seconds", .gauge, "The longest wait in each instance queue now")
        metrics.describe("acro_world_queue_pops_total", .counter, "Queue pops, by outcome (accepted, declined)")
        metrics.describe("acro_world_instance_events_total", .counter, "Instance director events: created, closed, failed, boss kills, lockout refusals, deserters")
        metrics.describe("acro_gm_actions_total", .counter, "GM tool calls through the world service, by action and result")
        metrics.describe("acro_gm_auth_total", .counter, "GM endpoint authentications, by result")
        let started = Date().timeIntervalSince1970
        metrics.collect { [weak self] in
            MainActor.assumeIsolated {
                guard let self else { return }
                let m = self.metrics
                m.set("acro_world_info", 1, labels: ["version": EngineVersion.current])
                var total = 0
                for zone in self.states {
                    m.set("acro_world_zone_up", zone.status == "up" ? 1 : 0, labels: ["zone": zone.id])
                    m.set("acro_world_zone_players", Double(zone.players), labels: ["zone": zone.id])
                    m.set("acro_world_zone_restarts_total", Double(zone.restarts), labels: ["zone": zone.id])
                    m.set("acro_world_zone_crashes_total", Double(zone.crashes), labels: ["zone": zone.id])
                    total += zone.players
                }
                m.set("acro_world_players", Double(total))
                m.clear("acro_world_hub_online")
                for (node, count) in self.hub?.onlineByNode ?? [:] { m.set("acro_world_hub_online", Double(count), labels: ["node": node]) }
                m.set("acro_world_uptime_seconds", Date().timeIntervalSince1970 - started)
                if let director = self.director { self.collectInstanceMetrics(director, into: m) }
                for (key, count) in self.gmCounts {
                    let parts = key.split(separator: "|").map(String.init)
                    m.set("acro_gm_actions_total", Double(count), labels: ["action": parts[0], "result": parts.count > 1 ? parts[1] : ""])
                }
                if let auth = self.gmEndpoint?.authenticator {
                    m.set("acro_gm_auth_total", Double(auth.accepted), labels: ["result": "accepted"])
                    m.set("acro_gm_auth_total", Double(auth.refused), labels: ["result": "refused"])
                }
            }
        }
    }

    /// Instance metrics (ACRO_NEEDS 17): instances by kind and state, players inside, hosts, queues.
    func collectInstanceMetrics(_ director: InstanceDirector, into m: MetricsRegistry) {
        let status = director.status()
        for name in ["acro_world_instances", "acro_world_instance_players", "acro_world_instance_hosts", "acro_world_queue_players",
                     "acro_world_queue_wait_seconds"] { m.clear(name) }
        var counts: [String: Int] = [:], players: [String: Int] = [:]
        for kind in InstanceKind.allCases { players[kind.rawValue] = 0 }
        for i in status.instances {
            counts["\(i.kind.rawValue)|\(i.state)", default: 0] += 1
            players[i.kind.rawValue, default: 0] += i.players.count
        }
        for (key, n) in counts {
            let parts = key.split(separator: "|").map(String.init)
            m.set("acro_world_instances", Double(n), labels: ["kind": parts[0], "state": parts[1]])
        }
        for (kind, n) in players { m.set("acro_world_instance_players", Double(n), labels: ["kind": kind]) }
        m.set("acro_world_instance_hosts", Double(status.hosts.filter { !$0.dedicated }.count), labels: ["type": "shared"])
        m.set("acro_world_instance_hosts", Double(status.hosts.filter(\.dedicated).count), labels: ["type": "dedicated"])
        let now = director.clock()
        var waits: [String: Double] = [:]
        for entry in director.entries { waits[entry.queue] = max(waits[entry.queue] ?? 0, now - entry.joined) }
        for (queue, n) in status.queues {
            m.set("acro_world_queue_players", Double(n), labels: ["queue": queue])
            m.set("acro_world_queue_wait_seconds", waits[queue] ?? 0, labels: ["queue": queue])
        }
        let s = status.stats
        m.set("acro_world_queue_pops_total", Double(s.popsAccepted), labels: ["outcome": "accepted"])
        m.set("acro_world_queue_pops_total", Double(s.popsDeclined), labels: ["outcome": "declined"])
        for (event, n) in [("created", s.created), ("closed", s.closed), ("failed", s.failed), ("bossKill", s.bossKills),
                           ("lockoutRefusal", s.lockoutRefusals), ("deserter", s.deserters), ("matchEnded", s.matchesEnded)] {
            m.set("acro_world_instance_events_total", Double(n), labels: ["event": event])
        }
    }

    /// A player inside an instance (the director knows; zone servers don't): what `gm.find` says.
    func instanceFind(_ name: String) -> GMResult? {
        guard !name.isEmpty, let director, let owner = hub?.onlineOwner(named: name), let id = director.instance(of: owner),
              let view = director.view(id) else { return nil }
        let shown = hub?.online[owner]?.name ?? name
        return GMResult(ok: true, message: "\(shown) is in instance \(id) (\(view.kind.rawValue) \(view.map), host \(view.host))",
                        data: ["name": .string(shown), "owner": .string(owner), "zone": .string(InstanceNames.zone(id)), "instance": .string(id),
                               "map": .string(view.map), "kind": .string(view.kind.rawValue), "host": .string(view.host),
                               "players": .array(view.players.map { .string($0) })], target: shown)
    }

    func startGMEndpoint() throws -> GMEndpoint {
        if gmOptions.loginURL == nil, let login = config.worldService.loginURL { gmOptions.loginURL = login }
        return try GMEndpoint.start(options: gmOptions, name: "realm \(config.realm)", log: log) { [weak self] tool, arguments, actor in
            guard let self else { return .done(.refused("the world service is stopping")) }
            return self.routeGM(tool, arguments, actor: actor)
        }
    }

    var gmLoginURL: String? { gmOptions.resolvedLoginURL() ?? config.worldService.loginURL }

    var upZones: [ZoneDefinition] {
        let up = Set(states.filter { $0.status == "up" }.map(\.id))
        return config.zones.filter { up.contains($0.id) || !startsServers }
    }

    /// Runs a GM call for the realm (see the notes at the top of this file).
    public func routeGM(_ tool: String, _ arguments: JSON, actor: GMActor) -> GMOutcome {
        guard let spec = GMTools.spec(tool) else { return .done(finishGM(tool, arguments, actor, .refused("no GM tool \(tool)"))) }
        guard actor.role >= spec.minimumRole else {
            return .done(finishGM(tool, arguments, actor, .refused("\(tool) needs the \(spec.minimumRole.rawValue) role (you are \(actor.role.rawValue))")))
        }
        let zones = upZones
        let name = arguments["name"]?.stringValue ?? ""
        // Players inside instances (ACRO_NEEDS 17) aren't on any zone server: report the instance.
        if spec.routing == .player || tool == "gm.teleport" || tool == "gm.summon" {
            if let inside = instanceFind(name) {
                if tool == "gm.find" { return .done(finishGM(tool, arguments, actor, inside, readOnly: true)) }
                if !spec.readOnly {
                    return .done(finishGM(tool, arguments, actor, .refused("\(inside.message): GM tools act on zone servers; bring them out first "
                                                                           + "(the instance's exit, or a reset)", target: name)))
                }
            }
            if let to = arguments["to"]?.stringValue, !to.isEmpty, let inside = instanceFind(to) {
                return .done(finishGM(tool, arguments, actor, .refused("\(inside.message): can't move anyone next to them", target: name)))
            }
        }
        guard !zones.isEmpty || spec.routing == .world else { return .done(.refused("no zone server is up")) }
        // "next to `to`" across zones: find `to` first, then move `name` to that position (a handoff
        // follows when it is in another zone's region).
        if tool == "gm.teleport" || tool == "gm.summon", let to = arguments["to"]?.stringValue, !to.isEmpty {
            return routeGM("gm.find", ["name": .string(to)], actor: actor).then { [weak self] found in
                guard let self else { return .done(.refused("the world service is stopping")) }
                guard found.ok, let p = found.data["position"]?.arrayValue?.compactMap(\.doubleValue), p.count == 3 else {
                    return .done(.refused("\(to) isn't online on any zone server", target: name))
                }
                var moved = arguments
                moved["to"] = nil
                moved["x"] = .double(p[0] + 1.5)
                moved["y"] = .double(p[1])
                moved["z"] = .double(p[2])
                moved["near"] = .string(to)
                return self.routeGM(tool, moved, actor: actor)
            }
        }
        switch spec.routing {
        case .player:
            // Ask every zone; run where the player is online, else (reads of stored state) on the first.
            let finds = zones.map { (zone: $0, call: callZone($0, "gm.find", ["name": .string(name)], actor: actor)) }
            var chosen: ZoneDefinition?
            var forwarded: LiveOpsBox<GMResult>?
            let started = Date().timeIntervalSince1970
            return .pending { [weak self] in
                guard let self else { return .refused("the world service is stopping") }
                if let forwarded {
                    return forwarded.value
                }
                let done = finds.filter { $0.call.value != nil }
                let found = done.first { $0.call.value?.ok == true }
                if chosen == nil {
                    if let found { chosen = found.zone }
                    else if done.count < finds.count && Date().timeIntervalSince1970 - started < 5 { return nil }
                    else if spec.readOnly && tool != "gm.find" { chosen = zones.first }
                    else { return .refused("\(name) isn't online on any zone server", target: name) }
                }
                if tool == "gm.find", let found { return found.call.value }
                forwarded = self.callZone(chosen!, tool, arguments, actor: actor)
                return nil
            }
        case .position:
            var zone = zones.first
            if let x = arguments["x"]?.doubleValue, let z = arguments["z"]?.doubleValue {
                let owner = config.zone(at: Float(x), Float(z))
                zone = zones.first { $0.id == owner.id }
                guard zone != nil else { return .done(.refused("the zone owning that position (\(owner.id)) is down")) }
                return forward(zone!, tool, arguments, actor: actor)
            }
            guard let near = arguments["near"]?.stringValue else { return forward(zone!, tool, arguments, actor: actor) }
            return routeGM("gm.find", ["name": .string(near)], actor: actor).then { [weak self] found in
                guard let self, found.ok, let id = found.data["zone"]?.stringValue, let owner = self.upZones.first(where: { $0.id == id }) else {
                    return .done(.refused("\(near) isn't online on any zone server"))
                }
                return self.forward(owner, tool, arguments, actor: actor)
            }
        case .anyZone:
            let calls = zones.map { callZone($0, tool, arguments, actor: actor) }
            let started = Date().timeIntervalSince1970
            return .pending {
                if let ok = calls.compactMap(\.value).first(where: \.ok) { return ok }
                if calls.allSatisfy({ $0.value != nil }) || Date().timeIntervalSince1970 - started > 5 {
                    return calls.compactMap(\.value).first ?? .refused("no zone server answered")
                }
                return nil
            }
        case .world:
            return routeWorldTool(tool, arguments, actor: actor, zones: zones)
        }
    }

    func forward(_ zone: ZoneDefinition, _ tool: String, _ arguments: JSON, actor: GMActor) -> GMOutcome {
        let call = callZone(zone, tool, arguments, actor: actor)
        return .pending { call.value }
    }

    func routeWorldTool(_ tool: String, _ arguments: JSON, actor: GMActor, zones: [ZoneDefinition]) -> GMOutcome {
        switch tool {
        case "gm.players":
            let calls = zones.map { callZone($0, tool, arguments, actor: actor) }
            let started = Date().timeIntervalSince1970
            return .pending {
                guard calls.allSatisfy({ $0.value != nil }) || Date().timeIntervalSince1970 - started > 5 else { return nil }
                let players = calls.compactMap { $0.value?.data["players"]?.arrayValue }.flatMap { $0 }
                return GMResult(ok: true, message: "\(players.count) online in \(self.config.realm)", data: ["players": .array(players)])
            }
        case "gm.announce":
            // A zone's node sends it to the hub, which tells everyone; without a hub, every zone tells its own.
            let targets = hub != nil ? Array(zones.prefix(1)) : zones
            guard !targets.isEmpty else { return .done(.refused("no zone server is up")) }
            let calls = targets.map { callZone($0, tool, arguments, actor: actor) }
            return .pending { calls.allSatisfy({ $0.value != nil }) ? calls[0].value : nil }
        case "gm.audit":
            guard let stores = gmStores else { return .done(.refused("the world service has no database for the audit log")) }
            do {
                let since = arguments["sinceMinutes"]?.doubleValue.map { Date().timeIntervalSince1970 - $0 * 60 }
                let rows = try stores.query(GMAuditQuery(actor: arguments["actor"]?.stringValue, target: arguments["target"]?.stringValue,
                                                         action: arguments["action"]?.stringValue, since: since,
                                                         limit: min(500, arguments["limit"]?.intValue ?? 50)))
                return .done(finishGM(tool, arguments, actor, GMResult(ok: true, message: "\(rows.count) audit rows",
                                                                         data: ["entries": (try? JSON(encoding: rows)) ?? .array([])]), readOnly: true))
            } catch {
                return .done(.refused("the audit log can't be read: \(error)"))
            }
        case "gm.crashes":
            var path = "/v1/gm/crashes?limit=\(min(200, max(1, arguments["limit"]?.intValue ?? 20)))"
            if let app = arguments["app"]?.stringValue, !app.isEmpty { path += "&app=\(app.addingPercentEncoding(withAllowedCharacters: .alphanumerics) ?? app)" }
            return loginCall("GET", path, body: nil) { status, data in
                guard status == 200, let data, let reports = try? JSON(data: data) else {
                    return .refused("the account service didn't list crashes: \(GMService.errorText(status, data))")
                }
                return GMResult(ok: true, message: "\(reports.arrayValue?.count ?? 0) crash reports", data: ["crashes": reports])
            }
        case "gm.ban":
            let name = arguments["name"]?.stringValue ?? ""
            let reason = arguments["reason"]?.stringValue ?? ""
            guard !reason.trimmingCharacters(in: .whitespaces).isEmpty else { return .done(finishGM(tool, arguments, actor, .refused("a ban needs a reason", target: name))) }
            let hours = arguments["hours"]?.doubleValue
            let body: JSON = ["character": .string(name), "reason": .string("\(reason) (by \(actor.name))"), "hours": hours.map { .double($0) } ?? .null,
                              "actor": .string(actor.id)]
            var kick: GMOutcome?
            var banned: GMResult?
            let ban = loginCall("POST", "/v1/gm/bans", body: body) { status, data in
                guard status == 200, let data, let result = try? JSONDecoder().decode(AcroBanResult.self, from: data) else {
                    return .refused("the account service refused the ban: \(GMService.errorText(status, data))", target: name)
                }
                return GMResult(ok: true, message: "banned \(name) (account \(result.accountID), ban \(result.banID))\(hours.map { " for \($0) hours" } ?? " until lifted")",
                                data: ["banID": .int(result.banID), "accountID": .int(Int64(result.accountID))], target: name,
                                before: ["banned": false], after: ["banned": true, "banID": .int(result.banID)])
            }
            return .pending { [weak self] in
                guard let self else { return nil }
                if banned == nil {
                    guard case .pending(let poll) = ban, let result = poll() else {
                        if case .done(let r) = ban { return self.finishGM(tool, arguments, actor, r) }
                        return nil
                    }
                    guard result.ok else { return self.finishGM(tool, arguments, actor, result) }
                    banned = result
                    kick = self.routeGM("gm.kick", ["name": .string(name), "reason": "banned", "denyHours": .double(hours ?? -1)], actor: actor)
                }
                guard var result = banned, let kick else { return nil }
                let kicked: GMResult?
                switch kick {
                case .done(let r): kicked = r
                case .pending(let poll): kicked = poll()
                }
                guard let kicked else { return nil }
                result.message += kicked.ok ? "; kicked" : " (not online)"
                result.after?["kicked"] = .bool(kicked.ok)
                return self.finishGM(tool, arguments, actor, result)
            }
        case "gm.unban":
            let name = arguments["name"]?.stringValue ?? ""
            var body: [String: JSON] = ["actor": .string(actor.id)]
            if !name.isEmpty { body["character"] = .string(name) }
            if let id = arguments["banID"]?.intValue { body["banID"] = .int(Int64(id)) }
            let outcome = loginCall("POST", "/v1/gm/unban", body: .object(body)) { status, data in
                guard status == 200, let data, let result = try? JSONDecoder().decode(AcroBanResult.self, from: data) else {
                    return .refused("the account service refused: \(GMService.errorText(status, data))", target: name)
                }
                return GMResult(ok: true, message: "lifted \(result.lifted) ban(s) of account \(result.accountID)", target: name,
                                before: ["banned": true], after: ["banned": false, "lifted": .int(Int64(result.lifted))])
            }
            return outcome.then { [weak self] result in .done(self?.finishGM(tool, arguments, actor, result) ?? result) }
        default:
            return .done(.refused("\(tool) isn't routed"))
        }
    }

    /// A signed call to the account service.
    func loginCall(_ method: String, _ path: String, body: JSON?, _ done: @escaping @MainActor (Int, Data?) -> GMResult) -> GMOutcome {
        guard let login = gmLoginURL else { return .done(.refused("no account service is configured (--gm-login or the world file's loginURL)")) }
        let call = LiveOpsServiceCall.send(baseURL: login, method: method, path: path, body: body.map { Data($0.text.utf8) }, key: tokenKey)
        return .pending {
            guard let (status, data) = call.result else { return nil }
            return done(status, data)
        }
    }

    /// Forwards a call to a zone server's `/v1/gm/call`.
    func callZone(_ zone: ZoneDefinition, _ tool: String, _ arguments: JSON, actor: GMActor) -> LiveOpsBox<GMResult> {
        let box = LiveOpsBox<GMResult>()
        let host = zone.host == "0.0.0.0" || zone.host == "::" ? "127.0.0.1" : zone.host
        guard let query = GMForwardedCall(tool: tool, arguments: arguments, actor: actor.principal, via: actor.via).query(key: tokenKey),
              let url = URL(string: "http://\(host):\(zone.healthPort)/v1/gm/call?\(query)") else {
            box.set(.refused("bad call"))
            return box
        }
        var request = URLRequest(url: url)
        request.timeoutInterval = 5
        URLSession.shared.dataTask(with: request) { data, response, error in
            if let data, let json = try? JSON(data: data), (response as? HTTPURLResponse)?.statusCode == 200 {
                box.set(GMResult(json: json))
            } else {
                box.set(.refused("zone \(zone.id) didn't answer (\((response as? HTTPURLResponse)?.statusCode ?? 0)\(error.map { ": \($0.localizedDescription)" } ?? ""))"))
            }
        }.resume()
        return box
    }

    /// Counts and audits a call the world service ran itself (zone servers audit their own).
    @discardableResult
    func finishGM(_ tool: String, _ arguments: JSON, _ actor: GMActor, _ result: GMResult, readOnly: Bool = false) -> GMResult {
        gmCounts["\(tool)|\(result.ok ? "ok" : "refused")", default: 0] += 1
        if !readOnly, let stores = gmStores {
            do {
                _ = try stores.append(GMAuditEntry(actor: actor.id, actorName: actor.name, role: actor.role.rawValue, credential: actor.credential,
                                                   via: actor.via, action: tool, target: result.target, zone: "world", arguments: arguments.text,
                                                   before: result.before?.text, after: result.after?.text, result: result.ok ? "ok" : "refused",
                                                   message: result.message))
            } catch {
                log.error("gm.auditFailed", ["action": .string(tool), "error": .string("\(error)")])
            }
        }
        log.info("gm.action", ["action": .string(tool), "actor": .string(actor.name), "role": .string(actor.role.rawValue), "target": .string(result.target),
                               "ok": .bool(result.ok), "message": .string(result.message)])
        return result
    }
}

extension GMOutcome {
    /// Chains another step after this one finishes.
    @MainActor
    func then(_ next: @escaping @MainActor (GMResult) -> GMOutcome) -> GMOutcome {
        var following: GMOutcome?
        let first = self
        return .pending {
            if following == nil {
                let result: GMResult?
                switch first {
                case .done(let r): result = r
                case .pending(let poll): result = poll()
                }
                guard let result else { return nil }
                following = next(result)
            }
            switch following! {
            case .done(let r): return r
            case .pending(let poll): return poll()
            }
        }
    }
}
#endif
