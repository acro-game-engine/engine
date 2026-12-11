import Engine
import Foundation

// A headless network bot (ACRO_NEEDS 34, docs/Server.md "Load testing"): a real client of a
// dedicated server or a multi-zone world, without rendering. It holds a minimal client world (an
// empty `World` the server's replicated entities are applied to: no scene, no systems), one
// `NetZoneClient` (so zone handoffs, redirects and reconnects work as in the stock client), the
// networked gameplay clients (abilities, targeting, loot, inventory, quests, social), and plays
// the activities of its profile (BotProfile.swift) or a playtest script (BotScript.swift).
// Everything it measures goes into the process's `SwarmMetrics`.

/// Who a bot is: its index in the swarm, character name and owner key.
public struct BotIdentity: Sendable, Equatable {
    public var index: Int
    public var name: String
    public var owner: String
    public var account: UInt64

    /// Bot `index`'s identity: "Bot" + three letters (character names are letters only), owner
    /// `character-<base + index>`.
    public init(index: Int, base: UInt64 = 100_000) {
        self.index = index
        name = "Bot" + Self.letters(index)
        account = base + UInt64(index)
        owner = "character-\(account)"
    }

    public static func letters(_ index: Int) -> String {
        var n = max(0, index)
        var out: [Character] = []
        for _ in 0..<3 {
            out.append(Character(UnicodeScalar(UInt8(97 + n % 26))))
            n /= 26
        }
        return String(out.reversed())
    }
}

/// Where to connect, with which token.
public struct BotTicket: Sendable {
    public var zone: String?
    public var addresses: [String]
    public var token: NetConnectToken?
    public init(zone: String? = nil, addresses: [String], token: NetConnectToken?) {
        self.zone = zone
        self.addresses = addresses
        self.token = token
    }
}

/// How a bot gets in: a token it mints itself, the world service's dev tokens, the login service.
public protocol BotAuthority {
    /// A ticket for `identity`; `previous`: the token of a connection that was lost (a reconnect).
    @MainActor func ticket(for identity: BotIdentity, previous: NetConnectToken?) throws -> BotTicket
}

/// A server's address and, when it requires connect tokens, its key (tokens minted here with the
/// identity's owner key and name, like a login service would: development and load tests only).
public struct DirectAuthority: BotAuthority {
    public var addresses: [String]
    public var key: NetKey?
    public var protocolID: UInt64
    public init(addresses: [String], key: NetKey?, protocolID: UInt64 = DedicatedServerOptions.defaultTokenProtocolID) {
        self.addresses = addresses
        self.key = key
        self.protocolID = protocolID
    }

    public func ticket(for identity: BotIdentity, previous: NetConnectToken?) throws -> BotTicket {
        guard let key else { return BotTicket(addresses: addresses, token: nil) }
        let user = NetTokenIdentity(accountID: identity.account, characterID: identity.account, realmID: 1, ownerKey: identity.owner,
                                    characterName: identity.name)
        let token = try NetConnectTokenIssuer(key: key, protocolID: protocolID)
            .issue(clientID: identity.account, serverAddresses: addresses, userData: user.encoded(), validFor: 300)
        return BotTicket(addresses: addresses, token: token)
    }
}

/// A multi-zone world's service with `--dev-tokens`: `/v1/dev/token` for the first connection,
/// `/v1/reconnect` with the last token after a zone server went away.
public struct WorldServiceAuthority: BotAuthority {
    public var url: String
    public init(url: String) { self.url = url }

    public func ticket(for identity: BotIdentity, previous: NetConnectToken?) throws -> BotTicket {
        func escape(_ s: String) -> String { s.addingPercentEncoding(withAllowedCharacters: .alphanumerics) ?? s }
        let paths = (previous.map { ["/v1/reconnect?token=\($0.hex)"] } ?? [])
            + ["/v1/dev/token?owner=\(escape(identity.owner))&name=\(escape(identity.name))&account=\(identity.account)"]
        guard let base = URL(string: url), let host = base.host else { throw BotError("bad world service URL \(url)") }
        let port = UInt16(base.port ?? 80)
        var last = "no answer"
        for path in paths {
            guard let answer = ServerHealthEndpoint.get(host: host, port: port, path: path, timeout: 3) else { continue }
            guard answer.status == 200 else {
                last = "HTTP \(answer.status)"
                continue
            }
            guard let json = (try? JSONSerialization.jsonObject(with: Data(answer.body.utf8))) as? [String: Any],
                  let hex = json["token"] as? String, let token = try? NetConnectToken(hex: hex),
                  let addresses = (json["addresses"] as? String)?.split(separator: ",").map(String.init) else {
                last = "bad answer"
                continue
            }
            return BotTicket(zone: json["zone"] as? String, addresses: addresses.filter { !$0.hasPrefix("ws") }, token: token)
        }
        throw BotError("world service: \(last)")
    }
}

