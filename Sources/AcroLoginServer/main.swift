import Foundation
import AcroAuth
import Engine

// The account service as a process (docs/Accounts.md): `AcroLoginServer serve` runs the HTTPS
// API; the other commands administer the same database.
//
//   AcroLoginServer serve [--database <url>] [--host 0.0.0.0] [--port 8443] [--cert chain.pem --key key.pem]
//                         [--trusted-proxy <ip>]... [--cors-origin <origin>]... [--require-verification] [--mail-outbox <dir>]
//                         [--realm-check <seconds>] [--argon2 m=19456,t=2,p=1] [--races a,b] [--classes x,y]
//                         [--max-characters 10] [--token-protocol <id>] [--log json|text] [--duration <s>]
//   AcroLoginServer migrate
//   AcroLoginServer realm add <name> --address <host:port | ws://… | wss://… | https://…>... [--health <url>] [--capacity n] [--closed]
//                             [--world-service <url>]   (a multi-zone realm: tokens name the zone owning the character)
//   AcroLoginServer realm list
//   AcroLoginServer ban account <email> --reason <text> [--hours n]
//   AcroLoginServer ban ip <address or cidr> --reason <text> [--hours n]
//   AcroLoginServer unban <ban id>
//
// The database: --database, else ACRO_AUTH_DATABASE_URL, else ACRO_DATABASE_URL (the game's).
// The token key: ACRO_TOKEN_KEY (64 hex digits, the game servers' key), never on the command line.

let usage = """
    Usage: AcroLoginServer serve [--database <postgres://…>] [--host 0.0.0.0] [--port 8443] [--cert chain.pem --key key.pem]
                                 [--trusted-proxy <ip>]... [--cors-origin <origin>]... [--require-verification] [--mail-outbox <dir>]
                                 [--realm-check <seconds>] [--argon2 m=19456,t=2,p=1] [--races a,b] [--classes x,y] [--max-characters n]
                                 [--token-protocol <id>] [--log json|text] [--duration <seconds>]
           AcroLoginServer migrate [--database <url>]
           AcroLoginServer realm add <name> --address <addr> [--address <addr>]... [--health <url>] [--capacity <n>] [--closed] [--world-service <url>]
           AcroLoginServer realm list
           AcroLoginServer ban account <email> --reason <text> [--hours <n>]
           AcroLoginServer ban ip <address/cidr> --reason <text> [--hours <n>]
           AcroLoginServer unban <id>
           AcroLoginServer role set <email> <player | moderator | gm | admin>
           AcroLoginServer gm key create <email> [--name <label>] [--days <n>]   (prints the key once; only its hash is stored)
           AcroLoginServer gm key revoke <id>
           AcroLoginServer crash list [--limit <n>] [--app <name>]
           AcroLoginServer telemetry purge --days <n>
           serve also takes --telemetry-retention <days> (default 90: older telemetry is deleted daily),
                 --login-limit <n> (30 per address per 5 minutes) and --register-limit <n> (10 per address per hour)
    Environment: ACRO_TOKEN_KEY (required: the game servers' connect token key), ACRO_AUTH_DATABASE_URL or ACRO_DATABASE_URL.
    """

func fail(_ message: String, code: Int32 = 2) -> Never {
    FileHandle.standardError.write(Data((message + "\n").utf8))
    exit(code)
}

let environment = ProcessInfo.processInfo.environment
var arguments = Array(CommandLine.arguments.dropFirst())[...]
guard let command = arguments.popFirst() else { fail(usage) }
var positional: [String] = []
var options: [String: [String]] = [:]
let flagsWithoutValue: Set<String> = ["--require-verification", "--closed"]
while let argument = arguments.popFirst() {
    if argument.hasPrefix("--") {
        if flagsWithoutValue.contains(argument) {
            options[argument, default: []].append("")
        } else {
            guard let value = arguments.popFirst() else { fail("\(argument) needs a value\n\(usage)") }
            options[argument, default: []].append(value)
        }
    } else {
        positional.append(argument)
    }
}
@MainActor func option(_ name: String) -> String? { options[name]?.last }

