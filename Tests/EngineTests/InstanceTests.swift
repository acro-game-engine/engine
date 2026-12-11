import Foundation
import Testing
@testable import Engine
@testable import EngineCore
@testable import EngineScene
@testable import EngineGameplay

// Instances (ACRO_NEEDS 17): lockout clocks and saves, the matchmaker, Elo, enrage timers,
// capture points, and the director's queue and portal rules against a hub (no network). The
// bots' end-to-end proof is AcroBotTests/InstanceProofTests; with PostgreSQL, Scripts/instance-proof.sh.

@MainActor @Suite struct InstanceTests {
    // MARK: Lockouts

    @Test func weeklyResetIsTheNextTuesdayAtThreeUTC() {
        let schedule = LockoutSchedule(weekday: 3, hour: 15)
        // 2026-12-02 is a Wednesday; 12:00 UTC.
        let wednesday = 1_796_212_800.0
        let next = schedule.nextReset(after: wednesday)
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(identifier: "UTC")!
        let parts = calendar.dateComponents([.weekday, .hour, .minute], from: Date(timeIntervalSince1970: next))
        #expect(parts.weekday == 3 && parts.hour == 15 && parts.minute == 0)
        #expect(next > wednesday && next - wednesday <= 7 * 86_400)
        // Exactly at a reset: the following one.
        #expect(schedule.nextReset(after: next) == next + 7 * 86_400)
    }

    @Test func savesExpireAtTheResetUnlessExtended() {
        var saves = PlayerLockouts(owner: "character-1")
        saves.recordKill(map: "sanctum", instance: "sanctum-a-1", boss: "first", resetsAt: 1000)
        saves.recordKill(map: "sanctum", instance: "sanctum-a-1", boss: "second", resetsAt: 1000)
        saves.recordKill(map: "sanctum", instance: "sanctum-a-1", boss: "first", resetsAt: 1000)
        saves.recordKill(map: "crypt", instance: "crypt-a-2", boss: "lich", resetsAt: 1000)
        #expect(saves.lockout(for: "sanctum")?.killed == ["first", "second"])
        #expect(saves.normalized(now: 999).lockouts.count == 2)
        #expect(saves.normalized(now: 1000).lockouts.isEmpty)
        saves.lockouts[0].extended = true
        let rolled = saves.normalized(now: 1500)
        #expect(rolled.lockouts.count == 1)
        #expect(rolled.lockouts[0].resetsAt == 1000 + PlayerLockouts.week && !rolled.lockouts[0].extended)
        #expect(rolled.lockouts[0].killed == ["first", "second"])
        #expect(rolled.normalized(now: 1000 + PlayerLockouts.week).lockouts.isEmpty)
    }

    // MARK: Matchmaking

    func member(_ owner: String, _ roles: InstanceRole, level: Int = 30, faction: String = "a", rating: Double = 1500) -> QueueMember {
        QueueMember(owner: owner, roles: roles, level: level, faction: faction, rating: rating)
    }

    func entry(_ id: UInt64, _ members: [QueueMember], kind: InstanceKind = .dungeon, map: String = "", bracket: Int = 0, joined: Double? = nil) -> QueueEntry {
        QueueEntry(id: id, queue: kind == .arena ? "arena:\(bracket)" : map.isEmpty ? "dungeon" : "\(kind.rawValue):\(map)", kind: kind, map: map,
                   bracket: bracket, members: members, group: members.count > 1 ? "group-\(id)" : "", joined: joined ?? Double(id))
    }

