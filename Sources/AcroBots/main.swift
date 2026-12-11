import AcroBotKit
import Engine
import Foundation

// AcroBots: headless network bot clients and load tests (ACRO_NEEDS 34, docs/Server.md "Load testing").

let usage = """
    Usage: AcroBots load --bots <n> [--processes <p>] [--ramp <s>] [--hold <s>] [--profile <mix>] [--out <dir>] [--label <text>]
                         [--health <http://host:8080>]… [--tick-rate 20 (bot frames per second)] <target>
               starts swarm processes on this machine ramping n bots against the target, polls the servers'
               /healthz and /profile (each zone and the world service with --world-service), writes <dir>/report.{json,md,html}
           AcroBots swarm (--bots <n> [--first <i>] | --indices <i,j,…> --total <n>) [--ramp <s>] [--hold <s>] [--start-at <unix>]
                          [--profile <mix>] [--sample <s>] [--tick-rate 20] <target>
               runs bots in this process (one JSON line per sample on standard output)
           AcroBots profile [<name>]      prints a built-in profile as JSON (mixed, fighter, social, explorer, idle)
           AcroBots instance-proof --world-service <url> [--first <i>] [--raid-close-wait <s>] [--out report.json]
               the instances proof (ACRO_NEEDS 17, Scripts/instance-proof.sh): 38 bots, four groups into one dungeon,
               a raid kill and its lockout, a dungeon-finder pop with roles, a 2v2 arena match; exit 0 on PASS
    Targets:  --server <host:7777> [--token-key <hex> (or ACRO_TOKEN_KEY)]   a dedicated server (tokens minted here when it has a key)
              --world-service <http://host:9090>                           a multi-zone world (its /v1/dev/token: --dev-tokens)
              --login <https://login.example.com> [--password <p>] [--insecure]   the account service (register, character, select)
              [--protocol-version <n>] (the game's typed-message protocol; 1 for GameRunner none / --load-world)
              [--telemetry <account service URL>] (each bot sends opt-in client telemetry there: docs/LiveOps.md)
    Profiles: a built-in name or a JSON file, or a weighted mix: "fighter:3,social:1,my-profile.json:2"
    """

func fail(_ message: String) -> Never {
    FileHandle.standardError.write(Data((message + "\n").utf8))
    exit(2)
}

var arguments = Array(CommandLine.arguments.dropFirst())
guard let command = arguments.first else { fail(usage) }
arguments.removeFirst()

struct Parsed {
    var bots = 0
    var first = 0
    var indices: [Int]?
    var total: Int?
    var processes = 0
    var ramp = 30.0
    var hold = 60.0
    var startAt: Double?
    var profile = "mixed"
    var sample = 2.0
    var tickRate = 20.0
    var out = "loadtest"
    var label = ""
    var health: [String] = []
    var server: String?
    var tokenKey: NetKey?
    var worldService: String?
    var login: String?
    var password = "bot-password-1"
    var insecure = false
    var protocolVersion: UInt32 = 1
    var targetArguments: [String] = []
    var raidCloseWait = 70.0
    var report: String?
    var telemetry: String?
}

var p = Parsed()
var rest = arguments[...]
while let flag = rest.popFirst() {
    func value() -> String {
        guard let v = rest.popFirst() else { fail("\(flag) needs a value") }
        return v
    }
    func number() -> Double {
        let v = value()
        guard let n = Double(v) else { fail("\(flag) needs a number, not \(v)") }
        return n
    }
    switch flag {
    case "--bots": p.bots = Int(number())
    case "--first": p.first = Int(number())
    case "--indices": p.indices = value().split(separator: ",").compactMap { Int($0) }
    case "--total": p.total = Int(number())
    case "--processes": p.processes = Int(number())
    case "--ramp": p.ramp = number()
    case "--hold": p.hold = number()
    case "--start-at": p.startAt = number()
    case "--profile": p.profile = value()
    case "--sample": p.sample = number()
    case "--tick-rate": p.tickRate = max(1, number())
    case "--out": p.out = value()
    case "--label": p.label = value()
    case "--raid-close-wait": p.raidCloseWait = number()
    case "--report": p.report = value()
    case "--health": p.health.append(value())
    case "--server":
        p.server = value()
        p.targetArguments += [flag, p.server!]
    case "--token-key":
        let text = value()
        guard let key = NetKey(hex: text) else { fail("--token-key needs 64 hex digits") }
        p.tokenKey = key
        p.targetArguments += [flag, text]
    case "--world-service":
        p.worldService = value()
        p.targetArguments += [flag, p.worldService!]
    case "--login":
        p.login = value()
        p.targetArguments += [flag, p.login!]
    case "--password":
        p.password = value()
        p.targetArguments += [flag, p.password]
    case "--insecure":
        p.insecure = true
        p.targetArguments.append(flag)
    case "--protocol-version":
        p.protocolVersion = UInt32(number())
        p.targetArguments += [flag, "\(p.protocolVersion)"]
    case "--telemetry":
        p.telemetry = value()
        p.targetArguments += [flag, p.telemetry!]
    case "--help", "-h":
        print(usage)
        exit(0)
    default:
        if command == "profile", !flag.hasPrefix("-") {
            p.profile = flag
            continue
        }
        fail("unknown option \(flag)\n\(usage)")
    }
}