let databaseURL = option("--database") ?? environment["ACRO_AUTH_DATABASE_URL"] ?? environment["ACRO_DATABASE_URL"]
guard let databaseURL, !databaseURL.isEmpty else { fail("no database: pass --database <url> or set ACRO_AUTH_DATABASE_URL / ACRO_DATABASE_URL") }
guard let keyText = environment["ACRO_TOKEN_KEY"], let key = NetKey(hex: keyText) else {
    fail("set ACRO_TOKEN_KEY to the game servers' connect token key (64 hex digits; make one with: openssl rand -hex 32)")
}

var configuration = AccountServiceConfiguration(tokenKey: key)
if let text = option("--token-protocol") {
    guard let id = text.hasPrefix("0x") ? UInt64(text.dropFirst(2), radix: 16) : UInt64(text) else { fail("--token-protocol takes a number") }
    configuration.protocolID = id
}
if options["--require-verification"] != nil { configuration.requireVerification = true }
if let text = option("--argon2") ?? environment["ACRO_AUTH_ARGON2"] {
    guard let parameters = PasswordHasher.Parameters(text: text) else { fail("--argon2 takes m=<KiB>,t=<passes>,p=<lanes>") }
    configuration.passwords = parameters
}
// Per-address limits (load tests from one machine raise them; docs/Accounts.md "Rate limits").
if let text = option("--login-limit") {
    guard let n = Int(text), n > 0 else { fail("--login-limit takes a number (logins per address per 5 minutes)") }
    configuration.loginsPerAddress = n
}
if let text = option("--register-limit") {
    guard let n = Int(text), n > 0 else { fail("--register-limit takes a number (registrations per address per hour)") }
    configuration.registrationsPerAddress = n
}
if let races = option("--races") { configuration.races = races.split(separator: ",").map(String.init) }
if let classes = option("--classes") { configuration.classes = classes.split(separator: ",").map(String.init) }
if let text = option("--max-characters") {
    guard let n = Int(text), n > 0 else { fail("--max-characters takes a number") }
    configuration.maxCharactersPerAccount = n
}
let log = ServerLog(format: option("--log").flatMap(ServerLogFormat.init(rawValue:)) ?? .json)
let mailer = LogMailer(log: log, outbox: option("--mail-outbox").map { URL(fileURLWithPath: $0) })

let service: AccountService
do {
    service = try AccountService(databaseURL: databaseURL, configuration: configuration, mailer: mailer, log: log,
                                 connections: command == "serve" ? 4 : 1)
} catch {
    fail("can't open the account database: \(error)", code: 1)
}

