import Foundation
import Testing
@testable import EngineMCP

// `Editor --mcp` attaching to a running host: the relay between a stdio client (pipes here)
// and the host's Streamable HTTP transport on a real loopback socket.

@MainActor private final class EchoTools: MCPToolProvider {
    var tools: [MCPTool] { [MCPTool(name: "echo", description: "Returns its arguments.")] }
    func callTool(_ name: String, arguments: JSON, context: MCPCallContext) -> MCPToolOutcome {
        context.progress(1, total: 1, message: "echoing")
        return .result(.success(arguments))
    }
}

/// Collects what the relay writes to the client.
private final class Collected: MCPOutput, @unchecked Sendable {
    private let lock = NSLock()
    private var messages: [JSON] = []
    var all: [JSON] { lock.withLock { messages } }
    func send(_ message: JSON) { lock.withLock { messages.append(message) } }
}

@MainActor @Suite(.serialized) struct MCPStdioRelayTests {
    /// The server holds its tool provider weakly.
    private let tools = EchoTools()

    private func host() throws -> (MCPServer, MCPHTTPTransport, URL) {
        let server = MCPServer(info: .init(name: "relay-test", version: "1"))
        server.log = { _ in }
        server.tools = tools
        let transport = try MCPHTTPTransport.start(inbox: server.inbox, port: 0, token: MCPHTTPTransport.makeToken())
        transport.log = { _ in }
        let file = FileManager.default.temporaryDirectory.appendingPathComponent("relay-\(UUID().uuidString)/mcp.json")
        try MCPConfigFile(url: transport.url, token: transport.token, serverName: "acro").write(to: file)
        return (server, transport, file)
    }

    /// Pumps `server` until `done` or a few seconds pass.
    private func pump(_ server: MCPServer, until done: () -> Bool) async throws {
        let deadline = Date().addingTimeInterval(10)
        while !done() && Date() < deadline {
            server.pump()
            try await Task.sleep(nanoseconds: 2_000_000)
        }
    }

    @Test func findsOnlyALiveHost() async throws {
        let (server, transport, file) = try host()
        defer { transport.stop() }
        let found = Task.detached { MCPStdioRelay.liveHost(configAt: file) }
        try await pump(server) { false == false }
        #expect(await found.value?.url == transport.url)

        // Another token (another host on the port), a dead pid, a detached file, no file.
        try MCPConfigFile(url: transport.url, token: MCPHTTPTransport.makeToken(), serverName: "acro").write(to: file)
        #expect(MCPStdioRelay.liveHost(configAt: file) == nil)
        try MCPConfigFile(url: transport.url, token: transport.token, pid: 0, serverName: "acro").write(to: file)
        #expect(MCPStdioRelay.liveHost(configAt: file) == nil)
        try MCPConfigFile(url: transport.url, token: transport.token, pid: Int32.max - 1, serverName: "acro").write(to: file)
        #expect(MCPStdioRelay.liveHost(configAt: file) == nil)
        #expect(MCPStdioRelay.liveHost(configAt: file.deletingLastPathComponent().appendingPathComponent("none.json")) == nil)
    }

    @Test func relaysAClientToTheHost() async throws {
        let (server, transport, file) = try host()
        defer { transport.stop() }
        let config = try #require(MCPStdioRelay.liveHost(configAt: file))
        let collected = Collected()
        let relay = MCPStdioRelay(config: config, output: collected)
        let input = Pipe()
        let finished = Task.detached { relay.relay(input: input.fileHandleForReading) }
        func write(_ message: JSON) { input.fileHandleForWriting.write(message.data() + Data("\n".utf8)) }

        write(["jsonrpc": "2.0", "id": 1, "method": "initialize",
               "params": ["protocolVersion": "2025-06-18", "capabilities": [:], "clientInfo": ["name": "t", "version": "1"]]])
        try await pump(server) { collected.all.count >= 1 }
        #expect(collected.all.first?["result"]?["protocolVersion"] == "2025-06-18")

        // Right after the notification: it must reach the host first.
        write(["jsonrpc": "2.0", "method": "notifications/initialized"])
        write(["jsonrpc": "2.0", "id": 2, "method": "tools/call",
               "params": ["name": "echo", "arguments": ["hello": "world"], "_meta": ["progressToken": 7]]])
        try await pump(server) { collected.all.contains { $0["id"] == 2 } }
        let call = collected.all.dropFirst()
        #expect(call.map { $0["method"] } == ["notifications/progress", nil])
        #expect(call.last?["result"]?["structuredContent"] == ["hello": "world"])

        // The host's own notifications arrive over the event stream.
        let before = collected.all.count
        try await pump(server) {
            server.toolsChanged()
            return collected.all.count > before
        }
        #expect(collected.all.last?["method"] == "notifications/tools/list_changed")

        // End of input: the relay deletes the session and returns.
        input.fileHandleForWriting.closeFile()
        let code = Task.detached { await finished.value }
        try await pump(server) { false == false }
        #expect(await code.value == 0)
    }

