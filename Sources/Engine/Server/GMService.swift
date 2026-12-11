// Dedicated servers run on macOS and Linux (POSIX sockets).
#if canImport(Darwin) || canImport(Glibc)
import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import EngineCore
import EngineMCP
import EngineNet
import EngineScene
import EngineGameplay
import EngineViewport
import EngineKit
import EngineGameUI

// Live operations (ACRO_NEEDS 35, docs/LiveOps.md "GM tools"): the game master tools on a dedicated
// (or zone) server, run on its world from the tick. The remote MCP endpoint (`GMEndpoint`), the
// world service's forwarded calls (`GET /v1/gm/call`, signed with the token key) and staff chat
// commands (".tele", ".kick"…) all come here. Every call is checked against the actor's role and
// written to the audit log with what it changed (before / after).

/// What a GM tool did.
public struct GMResult: Sendable, Equatable {
    public var ok: Bool
    public var message: String
    public var data: JSON
    /// Who or what it acted on (the audit row's target).
    public var target: String
    public var before: JSON?
    public var after: JSON?

    public init(ok: Bool, message: String, data: JSON = .object([:]), target: String = "", before: JSON? = nil, after: JSON? = nil) {
        self.ok = ok
        self.message = message
        self.data = data
        self.target = target
        self.before = before
        self.after = after
    }

    public static func refused(_ message: String, target: String = "") -> GMResult { GMResult(ok: false, message: message, target: target) }

    /// As JSON (the world service's forwarded calls, MCP structured content).
    public var json: JSON {
        var object: [String: JSON] = ["ok": .bool(ok), "message": .string(message), "data": data, "target": .string(target)]
        if let before { object["before"] = before }
        if let after { object["after"] = after }
        return .object(object)
    }

    public init(json: JSON) {
        self.init(ok: json["ok"]?.boolValue ?? false, message: json["message"]?.stringValue ?? "", data: json["data"] ?? .object([:]),
                  target: json["target"]?.stringValue ?? "", before: json["before"], after: json["after"])
    }

    public var mcpResult: MCPToolResult {
        MCPToolResult(text: [message], structuredContent: json, isError: !ok)
    }
}

/// A GM call that finishes later (a call to the account service).
public enum GMOutcome {
    case done(GMResult)
    case pending(@MainActor () -> GMResult?)
}

@MainActor
public final class GMService {
    public unowned let server: DedicatedServer
    public var audit: any GMAuditStore
    public var history: any ItemHistoryStore
    /// The account service (bans, crash reports), called with requests signed by the token key.
    public var loginURL: String?
    /// Accounts refused on connect until the given unix time (banned or kicked with `deny`).
    public private(set) var denied: [UInt64: Double] = [:]
    /// Calls so far by tool and result ("gm.kick|ok"), for metrics.
    public private(set) var counts: [String: Int] = [:]

    /// Set while a GM tool removes an item (the item history's reason).
    private var removalReason: String?

    public init(server: DedicatedServer, audit: any GMAuditStore, history: any ItemHistoryStore) {
        self.server = server
        self.audit = audit
        self.history = history
        server.world.items.onDestroyed = { [weak self] entity, owner, item in
            guard let self else { return }
            self.recordDestroyed(owner: owner, item: item, reason: self.removalReason ?? "destroy")
        }
    }

    public var zoneName: String { server.zone?.zone.id ?? server.name }
    var world: World { server.world }

    // MARK: Players

    public struct Player {
        public var client: NetClientID?
        public var entity: Entity
        public var name: String
        public var owner: String
        public var identity: NetTokenIdentity?
    }

    /// The characters playing on this server.
    public func players() -> [Player] {
        server.avatars.sorted { $0.key.value < $1.key.value }.compactMap { client, entity in
            guard world.isAlive(entity) else { return nil }
            let identity = server.net.connectToken(of: client).flatMap { NetTokenIdentity(userData: $0.userData) }
            let name = world.get(Name.self, for: entity)?.value ?? identity?.characterName ?? "Player \(client.value)"
            let owner = world.get(Inventory.self, for: entity)?.owner ?? identity?.ownerKey ?? ""
            return Player(client: client, entity: entity, name: name, owner: owner, identity: identity)
        }
    }

    public func player(named name: String) -> Player? {
        let key = name.lowercased()
        return players().first { $0.name.lowercased() == key || $0.owner == name }
    }

    /// The role a client's connect token carries (player without one).
    public func role(of client: NetClientID) -> AcroRole {
        server.net.connectToken(of: client).flatMap { NetTokenIdentity(userData: $0.userData) }?.role ?? .player
    }

