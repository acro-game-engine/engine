// Lobbies, host migration, NAT punch-through and the relay (Roadmap 8B). The lobby flow runs over
// a LoopbackNetwork (simulated time, deterministic); punch-through and the relay run over real UDP
// sockets on 127.0.0.1 with a RendezvousServer. See docs/Networking.md, "Lobbies".
import Foundation
import Testing
@testable import Engine
@testable import EngineKit
@testable import EngineCore
@testable import EngineScene
@testable import EngineNet
@testable import EngineSteam
@testable import EngineAssets
@testable import EngineUI
@testable import EngineGameUI

@MainActor @Suite struct Lobby8BTests {
    /// Players of one loopback lobby service, stepped together. Players in `silent` aren't updated
    /// (as if their game froze or crashed).
    @MainActor final class Players {
        let service: LoopbackLobbyService
        var lobbies: [Lobby] = []
        var events: [[LobbyEvent]] = []
        var silent: Set<Int> = []

        init(_ names: [String], conditions: LinkConditions = .perfect) {
            var options = LobbyServer.Options()
            options.seed = 8
            service = LoopbackLobbyService(options: options, conditions: conditions)
            for name in names { add(name) }
        }

        @discardableResult
        func add(_ name: String) -> Lobby {
            lobbies.append(service.makeLobby(playerName: name))
            events.append([])
            return lobbies.last!
        }

        func step(_ frames: Int = 1) {
            for _ in 0..<frames {
                service.update(dt: 0.05)
                for (i, lobby) in lobbies.enumerated() where !silent.contains(i) { events[i] += lobby.update(dt: 0.05) }
            }
        }

        /// Steps until `done` (at most `seconds` of simulated time).
        func run(seconds: Double = 5, until done: () -> Bool) {
            var frames = 0
            while !done(), Double(frames) * 0.05 < seconds {
                step()
                frames += 1
            }
        }

        func take(_ i: Int) -> [LobbyEvent] {
            defer { events[i] = [] }
            return events[i]
        }
    }

    @Test func createJoinReadyChatAndStart() throws {
        let players = Players(["Ana", "Ben", "Cy"])
        let (host, ben, cy) = (players.lobbies[0], players.lobbies[1], players.lobbies[2])
        host.create(LobbySettings(name: "Friday", maxMembers: 4, isPublic: true, mode: "ctf"))
        players.run { host.state != nil }
        let code = try #require(host.code)
        #expect(code.count == 6 && code.allSatisfy { LobbyJoinCode.alphabet.contains($0) })
        #expect(host.isHost)
        #expect(players.take(0).contains { if case .entered = $0 { true } else { false } })

        // Join by code, typed sloppily.
        ben.join(code: code.lowercased().prefix(3) + "-" + code.dropFirst(3))
        cy.join(code: code)
        players.run { host.state?.members.count == 3 && ben.state?.members.count == 3 && cy.state?.members.count == 3 }
        #expect(host.state?.members.map(\.name) == ["Ana", "Ben", "Cy"])
        #expect(host.state?.members.map(\.order) == [0, 1, 2])
        #expect(!ben.isHost && ben.state?.hostID == host.localMemberID)
        #expect(players.take(0).filter { if case .memberJoined = $0 { true } else { false } }.count == 2)

        // The lobby list shows it; a wrong code doesn't join.
        let stranger = players.add("Dee")
        stranger.requestList()
        stranger.join(code: "ZZZZZZ")
        players.run { stranger.list.count == 1 && stranger.lastError != nil }
        #expect(stranger.list.first?.code == code && stranger.list.first?.members == 3 && stranger.list.first?.hostName == "Ana")
        #expect(stranger.lastError == .notFound && stranger.state == nil)

        // Ready states, member data, chat, settings.
        ben.setReady(true)
        cy.setReady(true)
        cy.setMemberData("team", "red")
        ben.sendChat("  hi all  ")
        players.run { host.state?.members.filter(\.isReady).count == 2 && host.state?.chat.count == 1 && host.state?.members[2].data["team"] == "red" }
        #expect(host.state?.chat.last?.text == "hi all" && host.state?.chat.last?.name == "Ben")
        #expect(!(host.state?.allReady ?? true))
        let hostEvents = players.take(0)
        #expect(hostEvents.contains(.readyChanged(member: ben.localMemberID!, ready: true)))
        #expect(hostEvents.contains { if case .chat(let line) = $0 { line.text == "hi all" } else { false } })
        #expect(hostEvents.contains(.memberDataChanged(member: cy.localMemberID!)))

        // Host-only calls from a member fail without reaching the service.
        ben.startMatch(address: "x")
        ben.updateSettings(LobbySettings(name: "mine"))
        players.step()
        #expect(players.take(1).filter { $0 == .failed(.notHost) }.count == 2)

        var settings = host.state!.settings
        settings.mode = "koth"
        settings.data["scoreLimit"] = "5"
        host.updateSettings(settings)
        host.setReady(true)
        players.run { ben.state?.settings.mode == "koth" && ben.state?.allReady == true }
        #expect(players.take(1).contains(.settingsChanged(settings)))

        // Start: everyone gets the match.
        host.startMatch(address: "127.0.0.1:7777")
        players.run { [ben, cy].allSatisfy { $0.state?.phase == .inGame } }
        for i in 0..<3 {
            #expect(players.take(i).contains(.matchStarted(LobbyMatch(address: "127.0.0.1:7777", hostID: host.localMemberID!, epoch: 1))))
        }
        // In progress: a newcomer is refused.
        stranger.join(code: code)
        players.run { stranger.lastError == .inProgress }
        #expect(stranger.lastError == .inProgress)
    }