/// The account service (docs/Accounts.md): registers `<name>@bots.invalid` (or logs in), makes
/// the character when missing, selects it. Needs a login service that doesn't require e-mail
/// verification for these accounts.
public struct LoginAuthority: BotAuthority {
    public var url: String
    public var password: String
    public var verifyCertificate: Bool
    public init(url: String, password: String, verifyCertificate: Bool = true) {
        self.url = url
        self.password = password
        self.verifyCertificate = verifyCertificate
    }

    public func ticket(for identity: BotIdentity, previous: NetConnectToken?) throws -> BotTicket {
        let login = AcroLoginClient(baseURL: url, transport: AcroHTTP.standard(verifyCertificate: verifyCertificate), store: nil)
        let selection = try login.loginAndSelect(email: "\(identity.name.lowercased())@bots.invalid", password: password, register: true,
                                                 character: identity.name)
        guard let address = selection.server(forBrowser: false) else { throw BotError("the realm has no address") }
        return BotTicket(addresses: ["\(address)"], token: try selection.connectToken())
    }
}

public struct BotError: Error, CustomStringConvertible {
    public let description: String
    public init(_ description: String) { self.description = description }
}

/// Names of the swarm's bots that are in the world now (whisper and invite targets).
@MainActor
public final class BotRoster {
    public private(set) var online: [String] = []
    private var index: [String: Int] = [:]
    public init() {}
    func add(_ name: String) {
        guard index[name] == nil else { return }
        index[name] = online.count
        online.append(name)
    }
    func remove(_ name: String) {
        guard let i = index.removeValue(forKey: name) else { return }
        let last = online.removeLast()
        if i < online.count {
            online[i] = last
            index[last] = i
        }
    }
    func contains(_ name: String) -> Bool { index[name] != nil }
}

@MainActor
public final class Bot {
    public enum State: Equatable {
        case waiting
        case connecting
        case playing
        case lost
        case stopped
    }

    public let identity: BotIdentity
    public let profile: BotProfile
    public let metrics: SwarmMetrics
    public let roster: BotRoster
    let authority: any BotAuthority
    let protocolVersion: UInt32
    /// Opens a transport for an address (default: UDP / WebSocket by the address; tests use loopbacks).
    public var makeTransport: (NetServerAddress) throws -> (any NetTransport, PeerID) = { try $0.clientTransport(verifyCertificate: false) }
    /// Received snapshots kept per connection (interpolation and delta baselines; the default client keeps 64).
    public var historyLength = 24

    public private(set) var state = State.waiting
    public private(set) var world: World?
    public private(set) var zone: NetZoneClient?
    public private(set) var gameplay: NetGameplayClient?
    var script: BotScript?

    var rng: BotRandom
    var token: NetConnectToken?
    var lostSince: Double = 0
    var connectStarted: Double = 0
    var everConnected = false
    var nextThink: Double = 0
    var move = Vec2(0, 0)
    var lastInputSent: Double = -1
    var lastInputMove = Vec2(9999, 0)
    var home: Vec3?
    var wasDead = false

    // The current activity.
    var activity: BotProfile.Activity?
    var activityStarted: Double = 0
    var activityGoal: Vec3?
    var activityUntil: Double = 0
    var patrolIndex = 0
    var killsThisActivity = 0
    // Combat.
    var target: Entity?
    var targetID: EntityID?
    var targetPosition: Vec3?
    var targetHit = false
    var nextCast: [String: Double] = [:]
    var gcdUntil: Double = 0
    var corpse: (id: EntityID, position: Vec3, since: Double)?
    var lootOpenedAt: Double?
    var triedEquip: Set<UInt64> = []
    var camp: Vec3?
    // Quests.
    var questRequestPending = false
    // Social.
    var nextSay: Double = 0
    var nextWhisper: Double = 0
    var nextGroupChat: Double = 0
    var nextGuildChat: Double = 0
    var nextGroupThink: Double = 0
    var chatSequence = 0
    var handledGroupInvite = false
    var handledGuildInvite = false
    var guildFounder = false
    var guildCreated = false
    var guildInviteNext = 1
    var nextGuildInvite: Double = 0
    var wasGrouped = false
    var wasInGuild = false
    // Instances (BotInstances.swift).
    /// What a driver told it to do instead of its profile's activities (nil: its profile).
    public var directive: BotDirective?
    /// Answer queue pops' ready checks by itself, and with what.
    public var autoReady = true
    public var readyAnswer = true
    var answeredProposal: UInt32?
    // Requests in flight: kind and request number → send time (monotonic seconds).
    var sent: [String: [UInt32: Double]] = [:]
    var targetRequests: UInt32 = 0
    /// Script steps waiting on a reply ("kind#request"), and the answers (accepted) that came.
    var scriptWatch: Set<String> = []
    var scriptReplies: [String: Bool] = [:]
    // Traffic of the current connection (its counters restart with each connection).
    var trafficClient: ObjectIdentifier?
    var trafficBase = (bytesIn: 0, bytesOut: 0, snapshots: 0)
    var nextTraffic: Double = 0