    /// Whether `client` belongs to an account that is denied (banned here).
    public func isDenied(_ client: NetClientID, now: Double = Date().timeIntervalSince1970) -> Bool {
        guard let account = server.net.connectToken(of: client).flatMap({ NetTokenIdentity(userData: $0.userData) })?.accountID,
              let until = denied[account] else { return false }
        if until <= now { denied[account] = nil; return false }
        return true
    }

    func position(_ entity: Entity) -> Vec3 {
        let m = world.worldMatrix(of: entity)
        return Vec3(m.c3.x, m.c3.y, m.c3.z)
    }

    static func json(_ p: Vec3) -> JSON { .array([.double(Double(p.x)), .double(Double(p.y)), .double(Double(p.z))]) }

    func describe(_ p: Player) -> JSON {
        var o: [String: JSON] = ["name": .string(p.name), "owner": .string(p.owner), "zone": .string(zoneName), "online": true,
                                 "position": Self.json(position(p.entity))]
        if let client = p.client {
            o["client"] = .int(Int64(client.value))
            o["transport"] = .string(server.transportName(of: client))
            if let rtt = server.net.statsReport(for: client)?.rttMs { o["rttMs"] = .double(rtt.rounded()) }
        }
        if let id = p.identity {
            o["account"] = .int(Int64(id.accountID))
            o["character"] = .int(Int64(id.characterID))
            o["role"] = .string(id.role.rawValue)
        }
        return .object(o)
    }

    // MARK: Running tools

    /// Runs `tool` for `actor`: the role check, the tool, the audit row. Unknown tools and roles
    /// below the tool's minimum are refused (and audited).
    public func run(_ tool: String, _ arguments: JSON, actor: GMActor) -> GMOutcome {
        guard let spec = GMTools.spec(tool) else { return .done(finish(tool, arguments, actor, .refused("no GM tool \(tool)"))) }
        guard actor.role >= spec.minimumRole else {
            return .done(finish(tool, arguments, actor, .refused("\(tool) needs the \(spec.minimumRole.rawValue) role (you are \(actor.role.rawValue))")))
        }
        switch execute(tool, arguments, actor: actor) {
        case .done(let result):
            return .done(finish(tool, arguments, actor, result, readOnly: spec.readOnly))
        case .pending(let poll):
            return .pending { [weak self] in
                guard let result = poll() else { return nil }
                return self?.finish(tool, arguments, actor, result, readOnly: spec.readOnly) ?? result
            }
        }
    }

    /// Records the call (reads are counted, not audited, unless refused) and returns `result`.
    @discardableResult
    func finish(_ tool: String, _ arguments: JSON, _ actor: GMActor, _ result: GMResult, readOnly: Bool = false) -> GMResult {
        counts["\(tool)|\(result.ok ? "ok" : "refused")", default: 0] += 1
        if !readOnly {
            let entry = GMAuditEntry(actor: actor.id, actorName: actor.name, role: actor.role.rawValue, credential: actor.credential, via: actor.via,
                                     action: tool, target: result.target, zone: zoneName, arguments: arguments.text, before: result.before?.text,
                                     after: result.after?.text, result: result.ok ? "ok" : "refused", message: result.message)
            do {
                _ = try audit.append(entry)
            } catch {
                server.log.error("gm.auditFailed", ["action": .string(tool), "error": .string("\(error)")])
            }
        }
        server.log.info("gm.action", ["action": .string(tool), "actor": .string(actor.name), "role": .string(actor.role.rawValue), "via": .string(actor.via),
                                      "target": .string(result.target), "ok": .bool(result.ok), "message": .string(result.message)])
        return result
    }

