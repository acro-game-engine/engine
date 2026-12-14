import Foundation
import Testing
@testable import Engine
@testable import EngineCore
@testable import EngineScene
@testable import EngineAssets
@testable import EngineMeshBuild

// `include` parts outside the mesh build importer (MeshBuildInclude.swift): character
// attachments, terrain scatter, grid map pieces and the runtime appearance system read included
// builds, as dependencies where they import, so editing an included file reimports them.

private func makeProject() throws -> Project {
    let url = FileManager.default.temporaryDirectory.appendingPathComponent("MeshBuildIncludeConsumersTests-\(UUID().uuidString)", isDirectory: true)
    return try Project.create(at: url, name: "MeshBuildIncludeConsumers")
}

private func include(_ name: String, _ build: String, position: Vec3 = .zero) -> MeshBuildPart {
    var part = MeshBuildPart(name: name, shape: .include, position: position)
    part.build = build
    return part
}

private func names(_ node: PrefabNode) -> [String] { [node.name] + node.children.flatMap(names) }

@Suite struct MeshBuildIncludeConsumersTests {
    /// Gem.meshbuild (one part, or two after `edit`) and Crown.meshbuild including it.
    @MainActor private func makeCrown(_ database: AssetDatabase) throws -> AssetID {
        let gem = try database.createMeshBuild(MeshBuild(parts: [MeshBuildPart(name: "Stone", shape: .sphere, size: Vec3(repeating: 0.05))]),
                                               at: "Props/Gem.meshbuild")
        try database.createMeshBuild(MeshBuild(parts: [
            MeshBuildPart(name: "Band", shape: .torus, size: Vec3(0.3, 0.05, 0.3)),
            include("Gem", "Props/Gem.meshbuild", position: Vec3(0, 0.05, 0.15)),
        ]), at: "Props/Crown.meshbuild")
        return gem
    }

    @MainActor private func addSetting(_ database: AssetDatabase, gem: AssetID) throws {
        try database.writeMeshBuild(MeshBuild(parts: [
            MeshBuildPart(name: "Stone", shape: .sphere, size: Vec3(repeating: 0.05)),
            MeshBuildPart(name: "Setting", shape: .cylinder, size: Vec3(0.06, 0.01, 0.06)),
        ]), to: gem)
        database.refreshAsync()
        database.waitForAll()
    }

    @MainActor @Test func characterAttachmentDrawsIncludesAndReimportsWhenTheyChange() throws {
        SkeletalAnimation.registerComponents()
        let project = try makeProject()
        defer { try? FileManager.default.removeItem(at: project.root) }
        let database = AssetDatabase(project: project)
        let gem = try makeCrown(database)
        let id = try database.createCharacter(CharacterBuild(), at: "hero.character")
        let warnings = try database.writeCharacter(CharacterBuild(attachments: [CharacterAttachment(name: "Crown", bone: "head", asset: "Props/Crown.meshbuild")]),
                                                   to: id)
        #expect(!warnings.contains { $0.contains("include") }, "\(warnings)")
        func meshes() -> [String] { (database.record(id)?.objects ?? []).filter { $0.kind == .mesh }.map(\.name).sorted() }
        #expect(meshes().contains("Crown Gem/Stone"), "\(meshes())")

        try addSetting(database, gem: gem)
        #expect(meshes().contains("Crown Gem/Setting"), "editing the included build reimports the character: \(meshes())")
    }

    @MainActor @Test func aCycleThroughACharacterAttachmentWarnsOnce() throws {
        SkeletalAnimation.registerComponents()
        let project = try makeProject()
        defer { try? FileManager.default.removeItem(at: project.root) }
        let database = AssetDatabase(project: project)
        try database.createMeshBuild(MeshBuild(parts: [MeshBuildPart(name: "A Box"), include("B", "Loop/B.meshbuild")]), at: "Loop/A.meshbuild")
        try database.createMeshBuild(MeshBuild(parts: [MeshBuildPart(name: "B Box"), include("A", "Loop/A.meshbuild")]), at: "Loop/B.meshbuild")
        let id = try database.createCharacter(CharacterBuild(), at: "hero.character")
        let warnings = try database.writeCharacter(CharacterBuild(attachments: [CharacterAttachment(name: "Loop", bone: "head", asset: "Loop/A.meshbuild")]),
                                                   to: id)
        #expect(warnings.filter { $0.contains("includes itself") }.count == 1, "\(warnings)")
        let meshes = (database.record(id)?.objects ?? []).filter { $0.kind == .mesh }.map(\.name)
        #expect(meshes.contains("Loop A Box") && meshes.contains("Loop B/B Box"), "nested once, then the loop is skipped: \(meshes)")
    }