    /// Opt-in client telemetry, as a game client would send it (`AcroBots --telemetry <url>`; docs/LiveOps.md).
    public var telemetry: TelemetryClient?

    public init(identity: BotIdentity, profile: BotProfile, authority: any BotAuthority, metrics: SwarmMetrics, roster: BotRoster,
                protocolVersion: UInt32 = 1) {
        self.identity = identity
        self.profile = profile
        self.authority = authority
        self.metrics = metrics
        self.roster = roster
        self.protocolVersion = protocolVersion
        rng = BotRandom(seed: 0x9E37_79B9 &* UInt64(identity.index + 1))
        guildFounder = identity.index % 25 == 0 && rng.unit() < profile.guildChance
        if let path = profile.script {
            do {
                script = try BotScript(playtest: Playtest(contentsOf: URL(fileURLWithPath: path)), repeats: profile.scriptRepeat)
            } catch {
                metrics.error("script.load")
            }
        }
    }

    public var isPlaying: Bool { state == .playing }
    public var player: Entity? { gameplay?.player }
    public var position: Vec3? { player.flatMap { world?.get(Transform.self, for: $0)?.position } }

    // MARK: Connecting

    /// Gets a ticket and starts connecting.
    public func start(now: Double) {
        state = .connecting
        connectStarted = now
        do {
            let ticket = try authority.ticket(for: identity, previous: nil)
            try connect(ticket)
        } catch {
            metrics.error("login")
            state = .lost
            lostSince = now
        }
    }

    func connect(_ ticket: BotTicket) throws {
        guard let address = ticket.addresses.compactMap(NetServerAddress.init).first(where: { !$0.isWebSocket }) ?? ticket.addresses.compactMap(NetServerAddress.init).first
        else { throw BotError("no address in \(ticket.addresses)") }
        let world = World()
        let (transport, server) = try makeTransport(address)
        let client = NetClient(world: world, transport: transport, server: server, security: ticket.token.map { .connectToken($0) } ?? .insecureDevelopment)
        tune(client)
        let messages = NetClientMessages(client: client, protocolVersion: protocolVersion)
        messages.onUpdateRequired = { [weak metrics] _ in metrics?.error("updateRequired") }
        let gameplay = NetGameplayClient(messages: messages, world: world)
        let zone = NetZoneClient(world: world, client: client, messages: messages, verifyCertificate: false)
        zone.makeTransport = { [unowned self] in try makeTransport($0) }
        zone.configure = { [unowned self] in tune($0) }
        zone.onSwitch = { [weak metrics, weak self] id in
            metrics?.edit { $0.zoneSwitches += 1 }
            self?.telemetry?.record("zone.change", data: ["zone": id])
        }
        zone.onRedirect = { [weak metrics] _ in metrics?.edit { $0.redirects += 1 } }
        self.world = world
        self.gameplay = gameplay
        self.zone = zone
        token = ticket.token
        hook(gameplay)
    }

    func tune(_ client: NetClient) {
        client.interpolationDelay = 0.15
        client.historyLength = historyLength
        client.connectTimeout = 15
        client.timeout = 10
        // A bot draws nothing and simulates nothing: what it doesn't read isn't decoded or kept.
        client.ignoredComponents = Self.ignoredComponents
    }

    /// Replicated components a bot never decodes (the avatars' look and controller).
    public static var ignoredComponents: Set<String> = ["MeshRenderer", "CharacterController", "Skin", "Animator"]

