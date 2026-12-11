#if canImport(Darwin) || canImport(Glibc)
import Foundation
import EngineCore
import EngineNet
import EngineScene
import EngineGameplay
import EngineViewport
import EngineKit
import EngineGameUI

// One instance's server (ACRO_NEEDS 17; docs/Server.md "Instances"): the role of a
// `DedicatedServer` an `InstanceHost` made for one copy of a dungeon, raid, battleground or arena.
//
// - Arrival: a zone server saved the character and set its presence row `transferring` to
//   "instance:<id>" (with its in-flight state and an `instance.return` record of where it came
//   from) before redirecting the client here. This server takes the row (`transferring → active`,
//   the commit point, as a zone handoff's target does), spawns the avatar at the entrance (or its
//   team's spawn), restores the in-flight state and, in PvP, puts it on its team.
// - Leaving (an exit `InstancePortal`, `instanceLeave`, the end of a match, the instance
//   closing): one store transaction saves the character at its return position, deletes the
//   return record and sets the presence `transferring` to the zone it came from; the client gets
//   a `ZoneRedirect` there (the zone server completes the handoff from the row).
// - A disconnect inside saves the character at its return position (it logs back in outside) and
//   releases the presence.
// - A raid boss's death saves everyone in the fight (their `instance.lockouts` records and the
//   instance's `instance.state`, one transaction) and tells the director.
// - Battlegrounds and arenas: the match starts when every ticketed player arrived (or after
//   `startGrace`); its end (score, time, elimination, forfeit) gives honor (data: the map's
//   `rewards`), tells the director (ratings), and sends everyone home after `endDelay`. Leaving
//   before the end is reported as early (the deserter debuff).

@MainActor
public final class InstanceServer {
    public let spec: InstanceSpec
    public unowned let server: DedicatedServer
    public let config: ZoneWorldConfig
    /// Tells the director (the host sends it over the bus).
    public var notify: (InstanceBusMessage) -> Void = { _ in }
    /// Wall-clock seconds (empty timers, lockouts).
    public var clock: () -> Double = { Date().timeIntervalSince1970 }
    /// Seconds a PvP match waits for its ticketed players before starting anyway.
    public var startGrace: Double = 30
    /// Seconds a battleground team may be empty before the other wins by forfeit.
    public var forfeitAfter: Double = 15

    public var id: String { spec.id }
    public var zoneID: String { InstanceNames.zone(spec.id) }
    public var definition: InstanceDefinition { spec.definition }

    public struct Stats: Codable, Equatable, Sendable {
        public var arrivals = 0
        public var departures = 0
        public var refused = 0
        public var bossKills = 0
        public var lockoutsSaved = 0
    }
    public private(set) var stats = Stats()

    private let store: (any ZonePresenceStore & GameplayTransactionStore)?
    private let issuer: NetConnectTokenIssuer?
    private var world: World { server.world }
    private var net: NetServer { server.net }
    private var log: ServerLog { server.log }
    private var time: Double { server.time }

    private var players: [NetClientID: String] = [:]
    private var returns: [String: InstanceReturn] = [:]
    private var everyone: [String: Int] = [:]
    private var pendingKicks: [NetClientID: Double] = [:]
    private var lastMobEvent = 0
    private var startedAt: Double
    private var matchReported = false
    private var matchEndAt: Double?
    private var teamEmptySince: [Int: Double] = [:]
    public private(set) var emptySince: Double?
    public private(set) var closing = false

    init(spec: InstanceSpec, server: DedicatedServer, config: ZoneWorldConfig, tokenKey: NetKey?) {
        self.spec = spec
        self.server = server
        self.config = config
        store = server.world.characters.store as? (any ZonePresenceStore & GameplayTransactionStore)
        issuer = tokenKey.map { NetConnectTokenIssuer(key: $0, protocolID: server.options.tokenProtocolID) }
        startedAt = server.time
        emptySince = Date().timeIntervalSince1970
    }

    /// What's wrong with running it (nil: nothing).
    var problem: String? {
        if store == nil { return "an instance needs a store with zone presence" }
        if issuer == nil { return "an instance needs the token key (its players go back to the zone servers with tokens it issues)" }
        return nil
    }

