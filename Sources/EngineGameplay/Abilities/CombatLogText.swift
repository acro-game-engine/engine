#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

extension World {
    /// A combat log line as text: "Mage's Frost Bolt hits Mob for 30 frost.", "Mob gains Chilled.".
    public func combatLogText(_ e: CombatLogEntry) -> String {
        let source = abilityDisplayName(e.source), target = abilityDisplayName(e.target)
        let ability = e.name.isEmpty ? (e.ability.isEmpty ? "attack" : e.ability) : e.name
        let aura = e.auraName.isEmpty ? e.aura : e.auraName
        let amount = AbilityFormat.number((e.amount * 10).rounded() / 10)
        let school = e.school.isEmpty ? "" : " \(e.school)"
        let healing = e.kind == .heal || e.kind == .periodicHeal
        let extra = e.overflow > 0 ? " (\(AbilityFormat.number((e.overflow * 10).rounded() / 10)) \(healing ? "overhealing" : "overkill"))" : ""
        let killed = e.killed ? ", killing it" : ""
        switch e.kind {
        case .castStart:
            return e.duration > 0 ? "\(source) begins casting \(ability) (\(AbilityFormat.number(e.duration)) s)." : "\(source) casts \(ability)."
        case .castSuccess: return "\(source) casts \(ability)\(e.target != nil && e.target != e.source ? " at \(target)" : "")."
        case .castFailed: return "\(source)'s \(ability) failed: \(e.reason)."
        case .castInterrupted:
            let lockout = e.duration > 0 ? "; \(e.school) locked out for \(AbilityFormat.number(e.duration)) s" : ""
            return "\(source)'s \(ability) is interrupted (\(e.reason))\(lockout)."
        case .castCancelled: return "\(source) stops casting \(ability) (\(e.reason))."
        case .channelTick: return "\(source)'s \(ability) ticks (\(e.stacks))."
        case .projectileLaunched: return "\(source)'s \(ability) flies toward \(target)."
        case .damage: return "\(source)'s \(ability) hits \(target) for \(amount)\(school)\(extra)\(killed)."
        case .periodicDamage: return "\(target) suffers \(amount)\(school) from \(source)'s \(aura)\(extra)\(killed)."
        case .heal: return "\(source)'s \(ability) heals \(target) for \(amount)\(extra)."
        case .periodicHeal: return "\(target) gains \(amount) health from \(source)'s \(aura)\(extra)."
        case .resource:
            let from = aura.isEmpty ? ability : aura
            return e.amount >= 0 ? "\(target) gains \(amount) \(e.reason) from \(source)'s \(from)."
                : "\(target) loses \(AbilityFormat.number(-e.amount)) \(e.reason) to \(source)'s \(from)."
        case .miss: return "\(source)'s \(ability) misses \(target) (\(e.reason))."
        case .auraApplied: return e.stacks > 1 ? "\(target) gains \(aura) (\(e.stacks))." : "\(target) gains \(aura)."
        case .auraRefreshed: return "\(target)'s \(aura) is refreshed (\(e.stacks) stack\(e.stacks == 1 ? "" : "s"))."
        case .auraRemoved: return "\(aura) fades from \(target)\(e.reason.isEmpty ? "" : " (\(e.reason))")."
        case .auraExpired: return "\(aura) expires on \(target)."
        case .auraDispelled: return "\(source) dispels \(aura) from \(target)."
        case .auraImmune: return "\(target) is immune to \(aura) (diminishing returns: \(e.reason))."
        case .knockback: return "\(source)'s \(ability) knocks \(target) back \(amount) m."
        case .teleport: return "\(source) teleports \(amount) m with \(ability)."
        case .interrupt: return "\(source) interrupts \(target)'s \(e.reason) with \(ability)."
        case .dispel: return "\(source)'s \(ability) removes \(amount) aura\(e.amount == 1 ? "" : "s") from \(target)."
        case .taunt: return "\(source) taunts \(target) for \(AbilityFormat.number(e.duration)) s."
        case .summon: return "\(source) summons \(target)."
        case .unsummon: return "\(target) disappears (\(e.reason))."
        case .triggered: return "\(source)'s \(e.reason) triggers \(ability)."
        case .cooldown: return "\(source)'s \(ability) cools down for \(AbilityFormat.number(e.duration)) s."
        case .death: return "\(target) dies."
        case .threat:
            // source: the unit whose threat changed; target: the NPC whose table it is.
            return "\(source)'s threat on \(target) \(e.reason.isEmpty ? "changes" : e.reason) (now \(amount))."
        case .enterCombat: return "\(target) enters combat\(e.source != nil ? " with \(source)" : "")."
        case .leaveCombat: return "\(target) leaves combat."
        }
    }
}
