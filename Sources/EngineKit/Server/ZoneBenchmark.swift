#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAssets
import EngineCore
import EngineNet
import EnginePhysics
import EngineRendering
import EngineScene
import EngineGameplay
import EngineViewport
import EngineGraphics
import EngineBackends
import EngineText
import EngineAudio
import EngineUI

// The zone-server benchmark (ACRO_NEEDS item 6, "done when": one zone server holds 150 players
// and 800 NPCs, 100 of them in combat, at a steady 20 Hz on 2 vCPUs). Everything runs in this
// process on a `LoopbackNetwork`:
//
// - The server: one world with the real gameplay systems (`addGameplay`: attributes,
//   abilities, targeting and threat, mobs, items, loot, quests…) and behavior trees, the
//   behavior tree LOD (`BehaviorLODSettings`), a `NetServer` with interest management and a
//   bandwidth budget, `NetAbilityServer` and `NetTargetServer` answering the bots' requests,
//   and the server profiler. Optionally (`physics`) a ground collider, physics, and a
//   `CharacterController` on every player and mob.
// - 40 spawners of 20 mobs (800) on the stock MMO Mob tree, with dynamic respawn, on a grid
//   over the map.
// - 150 bots, each a real `NetClient` with its own world, `NetClientMessages`,
//   `NetTargetClient` and `NetAbilityClient`: 100 fighters walk to a camp, tab-target the mobs
//   there and cast (an instant bolt, an area nova on cooldown); 50 travelers walk the map. They
//   move by sending `NetCharacterInput`s, which the server applies to their characters.
//
// It reports the server's tick (input, `world.update`, network, typed messages) mean / p95 /
// max, the profiler's phases and slowest systems, mobs in combat, and the behavior tree LOD's
// counts. `ENGINE_JOB_THREADS=2` limits the job system to two threads (the main one and a worker).
//
//   swift run -c release GameRunner --zone-benchmark [--players 150] [--camps 40] [--per-camp 20]
//                                   [--seconds 30] [--warmup 10] [--physics] [--no-lod] [--json]

public enum ZoneBenchmark {
    public struct Options: Sendable {
        public var players = 150
        /// Of the players, fighters (the rest travel).
        public var fighters = 100
        public var camps = 40
        public var perCamp = 20
        public var mapSize: Float = 800
        public var seconds: Double = 30
        public var warmup: Double = 10
        public var tickRate: Double = 20
        public var bandwidth: Int? = 6_000
        public var relevance: NetRelevanceSettings? = NetRelevanceSettings()
        public var lod: BehaviorLODSettings? = BehaviorLODSettings()
        /// Ground, physics and character controllers on players and mobs.
        public var physics = false
        public var latency: Double = 0.03
        public var seed: UInt64 = 6
        public init() {}
    }

    public struct Result: Codable, Sendable {
        public var players: Int
        public var npcs: Int
        public var threads: Int
        public var measuredSeconds: Double
        /// The whole server tick (inputs, `world.update`, `NetServer.update`, typed messages).
        public var tickMsMean: Double
        public var tickMsP95: Double
        public var tickMsMax: Double
        /// Ticks over the 50 ms budget of 20 Hz.
        public var ticksOverBudget: Int
        public var ticks: Int
        /// Mobs fighting, fleeing or evading: mean and max over the measured seconds.
        public var inCombatMean: Double
        public var inCombatMax: Int
        public var mobsAlive: Double
        public var connected: Int
        /// Casts the ability server accepted and refused, per second.
        public var castsPerSecond: Double
        public var refusedPerSecond: Double
        /// Why the server refused casts (over the whole run), from the bots' replies.
        public var refusals: [String: Int] = [:]
        /// Cast requests the bots sent (whole run).
        public var castsSent = 0
        public var castsAnswered = 0
        public var kbitPerClientMean: Double
        public var lod: BehaviorLODStats
        /// Behavior trees' navigation path queries per tick, their milliseconds per tick, and
        /// replans held back by the per-frame budget (means over the measured ticks).
        public var pathQueriesPerTick: Double = 0
        public var pathMsPerTick: Double = 0
        public var pathsDeferredPerTick: Double = 0
        public var profile: ServerProfileReport

