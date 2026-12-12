#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAssets
import EngineCore
import EngineScene
import EngineGameplay

// Visual script nodes for achievements and stats (Roadmap 7C, `world.achievements`): unlock one,
// add to or set a stat, read progress, and events when one unlocks or passes a progress step.
// Without achievements in the world (a project with no table) the actions do nothing and the
// reads return locked / 0, so scripts run the same in tests and tools.

@MainActor
package enum VisualScriptAchievementNodes {
    package static func register() {
        VisualScriptNodes.addProvider("engine.achievements") {
            for definition in definitions() { VisualScriptNodes.register(definition) }
        }
    }

    static func definitions() -> [VisualScriptNodeDefinition] {
        typealias S = VisualScriptEngineSupport
        let id = VisualScriptPin("id", .string, required: true, doc: "The achievement's id (its row in the achievements table)")
        let stat = VisualScriptPin("stat", .string, required: true, doc: "The stat's name (the `stat` column of the achievements table)")
        return [
            S.action("achievement.unlock", "Unlock Achievement", "Achievements",
                     "Unlocks achievement `id` (saved at once, sent to Steam when it runs, and the unlock toast shows). "
                     + "`unlocked` is false when it was unlocked already or isn't defined.",
                     [id], [VisualScriptPin("unlocked", .bool)]) { c in
                let unlocked = c.world.achievements?.unlock(try c.string("id")) ?? false
                c.set("unlocked", .bool(unlocked))
                return .next
            },
            S.action("achievement.addStat", "Add to Stat", "Achievements",
                     "Adds `amount` (unconnected: 1) to stat `stat`, unlocking the achievements it reaches. `value` is the new value.",
                     [stat, VisualScriptPin("amount", .float, doc: "Unconnected: 1")], [VisualScriptPin("value", .float)]) { c in
                let name = try c.string("stat")
                let amount = c.isConnected("amount") ? try c.double("amount") : 1
                c.world.achievements?.addStat(name, amount)
                c.set("value", .float(c.world.achievements?.stat(name) ?? 0))
                return .next
            },
            S.action("achievement.setStat", "Set Stat", "Achievements",
                     "Sets stat `stat` to `value` (a best time, the highest level reached), unlocking the achievements it reaches.",
                     [stat, VisualScriptPin("value", .float)]) { c in
                c.world.achievements?.setStat(try c.string("stat"), try c.double("value"))
                return .next
            },
            S.pure("achievement.stat", "Get Stat", "Achievements", "Stat `stat`'s value (0 when it was never set).",
                   [stat], [VisualScriptPin("value", .float)]) { c in
                c.set("value", .float(c.world.achievements?.stat(try c.string("stat")) ?? 0))
            },
            S.pure("achievement.progress", "Achievement Progress", "Achievements",
                   "Where achievement `id` stands: unlocked, the stat's value and threshold (0 / 1 for a manual one) and the fraction done (0...1).",
                   [id], [VisualScriptPin("unlocked", .bool), VisualScriptPin("current", .float), VisualScriptPin("threshold", .float),
                          VisualScriptPin("fraction", .float)]) { c in
                let progress = c.world.achievements?.progress(try c.string("id"))
                c.set("unlocked", .bool(progress?.unlocked ?? false))
                c.set("current", .float(progress?.current ?? 0))
                c.set("threshold", .float(progress?.threshold ?? 1))
                c.set("fraction", .float(progress?.fraction ?? 0))
            },
            VisualScriptNodeDefinition(
                id: "event.achievementUnlocked", title: "On Achievement Unlocked", category: "Events",
                doc: "Runs on every running graph when an achievement unlocks in this run (config id; empty: any). "
                    + "Not for those taken over from Steam at start.",
                kind: .event, config: [VisualScriptConfigKey("id", doc: "The achievement's id (empty: any)")], event: "achievementUnlocked",
                outputs: [VisualScriptPin("id", .string), VisualScriptPin("name", .string)], run: nil),
            VisualScriptNodeDefinition(
                id: "event.achievementProgress", title: "On Achievement Progress", category: "Events",
                doc: "Runs when a stat achievement's stat passes one of its progress steps (a quarter, half, three quarters; config id; empty: any).",
                kind: .event, config: [VisualScriptConfigKey("id", doc: "The achievement's id (empty: any)")], event: "achievementProgress",
                outputs: [VisualScriptPin("id", .string), VisualScriptPin("current", .float), VisualScriptPin("threshold", .float)], run: nil),
        ]
    }

    final class Watch {
        weak var achievements: Achievements?
        var sequence = 0
    }

    package static func addEventSource(to runtime: VisualScriptRuntime) {
        let watch = Watch()
        // Events from before the scripts started aren't theirs.
        watch.achievements = runtime.world.achievements
        watch.sequence = watch.achievements?.lastSequence ?? 0
        runtime.addEventSource("engine.achievements") { runtime in
            guard let achievements = runtime.world.achievements else { return }
            if watch.achievements !== achievements {
                watch.achievements = achievements
                watch.sequence = achievements.lastSequence
                return
            }
            let events = Array(achievements.events(after: watch.sequence))
            watch.sequence = achievements.lastSequence
            guard !runtime.instances.isEmpty else { return }
            for event in events {
                let name: String
                let outputs: [String: VisualScriptValue]
                switch event.kind {
                case .unlocked:
                    name = "achievementUnlocked"
                    outputs = ["id": .string(event.id), "name": .string(achievements.definition(event.id)?.displayName() ?? event.id)]
                case .progress:
                    name = "achievementProgress"
                    outputs = ["id": .string(event.id), "current": .float(event.current), "threshold": .float(event.threshold)]
                case .synced, .reset:
                    continue
                }
                for instance in runtime.instances.values.sorted(by: { $0.entity.index < $1.entity.index }) where instance.program.handles(name) {
                    runtime.raise(name, on: instance, outputs: outputs) { VisualScriptEngineSupport.nameMatches($0.source, event.id, key: "id") }
                }
            }
        }
    }
}
