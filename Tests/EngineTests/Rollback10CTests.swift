// Rollback netcode (Roadmap 10C): deterministic fixed-step mode, rollback snapshots with physics,
// peer-to-peer sessions over a LoopbackNetwork with simulated latency and loss (and UDP on
// 127.0.0.1), the desync checker and the sync test. See docs/Networking.md, "Rollback netcode".
import Foundation
import Testing
@testable import Engine
@testable import EngineCore
@testable import EngineScene
@testable import EnginePhysics
@testable import EngineNet

/// A fighter of the test game: health, an attack cooldown, hits landed.
struct Rollback10CFighter: Component, Equatable {
    static let componentName = "Rollback10CFighter"
    var player: Int
    var health = 100
    var cooldown = 0
    var hits = 0
}

/// A projectile a fighter throws (spawned and despawned by the simulation).
struct Rollback10CShot: Component, Equatable {
    static let componentName = "Rollback10CShot"
    var owner: Int
    var life = 40
}

@MainActor @Suite struct Rollback10CTests {
    /// A small brawler on 3D physics: two to four fighters (dynamic spheres) moved by their stick,
    /// button 0 hits a fighter in reach (damage from `world.random`), button 1 throws a shot (an
    /// entity that lives 40 ticks), and a pile of crates to push around.
    @MainActor final class Game {
        let world = World()
        let physics = PhysicsWorld()
        var fighters: [Entity] = []
        /// The inputs each tick was last simulated with (resimulations overwrite), by tick.
        var inputsByTick: [Int: [PadInput]] = [:]
        /// Inputs for `advanceTick` without a session (replays).
        var replayInputs: [Int: [PadInput]] = [:]
        var input: (Int) -> PadInput = { _ in PadInput() }
        /// Extra per-tick work (injected nondeterminism).
        var extra: ((World) -> Void)?

        init(players: Int = 2, crates: Int = 6) {
            physics.jobs = JobSystem(threadCount: 1)
            world.addPhysics(physics)
            world.spawn(Transform(position: Vec3(0, -0.5, 0)), Collider(.box(Vec3(12, 0.5, 12))))
            for i in 0..<players {
                let angle = Float(i) / Float(players) * 2 * .pi
                fighters.append(world.spawn(Transform(position: Vec3(cos(angle) * 0.7, 0.5, sin(angle) * 0.7)), Collider(.sphere(radius: 0.5)),
                                            RigidBody(.dynamic), Rollback10CFighter(player: i)))
            }
            for i in 0..<crates {
                world.spawn(Transform(position: Vec3(Float(i % 3) - 1, 0.4 + Float(i / 3) * 0.8, 2.5)), Collider(.box(Vec3(0.35, 0.35, 0.35))),
                            RigidBody(.dynamic))
            }
            world.addSystem("rollback10c.fighters", stage: .fixedUpdate, before: "physics") { [unowned self] world in
                self.step(world)
            }
        }

        func step(_ world: World) {
            let tick = world.currentTick
            let inputs = fighters.indices.map { input($0) }
            inputsByTick[tick] = inputs
            var spawnShots: [(Int, Vec3)] = []
            for (i, entity) in fighters.enumerated() {
                let pad = inputs[i]
                guard var fighter = world.get(Rollback10CFighter.self, for: entity), let position = world.get(Transform.self, for: entity)?.position else { continue }
                world.modify(RigidBody.self, for: entity) { body in
                    body.linearVelocity = Vec3(pad.stick.x * 4, body.linearVelocity.y, -pad.stick.y * 4)
                }
                if fighter.cooldown > 0 { fighter.cooldown -= 1 }
                if pad.isPressed(0), fighter.cooldown == 0 {
                    fighter.cooldown = 20
                    for (j, other) in fighters.enumerated() where j != i {
                        guard let p = world.get(Transform.self, for: other)?.position, length(p - position) < 1.6 else { continue }
                        let damage = world.random.nextInt(in: 5...12)
                        world.modify(Rollback10CFighter.self, for: other) { $0.health -= damage }
                        world.modify(RigidBody.self, for: other) { $0.linearVelocity = $0.linearVelocity + normalize(p - position) * 3 }
                        fighter.hits += 1
                        world.emitEffect("hit", entity: other, position: p, value: Float(damage))
                    }
                }
                if pad.isPressed(1), fighter.cooldown == 0 {
                    fighter.cooldown = 30
                    spawnShots.append((i, position))
                }
                world.add(fighter, to: entity)
            }
            for (owner, position) in spawnShots {
                world.spawn(Transform(position: position + Vec3(0, 1, 0)), Rollback10CShot(owner: owner))
            }
            var expired: [Entity] = []
            world.queryMutating(Rollback10CShot.self, Transform.self) { entity, shot, transform in
                shot.life -= 1
                transform.position.y += 0.05
                if shot.life <= 0 { expired.append(entity) }
            }
            for entity in expired { world.despawn(entity) }
            extra?(world)
        }

