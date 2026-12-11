import Foundation
import Testing
@testable import Engine
@testable import EngineAssets
@testable import EngineCore
@testable import EngineScene
@testable import EngineUI
@testable import EngineViewport
@testable import EngineKit
@testable import EngineGameUI

// Minimap and world map (ACRO_NEEDS 30): world ↔ map transforms, the tile pyramid and its
// importer, fog of war (reveal, persistence, owner-only replication), markers by quest state and
// kind, edge clamping, and the map widgets with the gameplay HUD. See docs/Builders.md (Zone maps)
// and docs/Gameplay.md (Minimap and world map).

private func near(_ a: Vec2, _ b: Vec2, _ tolerance: Float = 1e-3) -> Bool { abs(a.x - b.x) <= tolerance && abs(a.y - b.y) <= tolerance }

@MainActor private func context(_ widget: Widget, size: Vec2 = Vec2(1280, 720)) -> UIContext {
    let context = UIContext.gameUI()
    context.root.addChild(widget)
    context.setViewport(size: size, scale: 1)
    context.layoutIfNeeded()
    return context
}

@MainActor private func temporaryProject() throws -> (AssetDatabase, URL) {
    let folder = FileManager.default.temporaryDirectory.appendingPathComponent("MapTests-\(UUID().uuidString)", isDirectory: true)
    try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
    let project = try Project.create(at: folder.appendingPathComponent("Game"))
    let database = AssetDatabase(project: project, importers: AssetImporterRegistry.builtIn)
    database.refresh()
    return (database, folder)
}

/// A player with an owner, a caster and a group, at `position`.
@MainActor private func spawnPlayer(_ world: World, _ name: String, at position: Vec3 = .zero) -> Entity {
    world.spawn(Transform(position: position), Name(name), Health(max: 100, team: "players"), Caster(player: true), Inventory(owner: name.lowercased()))
}

@MainActor @Suite struct MapTests {
    // MARK: Transforms