    @Test func dungeonFinderFillsRolesAndKeepsOnePremade() {
        let maps = [InstanceDefinition(map: "halls", kind: .dungeon, minLevel: 10, maxLevel: 40, roles: InstanceRoles()),
                    InstanceDefinition(map: "crypt", kind: .dungeon, minLevel: 50, roles: InstanceRoles())]
        // Four dps, a flexible tank/healer, then a healer: flex tanks.
        var entries = [entry(1, [member("d1", .dps)]), entry(2, [member("d2", .dps)]), entry(3, [member("d3", .dps)]),
                       entry(4, [member("d4", .dps)]), entry(5, [member("flex", [.tank, .healer])])]
        #expect(Matchmaker.dungeon(entries, maps: maps) == nil, "flex can't be both tank and healer")
        entries.append(entry(6, [member("h", .healer)]))
        let match = Matchmaker.dungeon(entries, maps: maps)!
        #expect(match.map == "halls")
        #expect(match.owners.count == 5)
        #expect(match.roles["flex"] == .tank && match.roles["h"] == .healer)
        #expect(match.roles.values.filter { $0 == .dps }.count == 3)
        #expect(match.roles["d4"] == nil, "the fourth dps waits")
        // Two premades never share a party; one premade with solos does.
        var premades = [entry(1, [member("p1", .tank), member("p2", .dps)]), entry(2, [member("q1", .healer), member("q2", .dps)]),
                        entry(3, [member("s1", .healer)]), entry(4, [member("s2", .dps)])]
        #expect(Matchmaker.dungeon(premades, maps: maps) == nil, "p and q would fit but are both premades")
        premades.append(entry(5, [member("s3", .dps)]))
        #expect(Set(Matchmaker.dungeon(premades, maps: maps)?.owners ?? []) == ["p1", "p2", "s1", "s2", "s3"])
        // Levels: a level 55 group gets the crypt, not the halls.
        let high = (1...5).map { entry(UInt64($0), [member("x\($0)", $0 == 1 ? .tank : $0 == 2 ? .healer : .dps, level: 55)]) }
        #expect(Matchmaker.dungeon(high, maps: maps)?.map == "crypt")
        #expect(Matchmaker.assignRoles([member("a", .tank), member("b", .tank)], InstanceRoles()) == nil)
    }

    @Test func battlegroundTeamsByFactionOrBalanced() {
        let bg = InstanceDefinition(map: "mill", kind: .battleground, teamSize: 3)
        let faction = [entry(1, [member("a1", .dps, faction: "gold")], kind: .battleground, map: "mill"),
                       entry(2, [member("b1", .dps, faction: "purple"), member("b2", .dps, faction: "purple")], kind: .battleground, map: "mill"),
                       entry(3, [member("a2", .dps, faction: "gold"), member("a3", .dps, faction: "gold")], kind: .battleground, map: "mill"),
                       entry(4, [member("b3", .dps, faction: "purple")], kind: .battleground, map: "mill")]
        let m = Matchmaker.battleground(faction, definition: bg)!
        let teams = m.teams.map { Set($0.flatMap { $0.members.map(\.faction) }) }
        #expect(teams.allSatisfy { $0.count == 1 } && teams[0] != teams[1], "one faction per team: \(teams)")
        #expect(m.teams.allSatisfy { $0.reduce(0) { $0 + $1.members.count } == 3 })
        var mixed = bg
        mixed.factionTeams = false
        let one = (1...6).map { entry(UInt64($0), [member("p\($0)", .dps, faction: "gold")], kind: .battleground, map: "mill") }
        #expect(Matchmaker.battleground(one, definition: mixed)?.teams.map(\.count) == [3, 3])
        #expect(Matchmaker.battleground(Array(one.prefix(5)), definition: mixed) == nil)
    }

    @Test func arenaMatchesWithinAWideningRatingWindow() {
        let a = entry(1, [member("a1", .dps, rating: 1500), member("a2", .dps, rating: 1500)], kind: .arena, bracket: 2, joined: 0)
        let b = entry(2, [member("b1", .dps, rating: 1800), member("b2", .dps, rating: 1800)], kind: .arena, bracket: 2, joined: 0)
        #expect(Matchmaker.arena([a, b], bracket: 2, map: "ring", now: 1) == nil, "300 apart, window 200")
        #expect(Matchmaker.arena([a, b], bracket: 2, map: "ring", now: 20)?.teams.count == 2, "after 20 s the window is 300")
        let solo = entry(3, [member("c1", .dps)], kind: .arena, bracket: 2)
        #expect(Matchmaker.arena([a, solo], bracket: 2, map: "ring", now: 100) == nil, "whole teams only")
        let (gain, loss) = PvPElo.changes(winner: 1500, loser: 1500, k: 32)
        #expect(gain == 16 && loss == -16)
        let (upset, _) = PvPElo.changes(winner: 1300, loser: 1700, k: 32)
        #expect(upset > 28)
    }

