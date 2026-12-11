import Engine
import Foundation

// The instances proof (ACRO_NEEDS 17 "done when"; docs/Server.md "Instances"), played by bots:
// `AcroBots instance-proof --world-service <url>` against a world service with the proof's world
// file (Scripts/instance-proof.sh: PostgreSQL, a zone server with the load-test world, a shared
// instance host, dedicated hosts for raids), or in process by AcroBotTests.
//
//  1. Four groups of five form; their leaders walk into the dungeon portal at once: four copies,
//     each group alone in its own (no other group's players or boss), one group's boss kill
//     doesn't touch the others'.
//  2. A raid group of five kills the raid boss: all five are saved. One of them joins a fresh
//     group, whose leader walks in: the fresh four get a new copy, the saved one is refused. The
//     saved group's copy closes when empty; walking in again makes it again with the boss dead.
//  3. Five solo players queue for the dungeon finder as tank, healer and three dps: one pop with
//     a ready check, everyone ready, everyone in one copy.
//  4. Two groups of two queue for 2v2 arena: a pop, a match, a winner, ratings moved (Elo).

@MainActor
public final class InstanceProof {
    public struct Group: Codable, Equatable, Sendable {
        public var label: String
        public var members: [String]
        public var instance: String?
        public var enterSeconds: Double?
        public var isolated: Bool?
        public var seenOthers: [String]?
        public var bossHealth: Float?
    }

    public struct Report: Codable, Equatable, Sendable {
        public var dungeonGroups: [Group] = []
        public var dungeonInstances = 0
        public var dungeonKillOnlyInOne: Bool?
        public var raidInstance: String?
        public var raidKillSeconds: Double?
        public var raidSaved: [String] = []
        public var raidSecondGroupInstance: String?
        public var raidLockedRefused: Bool?
        public var raidLockedMessage: String?
        public var raidReentryInstance: String?
        public var raidBossOnReentry: Int?
        public var finderPopSeconds: Double?
        public var finderEnterSeconds: Double?
        public var finderRoles: [String: String] = [:]
        public var finderInstance: String?
        public var arenaInstance: String?
        public var arenaWinner: Int?
        public var arenaRatings: [String: Double] = [:]
        public var arenaChanges: [String: Double] = [:]
        public var arenaHonor: Int?
        public var stages: [String: Double] = [:]
        public var failures: [String] = []
        public var passed = false
    }

    public static let botsNeeded = 38
    public let bots: [Bot]
    public var portals: [String: Vec3]
    /// Seconds to wait for the saved raid copy to close (its map's `emptyTimeout` and a margin).
    public var raidCloseWait: Double
    public private(set) var report = Report()
    public private(set) var finished = false
    public var log: (String) -> Void = { _ in }

    private struct Stage {
        var name: String
        var timeout: Double
        var start: (Double) -> Void
        var poll: (Double) -> Bool
    }
    private var stages: [Stage] = []
    private var index = 0
    private var stageStarted = 0.0
    private var started = false
    private var accepted: Set<String> = []
    private var marks: [String: Double] = [:]

    private var dungeonGroups: [[Bot]] { (0..<4).map { g in Array(bots[(g * 5)..<(g * 5 + 5)]) } }
    private var raidA: [Bot] { Array(bots[20..<25]) }
    private var raidB: [Bot] { Array(bots[25..<29]) }
    private var finder: [Bot] { Array(bots[29..<34]) }
    private var arenaTeams: [[Bot]] { [Array(bots[34..<36]), Array(bots[36..<38])] }
    /// The raid A member that later joins group B (not its leader).
    private var switcher: Bot { bots[24] }

    public init(bots: [Bot], portals: [String: Vec3] = InstanceProofContent.portals, raidCloseWait: Double = 70) {
        precondition(bots.count >= Self.botsNeeded, "the instance proof needs \(Self.botsNeeded) bots")
        self.bots = bots
        self.portals = portals
        self.raidCloseWait = raidCloseWait
        for bot in bots { bot.directive = .idle }
        stages = makeStages()
    }

    public var stageName: String { index < stages.count ? stages[index].name : "done" }

    /// One frame of the proof (after the bots' own updates).
    public func step(now: Double) {
        guard !finished else { return }
        if !started {
            started = true
            stageStarted = now
            stages[0].start(now)
        }
        let stage = stages[index]
        if stage.poll(now) {
            report.stages[stage.name] = ((now - stageStarted) * 100).rounded() / 100
            log("stage \(stage.name): done in \(String(format: "%.1f", now - stageStarted)) s")
            advance(now)
        } else if now - stageStarted > stage.timeout {
            report.failures.append("\(stage.name): timed out after \(Int(stage.timeout)) s")
            log("stage \(stage.name): TIMEOUT")
            report.stages[stage.name] = -1
            finish()
        }
    }

