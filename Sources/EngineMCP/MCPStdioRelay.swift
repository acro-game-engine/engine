#if canImport(Darwin)
import Darwin
#elseif canImport(Glibc)
import Glibc
#elseif canImport(Android)
import Android
#elseif canImport(Musl)
import Musl
#endif
import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

/// Relays a stdio client to a host already serving Streamable HTTP, so a client that launches
/// the host (`Editor --mcp`, from a project's `.mcp.json`) attaches to the one that's open
/// instead of starting another. Lines from standard input go out as POSTs: requests
/// concurrently (a long tool call doesn't hold up the rest), `initialize` (whose response
/// carries the session id) and notifications in order; responses and progress (JSON or an
/// event stream) come back as lines on standard output, and a GET event stream carries the
/// host's own notifications (tools changed, resource updates). At the end of standard input the
/// session is deleted and `run` returns.
///
/// A host that restarts (the editor crashed and was opened again) has lost the session and
/// everything unsaved. Given the `mcp.json` it came from, the relay notices: when the host stops
/// answering or no longer knows the session, and `mcp.json` names another live process, the
/// relay fails that one call with an error that says the editor restarted, then initializes a
/// session with the new host and relays to it. A relay started later (the client reconnected
/// after the crash) puts the same notice in its `initialize` result's `instructions`, from the
/// host pid the last relay for that `mcp.json` saw (`mcp-relay.json` beside it).
public final class MCPStdioRelay: @unchecked Sendable {
    public private(set) var config: MCPConfigFile
    private let configURL: URL?
    private let output: MCPOutput
    /// The client's `initialize` request, replayed to a restarted host.
    private var initializeBody: Data?
    /// Appended to the `initialize` result's instructions (the editor restarted since the last relay).
    private let attachNotice: String?
    private let urlSession: URLSession
    private let lock = NSLock()
    private var sessionID: String?
    private var protocolVersion: String?
    private var streamDelegate: EventStreamDelegate?
    private let inFlight = DispatchGroup()

    init(config: MCPConfigFile, output: MCPOutput, configURL: URL? = nil, attachNotice: String? = nil) {
        self.config = config
        self.configURL = configURL
        self.attachNotice = attachNotice
        self.output = output
        let configuration = URLSessionConfiguration.ephemeral
        configuration.timeoutIntervalForRequest = 24 * 60 * 60  // a tool call can take long (a build)
        configuration.timeoutIntervalForResource = 7 * 24 * 60 * 60
        configuration.connectionProxyDictionary = [:]
        urlSession = URLSession(configuration: configuration)
    }

