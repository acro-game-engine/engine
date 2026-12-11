import Engine
import Foundation

#if canImport(Darwin) || canImport(Glibc)

// Multi-zone worlds (ACRO_NEEDS 16; docs/Server.md "Multi-zone worlds"):
//
//   GameRunner world run --world world.json [--database <url>] [--dev-tokens] [--log-dir <dir>] [--no-start]
//       the world service: starts the zone servers, restarts crashed ones, runs the social hub,
//       answers /healthz, /v1/status, /v1/locate, /v1/reconnect (and /v1/dev/token with --dev-tokens).
//   GameRunner world seed --world world.json --owner character-1 --name Alice --at -20,0 [--items 5] [--money 100] [--database <url>]
//       stores a character at a position (it logs in on the zone that owns it) with a test kit.
//   GameRunner world verify --world world.json --owner character-1 [--owner …] --items 5 --money 100 [--database <url>]
//       checks the database after a chaos run: kits conserved, instance ids unique, presence settled.
//   GameRunner <module> [scene] --zone-bot --world-service http://127.0.0.1:9090 --owner character-1 --name Alice [bot options]
//       a headless player of a multi-zone world (ZoneBot below) that walks, casts, groups and
//       whispers on a script and writes what it saw as JSON (--report).

@MainActor
enum ZoneWorldCommand {
    static let usage = """
        Usage: GameRunner world run --world <world.json> [--database <url>] [--dev-tokens] [--log-dir <dir>] [--no-start]
               GameRunner world seed --world <world.json> --owner <key> --name <name> --at <x,z> [--items 5] [--money 100] [--database <url>]
               GameRunner world verify --world <world.json> --owner <key> [--owner <key>…] [--items 5] [--money 100] [--database <url>]
        The token key comes from ACRO_TOKEN_KEY, the database from --database or ACRO_DATABASE_URL.
        """

    static func run(_ arguments: [String]) -> Int32 {
        var rest = arguments[...]
        guard let verb = rest.popFirst() else {
            print(usage)
            return 2
        }
        var worldPath: String?
        var database: String?
        var devTokens = false
        var logDir: String?
        var start = true
        var owners: [String] = []
        var name: String?
        var at: (Float, Float)?
        var items = 5
        var money = 100
        var gm = GMEndpointOptions()
        while let flag = rest.popFirst() {
            func value() -> String {
                guard let v = rest.popFirst() else { fail("\(flag) needs a value") }
                return v
            }
            if GMEndpointOptions.flags.contains(flag) {
                do { _ = try gm.apply(flag: flag, value: value) } catch { fail("\(error)") }
                continue
            }
            switch flag {
            case "--world": worldPath = value()
            case "--database": database = value()
            case "--dev-tokens": devTokens = true
            case "--log-dir": logDir = value()
            case "--no-start": start = false
            case "--owner": owners.append(value())
            case "--name": name = value()
            case "--at":
                let parts = value().split(separator: ",").compactMap { Float($0) }
                guard parts.count == 2 else { fail("--at needs x,z") }
                at = (parts[0], parts[1])
            case "--items": items = Int(value()) ?? 5
            case "--money": money = Int(value()) ?? 100
            default: fail("unknown option \(flag)\n\(usage)")
            }
        }
        guard let worldPath else { fail("--world <world.json> is required\n\(usage)") }
        do {
            switch verb {
            case "run":
                guard let key = DedicatedServerOptions().resolvedTokenKey() else { fail("the world service needs ACRO_TOKEN_KEY") }
                let service = try WorldService(configPath: worldPath, tokenKey: key)
                service.devTokens = devTokens
                service.logDirectory = logDir
                service.startsServers = start
                service.gmOptions = gm
                try service.open(databaseURL: database)
                return try service.run()
            case "seed":
                guard let owner = owners.first, let at else { fail("seed needs --owner and --at") }
                let stores = try openStores(database)
                return try seed(stores, owner: owner, name: name ?? owner, at: at, items: items, money: money)
            case "verify":
                guard !owners.isEmpty else { fail("verify needs --owner") }
                let stores = try openStores(database)
                return try verify(stores, config: try ZoneWorldConfig.load(path: worldPath), owners: owners, items: items, money: money)
            default:
                print(usage)
                return 2
            }
        } catch {
            fail("world \(verb): \(error)")
        }
    }

