import Foundation
import Testing
@testable import Engine
@testable import EngineAssets
import EngineMCP

// Running a Web export (WebExportServer.swift, WebRun.swift, docs/Web.md "Running from the editor"):
// the local server answered over real sockets (types, caching, ranges, precompressed files, path
// safety, ports), build.web and its defaults, player.json's orientation, and the commands Run
// opens the game with. Nothing here builds for WebAssembly or opens a browser.

private func webSiteFolder() throws -> URL {
    let url = FileManager.default.temporaryDirectory.appendingPathComponent("WebRunTests-\(UUID().uuidString)/Site", isDirectory: true)
    try FileManager.default.createDirectory(at: url, withIntermediateDirectories: true)
    try Data("<!doctype html><title>Game</title>".utf8).write(to: url.appendingPathComponent("index.html"))
    try FileManager.default.createDirectory(at: url.appendingPathComponent("app"), withIntermediateDirectories: true)
    try Data((0..<300_000).map { UInt8($0 % 251) }).write(to: url.appendingPathComponent("app/Game.wasm"))
    try Data("{\"wasm\": \"app/Game.wasm\"}".utf8).write(to: url.appendingPathComponent("player.json"))
    try Data("secret".utf8).write(to: url.deletingLastPathComponent().appendingPathComponent("outside.txt"))
    return url
}

/// A response read off a real connection.
private struct Reply {
    var status: Int
    /// Lowercased names.
    var headers: [String: String]
    var body: Data
}

/// Sends one request (`Connection: close`) to 127.0.0.1:`port` and reads the whole reply.
private func request(_ port: UInt16, _ path: String, method: String = "GET", headers: [String: String] = [:]) throws -> Reply {
    let socket = try Socket.connect(host: "127.0.0.1", port: port)
    defer { socket.close() }
    socket.setReceiveTimeout(10)
    var text = "\(method) \(path) HTTP/1.1\r\nHost: localhost:\(port)\r\nConnection: close\r\n"
    for (name, value) in headers { text += "\(name): \(value)\r\n" }
    socket.send(Data((text + "\r\n").utf8))
    var data = Data()
    while let chunk = socket.receive() { data.append(chunk) }
    let end = try #require(data.range(of: Data("\r\n\r\n".utf8)))
    let head = String(decoding: data[..<end.lowerBound], as: UTF8.self).components(separatedBy: "\r\n")
    let status = Int(head[0].split(separator: " ")[1]) ?? 0
    var fields: [String: String] = [:]
    for line in head.dropFirst() {
        guard let colon = line.firstIndex(of: ":") else { continue }
        fields[line[..<colon].lowercased()] = line[line.index(after: colon)...].trimmingCharacters(in: .whitespaces)
    }
    return Reply(status: status, headers: fields, body: Data(data[end.upperBound...]))
}

