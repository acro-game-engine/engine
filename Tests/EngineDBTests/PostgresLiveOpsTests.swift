import Foundation
import Testing
@testable import Engine
@testable import EngineDB

// The GM audit log and item history in PostgreSQL (docs/LiveOps.md "Audit log"): rows go in and
// come back filtered, the audit table refuses UPDATE and DELETE, an item restores once.
@Suite(.serialized) struct PostgresLiveOpsTests {
    @Test(.enabled(if: PostgresGameStoreTests.available))
    @MainActor func auditLogIsAppendOnlyAndHistoryRestoresOnce() throws {
        let store = try PostgresLiveOpsStore(url: PostgresGameStoreTests.url!)
        defer { store.db.close() }
        let target = "Target\(UUID().uuidString.prefix(8))"
        let id = try store.append(GMAuditEntry(actor: "7", actorName: "Ops", role: "gm", credential: "key 3", via: "mcp", action: "gm.teleport",
                                               target: target, zone: "west", arguments: #"{"x":1}"#, before: #"{"position":[0,0,0]}"#,
                                               after: #"{"position":[1,0,0]}"#, result: "ok", message: "moved"))
        _ = try store.append(GMAuditEntry(actor: "7", actorName: "Ops", role: "gm", credential: "key 3", via: "chat", action: "gm.kick", target: target,
                                          zone: "west", arguments: "{}", result: "ok", message: "kicked"))
        let rows = try store.query(GMAuditQuery(target: target.lowercased()))
        #expect(rows.map(\.action) == ["gm.kick", "gm.teleport"])
        #expect(rows[1].id == id && rows[1].before?.contains("position") == true && rows[1].credential == "key 3")
        #expect(try store.query(GMAuditQuery(actor: "ops", target: target, action: "teleport")).count == 1)
        // Append-only: the database refuses to change or remove a row.
        #expect(throws: (any Error).self) { try store.db.query("UPDATE acro_gm_audit SET message = 'edited' WHERE id = \(id)") }
        #expect(throws: (any Error).self) { try store.db.query("DELETE FROM acro_gm_audit WHERE id = \(id)") }
        #expect(try store.query(GMAuditQuery(target: target)).count == 2)

        let owner = "character-\(UUID().uuidString.prefix(8))"
        let entry = try store.record(ItemHistoryEntry(owner: owner, item: "sword", count: 1, durability: 40, properties: ["enchant": "fire"],
                                                      instance: 9_000_000_001, reason: "destroy"))
        let listed = try store.list(owner: owner, limit: 10)
        #expect(listed.count == 1 && listed[0].properties == ["enchant": "fire"] && listed[0].durability == 40 && listed[0].instance == 9_000_000_001)
        #expect(try store.markRestored(id: entry, by: "Ops"))
        #expect(try !store.markRestored(id: entry, by: "Ops"))
        try store.clearRestored(id: entry)
        #expect(try store.entry(id: entry)?.restoredAt == nil)
    }
}