    static func openStores(_ database: String?) throws -> GameplayStores {
        var options = DedicatedServerOptions()
        options.databaseURL = database
        guard GameplayStores.databaseURL(options: options) != nil, let stores = try GameplayStores.make(options: options, saves: SaveGames(app: "AcroWorld"),
                                                                                                        log: ServerLog(format: .json)) else {
            throw ServerError("needs the database (--database or ACRO_DATABASE_URL)")
        }
        return stores
    }

    /// A character at `at` with a kit of `items` tokens and `money`, offline (it logs in where it stands).
    static func seed(_ stores: GameplayStores, owner: String, name: String, at: (Float, Float), items: Int, money: Int) throws -> Int32 {
        guard let characters = stores.characters, let transactional = characters as? (any GameplayTransactionStore & ZonePresenceStore) else {
            throw ServerError("the store can't seed characters")
        }
        var record = try characters.loadCharacter(owner: owner) ?? CharacterRecord(owner: owner)
        let expected = record.revision
        record.revision += 1
        record.position = [at.0, 0.05, at.1]
        record.savedAt = Date().timeIntervalSince1970
        var transaction = GameplayTransaction(characters: [CharacterCommit(record: record, expectedRevision: expected, reason: "seed")])
        if try stores.inventory.load(owner: owner) == nil {
            var inventory = Inventory(owner: owner, backpackSize: 16, bagSlotCount: 0, money: money)
            let first = try stores.inventory.allocateInstanceIDs(items)
            for i in 0..<items { inventory.containers[0].slots[i] = ItemInstance(id: first + UInt64(i), item: "token") }
            inventory.revision = 1
            transaction.inventories = [InventoryCommit(owner: owner, expectedRevision: 0, inventory: inventory, reason: "seed")]
        }
        if let row = try transactional.loadPresence(owner: owner), row.state != .offline {
            transaction.presence = [ZonePresenceCommit(presence: row.next(zone: "", state: .offline), expectedEpoch: row.epoch, reason: "seed")]
        }
        try transactional.commit(transaction)
        print(#"{"event":"world.seeded","owner":"\#(owner)","name":"\#(name)","x":\#(at.0),"z":\#(at.1)}"#)
        return 0
    }

    struct Verification: Codable {
        var owner: String
        var items: Int
        var uniqueIDs: Int
        var money: Int
        var presence: String
        var zone: String
        var epoch: UInt64
        var position: [Float]
        var ok: Bool
        var problems: [String]
    }

    /// After a chaos run: every kit conserved (count, money), instance ids unique across the kits,
    /// presence settled (active on one zone or offline, never stuck transferring), a record each.
    static func verify(_ stores: GameplayStores, config: ZoneWorldConfig, owners: [String], items: Int, money: Int) throws -> Int32 {
        guard let presence = stores.characters as? (any ZonePresenceStore) else { throw ServerError("no presence store") }
        var results: [Verification] = []
        var seen: [UInt64: String] = [:]
        for owner in owners {
            var problems: [String] = []
            let inventory = try stores.inventory.load(owner: owner)
            let tokens = inventory?.allItems.filter { $0.item.item == "token" } ?? []
            let count = tokens.reduce(0) { $0 + $1.item.count }
            var unique = 0
            for token in tokens {
                if let other = seen[token.item.id] { problems.append("instance \(token.item.id) also held by \(other)") } else { unique += 1 }
                seen[token.item.id] = owner
            }
            if count != items { problems.append("\(count) tokens, seeded \(items)") }
            if (inventory?.money ?? -1) != money { problems.append("money \(inventory?.money ?? -1), seeded \(money)") }
            let row = try presence.loadPresence(owner: owner)
            if row?.state == .transferring { problems.append("stuck transferring to \(row?.target ?? "?")") }
            let record = try stores.characters?.loadCharacter(owner: owner)
            if record == nil { problems.append("no character record") }
            results.append(Verification(owner: owner, items: count, uniqueIDs: unique, money: inventory?.money ?? -1, presence: row?.state.rawValue ?? "none",
                                        zone: row?.zone ?? "", epoch: row?.epoch ?? 0, position: record?.position ?? [], ok: problems.isEmpty, problems: problems))
        }
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.sortedKeys]
        for result in results { print(String(decoding: try encoder.encode(result), as: UTF8.self)) }
        return results.allSatisfy(\.ok) ? 0 : 1
    }
}