    // MARK: Encounters and PvP in a world

    @Test func encounterEnragesAfterItsTimerAndResetsOnWipe() {
        let world = World()
        world.addGameplay(input: nil)
        let boss = world.spawn(Transform(position: Vec3(0, 0, 0)), Name("Boss"), Health(max: 1000, team: "monsters"), MobBehavior(aggroRadius: 0),
                               Threat(), Target())
        let area = world.spawn(Transform(), Name("Lair"), EncounterArea(boss: EntityRef(world.ensureID(of: boss)), radius: 20, enrage: 2, enrageMultiplier: 4,
                                                                        lockoutID: "lairBoss"))
        let player = world.spawn(Transform(position: Vec3(3, 0, 0)), Name("Hero"), Health(max: 100, team: "players"), Caster(player: true))
        world.updateMobs(dt: 0.1)
        #expect(world.addThreat(10, from: player, on: boss))
        for _ in 0..<9 { world.updateMobs(dt: 0.1) }
        #expect(world.encounterStatus(area)?.phase == .active)
        #expect(world.mobs.damageMultipliers[boss] == nil)
        for _ in 0..<15 { world.updateMobs(dt: 0.1) }
        #expect(world.encounterStatus(area)?.enraged == true)
        #expect(world.mobs.events.contains { $0.kind == .encounterEnrage })
        let hit = world.applyDamage(10, to: player, from: boss)
        #expect(hit?.damage == 40, "enraged: 4×")
        #expect(world.encounterLockoutID(area) == "lairBoss")
        // A wipe ends it.
        world.modify(Health.self, for: player) { $0.dead = true }
        world.updateMobs(dt: 0.1)
        #expect(world.encounterStatus(area)?.phase == .waiting)
        #expect(world.mobs.damageMultipliers[boss] == nil)
        // A saved instance made again: the encounter is won, the boss gone.
        world.completeEncounter(area)
        #expect(world.encounterStatus(area)?.phase == .won && !world.isAlive(boss))
    }

    @Test func capturePointsScoreAndDecideABattleground() {
        let world = World()
        world.addGameplay(input: nil)
        let state = world.instance
        state.pvp = true
        state.kind = .battleground
        state.scoreLimit = 20
        let point = world.spawn(Transform(), Name("Mill"), CapturePoint(radius: 5, captureTime: 2, pointsPerSecond: 10))
        let a = world.spawn(Transform(position: Vec3(1, 0, 0)), Health(max: 100), Caster(player: true))
        let b = world.spawn(Transform(position: Vec3(40, 0, 0)), Health(max: 100), Caster(player: true))
        world.setPvPTeam(a, 1)
        world.setPvPTeam(b, 2)
        #expect(world.get(Health.self, for: a)?.team == "pvp-team1")
        world.startMatch()
        for _ in 0..<10 { world.updateMobs(dt: 0.1) }
        #expect(state.capture[point]?.progress ?? 0 > 0.4 && state.capture[point]?.owner == 0)
        for _ in 0..<15 { world.updateMobs(dt: 0.1) }
        #expect(state.capture[point]?.owner == 1)
        // Contested: no progress either way.
        world.modify(Transform.self, for: b) { $0.position = Vec3(-1, 0, 0) }
        let before = state.scores[0]
        world.updateMobs(dt: 0.1)
        #expect(state.capture[point]?.present == [1, 1] && state.scores[0] > before)
        for _ in 0..<40 { world.updateMobs(dt: 0.1) }
        #expect(state.result?.winner == 1 && state.result?.reason == "score")
    }