        /// Plays `replayInputs` without a session: deterministic mode, one tick per input set.
        func replay(ticks: Int, seed: UInt64) {
            world.enterDeterministicMode(seed: seed)
            input = { [unowned self] player in replayInputs[world.currentTick]?[player] ?? PadInput() }
            for _ in 0..<ticks { world.advanceTick() }
        }
    }

    /// A scripted player: a new stick direction and buttons every few ticks, from a seed.
    static func scripted(_ seed: UInt64, frame: Int) -> PadInput {
        var random = DeterministicRandom(seed: seed &* 7919 &+ UInt64(frame / 9))
        let angle = random.nextFloat() * 2 * .pi
        return PadInput(stick: Vec2(cos(angle), sin(angle)) * random.nextFloat(), pressed: random.chance(0.3) ? [Int(random.nextInt(in: 0...1))] : [])
    }

    /// Peers of one match over a loopback network, stepped together frame by frame.
    @MainActor final class Match {
        let network: LoopbackNetwork
        var games: [Game] = []
        var sessions: [RollbackSession<PadInput>] = []
        var frame = 0

        init(players: Int, conditions: LinkConditions, settings: RollbackSettings, configure: ((Int, Game) -> Void)? = nil) {
            network = LoopbackNetwork(conditions: conditions, seed: 10)
            let endpoints = (0..<players).map { _ in network.makeEndpoint() }
            for i in 0..<players {
                let game = Game(players: players)
                configure?(i, game)
                let roster: [RollbackPlayer] = (0..<players).map { $0 == i ? .local : .remote(endpoints[$0].id) }
                let session = RollbackSession<PadInput>(world: game.world, players: roster, transport: endpoints[i], settings: settings)
                game.input = { [unowned session] player in session.input(of: player) }
                games.append(game)
                sessions.append(session)
            }
        }

        func step(frames: Int, dt: Double = 1.0 / 60) {
            for _ in 0..<frames {
                network.now += dt
                for (i, session) in sessions.enumerated() {
                    session.setLocalInput(Rollback10CTests.scripted(UInt64(i + 1), frame: frame))
                    session.update(dt: dt)
                    games[i].world.update(dt: dt)
                }
                frame += 1
            }
        }
    }

    // MARK: Deterministic mode

    @Test func deterministicReplay10CIsBitIdenticalAndFrameRateFree() {
        var script: [Int: [PadInput]] = [:]
        for tick in 1...240 { script[tick] = [Self.scripted(1, frame: tick), Self.scripted(2, frame: tick)] }
        let a = Game(), b = Game(), c = Game()
        for game in [a, b, c] {
            game.replayInputs = script
            game.world.enterDeterministicMode(seed: 99)
            game.input = { [unowned game] player in game.replayInputs[game.world.currentTick]?[player] ?? PadInput() }
        }
        var frameDts: DeterministicRandom = DeterministicRandom(seed: 3)
        for tick in 1...240 {
            a.world.advanceTick()
            b.world.advanceTick()
            c.world.advanceTick()
            // c also runs presentation frames of random lengths between ticks: they must not matter.
            for _ in 0..<frameDts.nextInt(in: 0...2) { c.world.update(dt: Double(frameDts.nextFloat(in: 0.001...0.05))) }
            if tick % 20 == 0 {
                #expect(a.world.stateHash() == b.world.stateHash(), "tick \(tick)")
                #expect(a.world.stateHash() == c.world.stateHash(), "tick \(tick)")
            }
        }
        #expect(a.world.currentTick == 240)
        let hits = a.world.get(Rollback10CFighter.self, for: a.fighters[0])!.hits + a.world.get(Rollback10CFighter.self, for: a.fighters[1])!.hits
        #expect(hits > 0, "the script should land hits (damage uses world.random)")
        // Another seed changes the damage rolls, so the state.
        let d = Game()
        d.replayInputs = script
        d.replay(ticks: 240, seed: 100)
        #expect(d.world.stateHash() != a.world.stateHash())
        // `update(dt:)` doesn't step the simulation in deterministic mode.
        let before = a.world.stateHash()
        a.world.update(dt: 0.5)
        #expect(a.world.currentTick == 240)
        #expect(a.world.stateHash() == before)
    }