    func execute(_ tool: String, _ a: JSON, actor: GMActor) -> GMOutcome {
        let name = a["name"]?.stringValue ?? ""
        switch tool {
        case "gm.players":
            let limit = a["limit"]?.intValue ?? 200
            let list = players().prefix(max(1, limit)).map(describe)
            return .done(GMResult(ok: true, message: "\(list.count) online on \(zoneName)", data: ["players": .array(Array(list)), "zone": .string(zoneName)]))
        case "gm.find":
            guard let p = player(named: name) else { return .done(.refused("\(name) isn't online on \(zoneName)", target: name)) }
            return .done(GMResult(ok: true, message: "\(p.name) is on \(zoneName) at \(format(position(p.entity)))", data: describe(p), target: p.name))
        case "gm.inspect":
            return .done(inspect(name: name, owner: a["owner"]?.stringValue))
        case "gm.teleport", "gm.summon":
            return .done(teleport(a, actor: actor))
        case "gm.spawn":
            return .done(spawn(a))
        case "gm.despawn":
            return .done(despawn(a["entity"]?.stringValue ?? ""))
        case "gm.kick":
            return .done(kick(name, reason: a["reason"]?.stringValue ?? "", denyHours: a["denyHours"]?.doubleValue))
        case "gm.ban":
            return ban(name, reason: a["reason"]?.stringValue ?? "", hours: a["hours"]?.doubleValue, actor: actor)
        case "gm.unban":
            return unban(name, banID: a["banID"]?.intValue, actor: actor)
        case "gm.mute", "gm.unmute":
            return .done(mute(name, minutes: a["minutes"]?.doubleValue ?? 10, reason: a["reason"]?.stringValue ?? "", unmute: tool == "gm.unmute"))
        case "gm.giveItem":
            return .done(give(name, item: a["item"]?.stringValue ?? "", count: a["count"]?.intValue ?? 1))
        case "gm.takeItem":
            return .done(take(name, item: a["item"]?.stringValue ?? "", count: a["count"]?.intValue))
        case "gm.itemHistory":
            return .done(itemHistory(name: name, owner: a["owner"]?.stringValue, limit: a["limit"]?.intValue ?? 50))
        case "gm.restoreItem":
            return .done(restore(name, historyID: Int64(a["historyID"]?.intValue ?? 0), actor: actor))
        case "gm.setLevel":
            return .done(setStat(name, stat: "level", value: a["level"]?.doubleValue))
        case "gm.setStat":
            return .done(setStat(name, stat: a["stat"]?.stringValue ?? "", value: a["value"]?.doubleValue))
        case "gm.revive":
            return .done(revive(name))
        case "gm.announce":
            let text = a["text"]?.stringValue ?? ""
            guard !text.trimmingCharacters(in: .whitespaces).isEmpty else { return .done(.refused("nothing to announce")) }
            world.social.announce(text, sender: actor.via == "chat" ? actor.name : "")
            return .done(GMResult(ok: true, message: "announced: \(text)", target: "everyone", after: ["text": .string(text)]))
        case "gm.audit":
            do {
                let since = a["sinceMinutes"]?.doubleValue.map { Date().timeIntervalSince1970 - $0 * 60 }
                let rows = try audit.query(GMAuditQuery(actor: a["actor"]?.stringValue, target: a["target"]?.stringValue,
                                                         action: a["action"]?.stringValue, since: since, limit: min(500, a["limit"]?.intValue ?? 50)))
                return .done(GMResult(ok: true, message: "\(rows.count) audit rows", data: ["entries": (try? JSON(encoding: rows)) ?? .array([])]))
            } catch {
                return .done(.refused("the audit log can't be read: \(error)"))
            }
        case "gm.crashes":
            return crashes(limit: a["limit"]?.intValue ?? 20, app: a["app"]?.stringValue)
        default:
            return .done(.refused("\(tool) isn't run on a zone server"))
        }
    }

    func format(_ p: Vec3) -> String { String(format: "(%.1f, %.1f, %.1f)", p.x, p.y, p.z) }

    // MARK: Tools

    func inspect(name: String, owner givenOwner: String?) -> GMResult {
        if let p = player(named: name.isEmpty ? (givenOwner ?? "") : name) {
            var data = describe(p).objectValue ?? [:]
            if let inventory = world.get(Inventory.self, for: p.entity) {
                data["money"] = .int(Int64(inventory.money))
                data["items"] = .array(inventory.allItems.map { entry in
                    ["location": .string(entry.location.description), "item": .string(entry.item.item), "count": .int(Int64(entry.item.count)),
                     "instance": .string(String(entry.item.id))]
                })
                data["inventoryRevision"] = .int(Int64(inventory.revision))
            }
            let quests = world.questRecord(p.owner)
            data["quests"] = ["active": .array(quests.log.map { ["quest": .string($0.quest), "status": .string("\($0.status)"),
                                                                    "counts": .array($0.counts.map { .int(Int64($0)) })] }),
                              "completed": .object(quests.completed.mapValues { .int(Int64($0)) })]
            if let health = world.get(Health.self, for: p.entity) {
                data["health"] = ["current": .double(Double(health.current)), "max": .double(Double(health.max)), "dead": .bool(health.dead)]
            }
            if let attributes = world.get(Attributes.self, for: p.entity) {
                data["level"] = .double(Double(attributes.values["level"] ?? attributes.base["level"] ?? 0))
                data["stats"] = .object(attributes.values.mapValues { .double(Double($0)) })
            }
            if let muted = world.social.mutedUntil[p.owner], muted > Date().timeIntervalSince1970 { data["mutedUntil"] = .double(muted) }
            return GMResult(ok: true, message: "\(p.name): online on \(zoneName)", data: .object(data), target: p.name)
        }
        guard let owner = givenOwner, !owner.isEmpty else {
            return .refused("\(name) isn't online on \(zoneName) (pass `owner` to read an offline character's stored state)", target: name)
        }
        var data: [String: JSON] = ["owner": .string(owner), "online": false]
        do {
            if let record = try world.characters.store?.loadCharacter(owner: owner) { data["character"] = try JSON(encoding: record) }
            if let inventory = try world.items.store?.load(owner: owner) { data["inventory"] = try JSON(encoding: inventory) }
            if let quests = try world.quests.store?.load(owner: owner) { data["quests"] = try JSON(encoding: quests) }
        } catch {
            return .refused("the stores can't be read: \(error)", target: owner)
        }
        guard data.count > 2 else { return .refused("nothing stored for \(owner)", target: owner) }
        return GMResult(ok: true, message: "\(owner): offline (stored state)", data: .object(data), target: owner)
    }

