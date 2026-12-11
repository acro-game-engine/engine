#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene
import EngineGameplay
import EngineAssets
import EngineViewport
import EngineGraphics
import EngineBackends
import EngineText
import EnginePhysics
import EngineAudio
import EngineUI
import EngineRendering
import EngineNet

/// Sample equipment for appearance-built characters (ACRO_NEEDS 31): three armor sets (plate,
/// leather, a mage's robe) with helmets that hide hair, and weapons, as item definitions and the
/// mesh builds their visuals name (registered in code, `World.registerEquipmentSamples`). The
/// Demo's `characters` scene and the tests wear them; item tables write the same looks in their
/// columns.
public enum CharacterEquipmentSamples {
    static func part(_ name: String, _ shape: MeshBuildShape, _ position: Vec3, _ size: Vec3, rotation: Vec3 = .zero, color: Vec3 = Vec3(0.7, 0.7, 0.72),
                     metallic: Float = 0, roughness: Float = 0.6, mirror: Bool = false, bevel: Float? = nil) -> MeshBuildPart {
        MeshBuildPart(name: name, shape: shape, position: position, rotation: rotation, size: size, segments: 28, color: color, metallic: metallic,
                      roughness: roughness, bevel: bevel, mirror: mirror ? [.x] : nil)
    }

