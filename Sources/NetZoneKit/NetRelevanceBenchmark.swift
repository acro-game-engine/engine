#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
#if canImport(Darwin)
import Darwin
#elseif canImport(Glibc)
import Glibc
#endif
import EngineCore
import EngineScene
import EngineGameplay
import EngineNet

// The interest-management benchmark (ACRO_NEEDS item 2 "done when": 300 simulated clients and
// 2,000 NPCs in one process, each client under 64 kbit/s, measured with the network debugger).
// Everything runs in this process on a `LoopbackNetwork` (no sockets): one server world with
// wandering NPCs, a player per client (a third of them crowded in a hub, the rest walking the
// map), two world bosses with a 250 m radius and one always-relevant zone object, and a real
// `NetClient` with its own world per client (they decode, apply and acknowledge every
// snapshot). It reports what the server sent each client (kbit/s, packet headers included:
// mean, p95, max, and the worst one-second window), the server's time per tick, relevant
// entities per client from `NetServer.relevanceStats`, and checks that no client ever got
// another player's owner-only `Attributes`.
//
//   swift run -c release NetZone relevance [--clients 300] [--npcs 2000] [--seconds 20]
//   ACRO_NET_BENCH_FULL=1 swift test --filter NetRelevanceTests/fullBenchmark

public enum NetRelevanceBenchmark {
    public struct Options: Sendable {
        public var clients = 300
        public var npcs = 2_000
        /// The map is `mapSize` x `mapSize` meters, centered on the origin.
        public var mapSize: Float = 1_000
        /// Players (and as many NPCs, proportionally) crowded within `hubRadius` of the origin.
        public var hubFraction: Float = 1.0 / 3.0
        public var hubRadius: Float = 40
        /// NPCs walking at any time (the others stand).
        public var movingFraction: Float = 0.6
        /// Measured seconds, after `warmup` seconds of joining.
        public var seconds: Double = 20
        public var warmup: Double = 5
        public var tickRate: Double = 20
        /// `NetServer.bandwidthLimit`: snapshot payload bytes per second per client.
        public var bandwidth: Int? = 6_000
        public var relevance: NetRelevanceSettings? = NetRelevanceSettings()
        public var latency: Double = 0.03
        public var loss: Double = 0
        public var seed: UInt64 = 2
        /// Threads building snapshots (nil: the shared job system, `ENGINE_JOB_THREADS`).
        public var threads: Int?
        public init() {}
    }

    public struct Result: Codable, Sendable {
        public var clients: Int
        public var npcs: Int
        public var measuredSeconds: Double
        /// Server to each client (bytes on the wire, headers included) over the measured time.
        public var kbitMean: Double
        public var kbitP95: Double
        public var kbitMax: Double
        /// The worst one-second window of any client, joins included.
        public var kbitWorstSecond: Double
        /// `NetServer.update` per tick (receive, capture, interest management, snapshots).
        public var serverMsMean: Double
        public var serverMsMedian: Double
        public var serverMsP95: Double
        public var serverMsMax: Double
        /// The same as this thread's CPU time (less sensitive to other processes on the machine;
        /// nil where the platform has no thread clock).
        public var serverCPUMsMean: Double?
        public var serverCPUMsP95: Double?
        /// Entities in each client's view (mean and max at the end) and in its world.
        public var relevantMean: Double
        public var relevantMax: Int
        public var clientEntitiesMean: Double
        /// Changed entities the budget left for later, per client per second.
        public var droppedByBudgetPerSecond: Double
        /// Snapshot bytes per second per client by component (mean over clients, at the end).
        public var bytesPerSecondByComponent: [String: Double]
        /// Spawns and despawns per client over the run (entering and leaving relevance).
        public var enteredMean: Double
        public var leftMean: Double
        /// Times a client's world held another player's owner-only `Attributes` (must be 0).
        public var ownerOnlyLeaks: Int
        /// Clients connected at the end.
        public var connected: Int
        /// Mean milliseconds per snapshot tick by phase (`NetServer.lastTimings`): capture,
        /// relevance, encode (deltas, budget, encoding), send.
        public var phaseMs: [String: Double] = [:]
        /// Threads building snapshots (`NetServer.jobs.threadCount`).
        public var threads = 1