    private var records: (any GameRecordStore)? { world.characters.records ?? (store as? any GameRecordStore) }

    // MARK: Start

    /// Prepares the world: the instance state, saved kills (their encounters won, bosses gone), PvP.
    public func start() {
        let state = world.instance
        state.id = spec.id
        state.map = definition.map
        state.kind = definition.kind
        state.pvp = definition.kind.isPvP
        state.scoreLimit = Float(definition.scoreLimit)
        state.timeLimit = definition.timeLimit
        world.characters.scene = zoneID
        emptySince = clock()
        lastMobEvent = world.mobs.lastSequence
        var areas: [Entity] = []
        world.query(EncounterArea.self) { entity, _ in areas.append(entity) }
        var completed: [String] = []
        for area in areas where spec.killed.contains(world.encounterLockoutID(area)) {
            completed.append(world.encounterLockoutID(area))
            world.completeEncounter(area)
        }
        log.info("instance.started", ["instance": .string(spec.id), "map": .string(definition.map), "kind": .string(definition.kind.rawValue),
                                      "port": .int(Int(server.udpTransport?.port ?? server.options.port)), "savedKills": .string(completed.joined(separator: ","))])
    }

    // MARK: Connections

    func connected(_ client: NetClientID) {
        guard let token = net.connectToken(of: client) else {
            refuse(client, "no connect token")
            return
        }
        let owner = NetGameplayServer.ownerName(client: client, token: token)
        guard !closing else {
            refuse(client, "the instance is closing")
            return
        }
        guard let store, let row = try? store.loadPresence(owner: owner) else {
            refuse(client, "no presence row for \(owner)")
            return
        }
        var transfer = ZoneTransferState()
        if row.state == .transferring, row.target == zoneID {
            let next = row.next(zone: zoneID, state: .active)
            do {
                try store.commit(GameplayTransaction(presence: [ZonePresenceCommit(presence: next, expectedEpoch: row.epoch, reason: "enter \(spec.id)")]))
            } catch {
                refuse(client, "claiming \(owner) failed: \(error)")
                return
            }
            transfer = row.transfer.flatMap { try? JSONDecoder().decode(ZoneTransferState.self, from: $0) } ?? ZoneTransferState()
        } else if !(row.state == .active && row.zone == zoneID) {
            refuse(client, "\(owner) isn't on its way here (\(row.state.rawValue) \(row.zone) → \(row.target))")
            return
        }
        attach(client, owner: owner, transfer: transfer)
    }

    private func attach(_ client: NetClientID, owner: String, transfer: ZoneTransferState) {
        server.attachPlayer(client, avatar: nil)
        guard let avatar = server.avatars[client] else { return }
        if let data = try? records?.loadRecord(kind: InstanceRecordKind.returnTo, key: owner),
           let back = try? JSONDecoder().decode(InstanceReturn.self, from: data) {
            returns[owner] = back
        }
        let team = definition.kind.isPvP ? (spec.teams[owner] ?? everyone[owner] ?? smallerTeam()) : 0
        let index = players.count
        var spot = spawnPoint(team: team)
        spot.x += Float(index % 5) * 1.5
        spot.z += Float(index / 5) * 1.5
        world.setWorldPosition(avatar, spot)
        world.applyZoneTransfer(transfer, to: avatar)
        if team > 0 { world.setPvPTeam(avatar, team) }
        players[client] = owner
        everyone[owner] = team
        emptySince = nil
        stats.arrivals += 1
        log.info("instance.arrived", ["instance": .string(spec.id), "owner": .string(owner), "team": .int(team), "players": .int(players.count)])
    }

    private func smallerTeam() -> Int {
        let ones = everyone.values.filter { $0 == 1 }.count, twos = everyone.values.filter { $0 == 2 }.count
        return ones <= twos ? 1 : 2
    }

