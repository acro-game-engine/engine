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

/// A small MMO fight for showing and measuring the HUD (the `mmohud` demo scene, tests): a
/// mage ("Doug") in a party of five fighting an ogre that targets him, with abilities, auras,
/// items, a loot group and `mobs` more units spread in front of the camera for nameplates.
/// Everything is registered in code (no project files).
@MainActor
public final class MMOHUDShowcase {
    public let world: World
    public let player: Entity
    public let ogre: Entity
    public let camera: Entity
    public private(set) var party: [Entity] = []
    public private(set) var mobs: [Entity] = []

    /// The ability keys on the player's bar.
    public static let abilities = ["frostBolt", "fireBlast", "frostNova", "counterspell", "blink", "arcaneMissiles", "iceBlock", "renew"]

    /// Makes the world with `mobs` extra units (nameplates) spread over a field in front of the camera.
    public init(world: World = World(), mobs count: Int = 20, systems: Bool = true) {
        self.world = world
        GameplayComponents.register()
        Self.registerContent(world)
        if systems {
            world.addSystem("attributes") { $0.updateAttributes() }
            world.addSystem("targeting") { $0.updateTargeting() }
            world.addSystem("abilities") { $0.updateAbilities() }
            world.addSystem("items") { $0.updateItems() }
            world.addSystem("loot") { $0.updateLoot() }
        }
        camera = world.spawn(Transform.looking(from: Vec3(0, 9, -12), at: Vec3(0, 0, 12)),
                             Camera(fovY: .pi / 3.2, near: 0.3, far: 300, clearColor: Vec4(0.46, 0.56, 0.68, 1)))
        player = world.spawn(Transform(), Name("Doug"), Health(max: 1040, team: "players"),
                             Caster(abilities: Self.abilities.map { KnownAbility($0) }, player: true),
                             Attributes(stats: [StatDefinition(name: "level", base: 12), StatDefinition(name: "spellPower", base: 48),
                                                StatDefinition(name: "intellect", base: 31), StatDefinition(name: "stamina", base: 18),
                                                StatDefinition(name: "strength", base: 9), StatDefinition(name: "critChance", base: 6.2)],
                                        pools: [ResourcePool(name: "mana", current: 640, max: 900)]),
                             Inventory(owner: "doug", characterClass: "mage", money: 123_456), Target(),
                             MeshRenderer(mesh: .cube, material: MaterialHandle("unit"), tint: Vec3(0.3, 0.45, 0.9)))
        world.modify(Health.self, for: player) { $0.current = 812 }
        party = [player]
        let members: [(String, String, Float, Float, String, Float)] = [("Brann", "brann", 1310, 1600, "rage", 40), ("Ilsa", "ilsa", 380, 820, "mana", 700),
                                                                       ("Tobin", "tobin", 0, 900, "energy", 0), ("Mara", "mara", 905, 950, "mana", 300)]
        for (k, member) in members.enumerated() {
            let entity = world.spawn(Transform(position: Vec3(Float(k) * 1.6 - 3.2, 0, -2.5)), Name(member.0), Health(max: member.3, team: "players"),
                                     Attributes(stats: [StatDefinition(name: "level", base: k == 1 ? 11 : 12)],
                                                pools: [ResourcePool(name: member.4, current: member.5, max: member.4 == "mana" ? 820 : 100)]),
                                     Inventory(owner: member.1), Target(),
                                     MeshRenderer(mesh: .cube, material: MaterialHandle("unit"), tint: Vec3(0.35, 0.6, 0.4)))
            world.modify(Health.self, for: entity) {
                $0.current = member.2
                $0.dead = member.2 <= 0
            }
            party.append(entity)
        }
        world.setLootGroup(LootGroup(id: "party", members: ["doug"] + members.map(\.1)))
        ogre = world.spawn(Transform(position: Vec3(0.5, 0, 8), scale: Vec3(1.6, 2.2, 1.6)), Name("Ogre Brute"), Health(max: 5000, team: "mobs"),
                           Threat(), Target(), Attributes(stats: [StatDefinition(name: "level", base: 13)]),
                           MeshRenderer(mesh: .cube, material: MaterialHandle("unit"), tint: Vec3(0.75, 0.3, 0.2)))
        world.modify(Health.self, for: ogre) { $0.current = 3100 }
        // A field of mobs for nameplates: rows across the view, farther back each row.
        for k in 0..<count {
            let row = k / 10, column = k % 10
            let x = (Float(column) - 4.5) * 4.2 + (row % 2 == 0 ? 0 : 2.1)
            let z = 17 + Float(row) * 7
            let entity = world.spawn(Transform(position: Vec3(x, 0, z)), Name(k % 3 == 0 ? "Kobold Miner" : k % 3 == 1 ? "Forest Wolf" : "Bandit"),
                                     Health(max: 400, team: "mobs"), Attributes(stats: [StatDefinition(name: "level", base: Float(8 + k % 5))]),
                                     MeshRenderer(mesh: .cube, material: MaterialHandle("unit"), tint: Vec3(0.55, 0.4, 0.3)))
            world.modify(Health.self, for: entity) { $0.current = 400 - Float((k * 53) % 300) }
            mobs.append(entity)
        }
        _ = world.grantItems([ItemGrant("copperSword"), ItemGrant("apprenticeRobe"), ItemGrant("greatAxe"), ItemGrant("signetRing"),
                              ItemGrant("healingPotion", count: 4), ItemGrant("linenCloth", count: 12), ItemGrant("wolfPelt", count: 3)], to: player)
        world.updateAttributes()  // the level the sword needs
        for item in ["copperSword", "apprenticeRobe"] {
            if let slot = world.get(Inventory.self, for: player)?.containers.first?.slots.firstIndex(where: { $0?.item == item }) {
                let result = world.equipItem(from: .bag(0, slot), in: player)
                if let failure = result.failure { print("MMOHUDShowcase: can't equip \(item): \(failure) \(result.message)") }
            }
        }
        world.propagateTransforms()
    }

