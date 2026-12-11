import Foundation
import EngineCore
import EngineScene
import EngineNet
import NetZoneKit

// NetZone: checks the network transports end to end (ACRO_NEEDS item 4, docs/Networking.md
// "Transports"). Native only; the browser client is Spikes/WebNetClient.
//
//   NetZone check
//       in one process: a server on UDP and WebSocket (dual-stack) and four clients, UDP and
//       WebSocket over IPv4 and IPv6 loopback, each of which has to see the three others walk.
//       Exits non-zero on a failure. Windows CI runs it.
//   NetZone server [--udp 7777] [--ws 7778] [--host ::] [--cert chain.pem --key key.pem] [--duration s]
//                  [--token-key hex | --insecure-dev]
//       a zone server taking UDP clients and WebSocket clients (wss:// with --cert / --key).
//       Clients need a connect token sealed with the 64-hex-digit --token-key (a random one is
//       made and printed without it); --insecure-dev turns tokens and encryption off.
//   NetZone client <udp://host:port | ws://host:port/ | wss://host:port/> [--label name]
//                  [--duration s] [--expect n] [--insecure] [--token-key hex | --insecure-dev]
//       walks a player in a circle and prints what it sees once a second (one JSON line);
//       with --expect, exits 0 once n other players were seen walking (1 after --duration).
//       --token-key mints its own connect token (a development shortcut: real clients get one
//       from a login service); --insecure turns off TLS certificate checks (wss://).
//   NetZone token --token-key hex [--server url]
//       prints a connect token (hex) for the server's key: what a login service would hand a
//       client, for clients that can't mint one (the browser's has no cryptography).
//   NetZone fuzz [--seconds s | --packets n] [--seed n]
//       throws random and mutated packets at secure and insecure servers and clients
//       (docs/Networking.md, "Fuzzing"); prints counts every 10 s, exits non-zero if a
//       connection didn't survive. A crash is the failure it looks for.
//   NetZone relevance [--clients 300] [--npcs 2000] [--seconds 20] [--warmup 5] [--map 1000]
//                     [--radius 100] [--bandwidth 6000] [--loss 0] [--no-relevance] [--json]
//       the interest-management benchmark (ACRO_NEEDS item 2): clients and wandering NPCs in one
//       process on a loopback network; prints kbit/s per client (mean / p95 / max), the
//       server's time per tick and the network debugger's numbers. Build with -c release.

func log(_ line: String) {
    FileHandle.standardOutput.write(Data((line + "\n").utf8))
}

func fail(_ message: String) -> Never {
    FileHandle.standardError.write(Data(("NetZone: " + message + "\n").utf8))
    exit(2)
}

var arguments = Array(CommandLine.arguments.dropFirst())
let command = arguments.isEmpty ? "help" : arguments.removeFirst()

@MainActor func option(_ name: String) -> String? {
    guard let index = arguments.firstIndex(of: name) else { return nil }
    guard index + 1 < arguments.count else { fail("\(name) needs a value") }
    let value = arguments[index + 1]
    arguments.removeSubrange(index...(index + 1))
    return value
}

@MainActor func flag(_ name: String) -> Bool {
    guard let index = arguments.firstIndex(of: name) else { return false }
    arguments.remove(at: index)
    return true
}

/// A fixed 60 Hz loop on the wall clock until `body` returns false or `duration` passes.
@MainActor
func run(duration: Double?, _ body: (_ time: Double, _ dt: Double) -> Bool) {
    let start = Date()
    let dt = 1.0 / 60.0
    var tick = 0
    while true {
        let time = Double(tick) * dt
        if let duration, time >= duration { return }
        let wait = time - Date().timeIntervalSince(start)
        if wait > 0 { Thread.sleep(forTimeInterval: wait) }
        if !body(time, dt) { return }
        tick += 1
    }
}