do {
    switch command {
    case "serve":
        var serverOptions = AuthHTTPServerOptions()
        if let host = option("--host") { serverOptions.host = host }
        if let port = option("--port") {
            guard let n = Int(port), (0...65535).contains(n) else { fail("--port takes a port number") }
            serverOptions.port = n
        }
        serverOptions.certificateChainPath = option("--cert")
        serverOptions.privateKeyPath = option("--key")
        serverOptions.trustedProxies = Set(options["--trusted-proxy"] ?? [])
        if let origins = options["--cors-origin"] { serverOptions.allowedOrigins = origins }
        let server = AuthHTTPServer(service: service, options: serverOptions)
        try server.start()
        let monitor = RealmMonitor(service: service, interval: option("--realm-check").flatMap(Double.init) ?? 15)
        monitor.start()
        // Telemetry retention (docs/LiveOps.md "Telemetry"): older events are deleted once a day.
        let retention = option("--telemetry-retention").flatMap(Int.init) ?? 90
        let purge = DispatchSource.makeTimerSource(queue: DispatchQueue.global(qos: .utility))
        purge.schedule(deadline: .now() + 60, repeating: 86400)
        purge.setEventHandler {
            if let removed = try? service.purgeTelemetry(olderThanDays: retention), removed > 0 {
                log.info("telemetry.purged", ["rows": .int(removed), "days": .int(retention)])
            }
        }
        purge.resume()
        signal(SIGPIPE, SIG_IGN)
        let stop: @convention(c) (Int32) -> Void = { _ in exit(0) }
        signal(SIGTERM, stop)
        signal(SIGINT, stop)
        if let duration = option("--duration").flatMap(Double.init) {
            Thread.sleep(forTimeInterval: duration)
            monitor.stop()
            server.stop()
            exit(0)
        }
        try server.wait()
    case "migrate":
        print(#"{"event":"auth.migrated","latest":\#(AuthSchema.migrations.latest)}"#)
    case "realm":
        switch positional.first {
        case "add":
            guard positional.count == 2, let addresses = options["--address"] else { fail(usage) }
            let id = try service.upsertRealm(name: positional[1], addresses: addresses, healthURL: option("--health"),
                                             capacity: option("--capacity").flatMap(Int.init) ?? 0, open: options["--closed"] == nil,
                                             worldURL: option("--world-service"))
            print(#"{"event":"realm.saved","id":\#(id)}"#)
        case "list":
            let encoder = JSONEncoder()
            encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
            print(String(decoding: try encoder.encode(try service.realms()), as: UTF8.self))
        default:
            fail(usage)
        }
    case "ban":
        guard positional.count == 2, let reason = option("--reason") else { fail(usage) }
        let seconds = option("--hours").flatMap(Double.init).map { Int($0 * 3600) }
        let id: Int64
        switch positional[0] {
        case "account":
            guard let account = try service.accountID(email: positional[1]) else { fail("no account with that email", code: 1) }
            id = try service.ban(accountID: account, reason: reason, seconds: seconds)
        case "ip":
            id = try service.ban(ip: positional[1], reason: reason, seconds: seconds)
        default:
            fail(usage)
        }
        print(#"{"event":"ban.created","id":\#(id)}"#)
    case "unban":
        guard positional.count == 1, let id = Int64(positional[0]) else { fail(usage) }
        try service.liftBan(id: id)
        print(#"{"event":"ban.lifted","id":\#(id)}"#)
    case "role":
        guard positional.count == 3, positional[0] == "set", let role = AcroRole(name: positional[2]) else { fail(usage) }
        try service.setRole(email: positional[1], role: role)
        print(#"{"event":"role.set","role":"\#(role.rawValue)"}"#)
    case "gm":
        guard positional.count == 3, positional[0] == "key" else { fail(usage) }
        switch positional[1] {
        case "create":
            guard let account = try service.accountID(email: positional[2]) else { fail("no account with that email", code: 1) }
            let days = option("--days").flatMap(Int.init) ?? 90
            let key = try service.createAPIKey(accountID: account, name: option("--name") ?? "cli", days: days > 0 ? days : nil)
            // Shown once (only its hash is stored), on standard output only.
            print(#"{"event":"apikey.created","id":\#(key.id),"key":"\#(key.key)"}"#)
        case "revoke":
            guard let id = Int64(positional[2]) else { fail(usage) }
            try service.revokeAPIKey(id: id)
            print(#"{"event":"apikey.revoked","id":\#(id)}"#)
        default:
            fail(usage)
        }
    case "crash":
        guard positional.first == "list" else { fail(usage) }
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
        print(String(decoding: try encoder.encode(try service.crashes(limit: option("--limit").flatMap(Int.init) ?? 20, app: option("--app"))), as: UTF8.self))
    case "telemetry":
        guard positional.first == "purge", let days = option("--days").flatMap(Int.init) else { fail(usage) }
        print(#"{"event":"telemetry.purged","rows":\#(try service.purgeTelemetry(olderThanDays: days))}"#)
    default:
        fail(usage)
    }
} catch {
    fail("\(error)", code: 1)
}
service.close()