    func teleport(_ a: JSON, actor: GMActor) -> GMResult {
        let name = a["name"]?.stringValue ?? ""
        guard let p = player(named: name) else { return .refused("\(name) isn't online on \(zoneName)", target: name) }
        var destination: Vec3
        if let to = a["to"]?.stringValue, !to.isEmpty {
            guard let other = player(named: to) else { return .refused("\(to) isn't online on \(zoneName)", target: p.name) }
            guard other.entity != p.entity else { return .refused("\(p.name) is already there", target: p.name) }
            destination = position(other.entity) + Vec3(1.5, 0, 0)
        } else if let x = a["x"]?.doubleValue, let z = a["z"]?.doubleValue {
            destination = Vec3(Float(x), Float(a["y"]?.doubleValue ?? Double(position(p.entity).y)), Float(z))
        } else {
            return .refused("teleport needs x, y, z or `to`", target: p.name)
        }
        guard destination.x.isFinite, destination.y.isFinite, destination.z.isFinite, abs(destination.x) < 1e6, abs(destination.z) < 1e6 else {
            return .refused("that position is out of range", target: p.name)
        }
        let before = position(p.entity)
        world.setWorldPosition(p.entity, destination)
        if var controller = world.get(CharacterController.self, for: p.entity) {
            controller.moveVelocity = .zero
            world.add(controller, to: p.entity)
        }
        let after = position(p.entity)
        return GMResult(ok: true, message: "\(p.name) moved from \(format(before)) to \(format(after))", target: p.name,
                        before: ["position": Self.json(before)], after: ["position": Self.json(after)])
    }

    func spawn(_ a: JSON) -> GMResult {
        let prefab = a["prefab"]?.stringValue ?? ""
        guard !prefab.isEmpty else { return .refused("spawn needs a prefab") }
        var at: Vec3
        if let x = a["x"]?.doubleValue, let z = a["z"]?.doubleValue {
            at = Vec3(Float(x), Float(a["y"]?.doubleValue ?? 0), Float(z))
        } else if let near = a["near"]?.stringValue, let p = player(named: near) {
            at = position(p.entity) + Vec3(0, 0, 3)
        } else {
            return .refused("spawn needs x, y, z or `near` (an online character)")
        }
        let count = min(20, max(1, a["count"]?.intValue ?? 1))
        var ids: [JSON] = []
        for i in 0..<count {
            let made: Entity?
            if let template = world.mobs.templates[prefab] { made = template(world) }
            else if let spawn = world.mobs.spawnPrefab { made = spawn(prefab, world) }
            else { made = world.abilities.spawnPrefab?(prefab, world) }
            guard let entity = made, world.isAlive(entity) else {
                return GMResult(ok: !ids.isEmpty, message: "no prefab or creature template named \(prefab)", data: ["entities": .array(ids)], target: prefab)
            }
            if !world.has(Transform.self, for: entity) { world.add(Transform(), to: entity) }
            let angle = Float(i) / Float(count) * 2 * .pi
            world.setWorldPosition(entity, at + (count > 1 ? Vec3(cos(angle) * 2, 0, sin(angle) * 2) : .zero))
            if !world.has(Name.self, for: entity) { world.add(Name(prefab), to: entity) }
            if let id = world.ensureID(of: entity) { ids.append(.string(id.description)) }
        }
        return GMResult(ok: true, message: "spawned \(ids.count) \(prefab) at \(format(at))", data: ["entities": .array(ids)], target: prefab,
                        after: ["entities": .array(ids), "position": Self.json(at)])
    }