/// --token-key hex, --insecure-dev, or (servers) a fresh random key.
@MainActor func securityKey(server: Bool) -> NetKey? {
    if flag("--insecure-dev") { return nil }
    if let hex = option("--token-key") {
        guard let key = NetKey(hex: hex) else { fail("--token-key needs 64 hex digits") }
        return key
    }
    if server { return NetKey.random() }
    fail("the client needs --token-key hex (the server's) or --insecure-dev")
}

@MainActor
func makeClientTransport(_ url: String, insecure: Bool) throws -> (any NetTransport, PeerID) {
    if url.hasPrefix("udp://") {
        guard let (host, port) = NetAddress.splitEndpoint(String(url.dropFirst(6)).trimmingCharacters(in: CharacterSet(charactersIn: "/")),
                                                          defaultPort: NetZone.defaultUDPPort) else { fail("bad address \(url)") }
        let transport = try UDPTransport.dualStack()
        return (transport, try transport.peer(host: host, port: port))
    }
    let transport = try WebSocketClientTransport(url: url, verifyCertificate: !insecure)
    return (transport, transport.server)
}

@MainActor
func serve() throws {
    let host = option("--host") ?? "::"
    let udpPort = UInt16(option("--udp") ?? "\(NetZone.defaultUDPPort)") ?? NetZone.defaultUDPPort
    let wsPort = UInt16(option("--ws") ?? "\(NetZone.defaultWebSocketPort)") ?? NetZone.defaultWebSocketPort
    let cert = option("--cert"), key = option("--key")
    let duration = option("--duration").flatMap(Double.init)
    let tokenKey = securityKey(server: true)
    let certificate: NetTLSCertificate?
    switch (cert, key) {
    case let (cert?, key?): certificate = NetTLSCertificate(certificateChainPath: cert, privateKeyPath: key)
    case (nil, nil): certificate = nil
    default: fail("--cert and --key go together")
    }
    let udp = try UDPTransport(host: host, port: udpPort)
    let web = try WebSocketServerTransport(host: host, port: wsPort, certificate: certificate)
    let zone = NetZone.Server(transport: MultiTransport([udp, web]), security: NetZone.serverSecurity(key: tokenKey))
    zone.log = { log("[server] \($0)") }
    if let tokenKey {
        log("NetZone server: connect tokens required, --token-key \(tokenKey.hex)")
    } else {
        log("NetZone server: INSECURE development mode (no connect tokens, no encryption)")
    }
    log("NetZone server: UDP \(udp.localAddress), WebSocket \(web.isSecure ? "wss" : "ws")://\(web.localAddress)/")
    var nextReport = 1.0
    var failuresShown = 0
    run(duration: duration) { time, _ in
        zone.update(time: time)
        if time >= nextReport {
            nextReport += 1
            let players = zone.players.keys.sorted().map { id -> String in
                let name = zone.labels[id] ?? "?"
                let p = zone.world.get(Transform.self, for: zone.players[id]!)?.position ?? Vec3(0, 0, 0)
                return "\(name) #\(id.value) (\(String(format: "%.1f, %.1f", p.x, p.z)))"
            }
            log("[server] \(String(format: "%.0f", time)) s: \(players.joined(separator: ", "))")
            for failure in web.recentFailures.dropFirst(failuresShown) { log("[server] websocket: \(failure)") }
            failuresShown = web.recentFailures.count
        }
        return true
    }
}