    @Test func snapshotRestore10CRoundTripsWithPhysicsAndSpawns() {
        let game = Game()
        var script: [Int: [PadInput]] = [:]
        for tick in 1...120 { script[tick] = [Self.scripted(5, frame: tick), Self.scripted(6, frame: tick)] }
        game.replayInputs = script
        game.replay(ticks: 30, seed: 4)
        let snapshot = game.world.rollbackSnapshot()
        let at30 = game.world.stateHash()
        let bodies30 = game.physics.bodyCount
        for _ in 0..<60 { game.world.advanceTick() }
        let at90 = game.world.stateHash()
        let items90 = game.world.stateHashItems()
        let shots90 = game.world.count(of: Rollback10CShot.self)
        #expect(game.world.currentTick == 90)

        game.world.restore(rollback: snapshot)
        #expect(game.world.currentTick == 30)
        #expect(game.world.stateHash() == at30)
        #expect(game.physics.bodyCount == bodies30)
        // Resimulating gives the same state, entity handles included (shots spawned and despawned).
        for _ in 0..<60 { game.world.advanceTick() }
        #expect(game.world.stateHash() == at90)
        #expect(game.world.stateHashItems() == items90)
        #expect(game.world.count(of: Rollback10CShot.self) == shots90)
        // A snapshot restores any number of times.
        game.world.restore(rollback: snapshot)
        game.world.restore(rollback: snapshot)
        for _ in 0..<60 { game.world.advanceTick() }
        #expect(game.world.stateHash() == at90)
        #expect(game.world.rollbackStateNames == ["physics"])
    }

    @Test func rollbackReport10CClassifiesSystems() {
        let game = Game()
        game.world.addSystem("rollback10c.cosmetic", stage: .update) { _ in }
        game.world.enterDeterministicMode(seed: 1)
        let report = Dictionary(uniqueKeysWithValues: game.world.rollbackReport().map { ($0.name, $0) })
        #expect(report["physics"]?.safety == .safe)
        #expect(report["character"]?.safety == .safe)
        #expect(report["rollback10c.fighters"]?.safety == .unknown)
        #expect(report["rollback10c.cosmetic"]?.safety == .presentation)
        #expect(report["ragdoll"]?.safety == .unsafe)
        #expect(report["ragdoll"]?.excluded == true)
        #expect(!game.world.systemLevels(in: .fixedUpdate).joined().contains("ragdoll"))
        game.world.markRollbackSafe("rollback10c.fighters", reason: "inputs and world state only")
        #expect(game.world.rollbackSafety(of: "rollback10c.fighters") == .safe)
        game.world.markRollbackUnsafe("rollback10c.fighters", reason: "test")
        #expect(!game.world.systemLevels(in: .fixedUpdate).joined().contains("rollback10c.fighters"))
        game.world.leaveDeterministicMode()
        #expect(game.world.systemLevels(in: .fixedUpdate).joined().contains("ragdoll"))
        #expect(game.world.rollbackStateNames == ["physics"])
    }