    @Test func fullLobbyKickAndLeave() throws {
        let players = Players(["Ana", "Ben", "Cy"])
        let (host, ben, cy) = (players.lobbies[0], players.lobbies[1], players.lobbies[2])
        host.create(LobbySettings(maxMembers: 2))
        players.run { host.code != nil }
        ben.join(code: host.code!)
        players.run { host.state?.members.count == 2 }
        cy.join(code: host.code!)
        players.run { cy.lastError != nil }
        #expect(cy.lastError == .full)

        host.kick(ben.localMemberID!)
        players.run { ben.state == nil && host.state?.members.count == 1 }
        #expect(players.take(1).contains(.left(reason: .kicked)))
        #expect(players.take(0).contains { if case .memberLeft(let m, .kicked) = $0 { m.name == "Ben" } else { false } })

        cy.join(code: host.code!)
        players.run { host.state?.members.count == 2 }
        cy.leave()
        players.run { cy.state == nil && host.state?.members.count == 1 }
        #expect(players.take(2).contains(.left(reason: .left)))
        #expect(players.take(0).contains { if case .memberLeft(let m, .left) = $0 { m.name == "Cy" } else { false } })

        // The last member leaving closes the lobby: its code stops working.
        let code = host.code!
        host.leave()
        players.run { host.state == nil }
        #expect(players.service.server.lobbies.isEmpty)
        cy.join(code: code)
        players.run { cy.lastError == .notFound }
        #expect(cy.lastError == .notFound)
    }

    /// The host leaves mid-match: the earliest joiner hosts, keeps the session data, and restarts
    /// the match (epoch 2) for the others.
    @Test func hostMigrationHandsTheSessionOver() throws {
        let players = Players(["Ana", "Ben", "Cy", "Dee"])
        let host = players.lobbies[0]
        host.create(LobbySettings(maxMembers: 4))
        players.run { host.code != nil }
        // Joined in the order Cy, Ben, Dee: Cy is next in line, whatever the member ids.
        for i in [2, 1, 3] {
            players.lobbies[i].join(code: host.code!)
            players.run { players.lobbies[i].state != nil }
        }
        players.run { host.state?.members.count == 4 }
        host.setSessionData("score", "3-1")
        host.setSessionData("round", "2")
        host.startMatch(address: "punch:00000000000000aa")
        players.run { players.lobbies.allSatisfy { $0.state?.match?.epoch == 1 && $0.state?.sessionData["round"] == "2" } }
        for i in 0..<4 { _ = players.take(i) }

        let cy = players.lobbies[2]
        let expected = LobbyHostMigration.nextHost(of: host.state!.members, excluding: host.localMemberID!)
        #expect(expected?.id == cy.localMemberID)
        host.leave()
        players.run { cy.isHost }
        #expect(cy.isHost)
        let state = try #require(cy.state)
        #expect(state.sessionData == ["score": "3-1", "round": "2"])
        #expect(state.phase == .inGame && state.match == nil)
        #expect(state.members.map(\.name) == ["Cy", "Ben", "Dee"])
        for i in 1..<4 {
            let events = players.take(i)
            #expect(events.contains(.hostChanged(old: host.localMemberID!, new: cy.localMemberID!)))
            #expect(events.contains { if case .memberLeft(let m, .left) = $0 { m.name == "Ana" } else { false } })
        }
        // The new host restarts the match from the session data; the others follow.
        cy.setSessionData("round", "3")
        cy.startMatch(address: "punch:00000000000000cc")
        players.run { [1, 3].allSatisfy { players.lobbies[$0].state?.match?.epoch == 2 } }
        #expect(players.lobbies[1].state?.match == LobbyMatch(address: "punch:00000000000000cc", hostID: cy.localMemberID!, epoch: 2))
        #expect(players.lobbies[3].state?.sessionData["round"] == "3")
        #expect(players.service.server.stats.hostMigrations == 1)
    }

