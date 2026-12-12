#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAssets
import EngineCore
import EngineScene
import EngineNet

// Visual script nodes for rollback netcode (Roadmap 10C, `world.rollbackSession`): read a player's
// input for the tick being simulated, the session's state, and emit effects that fire once however
// often a tick is resimulated. Rollback graphs put their game logic under On Fixed Update and keep
// their state in variables and components (both roll back; see VisualScriptRollback.swift). The
// Random nodes draw from the world's seeded generator in deterministic mode. Without a session the
// input reads are neutral and the state says "not running", so graphs run the same in tests and tools.

@MainActor
package enum VisualScriptRollbackNodes {
    package static func register() {
        VisualScriptNodes.addProvider("engine.rollback") {
            for definition in definitions() { VisualScriptNodes.register(definition) }
        }
    }

    static func definitions() -> [VisualScriptNodeDefinition] {
        typealias S = VisualScriptEngineSupport
        return [
            S.pure("rollback.input", "Rollback Input", "Rollback",
                   "`player`'s input for the tick being simulated (read it in On Fixed Update): whether `button` is held, and the stick. "
                   + "Remote players' inputs are predicted until they arrive; a wrong guess is rolled back and the tick run again.",
                   [VisualScriptPin("player", .int), VisualScriptPin("button", .int, doc: "0-15")],
                   [VisualScriptPin("pressed", .bool), VisualScriptPin("x", .float), VisualScriptPin("y", .float)]) { c in
                let input = c.world.rollbackSession?.anyInput(of: try c.int("player"))
                c.set("pressed", .bool(input?.isPressed(try c.int("button")) ?? false))
                c.set("x", .float(Double(input?.axis(0) ?? 0)))
                c.set("y", .float(Double(input?.axis(1) ?? 0)))
            },
            S.pure("rollback.state", "Rollback State", "Rollback",
                   "The rollback session: running, the tick (`world.currentTick`), the newest tick every input is known for, players, "
                   + "this machine's first player, whether the tick is a resimulation, rollbacks so far, and whether a desync was found.",
                   [], [VisualScriptPin("running", .bool), VisualScriptPin("tick", .int), VisualScriptPin("confirmedTick", .int),
                        VisualScriptPin("players", .int), VisualScriptPin("localPlayer", .int), VisualScriptPin("resimulating", .bool),
                        VisualScriptPin("rollbacks", .int), VisualScriptPin("desync", .bool)]) { c in
                let session = c.world.rollbackSession
                c.set("running", .bool(session?.phase == .running))
                c.set("tick", .int(c.world.currentTick))
                c.set("confirmedTick", .int(session?.confirmedTick ?? c.world.currentTick))
                c.set("players", .int(session?.playerCount ?? 0))
                c.set("localPlayer", .int(session?.localPlayers.first ?? 0))
                c.set("resimulating", .bool(c.world.isResimulating))
                c.set("rollbacks", .int(session?.stats.rollbacks ?? 0))
                c.set("desync", .bool(session?.desync != nil))
            },
            S.action("rollback.effect", "Emit Effect", "Rollback",
                     "Asks for a one-shot (a sound, a particle burst) from simulation logic: it fires once even when a rollback runs the "
                     + "tick again, and the game's `world.onEffect` plays it (`onEffectCancelled` when a rollback took it back).",
                     [VisualScriptPin("name", .string, required: true), VisualScriptPin("entity", .entity, doc: "Unconnected: none"),
                      VisualScriptPin("position", .vec3), VisualScriptPin("value", .float)]) { c in
                let entity = c.isConnected("entity") ? try c.liveEntity("entity") : nil
                c.world.emitEffect(try c.string("name"), entity: entity, position: try c.vec3("position"), value: Float(try c.double("value")))
                return .next
            },
        ]
    }
}