    /// Where arrivals stand: "TeamSpawn<team>" in PvP, else "InstanceEntrance", "PlayerSpawn",
    /// "SpawnPoint", "Spawn", the origin.
    private func spawnPoint(team: Int) -> Vec3 {
        var names = ["InstanceEntrance", "PlayerSpawn", "SpawnPoint", "Spawn"]
        if team > 0 { names.insert("TeamSpawn\(team)", at: 0) }
        var found: [String: Vec3] = [:]
        world.query(Name.self, Transform.self) { entity, name, _ in
            if names.contains(name.value), found[name.value] == nil { found[name.value] = Transform(matrix: world.worldMatrix(of: entity)).position }
        }
        for name in names { if let p = found[name] { return p + Vec3(0, 0.05, 0) } }
        return Vec3(0, 0.05, 0)
    }

    private func refuse(_ client: NetClientID, _ reason: String) {
        stats.refused += 1
        log.warning("instance.refused", ["instance": .string(spec.id), "client": .int(Int(client.value)), "reason": .string(reason)])
        net.disconnect(client, close: .kicked)
    }

    /// A client left. True when the instance dealt with it.
    func disconnected(_ client: NetClientID) -> Bool {
        pendingKicks[client] = nil
        guard let owner = players.removeValue(forKey: client) else { return true }
        // Logged out inside: saved at its return position (it logs back in outside), presence released.
        if let avatar = server.avatars[client], let back = returns[owner] ?? fallbackReturn() {
            world.setWorldPosition(avatar, Vec3(back.position[0], back.position[1], back.position[2]))
        }
        server.clientLeft(client, reason: "disconnected in \(spec.id)")
        if let store, let row = try? store.loadPresence(owner: owner), row.state == .active, row.zone == zoneID {
            try? store.commit(GameplayTransaction(presence: [ZonePresenceCommit(presence: row.next(zone: "", state: .offline), expectedEpoch: row.epoch,
                                                                                reason: "logout in \(spec.id)")]))
        }
        let early = definition.kind.isPvP && world.instance.result == nil
        notify(.left(instance: spec.id, owner: owner, early: early))
        log.info("instance.loggedOut", ["instance": .string(spec.id), "owner": .string(owner), "early": .bool(early)])
        if players.isEmpty { emptySince = clock() }
        return true
    }

    private func fallbackReturn() -> InstanceReturn? {
        guard let zone = config.zones.first, let rect = zone.rects.first else { return nil }
        return InstanceReturn(zone: zone.id, scene: "", position: [(rect.minX + rect.maxX) / 2, 0.05, (rect.minZ + rect.maxZ) / 2], instance: spec.id)
    }

    // MARK: Leaving

    /// Sends `owner` back where it came from (one transaction: the character at its return
    /// position, the return record deleted, the presence `transferring` to that zone) and
    /// redirects its client there. Returns false when it isn't here.
    @discardableResult
    public func sendHome(_ owner: String, reason: String) -> Bool {
        guard let (client, _) = players.first(where: { $0.value == owner }), let avatar = server.avatars[client], let store, let issuer,
              let row = try? store.loadPresence(owner: owner), row.state == .active, row.zone == zoneID,
              let back = returns[owner] ?? fallbackReturn(), let target = config.zone(id: back.zone) ?? config.zones.first,
              let token = net.connectToken(of: client) else { return false }
        let early = definition.kind.isPvP && world.instance.result == nil
        world.setWorldPosition(avatar, Vec3(back.position[0], back.position[1], back.position[2]))
        if back.rotation.count == 4 { world.modify(Transform.self, for: avatar) { $0.rotation = Quat(back.rotation[0], back.rotation[1], back.rotation[2], back.rotation[3]) } }
        if definition.kind.isPvP { world.modify(Health.self, for: avatar) { $0.team = "" } }
        let transfer = world.captureZoneTransfer(of: avatar)
        var transaction = GameplayTransaction(presence: [ZonePresenceCommit(presence: row.next(state: .transferring, target: target.id, transfer: try? JSONEncoder().encode(transfer)),
                                                                            expectedEpoch: row.epoch, reason: "leave \(spec.id): \(reason)")])
        let save = world.characterSave(of: avatar, reason: "leave instance")
        if var save {
            save.commit.record.scene = back.scene
            transaction.characters = [save.commit]
            transaction.records = save.records
        }
        transaction.records.append(GameRecordCommit(kind: InstanceRecordKind.returnTo, key: owner, data: nil))
        do { try store.commit(transaction) } catch {
            log.error("instance.leaveFailed", ["instance": .string(spec.id), "owner": .string(owner), "error": .string("\(error)")])
            return false
        }
        save?.stored()
        server.gameplay?.social?.handOff(client)
        world.forgetCharacter(avatar)
        server.gameplay?.playerLeft(avatar)
        server.releaseAvatar(of: client)
        if world.isAlive(avatar) { world.despawn(avatar) }
        players[client] = nil
        returns[owner] = nil
        if let issued = try? issuer.issue(clientID: token.clientID, serverAddresses: target.addresses, userData: ZoneTokenMark.plain(token.userData), validFor: 60) {
            server.messages.send(ZoneRedirect(zone: target.id, addresses: target.addresses, token: issued.encoded(), reason: reason), to: client)
            net.flush(client)
        }
        pendingKicks[client] = time + 5
        stats.departures += 1
        if players.isEmpty { emptySince = clock() }
        notify(.left(instance: spec.id, owner: owner, early: early))
        log.info("instance.left", ["instance": .string(spec.id), "owner": .string(owner), "to": .string(target.id), "reason": .string(reason),
                                   "early": .bool(early)])
        return true
    }

