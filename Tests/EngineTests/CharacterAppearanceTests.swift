import Foundation
import Testing
@testable import Engine
@testable import EngineCore
@testable import EngineScene
@testable import EngineNet
@testable import EngineMeshBuild

/// Runtime character creator and equipment visuals (ACRO_NEEDS 31): the appearance data model,
/// races, the assembler (deformation, covered regions, shells, sheathed weapons), the appearance
/// system, item table columns and two networked clients seeing each other change.
@MainActor @Suite struct CharacterAppearanceTests {
    init() { GameplayComponents.register() }

    static let races = RaceLibrary()

    @Test func appearanceRoundTripsAsJSONAndCompactBytes() throws {
        let a = CharacterAppearance(race: "elf", body: 1, sliders: ["height": 0.8, "earTips": 0.25], skin: Vec3(0.9, 0.8, 0.7), hair: "long",
                                    hairColor: Vec3(0.9, 0.9, 0.95), eyeColor: Vec3(0.5, 0.3, 0.7), parts: ["ears": "x"], markings: ["browMark"])
        let json = try AssetJSON.encode(a)
        #expect(try AssetJSON.decoder().decode(CharacterAppearance.self, from: json) == a)
        // Lenient: wrong types read as defaults.
        let odd = try JSONDecoder().decode(CharacterAppearance.self, from: Data(#"{"race":"orc","body":"x","sliders":{"build":0.9},"hair":5}"#.utf8))
        #expect(odd.race == "orc" && odd.body == 0 && odd.sliders["build"] == 0.9 && odd.hair == "")
        let bytes = a.compactBytes
        #expect(bytes.count <= CharacterAppearance.maxCompactSize)
        let back = try #require(CharacterAppearance(compactBytes: bytes))
        #expect(back.race == "elf" && back.body == 1 && back.hair == "long" && back.parts == ["ears": "x"] && back.markings == ["browMark"])
        #expect(abs(back.slider("height") - 0.8) < 0.003 && abs((back.skin?.x ?? 0) - 0.9) < 0.003)
        #expect(CharacterAppearance(compactBytes: [1, 2, 3]) == nil)
        // A long appearance stays under the limit (markings, then parts dropped).
        var long = a
        long.markings = (0..<4).map { "marking-with-a-long-name-\($0)" }
        long.parts = Dictionary(uniqueKeysWithValues: (0..<6).map { ("slot\($0)", "part-with-a-long-name-\($0)") })
        #expect(long.compactBytes.count <= CharacterAppearance.maxCompactSize)
        // The token carries it (version 2), version 1 tokens still read.
        let identity = NetTokenIdentity(accountID: 1, characterID: 2, realmID: 3, ownerKey: "character-2", characterName: "Lia", appearance: bytes)
        #expect(identity.encoded().count <= NetConnectToken.maxUserData)
        #expect(NetTokenIdentity(userData: identity.encoded())?.appearance == bytes)
        let old = NetTokenIdentity(accountID: 1, characterID: 2, realmID: 3, ownerKey: "character-2", characterName: "Lia")
        #expect(NetTokenIdentity(userData: old.encoded()) == old)
    }

    @Test func builtInRacesAreEightDistinctRacesWithTwoBodyTypes() throws {
        let ids = RaceLibrary.builtInOrder
        #expect(ids.count == 8)
        var heights: Set<Int> = []
        for id in ids {
            let race = try #require(Self.races[id])
            #expect(race.problems.isEmpty, "\(id): \(race.problems)")
            #expect(race.bodyTypes.count == 2 && race.presets.count >= 4)
            for body in 0..<2 {
                let a = race.defaultAppearance(id: id, body: body)
                #expect(race.validated(a, id: id).problems.isEmpty)
                heights.insert(Int(race.proportions(for: a).height * 100))
            }
            // A race round-trips through its file.
            #expect(try RaceDefinition.decode(race.fileData()) == race)
        }
        #expect(heights.count >= 12, "body proportions differ across races: \(heights.sorted())")
        // Validation clamps and drops what the race doesn't have.
        let human = try #require(Self.races["human"])
        let (fixed, problems) = human.validated(CharacterAppearance(race: "human", body: 5, sliders: ["height": 3, "wings": 0.5], hair: "nope",
                                                                    parts: ["horns": "ram"], markings: ["freckles", "freckles", "x"]), id: "human")
        #expect(fixed.body == 1 && fixed.sliders["height"] == 1 && fixed.sliders["wings"] == nil && fixed.hair == "" && fixed.parts.isEmpty)
        #expect(fixed.markings == ["freckles"] && problems.count == 6, "\(problems)")
        // Slider ranges: 0.5 is the body type's value.
        let elf = try #require(Self.races["elf"])
        #expect(elf.value("height", for: CharacterAppearance(race: "elf")) == elf.bodyTypes[0].proportions.height)
        #expect(elf.value("earTips", for: CharacterAppearance(race: "elf", sliders: ["earTips": 1])) == 1.4)
        // Problems in a broken race.
        var broken = human
        broken.sliders["height"] = RaceRange(1.2, 1.1)
        broken.parts.append(RacePart(id: "short", slot: "hair", bone: "tailTip"))
        broken.markings.append(RaceMarking(id: "m", color: .zero, strokes: []))
        let found = broken.problems.joined(separator: "\n")
        #expect(found.contains("min 1.2 is above max") && found.contains("listed twice") && found.contains("no bone 'tailTip'") && found.contains("no strokes"))
    }

    @Test func assemblesEveryRaceDeterministicallyAndSlidersReshapeIt() throws {
        CharacterAssembler.prepare()
        var heights: [String: Float] = [:]
        for id in RaceLibrary.builtInOrder {
            let race = try #require(Self.races[id])
            for body in 0..<2 {
                let a = race.defaultAppearance(id: id, body: body)
                let built = CharacterAssembler.assemble(race: race, raceID: id, appearance: a)
                #expect(built.problems.isEmpty, "\(id): \(built.problems)")
                #expect(built.triangleCount > 50_000)
                let ys = built.meshes.flatMap { $0.geometry.vertices.map(\.position.y) }
                heights["\(id)/\(body)"] = ys.max() ?? 0
                for mesh in built.meshes { #expect(mesh.geometry.skin?.count == mesh.geometry.vertices.count) }
            }
        }
        #expect(heights["dwarf/0"]! < 1.45 && heights["troll/0"]! > 1.9 && heights["halfling/0"]! < 1.25, "\(heights)")
        // Deterministic: the same input, the same meshes.
        let elf = try #require(Self.races["elf"])
        let a = elf.defaultAppearance(id: "elf")
        let one = CharacterAssembler.assemble(race: elf, raceID: "elf", appearance: a), two = CharacterAssembler.assemble(race: elf, raceID: "elf", appearance: a)
        #expect(one.meshes.map(\.name) == two.meshes.map(\.name))
        #expect(zip(one.meshes, two.meshes).allSatisfy { $0.geometry.vertices == $1.geometry.vertices && $0.geometry.indices == $1.geometry.indices })
        // Height and ear tips move the mesh; a slider rebuild is fast.
        var tall = a
        tall.sliders["height"] = 1
        tall.sliders["earTips"] = 1
        let t = CharacterAssembler.assemble(race: elf, raceID: "elf", appearance: tall)
        let top = { (b: CharacterAssembly) in b.meshes.flatMap { $0.geometry.vertices.map(\.position.y) }.max() ?? 0 }
        #expect(top(t) > top(one) + 0.03)
        var times: [Double] = []
        for k in 0..<10 {
            var s = a
            s.sliders["build"] = Float(k) / 9
            times.append(CharacterAssembler.assemble(race: elf, raceID: "elf", appearance: s).seconds)
        }
        times.sort()
        print("CharacterAppearanceTests: assemble median \(times[5] * 1000) ms (debug build)")
        #expect(times[5] < 1.0, "a debug build of a slider change: \(times[5]) s")
    }

    @Test func armorCoversRegionsWithShellsAndHelmetsHideHair() throws {
        let human = try #require(Self.races["human"])
        var a = human.defaultAppearance(id: "human")
        a.hair = "long"
        a.facialHair = "beard"
        let bare = CharacterAssembler.assemble(race: human, raceID: "human", appearance: a)
        #expect(bare.attachments.contains { $0.name == "hair cap" } && bare.meshes.contains { $0.name == "facialHair 0" })
        let builds = CharacterEquipmentSamples.meshBuilds
        let plate = CharacterAssembler.assemble(race: human, raceID: "human", appearance: a, equipment: CharacterEquipmentSamples.visuals(CharacterEquipmentSamples.sets["plate"]!),
                                                meshBuild: { builds[$0] })
        #expect(plate.hairHidden && !plate.attachments.contains { $0.name.hasPrefix("hair") })
        #expect(plate.meshes.contains { $0.name == "facialHair 0" }, "a helmet hides hair, not the beard")
        #expect(plate.hidden == [.torso, .upperArms, .forearms, .hands, .thighs, .shins, .feet])
        for slot in ["chest", "hands", "legs", "feet"] { #expect(plate.meshes.contains { $0.name == "shell \(slot)" }, "\(slot)") }
        #expect(plate.meshes.contains { $0.name == "trim chest" })
        #expect(plate.attachments.contains { $0.name == "equipped head" && $0.bone == "head" })
        // No body triangle of a hidden region is drawn: shirt, trousers and shoes are gone; the
        // head's skin stays.
        let names = Set(plate.meshes.map(\.name))
        #expect(!names.contains("body body") && !names.contains("body legs") && !names.contains("body accent") && names.contains("body skin"))
        // No z-fighting between a shell and the body that still shows: in the rest pose no shell
        // vertex lies within 3 mm of a visible skin vertex facing the same way (coplanar surfaces);
        // where a shell meets the neck or wrist at an angle they may touch, as a collar does.
        let chest = try #require(plate.meshes.first { $0.name == "shell chest" })
        let leatherBuild = CharacterAssembler.assemble(race: human, raceID: "human", appearance: a,
                                                       equipment: CharacterEquipmentSamples.visuals(CharacterEquipmentSamples.sets["leather"]!),
                                                       meshBuild: { builds[$0] })
        let visibleSkin = try #require(leatherBuild.meshes.first { $0.name == "body skin" })
        let grid = PointGrid(visibleSkin.geometry.vertices.map(\.position), cell: 0.02)
        for name in ["shell chest", "shell hands", "shell feet", "shell legs"] {
            let shell = try #require(leatherBuild.meshes.first { $0.name == name })
            var coplanar = 0, closest: Float = 1
            for v in shell.geometry.vertices {
                let (d, i) = grid.nearestIndex(v.position)
                closest = min(closest, d)
                if d < 0.003, let i, abs(dot(visibleSkin.geometry.vertices[i].normal, v.normal)) > 0.9 { coplanar += 1 }
            }
            print("CharacterAppearanceTests: \(name) nearest visible skin \(closest * 1000) mm, \(coplanar) coplanar vertices within 3 mm")
            #expect(coplanar == 0, "\(name): \(coplanar) vertices could z-fight")
        }
        // Skin weights carry over, so the shell moves with the body.
        #expect(chest.geometry.skin?.count == chest.geometry.vertices.count)
        // Leather covers less: the hands show.
        let leather = CharacterAssembler.assemble(race: human, raceID: "human", appearance: a,
                                                  equipment: CharacterEquipmentSamples.visuals(CharacterEquipmentSamples.sets["leather"]!), meshBuild: { builds[$0] })
        #expect(!leather.hidden.contains(.hands) && leather.hidden.contains(.shins) && leather.hairHidden)
    }

    @Test func weaponsAreSheathedOutOfCombatAndInHandInIt() throws {
        let orc = try #require(Self.races["orc"])
        let a = orc.defaultAppearance(id: "orc")
        let builds = CharacterEquipmentSamples.meshBuilds
        let sheathed = CharacterAssembler.assemble(race: orc, raceID: "orc", appearance: a,
                                                   equipment: CharacterEquipmentSamples.visuals(["sword", "shield"], drawn: false), meshBuild: { builds[$0] })
        let drawn = CharacterAssembler.assemble(race: orc, raceID: "orc", appearance: a,
                                                equipment: CharacterEquipmentSamples.visuals(["sword", "shield"], drawn: true), meshBuild: { builds[$0] })
        func bone(_ b: CharacterAssembly, _ slot: String) -> String? { b.attachments.first { $0.slot == slot }?.bone }
        #expect(bone(sheathed, "mainHand") == "hips" && bone(sheathed, "offHand") == "chest")
        #expect(bone(drawn, "mainHand") == "hand.R" && bone(drawn, "offHand") == "hand.L")
        let great = CharacterAssembler.assemble(race: orc, raceID: "orc", appearance: a, equipment: CharacterEquipmentSamples.visuals(["greatsword"]),
                                                meshBuild: { builds[$0] })
        #expect(bone(great, "mainHand") == "chest")
        // The server draws in combat.
        let world = World()
        world.registerEquipmentSamples()
        let e = world.spawn(Transform(), Inventory(owner: "o", backpackSize: 4))
        _ = world.grantItems([ItemGrant("sword")], to: e)
        _ = world.equipItem(from: .bag(0, 0), in: e)
        world.updateItems()
        #expect(world.get(EquipmentVisuals.self, for: e)?.drawn == false)
        world.setWeaponsDrawn(e, true)
        #expect(world.get(EquipmentVisuals.self, for: e)?.drawn == true)
        world.setWeaponsDrawn(e, nil)
        #expect(world.get(EquipmentVisuals.self, for: e)?.drawn == false)
    }

    @Test func itemTableLookColumnsParseAndWarn() throws {
        var table = DataTable.starterItemTable
        let catalog = table.itemCatalog
        #expect(catalog.problems.isEmpty, "\(catalog.problems)")
        let robe = try #require(catalog["apprenticeRobe"])
        #expect(robe.look.covers == [.torso, .upperArms, .forearms, .thighs] && robe.look.shell == 0.012 && robe.look.dye.count == 2)
        #expect(catalog["greatAxe"]?.look.sheath == .back && catalog["leatherCap"]?.look.hidesHair(in: .head) == true)
        table.rows.append(DataTableRow(id: "bad", values: ["slot": .string("chest"), "stackSize": .int(1), "covers": .string("torso, wings"),
                                                            "dye": .string("primary red"), "sheath": .string("belt"), "finish": .string("silk"),
                                                            "visuals": .string("dwarf"), "shell": .double(0.04)]))
        table.rows.append(DataTableRow(id: "potionLook", values: ["stackSize": .int(5), "shell": .double(0.01), "covers": .string("hands")]))
        let issues = table.itemTableIssues().filter { $0.row == "bad" || $0.row == "potionLook" }.map(\.description).joined(separator: "\n")
        for text in ["'wings' isn't a body region", "isn't a channel name and a color", "sheath 'belt'", "isn't race=path",
                     "can't be equipped"] {
            #expect(issues.contains(text), "\(text)\n\(issues)")
        }
        // Instance dye overrides the item's channel.
        let world = World()
        world.registerEquipmentSamples()
        let inventory = Inventory(owner: "o", equipment: ["chest": ItemInstance(id: 1, item: "plateCuirass", properties: ["dye.primary": "#ff0000"])])
        let visuals = world.equipmentVisuals(inventory)
        #expect(visuals.item(in: "chest")?.look.dye.first?.color == Vec3(1, 0, 0))
    }

    @Test func appearanceSystemBuildsReusesAndForgets() throws {
        let world = World()
        world.addCharacterAppearances()
        world.registerEquipmentSamples()
        let e = world.spawn(Transform(), Name("Hero"), Self.races["dwarf"]!.defaultAppearance(id: "dwarf"))
        world.update(dt: 1.0 / 60)
        let summary = try #require(world.appearances.summary(of: e))
        #expect(summary.race == "dwarf" && summary.problems.isEmpty && summary.height < 1.5)
        let holder = try #require(world.descendant(of: e, named: "Appearance"))
        #expect(world.get(Animator.self, for: holder) != nil && world.descendant(of: holder, named: "head") != nil)
        let keys = world.runtimeMeshes.meshKeys
        #expect(keys.count == summary.meshes.count + summary.attachments.count - 0 || keys.count >= summary.meshes.count)
        let skinEntity = try #require(world.descendant(of: holder, named: "body skin"))
        // A slider change rebuilds into the same entities.
        world.modify(CharacterAppearance.self, for: e) { $0.sliders["head"] = 1 }
        world.update(dt: 1.0 / 60)
        #expect(world.descendant(of: holder, named: "body skin") == skinEntity && world.descendant(of: e, named: "Appearance") == holder)
        #expect(world.appearances.builds == 2)
        // Equipment dresses it.
        world.add(CharacterEquipmentSamples.visuals(CharacterEquipmentSamples.sets["mage"]!), to: e)
        world.update(dt: 1.0 / 60)
        #expect(world.appearances.summary(of: e)?.hairHidden == true && world.descendant(of: holder, named: "shell chest") != nil)
        // Removing the appearance removes the character and its meshes.
        world.remove(CharacterAppearance.self, from: e)
        world.update(dt: 1.0 / 60)
        #expect(world.descendant(of: e, named: "Appearance") == nil && world.runtimeMeshes.meshKeys.isEmpty)
        // A token appearance from the account service lands on a spawned player.
        let player = world.spawn(Transform(), Replicated(components: [Transform.componentName]))
        let userData = NetTokenIdentity(accountID: 1, characterID: 9, realmID: 1, ownerKey: "character-9", characterName: "T",
                                        appearance: CharacterAppearance(race: "Troll", body: 1, hair: "mohawk", parts: ["tusks": "nope"]).compactBytes).encoded()
        let applied = try #require(world.applyTokenAppearance(player, userData: userData))
        #expect(applied.race == "troll" && applied.hair == "mohawk" && applied.parts.isEmpty)
        #expect(world.get(Replicated.self, for: player)?.components.contains(CharacterAppearance.componentName) == true)
    }

    @Test func twoClientsSeeEachOthersAppearanceAndEquipmentChange() throws {
        let network = LoopbackNetwork(conditions: LinkConditions(latency: 0.08), seed: 31)
        let serverWorld = World()
        let clientWorlds = [World(), World()]
        serverWorld.registerEquipmentSamples()
        serverWorld.addSystem("items") { $0.updateItems() }
        for world in clientWorlds { world.addCharacterAppearances() }
        let serverEnd = network.makeEndpoint()
        let server = NetServer(world: serverWorld, transport: serverEnd, security: .insecureDevelopment, secret: 5)
        let clients = clientWorlds.enumerated().map { i, world in
            NetClient(world: world, transport: network.makeEndpoint(), server: serverEnd.id, security: .insecureDevelopment, salt: UInt64(10 + i))
        }
        let replicated = Replicated(components: [Transform.componentName, Name.componentName, CharacterAppearance.componentName, EquipmentVisuals.componentName])
        let a = serverWorld.spawn(Transform(), Name("Aria"), Self.races["elf"]!.defaultAppearance(id: "elf"), Inventory(owner: "a", backpackSize: 8), replicated)
        let b = serverWorld.spawn(Transform(position: Vec3(2, 0, 0)), Name("Borin"), Self.races["dwarf"]!.defaultAppearance(id: "dwarf"),
                                  Inventory(owner: "b", backpackSize: 8), replicated)
        _ = a
        let bID = try #require(serverWorld.ensureID(of: b))
        var time = 0.0
        let dt = 1.0 / 60
        func step() {
            network.now = time
            serverWorld.update(dt: dt)
            server.update(time: time)
            for (client, world) in zip(clients, clientWorlds) {
                client.update(dt: dt)
                world.update(dt: dt)
            }
            time += dt
        }
        func run(until condition: () -> Bool, max: Double = 5) -> Bool {
            let start = time
            while !condition(), time - start < max { step() }
            return condition()
        }
        // Both clients see Borin as a dwarf (client 0 plays Aria, client 1 Borin: each sees the other).
        #expect(run(until: { clientWorlds.allSatisfy { w in w.entity(for: bID).flatMap { w.appearances.summary(of: $0) } != nil } }))
        let borinOnA = try #require(clientWorlds[0].entity(for: bID))
        #expect(clientWorlds[0].appearances.summary(of: borinOnA)?.race == "dwarf")
        #expect(clientWorlds[0].appearances.summary(of: borinOnA)?.hairHidden == false)
        // Borin equips a helmet and a cuirass and grows taller: client 0 sees it.
        _ = serverWorld.grantItems([ItemGrant("plateHelm"), ItemGrant("plateCuirass")], to: b)
        _ = serverWorld.equipItem(from: .bag(0, 0), in: b)
        _ = serverWorld.equipItem(from: .bag(0, 1), in: b)
        serverWorld.modify(CharacterAppearance.self, for: b) { $0.sliders["height"] = 1 }
        let before = clientWorlds[0].appearances.summary(of: borinOnA)?.height ?? 0
        let changed = run(until: {
            guard let s = clientWorlds[0].appearances.summary(of: borinOnA) else { return false }
            return s.hairHidden && s.hidden.contains(.torso) && s.height > before + 0.01
        })
        #expect(changed, "client 0 sees Borin's helmet, cuirass and height")
        #expect(clientWorlds[0].get(EquipmentVisuals.self, for: borinOnA)?.item(in: "head")?.item == "plateHelm")
        #expect(clientWorlds[0].get(CharacterAppearance.self, for: borinOnA) == serverWorld.get(CharacterAppearance.self, for: b))
    }
}

/// Nearest-point distances against a point cloud (a hash grid).
struct PointGrid {
    var cells: [SIMD3<Int32>: [(Vec3, Int)]] = [:]
    let cell: Float

    init(_ points: [Vec3], cell: Float) {
        self.cell = cell
        for (i, p) in points.enumerated() { cells[key(p), default: []].append((p, i)) }
    }

    func key(_ p: Vec3) -> SIMD3<Int32> { SIMD3<Int32>(Int32((p.x / cell).rounded(.down)), Int32((p.y / cell).rounded(.down)), Int32((p.z / cell).rounded(.down))) }

    func nearest(_ p: Vec3) -> Float { nearestIndex(p).distance }

    func nearestIndex(_ p: Vec3) -> (distance: Float, index: Int?) {
        let k = key(p)
        var best: Float = .infinity, index: Int?
        for dx in -1...1 { for dy in -1...1 { for dz in -1...1 {
            for (q, i) in cells[k &+ SIMD3<Int32>(Int32(dx), Int32(dy), Int32(dz))] ?? [] where length(q - p) < best {
                best = length(q - p)
                index = i
            }
        } } }
        return (best, index)
    }
}