    /// Starts the fight: the ogre targets the player and starts Ground Slam, the player
    /// targets the ogre, Fire Blast lands (an 8 s cooldown), auras go on both sides, then Frost
    /// Bolt starts casting.
    public func engage() {
        _ = world.setTarget(ogre, for: player)
        _ = world.setTarget(player, for: ogre)
        _ = world.addThreat(400, from: party[1], on: ogre)
        _ = world.addThreat(900, from: player, on: ogre)
        for name in ["arcaneIntellect", "frostArmor"] { _ = world.applyAura(name, from: player, to: player) }
        _ = world.applyAura("renew#renewHot", from: party[2], to: player)
        _ = world.applyAura("weakened", from: ogre, to: player)
        _ = world.applyAura("corruption", from: player, to: ogre)
        _ = world.applyAura("chilled", from: player, to: ogre, stacks: 2)
        _ = world.applyAura("weakened", from: ogre, to: party[2])
        _ = world.cast("fireBlast", by: player, target: ogre)
        _ = world.cast("groundSlam", by: ogre, target: player)
        for (k, mob) in mobs.enumerated() where k % 7 == 3 { _ = world.cast("groundSlam", by: mob, target: party[1]) }
        for id in ["wolfCull", "peltsForIlsa", "ogreBounty"] { _ = world.acceptQuest(id, by: player) }
    }

    /// Starts Frost Bolt on the ogre (after the global cooldown).
    @discardableResult
    public func castFrostBolt() -> CastResult { world.cast("frostBolt", by: player, target: ogre) }