    /// A host that goes silent (crashed) times out and migrates the same way.
    @Test func silentHostTimesOut() throws {
        let players = Players(["Ana", "Ben", "Cy"])
        let host = players.lobbies[0]
        host.create()
        players.run { host.code != nil }
        players.lobbies[1].join(code: host.code!)
        players.run { players.lobbies[1].state != nil }
        players.lobbies[2].join(code: host.code!)
        players.run { host.state?.members.count == 3 }
        players.silent = [0]
        players.run(seconds: 10) { players.lobbies[1].isHost }
        #expect(players.lobbies[1].isHost)
        #expect(players.lobbies[2].state?.hostID == players.lobbies[1].localMemberID)
        #expect(players.take(2).contains { if case .memberLeft(let m, .disconnected) = $0 { m.name == "Ana" } else { false } })
        // The frozen host comes back: the service no longer lists it, so it is out.
        players.silent = []
        players.run { host.state == nil }
        #expect(host.state == nil)
    }

    @Test func survivesLossAndLargeStates() throws {
        let players = Players(["Ana", "Ben"], conditions: LinkConditions(latency: 0.03, jitter: 0.02, loss: 0.2, duplicate: 0.1))
        let (host, ben) = (players.lobbies[0], players.lobbies[1])
        host.create()
        players.run(seconds: 20) { host.code != nil }
        ben.join(code: host.code!)
        players.run(seconds: 20) { ben.state != nil }
        // Session data bigger than one datagram (state sent in parts); one value at most ~1 KB.
        let blob = String(repeating: "x", count: 900)
        for key in ["save", "save2", "save3"] { host.setSessionData(key, blob) }
        host.setSessionData("tooBig", String(repeating: "y", count: 2000))
        players.step()
        #expect(players.take(0).contains(.failed(.invalid)))
        for i in 0..<25 { ben.sendChat("line \(i)") }
        players.run(seconds: 30) {
            ben.state?.sessionData["save3"] == blob && ben.state?.chat.last?.text == "line 24" && host.state?.chat.last?.text == "line 24"
        }
        #expect(ben.state?.sessionData["save3"] == blob && ben.state?.sessionData.count == 3)
        #expect(ben.state?.chat.count == Lobby.chatHistory)
        #expect(ben.state?.chat.last?.text == "line 24")
        // Each line exactly once, in order, though packets were lost and duplicated.
        let lines = players.take(0).compactMap { if case .chat(let line) = $0 { line.text } else { nil } }
        #expect(lines == (0..<25).map { "line \($0)" })
    }

    @Test func hostMigrationOrderIsDeterministic() {
        let members = [LobbyMember(id: 50, name: "a", order: 0), LobbyMember(id: 9, name: "b", order: 3),
                       LobbyMember(id: 7, name: "c", order: 1), LobbyMember(id: 3, name: "d", order: 1)]
        #expect(LobbyHostMigration.nextHost(of: members, excluding: 50)?.id == 3)  // order 1, lower id
        #expect(LobbyHostMigration.nextHost(of: members.reversed(), excluding: 50)?.id == 3)
        #expect(LobbyHostMigration.nextHost(of: members, excluding: 3)?.id == 50)
        #expect(LobbyHostMigration.nextHost(of: [members[0]], excluding: 50) == nil)
        #expect(LobbyJoinCode.normalized("ab-c d") == "ABCD")
        #expect(PunchToken.parse(PunchToken.matchAddress(0xBEEF)) == 0xBEEF)
        #expect(PunchToken.text(1) == "0000000000000001")
    }

    @Test func visibleToScriptsThroughTheWorld() {
        let players = Players(["Ana"])
        let world = World()
        world.lobby = players.lobbies[0]
        #expect(world.lobby === players.lobbies[0])
        players.lobbies[0].create()
        players.run { players.lobbies[0].code != nil }
        #expect(players.lobbies[0].events(after: 0).contains { if case .entered = $0.event { true } else { false } })
        world.lobby = nil
        #expect(world.lobby == nil)
    }