        public var summary: String {
            func f(_ v: Double, _ digits: Int = 1) -> String { String(format: "%.\(digits)f", v) }
            var lines = [
                "\(clients) clients, \(npcs) NPCs, \(f(measuredSeconds, 0)) s measured, \(connected) connected",
                "down per client: mean \(f(kbitMean)) kbit/s, p95 \(f(kbitP95)), max \(f(kbitMax)), worst 1 s window \(f(kbitWorstSecond))",
                "server per tick (\(threads) threads): mean \(f(serverMsMean, 2)) ms, median \(f(serverMsMedian, 2)) ms, p95 \(f(serverMsP95, 2)) ms, max \(f(serverMsMax, 2)) ms"
                    + (serverCPUMsMean.map { "; main thread CPU mean \(f($0, 2)) ms, p95 \(f(serverCPUMsP95 ?? 0, 2)) ms" } ?? ""),
                "server phases per snapshot (mean ms): "
                    + ["receive", "capture", "relevance", "encode", "send"].map { "\($0) \(f(phaseMs[$0] ?? 0, 2))" }.joined(separator: ", "),
                "relevant per client: mean \(f(relevantMean)), max \(relevantMax); in client worlds \(f(clientEntitiesMean))",
                "spawns \(f(enteredMean)) / despawns \(f(leftMean)) per client; budget drops \(f(droppedByBudgetPerSecond)) per client per s",
                "owner-only leaks: \(ownerOnlyLeaks)",
            ]
            let components = bytesPerSecondByComponent.sorted { $0.value > $1.value }.map { "\($0.key) \(f($0.value, 0))" }
            lines.append("B/s per client by component: " + components.joined(separator: ", "))
            return lines.joined(separator: "\n")
        }
    }

    struct Walker {
        var entity: Entity
        var target: Vec3
        var speed: Float
        var moving: Bool
        var hub: Bool
    }