    /// Reconnects after the connection was lost (through the authority: a reconnect token from
    /// the world service, a fresh one otherwise), keeping the world.
    func retry(now: Double) {
        guard now - lostSince >= 1 else { return }
        lostSince = now
        do {
            let ticket = try authority.ticket(for: identity, previous: token)
            if let zone, everConnected {
                guard let token = ticket.token ?? token else {
                    try connect(ticket)
                    state = .connecting
                    return
                }
                try zone.reconnect(zone: ticket.zone, addresses: ticket.addresses, token: token)
                self.token = ticket.token
                metrics.edit { $0.reconnects += 1 }
            } else {
                try connect(ticket)
            }
            state = .connecting
            connectStarted = now
        } catch {
            metrics.error("reconnect")
        }
    }

    public func stop() {
        telemetry?.end(timeout: 1)
        telemetry = nil
        zone?.disconnect()
        roster.remove(identity.name)
        state = .stopped
    }

    // MARK: The frame

    /// One frame: the network, then (every `thinkInterval`) a decision, then inputs and chat.
    public func update(dt: Double, now: Double) {
        switch state {
        case .waiting, .stopped: return
        case .lost:
            retry(now: now)
            if state == .lost { return }
        default: break
        }
        guard let zone else { return }
        for event in zone.update(dt: dt) {
            switch event {
            case .connected:
                if state != .playing {
                    metrics.edit {
                        $0.connects += 1
                        $0.requestLatency["connect", default: LatencyHistogram()].record((now - connectStarted) * 1000)
                    }
                }
                everConnected = true
                state = .playing
                roster.add(identity.name)
            case .disconnected(let reason):
                metrics.edit { $0.disconnects["\(reason)", default: 0] += 1 }
                roster.remove(identity.name)
                state = .lost
                lostSince = now
                return
            case .message:
                break
            }
        }
        if case .connectToken(let current) = zone.client.security { token = current }
        gameplay?.update()
        sampleTraffic(now: now)
        guard state == .playing, let world, let player = gameplay?.player, world.isAlive(player),
              let here = world.get(Transform.self, for: player)?.position else { return }
        if home == nil { home = here }
        let dead = world.get(Health.self, for: player)?.dead ?? false
        if dead && !wasDead {
            metrics.edit { $0.deaths += 1 }
            telemetry?.record("death")
        }
        telemetry?.frame(dt: dt)
        wasDead = dead
        answerProposals()
        if let directive, !dead {
            runDirective(directive, now: now, here: here)
        } else if directive != nil {
            move = Vec2(0, 0)
        } else if script != nil, !dead {
            // A script runs every frame (its steps are frames).
            script!.step(self, now: now, here: here)
        } else if now >= nextThink {
            nextThink = now + profile.thinkInterval * (0.8 + 0.4 * rng.double())
            if dead {
                move = Vec2(0, 0)
            } else {
                think(now: now, here: here)
            }
            social(now: now, here: here)
        }
        // The server stops an avatar whose client is silent for half a second: resend the move.
        if move != lastInputMove || now - lastInputSent >= 0.2 {
            zone.sendInput(NetCharacterInput(move: move).encoded())
            lastInputMove = move
            lastInputSent = now
        }
        // Send this frame's requests and inputs now (the client flushed in zone.update, before them).
        zone.client.flush()
    }

    func sampleTraffic(now: Double) {
        guard now >= nextTraffic, let client = zone?.client else { return }
        nextTraffic = now + 1
        let id = ObjectIdentifier(client)
        if trafficClient != id {
            trafficClient = id
            trafficBase = (0, 0, 0)
        }
        let stats = client.connectionStats
        let current = (bytesIn: stats?.bytesReceived ?? 0, bytesOut: stats?.bytesSent ?? 0, snapshots: client.stats.snapshots)
        let base = trafficBase
        trafficBase = current
        metrics.edit {
            $0.bytesIn += max(0, current.bytesIn - base.bytesIn)
            $0.bytesOut += max(0, current.bytesOut - base.bytesOut)
            $0.snapshots += max(0, current.snapshots - base.snapshots)
            if let rtt = stats?.rtt { $0.rtt.record(rtt * 1000) }
        }
    }

    // MARK: Requests

    func sentRequest(_ kind: String, _ request: UInt32, now: Double) {
        sent[kind, default: [:]][request] = ProcessUsage.monotonic()
        metrics.request(kind)
        // Forget requests that were never answered (a lost connection) so the map stays small.
        if sent[kind]!.count > 64 { sent[kind] = sent[kind]!.filter { ProcessUsage.monotonic() - $0.value < 30 } }
    }