    /// The default lobby screen (the "lobby" preset of the game UI kit) reads the lobby.
    @Test func lobbyScreenShowsTheLobby() throws {
        #expect(UIBuild.presetNames.contains("lobby"))
        let preset = try #require(UIBuild.preset("lobby"))
        #expect(preset.validate().isEmpty, "\(preset.validate())")
        #expect(preset.widgets.contains { $0.bind == "lobby.members" && $0.type == .keybindList })

        let players = Players(["Ana", "Ben"])
        let (host, ben) = (players.lobbies[0], players.lobbies[1])
        let world = World()
        let context = UIContext.gameUI()
        let layer = world.addGameUI(assets: { nil }, in: context.root)
        let screen = layer.showLobby(host)
        var started: [LobbyMatch] = []
        screen.onMatchStarted = { started.append($0) }
        #expect(layer.values["lobby.inLobby"] == .bool(false))

        host.create(LobbySettings(name: "Screen", maxMembers: 4, mode: "duel"))
        players.run { host.code != nil }
        ben.join(code: host.code!)
        ben.setReady(true)
        players.run { host.state?.members.count == 2 && host.state?.members[1].isReady == true }
        screen.update()
        #expect(layer.values["lobby.inLobby"] == .bool(true))
        #expect(layer.values["lobby.code"] == .string(host.code!))
        #expect(layer.values["lobby.memberCount"] == .string("2 / 4"))
        #expect(layer.values["lobby.status"] == .string("Waiting for Ana to get ready"))
        #expect(layer.values["lobby.canStart"] == .bool(false))
        guard case .array(let rows)? = layer.values["lobby.members"] else { Issue.record("no rows"); return }
        #expect(rows.count == 2)
        #expect(rows.first?.text("name") == "★ Ana (you)" && rows.last?.text("name") == "Ben · Ready")

        host.setReady(true)
        players.run { host.state?.allReady == true }
        screen.update()
        #expect(layer.values["lobby.canStart"] == .bool(true))
        host.startMatch(address: "127.0.0.1:7777")
        players.run { host.state?.match != nil }
        screen.update()
        screen.update()
        #expect(started.map(\.epoch) == [1])
        screen.close()
        #expect(!screen.isOpen)
    }

    /// Visual scripts create a lobby and hear it: On Lobby Entered, a member joining, chat.
    @Test func visualScriptLobbyNodes() throws {
        VisualScriptNodes.registerEngineNodes()
        for id in ["lobby.create", "lobby.join", "lobby.leave", "lobby.setReady", "lobby.chat", "lobby.start", "lobby.setSessionData",
                   "lobby.setSetting", "lobby.setMemberData", "lobby.state", "lobby.value", "event.lobbyEntered", "event.lobbyMemberJoined",
                   "event.lobbyChat", "event.lobbyHostChanged", "event.lobbyMatchStarted", "event.lobbyLeft", "event.lobbyFailed"] {
            #expect(VisualScriptNodes.definition(id) != nil, "\(id)")
        }
        let players = Players(["Ana", "Ben"])
        let world = World()
        world.lobby = players.lobbies[0]
        let host = VisualScriptHost()
        var lines: [String] = []
        host.log = { lines.append($0) }
        let runtime = world.addVisualScripts(host: host)
        VisualScriptEngineNodes.addEventSources(to: runtime)
        func node(_ id: String, _ type: String, inputs: [String: JSONValue] = [:]) -> VisualScriptNode { VisualScriptNode(id: id, type: type, inputs: inputs) }
        runtime.graphs["Lobby8B.graph"] = VisualScriptGraph(
            nodes: [node("s", "event.start"), node("c", "lobby.create", inputs: ["name": .string("From a graph"), "maxMembers": .int(3)]),
                    node("e", "event.lobbyEntered"), node("logCode", "debug.log"),
                    node("j", "event.lobbyMemberJoined"), node("logJoin", "debug.log"),
                    node("chat", "event.lobbyChat"), node("logChat", "debug.log"),
                    node("say", "lobby.chat", inputs: ["text": .string("welcome")])],
            links: [VisualScriptLink(from: "s.out", to: "c.in"), VisualScriptLink(from: "e.out", to: "logCode.in"),
                    VisualScriptLink(from: "e.code", to: "logCode.message"), VisualScriptLink(from: "j.out", to: "logJoin.in"),
                    VisualScriptLink(from: "j.name", to: "logJoin.message"), VisualScriptLink(from: "logJoin.out", to: "say.in"),
                    VisualScriptLink(from: "chat.out", to: "logChat.in"), VisualScriptLink(from: "chat.text", to: "logChat.message")])
        world.add(VisualScript(graph: "Lobby8B.graph"), to: world.spawn(Transform()))
        func frame() {
            players.step()
            world.update(dt: 0.05)
        }
        for _ in 0..<20 where players.lobbies[0].code == nil { frame() }
        let code = try #require(players.lobbies[0].code)
        #expect(players.lobbies[0].state?.settings.name == "From a graph" && players.lobbies[0].state?.settings.maxMembers == 3)
        players.lobbies[1].join(code: code)
        for _ in 0..<40 where players.lobbies[1].state?.chat.last?.text != "welcome" { frame() }
        #expect(lines.contains { $0.hasSuffix(code) }, "\(lines)")
        #expect(lines.contains { $0.hasSuffix("Ben") }, "\(lines)")
        #expect(lines.contains { $0.hasSuffix("welcome") }, "\(lines)")
        #expect(players.lobbies[1].state?.chat.last?.text == "welcome")
    }