// MARK: Bot

/// A scripted headless player of a multi-zone world (`--zone-bot`): gets a token from the world
/// service (`/v1/dev/token`), follows the zone handoffs (`NetZoneClient`), reconnects through
/// `/v1/reconnect` when its zone server dies, and records what the proof needs.
@MainActor
final class ZoneBot {
    struct Options {
        var worldService = "http://127.0.0.1:9090"
        var owner = ""
        var name = ""
        var account: UInt64 = 1
        var duration = 30.0
        var speed: Float = 3
        /// Walk to this point (x, z) from `walkAt` seconds.
        var walk: (Float, Float)?
        var walkAt = 0.0
        /// Walk back and forth between these x values (at the start's z), from `walkAt`.
        var patrol: (Float, Float)?
        /// Walk a circle of this radius around where it logged in.
        var circle: Float?
        var casts: [(ability: String, at: Double)] = []
        var invite: (name: String, at: Double)?
        var acceptInvites = false
        var whisper: String?
        var whisperEvery = 1.0
        var watch: String?
        var report: String?
    }

    struct Report: Codable {
        struct Cast: Codable {
            var ability: String
            var requestedAt: Double
            var requestedZone: String
            var accepted: Bool?
            var ticks = 0
            var ticksByZone: [String: Int] = [:]
            var succeeded = false
            var succeededAt: Double?
            var succeededZone: String?
            var ended: String?
        }
        var name: String
        var owner: String
        var zones: [String] = []
        var switches: [[String: String]] = []
        var redirects = 0
        var reconnects = 0
        var disconnects: [String] = []
        var walkedMeters: Float = 0
        var finalPosition: [Float] = []
        var watch: String?
        var watchFirstSeen: Double?
        var watchFramesMissing = 0
        var watchMaxGapMs: Double = 0
        var watchMaxGapNearSwitchMs: Double = 0
        var watchUpdates = 0
        /// Wall-clock intervals (Unix seconds) the watched character was missing from this client's world.
        var watchMissing: [[Double]] = []
        /// The watched character left (logged out) before this client did: its last absence isn't a gap.
        var watchGoneAtEnd = false
        /// Gaps over 100 ms between the watched character's position updates while it was moving: [wall time, ms].
        var watchGaps: [[Double]] = []
        /// Wall-clock times of this client's switches.
        var switchWallTimes: [Double] = []
        var casts: [Cast] = []
        var whispersSent = 0
        var whispersReceived = 0
        var whisperMs: [Double] = []
        var whisperMeanMs: Double = 0
        var whisperP95Ms: Double = 0
        var whisperMaxMs: Double = 0
        var groupSize = 0
        var groupSizeAtSwitches: [Int] = []
    }

    let module: GameModule
    let sceneURL: URL?
    let options: Options
    private(set) var report: Report
    private var world: World!
    private var zone: NetZoneClient!
    private var gameplay: NetGameplayClient?
    private var token: NetConnectToken?
    private var lastAddresses: [String] = []

    init(module: GameModule, sceneURL: URL?, options: Options) {
        self.module = module
        self.sceneURL = sceneURL
        self.options = options
        report = Report(name: options.name, owner: options.owner)
        report.watch = options.watch
    }