    @MainActor
    public static func run(_ options: Options, progress: ((String) -> Void)? = nil) -> Result {
        GameplayComponents.register()
        var rng = BenchRandom(seed: options.seed)
        let network = LoopbackNetwork(conditions: LinkConditions(latency: options.latency, loss: options.loss), seed: options.seed)
        let world = World()
        // Ids from the seed: the same layout sorts the same way every run.
        var idRandom = BenchRandom(seed: options.seed &+ 0x5EED)
        world.entityIDGenerator = { EntityID(high: idRandom.next(), low: idRandom.next()) }
        let serverEnd = network.makeEndpoint()
        let server = NetServer(world: world, transport: serverEnd, security: .insecureDevelopment, secret: options.seed)
        server.maxClients = options.clients + 16
        server.sendInterval = 1 / options.tickRate
        server.bandwidthLimit = options.bandwidth
        server.relevance = options.relevance
        server.timeout = 30
        if let threads = options.threads { server.jobs = JobSystem(threadCount: threads) }
        defer { if options.threads != nil { server.jobs.shutdown() } }

        let half = options.mapSize / 2
        func randomPoint(hub: Bool) -> Vec3 {
            if hub {
                let angle = rng.unit() * 2 * .pi, r = options.hubRadius * rng.unit().squareRoot()
                return Vec3(cos(angle) * r, 0, sin(angle) * r)
            }
            return Vec3(rng.range(-half, half), 0, rng.range(-half, half))
        }

        // NPCs: Transform, Name, Health, VisibleStats; a share of them in the hub.
        var walkers: [Walker] = []
        let npcComponents = [Transform.componentName, Name.componentName, Health.componentName, VisibleStats.componentName]
        let hubNPCs = Int(Float(options.npcs) * options.hubFraction * 0.25)
        for i in 0..<options.npcs {
            let hub = i < hubNPCs
            let position = randomPoint(hub: hub)
            let entity = world.spawn(Transform(position: position), Name("Wolf \(i)"), Health(max: 120, team: "mobs"),
                                     VisibleStats(values: ["level": 12], pools: ["health": PoolValue(current: 120, max: 120)]),
                                     Replicated(components: npcComponents))
            walkers.append(Walker(entity: entity, target: randomPoint(hub: hub), speed: 2.5, moving: rng.unit() < options.movingFraction, hub: hub))
        }
        // World bosses (bigger radius) and a zone object everyone gets.
        for i in 0..<2 {
            let entity = world.spawn(Transform(position: Vec3(Float(i) * 300 - 150, 0, 200)), Name("World Boss \(i)"), Health(max: 50_000, team: "mobs"),
                                     Replicated(components: npcComponents, priority: 2, relevanceRadius: 250))
            walkers.append(Walker(entity: entity, target: randomPoint(hub: false), speed: 1.5, moving: true, hub: false))
        }
        world.spawn(Name("Zone Event"), Replicated(components: [Name.componentName], alwaysRelevant: true))

        // Players: their own Attributes go to them only.
        let playerComponents = [Transform.componentName, Name.componentName, Health.componentName, Attributes.componentName,
                                VisibleStats.componentName]
        var players: [Entity] = []
        let hubPlayers = Int(Float(options.clients) * options.hubFraction)
        for i in 0..<options.clients {
            let hub = i < hubPlayers
            let entity = world.spawn(Transform(position: randomPoint(hub: hub)), Name("Player \(i)"), Health(max: 400, team: "players"),
                                     Attributes(stats: [StatDefinition(name: "strength", base: 20), StatDefinition(name: "stamina", base: 25),
                                                        StatDefinition(name: "intellect", base: 12)],
                                                pools: [ResourcePool(name: "mana", current: 200, max: 200)]),
                                     VisibleStats(values: ["level": 20], pools: ["health": PoolValue(current: 400, max: 400)]),
                                     Replicated(components: playerComponents))
            players.append(entity)
            walkers.append(Walker(entity: entity, target: randomPoint(hub: hub), speed: 7, moving: true, hub: hub))
        }
        let playerIDs = Set(players.compactMap { world.ensureID(of: $0) })

        var clients: [(net: NetClient, world: World)] = []
        for i in 0..<options.clients {
            let clientWorld = World()
            let end = network.makeEndpoint()
            let client = NetClient(world: clientWorld, transport: end, server: serverEnd.id, security: .insecureDevelopment,
                                   salt: options.seed &* 7919 &+ UInt64(i))
            client.connectTimeout = 30
            client.timeout = 30
            clients.append((client, clientWorld))
        }
        var playerOf: [NetClientID: Entity] = [:]
        var nextPlayer = 0

        let dt = 1 / options.tickRate
        let total = options.warmup + options.seconds
        let ticks = Int((total / dt).rounded())
        let warmupTicks = Int((options.warmup / dt).rounded())
        var serverTimes: [Double] = []
        var serverCPUTimes: [Double] = []
        var phaseTotals: [String: Double] = [:]
        var phaseTicks = 0
        var startBytes: [NetClientID: Int] = [:]
        var secondBytes: [NetClientID: Int] = [:]
        var worstSecond = 0.0
        var droppedAtStart: [NetClientID: Int] = [:]
        var leaks = 0
        let clock = ContinuousClock()
        var time = 0.0

        for tick in 0..<ticks {
            // Wander: walk to a random point, pick another on arrival; a few NPCs start or stop.
            for i in walkers.indices {
                var walker = walkers[i]
                if !walker.hub && walker.speed < 5 && rng.unit() < 0.01 { walker.moving.toggle() }
                if walker.moving, var transform = world.get(Transform.self, for: walker.entity) {
                    let offset = walker.target - transform.position
                    let distance = length(offset)
                    let step = walker.speed * Float(dt)
                    if distance <= step {
                        transform.position = walker.target
                        walker.target = randomPoint(hub: walker.hub)
                    } else {
                        let direction = offset / distance
                        transform.position += direction * step
                        transform.rotation = Quat(angle: atan2(direction.x, direction.z), axis: Vec3(0, 1, 0))
                    }
                    world.add(transform, to: walker.entity)
                }
                walkers[i] = walker
            }
            // Some fighting: health changes on a few NPCs each tick.
            for _ in 0..<max(1, options.npcs / 400) {
                let walker = walkers[Int(rng.unit() * Float(options.npcs)) % max(1, options.npcs)]
                if var health = world.get(Health.self, for: walker.entity) {
                    health.current = health.current > 20 ? health.current - 7 : health.max
                    world.add(health, to: walker.entity)
                }
            }

            network.now = time
            let startedCPU = threadCPUMilliseconds()
            let started = clock.now
            server.update(time: time)
            let elapsed = clock.now - started
            let elapsedCPU = threadCPUMilliseconds().flatMap { end in startedCPU.map { end - $0 } }
            for event in server.pollEvents() {
                switch event {
                case .connected(let id):
                    if nextPlayer < players.count {
                        server.players[id] = players[nextPlayer]
                        playerOf[id] = players[nextPlayer]
                        nextPlayer += 1
                    }
                case .disconnected(let id, _):
                    playerOf[id] = nil
                default:
                    break
                }
            }
            for client in clients { client.net.update(dt: dt) }

            if tick >= warmupTicks {
                let parts = elapsed.components
                serverTimes.append(Double(parts.seconds) * 1000 + Double(parts.attoseconds) / 1e15)
                if let elapsedCPU { serverCPUTimes.append(elapsedCPU) }
                let timings = server.lastTimings
                if timings.snapshot {
                    phaseTicks += 1
                    for (name, ms) in [("receive", timings.receiveMs), ("capture", timings.captureMs), ("relevance", timings.relevanceMs),
                                       ("encode", timings.encodeMs), ("send", timings.sendMs)] { phaseTotals[name, default: 0] += ms }
                }
            }
            if tick == warmupTicks {
                for id in server.clients {
                    startBytes[id] = server.connectionStats(of: id)?.bytesSent ?? 0
                    droppedAtStart[id] = server.relevanceStats(for: id)?.droppedByBudget ?? 0
                }
            }
            // One-second windows, joins included.
            if tick % Int(options.tickRate.rounded()) == 0 {
                for id in server.clients {
                    let bytes = server.connectionStats(of: id)?.bytesSent ?? 0
                    if let before = secondBytes[id] { worstSecond = max(worstSecond, Double(bytes - before) * 8 / 1000) }
                    secondBytes[id] = bytes
                }
                // Owner-only check: a client's world holds Attributes only on its own player.
                for client in clients {
                    guard let id = client.net.clientID, let own = playerOf[id].flatMap({ world.id(of: $0) }) else { continue }
                    client.world.query(Attributes.self) { entity, _ in
                        if let entityID = client.world.id(of: entity), entityID != own, playerIDs.contains(entityID) { leaks += 1 }
                    }
                }
                if let progress, tick % (Int(options.tickRate.rounded()) * 5) == 0 {
                    progress(String(format: "t=%.0f s: %d clients connected", time, server.clients.count))
                }
            }
            time += dt
        }

        let measured = options.seconds
        var kbits: [Double] = []
        var relevant: [Int] = []
        var dropped = 0.0
        var entered = 0.0, left = 0.0
        var components: [String: Double] = [:]
        for id in server.clients {
            guard let start = startBytes[id], let stats = server.connectionStats(of: id) else { continue }
            kbits.append(Double(stats.bytesSent - start) * 8 / 1000 / measured)
            if let r = server.relevanceStats(for: id) {
                relevant.append(r.relevantEntities)
                dropped += Double(r.droppedByBudget - (droppedAtStart[id] ?? 0)) / measured
                entered += Double(r.entered)
                left += Double(r.left)
                for (name, rate) in r.bytesPerSecondByComponent { components[name, default: 0] += rate }
            }
        }
        let n = Double(max(kbits.count, 1))
        kbits.sort()
        serverTimes.sort()
        func percentile(_ values: [Double], _ p: Double) -> Double {
            values.isEmpty ? 0 : values[min(values.count - 1, Int((Double(values.count - 1) * p).rounded()))]
        }
        let clientEntities = clients.map { Double($0.net.replicatedEntityCount) }.reduce(0, +) / Double(max(clients.count, 1))
        return Result(clients: options.clients, npcs: options.npcs, measuredSeconds: measured,
                      kbitMean: kbits.reduce(0, +) / n, kbitP95: percentile(kbits, 0.95), kbitMax: kbits.last ?? 0,
                      kbitWorstSecond: worstSecond,
                      serverMsMean: serverTimes.reduce(0, +) / Double(max(serverTimes.count, 1)),
                      serverMsMedian: percentile(serverTimes, 0.5), serverMsP95: percentile(serverTimes, 0.95),
                      serverMsMax: serverTimes.last ?? 0,
                      serverCPUMsMean: serverCPUTimes.isEmpty ? nil : serverCPUTimes.reduce(0, +) / Double(serverCPUTimes.count),
                      serverCPUMsP95: serverCPUTimes.isEmpty ? nil : percentile(serverCPUTimes.sorted(), 0.95),
                      relevantMean: Double(relevant.reduce(0, +)) / n, relevantMax: relevant.max() ?? 0, clientEntitiesMean: clientEntities,
                      droppedByBudgetPerSecond: dropped / n, bytesPerSecondByComponent: components.mapValues { ($0 / n).rounded() },
                      enteredMean: entered / n, leftMean: left / n, ownerOnlyLeaks: leaks, connected: server.clients.count,
                      phaseMs: phaseTotals.mapValues { $0 / Double(max(phaseTicks, 1)) }, threads: server.jobs.threadCount)
    }
}

/// SplitMix64 for the benchmark's own randomness (deterministic layouts).
struct BenchRandom {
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

/// This thread's CPU time in milliseconds (nil where there is no thread clock).
func threadCPUMilliseconds() -> Double? {
#if canImport(Darwin) || canImport(Glibc)
    var spec = timespec()
    guard clock_gettime(CLOCK_THREAD_CPUTIME_ID, &spec) == 0 else { return nil }
    return Double(spec.tv_sec) * 1000 + Double(spec.tv_nsec) / 1e6
#else
    return nil
#endif
}