    @Test func effects10CFireOnceAcrossRollbacks() {
        let world = World()
        var emitAt: Set<Int> = [5, 8]
        world.addSystem("rollback10c.effects", stage: .fixedUpdate) { world in
            if emitAt.contains(world.currentTick) { world.emitEffect("boom", position: Vec3(Float(world.currentTick), 0, 0)) }
        }
        var fired: [Int] = []
        var cancelled: [Int] = []
        world.onEffect = { fired.append($0.tick) }
        world.onEffectCancelled = { cancelled.append($0.tick) }
        world.enterDeterministicMode(seed: 1)
        let start = world.rollbackSnapshot()
        for _ in 0..<10 { world.advanceTick() }
        world.update(dt: 1.0 / 60)
        #expect(fired == [5, 8])
        // Roll back and resimulate the same ticks: nothing fires again.
        world.restore(rollback: start)
        world.isResimulating = true
        for _ in 0..<10 { world.advanceTick() }
        world.isResimulating = false
        world.update(dt: 1.0 / 60)
        #expect(fired == [5, 8])
        // A resimulation without the tick-8 effect cancels it.
        emitAt = [5]
        world.restore(rollback: start)
        for _ in 0..<10 { world.advanceTick() }
        world.update(dt: 1.0 / 60)
        #expect(fired == [5, 8])
        #expect(cancelled == [8])
        // Outside deterministic mode effects fire at once.
        world.leaveDeterministicMode()
        world.emitEffect("now")
        #expect(fired.count == 3)
    }

    // MARK: Sessions

    @Test func rollback10CConvergesUnderLatencyAndLoss() {
        var settings = RollbackSettings(inputDelay: 2, maxPrediction: 8, seed: 77, matchID: 10)
        settings.hashInterval = 5
        let match = Match(players: 2, conditions: LinkConditions(latency: 0.06, jitter: 0.03, loss: 0.1, duplicate: 0.05), settings: settings)
        match.step(frames: 600)
        let (a, b) = (match.sessions[0], match.sessions[1])
        #expect(a.phase == .running && b.phase == .running)
        #expect(a.desync == nil, "\(a.desync?.summary ?? "")")
        #expect(b.desync == nil, "\(b.desync?.summary ?? "")")
        #expect(a.stats.rollbacks > 0 && b.stats.rollbacks > 0, "latency and changing inputs should cause rollbacks")
        #expect(a.stats.hashChecks > 20 && b.stats.hashChecks > 20)
        #expect(a.currentTick > 500 && b.currentTick > 500, "\(a.currentTick) \(b.currentTick)")
        // The same final hashes on both peers.
        let common = Set(a.finalHashTicks).intersection(b.finalHashTicks).sorted()
        #expect(common.count > 10)
        for tick in common { #expect(a.stateHash(at: tick) == b.stateHash(at: tick), "tick \(tick)") }
        // And the same as replaying the confirmed inputs offline, with no network or rollback.
        let tick = common.last!
        let replay = Game()
        replay.replayInputs = match.games[0].inputsByTick
        replay.replay(ticks: tick, seed: 77)
        #expect(replay.world.stateHash() == a.stateHash(at: tick))
        print("ROLLBACK10C 2 peers 60+-30 ms 10% loss: ticks \(a.currentTick), rollbacks \(a.stats.rollbacks) "
              + "(\(a.stats.resimulatedTicks) ticks, max \(a.stats.maxRollbackTicks)), stalls \(a.stats.stalledFrames), "
              + "rtt \(Int((a.roundTrip(of: 1) ?? 0) * 1000)) ms, \(a.stats.bytesSent / max(a.stats.packetsSent, 1)) B/packet")
    }

    @Test func rollback10CFourPlayerMeshStaysInSync() {
        var settings = RollbackSettings(inputDelay: 1, maxPrediction: 7, seed: 4, matchID: 44)
        settings.hashInterval = 10
        let match = Match(players: 4, conditions: LinkConditions(latency: 0.04, jitter: 0.02, loss: 0.05), settings: settings)
        match.step(frames: 360)
        for session in match.sessions {
            #expect(session.desync == nil, "\(session.desync?.summary ?? "")")
            #expect(session.currentTick > 280)
        }
        let common = match.sessions.dropFirst().reduce(Set(match.sessions[0].finalHashTicks)) { $0.intersection($1.finalHashTicks) }
        #expect(!common.isEmpty)
        for tick in common {
            let hashes = Set(match.sessions.map { $0.stateHash(at: tick) })
            #expect(hashes.count == 1, "tick \(tick)")
        }
    }

    @Test func desyncChecker10CFindsInjectedNondeterminism() throws {
        var settings = RollbackSettings(inputDelay: 2, seed: 5, matchID: 7)
        settings.hashInterval = 1
        settings.desyncDebug = true
        let match = Match(players: 2, conditions: LinkConditions(latency: 0.03, jitter: 0.01), settings: settings) { peer, game in
            guard peer == 1 else { return }
            // Peer 1 alone nudges fighter 1's health at tick 100: a desync.
            game.extra = { [unowned game] world in
                if world.currentTick == 100 { world.modify(Rollback10CFighter.self, for: game.fighters[1]) { $0.health += 1 } }
            }
        }
        match.step(frames: 240)
        for session in match.sessions {
            let report = try #require(session.desync)
            #expect(report.kind == .peer)
            #expect(report.tick == 100, "\(report.summary)")
            #expect(report.lastMatchingTick == 99)
            #expect(report.detailsComplete, "the peer's per-component hashes should have arrived")
            let fighter = match.games[0].fighters[1]
            #expect(report.differences.contains { $0.entity == fighter && $0.component == "Rollback10CFighter" && $0.kind == "value" },
                    "\(report.differences)")
            #expect(!report.differences.contains { $0.entity == match.games[0].fighters[0] }, "fighter 0 hasn't diverged yet at tick 100")
        }
    }