    private func advance(_ now: Double) {
        index += 1
        if index >= stages.count {
            finish()
            return
        }
        stageStarted = now
        stages[index].start(now)
    }

    private func finish() {
        finished = true
        for bot in bots { bot.directive = .idle }
        report.passed = report.failures.isEmpty
    }

    private func fail(_ text: String) {
        report.failures.append(text)
        log("FAIL: \(text)")
    }

    // MARK: Helpers

    private func invite(_ groups: [[Bot]]) {
        for group in groups {
            for member in group.dropFirst() { group[0].social?.request(.groupInvite, target: member.identity.name) }
        }
    }

    /// Accepts pending invites; true when every group has all its members.
    private func grouped(_ groups: [[Bot]]) -> Bool {
        for group in groups {
            for member in group.dropFirst() where member.social?.groupInvite != nil && !accepted.contains(member.identity.name) {
                accepted.insert(member.identity.name)
                member.social?.request(.groupAccept)
            }
        }
        return groups.allSatisfy { group in group.allSatisfy { $0.social?.group?.members.count == group.count } }
    }

    private func inInstance(_ group: [Bot]) -> String? {
        let ids = Set(group.map(\.currentInstance))
        guard ids.count == 1, let id = ids.first ?? nil, group.allSatisfy(\.isInInstance) else { return nil }
        return id
    }

    /// Whether the whole group is back outside; asks again (every 5 s) for anyone still inside
    /// (a leave request can come before the host's report says it arrived).
    private func home(_ group: [Bot], now: Double? = nil) -> Bool {
        if let now {
            for bot in group where bot.isInInstance {
                let key = "leave-\(bot.identity.name)"
                if let last = marks[key], now - last < 5 { continue }
                if marks[key] != nil { bot.social?.leaveInstance() }
                marks[key] = now
            }
        }
        let done = group.allSatisfy { $0.currentInstance == nil && $0.hasAvatar }
        if done { for bot in group { marks["leave-\(bot.identity.name)"] = nil } }
        return done
    }

    private func settle(_ seconds: Double, _ name: String, _ now: Double) -> Bool {
        let at = marks[name] ?? now
        marks[name] = at
        return now - at >= seconds
    }

    // MARK: Stages