    @MainActor @Test func terrainScatterDrawsIncludesAndReimportsWhenTheyChange() throws {
        let project = try makeProject()
        defer { try? FileManager.default.removeItem(at: project.root) }
        let database = AssetDatabase(project: project)
        let gem = try makeCrown(database)
        var terrain = Terrain.generated(size: Vec2(16, 16), resolution: 9, seed: 1)
        terrain.scatter = [TerrainScatter(name: "Crowns", asset: "Props/Crown.meshbuild", density: 1, maxSlope: 90, maxCount: 2)]
        let terrainID = try database.createTerrain(terrain, at: "Maps/field.terrain")
        database.refreshAsync()
        database.waitForAll()
        func crown() throws -> PrefabNode {
            try #require(database.prefab(AssetReference(terrainID))?.roots.first?.children.last?.children.first?.children.first)
        }
        let first = names(try crown())
        #expect(first.contains("Gem/Stone"), "\(first)")
        let stone = try #require(try crown().children.first { $0.name == "Gem/Stone" })
        #expect(stone.mesh?.asset != nil, "it draws the included build's imported mesh")

        try addSetting(database, gem: gem)
        let second = names(try crown())
        #expect(second.contains("Gem/Setting"), "editing the included build reimports the terrain: \(second)")
    }

    @MainActor @Test func gridMapPieceDrawsIncludesAndReimportsWhenTheyChange() throws {
        let project = try makeProject()
        defer { try? FileManager.default.removeItem(at: project.root) }
        let database = AssetDatabase(project: project)
        let gem = try makeCrown(database)
        var map = GridMap(pieces: [GridPiece(name: "Crown", asset: "Props/Crown.meshbuild")])
        map.paint("Crown", at: [GridCoord(0, 0, 0)])
        let mapID = try database.createGridMap(map, at: "Levels/crowns.gridmap")
        #expect(database.record(mapID)?.importError == nil)
        func cell() throws -> [String] {
            let chunk = try #require(database.prefab(AssetReference(mapID))?.roots.first?.children.first?.children.first)
            return names(try #require(chunk.children.first { $0.name == "Crown 0,0,0" }))
        }
        let first = try cell()
        #expect(first.contains("Gem/Stone"), "\(first)")

        try addSetting(database, gem: gem)
        let second = try cell()
        #expect(second.contains("Gem/Setting"), "editing the included build reimports the map: \(second)")
    }

    @MainActor @Test func projectAssetsReadIncludesOutsideImports() throws {
        let project = try makeProject()
        defer { try? FileManager.default.removeItem(at: project.root) }
        let database = AssetDatabase(project: project)
        let gem = try makeCrown(database)
        let crown = MeshBuild(parts: [MeshBuildPart(name: "Band"), include("Gem", "asset:\(gem)")])
        let expansion = database.withMeshBuildIncludes { crown.expansion() }
        #expect(expansion.build.parts.map(\.name).contains("Gem/Stone") && expansion.warnings.isEmpty, "\(expansion.warnings)")
        // The runtime character assembly's geometry (CharacterAssembly.swift) follows edits of included files.
        let before = database.withMeshBuildIncludes { CharacterAssembler.geometry(of: crown) }.map(\.name)
        #expect(before.contains("Gem/Stone"), "\(before)")
        try addSetting(database, gem: gem)
        let after = database.withMeshBuildIncludes { CharacterAssembler.geometry(of: crown) }.map(\.name)
        #expect(after.contains("Gem/Setting"), "\(after)")
    }

    @Test func withoutALoaderOneWarningNamesTheCallerAndWhatToDo() {
        let build = MeshBuild(parts: [include("Wheel", "Props/Wheel.meshbuild"), include("Spare", "Props/Wheel.meshbuild")])
        let warnings = build.expansion().warnings
        #expect(warnings.count == 1, "\(warnings)")
        #expect(warnings.first.map { $0.contains("no include loader") && $0.contains("MeshBuildIncludeConsumersTests.swift")
            && $0.contains("withMeshBuildIncludes") && $0.contains("'Wheel'") && $0.contains("'Spare'") } == true, "\(warnings)")
    }
}