@Suite(.serialized) struct WebRunTests {
    @Test func servesTheExportWithTypesAndNoCache() throws {
        let site = try webSiteFolder()
        let server = try WebExportServer.start(root: site, port: 0)
        defer { server.stop() }
        #expect(server.localURL == "http://localhost:\(server.port)/" && server.networkURLs.isEmpty && !server.listensOnNetwork)

        let index = try request(server.port, "/")
        #expect(index.status == 200 && index.headers["content-type"] == "text/html; charset=utf-8")
        #expect(index.headers["cache-control"] == "no-cache" && String(decoding: index.body, as: UTF8.self).contains("<title>Game"))
        let wasm = try request(server.port, "/app/Game.wasm")
        #expect(wasm.status == 200 && wasm.headers["content-type"] == "application/wasm")
        #expect(wasm.body == (try Data(contentsOf: site.appendingPathComponent("app/Game.wasm"))))
        #expect(wasm.headers["content-length"] == "300000")
        #expect(try request(server.port, "/player.json").headers["content-type"] == "application/json; charset=utf-8")
        // A folder serves its index.html; a query is ignored.
        #expect(try request(server.port, "/?scene=Main.scene").status == 200)
        #expect(try request(server.port, "/missing.js").status == 404)
        #expect(try request(server.port, "/", method: "POST").status == 405)

        // HEAD: the length, no body.
        let head = try request(server.port, "/app/Game.wasm", method: "HEAD")
        #expect(head.status == 200 && head.headers["content-length"] == "300000" && head.body.isEmpty)

        // Unchanged: 304 for the ETag; a re-export (new content) is sent again.
        let etag = try #require(wasm.headers["etag"])
        #expect(try request(server.port, "/app/Game.wasm", headers: ["If-None-Match": etag]).status == 304)
        try Data("<!doctype html><title>Again</title>".utf8).write(to: site.appendingPathComponent("index.html"))
        let again = try request(server.port, "/", headers: ["If-None-Match": try #require(index.headers["etag"])])
        #expect(again.status == 200 && String(decoding: again.body, as: UTF8.self).contains("Again"))
    }

    @Test func refusesPathsOutsideTheFolder() throws {
        let site = try webSiteFolder()
        try FileManager.default.createSymbolicLink(at: site.appendingPathComponent("link.txt"),
                                                   withDestinationURL: site.deletingLastPathComponent().appendingPathComponent("outside.txt"))
        try Data("x".utf8).write(to: site.appendingPathComponent(".hidden"))
        let server = try WebExportServer.start(root: site, port: 0)
        defer { server.stop() }
        for path in ["/../outside.txt", "/%2e%2e/outside.txt", "/app/%2E%2E/%2E%2E/outside.txt", "/..%2foutside.txt",
                     "/app/..\\..\\outside.txt", "/link.txt", "/.hidden", "/index.html%00.js"] {
            let reply = try request(server.port, path)
            #expect(reply.status == 404, "\(path)")
            #expect(!String(decoding: reply.body, as: UTF8.self).contains("secret"), "\(path)")
        }
        #expect(WebExportServer.resolve(path: "/app/Game.wasm", in: site)?.lastPathComponent == "Game.wasm")
        #expect(WebExportServer.resolve(path: "/app/../index.html", in: site) == nil)
    }

    @Test func rangesAndPrecompressedFiles() throws {
        let site = try webSiteFolder()
        let wasm = try Data(contentsOf: site.appendingPathComponent("app/Game.wasm"))
        let server = try WebExportServer.start(root: site, port: 0)
        defer { server.stop() }
        let part = try request(server.port, "/app/Game.wasm", headers: ["Range": "bytes=100-199"])
        #expect(part.status == 206 && part.headers["content-range"] == "bytes 100-199/300000" && part.body == wasm[100..<200])
        let tail = try request(server.port, "/app/Game.wasm", headers: ["Range": "bytes=-10"])
        #expect(tail.status == 206 && tail.body == wasm.suffix(10))
        #expect(try request(server.port, "/app/Game.wasm", headers: ["Range": "bytes=400000-"]).status == 416)
        #expect(WebExportServer.byteRange("bytes=5-", size: 10) == 5..<10 && WebExportServer.byteRange("bytes=0-1,4-5", size: 10) == nil)

        // A .br sibling goes to browsers that accept brotli, with the original's type; others get the file.
        let brotli = Data("pretend brotli".utf8)
        try brotli.write(to: site.appendingPathComponent("app/Game.wasm.br"))
        try Data("pretend gzip".utf8).write(to: site.appendingPathComponent("app/Game.wasm.gz"))
        let br = try request(server.port, "/app/Game.wasm", headers: ["Accept-Encoding": "gzip, deflate, br"])
        #expect(br.status == 200 && br.headers["content-encoding"] == "br" && br.headers["content-type"] == "application/wasm")
        #expect(br.body == brotli && br.headers["vary"] == "Accept-Encoding")
        let gz = try request(server.port, "/app/Game.wasm", headers: ["Accept-Encoding": "gzip, br;q=0"])
        #expect(gz.headers["content-encoding"] == "gzip" && gz.body == Data("pretend gzip".utf8))
        let plain = try request(server.port, "/app/Game.wasm")
        #expect(plain.headers["content-encoding"] == nil && plain.body == wasm)
        // A sibling older than the file (a stale one) is ignored.
        let old = Date(timeIntervalSinceNow: -3600)
        try FileManager.default.setAttributes([.modificationDate: old], ofItemAtPath: site.appendingPathComponent("app/Game.wasm.br").path)
        try FileManager.default.setAttributes([.modificationDate: old], ofItemAtPath: site.appendingPathComponent("app/Game.wasm.gz").path)
        #expect(try request(server.port, "/app/Game.wasm", headers: ["Accept-Encoding": "br"]).headers["content-encoding"] == nil)
    }

    @Test func takesTheNextFreePortAndStops() throws {
        let site = try webSiteFolder()
        let first = try WebExportServer.start(root: site, port: 0)
        // Its port is taken: the next one.
        let second = try WebExportServer.start(root: site, port: Int(first.port))
        #expect(second.port != first.port && second.port > first.port)
        #expect(try request(second.port, "/").status == 200)
        second.stop()
        first.stop()
        #expect(!first.isRunning)
        #expect(throws: (any Error).self) { _ = try request(first.port, "/") }
        // The port is free again.
        let again = try WebExportServer.start(root: site, port: Int(first.port))
        defer { again.stop() }
        #expect(again.port == first.port)
        #expect(throws: GameExportError.self) { _ = try WebExportServer.start(root: site.appendingPathComponent("nope"), port: 0) }
    }

    @Test func listensOnTheNetwork() throws {
        let site = try webSiteFolder()
        let server = try WebExportServer.start(root: site, port: 0, lan: true)
        defer { server.stop() }
        #expect(server.listensOnNetwork)
        #expect(try request(server.port, "/").status == 200)
        for url in server.networkURLs {
            #expect(url.hasPrefix("http://") && url.hasSuffix(":\(server.port)/") && !url.contains("127.0.0.1"))
        }
        #expect(server.urls.first == server.localURL)
        for address in WebExportServer.lanAddresses() { #expect(!address.hasPrefix("127.") && !address.hasPrefix("169.254.")) }
    }

    @Test func mimeTypes() {
        #expect(WebExportServer.mimeType(for: "Game.wasm") == "application/wasm")
        #expect(WebExportServer.mimeType(for: "loader.js") == "text/javascript; charset=utf-8")
        #expect(WebExportServer.mimeType(for: "basic.wgsl") == "text/plain; charset=utf-8")
        #expect(WebExportServer.mimeType(for: "game.bc.pack") == "application/octet-stream")
        #expect(WebExportServer.mimeType(for: "Inter.ttf") == "font/ttf")
    }

    @Test func buildWebSettingsRoundTripAndRunOptions() throws {
        let json = #"{"renderer": "webgl2", "textureFamilies": ["astc"], "open": "android", "device": "ZD222WGPHX", "port": 9000, "lan": true}"#
        let settings = try JSONDecoder().decode(WebBuildSettings.self, from: Data(json.utf8))
        #expect(settings == WebBuildSettings(renderer: .webgl2, textureFamilies: [.astc], open: .android, device: "ZD222WGPHX", port: 9000, lan: true))
        let build = try JSONDecoder().decode(GameBuildSettings.self, from: Data(#"{"web": {"open": "network"}}"#.utf8))
        #expect(build.web?.open == .network)

        let options = WebRunOptions(settings: settings)
        #expect(options == WebRunOptions(open: .android, device: "ZD222WGPHX", port: 9000, lan: true))
        let defaults = WebRunOptions(settings: nil)
        #expect(defaults.open == .browser && defaults.port == 8080 && !defaults.listensOnNetwork)
        #expect(WebRunOptions(open: .network).listensOnNetwork)
    }

    @Test func buildWebIsTheExportsDefaultAndOrientationGoesToPlayerJSON() throws {
        let cook = CookOptions(scenes: [], target: CookTarget(platform: .web))
        var options = GameExportOptions(name: "Game", gameTarget: "Game", gamePackage: URL(fileURLWithPath: "/tmp"),
                                        enginePackage: URL(fileURLWithPath: "/tmp"), output: URL(fileURLWithPath: "/tmp"), cook: cook)
        var build = GameBuildSettings(mobile: MobileAppSettings(orientation: .portrait))
        build.web = WebBuildSettings(renderer: .webgpu, textureFamilies: [.bc])
        GameExporter.applyWebSettings(to: &options, build: build)
        #expect(options.webRenderer == .webgpu && options.webTextureFamilies == [.bc] && options.webOrientation == .portrait)
        #expect(options.textureFamilies == [.bc])
        // Explicit options are set after it and win.
        options.webRenderer = .webgl2
        #expect(options.webRenderer == .webgl2)
        // Not for other platforms.
        var native = options
        native.cook.target = CookTarget(platform: .macos)
        native.webRenderer = nil
        GameExporter.applyWebSettings(to: &native, build: build)
        #expect(native.webRenderer == nil)

        let config = GameExporter.webPlayerConfig(wasm: "Game.wasm", packName: "Game.pack", orientation: .portrait)
        #expect(config["orientation"] as? String == "portrait")
        #expect(GameExporter.webPlayerConfig(wasm: "Game.wasm", packName: "Game.pack")["orientation"] == nil)
    }

    @Test func openCommands() {
        #expect(WebRun.openCommand(for: "http://localhost:8080/", on: .macos) == ["open", "http://localhost:8080/"])
        #expect(WebRun.openCommand(for: "http://localhost:8080/", on: .linux) == ["xdg-open", "http://localhost:8080/"])
        #expect(WebRun.openCommand(for: "http://localhost:8080/", on: .windows) == ["cmd", "/c", "start", "", "http://localhost:8080/"])
        #expect(WebRun.reverseArguments(port: 8081, serial: "ZD222WGPHX") == ["-s", "ZD222WGPHX", "reverse", "tcp:8081", "tcp:8081"])
        #expect(WebRun.viewArguments(url: "http://localhost:8081/", serial: "ZD222WGPHX")
                == ["-s", "ZD222WGPHX", "shell", "am", "start", "-a", "android.intent.action.VIEW", "-d", "http://localhost:8081/"])
        #expect(WebRun.networkLines([]).isEmpty)
        #expect(WebRun.networkLines(["http://192.168.1.5:8080/"]).last?.contains("WebGL 2") == true)
    }
}