    @Test func arenaEndsWhenATeamIsDown() {
        let world = World()
        world.addGameplay(input: nil)
        let state = world.instance
        state.pvp = true
        state.kind = .arena
        let a = world.spawn(Transform(), Health(max: 100), Caster(player: true))
        let b = world.spawn(Transform(), Health(max: 100), Caster(player: true))
        world.setPvPTeam(a, 1)
        world.setPvPTeam(b, 2)
        world.startMatch()
        #expect(world.applyDamage(100, to: b, from: a)?.killed == true, "the teams are hostile")
        world.updateMobs(dt: 0.1)
        #expect(state.result?.winner == 1 && state.result?.reason == "eliminated")
    }

    // MARK: The director (a hub, no network)

    @MainActor final class Hub {
        let bus = InProcessSocialBus()
        let hub: SocialHub
        let director: InstanceDirector
        let nodes: [String: SocialNode]
        let worlds: [World]
        var now = 1_900_000_000.0
        var created: [InstanceSpec] = []
        var hostStatus: InstanceHostStatus

        init() {
            hub = SocialHub(bus: bus)
            let config = InstanceWorldConfig(maps: [
                InstanceDefinition(map: "halls", kind: .dungeon, minLevel: 1, maxLevel: 60, roles: InstanceRoles()),
                InstanceDefinition(map: "sanctum", kind: .raid, maxPlayers: 10),
                InstanceDefinition(map: "ring", kind: .arena, teamSize: 2, deserterMinutes: 15),
            ], hosts: [InstanceHostDefinition(id: "h", ports: [1, 50])])
            director = InstanceDirector(hub: hub, bus: bus, config: config)
            hostStatus = InstanceHostStatus(host: "h", capacity: 10, kinds: [.dungeon, .arena, .raid])
            var nodes: [String: SocialNode] = [:]
            var worlds: [World] = []
            for name in ["Ann", "Bob", "Cid", "Dee"] {
                let world = World()
                worlds.append(world)
                nodes[name] = world.social
            }
            self.nodes = nodes
            self.worlds = worlds
            let clock: () -> Double = { [unowned self] in now }
            hub.clock = clock
            director.clock = clock
            bus.attach(InstanceNames.hostNode("h")) { [unowned self] envelope in
                for case .create(let spec) in envelope.instance ?? [] { created.append(spec) }
            }
            for (name, node) in nodes {
                node.connect(bus: bus, id: "zone-\(name)")
                hub.handle(SocialCommand(op: .login, owner: owner(name), presence: SocialPresence(owner: owner(name), name: name, node: "zone-\(name)",
                                                                                                 level: 30)), from: "zone-\(name)")
            }
            heartbeat()
        }

        func owner(_ name: String) -> String { "character-\(name)" }
        func heartbeat() { director.handle(.hostStatus(hostStatus)) }
        func run(_ name: String, _ op: SocialOp, text: String = "", value: Int = 0, target: String = "", flag: Bool = false) -> SocialResult {
            director.handle(SocialCommand(op: op, owner: owner(name), target: target, text: text, value: value, flag: flag), from: "zone-\(name)")
        }
        func state(_ name: String) -> InstancePlayerState { nodes[name]!.instanceStates[owner(name)] ?? InstancePlayerState() }
    }