    /// Sends everyone home and stops taking players (a reset, the host shutting down).
    public func close(reason: String) {
        closing = true
        for owner in players.values.sorted() { sendHome(owner, reason: reason) }
    }

    // MARK: Tick

    func update() {
        for (client, at) in pendingKicks where time >= at {
            pendingKicks[client] = nil
            net.disconnect(client, close: .kicked)
        }
        // Exit portals.
        for (client, owner) in players.sorted(by: { $0.key < $1.key }) {
            guard let avatar = server.avatars[client], let p = world.get(Transform.self, for: avatar)?.position else { continue }
            if !world.instancePortals(near: p, exit: true).isEmpty { sendHome(owner, reason: "exit portal") }
        }
        checkKills()
        if definition.kind.isPvP { updateMatch() }
    }

    /// Boss deaths: in a raid, everyone in the fight is saved (one transaction), and the director told.
    private func checkKills() {
        let events = world.mobs.events(after: lastMobEvent)
        guard let last = events.last else { return }
        lastMobEvent = last.sequence
        for event in events where event.kind == .encounterWon {
            let area = event.entity
            let boss = world.encounterLockoutID(area)
            stats.bossKills += 1
            let owners = (world.encounterStatus(area)?.players ?? []).compactMap { world.get(Inventory.self, for: $0)?.owner }.filter { !$0.isEmpty }
            guard definition.lockout else {
                log.info("instance.bossKilled", ["instance": .string(spec.id), "boss": .string(boss), "players": .int(owners.count)])
                continue
            }
            saveKill(boss: boss, owners: owners)
        }
    }

    private func saveKill(boss: String, owners: [String]) {
        let resetsAt = spec.resetsAt > 0 ? spec.resetsAt : (config.instances?.weeklyReset ?? LockoutSchedule()).nextReset(after: clock())
        var commits: [GameRecordCommit] = []
        for owner in Set(owners).sorted() {
            var saves = (try? records?.loadRecord(kind: InstanceRecordKind.lockouts, key: owner)).flatMap { $0 }
                .flatMap { try? JSONDecoder().decode(PlayerLockouts.self, from: $0) } ?? PlayerLockouts(owner: owner)
            saves = saves.normalized(now: clock())
            saves.recordKill(map: definition.map, instance: spec.id, boss: boss, resetsAt: resetsAt)
            if let commit = try? GameRecordCommit(kind: InstanceRecordKind.lockouts, key: owner, value: saves) { commits.append(commit) }
        }
        var state = (try? records?.loadRecord(kind: InstanceRecordKind.state, key: spec.id)).flatMap { $0 }
            .flatMap { try? JSONDecoder().decode(InstanceSavedState.self, from: $0) } ?? InstanceSavedState(instance: spec.id, map: definition.map, resetsAt: resetsAt)
        if !state.killed.contains(boss) { state.killed.append(boss) }
        if let commit = try? GameRecordCommit(kind: InstanceRecordKind.state, key: spec.id, value: state) { commits.append(commit) }
        do {
            try store?.commit(GameplayTransaction(records: commits))
            stats.lockoutsSaved += owners.count
        } catch {
            log.error("instance.lockoutFailed", ["instance": .string(spec.id), "boss": .string(boss), "error": .string("\(error)")])
        }
        notify(.bossKilled(instance: spec.id, map: definition.map, boss: boss, owners: Set(owners).sorted()))
        log.info("instance.bossKilled", ["instance": .string(spec.id), "boss": .string(boss), "saved": .string(Set(owners).sorted().joined(separator: ","))])
    }