    func despawn(_ text: String) -> GMResult {
        guard let id = EntityID(text.lowercased()), let entity = world.entity(for: id), world.isAlive(entity) else {
            return .refused("no entity \(text) on \(zoneName)", target: text)
        }
        guard !server.avatars.values.contains(entity) else { return .refused("that is a player's character: kick the player instead", target: text) }
        let name = world.get(Name.self, for: entity)?.value ?? ""
        let before: JSON = ["entity": .string(id.description), "name": .string(name), "position": Self.json(position(entity))]
        world.despawn(entity)
        return GMResult(ok: true, message: "despawned \(name.isEmpty ? id.description : name)", target: id.description, before: before, after: ["despawned": true])
    }

    func kick(_ name: String, reason: String, denyHours: Double?) -> GMResult {
        guard let p = player(named: name), let client = p.client else { return .refused("\(name) isn't online on \(zoneName)", target: name) }
        if let hours = denyHours, hours != 0, let account = p.identity?.accountID {
            denied[account] = hours < 0 ? .infinity : Date().timeIntervalSince1970 + hours * 3600
        }
        server.net.disconnect(client, close: .kicked)
        return GMResult(ok: true, message: "kicked \(p.name)\(reason.isEmpty ? "" : ": \(reason)")", target: p.name,
                        before: ["online": true, "client": .int(Int64(client.value))], after: ["online": false])
    }

    func mute(_ name: String, minutes: Double, reason: String, unmute: Bool) -> GMResult {
        let p = player(named: name)
        let owner = p?.owner ?? ""
        let before = owner.isEmpty ? nil : world.social.mutedUntil[owner]
        let seconds = Int(max(1, min(minutes, 60 * 24 * 365)) * 60)
        world.social.mute(p?.name ?? name, seconds: seconds, reason: reason, unmute: unmute)
        let until = unmute ? 0 : Date().timeIntervalSince1970 + Double(seconds)
        return GMResult(ok: true, message: unmute ? "unmuted \(p?.name ?? name)" : "muted \(p?.name ?? name) for \(Int(minutes)) minutes", target: p?.name ?? name,
                        before: ["mutedUntil": .double(before ?? 0)], after: ["mutedUntil": .double(until)])
    }

    func give(_ name: String, item: String, count: Int) -> GMResult {
        guard let p = player(named: name) else { return .refused("\(name) isn't online on \(zoneName) (offline gifts: mail)", target: name) }
        guard !item.isEmpty, count >= 1, count <= 1000 else { return .refused("give needs an item and a count of 1-1000", target: p.name) }
        let had = world.get(Inventory.self, for: p.entity)?.count(of: item) ?? 0
        let result = world.giveItem(item, count: count, to: p.entity)
        guard result.succeeded else { return .refused("\(item) × \(count) refused: \(result.message)", target: p.name) }
        let has = world.get(Inventory.self, for: p.entity)?.count(of: item) ?? 0
        return GMResult(ok: true, message: "gave \(p.name) \(count) \(item) (now \(has))", data: ["placed": .array(result.placed.map { .string($0.description) })],
                        target: p.name, before: ["item": .string(item), "count": .int(Int64(had))],
                        after: ["item": .string(item), "count": .int(Int64(has)), "revision": .int(Int64(result.revision))])
    }

    func take(_ name: String, item: String, count: Int?) -> GMResult {
        guard let p = player(named: name) else { return .refused("\(name) isn't online on \(zoneName)", target: name) }
        guard let inventory = world.get(Inventory.self, for: p.entity) else { return .refused("\(p.name) has no inventory", target: p.name) }
        let had = inventory.count(of: item)
        guard had > 0 else { return .refused("\(p.name) has no \(item)", target: p.name) }
        var left = min(count ?? had, had)
        var taken = 0
        removalReason = "gm.take"
        defer { removalReason = nil }
        for entry in inventory.allItems where entry.item.item == item && left > 0 {
            let n = min(left, entry.item.count)
            let result = world.destroyItem(at: entry.location, count: n, expect: entry.item.id, in: p.entity)
            guard result.succeeded else { break }
            taken += n
            left -= n
        }
        guard taken > 0 else { return .refused("\(item) couldn't be taken from \(p.name)", target: p.name) }
        let has = world.get(Inventory.self, for: p.entity)?.count(of: item) ?? 0
        return GMResult(ok: true, message: "took \(taken) \(item) from \(p.name) (now \(has); in the item history)", target: p.name,
                        before: ["item": .string(item), "count": .int(Int64(had))], after: ["item": .string(item), "count": .int(Int64(has))])
    }