    /// The rendezvous server as a process: options, `/healthz` with its numbers.
    @Test func rendezvousHostHealth() throws {
        var options = RendezvousHostOptions()
        var flags = ["--host", "127.0.0.1", "--port", "0", "--no-health", "--relay-rate", "1000", "--log", "json"]
        while !flags.isEmpty {
            let flag = flags.removeFirst()
            #expect(try options.apply(flag: flag) { flags.removeFirst() })
        }
        #expect(try !options.apply(flag: "--bogus") { "" })
        #expect(throws: ServerError.self) { try options.apply(flag: "--port") { "x" } }
        #expect(options.healthPort == nil && options.relayBytesPerSecond == 1000 && options.logFormat == .json)
        final class Lines: @unchecked Sendable {
            let lock = NSLock()
            var list: [String] = []
        }
        let logged = Lines()
        let log = ServerLog(format: .json, write: { line in logged.lock.withLock { logged.list.append(line) } })
        let rendezvous = try RendezvousHost(options: options, log: log)
        #expect(rendezvous.port != 0)
        let lobby = Lobby(backend: NetLobbyBackend(transport: try UDPTransport(host: "127.0.0.1", port: 0).withServer(port: rendezvous.port)),
                          playerName: "Ana")
        lobby.create()
        let start = Date()
        while Date().timeIntervalSince(start) < 3, lobby.code == nil {
            rendezvous.step()
            lobby.update(dt: 0.01)
            Thread.sleep(forTimeInterval: 0.002)
        }
        #expect(lobby.code != nil)
        let response = rendezvous.response(method: "GET", path: "/healthz")
        #expect(response.status == 200)
        let health = try JSONDecoder().decode(RendezvousHealth.self, from: Data(response.body.utf8))
        #expect(health.status == "ok" && health.lobbies == 1 && health.lobbyMembers == 1 && health.port == rendezvous.port)
        #expect(rendezvous.response(method: "GET", path: "/nope").status == 404)
        rendezvous.requestStop(reason: "test")
        #expect(rendezvous.response(method: "GET", path: "/healthz").status == 503)
        #expect(rendezvous.run() == 0)
        #expect(logged.lock.withLock { logged.list.contains { $0.contains("rendezvous.stopped") } })
    }

    // MARK: Punch-through and relay (UDP on 127.0.0.1)

    /// What each transport received.
    final class Inboxes {
        var lists: [[NetDatagram]]
        init(_ count: Int) { lists = Array(repeating: [], count: count) }
        subscript(_ i: Int) -> [NetDatagram] {
            get { lists[i] }
            set { lists[i] = newValue }
        }
    }

    /// Polls the server and the transports until `done` (wall clock, at most 5 s).
    private func pump(_ server: RendezvousServer, _ transports: [PunchTransport], inboxes: Inboxes,
                      until done: () -> Bool) {
        let start = ProcessInfo.processInfo.systemUptime
        while ProcessInfo.processInfo.systemUptime - start < 5, !done() {
            server.poll(now: ProcessInfo.processInfo.systemUptime)
            for (i, transport) in transports.enumerated() { inboxes[i] += transport.receive() }
            Thread.sleep(forTimeInterval: 0.002)
        }
    }

    private func rendezvous() throws -> (RendezvousServer, NetAddress) {
        let server = RendezvousServer(transport: try UDPTransport(host: "127.0.0.1", port: 0))
        return (server, NetAddress(host: "127.0.0.1", port: server.port)!)
    }