    func replied(_ kind: String, _ request: UInt32, accepted: Bool, failure: String) {
        if scriptWatch.remove("\(kind)#\(request)") != nil { scriptReplies["\(kind)#\(request)"] = accepted }
        guard let at = sent[kind]?.removeValue(forKey: request) else { return }
        metrics.reply(kind, ms: (ProcessUsage.monotonic() - at) * 1000, accepted: accepted, reason: failure)
    }

    func hook(_ gameplay: NetGameplayClient) {
        gameplay.abilities?.onReply = { [unowned self] reply, _ in
            metrics.reply("cast", ms: (gameplay.abilities?.stats.lastReplyDelay ?? 0) * 1000, accepted: reply.accepted, reason: reply.failure)
            if scriptWatch.remove("cast#0") != nil { scriptReplies["cast#0"] = reply.accepted }
        }
        gameplay.targets?.onReply = { [unowned self] reply in replied("target", reply.request, accepted: reply.accepted, failure: reply.failure) }
        gameplay.loot?.onReply = { [unowned self] reply, _ in replied("loot", reply.request, accepted: reply.accepted, failure: reply.failure) }
        gameplay.loot?.onWindow = { [unowned self] window in receiveLoot(window) }
        gameplay.inventory?.onReply = { [unowned self] reply, request in
            replied("inventory", reply.request, accepted: reply.accepted, failure: reply.failure)
            if reply.accepted, request.op == .equip { metrics.edit { $0.equipped += 1 } }
            if reply.accepted, request.op == .loot { metrics.edit { $0.itemsLooted += 1 } }
        }
        gameplay.quests?.onReply = { [unowned self] reply, request in
            replied("quest", reply.request, accepted: reply.accepted, failure: reply.failure)
            questRequestPending = false
            if reply.accepted, request.op == .accept { metrics.edit { $0.questsAccepted += 1 } }
            if reply.accepted, request.op == .turnIn {
                metrics.edit { $0.questsTurnedIn += 1 }
                telemetry?.record("quest.complete", data: ["quest": request.quest])
            }
        }
        if let social = gameplay.social {
            social.chatCapacity = 16
            social.onReply = { [unowned self] reply in
                let kind = sent["chat"]?[reply.request] != nil ? "chat" : "social"
                replied(kind, reply.request, accepted: reply.accepted, failure: reply.failure)
            }
            social.onChat = { [unowned self] message in receiveChat(message) }
        }
    }

    // MARK: Deciding

    func think(now: Double, here: Vec3) {
        if activity == nil || now - activityStarted > profile.activityTimeout {
            pickActivity(now: now, here: here)
        }
        guard let activity else { return }
        var done = false
        switch activity {
        case .wander:
            if activityGoal == nil {
                let center = home ?? here
                let a = Float(rng.double() * 2 * .pi), r = profile.wanderRadius * Float(rng.double()).squareRoot()
                activityGoal = center + Vec3(cosf(a) * r, 0, sinf(a) * r)
            }
            done = walk(to: activityGoal!, from: here, within: 2)
        case .patrol:
            let points = profile.patrol.filter { $0.count >= 2 }
            if points.isEmpty { done = true; break }
            let p = points[patrolIndex % points.count]
            if walk(to: Vec3(p[0], here.y, p[1]), from: here, within: 2) {
                patrolIndex += 1
                done = patrolIndex % points.count == 0
            }
        case .fight:
            fight(now: now, here: here)
            done = killsThisActivity >= 2 && corpse == nil
        case .quest:
            done = quest(now: now, here: here)
        case .crossZone:
            if activityGoal == nil {
                let xs = profile.crossZoneX.sorted()
                let low = xs.first ?? -150, high = xs.last ?? 150
                let x = here.x < (low + high) / 2 ? high : low
                activityGoal = Vec3(x, here.y, here.z + Float(rng.double() * 40 - 20))
            }
            done = walk(to: activityGoal!, from: here, within: 3)
        case .idle:
            move = Vec2(0, 0)
            done = now >= activityUntil
        }
        if done { self.activity = nil }
    }

    func pickActivity(now: Double, here: Vec3) {
        let choices = BotProfile.Activity.allCases.map { ($0, profile.weight($0)) }.filter { $0.1 > 0 }
        let total = choices.reduce(0) { $0 + $1.1 }
        var pick = BotProfile.Activity.idle
        if total > 0 {
            var u = rng.double() * total
            for (a, w) in choices {
                if u < w {
                    pick = a
                    break
                }
                u -= w
            }
        }
        activity = pick
        activityStarted = now
        activityGoal = nil
        activityUntil = now + 5 + rng.double() * 15
        killsThisActivity = 0
        patrolIndex = 0
        camp = nil
        clearTarget()
        metrics.edit { $0.activities[pick.rawValue, default: 0] += 1 }
    }