    func recordDestroyed(owner: String, item: ItemInstance, reason: String) {
        guard !owner.isEmpty else { return }
        do {
            _ = try history.record(ItemHistoryEntry(owner: owner, item: item.item, count: item.count, durability: item.durability,
                                                    properties: item.properties, instance: item.id, reason: reason))
        } catch {
            server.log.error("gm.itemHistoryFailed", ["owner": .string(owner), "error": .string("\(error)")])
        }
    }

    func itemHistory(name: String, owner givenOwner: String?, limit: Int) -> GMResult {
        let owner = givenOwner.flatMap { $0.isEmpty ? nil : $0 } ?? player(named: name)?.owner ?? ""
        guard !owner.isEmpty else { return .refused("\(name) isn't online on \(zoneName) (pass `owner`)", target: name) }
        do {
            let rows = try history.list(owner: owner, limit: min(500, max(1, limit)))
            return GMResult(ok: true, message: "\(rows.count) deleted items of \(owner)", data: ["owner": .string(owner), "items": try JSON(encoding: rows)],
                            target: name.isEmpty ? owner : name)
        } catch {
            return .refused("the item history can't be read: \(error)", target: owner)
        }
    }

    func restore(_ name: String, historyID: Int64, actor: GMActor) -> GMResult {
        guard let p = player(named: name) else { return .refused("\(name) isn't online on \(zoneName)", target: name) }
        let entry: ItemHistoryEntry
        do {
            guard let found = try history.entry(id: historyID) else { return .refused("no item history entry \(historyID)", target: p.name) }
            entry = found
        } catch {
            return .refused("the item history can't be read: \(error)", target: p.name)
        }
        guard entry.owner == p.owner else { return .refused("entry \(historyID) belongs to \(entry.owner), not \(p.name)", target: p.name) }
        guard entry.restoredAt == nil else { return .refused("entry \(historyID) was already restored by \(entry.restoredBy ?? "?")", target: p.name) }
        do {
            guard try history.markRestored(id: historyID, by: actor.name) else { return .refused("entry \(historyID) was already restored", target: p.name) }
        } catch {
            return .refused("the item history can't be written: \(error)", target: p.name)
        }
        let result = world.grantItems([ItemGrant(entry.item, count: entry.count, properties: entry.properties)], to: p.entity)
        guard result.succeeded else {
            try? history.clearRestored(id: historyID)
            return .refused("restoring \(entry.item) refused: \(result.message)", target: p.name)
        }
        return GMResult(ok: true, message: "restored \(entry.count) \(entry.item) to \(p.name)", data: ["placed": .array(result.placed.map { .string($0.description) })],
                        target: p.name, before: ["historyID": .int(historyID), "item": .string(entry.item), "count": .int(Int64(entry.count)),
                                                 "instance": .string(String(entry.instance)), "reason": .string(entry.reason)],
                        after: ["revision": .int(Int64(result.revision)), "placed": .array(result.placed.map { .string($0.description) })])
    }

    func setStat(_ name: String, stat: String, value: Double?) -> GMResult {
        guard let p = player(named: name) else { return .refused("\(name) isn't online on \(zoneName)", target: name) }
        guard !stat.isEmpty, let attributes = world.get(Attributes.self, for: p.entity) else { return .refused("\(p.name) has no stats", target: p.name) }
        if let value, !value.isFinite || abs(value) > 1e9 { return .refused("that value is out of range", target: p.name) }
        let before = attributes.base[stat].map { JSON.double(Double($0)) } ?? .null
        world.setBaseStat(stat, to: value.map { Float($0) }, on: p.entity)
        let now = world.get(Attributes.self, for: p.entity)
        let after = now?.base[stat].map { JSON.double(Double($0)) } ?? .null
        return GMResult(ok: true, message: "\(p.name)'s \(stat): \(before.text) → \(after.text)", target: p.name,
                        before: ["stat": .string(stat), "base": before], after: ["stat": .string(stat), "base": after,
                                                                                    "value": .double(Double(now?.values[stat] ?? 0))])
    }

    func revive(_ name: String) -> GMResult {
        guard let p = player(named: name) else { return .refused("\(name) isn't online on \(zoneName)", target: name) }
        guard let health = world.get(Health.self, for: p.entity) else { return .refused("\(p.name) has no Health", target: p.name) }
        world.modify(Health.self, for: p.entity) { h in
            h.dead = false
            h.current = h.max
        }
        return GMResult(ok: true, message: health.dead ? "revived \(p.name)" : "\(p.name) wasn't dead; health restored", target: p.name,
                        before: ["dead": .bool(health.dead), "health": .double(Double(health.current))],
                        after: ["dead": false, "health": .double(Double(health.max))])
    }

