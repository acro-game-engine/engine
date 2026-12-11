import Foundation
import Testing
@testable import Engine
@testable import EngineCore
@testable import EngineScene
@testable import EngineAssets

/// Abilities, casting, auras, diminishing returns, pets and the combat log (ACRO_NEEDS 8):
/// EngineScene/Gameplay/Abilities.
@MainActor @Suite struct AbilitiesTests {
    init() { GameplayComponents.register() }

    static let frostBoltJSON = """
        {
          "name": "Frost Bolt",
          "school": "frost",
          "cost": {"pool": "mana", "amount": 20},
          "castTime": 1.5,
          "range": 30,
          "projectile": {"speed": 20},
          "effects": [
            {"type": "damage", "amount": 30, "formula": "amount + spellPower * 0.5"},
            {"type": "applyAura", "aura": "chilled"}
          ],
          "auras": [
            {"id": "chilled", "name": "Chilled", "duration": 8, "harmful": true, "dispelType": "magic", "crowdControl": "slow",
             "modifiers": [{"stat": "moveSpeed", "kind": "percent", "value": -50}]}
          ],
          "ranks": [{"level": 10, "amounts": [45]}]
        }
        """

    /// A world with the abilities and attributes systems, a mage and a mob 10 m in front of it.
    @MainActor final class Arena {
        let world = World()
        let mage: Entity
        let mob: Entity
        var log: [CombatLogEntry] { Array(world.abilities.log) }

        @MainActor init(mobDistance: Float = 10, player: Bool = false) {
            world.addSystem("attributes") { $0.updateAttributes() }
            world.addSystem("abilities") { $0.updateAbilities() }
            mage = world.spawn(Transform(), Name("Mage"), Health(max: 100, team: "players"), Caster(player: true),
                               Attributes(stats: [StatDefinition(name: "spellPower", base: 10), StatDefinition(name: "moveSpeed", base: 7),
                                                  StatDefinition(name: "level", base: 12)],
                                          pools: [ResourcePool(name: "mana", current: 100, max: 100), ResourcePool(name: "comboPoints", current: 0, max: 5)]))
            mob = world.spawn(Transform(position: Vec3(0, 0, mobDistance)), Name("Mob"), Health(max: 200, team: "mobs"), Caster(player: player),
                              Attributes(stats: [StatDefinition(name: "moveSpeed", base: 7)], pools: [ResourcePool(name: "mana", current: 100, max: 100)]))
            world.ensureID(of: mage)
            world.ensureID(of: mob)
        }

        @MainActor func run(_ seconds: Double, dt: Double = 1.0 / 60.0, _ body: () -> Void = {}) {
            for _ in 0..<Int((seconds / dt).rounded()) {
                body()
                world.update(dt: dt)
            }
        }

        @MainActor func health(_ e: Entity) -> Float { world.get(Health.self, for: e)?.current ?? -1 }
        @MainActor func mana(_ e: Entity) -> Float { world.get(Attributes.self, for: e)?.pool("mana")?.current ?? -1 }
        func kinds() -> [CombatLogKind] { log.map(\.kind) }
    }

    func frostBolt() throws -> AbilityDefinition { try AbilityDefinition.decode(Data(Self.frostBoltJSON.utf8)) }

    // MARK: Format