@MainActor
func client() throws {
    let label = option("--label") ?? "native"
    let duration = option("--duration").flatMap(Double.init) ?? 30
    let expect = option("--expect").flatMap(Int.init)
    let tokenKey = securityKey(server: false)
    let insecure = flag("--insecure")
    guard let url = arguments.first else { fail("client needs a server URL (udp://host:port, ws://host:port/ or wss://...)") }
    let (transport, server) = try makeClientTransport(url, insecure: insecure)
    let security: NetClientSecurity = try tokenKey.map { .connectToken(try NetZone.developmentToken(key: $0, serverAddress: url)) }
        ?? .insecureDevelopment
    let zone = NetZone.Client(transport: transport, server: server, label: label, security: security)
    var nextReport = 1.0
    var passed = false
    run(duration: duration) { time, dt in
        zone.update(dt: dt)
        if time >= nextReport {
            nextReport += 1
            log(zone.reportJSON())
        }
        if case .disconnected(let reason) = zone.client.state { fail("disconnected: \(reason)") }
        if let expect, zone.movingOthers().count >= expect {
            passed = true
            log(zone.reportJSON())
            log("PASS \(label) saw \(zone.movingOthers().joined(separator: ", ")) walk")
            return false
        }
        return true
    }
    if expect != nil, !passed { fail("\(label) saw \(zone.movingOthers().count) walking players, expected \(expect!)") }
}

@MainActor
func check() throws -> Bool {
    var ok = true
    func expect(_ condition: Bool, _ what: String) {
        log("\(condition ? "PASS" : "FAIL") \(what)")
        if !condition { ok = false }
    }
    // Pure checks (the same code builds sockaddrs on every platform).
    expect(NetAddress(host: "::1", port: 1)?.isLoopback == true, "::1 parses as IPv6 loopback")
    expect(NetAddress(host: "127.0.0.1", port: 7)?.mappedToIPv6.host == "::ffff:127.0.0.1", "IPv4-mapped IPv6")
    expect(WebSocketProtocol.acceptKey(for: "dGhlIHNhbXBsZSBub25jZQ==") == "s3pPLMBiTxaQ9kYGzzhZRbK+xOo=", "RFC 6455 accept key")
    if let address = NetAddress(host: "fe80::1%3", port: 9000) {
        let bytes = address.sockaddrBytes(NetAddress.SockaddrLayout.current)
        let back = bytes.withUnsafeBytes { NetAddress(sockaddr: $0, layout: NetAddress.SockaddrLayout.current) }
        expect(back == address, "sockaddr_in6 round trip (\(address))")
    }

    // A server on both transports, dual-stack.
    let udp = try UDPTransport.dualStack()
    let web = try WebSocketServerTransport(host: udp.isIPv6 ? "::" : "0.0.0.0", port: 0)
    expect(udp.isIPv6, "UDP server socket is dual-stack (bound to \(udp.localAddress))")
    // With connect tokens: every packet after the handshake is encrypted, on both transports.
    let tokenKey = NetKey.random()
    let zone = NetZone.Server(transport: MultiTransport([udp, web]), security: NetZone.serverSecurity(key: tokenKey))
    zone.log = { log("  [server] \($0)") }

    var clients: [NetZone.Client] = []
    func addUDP(_ host: String, _ label: String) throws {
        let transport = try UDPTransport(host: host.contains(":") ? "::1" : "127.0.0.1")
        clients.append(NetZone.Client(transport: transport, server: try transport.peer(host: host, port: udp.port), label: label,
                                      security: .connectToken(try NetZone.developmentToken(key: tokenKey, serverAddress: "udp://\(host)"))))
    }
    func addWeb(_ url: String, _ label: String) throws {
        let transport = try WebSocketClientTransport(url: url)
        clients.append(NetZone.Client(transport: transport, server: transport.server, label: label,
                                      security: .connectToken(try NetZone.developmentToken(key: tokenKey, serverAddress: url))))
    }
    try addUDP("127.0.0.1", "udp-ipv4")
    try addWeb("ws://127.0.0.1:\(web.port)/", "ws-ipv4")
    if udp.isIPv6 {
        try addUDP("::1", "udp-ipv6")
        try addWeb("ws://[::1]:\(web.port)/", "ws-ipv6")
    }
    let others = clients.count - 1
    var seconds = 0.0
    run(duration: 15) { time, dt in
        zone.update(time: time)
        for client in clients { client.update(dt: dt) }
        seconds = time
        return !clients.allSatisfy { $0.movingOthers().count >= others }
    }
    for client in clients {
        log("  \(client.reportJSON())")
        expect(client.movingOthers().count >= others, "\(client.label) saw \(client.movingOthers().count) of \(others) others walk")
    }
    expect(web.stats.upgraded >= 2, "WebSocket server upgraded \(web.stats.upgraded) connections")
    expect(zone.server.clients.allSatisfy { zone.server.connectToken(of: $0) != nil }, "every client connected with a connect token (encrypted)")
    log("(\(String(format: "%.1f", seconds)) s)")
    return ok
}