        public var summary: String {
            func f(_ v: Double, _ digits: Int = 2) -> String { String(format: "%.\(digits)f", v) }
            var lines = [
                "\(players) players (\(connected) connected), \(npcs) mob slots, \(threads) threads, \(f(measuredSeconds, 0)) s measured",
                "server tick: mean \(f(tickMsMean)) ms, p95 \(f(tickMsP95)) ms, max \(f(tickMsMax)) ms; \(ticksOverBudget) of \(ticks) ticks over 50 ms",
                "mobs in combat: mean \(f(inCombatMean, 1)), max \(inCombatMax); alive \(f(mobsAlive, 0)); casts \(f(castsPerSecond, 1))/s accepted, \(f(refusedPerSecond, 1))/s refused",
                "cast requests sent \(castsSent), answered \(castsAnswered); refused by reason (whole run): " + refusals.sorted { $0.value > $1.value }.map { "\($0.key) \($0.value)" }.joined(separator: ", "),
                "down per client \(f(kbitPerClientMean, 1)) kbit/s; behavior tree LOD (last tick): \(lod.full) full, \(lod.reduced) reduced, \(lod.asleep) asleep, \(lod.ticked) ticked",
                "navigation paths per tick: \(f(pathQueriesPerTick, 1)) queries, \(f(pathMsPerTick, 3)) ms, \(f(pathsDeferredPerTick, 1)) replans deferred",
                "phases (mean / p95 ms): " + profile.phases.map { "\($0.name) \(f($0.meanMs)) / \(f($0.p95Ms))" }.joined(separator: ", "),
                "slowest systems (mean / p95 ms): " + profile.systems.prefix(8).map { "\($0.name) \(f($0.meanMs)) / \(f($0.p95Ms))" }.joined(separator: ", "),
            ]
            lines.append("")
            return lines.joined(separator: "\n")
        }
    }

    static let boltKey = "Bench/Bolt.ability"
    static let novaKey = "Bench/Nova.ability"

    static func abilities() -> [(String, AbilityDefinition)] {
        let bolt = AbilityDefinition(range: 30, effects: [AbilityEffect(type: .damage, amount: 22)])
        var nova = AbilityDefinition(cooldown: 8, range: 30, targeting: AbilityTargeting(type: .unit, radius: 5),
                                     effects: [AbilityEffect(type: .damage, amount: 12)])
        nova.gcdCategory = "global"
        return [(boltKey, bolt), (novaKey, nova)]
    }

    struct Bot {
        let net: NetClient
        let world: World
        let messages: NetClientMessages
        let target: NetTargetClient
        let ability: NetAbilityClient
        let fighter: Bool
        var camp: Vec3
        var goal: Vec3
        var player: Entity?
        var nextThink: Double
        var nextNova: Double = 0
        var nextCast: Double = 0
        var castsSent = 0
    }

