// The browser client of the NetZone transport check (ACRO_NEEDS item 4, docs/Networking.md
// "Transports"): a NetZone.Client over the browser's WebSocket (WebSocketClientTransport, via
// JavaScriptKit), walking its player in a circle and logging what it sees of the others, one
// JSON object per console line prefixed "[acro]", also kept in `globalThis.acroNet`. The
// server URL and label come from the page (`globalThis.acro.netURL`, `.netLabel`: index.html
// takes them from ?server= and ?label=). With ?token= (hex, from `NetZone token`; a real client
// gets it from a login service) it connects to a server that requires connect tokens, over wss://
// (WebAssembly builds have no packet encryption, so TLS protects the packets); without it,
// insecure development mode. check.mjs runs it in Playwright's Chromium next to a
// native NetZone server and a native UDP client.
//
//   ENGINE_WASM=1 ~/.swiftly/bin/swift package --swift-sdk swift-6.4.2-RELEASE_wasm \
//       --scratch-path .build-wasm js --product WebNetClient -c release   (debug links fail: Foundation.Bundle)
//   (cd ~/.acro-webtools && node <repo>/Spikes/WebNetClient/check.mjs \
//       <repo>/.build-wasm/plugins/PackageToJS/outputs/Package <repo>/.build/debug/NetZone)
import JavaScriptKit
import EngineNet
import NetZoneKit

func log(_ line: String) {
    _ = JSObject.global.console.log("[acro] \(line)")
}

@MainActor
final class WebClient {
    let zone: NetZone.Client
    let transport: WebSocketClientTransport
    var lastTime: Double?
    var nextReport = 0.5

    init(url: String, label: String, token: NetConnectToken?) throws {
        transport = try WebSocketClientTransport(url: url)
        let security: NetClientSecurity = token.map { .connectToken($0) } ?? .insecureDevelopment
        zone = NetZone.Client(transport: transport, server: transport.server, label: label, security: security)
    }

    func tick(now: Double) {
        let dt = lastTime.map { min(max((now - $0) / 1000, 0), 0.1) } ?? 1.0 / 60.0
        lastTime = now
        zone.update(dt: dt)
        if zone.time >= nextReport {
            nextReport += 0.5
            let report = zone.reportJSON()
            JSObject.global.acroNet = .string(report)
            log(report)
        }
    }
}

let page = JSObject.global.acro.object
let url = page?.netURL.string ?? "ws://localhost:\(NetZone.defaultWebSocketPort)/"
let label = page?.netLabel.string ?? "web"
let token = page?.netToken.string.flatMap { try? NetConnectToken(hex: $0) }
var client: WebClient?
do {
    client = try WebClient(url: url, label: label, token: token)
    log("{\"t\":\"start\",\"url\":\"\(url)\",\"label\":\"\(label)\",\"token\":\(token != nil)}")
} catch {
    log("{\"t\":\"error\",\"error\":\"\(error)\"}")
}

// A 60 Hz timer drives the client (also in a background tab, unlike requestAnimationFrame).
nonisolated(unsafe) var timer: JSClosure?
timer = JSClosure { _ in
    let now = JSObject.global.performance.now().number ?? 0
    MainActor.assumeIsolated { client?.tick(now: now) }
    return .undefined
}
_ = JSObject.global.setInterval!(timer!, 1000.0 / 60.0)