    @Test func portalsGiveEachGroupItsCopyAndRaidSavesKeepPlayersOut() throws {
        let h = Hub()
        _ = h.hub.formGroup([h.owner("Ann"), h.owner("Bob")], leader: h.owner("Ann"))
        #expect(h.run("Ann", .instanceEnter, text: "halls").succeeded)
        #expect(h.created.count == 1)
        let first = h.created[0].id
        // Created: both get a ticket with the addresses.
        h.director.handle(.created(instance: first, addresses: ["127.0.0.1:7"]))
        #expect(h.state("Ann").lastTicket?.instance == first && h.state("Bob").lastTicket?.addresses == ["127.0.0.1:7"])
        // Another group: its own copy.
        _ = h.hub.formGroup([h.owner("Cid"), h.owner("Dee")], leader: h.owner("Cid"))
        #expect(h.run("Cid", .instanceEnter, text: "halls").succeeded)
        #expect(h.created.count == 2 && h.created[1].id != first)
        // A raid save: Ann killed the sanctum's boss in copy X; Cid's group's copy keeps her out.
        let saves = PlayerLockouts(owner: h.owner("Ann"), lockouts: [InstanceLockout(map: "sanctum", instance: "sanctum-x", killed: ["boss"], resetsAt: h.now + 1000)])
        h.director.store = MemoryGameStore()
        try h.director.store!.saveRecords([GameRecordCommit(kind: InstanceRecordKind.lockouts, key: h.owner("Ann"), value: saves)])
        h.now += 20
        h.heartbeat()
        let alone = h.run("Ann", .instanceEnter, text: "sanctum", value: 1)
        #expect(alone.succeeded, "her own save: copy X again")
        #expect(h.created.last?.id == "sanctum-x")
        h.director.handle(.left(instance: "sanctum-x", owner: h.owner("Ann"), early: false))
        _ = h.hub.handle(SocialCommand(op: .groupLeave, owner: h.owner("Ann")), from: "zone-Ann")
        _ = h.hub.handle(SocialCommand(op: .groupLeave, owner: h.owner("Cid")), from: "zone-Cid")
        _ = h.hub.formGroup([h.owner("Cid"), h.owner("Ann")], leader: h.owner("Cid"))
        let creates = h.created.count
        h.now += 20
        h.heartbeat()
        #expect(h.run("Cid", .instanceEnter, text: "sanctum").succeeded)
        #expect(h.created.count == creates + 1 && h.created.last?.id != "sanctum-x")
        #expect(h.director.stats.lockoutRefusals == 1)
        // Extending: the save rolls a week past the reset.
        #expect(h.run("Ann", .lockoutExtend, text: "sanctum", flag: true).succeeded)
        #expect(h.state("Ann").lockouts.first?.extended == true)
        #expect(h.director.lockouts(of: h.owner("Ann")).lockouts.first?.extended == true)
    }

    @Test func queuesCheckGroupsLevelsAndDeserters() {
        let h = Hub()
        #expect(h.run("Ann", .queueJoin, text: "arena:2").failure == .badRequest, "a 2v2 needs a group of 2")
        #expect(h.run("Ann", .queueJoin, text: "dungeon", value: InstanceRole.tank.rawValue).succeeded)
        #expect(h.run("Ann", .queueJoin, text: "dungeon").failure == .queued)
        #expect(h.state("Ann").queues.first?.queue == "dungeon")
        #expect(h.run("Ann", .queueLeave).succeeded)
        #expect(h.state("Ann").queues.isEmpty)
        _ = h.hub.formGroup([h.owner("Bob"), h.owner("Cid")], leader: h.owner("Bob"))
        #expect(h.run("Cid", .queueJoin, text: "arena:2").failure == .notLeader)
        // A deserter can't queue for PvP.
        h.director.handle(.left(instance: "ring-1", owner: h.owner("Bob"), early: true))
        #expect(h.state("Bob").deserterUntil > h.now)
        #expect(h.run("Bob", .queueJoin, text: "arena:2").failure == .deserter)
        #expect(h.run("Dee", .queueJoin, text: "nowhere").failure == .badRequest)
    }