    @MainActor
    public static func run(_ options: Options, progress: ((String) -> Void)? = nil) -> Result {
        GameplayComponents.register()
        BehaviorTreeSystem.registerComponents()
        var rng = SplitMix(seed: options.seed)
        let network = LoopbackNetwork(conditions: LinkConditions(latency: options.latency), seed: options.seed)

        // The server world.
        let world = World()
        var idRandom = SplitMix(seed: options.seed &+ 1)
        world.entityIDGenerator = { EntityID.random(using: &idRandom) }
        world.assignsEntityIDs = true
        world.fixedTimestep = 1 / options.tickRate
        world.animationPoses = .gameplay
        world.behaviorLOD = options.lod
        world.allowsHitStop = false
        var physicsWorld: PhysicsWorld?
        if options.physics {
            world.spawn(Transform(position: Vec3(0, -0.5, 0), scale: Vec3(options.mapSize + 200, 1, options.mapSize + 200)),
                        Collider(.box(Vec3(0.5, 0.5, 0.5))))
            let physics = PhysicsWorld()
            world.addPhysics(physics)
            physicsWorld = physics
        }
        world.addGameplay(input: nil, physics: { physicsWorld })
        world.addBehaviorTrees(physics: { physicsWorld })
        world.mobs.seed(options.seed)
        for (key, definition) in abilities() { world.abilities.register(definition, as: key) }
        let mobComponents = [Transform.componentName, Name.componentName, Health.componentName]
        world.mobs.templates["Bench Wolf"] = { world in
            let mob = world.spawn(Transform(), Name("Wolf"), Health(max: 250, team: "wolves"),
                                  MobBehavior(aggroRadius: 5, aggroMin: 3, leashDistance: 40, leashTime: 0),
                                  BehaviorTreeRunner(tree: GameplaySystems.mmoMobTree), Replicated(components: mobComponents))
            if options.physics { world.add(CharacterController(), to: mob) }
            return mob
        }
        // Camps on a grid over the map.
        let columns = Int(Double(options.camps).squareRoot().rounded(.up))
        let rows = (options.camps + columns - 1) / columns
        var camps: [Vec3] = []
        for i in 0..<options.camps {
            let cx = Float(i % columns) + 0.5, cz = Float(i / columns) + 0.5
            let p = Vec3((cx / Float(columns) - 0.5) * options.mapSize, 0, (cz / Float(rows) - 0.5) * options.mapSize)
            camps.append(p)
            world.spawn(Transform(position: p), Name("Camp \(i)"),
                        Spawner(SpawnerDefinition(prefab: "Bench Wolf", count: options.perCamp, radius: 45, respawnTime: 20,
                                                  dynamicRespawn: SpawnerDynamicRespawn(radius: 40, perPlayer: 0.1, threshold: 1, minimum: 0.25))))
        }

        // Players (spawned as their clients connect).
        let half = options.mapSize / 2
        func randomPoint() -> Vec3 { Vec3(rng.range(-half, half), 0, rng.range(-half, half)) }
        let playerComponents = [Transform.componentName, Name.componentName, Health.componentName, Attributes.componentName]
        func spawnPlayer(_ index: Int, at position: Vec3) -> Entity {
            let entity = world.spawn(Transform(position: position), Name("Player \(index)"), Health(max: 10_000_000, team: "players"),
                                     Caster(player: true), Target(),
                                     Attributes(stats: [StatDefinition(name: "level", base: 10)], pools: [ResourcePool(name: "mana", current: 100, max: 100)]),
                                     Replicated(components: playerComponents))
            if options.physics { world.add(CharacterController(), to: entity) }
            world.ensureID(of: entity)
            return entity
        }

        // The server.
        let serverEnd = network.makeEndpoint()
        let server = NetServer(world: world, transport: serverEnd, security: .insecureDevelopment, secret: options.seed)
        server.maxClients = options.players + 16
        server.sendInterval = 1 / options.tickRate
        server.bandwidthLimit = options.bandwidth
        server.relevance = options.relevance
        server.timeout = 60
        let messages = NetServerMessages(server: server, protocolVersion: 6)
        let abilityServer = NetAbilityServer(messages: messages, world: world, rateLimit: NetRateLimit(perSecond: 20, burst: 40))
        let targetServer = NetTargetServer(messages: messages, world: world, rateLimit: NetRateLimit(perSecond: 20, burst: 40))
        let profiler = ServerProfiler(world: world, window: Int(options.seconds * options.tickRate))
        profiler.threads = server.jobs.threadCount

        // The bots.
        var bots: [Bot] = []
        for i in 0..<options.players {
            let clientWorld = World()
            for (key, definition) in abilities() { clientWorld.abilities.register(definition, as: key) }
            let end = network.makeEndpoint()
            let client = NetClient(world: clientWorld, transport: end, server: serverEnd.id, security: .insecureDevelopment,
                                   salt: options.seed &* 7919 &+ UInt64(i))
            client.connectTimeout = 60
            client.timeout = 60
            let clientMessages = NetClientMessages(client: client, protocolVersion: 6)
            let ability = NetAbilityClient(messages: clientMessages, world: clientWorld)
            ability.checksLocally = false
            let fighter = i < options.fighters
            let camp = camps[(i / 4) % max(1, min(camps.count, (options.fighters + 3) / 4))]
            bots.append(Bot(net: client, world: clientWorld, messages: clientMessages, target: NetTargetClient(messages: clientMessages, world: clientWorld),
                            ability: ability, fighter: fighter, camp: camp, goal: fighter ? camp : randomPoint(), nextThink: Double(i % 10) * 0.05))
        }
        var refusals: [String: Int] = [:]
        for bot in bots {
            bot.ability.onReply = { reply, _ in
                if !reply.accepted { refusals[reply.failure.isEmpty ? reply.message : reply.failure, default: 0] += 1 } }
        }
        var playerOf: [NetClientID: Entity] = [:]
        var botOfClient: [NetClientID: Int] = [:]
        var lastMove: [NetClientID: Vec3] = [:]
        var waiting: [NetClientID] = []
        var pathTotals = (0.0, 0.0, 0.0)

        let dt = 1 / options.tickRate
        let ticks = Int(((options.warmup + options.seconds) / dt).rounded())
        let warmupTicks = Int((options.warmup / dt).rounded())
        var tickTimes: [Double] = []
        var inCombat: [Int] = []
        var alive: [Int] = []
        var acceptedAtStart = 0, refusedAtStart = 0
        var bytesAtStart: [NetClientID: Int] = [:]
        var time = 0.0

        for tick in 0..<ticks {
            network.now = time
            if tick == warmupTicks { profiler.reset() }
            let started = monotonicNanoseconds()
            // Inputs: the newest of each client moves its character (speed 7 m/s).
            for (client, entity) in playerOf {
                let commands = server.takeInputs(from: client, max: 64)
                if let last = commands.last, let input = try? NetCharacterInput(decoding: last.bytes) {
                    lastMove[client] = Vec3(input.move.x, 0, input.move.y)
                }
                let move = lastMove[client] ?? .zero
                if options.physics {
                    world.modify(CharacterController.self, for: entity) { $0.moveVelocity = move }
                } else if move != .zero, var transform = world.get(Transform.self, for: entity) {
                    transform.position += move * Float(dt)
                    world.add(transform, to: entity)
                }
            }
            world.update(dt: dt)
            let simulated = monotonicNanoseconds()
            server.update(time: time)
            for event in messages.update(time: time) {
                switch event {
                case .connected(let id):
                    waiting.append(id)
                case .disconnected(let id, _):
                    if let player = playerOf.removeValue(forKey: id) { world.despawn(player) }
                default:
                    break
                }
            }
            // A player for each connected client once we know which bot it is (they connect in any order).
            waiting.removeAll { id in
                guard let index = bots.firstIndex(where: { $0.net.clientID == id }) else { return false }
                let bot = bots[index]
                let start = bot.fighter ? bot.camp + Vec3(rng.range(-60, 60), 0, rng.range(-60, 60)) : bot.goal
                let player = spawnPlayer(index, at: start)
                playerOf[id] = player
                messages.players[id] = player
                botOfClient[id] = index
                return true
            }
            abilityServer.update()
            targetServer.update()
            let ended = monotonicNanoseconds()
            profiler.record(tickMs: Double(ended &- started) / 1e6, simulationMs: Double(simulated &- started) / 1e6, net: server.lastTimings)

            // The bots (not timed: they stand for 150 remote machines).
            for (client, i) in botOfClient {
                guard bots[i].player == nil, let player = playerOf[client], let id = world.id(of: player),
                      let mine = bots[i].world.entity(for: id) else { continue }
                bots[i].player = mine
                bots[i].ability.player = mine
                bots[i].target.player = mine
            }
            for i in bots.indices {
                bots[i].net.update(dt: dt)
                _ = bots[i].messages.update()
                bots[i].target.update()
                think(&bots[i], time: time, rng: &rng, half: half)
            }

            if tick >= warmupTicks {
                tickTimes.append(Double(ended &- started) / 1e6)
                pathTotals.0 += Double(world.behaviorLODStats.pathQueries)
                pathTotals.1 += world.behaviorLODStats.pathMilliseconds
                pathTotals.2 += Double(world.behaviorLODStats.pathsDeferred)
                if tick == warmupTicks {
                    acceptedAtStart = abilityServer.accepted
                    refusedAtStart = abilityServer.refused
                    for id in server.clients { bytesAtStart[id] = server.connectionStats(of: id)?.bytesSent ?? 0 }
                }
                if tick % Int(options.tickRate) == 0 {
                    var fighting = 0, living = 0
                    world.query(MobBehavior.self) { mob, _ in
                        guard let mode = world.mobState(of: mob)?.mode else { return }
                        if mode != .dead { living += 1 }
                        if mode == .fighting || mode == .fleeing || mode == .evading { fighting += 1 }
                    }
                    inCombat.append(fighting)
                    alive.append(living)
                }
            }
            if let progress, tick % (Int(options.tickRate) * 5) == 0 {
                let recent = tickTimes.suffix(100)
                progress(String(format: "t=%.0f s: %d connected, tick %.1f ms (last 100)", time, server.clients.count,
                                recent.isEmpty ? 0 : recent.reduce(0, +) / Double(recent.count)))
            }
            time += dt
        }

        let sorted = tickTimes.sorted()
        func percentile(_ p: Double) -> Double { sorted.isEmpty ? 0 : sorted[min(sorted.count - 1, Int((Double(sorted.count - 1) * p).rounded()))] }
        var kbits: [Double] = []
        for id in server.clients {
            guard let start = bytesAtStart[id], let stats = server.connectionStats(of: id) else { continue }
            kbits.append(Double(stats.bytesSent - start) * 8 / 1000 / options.seconds)
        }
        profiler.clients = server.clients.count
        let n = Double(max(sorted.count, 1))
        let tickMean: Double = sorted.reduce(0, +) / n
        let overBudget: Int = sorted.filter { $0 > 1000 / options.tickRate }.count
        let combatMean: Double = Double(inCombat.reduce(0, +)) / Double(max(inCombat.count, 1))
        let aliveMean: Double = Double(alive.reduce(0, +)) / Double(max(alive.count, 1))
        let accepted: Double = Double(abilityServer.accepted - acceptedAtStart) / options.seconds
        let refused: Double = Double(abilityServer.refused - refusedAtStart) / options.seconds
        let sent: Int = bots.reduce(0) { $0 + $1.castsSent }
        let kbitMean: Double = kbits.reduce(0, +) / Double(max(kbits.count, 1))
        var result = Result(players: options.players, npcs: options.camps * options.perCamp, threads: server.jobs.threadCount,
                            measuredSeconds: options.seconds, tickMsMean: tickMean, tickMsP95: percentile(0.95), tickMsMax: sorted.last ?? 0,
                            ticksOverBudget: overBudget, ticks: sorted.count, inCombatMean: combatMean, inCombatMax: inCombat.max() ?? 0,
                            mobsAlive: aliveMean, connected: server.clients.count, castsPerSecond: accepted, refusedPerSecond: refused,
                            refusals: refusals, castsSent: sent, castsAnswered: abilityServer.accepted + abilityServer.refused,
                            kbitPerClientMean: kbitMean, lod: world.behaviorLODStats, profile: profiler.report())
        result.pathQueriesPerTick = pathTotals.0 / n
        result.pathMsPerTick = pathTotals.1 / n
        result.pathsDeferredPerTick = pathTotals.2 / n
        return result
    }