    // MARK: The account service

    func ban(_ name: String, reason: String, hours: Double?, actor: GMActor) -> GMOutcome {
        guard !reason.trimmingCharacters(in: .whitespaces).isEmpty else { return .done(.refused("a ban needs a reason", target: name)) }
        let online = player(named: name)
        var body = AcroBanRequest(character: online?.name ?? name, reason: "\(reason) (by \(actor.name))", hours: hours)
        if let account = online?.identity?.accountID { body.accountID = account; body.character = nil }
        return callLogin("POST", "/v1/gm/bans", body: body, actor: actor) { [weak self] status, data in
            guard status == 200, let data, let result = try? JSONDecoder().decode(AcroBanResult.self, from: data) else {
                return .refused("the account service refused the ban: \(Self.errorText(status, data))", target: name)
            }
            var kicked = false
            if let self, let p = self.player(named: name), p.client != nil {
                kicked = self.kick(name, reason: "banned", denyHours: hours ?? -1).ok
            }
            return GMResult(ok: true, message: "banned \(name) (account \(result.accountID), ban \(result.banID))\(hours.map { " for \($0) hours" } ?? " until lifted")\(kicked ? "; kicked" : "")",
                            data: ["banID": .int(result.banID), "accountID": .int(Int64(result.accountID))], target: name,
                            before: ["banned": false], after: ["banned": true, "banID": .int(result.banID), "kicked": .bool(kicked)])
        }
    }

    func unban(_ name: String, banID: Int?, actor: GMActor) -> GMOutcome {
        guard !name.isEmpty || banID != nil else { return .done(.refused("unban needs a name or a banID")) }
        var body: [String: JSON] = ["actor": .string(actor.id)]
        if !name.isEmpty { body["character"] = .string(name) }
        if let banID { body["banID"] = .int(Int64(banID)) }
        return callLogin("POST", "/v1/gm/unban", json: .object(body), actor: actor) { [weak self] status, data in
            guard status == 200, let data, let result = try? JSONDecoder().decode(AcroBanResult.self, from: data) else {
                return .refused("the account service refused: \(Self.errorText(status, data))", target: name)
            }
            if let self { self.denied[result.accountID] = nil }
            return GMResult(ok: true, message: "lifted \(result.lifted) ban(s) of account \(result.accountID)", target: name.isEmpty ? "ban \(banID ?? 0)" : name,
                            before: ["banned": true], after: ["banned": false, "lifted": .int(Int64(result.lifted))])
        }
    }

    func crashes(limit: Int, app: String?) -> GMOutcome {
        var path = "/v1/gm/crashes?limit=\(min(200, max(1, limit)))"
        if let app, !app.isEmpty { path += "&app=\(app.addingPercentEncoding(withAllowedCharacters: .alphanumerics) ?? app)" }
        return callLogin("GET", path, json: nil, actor: GMActor(id: "0", name: "server", role: .admin, credential: "", via: "server")) { status, data in
            guard status == 200, let data, let reports = try? JSON(data: data) else {
                return .refused("the account service didn't list crashes: \(Self.errorText(status, data))")
            }
            return GMResult(ok: true, message: "\(reports.arrayValue?.count ?? 0) crash reports", data: ["crashes": reports])
        }
    }

    static func errorText(_ status: Int, _ data: Data?) -> String {
        let text = data.flatMap { try? JSON(data: $0) }?["message"]?.stringValue ?? data.map { String(decoding: $0.prefix(200), as: UTF8.self) } ?? ""
        return status == 0 ? "no answer" : "\(status) \(text)"
    }

    func callLogin<T: Encodable>(_ method: String, _ path: String, body: T, actor: GMActor,
                                 _ done: @escaping @MainActor (Int, Data?) -> GMResult) -> GMOutcome {
        guard var json = try? JSON(encoding: body) else { return .done(.refused("bad request")) }
        json["actor"] = .string(actor.id)
        return callLogin(method, path, json: json, actor: actor, done)
    }