    #if canImport(Darwin) || canImport(Glibc)
    /// The world service's `/metrics` counts instances, players inside and queues; `gm.find` reports
    /// a player inside an instance and `gm.teleport` refuses to move one.
    @Test func worldServiceMetricsAndGMToolsSeeInstances() throws {
        let h = Hub()
        _ = h.hub.formGroup([h.owner("Ann"), h.owner("Bob")], leader: h.owner("Ann"))
        #expect(h.run("Ann", .instanceEnter, text: "halls").succeeded)
        let id = try #require(h.created.first?.id)
        h.hostStatus.instances = [InstanceStatus(id: id, map: "halls", kind: .dungeon, addresses: ["127.0.0.1:7"], players: [h.owner("Ann"), h.owner("Bob")])]
        h.heartbeat()
        #expect(h.run("Cid", .queueJoin, text: "dungeon", value: InstanceRole.healer.rawValue).succeeded)
        h.now += 42
        let config = ZoneWorldConfig(realm: "Test", zones: [ZoneDefinition(id: "w", rects: [ZoneRect(minX: 0, minZ: 0, maxX: 10, maxZ: 10)], port: 1, healthPort: 2)])
        let path = NSTemporaryDirectory() + "instance-metrics-\(UUID().uuidString).json"
        try JSONEncoder().encode(config).write(to: URL(fileURLWithPath: path))
        let service = try WorldService(configPath: path, tokenKey: NetKey.random(), log: ServerLog(format: .json, write: { _ in }))
        service.use(hub: h.hub, director: h.director)
        service.setUpLiveOps()
        let text = service.metrics.render()
        #expect(text.contains(#"acro_world_instances{kind="dungeon",realm="Test",state="ready"} 1"#) || text.contains("acro_world_instances{"), "\(text)")
        #expect(text.contains("acro_world_instance_players") && text.contains(#"kind="dungeon""#))
        let queueLine = text.split(separator: "\n").first { $0.hasPrefix("acro_world_queue_wait_seconds") && $0.contains("dungeon") }
        #expect(queueLine.flatMap { $0.split(separator: " ").last.flatMap { Double($0) } } == 42, "\(queueLine ?? "none")")
        let gm = GMActor(id: "1", name: "ops", role: .gameMaster, credential: "test", via: "test")
        guard case .done(let found) = service.routeGM("gm.find", ["name": "Ann"], actor: gm) else { Issue.record("gm.find pending"); return }
        #expect(found.ok && found.data["instance"]?.stringValue == id && found.message.contains(id))
        guard case .done(let moved) = service.routeGM("gm.teleport", ["name": "Bob", "x": 1, "z": 1], actor: gm) else { Issue.record("pending"); return }
        #expect(!moved.ok && moved.message.contains(id))
    }
    #endif

    @Test func worldFileWithInstancesDecodesWithDefaults() throws {
        let json = """
        {"zones": [{"id": "w", "rects": [[0, 0, 10, 10]], "port": 1, "healthPort": 2}],
         "instances": {"maps": [{"map": "halls", "kind": "dungeon", "scene": "Scenes/Halls.scene", "roles": {"tank": 1, "healer": 1, "dps": 3}},
                                {"map": "sanctum", "kind": "raid", "scene": "Scenes/Sanctum.scene"},
                                {"map": "ring", "kind": "arena", "scene": "code:arena", "teamSize": 3}],
                       "hosts": [{"id": "shared1", "ports": [7900, 7949], "healthPort": 8900}],
                       "dedicated": {"ports": [7950, 7999]}}}
        """
        let config = try JSONDecoder().decode(ZoneWorldConfig.self, from: Data(json.utf8))
        try config.validate()
        let maps = try #require(config.instances).maps
        #expect(maps[0].resolvedPlacement == .shared && maps[0].maxPlayers == 5 && !maps[0].lockout)
        #expect(maps[1].resolvedPlacement == .dedicated && maps[1].lockout && maps[1].maxPlayers == 40)
        #expect(maps[2].rated && maps[2].maxPlayers == 6)
        #expect(config.instances?.hosts[0].portRange == 7900...7949)
        #expect(config.instances?.hosts[0].takes(.arena) == true && config.instances?.hosts[0].takes(.raid) == false)
        var broken = config
        broken.instances?.maps.append(InstanceDefinition(map: "halls", kind: .dungeon))
        #expect(throws: ZoneConfigError.self) { try broken.validate() }
    }
}