    private func makeStages() -> [Stage] {
        var out: [Stage] = []
        out.append(Stage(name: "connect", timeout: 90, start: { _ in }, poll: { [unowned self] now in
            bots.allSatisfy { $0.hasAvatar && $0.social != nil } && settle(3, "connect", now)
        }))
        let allGroups = dungeonGroups + [raidA, raidB] + arenaTeams
        out.append(Stage(name: "groups", timeout: 60, start: { [unowned self] _ in invite(allGroups) }, poll: { [unowned self] _ in grouped(allGroups) }))

        // 1. Four groups into the same dungeon at once.
        out.append(Stage(name: "dungeon.enter", timeout: 60, start: { [unowned self] _ in
            for group in dungeonGroups { group[0].directive = .walk(portals["proofDungeon"]!) }
        }, poll: { [unowned self] now in
            for (g, group) in dungeonGroups.enumerated() {
                if group[0].isInInstance { group[0].directive = .idle }
                if report.dungeonGroups.count <= g {
                    report.dungeonGroups.append(Group(label: "group \(g + 1)", members: group.map(\.identity.name)))
                }
                if report.dungeonGroups[g].enterSeconds == nil, let id = inInstance(group) {
                    report.dungeonGroups[g].instance = id
                    report.dungeonGroups[g].enterSeconds = ((now - stageStarted) * 100).rounded() / 100
                }
            }
            return report.dungeonGroups.allSatisfy { $0.enterSeconds != nil }
        }))
        out.append(Stage(name: "dungeon.isolation", timeout: 30, start: { _ in }, poll: { [unowned self] now in
            guard settle(4, "isolation", now) else { return false }
            report.dungeonInstances = Set(report.dungeonGroups.compactMap(\.instance)).count
            if report.dungeonInstances != 4 { fail("4 groups got \(report.dungeonInstances) dungeon instances") }
            for (g, group) in dungeonGroups.enumerated() {
                let names = Set(group.map(\.identity.name))
                var others: Set<String> = []
                for bot in group { others.formUnion(bot.visiblePlayers().subtracting(names)) }
                let bosses = group[0].seen(named: InstanceProofContent.dungeonBoss)
                report.dungeonGroups[g].seenOthers = others.sorted()
                report.dungeonGroups[g].isolated = others.isEmpty && bosses.count == 1
                report.dungeonGroups[g].bossHealth = bosses.first?.health
                if !others.isEmpty { fail("group \(g + 1) sees players of other groups: \(others.sorted())") }
                if bosses.count != 1 { fail("group \(g + 1) sees \(bosses.count) dungeon bosses") }
            }
            return true
        }))
        out.append(Stage(name: "dungeon.kill", timeout: 90, start: { [unowned self] _ in
            for bot in dungeonGroups[0] { bot.directive = .attack(InstanceProofContent.dungeonBoss) }
        }, poll: { [unowned self] now in
            let boss = dungeonGroups[0][0].seen(named: InstanceProofContent.dungeonBoss)
            guard boss.isEmpty || boss.allSatisfy(\.dead) else { return false }
            guard settle(2, "dungeonKill", now) else { return false }
            for bot in dungeonGroups[0] { bot.directive = .idle }
            var untouched = true
            for group in dungeonGroups.dropFirst() {
                let b = group[0].seen(named: InstanceProofContent.dungeonBoss)
                if b.count != 1 || b[0].dead || (b[0].health ?? 0) < 450 { untouched = false }
            }
            report.dungeonKillOnlyInOne = untouched
            if !untouched { fail("a boss kill in group 1's dungeon showed in another copy") }
            return true
        }))
        out.append(Stage(name: "dungeon.leave", timeout: 60, start: { [unowned self] _ in
            for group in dungeonGroups { for bot in group { bot.social?.leaveInstance() } }
        }, poll: { [unowned self] now in dungeonGroups.map { home($0, now: now) }.allSatisfy { $0 } }))

        // 2. A raid kill, then the lockout.
        out.append(Stage(name: "raid.enter", timeout: 60, start: { [unowned self] _ in raidA[0].directive = .walk(portals["proofRaid"]!) }, poll: { [unowned self] _ in
            if raidA[0].isInInstance { raidA[0].directive = .idle }
            guard let id = inInstance(raidA) else { return false }
            report.raidInstance = id
            return true
        }))
        out.append(Stage(name: "raid.kill", timeout: 150, start: { [unowned self] _ in
            for bot in raidA { bot.directive = .attack(InstanceProofContent.raidBoss) }
        }, poll: { [unowned self] now in
            let saved = raidA.filter { bot in
                bot.instanceState.lockouts.contains { $0.map == "proofRaid" && $0.killed.contains("raidBoss") && $0.instance == report.raidInstance }
            }
            guard saved.count == raidA.count else { return false }
            report.raidKillSeconds = ((now - stageStarted) * 100).rounded() / 100
            report.raidSaved = saved.map(\.identity.name)
            for bot in raidA { bot.directive = .idle }
            return true
        }))
        out.append(Stage(name: "raid.leave", timeout: 60, start: { [unowned self] _ in for bot in raidA { bot.social?.leaveInstance() } },
                         poll: { [unowned self] now in home(raidA, now: now) }))
        out.append(Stage(name: "raid.switch", timeout: 60, start: { [unowned self] _ in
            switcher.social?.request(.groupLeave)
        }, poll: { [unowned self] now in
            if switcher.social?.group == nil, marks["invited"] == nil {
                marks["invited"] = now
                raidB[0].social?.request(.groupInvite, target: switcher.identity.name)
            }
            if switcher.social?.groupInvite != nil, !accepted.contains("switch") {
                accepted.insert("switch")
                switcher.social?.request(.groupAccept)
            }
            return raidB[0].social?.group?.members.count == raidB.count + 1
        }))
        out.append(Stage(name: "raid.lockout", timeout: 60, start: { [unowned self] _ in raidB[0].directive = .walk(portals["proofRaid"]!) }, poll: { [unowned self] now in
            if raidB[0].isInInstance { raidB[0].directive = .idle }
            guard let id = inInstance(raidB) else { return false }
            guard settle(6, "lockout", now) else { return false }
            report.raidSecondGroupInstance = id
            report.raidLockedRefused = switcher.currentInstance == nil
            report.raidLockedMessage = switcher.social?.chat.last { $0.text.contains("saved to") }?.text
            if id == report.raidInstance { fail("the fresh raid group got the saved copy") }
            if switcher.currentInstance != nil { fail("the saved player went into another raid copy (\(switcher.currentInstance!))") }
            return true
        }))
        out.append(Stage(name: "raid.close", timeout: raidCloseWait + 30, start: { [unowned self] _ in
            for bot in raidB { bot.social?.leaveInstance() }
        }, poll: { [unowned self] now in home(raidB, now: now) && settle(raidCloseWait, "raidClose", now) }))
        let raidARest = Array(bots[20..<24])
        out.append(Stage(name: "raid.reenter", timeout: 60, start: { _ in raidARest[0].directive = .walk(self.portals["proofRaid"]!) }, poll: { [unowned self] now in
            if raidARest[0].isInInstance { raidARest[0].directive = .idle }
            guard let id = inInstance(raidARest) else { return false }
            guard settle(4, "reenter", now) else { return false }
            report.raidReentryInstance = id
            report.raidBossOnReentry = raidARest[0].seen(named: InstanceProofContent.raidBoss).filter { !$0.dead }.count
            if id != report.raidInstance { fail("the saved group got \(id), not its saved \(report.raidInstance ?? "?")") }
            if report.raidBossOnReentry != 0 { fail("the raid boss is alive again in the saved copy") }
            return true
        }))
        out.append(Stage(name: "raid.out", timeout: 60, start: { _ in for bot in raidARest { bot.social?.leaveInstance() } },
                         poll: { [unowned self] now in home(raidARest, now: now) }))

        // 3. The dungeon finder.
        let roles: [InstanceRole] = [.tank, .healer, .dps, .dps, .dps]
        out.append(Stage(name: "finder", timeout: 90, start: { [unowned self] _ in
            for (bot, role) in zip(finder, roles) { bot.social?.joinQueue("dungeon", roles: role) }
        }, poll: { [unowned self] now in
            if report.finderPopSeconds == nil, finder.allSatisfy({ $0.instanceState.proposal != nil || $0.instanceState.transfers > 0 }) {
                report.finderPopSeconds = ((now - stageStarted) * 100).rounded() / 100
                for bot in finder {
                    if let p = bot.instanceState.proposal { report.finderRoles[bot.identity.name] = InstanceRole(rawValue: p.role).names.joined(separator: "+") }
                }
            }
            guard let id = inInstance(finder) else { return false }
            report.finderInstance = id
            report.finderEnterSeconds = ((now - stageStarted) * 100).rounded() / 100
            let picked = report.finderRoles.values.sorted()
            if picked != ["dps", "dps", "dps", "healer", "tank"] { fail("finder roles \(report.finderRoles)") }
            return true
        }))
        out.append(Stage(name: "finder.leave", timeout: 60, start: { [unowned self] _ in for bot in finder { bot.social?.leaveInstance() } },
                         poll: { [unowned self] now in home(finder, now: now) }))

        // 4. 2v2 arena.
        let arena = arenaTeams.flatMap { $0 }
        out.append(Stage(name: "arena.pop", timeout: 90, start: { [unowned self] _ in
            arenaTeams[0][0].social?.joinQueue("arena:2")
            arenaTeams[1][0].social?.joinQueue("arena:2")
        }, poll: { [unowned self] _ in
            guard let id = inInstance(arena) else { return false }
            report.arenaInstance = id
            // Team 1 (from the tickets) fights team 2.
            let team: (Bot) -> Int = { $0.instanceState.lastTicket?.team ?? 0 }
            let enemies = arena.filter { team($0) == 2 }.map(\.identity.name)
            for bot in arena { bot.directive = team(bot) == 1 ? .attackAny(enemies) : .idle }
            return true
        }))
        out.append(Stage(name: "arena.match", timeout: 120, start: { _ in }, poll: { [unowned self] _ in
            guard arena.allSatisfy({ $0.instanceState.lastMatch != nil && $0.instanceState.ratings["2"] != nil }) else { return false }
            report.arenaWinner = arena[0].instanceState.lastMatch?.winner
            for bot in arena { report.arenaRatings[bot.identity.name] = bot.instanceState.ratings["2"]?.rating }
            for bot in arena { bot.directive = .idle }
            return true
        }))
        out.append(Stage(name: "arena.home", timeout: 60, start: { _ in }, poll: { [unowned self] _ in
            guard home(arena) else { return false }
            let values = report.arenaRatings.values.sorted()
            if values.count != 4 || values[0] >= PvPRating.start || values[3] <= PvPRating.start { fail("arena ratings didn't move: \(report.arenaRatings)") }
            for (name, r) in report.arenaRatings { report.arenaChanges[name] = r - PvPRating.start }
            return true
        }))
        return out
    }
}
