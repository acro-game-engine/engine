import Foundation
import Testing
@testable import Engine
@testable import EngineDB

/// Multi-zone worlds in PostgreSQL (ACRO_NEEDS 16): presence rows as the handoff's arbiter, and the
/// LISTEN/NOTIFY social bus. Needs ACRO_TEST_DATABASE_URL (skipped without it).
@MainActor @Suite(.serialized) struct PostgresZoneTests {
    func store() throws -> PostgresGameStore {
        try PostgresGameStore(db: GameDatabase(url: try GameDatabaseURL(PostgresGameStoreTests.url!)))
    }

    @Test(.enabled(if: PostgresGameStoreTests.available))
    func presenceCompareAndSetLetsOneSideWin() throws {
        let a = try store(), b = try store()
        let owner = "character-zone-\(UUID().uuidString.prefix(8))"
        // Login on west, and the character save of the prepare in the same transaction.
        let active = ZonePresence(owner: owner, zone: "west", state: .active, epoch: 1)
        try a.commit(GameplayTransaction(presence: [ZonePresenceCommit(presence: active, expectedEpoch: 0, reason: "login")]))
        #expect(throws: GameStoreError.self) {   // a second claim from nothing loses
            try b.commit(GameplayTransaction(presence: [ZonePresenceCommit(presence: active, expectedEpoch: 0, reason: "login")]))
        }
        let transfer = Data(#"{"cooldowns":{"x":3}}"#.utf8)
        let prepared = active.next(state: .transferring, target: "east", transfer: transfer)
        let record = CharacterRecord(owner: owner, revision: 1, position: [3, 0, 0])
        try a.commit(GameplayTransaction(characters: [CharacterCommit(record: record, expectedRevision: 0, reason: "handoff")],
                                         presence: [ZonePresenceCommit(presence: prepared, expectedEpoch: 1, reason: "handoff")]))
        let row = try #require(try b.loadPresence(owner: owner))
        #expect(row.state == .transferring && row.target == "east" && row.epoch == 2)
        #expect(row.transfer.flatMap { try? JSONSerialization.jsonObject(with: $0) as? [String: Any] }?["cooldowns"] != nil)
        // The target's commit and the source's abort race: exactly one wins.
        try b.commit(GameplayTransaction(presence: [ZonePresenceCommit(presence: row.next(zone: "east", state: .active), expectedEpoch: 2, reason: "commit")]))
        #expect(throws: GameStoreError.self) {
            try a.commit(GameplayTransaction(presence: [ZonePresenceCommit(presence: row.next(zone: "west", state: .active), expectedEpoch: 2, reason: "abort")]))
        }
        #expect(try a.loadPresence(owner: owner)?.zone == "east")
        // A failed presence check rolls the whole transaction back (the character save too).
        #expect(throws: GameStoreError.self) {
            try a.commit(GameplayTransaction(characters: [CharacterCommit(record: CharacterRecord(owner: owner, revision: 2), expectedRevision: 1, reason: "x")],
                                             presence: [ZonePresenceCommit(presence: row, expectedEpoch: 2, reason: "stale")]))
        }
        #expect(try a.loadCharacter(owner: owner)?.revision == 1)
        // A crashed zone's characters are released.
        #expect(try a.releasePresences(zone: "east", reason: "test").contains(owner))
        #expect(try a.loadPresence(owner: owner)?.state == .offline)
    }

    @Test(.enabled(if: PostgresGameStoreTests.available))
    func socialBusCarriesEnvelopesBetweenConnections() throws {
        let url = PostgresGameStoreTests.url!
        let node = "zone-test-\(UUID().uuidString.prefix(6))"
        let sender = try PostgresSocialBus(url: url), receiver = try PostgresSocialBus(url: url)
        var got: [SocialEnvelope] = []
        receiver.attach(node) { got.append($0) }
        let small = SocialEnvelope(from: "hub", to: node, sent: 1, deliveries: [SocialDelivery(owner: "a", events: [.mailArrived(from: "b")])])
        let big = SocialEnvelope(from: "hub", to: node, sent: 2, deliveries: (0..<200).map { SocialDelivery(owner: "owner-\($0)", events: [.mailArrived(from: String(repeating: "x", count: 40))]) })
        sender.send(small)
        sender.send(big)
        for _ in 0..<100 where got.count < 2 {
            receiver.poll()
            usleep(20_000)
        }
        #expect(got == [small, big])
        #expect(sender.stats.spilled == 1)   // the big one went through acro_bus_messages
    }
}
