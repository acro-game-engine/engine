#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAssets
import EngineCore
import EngineScene
import EngineGameplay
import EngineViewport
import EngineGraphics
import EngineBackends
import EngineText
import EnginePhysics
import EngineAudio
import EngineUI
import EngineRendering
import EngineNet

// Visual script nodes for MMO mobs (Gameplay/NPC): the event On Mob Event (pulls, evades,
// resets, flees, deaths, spawns, and boss encounter start / phase / wipe / won, for scripted
// phases), Evade, Call For Help, Reset Encounter and Get Mob State.

@MainActor
package enum VisualScriptMobNodes {
    package static func register() {
        VisualScriptNodes.addProvider("engine.mobs") {
            for definition in definitions() { VisualScriptNodes.register(definition) }
        }
    }

    static func definitions() -> [VisualScriptNodeDefinition] {
        typealias S = VisualScriptEngineSupport
        let entity = VisualScriptPin("entity", .entity, doc: "Unconnected: this entity")
        let kinds = MobEventKind.allCases.map(\.rawValue).joined(separator: ", ")
        return [
            S.event("event.mobEvent", "On Mob Event",
                    "Runs when this mob, spawner or encounter area has an event (config `kind`; empty: any): \(kinds). `other` is who pulled it, whom it assisted, its tapper, the spawner, or the boss; `value` is a health percent (encounterPhase), players (encounterStart) or allies who came (calledForHelp); `text` why it evades or the prefab spawned. Use encounterPhase for scripted boss phases.",
                    event: "mobEvent", config: [VisualScriptConfigKey("kind", doc: "Only this kind (empty: any)")],
                    outputs: [VisualScriptPin("kind", .string), VisualScriptPin("other", .entity), VisualScriptPin("value", .float),
                              VisualScriptPin("text", .string)]),
            S.action("mob.evade", "Evade", "Mobs", "Makes the mob `entity` evade now: it drops its threat, runs home immune and resets there.",
                     [entity]) { c in
                c.world.startEvade(try c.liveEntity("entity"), reason: "script")
                return .next
            },
            S.action("mob.callForHelp", "Call For Help", "Mobs",
                     "Brings the friendly idle mobs within `radius` of `entity` (and its social group) into its fight. `came` is how many joined.",
                     [entity, VisualScriptPin("radius", .float, default: .float(15))], [VisualScriptPin("came", .int)]) { c in
                c.set("came", .int(c.world.callForHelp(try c.liveEntity("entity"), radius: try c.float("radius"))))
                return .next
            },
            S.action("mob.resetEncounter", "Reset Encounter", "Mobs",
                     "Resets the encounter area `entity` as a wipe would: the boss and adds reset, spawners inside respawn, doors open.",
                     [entity]) { c in
                c.world.resetEncounter(try c.liveEntity("entity"))
                return .next
            },
            S.pure("mob.state", "Get Mob State", "Mobs",
                   "The mob `entity`'s `mode` (idle, fighting, fleeing, evading, dead), its `home`, whether it is `evading`, and its threat `victim`.",
                   [entity], [VisualScriptPin("mode", .string), VisualScriptPin("home", .vec3), VisualScriptPin("evading", .bool),
                              VisualScriptPin("victim", .entity)]) { c in
                let mob = try c.liveEntity("entity")
                let state = c.world.mobState(of: mob)
                c.set("mode", .string(state?.mode.rawValue ?? ""))
                c.set("home", .vec3(state?.home ?? .zero))
                c.set("evading", .bool(state?.mode == .evading))
                c.set("victim", .entity(c.world.threatVictim(of: mob) ?? .invalid))
            },
        ]
    }

    package static func addEventSource(to runtime: VisualScriptRuntime) {
        var last = runtime.world.mobs.lastSequence
        runtime.addEventSource("engine.mobs") { runtime in
            let world = runtime.world
            let events = Array(world.mobs.events(after: last))
            last = world.mobs.lastSequence
            guard !runtime.instances.isEmpty else { return }
            for event in events where world.isAlive(event.entity) {
                let outputs: [String: VisualScriptValue] = ["kind": .string(event.kind.rawValue),
                                                            "other": .entity(event.other.flatMap { world.isAlive($0) ? $0 : nil } ?? .invalid),
                                                            "value": .float(Double(event.value)), "text": .string(event.text)]
                VisualScriptEngineSupport.raise("mobEvent", from: event.entity, outputs: outputs, in: runtime) {
                    VisualScriptEngineSupport.nameMatches($0, event.kind.rawValue, key: "kind")
                }
            }
        }
    }
}