    @Test func worldAndMapCoordinatesRoundTrip() {
        let t = MapTransform(bounds: MapBounds(minX: -100, minZ: 200, maxX: 300, maxZ: 600), tileSize: 256, zooms: 3)
        // North-west corner is u, v = 0, 0 (the image's top-left); east grows u, south (+Z) grows v.
        #expect(near(t.uv(Vec2(-100, 200)), Vec2(0, 0)))
        #expect(near(t.uv(Vec2(300, 600)), Vec2(1, 1)))
        #expect(near(t.uv(Vec2(100, 300)), Vec2(0.5, 0.25)))
        for p in [Vec2(-100, 200), Vec2(17.5, 433), Vec2(299, 599)] { #expect(near(t.world(t.uv(p)), p, 1e-2)) }
        // Tiles: level 2 has 4 x 4; (100, 300) is in column 2, row 1.
        #expect(t.tilesPerSide(2) == 4)
        #expect(t.tile(containing: Vec2(100, 300), zoom: 2) == MapTileKey(zoom: 2, x: 2, y: 1))
        #expect(t.tile(containing: Vec2(-500, 9000), zoom: 2) == MapTileKey(zoom: 2, x: 0, y: 3))  // clamped
        #expect(t.bounds(of: MapTileKey(zoom: 1, x: 1, y: 0)) == MapBounds(minX: 100, minZ: 200, maxX: 300, maxZ: 400))
        #expect(t.allTiles.count == 1 + 4 + 16)
        #expect(t.pixels(2) == 1024)
        #expect(abs(t.metersPerPixel(0) - 400 / 256) < 1e-4)
        // The level for a screen density: the coarsest one at least as sharp, capped at the finest.
        #expect(t.zoom(forPixelsPerMeter: 0.5) == 0)
        #expect(t.zoom(forPixelsPerMeter: 1.2) == 1)
        #expect(t.zoom(forPixelsPerMeter: 100) == 2)
        // Keys and texture names.
        #expect(MapTileKey("2/3/1") == MapTileKey(zoom: 2, x: 3, y: 1))
        #expect(MapTileKey(zoom: 2, x: 3, y: 1).subAsset == "tile_2_3_1")
        let info = MapZoneInfo(name: "Vale", bounds: t.bounds, asset: "asset:abc", tiles: ["0/0/0"])
        #expect(info.texture(MapTileKey(zoom: 0, x: 0, y: 0)) == "asset:abc#tile_0_0_0")
        #expect(info.texture(MapTileKey(zoom: 1, x: 0, y: 0)) == nil)
    }

    @Test func headingsAndTheRotatingProjection() {
        // Headings: radians clockwise from north (-Z).
        #expect(abs(MapTransform.heading(of: Vec3(0, 0, -1))) < 1e-5)
        #expect(abs(MapTransform.heading(of: Vec3(1, 0, 0)) - .pi / 2) < 1e-5)
        #expect(abs(abs(MapTransform.heading(of: Vec3(0, 0, 1))) - .pi) < 1e-5)
        // North up: east is right, north is up, 2 points per meter around (50, 50).
        let north = MapProjection(center: Vec2(10, 20), scale: 2, rotation: 0, origin: Vec2(50, 50))
        #expect(near(north.screen(Vec2(10, 20)), Vec2(50, 50)))
        #expect(near(north.screen(Vec2(15, 20)), Vec2(60, 50)))   // east → right
        #expect(near(north.screen(Vec2(10, 15)), Vec2(50, 40)))   // north → up
        // Rotating with a player facing east: east is up, north is left.
        let east = MapProjection(center: Vec2(10, 20), scale: 2, rotation: .pi / 2, origin: Vec2(50, 50))
        #expect(near(east.screen(Vec2(15, 20)), Vec2(50, 40)))
        #expect(near(east.screen(Vec2(10, 15)), Vec2(40, 50)))
        #expect(abs(east.screenAngle(ofHeading: .pi / 2)) < 1e-5)  // the arrow points up
        for p in [Vec2(3, -7), Vec2(100, 42)] {
            for projection in [north, east, MapProjection(center: Vec2(-4, 9), scale: 0.37, rotation: 2.2, origin: Vec2(120, 80))] {
                #expect(near(projection.world(projection.screen(p)), p, 1e-3))
            }
        }
        // The player's heading in a world: Caster forward is +Z, so an unrotated unit faces south.
        let world = World()
        let player = spawnPlayer(world, "Doug")
        #expect(abs(abs(world.mapHeading(of: player)) - .pi) < 1e-4)
        world.modify(Transform.self, for: player) { $0.rotation = Quat(angle: .pi / 2, axis: Vec3(0, 1, 0)) }
        world.propagateTransforms()
        #expect(abs(world.mapHeading(of: player) - .pi / 2) < 1e-3)  // +Z turned 90° about +Y faces +X: east
    }

    @Test func trackedMarkersClampToTheEdge() {
        let circle = MapEdge.circle(center: Vec2(100, 100), radius: 50)
        let (inside, a) = circle.clamp(Vec2(120, 90))
        #expect(!a && inside == Vec2(120, 90))
        let (rim, b) = circle.clamp(Vec2(300, 100), inset: 5)
        #expect(b && near(rim, Vec2(145, 100)))  // on the rim (less the inset) toward it
        let (diagonal, _) = circle.clamp(Vec2(200, 200))
        #expect(abs(((diagonal - Vec2(100, 100)) * (diagonal - Vec2(100, 100))).sum().squareRoot() - 50) < 1e-3)
        let rect = MapEdge.rect(minX: 0, minY: 0, maxX: 200, maxY: 100)
        let (side, c) = rect.clamp(Vec2(400, 50))
        #expect(c && near(side, Vec2(200, 50)))
        let (corner, d) = rect.clamp(Vec2(300, -150), inset: 10)
        #expect(d && corner.x <= 190 + 1e-3 && corner.y >= 10 - 1e-3)
        #expect(rect.contains(Vec2(10, 10)) && !rect.contains(Vec2(-1, 10)))
    }

    // MARK: Baking and the importer

    @Test func aTerrainBakesIntoATilePyramidThatImportsAsTextures() throws {
        let terrain = Terrain.generated(size: Vec2(128, 128), resolution: 65, seed: 7, hilliness: 0.7)
        let road = MapBakeSource.Stroke(points: [Vec2(-60, 0), Vec2(0, 10), Vec2(60, -5)], width: 5, kind: .road)
        var source = MapBakeSource(terrains: [.init(terrain: terrain)], strokes: [road],
                                   footprints: [.init(bounds: MapBounds(minX: 10, minZ: 20, maxX: 22, maxZ: 30), top: 6)])
        source.routes = [MapRoute(name: "Gryphon", points: [Vec2(-50, -50), Vec2(50, 50)])]
        source.labels = [MapLabel(text: "Elmsbrook", position: Vec2(0, 0))]
        let bounds = try #require(source.suggestedBounds())
        #expect(bounds == MapBounds(minX: -64, minZ: -64, maxX: 64, maxZ: 64))
        let zone = MapBaker.bake(source, bounds: bounds, tileSize: 64, zooms: 3, style: .stylized, name: "Vale", continent: "East")
        #expect(zone.tiles.count == 21)
        #expect(zone.problems().isEmpty, "\(zone.problems())")
        let tile = try #require(zone.image(MapTileKey(zoom: 2, x: 1, y: 2)))
        #expect(tile.width == 64 && tile.height == 64)
        // The road is drawn: the pixel under it is the road's pale fill, not the ground's color.
        let finest = MapBaker.renderStylized(source, bounds: bounds, side: 256)
        let p = Int((0 - bounds.minX) / bounds.width * 256), q = Int((10 - bounds.minZ) / bounds.depth * 256)
        let o = (q * 256 + p) * 4
        #expect(finest.pixels[o] > 220 && finest.pixels[o + 1] > 200, "road pixel \(finest.pixels[o..<o + 3])")
        // The shaded (realistic without a GPU) look is darker where hills face away from the light.
        let shaded = MapBaker.renderShaded(source, bounds: bounds, side: 64)
        #expect(Set(stride(from: 0, to: shaded.pixels.count, by: 4).map { shaded.pixels[$0] }).count > 8)
        // Coarser levels are the finer ones halved.
        let level0 = try #require(zone.image(MapTileKey(zoom: 0, x: 0, y: 0)))
        #expect(level0.width == 64)
        // In a project: the importer makes a texture per tile, and the runtime reads the zone.
        let (assets, folder) = try temporaryProject()
        defer { try? FileManager.default.removeItem(at: folder) }
        let id = try assets.createMapZone(zone, at: "Maps/Vale.mapzone")
        let record = try #require(assets.record(id))
        #expect(record.importError == nil)
        #expect(Set(record.objects.map(\.id)).isSuperset(of: ["tile_0_0_0", "tile_1_1_0", "tile_2_3_3"]))
        #expect(record.objects.allSatisfy { $0.kind == .texture })
        let infos = assets.mapZoneInfos()
        #expect(infos.count == 1 && infos[0].name == "Vale" && infos[0].continent == "East" && infos[0].tiles.count == 21)
        #expect(infos[0].routes.first?.name == "Gryphon" && infos[0].labels.first?.text == "Elmsbrook")
        #expect(infos[0].texture(MapTileKey(zoom: 1, x: 1, y: 1)) == AssetReference(id).description + "#tile_1_1_1")
        let world = World()
        world.useMapZones(from: { assets })
        #expect(world.maps.zone(at: Vec2(3, 3))?.name == "Vale")
        #expect(world.maps.zone(at: Vec2(300, 3)) == nil)
        // Warnings: a missing tile, a wrong size.
        var broken = zone
        broken.tiles["2/0/0"] = nil
        broken.tileSize = 100
        let problems = broken.problems()
        #expect(problems.contains { $0.contains("missing") })
        #expect(problems.contains { $0.contains("power of two") })
        #expect(MapZone().problems().contains { $0.contains("no tiles yet") })
    }

    // MARK: Fog of war

    @Test func discoveryRevealsAsThePlayerExploresAndPersists() throws {
        var fog = MapFog(cells: 8)
        let bounds = MapBounds(minX: 0, minZ: 0, maxX: 80, maxZ: 80)
        #expect(fog.reveal(around: Vec2(5, 5), radius: 4, bounds: bounds) == 1)
        #expect(fog.isDiscovered(0, 0) && !fog.isDiscovered(1, 0))
        #expect(fog.reveal(around: Vec2(5, 5), radius: 4, bounds: bounds) == 0)  // nothing new
        #expect(fog.reveal(around: Vec2(40, 40), radius: 15, bounds: bounds) > 4)
        #expect(MapFog(text: fog.text) == fog)
        #expect(fog.fraction > 0 && fog.fraction < 0.5)

        let world = World()
        world.maps.register(MapZoneInfo(name: "Vale", bounds: MapBounds(minX: -64, minZ: -64, maxX: 64, maxZ: 64), discoveryCells: 16))
        world.maps.revealRadius = 20
        let store = MemoryGameStore()
        world.characters.store = store
        let player = spawnPlayer(world, "Doug", at: Vec3(-50, 0, -50))
        try world.loadCharacter(for: player)
        world.updateMapDiscovery(dt: 1)
        let first = try #require(world.mapFog(of: player, zone: "Vale"))
        #expect(first.isDiscovered(1, 1) && !first.isDiscovered(10, 10))
        // Walking reveals more; the cells behind stay discovered.
        world.modify(Transform.self, for: player) { $0.position = Vec3(30, 0, 30) }
        world.propagateTransforms()
        world.updateMapDiscovery(dt: 1)
        let second = try #require(world.mapFog(of: player, zone: "Vale"))
        #expect(second.isDiscovered(1, 1) && second.isDiscovered(11, 11))
        #expect(world.maps.stats.revealed > 0)
        // Saved with the character (values["map.discovered"]) and restored at the next login.
        #expect(world.saveCharacter(player))
        let saved = try #require(try store.loadCharacter(owner: "doug"))
        #expect(saved.values[MapDiscovery.recordKey]?.contains("Vale") == true)
        let next = World()
        next.characters.store = store
        let again = spawnPlayer(next, "Doug")
        try next.loadCharacter(for: again)
        #expect(next.mapFog(of: again, zone: "Vale") == second)
        // A client mirror doesn't reveal on its own; the component reaches only its owner.
        next.maps.isAuthority = false
        next.maps.register(MapZoneInfo(name: "Vale", bounds: MapBounds(minX: -64, minZ: -64, maxX: 64, maxZ: 64), discoveryCells: 16))
        next.modify(Transform.self, for: again) { $0.position = Vec3(-50, 0, 50) }
        next.propagateTransforms()
        next.updateMapDiscovery(dt: 1)
        #expect(next.mapFog(of: again, zone: "Vale") == second)
        GameplayComponents.register()
        #expect(Replicated.audience(ofComponent: MapDiscovery.componentName) == .owner)
        #expect(Replicated.audience(ofComponent: MapIcon.componentName) == .everyone)
    }

    // MARK: Markers

    @Test func markersFollowQuestStateAndKind() throws {
        let world = World()
        let player = spawnPlayer(world, "Doug")
        let ilsa = world.spawn(Transform(position: Vec3(3, 0, 0)), Name("Ranger Ilsa"))
        let brann = world.spawn(Transform(position: Vec3(40, 0, 0)), Name("Old Brann"))
        world.quests.register(QuestDefinition(id: "wolfCull", title: "Wolf Cull", giver: "Ranger Ilsa", turnIn: "Old Brann",
                                              objectives: [QuestObjective(type: .event, text: "Burn the camp", count: 1, area: "Camp", event: "burn")]))
        world.quests.register(QuestDefinition(id: "later", title: "Later", giver: "Old Brann", prerequisites: ["wolfCull"]))
        let camp = world.spawn(Transform(position: Vec3(-80, 0, 60)), Name("Camp"))
        let smith = world.spawn(Transform(position: Vec3(10, 0, 10)), Name("Smith"), Vendor(file: "Vendors/Smith.vendor"))
        let gryphon = world.spawn(Transform(position: Vec3(-10, 0, 5)), Name("Gryphon Master"), Tags("flightMaster"))
        let herb = world.spawn(Transform(position: Vec3(0, 0, -20)), Name("Peacebloom"), Tags("herb"))
        let wolf = world.spawn(Transform(position: Vec3(5, 0, 5)), Name("Wolf"), MobBehavior(), Health(max: 50, team: "beasts"))
        let far = world.spawn(Transform(position: Vec3(900, 0, 0)), Name("Far Shop"), Vendor(file: "Vendors/Far.vendor"))
        let flag = world.spawn(Transform(position: Vec3(1000, 0, 0)), Name("Banner"), MapIcon(kind: "poi", label: "Raid Banner", track: true))
        _ = world.spawn(Transform(position: Vec3(1, 0, 1)), Name("Secret"), MapIcon(kind: "hidden"), Vendor(file: "Vendors/Secret.vendor"))
        world.propagateTransforms()
        _ = (camp, wolf, far)

        func markers(_ kinds: Set<String> = MapMarkerKind.defaults, range: Float? = 200) -> [MapMarker] {
            world.mapMarkers(for: player, options: MapMarkerOptions(kinds: kinds, range: range))
        }
        // Before taking the quest: Ilsa offers it ("!"), Brann offers nothing yet (prerequisite).
        var m = markers()
        #expect(m.first { $0.entity == ilsa }?.kind == MapMarkerKind.questGiver)
        #expect(m.first { $0.entity == ilsa }?.state == "available")
        #expect(m.first { $0.entity == brann } == nil)
        #expect(m.first { $0.entity == smith }?.kind == MapMarkerKind.vendor)
        #expect(m.first { $0.entity == gryphon }?.kind == MapMarkerKind.flightMaster)
        #expect(m.first { $0.entity == herb }?.kind == MapMarkerKind.gathering)
        #expect(m.first { $0.entity == wolf } == nil)                // mobs are opt-in
        #expect(m.first { $0.entity == far } == nil)                 // out of range
        #expect(m.first { $0.entity == flag }?.tracked == true)      // tracked: kept for the rim
        #expect(!m.contains { $0.label == "Secret" })                // MapIcon hidden
        #expect(markers(MapMarkerKind.parse("all+mobs")).contains { $0.entity == wolf && $0.kind == MapMarkerKind.mob })
        #expect(markers(MapMarkerKind.parse("vendor")).allSatisfy { $0.kind == MapMarkerKind.vendor })
        #expect(!markers(MapMarkerKind.parse("all,-vendor")).contains { $0.kind == MapMarkerKind.vendor })
        #expect(markers(range: nil).contains { $0.entity == far })

        // Taken: Ilsa has nothing to offer, Brann waits for it (gray "?"), the camp is a quest area.
        #expect(world.acceptQuest("wolfCull", by: player, from: ilsa).failure == nil)
        m = markers()
        #expect(m.first { $0.entity == ilsa } == nil)
        #expect(m.first { $0.entity == brann }?.state == "active")
        #expect(m.first { $0.entity == brann }?.kind == MapMarkerKind.questTurnIn)
        let area = try #require(m.first { $0.kind == MapMarkerKind.questArea })
        #expect(area.quest == "wolfCull" && abs(area.position.x + 80) < 1e-3 && area.radius >= 5)
        #expect(!markers(MapMarkerKind.parse("all"), range: 200).filter { $0.kind == MapMarkerKind.questTurnIn }.isEmpty)
        #expect(world.mapMarkers(for: player, options: MapMarkerOptions(activeTurnIns: false)).first { $0.entity == brann } == nil)

        // Objectives done: Brann's "?" turns gold (ready), the area goes.
        world.questEvent("burn", by: player)
        m = markers()
        #expect(m.first { $0.entity == brann }?.state == "ready")
        #expect(!m.contains { $0.kind == MapMarkerKind.questArea })
        // Phasing hides markers of entities the player can't see.
        world.add(Phase(quest: "wolfCull", state: .turnedIn), to: smith)
        #expect(markers().first { $0.entity == smith } == nil)
        // Party members come first and are tracked.
        let mara = spawnPlayer(world, "Mara", at: Vec3(500, 0, 0))
        let party = world.mapMarkers(for: player, options: MapMarkerOptions(range: 100), party: [player, mara])
        #expect(party.first { $0.entity == mara }?.kind == MapMarkerKind.party && party.first { $0.entity == mara }?.tracked == true)
        #expect(!party.contains { $0.entity == player })
    }

    @Test func partyMarkersComeFromTheSocialGroupBeyondRelevance() throws {
        let world = World()
        world.social.clock = { 1_000_000 }
        _ = world.social.startLocalHub(id: "zone-a")
        world.maps.register(MapZoneInfo(name: "Vale", bounds: MapBounds(minX: -64, minZ: -64, maxX: 64, maxZ: 64)))
        world.maps.register(MapZoneInfo(name: "Westfold", bounds: MapBounds(minX: 64, minZ: -64, maxX: 448, maxZ: 64)))
        let tank = spawnPlayer(world, "Tank")
        let mage = spawnPlayer(world, "Mage", at: Vec3(300, 0, 10))
        #expect(world.social.login(tank).succeeded && world.social.login(mage).succeeded)
        #expect(world.social.perform(.groupInvite, as: "tank", target: "Mage")?.succeeded == true)
        #expect(world.social.perform(.groupAccept, as: "mage")?.succeeded == true)
        world.social.update()
        // In this world: the live entity.
        var party = world.mapMarkers(for: tank, options: MapMarkerOptions(kinds: [MapMarkerKind.party]))
        #expect(party.count == 1 && party[0].entity == mage && party[0].tracked)
        // Gone from this world (beyond relevance, another zone server): its group frame's position, labeled with its zone.
        world.despawn(mage)
        party = world.mapMarkers(for: tank, options: MapMarkerOptions(kinds: [MapMarkerKind.party]))
        let far = try #require(party.first)
        #expect(far.entity == nil && abs(far.position.x - 300) < 1e-3 && far.label == "Mage\nWestfold", "\(party)")
        // A party list passed in wins (the loot group path).
        #expect(world.mapMarkers(for: tank, options: MapMarkerOptions(kinds: [MapMarkerKind.party]), party: []).isEmpty)
    }

    // MARK: Widgets and the HUD

    @Test func theWorldMapKeepsMarkersOnItsImage() throws {
        let build = UIBuild(widgets: [UIBuildWidget(id: "worldMap", type: .worldMap, anchor: .topLeft, width: 600, height: 400, bind: "worldMap",
                                                    cellSize: 16, variant: "zone")])
        let view = UIBuildView(build)
        let ui = context(view)
        view.set("worldMap", .object([
            "zone": .string("Vale"), "current": .int(0), "player": .object(["x": .double(0), "z": .double(0), "heading": .double(0)]),
            "zones": .array([.object(["name": .string("Vale"), "bounds": .array([-100, -100, 100, 100].map { .double($0) }), "tileSize": .int(256), "zooms": .int(1)])]),
            "markers": .array([
                .object(["kind": .string("vendor"), "x": .double(50), "z": .double(0), "label": .string("Smith")]),
                .object(["kind": .string("vendor"), "x": .double(-300), "z": .double(0), "label": .string("Far Shop")]),
                .object(["kind": .string("party"), "x": .double(-300), "z": .double(-50), "label": .string("Mara")]),
            ]),
        ]))
        ui.layoutIfNeeded()
        let map = try #require(view.widget("worldMap") as? HUDWorldMap)
        let image = try #require(map.imageRect(map.projection))
        // The zone (200 m) fits the 400-point height: a 400 x 400 image in the middle of the 600-wide widget.
        #expect(abs(image.width - 400) < 1 && abs(image.x - (map.mapRect.x + 100)) < 1)
        let placed = map.placements(map.projection)
        #expect(!placed.contains { $0.marker.label == "Far Shop" }, "off the image and not tracked: hidden")
        let mara = try #require(placed.first { $0.marker.label == "Mara" })
        #expect(mara.clamped && mara.point.x >= image.x && mara.point.x <= image.x + 12, "on the image's west edge, not in the panel beside it")
        let smith = try #require(placed.first { $0.marker.label == "Smith" })
        #expect(!smith.clamped && image.contains(smith.point))
    }

    @Test func theMinimapClampsTrackedMarkersAndZooms() throws {
        let build = UIBuild(widgets: [UIBuildWidget(id: "minimap", type: .minimap, anchor: .topLeft, width: 200, height: 200, cornerRadius: 100,
                                                    bind: "minimap", cellSize: 14, variant: "north", mapRadius: 100)])
        #expect(build.validate().isEmpty, "\(build.validate())")
        let view = UIBuildView(build)
        let ui = context(view)
        view.set("minimap", .object([
            "player": .object(["x": .double(0), "z": .double(0), "heading": .double(0)]),
            "markers": .array([
                .object(["kind": .string("vendor"), "x": .double(50), "z": .double(0), "label": .string("Smith")]),
                .object(["kind": .string("vendor"), "x": .double(500), "z": .double(0), "label": .string("Far Shop")]),
                .object(["kind": .string("party"), "x": .double(0), "z": .double(-900), "label": .string("Mara")]),
            ]),
        ]))
        ui.layoutIfNeeded()
        let minimap = try #require(view.widget("minimap") as? HUDMinimap)
        #expect(minimap.isRound)
        let placed = minimap.placements()
        // Smith is 50 m east: half way to the rim, right of the middle.
        let smith = try #require(placed.first { $0.marker.label == "Smith" })
        #expect(!smith.clamped && near(smith.point, minimap.contentRect.center + Vec2(50, 0), 0.5))
        // The far vendor isn't tracked: not shown; Mara (party) sits on the rim to the north.
        #expect(!placed.contains { $0.marker.label == "Far Shop" })
        let mara = try #require(placed.first { $0.marker.label == "Mara" })
        #expect(mara.clamped && mara.point.y < minimap.contentRect.center.y - 80)
        // Zoom in: twice as many points per meter.
        let before = minimap.projection.scale
        minimap.zoom(by: 1)
        #expect(abs(minimap.projection.scale - before * 2) < 1e-4)
        // Rotating: facing east puts Smith straight up.
        var rotating = build
        rotating.widgets[0].variant = "rotating"
        view.load(rotating)
        view.set("minimap", .object([
            "player": .object(["x": .double(0), "z": .double(0), "heading": .double(Double.pi / 2)]),
            "markers": .array([.object(["kind": .string("vendor"), "x": .double(50), "z": .double(0), "label": .string("Smith")])]),
        ]))
        ui.layoutIfNeeded()
        let turned = try #require(view.widget("minimap") as? HUDMinimap)
        let up = try #require(turned.placements().first)
        #expect(near(up.point, turned.contentRect.center + Vec2(0, -50), 0.5))
        // Drawing a frame with no baked zone (backdrop, grid, markers) works without textures.
        let list = UIDrawList()
        list.beginFrame(framebufferSize: (1280, 720), scale: 1)
        ui.draw(into: list)
        #expect(list.stats.items > 10)
    }

    @Test func theGameplayHUDWritesMapValuesAndOpensTheWorldMap() throws {
        let world = World()
        world.maps.register(MapZoneInfo(name: "Vale", continent: "East", bounds: MapBounds(minX: -64, minZ: -64, maxX: 64, maxZ: 64),
                                        asset: "asset:00000000000000000000000000000001", tiles: ["0/0/0"],
                                        routes: [MapRoute(name: "Gryphon", points: [Vec2(0, 0), Vec2(40, 40)])]))
        world.maps.register(MapZoneInfo(name: "Westfold", continent: "East", bounds: MapBounds(minX: 64, minZ: -64, maxX: 192, maxZ: 64)))
        let player = spawnPlayer(world, "Doug", at: Vec3(10, 0, 10))
        let mara = spawnPlayer(world, "Mara", at: Vec3(20, 0, 0))
        world.setLootGroup(LootGroup(id: "g", members: ["doug", "mara"]))
        _ = world.spawn(Transform(position: Vec3(0, 0, 5)), Name("Smith"), Vendor(file: "Vendors/Smith.vendor"))
        world.propagateTransforms()
        world.updateMapDiscovery(dt: 1)
        let ui = UIContext.gameUI()
        let layer = GameUILayer(world: world)
        ui.root.addChild(layer.container)
        ui.setViewport(size: Vec2(1280, 720), scale: 1)
        let hud = GameplayHUD(world: world)
        hud.player = player
        layer.gameplayHUD = hud
        layer.show(UIBuild.mmoHud)
        hud.update(dt: 1.0 / 60)
        let minimap = try #require(hud.values["minimap"])
        #expect(minimap.text("zoneName") == "Vale")
        #expect(minimap["zone"]?.text("asset") == "asset:00000000000000000000000000000001")
        let kinds = (minimap["markers"]?.arrayItems ?? []).map { $0.text("kind") }
        #expect(kinds.contains("party") && kinds.contains("vendor"))
        #expect(hud.values["worldMap"] == nil)  // nothing reads it until the map is open
        _ = mara
        // M (toggleMap) opens the mmoMap window; its world map has both zones of the continent, the fog and the route.
        hud.handle(UIBuildEvent(name: "toggleMap", widget: "mapButton"))
        #expect(hud.isOpen("map"))
        hud.update(dt: 1.0 / 60)
        let map = try #require(hud.values["worldMap"])
        #expect(map.text("zone") == "Vale" && map.text("continent") == "East")
        let zones = map["zones"]?.arrayItems ?? []
        #expect(zones.map { $0.text("name") } == ["Vale", "Westfold"])
        #expect(!zones[0].text("discovered").isEmpty)
        #expect(zones[0]["routes"]?.arrayItems?.first?.text("name") == "Gryphon")
        // A click on the map pings there.
        hud.handle(UIBuildEvent(name: "worldMap", widget: "worldMap", value: .object([
            "action": .string("ping"), "bind": .string("worldMap"), "type": .string("worldMap"), "x": .double(12), "z": .double(-3)])))
        #expect(hud.map.pings.count == 1)
        hud.update(dt: 1.0 / 60)
        #expect((hud.values["minimap"]?["markers"]?.arrayItems ?? []).contains { $0.text("kind") == "ping" })
        // The keymap's toggleMap action closes it again.
        let actions = try #require(layer.keybindActions)
        #expect(actions.handle("toggleMap", layer: layer))
        #expect(!hud.isOpen("map"))
        // The default HUD has the real minimap where the placeholder was.
        #expect(UIBuild.mmoHud.widgets.contains { $0.type == .minimap && $0.bind == "minimap" })
        #expect(!UIBuild.mmoHud.widgets.contains { $0.id == "minimapSlot" })
        #expect(UIBuild.mmoMap.validate().isEmpty, "\(UIBuild.mmoMap.validate())")
        #expect(UIBuild.mmoHud.validate().isEmpty, "\(UIBuild.mmoHud.validate())")
    }
}