    /// Sets the move toward `goal`; true once within `within` meters (and stops).
    @discardableResult
    func walk(to goal: Vec3, from here: Vec3, within: Float) -> Bool {
        let d = Vec2(goal.x - here.x, goal.z - here.z)
        let distance = (d.x * d.x + d.y * d.y).squareRoot()
        if distance <= within {
            move = Vec2(0, 0)
            return true
        }
        move = d / distance * profile.speed
        return false
    }

    func distance(_ a: Vec3, _ b: Vec3) -> Float {
        let d = Vec2(a.x - b.x, a.z - b.z)
        return (d.x * d.x + d.y * d.y).squareRoot()
    }

    /// The nearest entity named `name` (alive, when it has Health) within `range`.
    func nearest(named name: String, from here: Vec3, range: Float, alive: Bool = true) -> (Entity, Vec3)? {
        guard let world else { return nil }
        var best: (Entity, Vec3, Float)?
        world.query(Name.self, Transform.self) { entity, n, t in
            guard n.value == name else { return }
            if alive, world.get(Health.self, for: entity)?.dead == true { return }
            let d = distance(t.position, here)
            if d <= range, d < (best?.2 ?? .infinity) { best = (entity, t.position, d) }
        }
        return best.map { ($0.0, $0.1) }
    }

    /// The nearest camp (an entity named "Camp …"), else nil.
    func nearestCamp(from here: Vec3) -> Vec3? {
        guard let world else { return nil }
        var camps: [Vec3] = []
        world.query(Name.self, Transform.self) { _, n, t in if n.value.hasPrefix("Camp ") { camps.append(t.position) } }
        guard !camps.isEmpty else { return nil }
        // Mostly the nearest, sometimes a random one (spreads the bots over the map).
        if rng.double() < 0.3 { return camps[Int(rng.next() % UInt64(camps.count))] }
        return camps.min { distance($0, here) < distance($1, here) }
    }

    func clearTarget() {
        target = nil
        targetID = nil
        targetPosition = nil
        targetHit = false
    }

    // MARK: Fighting and looting

    func fight(now: Double, here: Vec3) {
        guard let world, let gameplay else { return }
        // Loot the last kill first.
        if let corpse {
            if now - corpse.since > 15 {
                self.corpse = nil
                lootOpenedAt = nil
            } else if lootOpenedAt == nil {
                if walk(to: corpse.position, from: here, within: 3) {
                    let request = gameplay.loot?.open(corpse.id) ?? 0
                    sentRequest("loot", request, now: now)
                    lootOpenedAt = now
                }
            } else if now - lootOpenedAt! > 3 {
                // No window came (nothing left, someone else's): move on.
                self.corpse = nil
                lootOpenedAt = nil
            }
            return
        }
        equipGear(now: now)
        // A target: keep it while alive, else pick the nearest mob.
        if let t = target, !(world.isAlive(t) && world.get(Health.self, for: t)?.dead == false) {
            if targetHit {
                metrics.edit { $0.kills += 1 }
                killsThisActivity += 1
                if let id = targetID, let p = targetPosition, rng.double() < profile.lootChance { corpse = (id, p, now) }
            }
            clearTarget()
            return
        }
        if target == nil {
            if let (mob, p) = nearest(named: profile.mobName, from: here, range: 40) {
                if let failure = gameplay.targets?.setTarget(mob) {
                    metrics.edit { $0.refusals["target.local.\(failure)", default: 0] += 1 }
                } else {
                    targetRequests &+= 1
                    sentRequest("target", targetRequests, now: now)
                    target = mob
                    targetID = world.id(of: mob)
                    targetPosition = p
                }
            } else {
                if camp == nil { camp = nearestCamp(from: here) ?? (home ?? here) + Vec3(Float(rng.double() * 80 - 40), 0, Float(rng.double() * 80 - 40)) }
                if walk(to: camp!, from: here, within: 8) { camp = nil }
            }
            return
        }
        guard let target, let p = world.get(Transform.self, for: target)?.position else { return }
        targetPosition = p
        let d = distance(p, here)
        if d > 25 {
            walk(to: p, from: here, within: 20)
        } else {
            move = Vec2(0, 0)
        }
        guard d <= 30, now >= gcdUntil else { return }
        for ability in profile.abilities where now >= nextCast[ability.key] ?? 0 {
            guard gameplay.abilities?.player != nil else { break }
            gameplay.abilities?.cast(ability.key, target: target)
            metrics.request("cast")
            targetHit = true
            nextCast[ability.key] = now + ability.every
            gcdUntil = now + 1.6
            break
        }
    }