do {
    switch command {
    case "server": try MainActor.assumeIsolated { try serve() }
    case "client": try MainActor.assumeIsolated { try client() }
    case "token":
        guard let key = option("--token-key").flatMap({ NetKey(hex: $0) }) else { fail("token needs --token-key hex") }
        let server = option("--server") ?? "any"
        log(try NetZone.developmentToken(key: key, serverAddress: server).hex)
    case "fuzz":
        let seconds = option("--seconds").flatMap(Double.init)
        let packets = option("--packets").flatMap(Int.init)
        let seed = option("--seed").flatMap(UInt64.init) ?? UInt64(Date().timeIntervalSince1970)
        let report = MainActor.assumeIsolated {
            let fuzzer = NetDecoderFuzzer(seed: seed)
            log("NetZone fuzz: seed \(seed)")
            return fuzzer.run(packets: packets ?? (seconds == nil ? 1_000_000 : nil), seconds: seconds, reportEvery: 10) { log($0.summary) }
        }
        log("final: " + report.summary)
        exit(report.healthy ? 0 : 1)
    case "relevance":
        var options = NetRelevanceBenchmark.Options()
        if let value = option("--clients").flatMap(Int.init) { options.clients = value }
        if let value = option("--npcs").flatMap(Int.init) { options.npcs = value }
        if let value = option("--seconds").flatMap(Double.init) { options.seconds = value }
        if let value = option("--warmup").flatMap(Double.init) { options.warmup = value }
        if let value = option("--map").flatMap(Float.init) { options.mapSize = value }
        if let value = option("--radius").flatMap(Float.init) { options.relevance?.radius = value }
        if let value = option("--bandwidth").flatMap(Int.init) { options.bandwidth = value > 0 ? value : nil }
        if let value = option("--loss").flatMap(Double.init) { options.loss = value }
        if flag("--no-relevance") { options.relevance = nil }
        let json = flag("--json")
        let result = MainActor.assumeIsolated {
            log("NetZone relevance: \(options.clients) clients, \(options.npcs) NPCs, \(options.warmup) + \(options.seconds) s")
            return NetRelevanceBenchmark.run(options) { log($0) }
        }
        if json {
            let encoder = JSONEncoder()
            encoder.outputFormatting = [.sortedKeys, .prettyPrinted]
            log(String(decoding: try encoder.encode(result), as: UTF8.self))
        } else {
            log(result.summary)
        }
        exit(result.ownerOnlyLeaks == 0 ? 0 : 1)
    case "check":
        let ok = try MainActor.assumeIsolated { try check() }
        log(ok ? "NetZone check passed" : "NetZone check FAILED")
        exit(ok ? 0 : 1)
    default:
        log("usage: NetZone check | server [--udp port] [--ws port] [--host ::] [--cert pem --key pem] [--token-key hex | --insecure-dev]"
            + " | client <url> [--label name] [--expect n] [--token-key hex | --insecure-dev] | token --token-key hex [--server url] | fuzz [--seconds s | --packets n] [--seed n]"
            + " | relevance [--clients 300] [--npcs 2000] [--seconds 20] [--warmup 5] [--map 1000] [--radius 100] [--bandwidth 6000] [--loss 0] [--no-relevance] [--json]")
    }
} catch {
    fail("\(error)")
}