    /// A request to the account service signed with the token key (`LiveOpsServiceCall`).
    func callLogin(_ method: String, _ path: String, json: JSON?, actor: GMActor, _ done: @escaping @MainActor (Int, Data?) -> GMResult) -> GMOutcome {
        guard let login = loginURL, !login.isEmpty else {
            return .done(.refused("no account service is configured (--gm-login <url>): bans and crash reports need it"))
        }
        guard let key = server.options.resolvedTokenKey() else { return .done(.refused("calls to the account service are signed with ACRO_TOKEN_KEY, which isn't set")) }
        let box = LiveOpsServiceCall.send(baseURL: login, method: method, path: path, body: json.map { Data($0.text.utf8) }, key: key)
        return .pending {
            guard let (status, data) = box.result else { return nil }
            return done(status, data)
        }
    }

    // MARK: Chat commands

    /// A chat line from `client`: a GM command when it starts with a known "." command and the
    /// sender's role allows it (the answer goes back as the chat reply, and the line isn't sent),
    /// else nil (an ordinary line).
    public func chatCommand(from client: NetClientID, entity: Entity, text: String) -> SocialResult? {
        guard text.hasPrefix("."), role(of: client).isStaff else { return nil }
        let me = world.get(Name.self, for: entity)?.value ?? ""
        guard let (tool, arguments) = GMTools.parseChat(text, me: me) else {
            return text.count > 1 && GMTools.all.contains(where: { $0.chat.contains(String(text.split(separator: " ").first ?? "").lowercased()) })
                ? .refused(.badRequest, "usage: see docs/LiveOps.md \"Chat commands\"") : nil
        }
        let identity = server.net.connectToken(of: client).flatMap { NetTokenIdentity(userData: $0.userData) }
        let actor = GMActor(id: String(identity?.accountID ?? 0), name: me, role: identity?.role ?? .player, credential: "chat", via: "chat",
                            character: identity?.ownerKey)
        switch run(tool, arguments, actor: actor) {
        case .done(let result):
            return result.ok ? SocialResult(message: result.message) : .refused(.noPermission, result.message)
        case .pending(let poll):
            chatPending.append(poll)
            return SocialResult(message: "\(tool): sent to the account service")
        }
    }

    private var chatPending: [@MainActor () -> GMResult?] = []

    /// Polls calls still waiting for the account service. Call once per tick.
    public func update() {
        guard !chatPending.isEmpty else { return }
        chatPending = chatPending.filter { $0() == nil }
    }
}

/// A request from a game server or the world service to the account service, signed with the token
/// key (`X-Acro-Signature`: HMAC-SHA256 of "<time>|<method> <path>|<body>"), answered on
/// URLSession's queue and read from the tick (`result`).
public final class LiveOpsServiceCall: @unchecked Sendable {
    private let lock = NSLock()
    private var answer: (Int, Data?)?

    public var result: (Int, Data?)? { lock.withLock { answer } }

    public static let context = "acro-liveops-service"

    /// The signature header's value for a request.
    public static func signature(key: NetKey, time: Int, method: String, path: String, body: Data?) -> String {
        let text = body.map { String(decoding: $0, as: UTF8.self) } ?? ""
        return "\(time):" + NetServiceSignature.sign(key: key, context: context, message: "\(time)|\(method) \(path)|\(text)")
    }

    /// Checks a signature header (60 s window).
    public static func verify(key: NetKey, header: String, method: String, path: String, body: [UInt8], now: Double = Date().timeIntervalSince1970) -> Bool {
        let parts = header.split(separator: ":", maxSplits: 1).map(String.init)
        guard parts.count == 2, let time = Int(parts[0]), abs(Double(time) - now) < 60 else { return false }
        return NetServiceSignature.verify(key: key, context: context, message: "\(time)|\(method) \(path)|\(String(decoding: body, as: UTF8.self))",
                                          signature: parts[1])
    }

    public static func send(baseURL: String, method: String, path: String, body: Data?, key: NetKey, timeout: Double = 5) -> LiveOpsServiceCall {
        let call = LiveOpsServiceCall()
        let base = baseURL.hasSuffix("/") ? String(baseURL.dropLast()) : baseURL
        guard let url = URL(string: base + path) else {
            call.lock.withLock { call.answer = (0, nil) }
            return call
        }
        var request = URLRequest(url: url)
        request.httpMethod = method
        request.httpBody = body
        request.timeoutInterval = timeout
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue(signature(key: key, time: Int(Date().timeIntervalSince1970), method: method, path: path, body: body),
                         forHTTPHeaderField: "X-Acro-Signature")
        URLSession.shared.dataTask(with: request) { data, response, _ in
            let status = (response as? HTTPURLResponse)?.statusCode ?? 0
            call.lock.withLock { call.answer = (status, data) }
        }.resume()
        return call
    }
}
#endif
