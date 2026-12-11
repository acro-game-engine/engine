import Foundation
import Engine

// Realm status (docs/Accounts.md "Realms"): every `interval` seconds the monitor asks each
// realm's game server for its `/healthz` (DedicatedServer's health endpoint: `clients`,
// `maxClients`) and records online / offline and the population. A realm without a health URL is
// fed by heartbeats instead (`POST /v1/realms/heartbeat`, signed with the token key), or stays
// "unknown" (still playable).

public final class RealmMonitor: @unchecked Sendable {
    public let service: AccountService
    public let interval: Double
    private let transport: any AcroHTTPTransport
    private var thread: Thread?
    private let stopped = NSCondition()
    private var stopping = false

    public init(service: AccountService, interval: Double = 15, transport: (any AcroHTTPTransport)? = nil) {
        self.service = service
        self.interval = interval
        self.transport = transport ?? AcroHTTP.standard()
    }

    public func start() {
        let thread = Thread { [self] in
            while true {
                checkAll()
                stopped.lock()
                if !stopping { _ = stopped.wait(until: Date().addingTimeInterval(interval)) }
                let done = stopping
                stopped.unlock()
                if done { return }
            }
        }
        thread.name = "acro.realms"
        self.thread = thread
        thread.start()
    }

    public func stop() {
        stopped.lock()
        stopping = true
        stopped.signal()
        stopped.unlock()
    }

    /// Checks every realm with a health URL once.
    public func checkAll() {
        guard let realms = try? service.realmHealthURLs() else { return }
        for realm in realms {
            let result = fetch(realm.url)
            switch result {
            case .success(let response) where response.status == 200:
                let object = (try? JSONSerialization.jsonObject(with: Data(response.body))) as? [String: Any]
                let clients = (object?["clients"] as? NSNumber)?.intValue
                let capacity = (object?["maxClients"] as? NSNumber)?.intValue
                try? service.updateRealm(id: Int(realm.id), online: true, population: clients, capacity: capacity)
            default:
                try? service.updateRealm(id: Int(realm.id), online: false, population: nil, capacity: nil)
            }
        }
    }

    private func fetch(_ url: String) -> Result<AcroHTTPResponse, AcroLoginError> {
        let done = DispatchSemaphore(value: 0)
        let box = ResultBox()
        transport.send(AcroHTTPRequest(method: "GET", url: url, timeout: 5)) { result in
            box.set(result)
            done.signal()
        }
        done.wait()
        return box.result ?? .failure(.network("no answer"))
    }

    private final class ResultBox: @unchecked Sendable {
        private let lock = NSLock()
        private var stored: Result<AcroHTTPResponse, AcroLoginError>?
        var result: Result<AcroHTTPResponse, AcroLoginError>? { lock.withLock { stored } }
        func set(_ value: Result<AcroHTTPResponse, AcroLoginError>) { lock.withLock { stored = value } }
    }
}