@MainActor func authority() -> any BotAuthority {
    if let service = p.worldService { return WorldServiceAuthority(url: service) }
    if let login = p.login { return LoginAuthority(url: login, password: p.password, verifyCertificate: !p.insecure) }
    if let server = p.server {
        let key = p.tokenKey ?? DedicatedServerOptions().resolvedTokenKey()
        return DirectAuthority(addresses: [server], key: key)
    }
    fail("give a target: --server, --world-service or --login\n\(usage)")
}

MainActor.assumeIsolated {
    switch command {
    case "profile":
        guard let profile = BotProfile.builtIn(p.profile) else { fail("no built-in profile \(p.profile): \(BotProfile.builtInNames.joined(separator: ", "))") }
        print(String(decoding: (try? profile.json()) ?? Data(), as: UTF8.self))
    case "swarm", "run":
        let mix: BotProfileMix
        do { mix = try BotProfileMix(p.profile) } catch { fail("--profile: \(error)") }
        var options = SwarmOptions()
        options.indices = p.indices ?? Array(p.first..<(p.first + max(p.bots, 1)))
        options.total = p.total ?? (p.first + options.indices.count)
        options.rampSeconds = p.ramp
        options.holdSeconds = p.hold
        options.startAt = p.startAt
        options.sampleInterval = p.sample
        options.protocolVersion = p.protocolVersion
        options.tickRate = p.tickRate
        options.telemetryURL = p.telemetry
        let swarm = BotSwarm(options: options, profiles: mix, authority: authority())
        if command == "run" {
            // Human-readable: a summary at the end instead of sample lines.
            swarm.output = { line in
                if line.contains("\"type\":\"final\""), let data = line.data(using: .utf8), let s = try? JSONDecoder().decode(SwarmSample.self, from: data) {
                    let c = s.counters
                    print("\(s.bots) bots: \(c.connects) connects, \(c.disconnectCount) disconnects, \(c.errorCount) errors, \(c.kills) kills, "
                          + "\(c.questsTurnedIn) quests turned in, chat \(c.chatSent.values.reduce(0, +)) sent / \(c.chatReceived.values.reduce(0, +)) received, "
                          + "\(c.zoneSwitches) zone switches; CPU \(String(format: "%.1f", s.cpuSeconds)) s, \(String(format: "%.0f", s.residentMB)) MB")
                    for (kind, h) in c.requestLatency.sorted(by: { $0.key < $1.key }) {
                        print("  \(kind): \(h.count) replies, p50 \(h.summary.p50Ms) ms, p95 \(h.summary.p95Ms) ms")
                    }
                    if !c.refusals.isEmpty { print("  refusals: " + c.refusals.sorted { $0.value > $1.value }.map { "\($0.key) \($0.value)" }.joined(separator: ", ")) }
                    if !c.errors.isEmpty { print("  errors: " + c.errors.map { "\($0.key) \($0.value)" }.joined(separator: ", ")) }
                }
            }
        }
        swarm.run()
    case "instance-proof":
        var options = SwarmOptions()
        options.indices = Array(p.first..<(p.first + InstanceProof.botsNeeded))
        options.total = InstanceProof.botsNeeded
        options.tickRate = p.tickRate
        var profile = BotProfile()
        profile.weights = ["idle": 1]
        profile.speed = 7
        let swarm = BotSwarm(options: options, profiles: BotProfileMix(single: profile), authority: authority())
        let proof = InstanceProof(bots: swarm.bots, raidCloseWait: p.raidCloseWait)
        let start = ProcessUsage.monotonic()
        proof.log = { line in print(String(format: "%7.1f s  ", ProcessUsage.monotonic() - start) + line) }
        let frame = 1 / p.tickRate
        var last = start
        while !proof.finished {
            let now = ProcessUsage.monotonic()
            swarm.step(dt: min(max(now - last, 0), 0.25), now: now)
            last = now
            proof.step(now: now)
            let wait = frame - (ProcessUsage.monotonic() - now)
            if wait > 0 { usleep(UInt32(wait * 1_000_000)) }
        }
        for bot in swarm.bots { bot.stop() }
        usleep(200_000)
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
        let json = (try? encoder.encode(proof.report)).map { String(decoding: $0, as: UTF8.self) } ?? "{}"
        if let path = p.report { try? json.write(toFile: path, atomically: true, encoding: .utf8) }
        print(json)
        print(proof.report.passed ? "PASS" : "FAIL: " + proof.report.failures.joined(separator: "; "))
        exit(proof.report.passed ? 0 : 1)
    case "load":
        guard p.bots > 0 else { fail("load needs --bots") }
        var options = LoadTestOptions()
        options.bots = p.bots
        options.processes = p.processes
        options.rampSeconds = p.ramp
        options.holdSeconds = p.hold
        options.profiles = p.profile
        options.targetArguments = p.targetArguments
        options.worldService = p.worldService
        options.healthURLs = p.health
        options.pollInterval = p.sample
        options.outputDirectory = p.out
        options.label = p.label
        options.extraSwarmArguments = ["--tick-rate", "\(p.tickRate)"]
        if p.worldService == nil && p.health.isEmpty, let server = p.server, let host = server.split(separator: ":").first {
            options.healthURLs = ["http://\(host):8080"]
        }
        do {
            let report = try LoadTestRunner(options: options).run()
            print(report.markdown())
            print("report: \(p.out)/report.json, report.md, report.html")
        } catch {
            fail("load: \(error)")
        }
    default:
        fail(usage)
    }
}
