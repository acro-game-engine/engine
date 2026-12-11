import Engine
import Foundation

// Bots in instances and queues (ACRO_NEEDS 17; docs/Server.md "Instances"): a directive a driver
// (InstanceProof.swift, a test) gives a bot instead of its profile's activities, and what the bot
// knows about its instance and queues.

/// What a bot does while it has a directive.
public enum BotDirective: Equatable, Sendable {
    /// Stand still.
    case idle
    /// Walk to a point (an instance portal).
    case walk(Vec3)
    /// Fight the nearest living entity with this name (a boss).
    case attack(String)
    /// Fight the nearest living entity whose name is one of these (the other arena team).
    case attackAny([String])
}

extension Bot {
    /// The social client (queues, groups, instance state), once connected.
    public var social: NetSocialClient? { gameplay?.social }
    /// The bot's instance and queue state (from the server's `SocialEvent.instance`s).
    public var instanceState: InstancePlayerState { social?.instance ?? InstancePlayerState() }
    /// The zone server or instance it is connected to now ("instance:<id>" in an instance).
    public var currentZone: String? { zone?.zone }
    /// The instance it is in, from its connection (nil in the open world).
    public var currentInstance: String? { currentZone.flatMap { InstanceNames.instance(ofZone: $0) } }
    /// Whether it plays (has its avatar) in an instance now.
    public var isInInstance: Bool { currentInstance != nil && hasAvatar }
    /// Whether its avatar is in its client world.
    public var hasAvatar: Bool {
        guard let world, let player = gameplay?.player else { return false }
        return world.isAlive(player)
    }

    /// Names of the player characters it sees (other bots: "Bot…"), itself excluded.
    public func visiblePlayers(prefix: String = "Bot") -> Set<String> {
        guard let world else { return [] }
        var out: Set<String> = []
        world.query(Name.self) { entity, name in
            if name.value.hasPrefix(prefix), name.value != identity.name, world.has(Transform.self, for: entity) { out.insert(name.value) }
        }
        return out
    }

    /// The entities named `name` it sees, with their health (nil without one).
    public func seen(named name: String) -> [(id: EntityID?, health: Float?, dead: Bool)] {
        guard let world else { return [] }
        var out: [(EntityID?, Float?, Bool)] = []
        world.query(Name.self) { entity, n in
            guard n.value == name else { return }
            let h = world.get(Health.self, for: entity)
            out.append((world.id(of: entity), h?.current, h?.dead ?? false))
        }
        return out
    }

    /// Runs the directive for this frame (Bot.update calls it instead of `think`).
    func runDirective(_ directive: BotDirective, now: Double, here: Vec3) {
        switch directive {
        case .idle:
            move = Vec2(0, 0)
        case .walk(let goal):
            _ = walk(to: goal, from: here, within: 0.5)
        case .attack(let name):
            attack(candidates: [name], now: now, here: here)
        case .attackAny(let names):
            attack(candidates: names, now: now, here: here)
        }
    }

    private func attack(candidates: [String], now: Double, here: Vec3) {
        guard let world, let gameplay else { return }
        if let t = target, !(world.isAlive(t) && world.get(Health.self, for: t)?.dead == false) {
            if targetHit { metrics.edit { $0.kills += 1 } }
            clearTarget()
        }
        if target == nil {
            let found = candidates.compactMap { nearest(named: $0, from: here, range: 200) }.min { distance($0.1, here) < distance($1.1, here) }
            guard let (unit, p) = found else {
                move = Vec2(0, 0)
                return
            }
            if gameplay.targets?.setTarget(unit) == nil {
                target = unit
                targetID = world.id(of: unit)
                targetPosition = p
            }
            return
        }
        guard let target, let p = world.get(Transform.self, for: target)?.position else { return }
        let d = distance(p, here)
        if d > 20 { _ = walk(to: p, from: here, within: 15) } else { move = Vec2(0, 0) }
        guard d <= 28, now >= gcdUntil, gameplay.abilities?.player != nil else { return }
        gameplay.abilities?.cast(LoadTestContent.boltKey, target: target)
        metrics.request("cast")
        targetHit = true
        gcdUntil = now + 1.6
    }

    /// Answers a queue pop's ready check (once per proposal) when `autoReady`.
    func answerProposals() {
        guard autoReady, let social, let proposal = social.instance.proposal, answeredProposal != proposal.id else { return }
        answeredProposal = proposal.id
        social.readyCheck(ready: readyAnswer)
        metrics.request("readyCheck")
    }
}