    @Test func syncTest10CCatchesStateOutsideTheWorld() throws {
        // A clean game passes: rolling back 3 ticks every tick and resimulating gives the same states.
        var settings = RollbackSettings(seed: 3)
        settings.syncTest = 3
        let clean = Game()
        let cleanSession = RollbackSession<PadInput>(world: clean.world, players: [.local, .local], settings: settings)
        clean.input = { [unowned cleanSession] in cleanSession.input(of: $0) }
        for frame in 0..<180 {
            cleanSession.setLocalInput(Self.scripted(1, frame: frame), player: 0)
            cleanSession.setLocalInput(Self.scripted(2, frame: frame), player: 1)
            cleanSession.update(dt: 1.0 / 60)
            clean.world.update(dt: 1.0 / 60)
        }
        #expect(cleanSession.desync == nil, "\(cleanSession.desync?.summary ?? "")")
        #expect(cleanSession.stats.syncTestChecks > 150)

        // A counter kept outside the world (a captured variable) changes on every resimulation.
        let dirty = Game()
        var counter = 0
        dirty.extra = { [unowned dirty] world in
            counter += 1
            if counter % 50 == 0 { world.modify(Rollback10CFighter.self, for: dirty.fighters[0]) { $0.hits += 1 } }
        }
        let dirtySession = RollbackSession<PadInput>(world: dirty.world, players: [.local, .local], settings: settings)
        dirty.input = { [unowned dirtySession] in dirtySession.input(of: $0) }
        for frame in 0..<180 {
            dirtySession.setLocalInput(Self.scripted(1, frame: frame), player: 0)
            dirtySession.update(dt: 1.0 / 60)
            dirty.world.update(dt: 1.0 / 60)
        }
        let report = try #require(dirtySession.desync)
        #expect(report.kind == .syncTest)
        #expect(report.differences.contains { $0.entity == dirty.fighters[0] && $0.component == "Rollback10CFighter" }, "\(report.differences)")

        // A presentation system that writes simulation state is caught the same way.
        let leaky = Game()
        leaky.world.addSystem("rollback10c.leak", stage: .update) { [unowned leaky] world in
            world.modify(Rollback10CFighter.self, for: leaky.fighters[1]) { $0.hits += 1 }
        }
        let leakySession = RollbackSession<PadInput>(world: leaky.world, players: [.local, .local], settings: settings)
        leaky.input = { [unowned leakySession] in leakySession.input(of: $0) }
        for _ in 0..<60 {
            leakySession.update(dt: 1.0 / 60)
            leaky.world.update(dt: 1.0 / 60)
        }
        #expect(leakySession.desync?.kind == .syncTest)
    }

