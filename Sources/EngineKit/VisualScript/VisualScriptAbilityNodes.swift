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

// Visual script nodes for abilities (Gameplay/Abilities): cast, cancel and interrupt casts,
// apply and remove auras; read cast bars, cooldowns, auras and crowd control; and the events On
// Cast Start, On Cast End, On Aura Applied, On Aura Removed and On Combat Log.

@MainActor
package enum VisualScriptAbilityNodes {
    package static func register() {
        VisualScriptNodes.addProvider("engine.abilities") {
            for definition in definitions() { VisualScriptNodes.register(definition) }
        }
    }

    static func definitions() -> [VisualScriptNodeDefinition] {
        typealias S = VisualScriptEngineSupport
        let entity = VisualScriptPin("entity", .entity, doc: "Unconnected: this entity")
        let ability = VisualScriptPin("ability", .asset, required: true, doc: "The .ability file (path under Assets/ or asset:<id>)")
        let aura = VisualScriptPin("aura", .string, required: true,
                                   doc: "A .aura path, an ability's aura as \"<ability path>#<aura id>\", or (for queries) an aura id or name")
        let abilityKey = VisualScriptConfigKey("ability", doc: "Only this ability (path; empty: any)")
        let castOutputs = [VisualScriptPin("caster", .entity), VisualScriptPin("target", .entity), VisualScriptPin("ability", .string),
                           VisualScriptPin("name", .string), VisualScriptPin("duration", .float)]
        func matching(_ aura: AuraInstance, _ name: String) -> Bool {
            aura.key == name || aura.definition.id == name || aura.name == name || aura.key.hasSuffix("#" + name)
        }
        return [
            S.event("event.castStart", "On Cast Start", "Runs when this entity starts casting (a cast bar or channel; instants too, with duration 0): `caster`, `target`, `ability`, its `name` and `duration`.",
                    event: "castStart", config: [abilityKey], outputs: castOutputs),
            S.event("event.castEnd", "On Cast End", "Runs when this entity's cast ends: `result` is success, failed, interrupted or cancelled (with `reason`).",
                    event: "castEnd", config: [abilityKey],
                    outputs: castOutputs + [VisualScriptPin("result", .string), VisualScriptPin("reason", .string)]),
            S.event("event.auraApplied", "On Aura Applied", "Runs when an aura lands on this entity (or is refreshed): `aura` (its name), `caster`, `stacks`, `duration`, `harmful`.",
                    event: "auraApplied",
                    outputs: [VisualScriptPin("aura", .string), VisualScriptPin("caster", .entity), VisualScriptPin("stacks", .int),
                              VisualScriptPin("duration", .float), VisualScriptPin("harmful", .bool)]),
            S.event("event.auraRemoved", "On Aura Removed", "Runs when an aura leaves this entity: `aura` (its name) and `reason` (expired, dispelled, damage, death, removed).",
                    event: "auraRemoved", outputs: [VisualScriptPin("aura", .string), VisualScriptPin("reason", .string)]),
            S.event("event.combatLog", "On Combat Log", "Runs for every combat log line this entity is the source or target of: `kind` (damage, heal, auraApplied, interrupt…), `text`, `source`, `target`, `amount`, `school`.",
                    event: "combatLog", config: [VisualScriptConfigKey("kind", doc: "Only this kind (empty: any)")],
                    outputs: [VisualScriptPin("kind", .string), VisualScriptPin("text", .string), VisualScriptPin("source", .entity),
                              VisualScriptPin("target", .entity), VisualScriptPin("amount", .float), VisualScriptPin("school", .string)]),
            S.action("ability.cast", "Cast Ability", "Abilities",
                     "`entity` casts `ability` at `target` (unit abilities) or `aim` (ground; the direction of cones and lines), through the usual checks (cost, cooldown, global cooldown, range, requirements, crowd control). `started` says whether it began; `failure` why not (onCooldown, outOfRange, notEnoughResource…).",
                     [entity, ability, VisualScriptPin("target", .entity), VisualScriptPin("aim", .vec3), VisualScriptPin("rank", .int)],
                     [VisualScriptPin("started", .bool), VisualScriptPin("failure", .string), VisualScriptPin("castTime", .float)]) { c in
                let caster = try c.liveEntity("entity")
                let target: Entity? = c.isConnected("target") ? try c.liveEntity("target") : nil
                let aim: Vec3? = c.isConnected("aim") ? try c.vec3("aim") : nil
                let rank: Int? = c.isConnected("rank") ? try c.int("rank") : nil
                let result = c.world.cast(try c.string("ability"), by: caster, target: target, aim: aim, rank: rank)
                c.set("started", .bool(result.succeeded))
                c.set("failure", .string(result.failure?.rawValue ?? ""))
                c.set("castTime", .float(Double(result.castTime)))
                return .next
            },
            S.action("ability.cancelCast", "Cancel Cast", "Abilities", "Stops `entity`'s cast or channel (as if it moved). `cancelled` says whether it was casting.",
                     [entity], [VisualScriptPin("cancelled", .bool)]) { c in
                c.set("cancelled", .bool(c.world.cancelCast(of: try c.liveEntity("entity"))))
                return .next
            },
            S.action("ability.interrupt", "Interrupt Cast", "Abilities",
                     "Interrupts `entity`'s cast when it can be interrupted and locks out its school for `lockout` seconds. `interrupted` says whether it did.",
                     [entity, VisualScriptPin("lockout", .float, default: .float(4)), VisualScriptPin("by", .entity)],
                     [VisualScriptPin("interrupted", .bool)]) { c in
                let by: Entity? = c.isConnected("by") ? try c.liveEntity("by") : nil
                c.set("interrupted", .bool(c.world.interruptCast(of: try c.liveEntity("entity"), by: by, lockout: try c.float("lockout"))))
                return .next
            },
            S.action("ability.applyAura", "Apply Aura", "Abilities",
                     "Applies `aura` to `entity` from `caster` (unconnected: none), `stacks` stacks: its modifiers, ticks, stacking and diminishing returns as an ability would. `applied` is false when it was immune or not found.",
                     [entity, aura, VisualScriptPin("caster", .entity), VisualScriptPin("stacks", .int, default: .int(1))],
                     [VisualScriptPin("applied", .bool)]) { c in
                let caster: Entity? = c.isConnected("caster") ? try c.liveEntity("caster") : nil
                let applied = c.world.applyAura(try c.string("aura"), from: caster, to: try c.liveEntity("entity"), stacks: max(try c.int("stacks"), 1))
                c.set("applied", .bool(applied != nil))
                return .next
            },
            S.action("ability.removeAura", "Remove Aura", "Abilities", "Removes every copy of `aura` (key, id or name) from `entity`. `removed` is how many.",
                     [entity, aura], [VisualScriptPin("removed", .int)]) { c in
                let target = try c.liveEntity("entity"), name = try c.string("aura")
                let found = c.world.auras(on: target).filter { matching($0, name) }
                for a in found { c.world.removeAura(id: a.id, from: target, reason: "removed") }
                c.set("removed", .int(found.count))
                return .next
            },
            S.pure("ability.castBar", "Get Cast Bar", "Abilities",
                   "`entity`'s cast in progress: whether it is `casting`, the `ability` and its `name`, `progress` (0…1; a channel's bar empties), seconds `remaining`, `channeled`.",
                   [entity], [VisualScriptPin("casting", .bool), VisualScriptPin("ability", .string), VisualScriptPin("name", .string),
                              VisualScriptPin("progress", .float), VisualScriptPin("remaining", .float), VisualScriptPin("channeled", .bool)]) { c in
                let cast = c.world.castState(of: try c.liveEntity("entity"))
                c.set("casting", .bool(cast != nil))
                c.set("ability", .string(cast?.ability ?? ""))
                c.set("name", .string(cast?.name ?? ""))
                c.set("progress", .float(Double(cast?.progress ?? 0)))
                c.set("remaining", .float(Double(cast?.remaining ?? 0)))
                c.set("channeled", .bool(cast?.channeled ?? false))
            },
            S.pure("ability.cooldown", "Get Cooldown", "Abilities",
                   "Seconds until `entity` can cast `ability` again (`remaining`, 0 when `ready`), its `charges` left, and the global cooldown left.",
                   [entity, ability], [VisualScriptPin("ready", .bool), VisualScriptPin("remaining", .float), VisualScriptPin("charges", .int),
                                       VisualScriptPin("globalCooldown", .float)]) { c in
                let caster = try c.liveEntity("entity"), key = try c.string("ability")
                let remaining = c.world.cooldownRemaining(key, of: caster)
                let category = c.world.abilities.ability(key)?.gcdCategory ?? "global"
                c.set("ready", .bool(remaining <= 0))
                c.set("remaining", .float(Double(remaining)))
                c.set("charges", .int(c.world.charges(of: key, for: caster).current))
                c.set("globalCooldown", .float(Double(c.world.globalCooldownRemaining(of: caster, category: category))))
            },
            S.pure("ability.hasAura", "Has Aura", "Abilities",
                   "Whether `entity` has `aura` (key, id or name; from `caster` only, when connected): `has`, its `stacks` and seconds `remaining`.",
                   [entity, aura, VisualScriptPin("caster", .entity)],
                   [VisualScriptPin("has", .bool), VisualScriptPin("stacks", .int), VisualScriptPin("remaining", .float)]) { c in
                let target = try c.liveEntity("entity"), name = try c.string("aura")
                let caster: Entity? = c.isConnected("caster") ? try c.entity("caster") : nil
                let found = c.world.auras(on: target).first { matching($0, name) && (caster == nil || $0.caster == caster) }
                c.set("has", .bool(found != nil))
                c.set("stacks", .int(found?.stacks ?? 0))
                c.set("remaining", .float(Double(found?.remaining ?? 0)))
            },
            S.pure("ability.crowdControl", "Get Crowd Control", "Abilities",
                   "`entity`'s crowd control now (`stunned`, `rooted`, `silenced`, `feared`, `slowed`) and the `speed` multiplier movement code should use (0 when it can't move).",
                   [entity], [VisualScriptPin("stunned", .bool), VisualScriptPin("rooted", .bool), VisualScriptPin("silenced", .bool),
                              VisualScriptPin("feared", .bool), VisualScriptPin("slowed", .bool), VisualScriptPin("speed", .float)]) { c in
                let target = try c.liveEntity("entity")
                let control = c.world.crowdControl(on: target)
                c.set("stunned", .bool(control.contains(.stun)))
                c.set("rooted", .bool(control.contains(.root)))
                c.set("silenced", .bool(control.contains(.silence)))
                c.set("feared", .bool(control.contains(.fear)))
                c.set("slowed", .bool(control.contains(.slow)))
                c.set("speed", .float(Double(c.world.movementMultiplier(of: target))))
            },
        ]
    }

    package static func addEventSource(to runtime: VisualScriptRuntime) {
        // Lines from before the scripts started aren't theirs.
        var last = runtime.world.abilities.lastSequence
        runtime.addEventSource("engine.abilities") { runtime in
            let world = runtime.world
            let lines = Array(world.abilities.entries(after: last))
            last = world.abilities.lastSequence
            guard !runtime.instances.isEmpty else { return }
            for line in lines {
                let source = line.source.flatMap { world.isAlive($0) ? $0 : nil }
                let target = line.target.flatMap { world.isAlive($0) ? $0 : nil }
                let byAbility: (VisualScriptNode) -> Bool = { VisualScriptEngineSupport.nameMatches($0, line.ability, key: "ability") }
                let cast: [String: VisualScriptValue] = ["caster": .entity(source ?? .invalid), "target": .entity(target ?? .invalid),
                                                         "ability": .string(line.ability), "name": .string(line.name),
                                                         "duration": .float(Double(line.duration))]
                switch line.kind {
                case .castStart:
                    if let source { VisualScriptEngineSupport.raise("castStart", from: source, outputs: cast, in: runtime, where: byAbility) }
                case .castSuccess, .castFailed, .castInterrupted, .castCancelled:
                    let result = line.kind == .castSuccess ? "success" : line.kind == .castFailed ? "failed"
                        : line.kind == .castInterrupted ? "interrupted" : "cancelled"
                    var outputs = cast
                    outputs["result"] = .string(result)
                    outputs["reason"] = .string(line.reason)
                    if let source { VisualScriptEngineSupport.raise("castEnd", from: source, outputs: outputs, in: runtime, where: byAbility) }
                case .auraApplied, .auraRefreshed:
                    let harmful = target.flatMap { t in world.auras(on: t).first { $0.id == line.auraID } }?.harmful ?? true
                    if let target {
                        VisualScriptEngineSupport.raise("auraApplied", from: target,
                                                        outputs: ["aura": .string(line.auraName), "caster": .entity(source ?? .invalid),
                                                                  "stacks": .int(line.stacks), "duration": .float(Double(line.duration)),
                                                                  "harmful": .bool(harmful)], in: runtime)
                    }
                case .auraRemoved, .auraExpired, .auraDispelled:
                    if let target {
                        VisualScriptEngineSupport.raise("auraRemoved", from: target,
                                                        outputs: ["aura": .string(line.auraName), "reason": .string(line.reason)], in: runtime)
                    }
                default:
                    break
                }
                guard line.kind != .cooldown else { continue }
                let outputs: [String: VisualScriptValue] = ["kind": .string(line.kind.rawValue), "text": .string(world.combatLogText(line)),
                                                            "source": .entity(source ?? .invalid), "target": .entity(target ?? .invalid),
                                                            "amount": .float(Double(line.amount)), "school": .string(line.school)]
                let ofKind: (VisualScriptNode) -> Bool = { VisualScriptEngineSupport.nameMatches($0, line.kind.rawValue, key: "kind") }
                var told = Set<Entity>()
                for e in [source, target].compactMap({ $0 }) where told.insert(e).inserted {
                    VisualScriptEngineSupport.raise("combatLog", from: e, outputs: outputs, in: runtime, where: ofKind)
                }
            }
        }
    }
}