    @Test func everyKeyIsOptionalAndFilesListOnlyWhatDiffers() throws {
        let empty = try AbilityDefinition.decode(Data("{}".utf8))
        #expect(empty == AbilityDefinition())
        #expect(empty.targeting.type == .unit && empty.gcdCategory == "global" && empty.charges == 1 && empty.range == 30)
        #expect(empty.problems().contains("no effects: casting it does nothing"))

        let bolt = try frostBolt()
        #expect(bolt.cost == [AbilityCost(pool: "mana", amount: 20)], "a single cost object is accepted")
        #expect(bolt.auras.first?.crowdControl == .slow && bolt.auras.first?.modifiers.first?.value == -50)
        #expect(bolt.problems().isEmpty, "\(bolt.problems())")
        let data = try bolt.fileData()
        #expect(try AbilityDefinition.decode(data) == bolt, "round trips")
        let text = String(decoding: data, as: UTF8.self)
        #expect(!text.contains("\"chance\"") && !text.contains("\"lockout\"") && !text.contains("\"perStack\""), "defaults are left out:\n\(text)")

        // Ranks override in order.
        #expect(bolt.atRank(2).effects[0].amount == 45)
        #expect(bolt.atRank(5).effects[0].amount == 45, "clamped to the highest rank")
        #expect(bolt.level(forRank: 2) == 10)
        // An unknown enum value fails with its key path.
        do {
            _ = try AbilityDefinition.decode(Data(#"{"targeting": {"type": "everywhere"}}"#.utf8))
            Issue.record("should not decode")
        } catch {
            #expect(AbilityDefinition.describe(error).hasPrefix("targeting.type"))
        }
    }

    @Test func problemsAreReported() throws {
        let bad = AbilityDefinition(cooldown: -1, charges: 0, castTime: 2, channel: 3, range: 5, minRange: 8,
                                    targeting: AbilityTargeting(type: .cone, angle: 400),
                                    effects: [AbilityEffect(type: .damage), AbilityEffect(type: .applyAura, aura: "missing"),
                                              AbilityEffect(type: .resource, amount: 5), AbilityEffect(type: .heal, amount: 5, formula: "1 +"),
                                              AbilityEffect(type: .triggerAbility, ability: "Spells/Self.ability"),
                                              AbilityEffect(type: .knockback, aura: "x")],
                                    auras: [AuraDefinition(id: "dot", duration: 4, period: 6, tick: [AbilityEffect(type: .teleport)])])
        let problems = bad.problems(exists: { _ in false }, path: "Spells/Self.ability").joined(separator: "\n")
        for expected in ["negative", "charges must be at least 1", "both castTime and channel", "minRange", "cone's angle",
                         "effect 1 (damage): no amount", "no aura 'missing'", "effect 3 (resource): no pool", "doesn't parse",
                         "triggers itself", "`aura` is ignored", "longer than the duration", "tick effects can be damage"] {
            #expect(problems.contains(expected), "missing '\(expected)' in:\n\(problems)")
        }
    }

    // MARK: Casting

    @Test func frostBoltCastsTravelsDamagesAndSlows() throws {
        let arena = Arena()
        let world = arena.world
        world.abilities.register(try frostBolt(), as: "Spells/FrostBolt.ability")
        let result = world.cast("Spells/FrostBolt.ability", by: arena.mage, target: arena.mob)
        #expect(result.succeeded && result.castTime == 1.5 && result.gcd == 1.5)
        #expect(world.castState(of: arena.mage)?.name == "Frost Bolt")
        #expect(world.globalCooldownRemaining(of: arena.mage) == 1.5, "the GCD starts with the cast")
        #expect(arena.mana(arena.mage) == 100, "cast-time abilities pay when they finish")
        #expect(world.cast("Spells/FrostBolt.ability", by: arena.mage, target: arena.mob).failure == .alreadyCasting)

        arena.run(1.0)
        let bar = try #require(world.castState(of: arena.mage))
        #expect(abs(bar.progress - 1.0 / 1.5) < 0.02, "cast bar at \(bar.progress)")
        arena.run(0.55)
        #expect(world.castState(of: arena.mage) == nil)
        #expect(arena.mana(arena.mage) == 80)
        #expect(arena.kinds().contains(.projectileLaunched))
        #expect(arena.health(arena.mob) == 200, "still flying")
        arena.run(0.6)   // 10 m at 20 m/s
        #expect(arena.health(arena.mob) == 165, "30 + 10 spell power × 0.5")
        let aura = try #require(world.auras(on: arena.mob).first)
        #expect(aura.name == "Chilled" && aura.crowdControl == .slow && aura.harmful)
        #expect(world.stat("moveSpeed", of: arena.mob) == 3.5, "the slow's modifier, with the aura as its source")
        #expect(world.movementMultiplier(of: arena.mob) == 0.5)
        #expect(world.get(Attributes.self, for: arena.mob)?.modifiers.first?.source.hasPrefix("aura:Spells/FrostBolt.ability#chilled") == true)
        let kinds = arena.kinds()
        #expect(kinds == [.castStart, .castSuccess, .projectileLaunched, .damage, .auraApplied], "\(kinds)")
        arena.run(8.1)
        #expect(world.auras(on: arena.mob).isEmpty)
        #expect(world.stat("moveSpeed", of: arena.mob) == 7, "the modifier went with the aura")
        #expect(arena.kinds().last == .auraExpired)
    }

    @Test func instantsCooldownsChargesAndGlobalCooldownCategories() throws {
        let arena = Arena()
        let world = arena.world
        world.abilities.register(AbilityDefinition(name: "Fire Blast", school: "fire", cost: [AbilityCost(amount: 10)], cooldown: 8, castTime: 0,
                                                   effects: [.damage(10)]), as: "blast")
        world.abilities.register(AbilityDefinition(name: "Shift", cooldown: 5, charges: 2, gcdCategory: "none", targeting: AbilityTargeting(type: .caster),
                                                   effects: [AbilityEffect(type: .teleport, distance: 3, to: .forward)]), as: "shift")
        world.abilities.register(AbilityDefinition(name: "Shout", gcdCategory: "shouts", gcd: 1, targeting: AbilityTargeting(type: .caster),
                                                   effects: [AbilityEffect(type: .resource, amount: 1, pool: "comboPoints")]), as: "shout")
        #expect(world.cast("blast", by: arena.mage, target: arena.mob).succeeded)
        #expect(arena.health(arena.mob) == 190 && arena.mana(arena.mage) == 90, "instants land and pay at once")
        #expect(world.cooldownRemaining("blast", of: arena.mage) == 8)
        #expect(world.cast("blast", by: arena.mage, target: arena.mob).failure == .onGlobalCooldown)
        // Other categories and off-GCD abilities aren't blocked.
        #expect(world.cast("shout", by: arena.mage).succeeded)
        #expect(world.cast("shout", by: arena.mage).failure == .onGlobalCooldown, "its own category")
        #expect(world.cast("shift", by: arena.mage).succeeded)
        #expect(world.cast("shift", by: arena.mage).succeeded, "two charges")
        #expect(world.cast("shift", by: arena.mage).failure == .noCharges)
        #expect(world.get(Transform.self, for: arena.mage)?.position.z == 6, "teleported 3 m forward twice")
        #expect(world.charges(of: "shift", for: arena.mage) == (0, 2))
        arena.run(1.6)
        #expect(world.cast("blast", by: arena.mage, target: arena.mob).failure == .onCooldown)
        arena.run(3.5)
        #expect(world.charges(of: "shift", for: arena.mage) == (1, 2), "one charge back after 5 s")
        arena.run(5)
        #expect(world.charges(of: "shift", for: arena.mage) == (2, 2), "the second recharges after it")
        #expect(world.cast("blast", by: arena.mage, target: arena.mob).succeeded)
        // Not enough mana, out of range, wrong target.
        world.modifyAttributes(arena.mage) { $0.pools[0].current = 5 }
        arena.run(10)
        #expect(world.cast("blast", by: arena.mage, target: arena.mob).failure == .notEnoughResource)
        world.modifyAttributes(arena.mage) { $0.pools[0].current = 100 }
        world.modify(Transform.self, for: arena.mob) { $0.position.z = 60 }
        #expect(world.cast("blast", by: arena.mage, target: arena.mob).failure == .outOfRange)
        #expect(world.cast("blast", by: arena.mage, target: arena.mage).failure == .invalidTarget)
        #expect(world.cast("blast", by: arena.mage).failure == .noTarget)
        #expect(world.cast("nope", by: arena.mage).failure == .unknownAbility)
        // A spellbook limits what it may cast.
        world.modify(Caster.self, for: arena.mage) { $0.abilities = [KnownAbility("shout")] }
        #expect(world.cast("blast", by: arena.mage, target: arena.mob).failure == .notKnown)
    }

    @Test func pushbackMovementAndInterruptsWithSchoolLockout() throws {
        let arena = Arena()
        let world = arena.world
        world.abilities.register(try frostBolt(), as: "bolt")
        world.abilities.register(AbilityDefinition(name: "Fire Blast", school: "fire", effects: [.damage(5)]), as: "fireBlast")
        world.abilities.register(AbilityDefinition(name: "Counterspell", school: "arcane", gcdCategory: "none", range: 40,
                                                   effects: [AbilityEffect(type: .interrupt, lockout: 4)]), as: "counterspell")
        // Pushback: a hit takes 0.5 s back, at most twice.
        world.cast("bolt", by: arena.mage, target: arena.mob)
        arena.run(1.0)
        world.applyDamage(5, to: arena.mage, from: arena.mob)
        arena.run(1.0 / 60)
        let pushed = try #require(world.castState(of: arena.mage))
        #expect(abs(pushed.elapsed - (1.0 + 2.0 / 60 - 0.5)) < 0.02 && pushed.pushbacks == 1, "\(pushed.elapsed)")
        for _ in 0..<3 {
            world.applyDamage(1, to: arena.mage, from: arena.mob)
            arena.run(1.0 / 60)
        }
        #expect(world.castState(of: arena.mage)?.pushbacks == 2)

        // Moving cancels it.
        world.modify(Transform.self, for: arena.mage) { $0.position.x += 0.5 }
        arena.run(1.0 / 60)
        #expect(world.castState(of: arena.mage) == nil)
        #expect(arena.log.last?.kind == .castCancelled && arena.log.last?.reason == "moved")
        #expect(arena.mana(arena.mage) == 100, "nothing paid")

        // The mob interrupts the next one: frost is locked out, fire isn't.
        arena.run(2)
        #expect(world.cast("bolt", by: arena.mage, target: arena.mob).succeeded)
        arena.run(0.5)
        #expect(world.cast("counterspell", by: arena.mob, target: arena.mage).succeeded)
        #expect(world.castState(of: arena.mage) == nil)
        #expect(arena.log.contains { $0.kind == .castInterrupted && $0.source == arena.mage && $0.school == "frost" })
        #expect(arena.log.contains { $0.kind == .interrupt && $0.source == arena.mob && $0.target == arena.mage })
        arena.run(1.5)
        #expect(world.cast("bolt", by: arena.mage, target: arena.mob).failure == .lockedOut)
        #expect(world.cast("fireBlast", by: arena.mage, target: arena.mob).succeeded)
        arena.run(2.6)
        #expect(world.lockoutRemaining(of: arena.mage, school: "frost") == 0)
        #expect(world.cast("bolt", by: arena.mage, target: arena.mob).succeeded)
        // A cast that can't be interrupted shrugs it off.
        world.cancelCast(of: arena.mage)
        world.abilities.register(AbilityDefinition(name: "Steady", school: "nature", castTime: 2, interruptible: false, effects: [.damage(1)]), as: "steady")
        arena.run(2)
        #expect(world.cast("steady", by: arena.mage, target: arena.mob).succeeded)
        #expect(world.cast("counterspell", by: arena.mob, target: arena.mage).succeeded)
        #expect(world.castState(of: arena.mage)?.name == "Steady")
    }

    @Test func channelsTickAndLoseTimeToPushback() throws {
        let arena = Arena()
        let world = arena.world
        world.abilities.register(AbilityDefinition(name: "Arcane Missiles", school: "arcane", cost: [AbilityCost(amount: 30)], channel: 3, ticks: 5,
                                                   pushback: 0.6, effects: [.damage(6)]), as: "missiles")
        #expect(world.cast("missiles", by: arena.mage, target: arena.mob).succeeded)
        #expect(arena.mana(arena.mage) == 70, "channels pay up front")
        arena.run(1.25)
        #expect(arena.health(arena.mob) == 188, "two ticks by 1.25 s (every 0.6 s)")
        world.applyDamage(1, to: arena.mage, from: arena.mob)   // takes 0.6 s off the channel
        arena.run(3)
        #expect(world.castState(of: arena.mage) == nil)
        #expect(arena.log.filter { $0.kind == .channelTick }.count == 5, "the pushback skipped ahead, but every tick lands")
        #expect(arena.health(arena.mob) == 170)
        #expect(arena.log.last { $0.kind == .castSuccess }?.ability == "missiles")
    }

    // MARK: Auras

    @Test func aurasStackRefreshTickAndDispel() throws {
        let arena = Arena()
        let world = arena.world
        let other = world.spawn(Transform(), Name("Warlock"), Health(max: 100, team: "players"))
        world.abilities.register(AbilityDefinition(name: "Corruption", school: "shadow", effects: [.applyAura("dot")],
                                                   auras: [AuraDefinition(id: "dot", name: "Corruption", duration: 6, period: 2,
                                                                          tick: [.damage(4)], dispelType: "magic", maxStacks: 3)]), as: "corruption")
        world.abilities.register(AbilityDefinition(name: "Sunder", effects: [.applyAura("sunder")],
                                                   auras: [AuraDefinition(id: "sunder", duration: 10, maxStacks: 3, refresh: .duration, stacking: .shared,
                                                                          modifiers: [AuraModifier(stat: "armor", value: -5)])]), as: "sunder")
        world.abilities.register(AbilityDefinition(name: "Cleanse", gcdCategory: "none", targeting: AbilityTargeting(type: .friendlyUnit),
                                                   effects: [AbilityEffect(type: .dispel, dispelType: "magic")]), as: "cleanse")
        world.abilities.register(AbilityDefinition(name: "Mark", gcdCategory: "none",
                                                   effects: [.applyAura("mark")],
                                                   auras: [AuraDefinition(id: "mark", duration: 10, refresh: .pandemic)]), as: "mark")

        world.modify(Attributes.self, for: arena.mob) { $0.stats.append(StatDefinition(name: "armor", base: 50)) }
        world.refreshAttributes(arena.mob, force: true)
        // Per caster: two copies tick on their own.
        #expect(world.cast("corruption", by: arena.mage, target: arena.mob).succeeded)
        world.applyAura("corruption#dot", from: other, to: arena.mob)
        #expect(world.auras(on: arena.mob).count == 2)
        arena.run(2.01)
        #expect(arena.health(arena.mob) == 192, "both ticked once")
        // Reapplying stacks (×2) and refreshes; ticks scale with stacks.
        world.applyAura("corruption#dot", from: arena.mage, to: arena.mob)
        let stacked = try #require(world.auras(on: arena.mob).first { $0.caster == arena.mage })
        #expect(stacked.stacks == 2 && abs(stacked.remaining - 6) < 0.01)
        arena.run(2.0)
        #expect(arena.health(arena.mob) == 180, "8 from two stacks + 4")
        #expect(arena.log.contains { $0.kind == .periodicDamage && $0.auraName == "Corruption" && $0.stacks == 2 })

        // Shared: one copy whoever casts it; modifiers scale with stacks.
        world.cast("sunder", by: arena.mage, target: arena.mob)
        arena.run(2)
        world.applyAura("sunder#sunder", from: other, to: arena.mob)
        let sunders = world.auras(on: arena.mob).filter { $0.name == "sunder" }
        #expect(sunders.count == 1 && sunders.first?.stacks == 2)
        #expect(world.stat("armor", of: arena.mob) == 40)

        // Pandemic: up to 130% of the duration.
        world.cast("mark", by: arena.mage, target: arena.mob)
        arena.run(5)
        world.cast("mark", by: arena.mage, target: arena.mob)
        #expect(abs((world.auras(on: arena.mob).first { $0.name == "mark" }?.remaining ?? 0) - 13) < 0.05)

        // Dispel: a friend's debuff goes; the dispel only takes dispellable ones of its type.
        world.applyAura("corruption#dot", from: arena.mob, to: arena.mage)
        #expect(world.auras(on: arena.mage).count == 1)
        #expect(world.cast("cleanse", by: arena.mage).succeeded)
        #expect(world.auras(on: arena.mage).isEmpty)
        #expect(arena.log.contains { $0.kind == .auraDispelled } && arena.log.contains { $0.kind == .dispel })
    }

    @Test func crowdControlHasDiminishingReturnsOnPlayers() throws {
        let arena = Arena(player: true)
        let world = arena.world
        world.abilities.register(AbilityDefinition(name: "Hammer", gcdCategory: "none", effects: [.applyAura("stun")],
                                                   auras: [AuraDefinition(id: "stun", duration: 4, crowdControl: .stun)]), as: "hammer")
        world.abilities.register(AbilityDefinition(name: "Frost Nova", gcdCategory: "none", effects: [.applyAura("root")],
                                                   auras: [AuraDefinition(id: "root", duration: 4, crowdControl: .root)]), as: "nova")
        func stunDuration() -> Float? {
            world.cast("hammer", by: arena.mage, target: arena.mob)
            return world.auras(on: arena.mob).first { $0.crowdControl == .stun }?.duration
        }
        #expect(stunDuration() == 4)
        #expect(world.crowdControl(on: arena.mob) == [.stun] && world.movementMultiplier(of: arena.mob) == 0)
        #expect(world.cast("hammer", by: arena.mob, target: arena.mage).failure == .stunned)
        arena.run(4.1)
        #expect(stunDuration() == 2, "half")
        arena.run(2.1)
        #expect(stunDuration() == 1, "a quarter")
        arena.run(1.1)
        #expect(stunDuration() == nil, "immune")
        #expect(arena.log.last?.kind == .auraImmune && arena.log.last?.reason == "stun")
        // Categories are separate.
        world.cast("nova", by: arena.mage, target: arena.mob)
        #expect(world.auras(on: arena.mob).first?.duration == 4)
        // 18 s after the last stun ended the window resets.
        arena.run(17.5)
        #expect(world.diminishingReturns(.stun, on: arena.mob).applications == 3)
        arena.run(1)
        #expect(stunDuration() == 4)

        // Mobs (not players) have no diminishing returns.
        let mob2 = world.spawn(Transform(position: Vec3(0, 0, 5)), Health(max: 50, team: "mobs"))
        for _ in 0..<4 {
            world.cast("hammer", by: arena.mage, target: mob2)
            #expect(world.auras(on: mob2).first?.duration == 4)
            arena.run(4.1)
        }
        // A stun stops a cast; fear breaks on damage.
        world.abilities.register(AbilityDefinition(name: "Fear", gcdCategory: "none", effects: [.applyAura("fear")],
                                                   auras: [AuraDefinition(id: "fear", duration: 8, crowdControl: .fear)]), as: "fear")
        world.cast("fear", by: arena.mage, target: mob2)
        #expect(world.crowdControl(on: mob2) == [.fear])
        world.applyDamage(1, to: mob2, from: arena.mage)
        arena.run(1.0 / 60)
        #expect(world.crowdControl(on: mob2).isEmpty)
    }

    // MARK: Requirements and effects

    @Test func requirementsGateCasting() throws {
        let arena = Arena()
        let world = arena.world
        world.abilities.register(AbilityDefinition(name: "Eviscerate", gcdCategory: "none", range: 5,
                                                   requirements: [AbilityRequirement(pool: "comboPoints", min: 3, message: "Needs 3 combo points")],
                                                   effects: [AbilityEffect(type: .damage, amount: 0, formula: "comboPoints * 10"),
                                                             AbilityEffect(type: .resource, amount: -5, on: .caster, pool: "comboPoints")]), as: "evis")
        world.abilities.register(AbilityDefinition(name: "Backstab", gcdCategory: "none", range: 5, requirements: [AbilityRequirement(behindTarget: true)],
                                                   effects: [.damage(20)]), as: "backstab")
        world.abilities.register(AbilityDefinition(name: "Maul", gcdCategory: "none", range: 5, requirements: [AbilityRequirement(form: "bear")],
                                                   effects: [.damage(5)]), as: "maul")
        world.abilities.register(AbilityDefinition(name: "Execute", gcdCategory: "none", range: 5, requirements: [AbilityRequirement(targetHealthBelow: 20)],
                                                   effects: [.damage(500)]), as: "execute")
        world.abilities.register(AbilityDefinition(name: "Conflagrate", gcdCategory: "none", range: 5,
                                                   requirements: [AbilityRequirement(aura: "Spells/Immolate.aura", on: .target)], effects: [.damage(5)]), as: "conflag")
        world.abilities.register(AuraDefinition(name: "Immolate", duration: 10), as: "Spells/Immolate.aura")
        world.modify(Transform.self, for: arena.mob) { $0.position = Vec3(0, 0, 2) }   // facing +Z, away from the mage at the origin
        let failure = world.castFailure("evis", by: arena.mage, target: arena.mob)
        #expect(failure?.0 == .requirementNotMet && failure?.1 == "Needs 3 combo points")
        world.modifyAttributes(arena.mage) { $0.pools[1].current = 4 }
        #expect(world.cast("evis", by: arena.mage, target: arena.mob).succeeded)
        #expect(arena.health(arena.mob) == 160 && world.get(Attributes.self, for: arena.mage)?.pool("comboPoints")?.current == 0,
                "4 combo points × 10 (formulas read pools too), then they are spent")
        #expect(world.cast("backstab", by: arena.mage, target: arena.mob).succeeded, "the mob faces away")
        world.modify(Transform.self, for: arena.mob) { $0.rotation = Quat(angle: .pi, axis: Vec3(0, 1, 0)) }
        #expect(world.castFailure("backstab", by: arena.mage, target: arena.mob)?.0 == .requirementNotMet)
        #expect(world.castFailure("maul", by: arena.mage, target: arena.mob)?.0 == .requirementNotMet)
        world.modify(Caster.self, for: arena.mage) { $0.form = "bear" }
        #expect(world.cast("maul", by: arena.mage, target: arena.mob).succeeded)
        #expect(world.castFailure("execute", by: arena.mage, target: arena.mob)?.0 == .requirementNotMet)
        world.modify(Health.self, for: arena.mob) { $0.current = 30 }
        #expect(world.cast("execute", by: arena.mage, target: arena.mob).succeeded)
        #expect(arena.log.contains { $0.kind == .death && $0.target == arena.mob })
        #expect(world.cast("maul", by: arena.mage, target: arena.mob).failure == .targetDead)
        let mob2 = world.spawn(Transform(position: Vec3(0, 0, 2)), Health(max: 50, team: "mobs"))
        #expect(world.castFailure("conflag", by: arena.mage, target: mob2)?.0 == .requirementNotMet)
        world.applyAura("Spells/Immolate.aura", from: arena.mage, to: mob2)
        #expect(world.cast("conflag", by: arena.mage, target: mob2).succeeded)
    }

    @Test func areaShapesHealsKnockbackTauntTriggerAndLog() throws {
        let arena = Arena()
        let world = arena.world
        // A pack: two in front within 5 m, one behind, one far.
        let a = world.spawn(Transform(position: Vec3(1, 0, 3)), Health(max: 100, team: "mobs"))
        let b = world.spawn(Transform(position: Vec3(-1, 0, 4)), Health(max: 100, team: "mobs"))
        let behind = world.spawn(Transform(position: Vec3(0, 0, -3)), Health(max: 100, team: "mobs"))
        let ally = world.spawn(Transform(position: Vec3(0.5, 0, 1)), Health(max: 100, current: 50, team: "players"))
        world.abilities.register(AbilityDefinition(name: "Cone of Cold", school: "frost", gcdCategory: "none", range: 6,
                                                   targeting: AbilityTargeting(type: .cone, angle: 90), effects: [.damage(10)]), as: "cone")
        world.abilities.register(AbilityDefinition(name: "Blizzard", school: "frost", gcdCategory: "none", targeting: AbilityTargeting(type: .ground, radius: 2),
                                                   effects: [.damage(5)]), as: "blizzard")
        world.abilities.register(AbilityDefinition(name: "Beam", gcdCategory: "none", range: 20, targeting: AbilityTargeting(type: .line, width: 1),
                                                   effects: [.damage(1)]), as: "beam")
        world.abilities.register(AbilityDefinition(name: "Healing Rain", gcdCategory: "none", targeting: AbilityTargeting(type: .ground, radius: 3, affects: .allies),
                                                   effects: [.heal(20)]), as: "rain")
        world.abilities.register(AbilityDefinition(name: "Blast Wave", gcdCategory: "none", targeting: AbilityTargeting(type: .caster),
                                                   effects: [AbilityEffect(type: .triggerAbility, ability: "wave")]), as: "blastwave")
        world.abilities.register(AbilityDefinition(name: "Wave", gcdCategory: "none", range: 4.5, targeting: AbilityTargeting(type: .cone, angle: 360),
                                                   effects: [AbilityEffect(type: .knockback, distance: 2)]), as: "wave")
        world.abilities.register(AbilityDefinition(name: "Taunt", gcdCategory: "none", effects: [AbilityEffect(type: .taunt, duration: 3)]), as: "taunt")

        world.cast("cone", by: arena.mage)   // faces +Z
        #expect(world.get(Health.self, for: a)?.current == 90 && world.get(Health.self, for: b)?.current == 90)
        #expect(world.get(Health.self, for: behind)?.current == 100 && arena.health(arena.mob) == 200, "behind and too far")
        #expect(world.get(Health.self, for: ally)?.current == 50, "friends are spared")
        world.cast("blizzard", by: arena.mage, aim: Vec3(0, 0, 3.5))
        #expect(world.get(Health.self, for: a)?.current == 85 && world.get(Health.self, for: b)?.current == 85)
        world.cast("beam", by: arena.mage, aim: Vec3(0, 0, 10))
        #expect(arena.health(arena.mob) == 199 && world.get(Health.self, for: a)?.current == 85, "only the mob is on the line")
        world.cast("rain", by: arena.mage, aim: Vec3(0, 0, 1))
        #expect(world.get(Health.self, for: ally)?.current == 70 && arena.health(arena.mage) == 100)
        #expect(arena.log.contains { $0.kind == .heal && $0.target == arena.mage && $0.overflow == 20 }, "overhealing is logged")
        world.cast("blastwave", by: arena.mage)
        #expect(abs(length(world.get(Transform.self, for: behind)!.position) - 5) < 0.01, "knocked back 2 m")
        #expect(arena.log.contains { $0.kind == .triggered && $0.ability == "wave" })
        world.cast("taunt", by: arena.mage, target: arena.mob)
        #expect(world.tauntedBy(arena.mob) == arena.mage)
        arena.run(3.1)
        #expect(world.tauntedBy(arena.mob) == nil)
        // Every effect wrote a line, with a source and a target.
        for kind: CombatLogKind in [.damage, .heal, .knockback, .taunt, .triggered] {
            #expect(arena.log.contains { $0.kind == kind && $0.source == arena.mage && $0.target != nil }, "\(kind)")
        }
    }

    @Test func summonedPetFollowsAndAttacksTheOwnersTarget() throws {
        let arena = Arena(mobDistance: 12)
        let world = arena.world
        world.abilities.register(AbilityDefinition(name: "Summon Water Elemental", school: "frost", targeting: AbilityTargeting(type: .caster),
                                                   effects: [AbilityEffect(type: .summon, duration: 20,
                                                                           pet: PetSettings(attackRange: 2, speed: 5, attackDamage: 7, attackInterval: 1))]),
                                   as: "summon")
        world.abilities.register(AbilityDefinition(name: "Fire Blast", school: "fire", gcdCategory: "none", effects: [.damage(1)]), as: "blast")
        #expect(world.cast("summon", by: arena.mage).succeeded)
        let pet = try #require(world.pets(of: arena.mage).first)
        #expect(world.get(Health.self, for: pet)?.team == "players")
        #expect(!world.isHostile(pet, arena.mage))
        // Follows: the mage walks off.
        world.modify(Transform.self, for: arena.mage) { $0.position = Vec3(-10, 0, 0) }
        arena.run(3)
        let followed = length(world.get(Transform.self, for: pet)!.position - Vec3(-10, 0, 0))
        #expect(followed <= 2.2, "within follow distance: \(followed)")
        // Attacks the mage's target once the mage attacks it.
        world.cast("blast", by: arena.mage, target: arena.mob)
        #expect(world.abilityTarget(of: arena.mage) == arena.mob && world.petTarget(pet) == arena.mob)
        arena.run(5)
        let distance = length(world.get(Transform.self, for: pet)!.position - Vec3(0, 0, 12))
        #expect(distance <= 2.05, "walked to the mob: \(distance)")
        let bites = arena.log.filter { $0.kind == .damage && $0.source == pet && $0.target == arena.mob }
        #expect(bites.count >= 2, "\(bites.count) attacks")
        // It disappears when its time is up.
        arena.run(13)
        #expect(!world.isAlive(pet))
        #expect(arena.log.last { $0.kind == .unsummon }?.reason == "expired")
    }

    @Test func abilitiesFromProjectFiles() throws {
        let root = FileManager.default.temporaryDirectory.appendingPathComponent("abilities-\(UUID().uuidString)")
        defer { try? FileManager.default.removeItem(at: root) }
        let project = try Project.create(at: root, name: "Abilities")
        let database = AssetDatabase(project: project)
        database.scan()
        let chill = AuraDefinition(name: "Deep Chill", duration: 5, crowdControl: .root)
        let auraID = try database.createAura(chill, at: "Spells/DeepChill.aura")
        var bolt = try frostBolt()
        bolt.effects.append(.applyAura("Spells/DeepChill.aura"))
        bolt.effects.append(AbilityEffect(type: .summon, prefab: "Prefabs/Missing.prefab"))
        let id = try database.createAbility(bolt, at: "Spells/FrostBolt.ability")
        #expect(database.isAbility(id) && database.isAura(auraID))
        #expect(database.abilityContents(of: id)?.name == "Frost Bolt")
        #expect(database.abilityProblems(bolt).contains { $0.contains("Prefabs/Missing.prefab") })

        let world = World()
        world.useAbilities(from: { database })
        let mage = world.spawn(Transform(), Health(), Attributes(pools: [ResourcePool(name: "mana", current: 100, max: 100)]))
        let mob = world.spawn(Transform(position: Vec3(0, 0, 5)), Health(max: 200, team: "mobs"))
        let cast = world.cast("Spells/FrostBolt.ability", by: mage, target: mob, rank: 1)
        #expect(cast.succeeded, "\(cast.message)")
        for _ in 0..<120 { world.updateAbilities(dt: 1.0 / 60) }
        #expect(world.auras(on: mob).map(\.name).sorted() == ["Chilled", "Deep Chill"])
        #expect(world.crowdControl(on: mob) == [.root, .slow])
        // Edits hot-reload.
        bolt.castTime = 0
        try database.writeAbilityFile(bolt.fileData(), to: id)
        #expect(world.abilities.ability("Spells/FrostBolt.ability")?.castTime == 0)
    }
}