    @Test func rollback10CMeasuresRollbackCost() throws {
        var settings = RollbackSettings(seed: 9)
        settings.maxPrediction = 8
        let game = Game(players: 2, crates: 12)
        let session = RollbackSession<PadInput>(world: game.world, players: [.local, .local], settings: settings)
        game.input = { [unowned session] in session.input(of: $0) }
        for frame in 0..<120 {
            session.setLocalInput(Self.scripted(1, frame: frame), player: 0)
            session.update(dt: 1.0 / 60)
            game.world.update(dt: 1.0 / 60)
        }
        let hash = game.world.stateHash()
        let seconds = try #require(session.measureRollback(ticks: 8))
        #expect(game.world.stateHash() == hash, "resimulating the same inputs changes nothing")
        #expect(session.measureRollback(ticks: 20) == nil, "only maxPrediction + 2 snapshots are kept")
        print("ROLLBACK10C debug build: rollback of 8 ticks \(String(format: "%.3f", seconds * 1000)) ms, "
              + "snapshot \(String(format: "%.1f", session.stats.meanSnapshotSeconds * 1e6)) µs, \(game.world.entityCount) entities")
    }

    @Test func rollback10COverUDPOnLoopback() throws {
        let a = try UDPTransport(host: "127.0.0.1", port: 0)
        let b = try UDPTransport(host: "127.0.0.1", port: 0)
        let peerB = try a.peer(host: "127.0.0.1", port: b.port)
        let peerA = try b.peer(host: "127.0.0.1", port: a.port)
        let settings = RollbackSettings(inputDelay: 2, seed: 12, matchID: 3)
        let gameA = Game(), gameB = Game()
        let sessionA = RollbackSession<PadInput>(world: gameA.world, players: [.local, .remote(peerB)], transport: a, settings: settings)
        let sessionB = RollbackSession<PadInput>(world: gameB.world, players: [.remote(peerA), .local], transport: b, settings: settings)
        gameA.input = { [unowned sessionA] in sessionA.input(of: $0) }
        gameB.input = { [unowned sessionB] in sessionB.input(of: $0) }
        var frame = 0
        let deadline = Date().addingTimeInterval(5)
        while (sessionA.confirmedTick < 120 || sessionB.confirmedTick < 120), Date() < deadline {
            sessionA.setLocalInput(Self.scripted(1, frame: frame))
            sessionB.setLocalInput(Self.scripted(2, frame: frame))
            sessionA.update(dt: 1.0 / 60)
            sessionB.update(dt: 1.0 / 60)
            gameA.world.update(dt: 1.0 / 60)
            gameB.world.update(dt: 1.0 / 60)
            frame += 1
            usleep(1000)
        }
        #expect(sessionA.confirmedTick >= 120 && sessionB.confirmedTick >= 120)
        #expect(sessionA.desync == nil && sessionB.desync == nil)
        let common = Set(sessionA.finalHashTicks).intersection(sessionB.finalHashTicks)
        #expect(!common.isEmpty)
        for tick in common { #expect(sessionA.stateHash(at: tick) == sessionB.stateHash(at: tick)) }
    }

    @Test func rollback10CPlayersFromALobby() {
        let members = [LobbyMember(id: 11, name: "Host", order: 0, data: [PunchTransport.lobbyKey: PunchToken.text(0xA1)]),
                       LobbyMember(id: 22, name: "Guest", order: 1, data: [PunchTransport.lobbyKey: PunchToken.text(0xB2)])]
        var state = LobbyState(id: 900, code: "ABC123", hostID: 11, members: members.reversed(), settings: LobbySettings())
        state.match = LobbyMatch(address: PunchToken.matchAddress(0xA1), hostID: 11, epoch: 1)
        var asked: [UInt64] = []
        let players = RollbackLobby.players(in: state, localMemberID: 22) { token in
            asked.append(token)
            return PeerID(token)
        }
        #expect(players == [.remote(PeerID(0xA1)), .local])
        #expect(asked == [0xA1])
        #expect(RollbackLobby.playerIndex(in: state, memberID: 22) == 1)
        let hostSettings = RollbackLobby.settings(for: state), guestSettings = RollbackLobby.settings(for: state)
        #expect(hostSettings.seed == guestSettings.seed && hostSettings.matchID == guestSettings.matchID)
        state.match?.epoch = 2
        #expect(RollbackLobby.settings(for: state).seed != hostSettings.seed, "a restarted match is a new match")
        var noToken = state
        noToken.members[0].data = [:]
        #expect(RollbackLobby.players(in: noToken, localMemberID: 11) { PeerID($0) } == nil)
    }
}