    @Test func punchThroughGoesDirect() throws {
        let (server, address) = try rendezvous()
        let a = PunchTransport(socket: try UDPTransport(host: "0.0.0.0", port: 0), rendezvous: address, token: 0xA)
        let b = PunchTransport(socket: try UDPTransport(host: "0.0.0.0", port: 0), rendezvous: address, token: 0xB)
        let inboxes = Inboxes(2)
        pump(server, [a, b], inboxes: inboxes) { a.isRegistered && b.isRegistered }
        #expect(a.observedAddress?.hasPrefix("127.0.0.1:") == true)
        let toB = a.connect(to: 0xB)
        // Sent at once: relayed until the hole is punched.
        a.send([1, 2, 3], to: toB)
        pump(server, [a, b], inboxes: inboxes) {
            if case .direct = a.route(of: toB) ?? .relayed, case .direct = b.route(of: b.peer(forToken: 0xA) ?? PeerID(99)) ?? .relayed {
                return !inboxes[1].isEmpty
            }
            return false
        }
        guard case .direct(let direct) = a.route(of: toB) else { Issue.record("not direct: \(String(describing: a.route(of: toB)))"); return }
        #expect(direct.port == b.socket.port)
        #expect(inboxes[1].first?.bytes == [1, 2, 3])
        let relayedBefore = server.stats.relayedPackets
        // Both ways, directly now: the server relays nothing more.
        let fromA = try #require(b.peer(forToken: 0xA))
        a.send([4], to: toB)
        b.send([5], to: fromA)
        pump(server, [a, b], inboxes: inboxes) { inboxes[1].contains { $0.bytes == [4] } && inboxes[0].contains { $0.bytes == [5] } }
        #expect(inboxes[1].last?.bytes == [4] && inboxes[1].last?.from == fromA)
        #expect(inboxes[0].last?.bytes == [5] && inboxes[0].last?.from == toB)
        #expect(server.stats.relayedPackets == relayedBefore)
        #expect(server.stats.introductions >= 1)
    }

    @Test func relayWhenForcedOrWhenPunchingFails() throws {
        let (server, address) = try rendezvous()
        var forced = PunchTransport.Options()
        forced.forceRelay = true
        var blocked = PunchTransport.Options()
        blocked.dropProbes = true
        blocked.punchTimeout = 0.3
        let a = PunchTransport(socket: try UDPTransport(host: "127.0.0.1", port: 0), rendezvous: address, token: 0xA, options: forced)
        let b = PunchTransport(socket: try UDPTransport(host: "127.0.0.1", port: 0), rendezvous: address, token: 0xB, options: blocked)
        let c = PunchTransport(socket: try UDPTransport(host: "127.0.0.1", port: 0), rendezvous: address, token: 0xC, options: blocked)
        let inboxes = Inboxes(3)
        pump(server, [a, b, c], inboxes: inboxes) { a.isRegistered && b.isRegistered && c.isRegistered }

        // Forced: relayed from the start, never probed.
        let aToB = a.connect(to: 0xB)
        #expect(a.route(of: aToB) == .relayed)
        a.send([7, 7], to: aToB)
        pump(server, [a, b, c], inboxes: inboxes) { !inboxes[1].isEmpty }
        #expect(inboxes[1].first?.bytes == [7, 7])
        #expect(a.route(of: aToB) == .relayed)

        // A NAT that drops every probe: punching times out, then relayed.
        let bToC = b.connect(to: 0xC)
        pump(server, [a, b, c], inboxes: inboxes) { b.route(of: bToC) == .relayed }
        #expect(b.route(of: bToC) == .relayed)
        b.send([9], to: bToC)
        let cToB = try #require(c.peer(forToken: 0xB))
        c.send([10], to: cToB)
        pump(server, [a, b, c], inboxes: inboxes) { inboxes[2].contains { $0.bytes == [9] } && inboxes[1].contains { $0.bytes == [10] } }
        #expect(inboxes[2].contains { $0.bytes == [9] && $0.from == cToB })
        #expect(inboxes[1].contains { $0.bytes == [10] && $0.from == bToC })
        #expect(server.stats.relayedPackets >= 3)

        // The relay refuses a token nobody introduced, and an unknown sender.
        let dropped = server.stats.relayDropped
        a.socket.send([0x52] + RendezvousWire.bytes(0xC) + [1], to: a.socket.peer(address))
        let stranger = try UDPTransport(host: "127.0.0.1", port: 0)
        stranger.send([0x52] + RendezvousWire.bytes(0xB) + [1], to: stranger.peer(address))
        pump(server, [a, b, c], inboxes: inboxes) { server.stats.relayDropped >= dropped + 2 }
        #expect(server.stats.relayDropped == dropped + 2)
    }