    private func updateMatch() {
        let state = world.instance
        if !state.started {
            let expected = Set(spec.teams.keys)
            let here = Set(players.values)
            if (!expected.isEmpty && expected.isSubset(of: here)) || (time - startedAt >= startGrace && !here.isEmpty) {
                world.startMatch()
                log.info("instance.matchStarted", ["instance": .string(spec.id), "players": .int(here.count)])
            }
            return
        }
        if state.result == nil, definition.kind == .battleground {
            // Forfeit: a team with nobody left.
            var present = [0, 0]
            for owner in players.values { if let t = everyone[owner], (1...2).contains(t) { present[t - 1] += 1 } }
            for t in 0..<2 {
                if present[t] == 0 {
                    let since = teamEmptySince[t] ?? time
                    teamEmptySince[t] = since
                    if time - since >= forfeitAfter, present[1 - t] > 0 { world.endMatch(winner: 2 - t, reason: "forfeit") }
                } else {
                    teamEmptySince[t] = nil
                }
            }
        }
        if let result = state.result, !matchReported {
            matchReported = true
            var teams: [[String]] = [[], []]
            for (owner, team) in everyone.sorted(by: { $0.key < $1.key }) where (1...2).contains(team) { teams[team - 1].append(owner) }
            let outcome = PvPMatchResult(map: definition.map, winner: result.winner, scores: state.intScores, teams: teams, duration: state.elapsed,
                                         reason: result.reason)
            // Honor (data: the map's rewards) for those still here.
            for (client, owner) in players {
                guard let avatar = server.avatars[client], let team = everyone[owner] else { continue }
                // Everyone gets up for the way home (arena deaths don't follow them out).
                world.modify(Health.self, for: avatar) { h in
                    h.dead = false
                    h.current = h.max
                }
                let honor = Float(result.winner == team ? definition.rewards.winHonor : definition.rewards.lossHonor)
                guard honor != 0 else { continue }
                if !world.has(Attributes.self, for: avatar) { world.add(Attributes(), to: avatar) }
                world.modifyAttributes(avatar) { $0.base["honor", default: 0] += honor }
            }
            notify(.matchEnded(instance: spec.id, result: outcome))
            matchEndAt = time + definition.endDelay
            log.info("instance.matchEnded", ["instance": .string(spec.id), "winner": .int(result.winner), "reason": .string(result.reason),
                                             "scores": .string(state.intScores.map(String.init).joined(separator: ":"))])
        }
        if let at = matchEndAt, time >= at {
            matchEndAt = nil
            for owner in players.values.sorted() { sendHome(owner, reason: "match over") }
        }
    }

    // MARK: Status

    public var owners: [String] { players.values.sorted() }

    public func status() -> InstanceStatus {
        let state = world.instance
        return InstanceStatus(id: spec.id, map: definition.map, kind: definition.kind, addresses: [], players: owners, emptySince: emptySince,
                              matchOver: state.result != nil, scores: definition.kind.isPvP ? state.intScores : nil)
    }

    /// Whether the host should close it now: empty for the map's `emptyTimeout`, or a finished match with nobody left.
    public func shouldClose(now: Double) -> Bool {
        guard players.isEmpty, let since = emptySince else { return false }
        if closing { return true }
        if definition.kind.isPvP, matchReported { return true }
        return now - since >= definition.emptyTimeout
    }
}
#endif