    static func parse(_ arguments: [String]) -> Options {
        var o = Options()
        var rest = arguments[...]
        func at(_ text: String) -> (String, Double) {
            let parts = text.split(separator: "@", maxSplits: 1).map(String.init)
            return (parts[0], parts.count > 1 ? Double(parts[1]) ?? 0 : 0)
        }
        while let flag = rest.popFirst() {
            func value() -> String {
                guard let v = rest.popFirst() else { fail("\(flag) needs a value") }
                return v
            }
            func pair(_ text: String) -> (Float, Float) {
                let parts = text.split(separator: ",").compactMap { Float($0) }
                guard parts.count == 2 else { fail("\(flag) needs a,b") }
                return (parts[0], parts[1])
            }
            switch flag {
            case "--world-service": o.worldService = value()
            case "--owner": o.owner = value()
            case "--name": o.name = value()
            case "--account": o.account = UInt64(value()) ?? 1
            case "--duration": o.duration = Double(value()) ?? 30
            case "--speed": o.speed = Float(value()) ?? 3
            case "--walk": o.walk = pair(value())
            case "--walk-at": o.walkAt = Double(value()) ?? 0
            case "--patrol": o.patrol = pair(value())
            case "--circle": o.circle = Float(value())
            case "--cast": o.casts.append(at(value()))
            case "--invite": o.invite = at(value())
            case "--accept-invites": o.acceptInvites = true
            case "--whisper": o.whisper = value()
            case "--whisper-every": o.whisperEvery = Double(value()) ?? 1
            case "--watch": o.watch = value()
            case "--report": o.report = value()
            default: fail("unknown --zone-bot option \(flag)")
            }
        }
        guard !o.owner.isEmpty else { fail("--zone-bot needs --owner") }
        if o.name.isEmpty { o.name = o.owner }
        return o
    }

    static func log(_ line: String) { FileHandle.standardOutput.write(Data((line + "\n").utf8)) }

    private func get(_ path: String) -> [String: Any]? {
        guard let url = URL(string: options.worldService), let host = url.host, let port = url.port.map(UInt16.init) ?? UInt16?.some(80),
              let answer = ServerHealthEndpoint.get(host: host, port: port, path: path, timeout: 2), answer.status == 200 else { return nil }
        return (try? JSONSerialization.jsonObject(with: Data(answer.body.utf8))) as? [String: Any]
    }

    private static func escape(_ s: String) -> String { s.addingPercentEncoding(withAllowedCharacters: .alphanumerics) ?? s }

    /// A token and addresses from the world service: a dev token, or a reconnect with the last token.
    private func fetchToken(reconnect: Bool) -> (zone: String, addresses: [String], token: NetConnectToken)? {
        let path = reconnect && token != nil ? "/v1/reconnect?token=\(token!.hex)"
            : "/v1/dev/token?owner=\(Self.escape(options.owner))&name=\(Self.escape(options.name))&account=\(options.account)"
        guard let json = get(path), let hex = json["token"] as? String, let issued = try? NetConnectToken(hex: hex),
              let addresses = (json["addresses"] as? String)?.split(separator: ",").map(String.init) else { return nil }
        return (json["zone"] as? String ?? "?", addresses, issued)
    }

    func run() throws {
        world = try NetRun.makeWorld(module: module, sceneURL: sceneURL)
        _ = NetRun.prepare(world, .auto)
        var first: (zone: String, addresses: [String], token: NetConnectToken)?
        for _ in 0..<50 {
            first = fetchToken(reconnect: false)
            if first != nil { break }
            usleep(200_000)
        }
        guard let first else { throw NetRunError("the world service at \(options.worldService) gave no token") }
        token = first.token
        lastAddresses = first.addresses
        guard let address = first.addresses.compactMap(NetServerAddress.init).first(where: { !$0.isWebSocket }) else { throw NetRunError("no UDP address") }
        let client = try NetRun.makeClient(world: world, server: address, verifyCertificate: false, token: first.token)
        let messages = NetRun.makeMessages(client: client, module: module)
        gameplay = NetRun.makeGameplay(messages: messages, world: world, module: module)
        zone = NetZoneClient(world: world, client: client, messages: messages, verifyCertificate: false)
        zone.configure = { $0.interpolationDelay = 0.15 }
        report.zones.append(first.zone)
        Self.log("\(options.name): connecting to \(first.zone) at \(address)")
        try loop()
    }