    func receiveLoot(_ window: LootWindow) {
        guard let gameplay, let corpse = window.corpse else { return }
        metrics.edit { $0.lootWindows += 1 }
        let now = ProcessUsage.monotonic()
        if !window.closed {
            var taking = false
            for item in window.items where !item.locked && (window.mayTakeShared || item.personal) {
                let request = gameplay.inventory?.loot(from: corpse, index: Int(item.index)) ?? 0
                sentRequest("inventory", request, now: now)
                taking = true
                break   // one at a time: indices shift after a take; the window updates
            }
            if !taking {
                if window.money > 0 {
                    sentRequest("loot", gameplay.loot?.takeMoney(corpse) ?? 0, now: now)
                }
                sentRequest("loot", gameplay.loot?.close() ?? 0, now: now)
                self.corpse = nil
                lootOpenedAt = nil
            }
        } else {
            self.corpse = nil
            lootOpenedAt = nil
        }
    }

    /// Equips gear from the bags (each instance tried once) and destroys junk when the backpack is nearly full.
    func equipGear(now: Double) {
        guard let inventory = gameplay?.inventory, let items = inventory.inventory?.allItems else { return }
        for entry in items where !entry.location.isEquipment && !triedEquip.contains(entry.item.id) {
            guard profile.gear.isEmpty || profile.gear.contains(entry.item.item) else { continue }
            triedEquip.insert(entry.item.id)
            if rng.double() < profile.equipChance {
                sentRequest("inventory", inventory.equip(from: entry.location), now: now)
                return
            }
        }
        let backpack = inventory.inventory?.containers.first
        let used = backpack?.slots.filter { $0 != nil }.count ?? 0
        if let size = backpack?.slots.count, size > 0, used >= size - 2,
           let junk = items.first(where: { !$0.location.isEquipment && profile.junk.contains($0.item.item) }) {
            sentRequest("inventory", inventory.destroy(at: junk.location), now: now)
        }
    }

    // MARK: Quests

    /// Takes the quest, kills for it, turns it in; true when done.
    func quest(now: Double, here: Vec3) -> Bool {
        guard let quests = gameplay?.quests, let world else { return true }
        if questRequestPending { return false }
        let progress = quests.progress(of: profile.questID)
        if progress == nil || progress?.status == .ready {
            guard let (npc, p) = nearest(named: profile.questGiver, from: here, range: 2000, alive: false) else { return true }
            if walk(to: p, from: here, within: 4) {
                let id = world.id(of: npc)
                let request = progress == nil ? quests.accept(profile.questID, from: id) : quests.turnIn(profile.questID, at: id)
                sentRequest("quest", request, now: now)
                questRequestPending = true
                if progress?.status == .ready { return true }
            }
            return false
        }
        if progress?.status == .failed {
            sentRequest("quest", quests.abandon(profile.questID), now: now)
            return true
        }
        fight(now: now, here: here)
        return false
    }

    // MARK: Social

    func nextTime(_ now: Double, perMinute: Double) -> Double {
        guard perMinute > 0 else { return .infinity }
        return now + -log(max(1e-6, rng.double())) * 60 / perMinute
    }