    /// The host `mcp.json` at `url` describes, when its process is alive and answers with that
    /// token within `timeout` seconds; nil otherwise (no file, a stale one, a host that quit).
    public static func liveHost(configAt url: URL, timeout: TimeInterval = 2) -> MCPConfigFile? {
        guard let data = try? Data(contentsOf: url), let json = try? JSON(data: data),
              let address = json["url"]?.stringValue, let token = json["token"]?.stringValue,
              let endpoint = URL(string: address), let host = endpoint.host,
              MCPHTTPTransport.isLoopback(host: host) else { return nil }
        let pid = Int32(truncatingIfNeeded: json["pid"]?.intValue ?? 0)
        guard pid > 0 else { return nil }
        #if !os(Windows)
        guard kill(pid, 0) == 0 || errno == EPERM else { return nil }
        #endif
        // A request without a session: the host refuses it with 400 once the token checks out
        // (401 means another token, so another host on that port).
        var request = URLRequest(url: endpoint, timeoutInterval: timeout)
        request.httpMethod = "POST"
        request.httpBody = Data(#"{"jsonrpc":"2.0","id":0,"method":"ping"}"#.utf8)
        request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        let configuration = URLSessionConfiguration.ephemeral
        configuration.connectionProxyDictionary = [:]
        let session = URLSession(configuration: configuration)
        defer { session.invalidateAndCancel() }
        guard let (status, _, _) = perform(request, in: session), status == 400 else { return nil }
        return MCPConfigFile(url: address, token: token, pid: pid,
                             serverName: json["mcpServers"]?.objectValue?.keys.first ?? "")
    }

    /// Relays the process's standard input and output until the client closes standard input
    /// or the host goes away. Returns the exit code.
    /// `configURL`, the `mcp.json` `config` was read from, lets the relay follow the host when it
    /// restarts and tell the client (see the type's notes).
    public static func run(config: MCPConfigFile, configURL: URL? = nil) -> Int32 {
        MCPStdioTransport.ignoreBrokenPipes()
        let output = LineOutput(handle: MCPStdioTransport.claimStandardOutput())
        let notice = configURL.flatMap { recordAttach(pid: config.pid, configURL: $0) }
        let relay = MCPStdioRelay(config: config, output: output, configURL: configURL, attachNotice: notice)
        MCPServer.logToStandardError("MCP: attached to the running host at \(config.url) (pid \(config.pid))")
        if let notice { MCPServer.logToStandardError("MCP: \(notice)") }
        return relay.relay(input: .standardInput)
    }

    /// The file beside `mcp.json` with the host pid the last relay attached to.
    static func attachRecordURL(_ configURL: URL) -> URL {
        configURL.deletingLastPathComponent().appendingPathComponent("mcp-relay.json")
    }

    /// Records that a relay attached to `pid`, and returns a notice when the last relay for this
    /// `mcp.json` was attached to another host that has exited since.
    static func recordAttach(pid: Int32, configURL: URL) -> String? {
        let record = attachRecordURL(configURL)
        var notice: String?
        if let data = try? Data(contentsOf: record), let json = try? JSON(data: data),
           let last = json["hostPid"]?.intValue.map({ Int32(truncatingIfNeeded: $0) }), last > 0, last != pid, !isAlive(last) {
            notice = restartNotice(from: last, to: pid)
        }
        try? JSON.object(["hostPid": .int(Int64(pid))]).data().write(to: record, options: .atomic)
        return notice
    }

    static func restartNotice(from old: Int32, to new: Int32) -> String {
        "The editor restarted since the last MCP session (process \(old) exited, now \(new)): it has the project as "
            + "last saved on disk, and changes that weren't saved are gone. Check the open scene and the project's "
            + "state before going on."
    }

    static func isAlive(_ pid: Int32) -> Bool {
        #if os(Windows)
        return true
        #else
        return kill(pid, 0) == 0 || errno == EPERM
        #endif
    }

    func relay(input: FileHandle) -> Int32 {
        var buffer = Data()
        while true {
            #if os(Windows)
            let chunk = input.availableData
            if chunk.isEmpty { break }
            #else
            guard let chunk = MCPStdioTransport.read(input.fileDescriptor) else { break }
            #endif
            buffer.append(chunk)
            while let newline = buffer.firstIndex(of: UInt8(ascii: "\n")) {
                let line = Data(buffer[buffer.startIndex..<newline])
                buffer = Data(buffer[buffer.index(after: newline)...])
                receive(line)
            }
        }
        if !buffer.isEmpty { receive(buffer) }
        inFlight.wait()
        closeSession()
        return 0
    }

    // MARK: Client → host

    private func receive(_ line: Data) {
        let trimmed = line.filter { $0 != UInt8(ascii: "\r") }
        guard !trimmed.allSatisfy({ $0 == UInt8(ascii: " ") || $0 == UInt8(ascii: "\t") }) else { return }
        guard let message = try? JSON(data: trimmed) else {
            output.send(["jsonrpc": "2.0", "id": nil, "error": ["code": -32700, "message": "Parse error"]])
            return
        }
        let messages: [JSON]
        if case .array(let batch) = message { messages = batch } else { messages = [message] }
        if messages.contains(where: { $0["method"]?.stringValue == "initialize" }) {
            // Synchronously: everything after it needs the session id.
            lock.withLock { initializeBody = Data(trimmed) }
            post(trimmed, requests: messages)
            openEventStream()
        } else if !messages.contains(where: { $0["method"] != nil && $0["id"] != nil }) {
            // Notifications and answers (202 right away), in order: `initialized` or a
            // cancellation must not be overtaken by the requests after it.
            post(trimmed, requests: messages)
        } else {
            inFlight.enter()
            Thread.detachNewThread { [self] in
                post(trimmed, requests: messages)
                inFlight.leave()
            }
        }
    }

    private func post(_ body: Data, requests messages: [JSON]) {
        // A restart noticed on a notification or another call: the next request reports it.
        if failWithPendingRestart(messages) { return }
        var request = makeRequest(method: "POST")
        request.httpBody = body
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("application/json, text/event-stream", forHTTPHeaderField: "Accept")
        let sentTo = lock.withLock { config }
        guard let (status, headers, data) = Self.perform(request, in: urlSession) else {
            if followRestart(from: sentTo) {
                _ = failWithPendingRestart(messages)
            } else {
                fail(messages, "The editor at \(sentTo.url) went away")
            }
            return
        }
        if status == 404, followRestart(from: sentTo) {
            _ = failWithPendingRestart(messages)
            return
        }
        if let id = headers["mcp-session-id"] {
            lock.withLock { sessionID = id }
        }
        guard status == 200 else {
            if status != 202 {
                // A JSON-RPC error body when the host sent one, else a made-up one per request.
                if let json = try? JSON(data: data), json["error"] != nil, messages.count == 1 {
                    output.send(Self.withID(json, messages[0]["id"]))
                } else {
                    fail(messages, "The editor answered HTTP \(status): \(String(decoding: data, as: UTF8.self))")
                }
            }
            return
        }
        var replies: [JSON] = []
        if headers["content-type"]?.contains("text/event-stream") == true {
            replies = SSEParser.events(in: data)
        } else if let json = try? JSON(data: data) {
            replies = [json]
        }
        for reply in replies {
            if let version = reply["result"]?["protocolVersion"]?.stringValue, reply["result"]?["serverInfo"] != nil {
                lock.withLock { protocolVersion = version }
                if let attachNotice {
                    output.send(Self.appendingInstructions(attachNotice, to: reply))
                    continue
                }
            }
            output.send(reply)
        }
    }

    /// `reply` (an initialize response) with `text` added to its result's instructions.
    static func appendingInstructions(_ text: String, to reply: JSON) -> JSON {
        guard case .object(var object) = reply, case .object(var result)? = object["result"] else { return reply }
        let existing = result["instructions"]?.stringValue ?? ""
        result["instructions"] = .string(existing.isEmpty ? text : existing + "\n\n" + text)
        object["result"] = .object(result)
        return .object(object)
    }

    /// The restart error the next request gets (set by `followRestart`).
    private var pendingRestart: String?

    /// Fails `messages` with the pending restart error when they hold a request (taking it);
    /// true when it did. Notifications leave it for the next request.
    private func failWithPendingRestart(_ messages: [JSON]) -> Bool {
        guard messages.contains(where: { $0["method"] != nil && $0["id"] != nil }),
              let notice = lock.withLock({ () -> String? in defer { pendingRestart = nil }; return pendingRestart }) else { return false }
        fail(messages, notice)
        return true
    }

    /// When the host `sentTo` is gone and `mcp.json` names another live one: switches to it,
    /// initializes a session there with the client's own `initialize`, and leaves the error for
    /// the next request (this one, when it is one) in `pendingRestart`. False when there's no
    /// other host (or no `mcp.json` to look in).
    private func followRestart(from sentTo: MCPConfigFile) -> Bool {
        guard let configURL else { return false }
        restartLock.lock()
        defer { restartLock.unlock() }
        let current = lock.withLock { config }
        if current.pid != sentTo.pid || current.url != sentTo.url {
            // Another call already moved to the new host: this one went to the old one.
            lock.withLock { pendingRestart = Self.restartNotice(from: sentTo.pid, to: current.pid) + " This call didn't complete (it may not have run at all); check the state, then retry it." }
            return true
        }
        guard let host = Self.liveHost(configAt: configURL), host.pid != sentTo.pid || host.token != sentTo.token,
              let body = lock.withLock({ initializeBody }) else { return false }
        streamDelegate?.cancel()
        lock.withLock {
            config = host
            sessionID = nil
        }
        _ = Self.recordAttach(pid: host.pid, configURL: configURL)
        MCPServer.logToStandardError("MCP relay: the host restarted (pid \(sentTo.pid) → \(host.pid)); attached to the new one")
        // The client's initialize and initialized again, with nothing sent back: the client
        // already has its session as far as it knows.
        var request = makeRequest(method: "POST")
        request.httpBody = body
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("application/json, text/event-stream", forHTTPHeaderField: "Accept")
        if let (_, headers, _) = Self.perform(request, in: urlSession), let id = headers["mcp-session-id"] {
            lock.withLock { sessionID = id }
            var initialized = makeRequest(method: "POST")
            initialized.httpBody = Data(#"{"jsonrpc":"2.0","method":"notifications/initialized"}"#.utf8)
            initialized.setValue("application/json", forHTTPHeaderField: "Content-Type")
            initialized.setValue("application/json, text/event-stream", forHTTPHeaderField: "Accept")
            _ = Self.perform(initialized, in: urlSession)
            openEventStream()
        }
        lock.withLock { pendingRestart = Self.restartNotice(from: sentTo.pid, to: host.pid) + " This call didn't complete (it may not have run at all); check the state, then retry it." }
        return true
    }
    private let restartLock = NSLock()

    private func makeRequest(method: String) -> URLRequest {
        let (session, version, host) = lock.withLock { (sessionID, protocolVersion, config) }
        var request = URLRequest(url: URL(string: host.url)!)
        request.httpMethod = method
        request.setValue("Bearer \(host.token)", forHTTPHeaderField: "Authorization")
        if let session { request.setValue(session, forHTTPHeaderField: "Mcp-Session-Id") }
        if let version { request.setValue(version, forHTTPHeaderField: "MCP-Protocol-Version") }
        return request
    }

    /// An error response for each request in `messages` (notifications get none).
    private func fail(_ messages: [JSON], _ reason: String) {
        MCPServer.logToStandardError("MCP relay: \(reason)")
        for message in messages where message["method"] != nil {
            guard let id = message["id"] else { continue }
            output.send(["jsonrpc": "2.0", "id": id, "error": ["code": -32603, "message": .string(reason)]])
        }
    }

    private static func withID(_ error: JSON, _ id: JSON?) -> JSON {
        guard case .object(var object) = error else { return error }
        if object["id"] == nil || object["id"] == .null { object["id"] = id ?? .null }
        return .object(object)
    }

    private func closeSession() {
        streamDelegate?.cancel()
        guard lock.withLock({ sessionID }) != nil else { return }
        var request = makeRequest(method: "DELETE")
        request.timeoutInterval = 2
        _ = Self.perform(request, in: urlSession)
        urlSession.invalidateAndCancel()
    }

    // MARK: Host → client

    /// The session's GET event stream: the host's notifications, as they come.
    private func openEventStream() {
        guard lock.withLock({ sessionID }) != nil else { return }
        var request = makeRequest(method: "GET")
        request.setValue("text/event-stream", forHTTPHeaderField: "Accept")
        let delegate = EventStreamDelegate(output: output)
        streamDelegate = delegate
        delegate.start(request)
    }

    /// Runs `request` to completion: status, lowercased headers and body; nil when it failed.
    static func perform(_ request: URLRequest, in session: URLSession) -> (Int, [String: String], Data)? {
        let box = ResultBox()
        let done = DispatchSemaphore(value: 0)
        session.dataTask(with: request) { data, response, _ in
            if let http = response as? HTTPURLResponse {
                var headers: [String: String] = [:]
                for (name, value) in http.allHeaderFields { headers[String(describing: name).lowercased()] = String(describing: value) }
                box.value = (http.statusCode, headers, data ?? Data())
            }
            done.signal()
        }.resume()
        done.wait()
        return box.value
    }

    private final class ResultBox: @unchecked Sendable {
        var value: (Int, [String: String], Data)?
    }
}

/// `data:` lines of a `text/event-stream` body, as JSON-RPC messages.
enum SSEParser {
    static func events(in data: Data) -> [JSON] {
        var parser = Incremental()
        return parser.feed(data)
    }

    /// Splits a stream that arrives in pieces into events.
    struct Incremental {
        private var buffer = Data()
        private var lines: [String] = []

        mutating func feed(_ chunk: Data) -> [JSON] {
            buffer.append(chunk)
            var events: [JSON] = []
            while let newline = buffer.firstIndex(of: UInt8(ascii: "\n")) {
                var line = String(decoding: buffer[buffer.startIndex..<newline], as: UTF8.self)
                buffer = Data(buffer[buffer.index(after: newline)...])
                if line.hasSuffix("\r") { line.removeLast() }
                if line.isEmpty {
                    if !lines.isEmpty, let json = try? JSON(parsing: lines.joined(separator: "\n")) { events.append(json) }
                    lines = []
                } else if line.hasPrefix("data:") {
                    var value = line.dropFirst(5)
                    if value.first == " " { value = value.dropFirst() }
                    lines.append(String(value))
                }
            }
            return events
        }
    }
}

/// Reads the GET event stream as it arrives and forwards each event.
private final class EventStreamDelegate: NSObject, URLSessionDataDelegate, @unchecked Sendable {
    private let output: MCPOutput
    private let lock = NSLock()
    private var parser = SSEParser.Incremental()
    private var session: URLSession?

    init(output: MCPOutput) {
        self.output = output
    }

    func start(_ request: URLRequest) {
        let configuration = URLSessionConfiguration.ephemeral
        configuration.timeoutIntervalForRequest = 24 * 60 * 60  // keepalives come every 15 s
        configuration.timeoutIntervalForResource = 365 * 24 * 60 * 60
        configuration.connectionProxyDictionary = [:]
        let session = URLSession(configuration: configuration, delegate: self, delegateQueue: nil)
        lock.withLock { self.session = session }
        session.dataTask(with: request).resume()
    }

    func cancel() {
        lock.withLock { session }?.invalidateAndCancel()
    }

    func urlSession(_ session: URLSession, dataTask: URLSessionDataTask, didReceive data: Data) {
        let events = lock.withLock { parser.feed(data) }
        for event in events { output.send(event) }
    }
}