    /// Bug report 2026-12-20: the editor crashed and was opened again, and the agent went on
    /// without knowing. The relay fails the first call to the gone host with a "restarted" error,
    /// then relays to the new host (here another transport in this process, named by mcp.json).
    @Test func followsARestartedHostAndSaysSoOnce() async throws {
        let (server, transport, file) = try host()
        let config = try #require(MCPStdioRelay.liveHost(configAt: file))
        let collected = Collected()
        let relay = MCPStdioRelay(config: config, output: collected, configURL: file)
        let input = Pipe()
        let finished = Task.detached { relay.relay(input: input.fileHandleForReading) }
        func write(_ message: JSON) { input.fileHandleForWriting.write(message.data() + Data("\n".utf8)) }
        write(["jsonrpc": "2.0", "id": 1, "method": "initialize",
               "params": ["protocolVersion": "2025-06-18", "capabilities": [:], "clientInfo": ["name": "t", "version": "1"]]])
        try await pump(server) { collected.all.count >= 1 }
        write(["jsonrpc": "2.0", "method": "notifications/initialized"])

        // The host goes away; another one takes over the project's mcp.json.
        transport.stop()
        let second = MCPServer(info: .init(name: "relay-test-2", version: "1"))
        second.log = { _ in }
        second.tools = tools
        let restarted = try MCPHTTPTransport.start(inbox: second.inbox, port: 0, token: MCPHTTPTransport.makeToken())
        restarted.log = { _ in }
        defer { restarted.stop() }
        try MCPConfigFile(url: restarted.url, token: restarted.token, serverName: "acro").write(to: file)

        write(["jsonrpc": "2.0", "id": 2, "method": "tools/call", "params": ["name": "echo", "arguments": ["n": 1]]])
        try await pump(second) { collected.all.contains { $0["id"] == 2 } }
        let failed = try #require(collected.all.first { $0["id"] == 2 })
        let message = failed["error"]?["message"]?.stringValue ?? ""
        #expect(message.contains("The editor restarted") && message.contains("didn't complete"), "\(failed)")

        // The next call reaches the new host.
        write(["jsonrpc": "2.0", "id": 3, "method": "tools/call", "params": ["name": "echo", "arguments": ["n": 2]]])
        try await pump(second) { collected.all.contains { $0["id"] == 3 } }
        #expect(collected.all.first { $0["id"] == 3 }?["result"]?["structuredContent"] == ["n": 2])
        #expect(relay.config.url == restarted.url)

        input.fileHandleForWriting.closeFile()
        let code = Task.detached { await finished.value }
        try await pump(second) { false == false }
        #expect(await code.value == 0)
    }

    /// A relay started after the editor it last served exited says so in `initialize`.
    @Test func aNewRelayAfterAHostExitedAddsANotice() async throws {
        let (server, transport, file) = try host()
        defer { transport.stop() }
        let config = try #require(MCPStdioRelay.liveHost(configAt: file))
        // First attach: nothing to report. Then one recorded for a process that has exited.
        #expect(MCPStdioRelay.recordAttach(pid: config.pid, configURL: file) == nil)
        #expect(MCPStdioRelay.recordAttach(pid: config.pid, configURL: file) == nil)
        try JSON.object(["hostPid": .int(Int64(Int32.max - 1))]).data().write(to: MCPStdioRelay.attachRecordURL(file))
        let notice = try #require(MCPStdioRelay.recordAttach(pid: config.pid, configURL: file))
        #expect(notice.contains("The editor restarted"))

        let collected = Collected()
        let relay = MCPStdioRelay(config: config, output: collected, configURL: file, attachNotice: notice)
        let input = Pipe()
        let finished = Task.detached { relay.relay(input: input.fileHandleForReading) }
        input.fileHandleForWriting.write(JSON.object(["jsonrpc": "2.0", "id": 1, "method": "initialize",
            "params": ["protocolVersion": "2025-06-18", "capabilities": [:], "clientInfo": ["name": "t", "version": "1"]]]).data() + Data("\n".utf8))
        try await pump(server) { collected.all.count >= 1 }
        #expect(collected.all.first?["result"]?["instructions"]?.stringValue?.contains("The editor restarted") == true)
        input.fileHandleForWriting.closeFile()
        let code = Task.detached { await finished.value }
        try await pump(server) { false == false }
        #expect(await code.value == 0)
    }
}