    /// A whole session over the rendezvous server: the lobby on the same socket as the game, the
    /// match address a punch token, and a NetServer / NetClient over the punched (or relayed) path.
    @Test func lobbyAndMatchOverRendezvous() throws {
        let (server, address) = try rendezvous()
        var options = PunchTransport.Options()
        options.punchTimeout = 1
        let hostNet = PunchTransport(socket: try UDPTransport(host: "127.0.0.1", port: 0), rendezvous: address, token: 0x40, options: options)
        let joinNet = PunchTransport(socket: try UDPTransport(host: "127.0.0.1", port: 0), rendezvous: address, token: 0x41, options: options)
        let host = Lobby(backend: NetLobbyBackend(transport: hostNet.lobbyChannel, server: hostNet.lobbyServer), playerName: "Host")
        let guest = Lobby(backend: NetLobbyBackend(transport: joinNet.lobbyChannel, server: joinNet.lobbyServer), playerName: "Guest")
        var time = 0.0
        func step(_ extra: () -> Void = {}) {
            server.poll(now: ProcessInfo.processInfo.systemUptime)
            host.update(dt: 0.01)
            guest.update(dt: 0.01)
            extra()
            time += 0.01
            Thread.sleep(forTimeInterval: 0.002)
        }
        func run(_ done: () -> Bool, _ extra: () -> Void = {}) {
            let start = ProcessInfo.processInfo.systemUptime
            while ProcessInfo.processInfo.systemUptime - start < 5, !done() { step(extra) }
        }
        host.create(LobbySettings(name: "Punch"))
        run { host.code != nil }
        guest.join(code: host.code!)
        guest.setMemberData(PunchTransport.lobbyKey, PunchToken.text(joinNet.token))
        run { host.state?.member(guest.localMemberID ?? 0)?.data[PunchTransport.lobbyKey] != nil }
        host.startMatch(address: PunchToken.matchAddress(hostNet.token))
        run { guest.state?.match != nil }
        let match = try #require(guest.state?.match)
        #expect(PunchToken.parse(match.address) == 0x40)

        // The match: the host's NetServer and the guest's NetClient over the punch transports.
        let world = World()
        world.spawn(Transform(position: Vec3(1, 2, 3)), Replicated())
        let netServer = NetServer(world: world, transport: hostNet, security: .insecureDevelopment)
        let peer = joinNet.connect(to: PunchToken.parse(match.address)!)
        let client = NetClient(world: World(), transport: joinNet, server: peer, security: .insecureDevelopment)
        client.interpolationDelay = 0
        run({ client.world.entities.first.flatMap { client.world.get(Transform.self, for: $0) }?.position == Vec3(1, 2, 3) }) {
            netServer.update(time: time)
            client.update(dt: 0.01)
        }
        #expect(client.world.entities.first.flatMap { client.world.get(Transform.self, for: $0) }?.position == Vec3(1, 2, 3))
        #expect(netServer.clients.count == 1)
        #expect(server.stats.lobbies == 1 && server.stats.lobbyMembers == 2)
    }

    // MARK: Steam lobbies (the fake matchmaking)