    /// Mesh builds by the path the items name. Helmets are in the head bone's space (template
    /// head: crown at y 0.244, brow at y 0.14); weapons have their grip at the palm (y -0.08 under
    /// the hand bone) and point down -Y, as the arm hangs.
    public static let meshBuilds: [String: MeshBuild] = [
        "Equipment/PlateHelm.meshbuild": MeshBuild(parts: [
            part("Primary Dome", .hemisphere, Vec3(0, 0.178, -0.028), Vec3(0.215, 0.205, 0.25), rotation: Vec3(-16, 0, 0), metallic: 0.9, roughness: 0.3),
            part("Primary Guard", .box, Vec3(0.083, 0.1, -0.02), Vec3(0.016, 0.1, 0.13), rotation: Vec3(0, 0, 4), metallic: 0.9, roughness: 0.3,
                 mirror: true, bevel: 0.006),
            part("Primary Neck", .box, Vec3(0, 0.09, -0.095), Vec3(0.17, 0.1, 0.016), rotation: Vec3(10, 0, 0), metallic: 0.9, roughness: 0.3, bevel: 0.006),
            part("Trim Nasal", .box, Vec3(0, 0.13, 0.112), Vec3(0.014, 0.065, 0.01), rotation: Vec3(-12, 0, 0), metallic: 0.9, roughness: 0.3, bevel: 0.004),
            part("Trim Crest", .box, Vec3(0, 0.285, -0.035), Vec3(0.014, 0.035, 0.2), rotation: Vec3(-16, 0, 0), metallic: 0.9, roughness: 0.3, bevel: 0.006),
        ]),
        "Equipment/PlatePauldrons.meshbuild": MeshBuild(parts: [
            part("Primary Pauldron", .hemisphere, Vec3(0.205, 0.165, 0), Vec3(0.16, 0.085, 0.19), rotation: Vec3(0, 0, -28), metallic: 0.9, roughness: 0.3,
                 mirror: true),
            part("Trim Rim", .torus, Vec3(0.198, 0.152, 0), Vec3(0.16, 0.016, 0.19), rotation: Vec3(0, 0, -28), metallic: 0.9, roughness: 0.3, mirror: true),
        ]),
        "Equipment/LeatherHood.meshbuild": MeshBuild(parts: [
            part("Primary Hood", .hemisphere, Vec3(0, 0.175, -0.035), Vec3(0.22, 0.205, 0.255), rotation: Vec3(-24, 0, 0), roughness: 0.75),
            part("Primary Back", .sphere, Vec3(0, 0.1, -0.075), Vec3(0.18, 0.17, 0.12), roughness: 0.75),
            part("Trim Band", .torus, Vec3(0, 0.165, -0.03), Vec3(0.2, 0.014, 0.235), rotation: Vec3(-24, 0, 0), roughness: 0.6),
        ]),
        "Equipment/MageHat.meshbuild": MeshBuild(parts: [
            part("Primary Brim", .cylinder, Vec3(0, 0.17, -0.02), Vec3(0.34, 0.012, 0.36), rotation: Vec3(-10, 0, 0), roughness: 0.85),
            part("Primary Crown", .cone, Vec3(0, 0.33, -0.05), Vec3(0.2, 0.32, 0.22), rotation: Vec3(-16, 0, 0), roughness: 0.85),
            part("Trim Band", .cylinder, Vec3(0, 0.19, -0.022), Vec3(0.205, 0.03, 0.225), rotation: Vec3(-12, 0, 0), roughness: 0.5),
        ]),
        "Equipment/Sword.meshbuild": MeshBuild(parts: [
            part("Grip", .cylinder, Vec3(0, -0.08, 0), Vec3(0.032, 0.13, 0.032), color: Vec3(0.3, 0.2, 0.12), roughness: 0.8),
            part("Trim Pommel", .sphere, Vec3(0, -0.005, 0), Vec3(repeating: 0.045), metallic: 1, roughness: 0.3),
            part("Trim Guard", .box, Vec3(0, -0.155, 0), Vec3(0.03, 0.03, 0.2), metallic: 1, roughness: 0.3, bevel: 0.006),
            part("Primary Blade", .box, Vec3(0, -0.45, 0), Vec3(0.012, 0.58, 0.06), color: Vec3(0.85, 0.87, 0.9), metallic: 1, roughness: 0.22, bevel: 0.004),
        ]),
        "Equipment/Greatsword.meshbuild": MeshBuild(parts: [
            part("Grip", .cylinder, Vec3(0, -0.06, 0), Vec3(0.036, 0.26, 0.036), color: Vec3(0.25, 0.16, 0.1), roughness: 0.8),
            part("Trim Guard", .box, Vec3(0, -0.2, 0), Vec3(0.035, 0.035, 0.32), metallic: 1, roughness: 0.3, bevel: 0.008),
            part("Primary Blade", .box, Vec3(0, -0.72, 0), Vec3(0.016, 1.0, 0.085), color: Vec3(0.82, 0.84, 0.88), metallic: 1, roughness: 0.25, bevel: 0.005),
        ]),
        "Equipment/Shield.meshbuild": MeshBuild(parts: [
            part("Primary Face", .cylinder, Vec3(0.06, -0.1, 0), Vec3(0.46, 0.03, 0.46), rotation: Vec3(0, 0, 90), color: Vec3(0.5, 0.32, 0.18), roughness: 0.7),
            part("Trim Boss", .hemisphere, Vec3(0.085, -0.1, 0), Vec3(0.1, 0.04, 0.1), rotation: Vec3(0, 0, -90), metallic: 1, roughness: 0.3),
            part("Trim Rim", .torus, Vec3(0.06, -0.1, 0), Vec3(0.47, 0.03, 0.47), rotation: Vec3(0, 0, 90), metallic: 1, roughness: 0.35),
        ]),
        "Equipment/Staff.meshbuild": MeshBuild(parts: [
            part("Primary Shaft", .cylinder, Vec3(0, -0.15, 0), Vec3(0.035, 1.6, 0.035), color: Vec3(0.4, 0.27, 0.16), roughness: 0.75),
            part("Trim Orb", .sphere, Vec3(0, 0.68, 0), Vec3(repeating: 0.09), color: Vec3(0.4, 0.7, 1.0), roughness: 0.1),
        ]),
    ]

    static func item(_ id: String, _ name: String, _ slot: ItemSlot, visual: String = "", bone: String = "", covers: String = "", shell: Float = 0,
                     finish: ItemFinish = .cloth, hidesHair: Bool? = nil, dye: String = "", sheath: ItemSheath? = nil) -> ItemDefinition {
        var d = ItemDefinition(id: id, name: name, slot: slot, visual: visual, bone: bone)
        d.look = ItemLook(covers: BodyRegion.parse(covers).regions, shell: shell, finish: finish, hidesHair: hidesHair,
                          dye: ItemDyeChannel.parseList(dye).channels, sheath: sheath)
        return d
    }