    /// The abilities, auras and items, registered in code.
    public static func registerContent(_ world: World) {
        let a = world.abilities
        a.register(AbilityDefinition(name: "Frost Bolt", description: "Slows the target.", school: "frost", cost: [AbilityCost(amount: 20)],
                                     castTime: 1.5, range: 40,
                                     effects: [.damage(30, formula: "amount + spellPower * 0.8"), AbilityEffect(type: .applyAura, aura: "chilled")]),
                   as: "frostBolt")
        a.register(AbilityDefinition(name: "Fire Blast", school: "fire", cost: [AbilityCost(amount: 40)], cooldown: 8, range: 40,
                                     effects: [.damage(60, formula: "amount + spellPower * 0.4")]), as: "fireBlast")
        a.register(AbilityDefinition(name: "Frost Nova", school: "frost", cost: [AbilityCost(amount: 55)], cooldown: 25,
                                     targeting: AbilityTargeting(type: .caster), effects: []), as: "frostNova")
        a.register(AbilityDefinition(name: "Counterspell", school: "arcane", cost: [AbilityCost(amount: 30)], cooldown: 24, gcdCategory: "none", range: 30,
                                     effects: [AbilityEffect(type: .interrupt, lockout: 4)]), as: "counterspell")
        a.register(AbilityDefinition(name: "Blink", school: "arcane", cooldown: 15, charges: 2, targeting: AbilityTargeting(type: .caster),
                                     effects: [AbilityEffect(type: .teleport, distance: 0.01, to: .forward)]), as: "blink")
        a.register(AbilityDefinition(name: "Arcane Missiles", school: "arcane", cost: [AbilityCost(amount: 85)], channel: 3, ticks: 3, range: 60,
                                     effects: [.damage(20, formula: "amount + spellPower * 0.3")]), as: "arcaneMissiles")
        a.register(AbilityDefinition(name: "Ice Block", school: "frost", cooldown: 300, targeting: AbilityTargeting(type: .caster), effects: []),
                   as: "iceBlock")
        a.register(AbilityDefinition(name: "Renew", school: "holy", cost: [AbilityCost(amount: 30)], targeting: AbilityTargeting(type: .friendlyUnit),
                                     effects: [AbilityEffect(type: .applyAura, aura: "renewHot")],
                                     auras: [AuraDefinition(id: "renewHot", name: "Renew", duration: 15, period: 3, tick: [.heal(18)], harmful: false,
                                                            dispelType: "magic")]),
                   as: "renew")
        a.register(AbilityDefinition(name: "Ground Slam", school: "physical", castTime: 2.5, range: 60, effects: [.damage(80)]), as: "groundSlam")
        a.register(AbilityDefinition(name: "Healing Potion", gcdCategory: "potion", targeting: AbilityTargeting(type: .caster), effects: [.heal(250)]),
                   as: "potion")
        a.register(AuraDefinition(id: "chilled", name: "Chilled", duration: 8, harmful: true, dispelType: "magic", maxStacks: 3,
                                  modifiers: [AuraModifier(stat: "moveSpeed", kind: .percent, value: -15)], crowdControl: .slow), as: "chilled")
        a.register(AuraDefinition(id: "corruption", name: "Corruption", duration: 18, period: 1, tick: [.damage(12)], harmful: true, dispelType: "magic"),
                   as: "corruption")
        a.register(AuraDefinition(id: "weakened", name: "Weakened", duration: 12, harmful: true, dispelType: "curse",
                                  modifiers: [AuraModifier(stat: "strength", kind: .add, value: -4)]), as: "weakened")
        a.register(AuraDefinition(id: "arcaneIntellect", name: "Arcane Intellect", duration: 1800, harmful: false,
                                  modifiers: [AuraModifier(stat: "intellect", kind: .add, value: 7)]), as: "arcaneIntellect")
        a.register(AuraDefinition(id: "frostArmor", name: "Frost Armor", duration: 1800, harmful: false,
                                  modifiers: [AuraModifier(stat: "armor", kind: .add, value: 90)]), as: "frostArmor")
        world.quests.register([
            QuestDefinition(id: "wolfCull", title: "Wolf Cull", description: "Thin the pack before it reaches the farms.",
                            objectives: [QuestObjective(type: .kill, text: "Forest wolves slain", target: "Forest Wolf", count: 5)]),
            QuestDefinition(id: "peltsForIlsa", title: "Pelts for Ilsa", description: "Ilsa needs pelts for the winter.",
                            objectives: [QuestObjective(type: .collect, text: "Ragged wolf pelt", item: "wolfPelt", count: 4)]),
            QuestDefinition(id: "ogreBounty", title: "Bounty: Ogre Brute", description: "The brute has raided the mine twice.",
                            objectives: [QuestObjective(type: .kill, text: "Ogre Brute slain", target: "Ogre Brute", count: 1)]),
        ])
        world.items.register([
            ItemDefinition(id: "copperSword", name: "Copper Sword", quality: .uncommon, slot: .mainHand, stats: [ItemStat("strength", 5), ItemStat("stamina", 2)],
                           bind: .equip, durability: 40, sellPrice: 120, level: 5),
            ItemDefinition(id: "greatAxe", name: "Great Axe of the Ogre", description: "Still warm.", quality: .epic, slot: .twoHand,
                           stats: [ItemStat("strength", 18), ItemStat("stamina", 12), ItemStat("critChance", 2, kind: .percent)], bind: .pickup,
                           durability: 100, sellPrice: 4_210, level: 10, classes: ["warrior", "paladin"]),
            ItemDefinition(id: "signetRing", name: "Signet of the Magus", quality: .rare, slot: .finger,
                           stats: [ItemStat("intellect", 6), ItemStat("spellPower", 9)], bind: .equip, sellPrice: 860, level: 10),
            ItemDefinition(id: "apprenticeRobe", name: "Apprentice Robe", slot: .chest, stats: [ItemStat("intellect", 3)], sellPrice: 35),
            ItemDefinition(id: "healingPotion", name: "Healing Potion", stackSize: 20, useAbility: "potion", sellPrice: 25),
            ItemDefinition(id: "linenCloth", name: "Linen Cloth", stackSize: 20, sellPrice: 2),
            ItemDefinition(id: "wolfPelt", name: "Ragged Wolf Pelt", quality: .poor, stackSize: 10, sellPrice: 6),
        ])
    }
}