    private func loop() throws {
        let dt = 1.0 / 60.0
        let start = Date()
        var frame = 0
        var lost: Double?
        var lastPosition: Vec3?
        var home: Vec3?
        var patrolToSecond = true
        var nextWhisper = 1.0 + options.whisperEvery
        var whisperSeq = 0
        var lastLog = world.abilities.lastSequence
        var invited = false
        var castsDone = Set<Int>()
        var watchLast: Vec3?
        var watchLastChange: Double?
        var watchPreviousChange: Double?
        var missingSince: Double?
        var missingFrames = 0
        var switchTimes: [Double] = []
        var watchGaps: [(at: Double, ms: Double)] = []
        let social = gameplay?.social
        social?.onChat = { [unowned self] message in
            let parts = message.text.split(separator: " ")
            guard parts.count == 3, parts[0] == "zping", let sent = Double(parts[2]), !message.echo else { return }
            let ms = (Date().timeIntervalSince1970 - sent) * 1000
            report.whispersReceived += 1
            report.whisperMs.append((ms * 10).rounded() / 10)
        }
        zone.onSwitch = { [unowned self] next in
            let t = Date().timeIntervalSince(start)
            switchTimes.append(t)
            report.zones.append(next)
            report.switches.append(["zone": next, "at": String(format: "%.2f", t)])
            report.groupSizeAtSwitches.append(gameplay?.social?.group?.members.count ?? 0)
            report.switchWallTimes.append(Date().timeIntervalSince1970)
            Self.log(String(format: "%@: switched to %@ at %.2f s", options.name, next, t))
        }
        zone.onRedirect = { [unowned self] redirect in
            report.redirects += 1
            report.zones.append(redirect.zone)
            Self.log("\(options.name): redirected to \(redirect.zone) (\(redirect.reason))")
        }
        while true {
            let time = Double(frame) * dt
            if time >= options.duration { break }
            let wait = time - Date().timeIntervalSince(start)
            if wait > 0 { usleep(UInt32(wait * 1_000_000)) }
            frame += 1
            for event in zone.update(dt: dt) {
                if case .disconnected(let reason) = event {
                    report.disconnects.append(String(format: "%.2f %@", time, "\(reason)"))
                    Self.log("\(options.name): disconnected (\(reason)) at \(String(format: "%.2f", time)); reconnecting through the world service")
                    lost = time
                }
            }
            if let since = lost, time - since >= 0.5, frame % 30 == 0 {
                if let next = fetchToken(reconnect: true) ?? fetchToken(reconnect: false) {
                    do {
                        try zone.reconnect(zone: next.zone, addresses: next.addresses.filter { !$0.hasPrefix("ws") }, token: next.token)
                        token = next.token
                        report.reconnects += 1
                        report.zones.append(next.zone)
                        lost = nil
                        Self.log("\(options.name): reconnecting to \(next.zone)")
                    } catch {
                        Self.log("\(options.name): reconnect failed: \(error)")
                    }
                }
            }
            if case .connectToken(let current) = zone.client.security { token = current }
            gameplay?.update()
            world.propagateTransforms()
            let player = gameplay?.player
            let position = player.flatMap { world.get(Transform.self, for: $0)?.position }
            if let position {
                if home == nil { home = position }
                if let lastPosition { report.walkedMeters += length(position - lastPosition) }
                lastPosition = position
            }
            // Movement.
            if let position, gameplay?.player != nil, frame % 3 == 0 {
                var target: Vec3?
                if time >= options.walkAt, let walk = options.walk { target = Vec3(walk.0, position.y, walk.1) }
                if time >= options.walkAt, let patrol = options.patrol {
                    let x = patrolToSecond ? patrol.1 : patrol.0
                    if abs(position.x - x) < 0.5 { patrolToSecond.toggle() }
                    target = Vec3(patrolToSecond ? patrol.1 : patrol.0, position.y, home?.z ?? position.z)
                }
                if let r = options.circle, let home {
                    let angle = Float(time) * options.speed / max(r, 0.1)
                    target = home + Vec3(cosf(angle) * r - r, 0, sinf(angle) * r)
                }
                var move = Vec2(0, 0)
                if let target {
                    let d = Vec2(target.x - position.x, target.z - position.z)
                    let distance = (d.x * d.x + d.y * d.y).squareRoot()
                    if distance > 0.3 { move = d / distance * options.speed }
                }
                zone.sendInput(NetCharacterInput(move: move).encoded())
            }
            // The script.
            if let invite = options.invite, !invited, time >= invite.at, player != nil {
                invited = true
                social?.request(.groupInvite, target: invite.name)
            }
            if options.acceptInvites, social?.groupInvite != nil {
                social?.request(.groupAccept)
            }
            for (i, cast) in options.casts.enumerated() where !castsDone.contains(i) && time >= cast.at && player != nil {
                castsDone.insert(i)
                let result = gameplay?.abilities?.cast(cast.ability)
                report.casts.append(Report.Cast(ability: cast.ability, requestedAt: time, requestedZone: zone.zone ?? report.zones.last ?? "?"))
                Self.log("\(options.name): cast \(cast.ability) at \(String(format: "%.2f", time)) (\(result?.failure.map { "\($0)" } ?? "sent"))")
            }
            if let target = options.whisper, time >= nextWhisper, player != nil {
                nextWhisper += options.whisperEvery
                whisperSeq += 1
                social?.whisper(target, "zping \(whisperSeq) \(Date().timeIntervalSince1970)")
                report.whispersSent += 1
            }
            // Casts: the combat log of the player's casts (ticks and the end), by zone.
            if let player {
                for entry in world.abilities.entries(after: lastLog) where entry.source == player {
                    guard let i = report.casts.lastIndex(where: { $0.ability == entry.ability }) else { continue }
                    let here = zone.zone ?? report.zones.last ?? "?"
                    switch entry.kind {
                    case .channelTick:
                        report.casts[i].ticks += 1
                        report.casts[i].ticksByZone[here, default: 0] += 1
                    case .castSuccess:
                        report.casts[i].succeeded = true
                        report.casts[i].succeededAt = time
                        report.casts[i].succeededZone = here
                    case .castCancelled, .castInterrupted, .castFailed:
                        report.casts[i].ended = "\(entry.kind) \(entry.reason)"
                    default: break
                    }
                }
            }
            lastLog = world.abilities.lastSequence
            // The watched partner: is it there, and does it keep moving?
            if let name = options.watch {
                var found: Vec3?
                world.query(Name.self, Transform.self) { entity, n, t in if n.value == name, entity != player { found = t.position } }
                let wall = Date().timeIntervalSince1970
                if let found {
                    if report.watchFirstSeen == nil { report.watchFirstSeen = time }
                    if let start = missingSince {
                        report.watchMissing.append([start, wall])
                        report.watchFramesMissing += missingFrames
                        missingSince = nil
                        missingFrames = 0
                    }
                    if watchLast != found {
                        // A gap counts while it moves (the last change was recent): standing still isn't a gap.
                        if let since = watchLastChange, let previous = watchPreviousChange, since - previous < 0.25,
                           let last = watchLast, length(found - last) > 0.05 {
                            let ms = (time - since) * 1000
                            report.watchMaxGapMs = max(report.watchMaxGapMs, ms)
                            if ms > 100 {
                                watchGaps.append((time, ms))
                                report.watchGaps.append([wall, (ms * 10).rounded() / 10])
                            }
                        }
                        watchPreviousChange = watchLastChange
                        watchLastChange = time
                        watchLast = found
                        report.watchUpdates += 1
                    }
                } else if report.watchFirstSeen != nil {
                    missingFrames += 1
                    if missingSince == nil { missingSince = wall }
                }
            }
            report.groupSize = social?.group?.members.count ?? 0
        }
        zone.disconnect()
        report.watchGoneAtEnd = missingSince != nil
        if let lastPosition { report.finalPosition = [lastPosition.x, lastPosition.y, lastPosition.z] }
        for gap in watchGaps where switchTimes.contains(where: { abs($0 - gap.at) < 3 }) {
            report.watchMaxGapNearSwitchMs = max(report.watchMaxGapNearSwitchMs, gap.ms)
        }
        report.watchMaxGapMs = (report.watchMaxGapMs * 10).rounded() / 10
        let sorted = report.whisperMs.sorted()
        if !sorted.isEmpty {
            report.whisperMeanMs = (sorted.reduce(0, +) / Double(sorted.count) * 10).rounded() / 10
            report.whisperP95Ms = sorted[min(sorted.count - 1, Int(Double(sorted.count) * 0.95))]
            report.whisperMaxMs = sorted.last!
        }
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
        let data = try encoder.encode(report)
        if let path = options.report { try data.write(to: URL(fileURLWithPath: path)) }
        Self.log(String(decoding: data, as: UTF8.self))
    }
}
#endif