    @Test func steamLobbiesWithTheFake() throws {
        let hub = FakeSteamMatchmaking()
        hub.ownerChoice = .lastRemaining  // Steam picks Dee; the engine's rule picks Cy
        let names = ["Ana", "Ben", "Cy", "Dee"]
        let lobbies = names.enumerated().map { i, name in
            Lobby(backend: SteamLobbyBackend(steam: hub.client(steamID: 76_561_198_000_000_001 + UInt64(i), name: name)), playerName: name)
        }
        var events: [[LobbyEvent]] = Array(repeating: [], count: 4)
        func step(_ frames: Int = 2) { for _ in 0..<frames { for (i, lobby) in lobbies.enumerated() { events[i] += lobby.update(dt: 0.05) } } }
        let (host, ben, cy, dee) = (lobbies[0], lobbies[1], lobbies[2], lobbies[3])

        host.create(LobbySettings(name: "Steamy", maxMembers: 4, isPublic: true, mode: "duel"))
        step()
        let code = try #require(host.code)
        #expect(host.isHost && host.state?.settings.name == "Steamy")
        #expect(hub.calls.first == "createLobby publicLobby 4")
        // Joined in the order Cy, Ben, Dee.
        for lobby in [cy, ben, dee] {
            lobby.join(code: code)
            step()
        }
        #expect(host.state?.members.map(\.name) == ["Ana", "Cy", "Ben", "Dee"])
        #expect(ben.state?.hostID == host.localMemberID)

        ben.requestList()
        step()
        #expect(ben.list.map(\.code) == [code] && ben.list.first?.hostName == "Ana" && ben.list.first?.members == 4)

        ben.setReady(true)
        cy.setMemberData("team", "blue")
        dee.sendChat("gg")
        ben.startMatch(address: "nope")
        step()
        #expect(host.state?.member(ben.localMemberID!)?.isReady == true)
        #expect(host.state?.member(cy.localMemberID!)?.data["team"] == "blue")
        #expect(events[0].contains { if case .chat(let line) = $0 { line.text == "gg" && line.name == "Dee" } else { false } })
        #expect(events[1].contains(.failed(.notHost)))

        host.setSessionData("score", "2-0")
        host.startMatch(address: PunchToken.matchAddress(0xA))
        step()
        #expect(dee.state?.match == LobbyMatch(address: PunchToken.matchAddress(0xA), hostID: host.localMemberID!, epoch: 1))
        #expect(dee.state?.phase == .inGame)

        // The host leaves: Steam made Dee owner, Dee hands the lobby to Cy (the earliest joiner).
        for i in 0..<4 { events[i] = [] }
        host.leave()
        step(3)
        let lobbyID = try #require(cy.state?.id)
        #expect(hub.lobbies[lobbyID]?.owner == cy.localMemberID)
        #expect(hub.calls.contains("setLobbyOwner \(lobbyID) \(cy.localMemberID!)"))
        for lobby in [ben, cy, dee] {
            #expect(lobby.state?.hostID == cy.localMemberID)
            #expect(lobby.state?.sessionData == ["score": "2-0"])
            #expect(lobby.state?.match == nil && lobby.state?.phase == .inGame)
        }
        #expect(events[1].contains(.hostChanged(old: host.localMemberID ?? 76_561_198_000_000_001, new: cy.localMemberID!)) ||
                events[1].contains { if case .hostChanged(_, let new) = $0 { new == cy.localMemberID } else { false } })
        #expect(events[1].contains { if case .memberLeft(let m, .left) = $0 { m.name == "Ana" } else { false } })
        cy.startMatch(address: "10.0.0.2:7777")
        step()
        #expect(ben.state?.match?.epoch == 2 && ben.state?.match?.hostID == cy.localMemberID)

        // Kick (a mark in the lobby data, the kicked game leaves) and an overlay invite back in.
        cy.kick(dee.localMemberID!)
        step()
        #expect(dee.state == nil)
        #expect(events[3].contains(.left(reason: .kicked)))
        #expect(ben.state?.members.count == 2)
        var settings = cy.state!.settings
        settings.joinInProgress = true
        cy.updateSettings(settings)
        step()
        hub.acceptInvite(user: 76_561_198_000_000_001, lobby: lobbyID, from: cy.localMemberID!)
        step()
        guard case .invited(let inviteCode, let from)? = events[0].last(where: { if case .invited = $0 { true } else { false } }) else {
            Issue.record("no invite")
            return
        }
        #expect(from == "Cy")
        host.join(code: inviteCode)
        step()
        #expect(host.state?.members.last?.name == "Ana" && !host.isHost)

        // A crashed member: Steam reports it disconnected.
        hub.disconnect(ben.localMemberID ?? 76_561_198_000_000_002)
        step()
        #expect(cy.state?.members.map(\.name) == ["Cy", "Ana"])
        #expect(events[2].contains { if case .memberLeft(let m, .disconnected) = $0 { m.name == "Ben" } else { false } })

        // ACRO_FAKE_STEAM=1 gives a game Steam lobbies too.
        let steam = try Steam.start(settings: SteamRuntimeSettings(enabled: true), environment: ["ACRO_FAKE_STEAM": "1"]).get()
        let solo = Lobby(backend: try #require(steam.makeLobbyBackend()), playerName: "Solo")
        solo.create()
        solo.update(dt: 0.05)
        #expect(solo.isHost && solo.code?.count == 6)
    }
}

extension UDPTransport {
    /// This socket with the rendezvous server on 127.0.0.1:`port` as its lobby server peer.
    func withServer(port: UInt16) -> (transport: UDPTransport, server: PeerID) {
        (self, peer(NetAddress(host: "127.0.0.1", port: port)!))
    }
}

extension NetLobbyBackend {
    convenience init(transport pair: (transport: UDPTransport, server: PeerID)) {
        self.init(transport: pair.transport, server: pair.server)
    }
}
