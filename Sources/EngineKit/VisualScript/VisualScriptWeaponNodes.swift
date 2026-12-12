#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAssets
import EngineCore
import EngineScene
import EngineGameplay
import EngineRendering

// Visual script nodes for weapons (Gameplay/Weapons, Roadmap 6B): pull and release the
// trigger, fire one shot, aim, reload, give a weapon; read the magazine, spread and recoil; and
// the events On Weapon Fired, On Weapon Hit and On Weapon Reloaded.

@MainActor
package enum VisualScriptWeaponNodes {
    package static func register() {
        VisualScriptNodes.addProvider("engine.weapons") {
            for definition in definitions() { VisualScriptNodes.register(definition) }
        }
    }

    static func definitions() -> [VisualScriptNodeDefinition] {
        typealias S = VisualScriptEngineSupport
        let entity = VisualScriptPin("entity", .entity, doc: "Unconnected: this entity")
        let weaponKey = VisualScriptConfigKey("weapon", doc: "Only this weapon (path; empty: any)")
        return [
            S.event("event.weaponFired", "On Weapon Fired", "Runs when this entity fires a shot: `weapon` (its path), `shot` (its number), `origin`, `direction`, `charge`.",
                    event: "weaponFired", config: [weaponKey],
                    outputs: [VisualScriptPin("weapon", .string), VisualScriptPin("shot", .int), VisualScriptPin("origin", .vec3),
                              VisualScriptPin("direction", .vec3), VisualScriptPin("charge", .float)]),
            S.event("event.weaponHit", "On Weapon Hit", "Runs on the shooter and on the victim when a shot or projectile hits a unit (`victim`, `damage`, `region`, `killed`) or, on the shooter only, world geometry (`victim` none): `point`, `normal`, `distance`.",
                    event: "weaponHit", config: [weaponKey],
                    outputs: [VisualScriptPin("shooter", .entity), VisualScriptPin("victim", .entity), VisualScriptPin("weapon", .string),
                              VisualScriptPin("damage", .float), VisualScriptPin("region", .string), VisualScriptPin("killed", .bool),
                              VisualScriptPin("point", .vec3), VisualScriptPin("normal", .vec3), VisualScriptPin("distance", .float)]),
            S.event("event.weaponReloaded", "On Weapon Reloaded", "Runs when this entity's reload finishes (`rounds` that went in last), or when it starts (`started` true).",
                    event: "weaponReloaded", config: [weaponKey],
                    outputs: [VisualScriptPin("weapon", .string), VisualScriptPin("rounds", .int), VisualScriptPin("started", .bool)]),
            S.action("weapon.trigger", "Set Trigger", "Weapons",
                     "Holds (`held` on) or releases `entity`'s trigger: its weapon fires as its fire mode says (semi and burst on the press, auto while held, charge on release). `armed` is false when it has no weapon.",
                     [entity, VisualScriptPin("held", .bool, default: .bool(true))], [VisualScriptPin("armed", .bool)]) { c in
                c.set("armed", .bool(c.world.setTrigger(try c.bool("held"), for: try c.liveEntity("entity"))))
                return .next
            },
            S.action("weapon.fire", "Fire Weapon", "Weapons",
                     "`entity` fires one shot now along `direction` from `origin` (unconnected: where it aims) if the cooldown and ammo allow, with the weapon's spread; hitscan shots hit at once. `fired` says whether it did, `failure` why not (cooldown, reloading, empty, noWeapon), `hits` how many units it hit.",
                     [entity, VisualScriptPin("origin", .vec3), VisualScriptPin("direction", .vec3), VisualScriptPin("charge", .float, default: .float(1))],
                     [VisualScriptPin("fired", .bool), VisualScriptPin("failure", .string), VisualScriptPin("hits", .int)]) { c in
                let shooter = try c.liveEntity("entity")
                let origin: Vec3? = c.isConnected("origin") ? try c.vec3("origin") : nil
                let direction: Vec3? = c.isConnected("direction") ? try c.vec3("direction") : nil
                let result = c.world.fireWeapon(shooter, origin: origin, direction: direction, charge: try c.float("charge"))
                c.set("fired", .bool(result.succeeded))
                c.set("failure", .string(result.failure?.rawValue ?? ""))
                c.set("hits", .int(result.hits.filter { $0.kind == .hit }.count))
                return .next
            },
            S.action("weapon.aim", "Aim Weapon", "Weapons",
                     "Points `entity`'s weapon: shots start at `origin` and go toward `target` (or along `direction`). Aim IK follows it.",
                     [entity, VisualScriptPin("origin", .vec3), VisualScriptPin("target", .vec3), VisualScriptPin("direction", .vec3)], []) { c in
                let shooter = try c.liveEntity("entity")
                let origin = c.isConnected("origin") ? try c.vec3("origin") : c.world.weaponAim(of: shooter).origin
                let direction = c.isConnected("target") ? try c.vec3("target") - origin
                    : c.isConnected("direction") ? try c.vec3("direction") : c.world.weaponAim(of: shooter).direction
                c.world.aimWeapon(shooter, origin: origin, direction: direction)
                return .next
            },
            S.action("weapon.reload", "Reload Weapon", "Weapons", "Starts reloading `entity`'s weapon. `started` is false when it is full, already reloading or out of spare rounds.",
                     [entity], [VisualScriptPin("started", .bool)]) { c in
                c.set("started", .bool(c.world.reloadWeapon(try c.liveEntity("entity"))))
                return .next
            },
            S.action("weapon.give", "Set Weapon", "Weapons",
                     "Gives `entity` the `.weapon` `weapon` (adds a `Weapon` component; empty: back to its equipped item's weapon).",
                     [entity, VisualScriptPin("weapon", .asset, doc: "The .weapon file (path under Assets/ or asset:<id>)")], []) { c in
                let wielder = try c.liveEntity("entity")
                var component = c.world.get(Weapon.self, for: wielder) ?? Weapon()
                component.weapon = try c.string("weapon")
                c.world.add(component, to: wielder)
                return .next
            },
            S.pure("weapon.status", "Get Weapon", "Weapons",
                   "`entity`'s weapon now: whether it is `armed`, the `weapon` path and `name`, rounds `loaded` of `magazine`, spare `reserve` (-1: endless), `reloading`, `charge` (0…1), the `spread` cone and `recoil` (degrees).",
                   [entity], [VisualScriptPin("armed", .bool), VisualScriptPin("weapon", .string), VisualScriptPin("name", .string),
                              VisualScriptPin("loaded", .int), VisualScriptPin("magazine", .int), VisualScriptPin("reserve", .int),
                              VisualScriptPin("reloading", .bool), VisualScriptPin("charge", .float), VisualScriptPin("spread", .float),
                              VisualScriptPin("recoil", .float)]) { c in
                let status = c.world.weaponStatus(of: try c.liveEntity("entity"))
                c.set("armed", .bool(status != nil))
                c.set("weapon", .string(status?.weapon ?? ""))
                c.set("name", .string(status?.name ?? ""))
                c.set("loaded", .int(status?.loaded ?? 0))
                c.set("magazine", .int(status?.magazine ?? 0))
                c.set("reserve", .int(status?.reserve ?? 0))
                c.set("reloading", .bool(status?.reloading ?? false))
                c.set("charge", .float(Double(status?.charge ?? 0)))
                c.set("spread", .float(Double(status?.spread ?? 0)))
                let recoil = status?.recoil ?? .zero
                c.set("recoil", .float(Double((recoil * recoil).sum().squareRoot())))
            },
        ]
    }

    package static func addEventSource(to runtime: VisualScriptRuntime) {
        var last = runtime.world.weapons.lastSequence
        runtime.addEventSource("engine.weapons") { runtime in
            let world = runtime.world
            let events = Array(world.weapons.events(after: last))
            last = world.weapons.lastSequence
            guard !runtime.instances.isEmpty else { return }
            func v(_ x: Vec3) -> VisualScriptValue { .vec3(x) }
            for event in events {
                guard world.isAlive(event.shooter) else { continue }
                let byWeapon: (VisualScriptNode) -> Bool = { VisualScriptEngineSupport.nameMatches($0, event.weapon, key: "weapon") }
                switch event.kind {
                case .fired:
                    VisualScriptEngineSupport.raise("weaponFired", from: event.shooter,
                                                    outputs: ["weapon": .string(event.weapon), "shot": .int(Int(clamping: event.shot)),
                                                              "origin": v(event.origin), "direction": v(event.direction),
                                                              "charge": .float(Double(event.charge))], in: runtime, where: byWeapon)
                case .hit, .impact:
                    let victim = event.victim.flatMap { world.isAlive($0) ? $0 : nil }
                    let outputs: [String: VisualScriptValue] = [
                        "shooter": .entity(event.shooter), "victim": .entity(victim ?? .invalid), "weapon": .string(event.weapon),
                        "damage": .float(Double(event.damage)), "region": .string(event.region), "killed": .bool(event.killed),
                        "point": v(event.point), "normal": v(event.normal), "distance": .float(Double(event.distance)),
                    ]
                    VisualScriptEngineSupport.raise("weaponHit", from: event.shooter, outputs: outputs, in: runtime, where: byWeapon)
                    if let victim, victim != event.shooter {
                        VisualScriptEngineSupport.raise("weaponHit", from: victim, outputs: outputs, in: runtime, where: byWeapon)
                    }
                case .reloadStarted:
                    VisualScriptEngineSupport.raise("weaponReloaded", from: event.shooter,
                                                    outputs: ["weapon": .string(event.weapon), "rounds": .int(0), "started": .bool(true)],
                                                    in: runtime, where: byWeapon)
                case .reloaded where event.finished:
                    VisualScriptEngineSupport.raise("weaponReloaded", from: event.shooter,
                                                    outputs: ["weapon": .string(event.weapon), "rounds": .int(event.rounds), "started": .bool(false)],
                                                    in: runtime, where: byWeapon)
                default:
                    break
                }
            }
        }
    }
}