    /// The sample items.
    public static let items: [ItemDefinition] = [
        item("plateHelm", "Knight's Helm", .head, visual: "Equipment/PlateHelm.meshbuild", finish: .plate, dye: "primary #9aa1ab, trim #d6b048"),
        item("platePauldrons", "Knight's Pauldrons", .shoulders, visual: "Equipment/PlatePauldrons.meshbuild", bone: "chest", dye: "primary #9aa1ab, trim #d6b048"),
        item("plateCuirass", "Knight's Cuirass", .chest, covers: "torso, arms", shell: 0.016, finish: .plate, dye: "primary #9aa1ab, trim #d6b048"),
        item("plateGauntlets", "Knight's Gauntlets", .hands, covers: "hands", shell: 0.007, finish: .plate, dye: "primary #8c939c"),
        item("plateGreaves", "Knight's Greaves", .legs, covers: "legs", shell: 0.012, finish: .plate, dye: "primary #9aa1ab, trim #d6b048"),
        item("plateSabatons", "Knight's Sabatons", .feet, covers: "feet", shell: 0.012, finish: .plate, dye: "primary #8c939c"),
        item("leatherHood", "Ranger's Hood", .head, visual: "Equipment/LeatherHood.meshbuild", dye: "primary #3e5a34, trim #6b4a2e"),
        item("leatherJerkin", "Ranger's Jerkin", .chest, covers: "torso, upperArms", shell: 0.011, finish: .leather, dye: "primary #6b4a2e, trim #3a2a1c"),
        item("leatherBracers", "Ranger's Bracers", .hands, covers: "forearms", shell: 0.008, finish: .leather, dye: "primary #4a3220"),
        item("leatherBreeches", "Ranger's Breeches", .legs, covers: "thighs", shell: 0.008, finish: .leather, dye: "primary #4f3b2a"),
        item("leatherBoots", "Ranger's Boots", .feet, covers: "feet, shins", shell: 0.012, finish: .leather, dye: "primary #3a2a1c, trim #6b4a2e"),
        item("mageHat", "Magus Hat", .head, visual: "Equipment/MageHat.meshbuild", dye: "primary #3f3a7a, trim #d4af37"),
        item("mageRobe", "Magus Robe", .chest, covers: "torso, arms, thighs", shell: 0.013, dye: "primary #3f3a7a, trim #d4af37"),
        item("mageSlippers", "Magus Slippers", .feet, covers: "feet", shell: 0.006, dye: "primary #2c2858"),
        item("sword", "Arming Sword", .oneHand, visual: "Equipment/Sword.meshbuild", dye: "trim #c9a640"),
        item("greatsword", "Greatsword", .twoHand, visual: "Equipment/Greatsword.meshbuild"),
        item("shield", "Heater Shield", .offHand, visual: "Equipment/Shield.meshbuild", dye: "primary #7a2a2a, trim #c0c4ca"),
        item("staff", "Magus Staff", .twoHand, visual: "Equipment/Staff.meshbuild"),
    ]

    /// Armor sets (item ids): plate, leather, mage.
    public static let sets: [String: [String]] = [
        "plate": ["plateHelm", "platePauldrons", "plateCuirass", "plateGauntlets", "plateGreaves", "plateSabatons"],
        "leather": ["leatherHood", "leatherJerkin", "leatherBracers", "leatherBreeches", "leatherBoots"],
        "mage": ["mageHat", "mageRobe", "mageSlippers"],
    ]

    /// `EquipmentVisuals` wearing `ids` (the slot each item goes in, as equipping would).
    public static func visuals(_ ids: [String], drawn: Bool = false) -> EquipmentVisuals {
        var result: [EquippedVisual] = []
        for id in ids {
            guard let d = items.first(where: { $0.id == id }) else { continue }
            let slots = d.slot.equipmentSlots(bagSlots: 0)
            guard let slot = slots.first(where: { s in !result.contains { $0.slot == s } }) else { continue }
            var look = d.look
            look.sheath = look.sheath(in: d.slot)
            result.append(EquippedVisual(slot: slot, item: id, visual: d.visual, bone: d.visualBone, quality: d.quality, look: look))
        }
        return EquipmentVisuals(items: result, drawn: drawn)
    }
}

extension World {
    /// Registers the sample items (`items.register`) and their mesh builds with the appearance system.
    public func registerEquipmentSamples() {
        items.register(CharacterEquipmentSamples.items)
        for (path, build) in CharacterEquipmentSamples.meshBuilds { appearances.register(meshBuild: build, as: path) }
    }
}