    func social(now: Double, here: Vec3) {
        guard let social = gameplay?.social else { return }
        if nextSay == 0 {
            nextSay = nextTime(now, perMinute: profile.chat.sayPerMinute)
            nextWhisper = nextTime(now, perMinute: profile.chat.whisperPerMinute)
            nextGroupChat = nextTime(now, perMinute: profile.chat.groupPerMinute)
            nextGuildChat = nextTime(now, perMinute: profile.chat.guildPerMinute)
            nextGroupThink = now + 5 + rng.double() * 10
        }
        func chat(_ channel: ChatChannel, to target: String = "") {
            chatSequence += 1
            let text = "lt \(chatSequence) \(String(format: "%.3f", Date().timeIntervalSince1970))"
            let request = social.say(text, on: channel, to: target)
            sentRequest("chat", request, now: now)
            metrics.edit { $0.chatSent[channel.rawValue, default: 0] += 1 }
        }
        if now >= nextSay {
            nextSay = nextTime(now, perMinute: profile.chat.sayPerMinute)
            chat(.say)
        }
        if now >= nextWhisper {
            nextWhisper = nextTime(now, perMinute: profile.chat.whisperPerMinute)
            let others = roster.online
            if others.count > 1 {
                var name = others[Int(rng.next() % UInt64(others.count))]
                if name == identity.name { name = others[(others.firstIndex(of: name)! + 1) % others.count] }
                chat(.whisper, to: name)
            }
        }
        let grouped = social.group != nil
        if grouped && !wasGrouped { metrics.edit { $0.groupsJoined += 1 } }
        wasGrouped = grouped
        if now >= nextGroupChat {
            nextGroupChat = nextTime(now, perMinute: profile.chat.groupPerMinute)
            if grouped { chat(.party) }
        }
        let inGuild = social.guild != nil
        if inGuild && !wasInGuild { metrics.edit { $0.guildsJoined += 1 } }
        wasInGuild = inGuild
        if now >= nextGuildChat {
            nextGuildChat = nextTime(now, perMinute: profile.chat.guildPerMinute)
            if inGuild { chat(.guild) }
        }
        // Groups: invite someone nearby now and then, answer invites, leave sometimes.
        if social.groupInvite != nil {
            if !handledGroupInvite {
                handledGroupInvite = true
                let accept = rng.double() < profile.acceptGroupChance
                sentRequest("social", social.request(accept ? .groupAccept : .groupDecline), now: now)
            }
        } else {
            handledGroupInvite = false
        }
        if now >= nextGroupThink {
            nextGroupThink = now + 10
            if !grouped, rng.double() < profile.groupChance / 6, let name = nearbyBot(from: here) {
                sentRequest("social", social.request(.groupInvite, target: name), now: now)
                metrics.edit { $0.groupInvites += 1 }
            } else if grouped, rng.double() < 0.02 {
                sentRequest("social", social.request(.groupLeave), now: now)
            }
        }
        // Guilds: a founder makes one and invites its block of 25; members answer.
        if guildFounder, !guildCreated, !inGuild {
            guildCreated = true
            sentRequest("social", social.request(.guildCreate, target: "Guild" + BotIdentity.letters(identity.index / 25)), now: now)
            metrics.edit { $0.guildsCreated += 1 }
            nextGuildInvite = now + 3
        }
        if guildFounder, inGuild, now >= nextGuildInvite, guildInviteNext < 25 {
            nextGuildInvite = now + 1
            let name = BotIdentity(index: identity.index + guildInviteNext).name
            if roster.contains(name) {
                sentRequest("social", social.request(.guildInvite, target: name), now: now)
                guildInviteNext += 1
            }
        }
        if social.guildInvite != nil {
            if !handledGuildInvite {
                handledGuildInvite = true
                let accept = rng.double() < max(profile.guildChance, 0.5)
                sentRequest("social", social.request(accept ? .guildAccept : .guildDecline), now: now)
            }
        } else {
            handledGuildInvite = false
        }
    }

    /// A bot of the swarm whose character is in view (else any online one).
    func nearbyBot(from here: Vec3) -> String? {
        guard let world else { return nil }
        var best: (String, Float)?
        world.query(Name.self, Transform.self) { entity, n, t in
            guard n.value != identity.name, n.value.hasPrefix("Bot"), roster.contains(n.value) else { return }
            let d = distance(t.position, here)
            if d < (best?.1 ?? 60) { best = (n.value, d) }
        }
        return best?.0
    }

    func receiveChat(_ message: ChatMessage) {
        guard !message.echo else { return }
        let parts = message.text.split(separator: " ")
        guard parts.count == 3, parts[0] == "lt", let sentAt = Double(parts[2]) else { return }
        let ms = max(0, (Date().timeIntervalSince1970 - sentAt) * 1000)
        metrics.edit {
            $0.chatReceived[message.channel.rawValue, default: 0] += 1
            $0.chatDelivery[message.channel.rawValue, default: LatencyHistogram()].record(ms)
        }
    }
}

/// SplitMix64, per bot.
struct BotRandom {
    var state: UInt64
    init(seed: UInt64) { state = seed }
    mutating func next() -> UInt64 {
        state &+= 0x9E37_79B9_7F4A_7C15
        var z = state
        z = (z ^ (z >> 30)) &* 0xBF58_476D_1CE4_E5B9
        z = (z ^ (z >> 27)) &* 0x94D0_49BB_1331_11EB
        return z ^ (z >> 31)
    }
    mutating func double() -> Double { Double(next() >> 11) / Double(1 << 53) }
    mutating func unit() -> Double { double() }
}