    /// One bot's decisions, twice a second: fighters walk to their camp, target the nearest
    /// hostile within 30 m (tab, all around) and cast; travelers walk between random points.
    @MainActor
    static func think(_ bot: inout Bot, time: Double, rng: inout SplitMix, half: Float) {
        guard let player = bot.player, bot.world.isAlive(player), time >= bot.nextThink else { return }
        bot.nextThink = time + 0.25
        let c = bot.world.worldMatrix(of: player).c3
        let here = Vec3(c.x, 0, c.z)
        var move = Vec3.zero
        if bot.fighter {
            var target = bot.world.target(of: player)
            if let t = target, !(bot.world.get(Health.self, for: t).map { !$0.dead } ?? false) { target = nil }
            if target == nil {
                let toward = bot.camp - here
                target = bot.target.tab(eye: here, forward: length(toward) > 1 ? toward : Vec3(0, 0, 1), range: 30, angle: 360)
            }
            if let target {
                let tc = bot.world.worldMatrix(of: target).c3
                let distance = length(Vec3(tc.x, 0, tc.z) - here)
                if distance > 25 { move = normalize(Vec3(tc.x, 0, tc.z) - here) * 7 }
                if time >= bot.nextCast, distance <= 30 {
                    // The global cooldown is 1.5 s: one cast per GCD, the nova when it is ready.
                    bot.nextCast = time + 1.75
                    if time >= bot.nextNova {
                        bot.ability.cast(ZoneBenchmark.novaKey, target: target)
                        bot.castsSent += 1
                        bot.nextNova = time + 8.25
                    } else {
                        bot.ability.cast(ZoneBenchmark.boltKey, target: target)
                        bot.castsSent += 1
                    }
                }
            } else if length(bot.camp - here) > 12 {
                move = normalize(bot.camp - here) * 7
            }
        } else {
            if length(bot.goal - here) < 3 { bot.goal = Vec3(rng.range(-half, half), 0, rng.range(-half, half)) }
            move = normalize(bot.goal - here) * 7
        }
        bot.net.sendInput(NetCharacterInput(move: Vec2(move.x, move.z)).encoded())
    }
}

/// SplitMix64: the benchmark's own randomness (deterministic layouts).
struct SplitMix: RandomNumberGenerator {
    var state: UInt64
    init(seed: UInt64) { state = seed }
    mutating func next() -> UInt64 {
        state &+= 0x9E37_79B9_7F4A_7C15
        var z = state
        z = (z ^ (z >> 30)) &* 0xBF58_476D_1CE4_E5B9
        z = (z ^ (z >> 27)) &* 0x94D0_49BB_1331_11EB
        return z ^ (z >> 31)
    }
    mutating func unit() -> Float { Float(next() >> 40) / Float(1 << 24) }
    mutating func range(_ low: Float, _ high: Float) -> Float { low + (high - low) * unit() }
}
