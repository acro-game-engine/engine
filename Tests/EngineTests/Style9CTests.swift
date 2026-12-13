import Foundation
import Testing
@testable import Engine
@testable import EngineCore
@testable import EngineScene
@testable import EngineAssets
@testable import EngineMeshBuild

// Roadmap 9C: the project style. Assets/Project.style round trips; each builder's importer
// applies it (palette snapping, color ranges, roughness, metalness, edge wear, texel density,
// pixel art); the check reports the values that don't match with their fixes, `styleFixes`
// writes them into the files, and editing the style reimports what it styles. Scratch projects only.

private func scratch(_ name: String) -> URL {
    FileManager.default.temporaryDirectory.appendingPathComponent("Style9C-\(name)-\(UUID().uuidString)", isDirectory: true)
}

/// A palette style with every rule on.
private let style9C = ProjectStyle(
    preset: "stylized", colors: .palette,
    palette: ["red": StyleColor(hex: "#b23a30")!, "stone": StyleColor(hex: "#7d7468")!, "steel": StyleColor(hex: "#9aa3ad")!,
              "green": StyleColor(hex: "#00ff00")!],
    palettes: ["hair": ["brown": StyleColor(hex: "#5a3a22")!]],
    roughness: Vec2(0.4, 0.9), metalness: .binary, edgeWear: 0.5, texelDensity: 256,
    pixelArt: .init(pixelsPerUnit: 16, paletteLock: true), exclude: ["Legacy/*"])

private func rgb(_ hex: String) -> Vec3 { StyleColor(hex: hex)!.rgb }

private func near(_ a: Vec3, _ b: Vec3, _ tolerance: Float = 0.003) -> Bool { StyleColorMath.maxDifference(a, b) <= tolerance }

/// A scratch project with `files` (path under Assets/ → contents) and the style.
@MainActor private func project9C(_ name: String, style: ProjectStyle? = style9C, _ files: [String: String]) throws -> AssetDatabase {
    let project = try Project.create(at: scratch(name), name: name)
    for (path, text) in files {
        let url = project.url(forAssetPath: path)
        try FileManager.default.createDirectory(at: url.deletingLastPathComponent(), withIntermediateDirectories: true)
        try Data(text.utf8).write(to: url)
    }
    if let style { try style.fileData().write(to: project.url(forAssetPath: ProjectStyle.fileName)) }
    let database = AssetDatabase(project: project)
    database.scan()
    return database
}

@MainActor private func materials(_ database: AssetDatabase, _ path: String) -> [String: MaterialAsset] {
    var found: [String: MaterialAsset] = [:]
    for object in database.id(forPath: path).flatMap({ database.asset($0) })?.objects ?? [] {
        if case .material(let material) = object.value { found[object.name] = material }
    }
    return found
}

@MainActor private func textures(_ database: AssetDatabase, _ path: String) -> [String: TextureAsset] {
    var found: [String: TextureAsset] = [:]
    for object in database.id(forPath: path).flatMap({ database.asset($0) })?.objects ?? [] {
        if case .texture(let texture) = object.value { found[object.name] = texture }
    }
    return found
}

private let meshBuild9C = """
    {"parts": [
      {"name": "Body", "shape": "box", "color": [0.8, 0.2, 0.15], "roughness": 0.1, "metallic": 0.7},
      {"name": "Wall", "shape": "box", "position": [2, 0, 0], "look": "stone", "color": [0.5, 0.47, 0.42]},
      {"name": "Plain", "shape": "box", "position": [4, 0, 0], "look": "stone"}
    ]}
    """

@MainActor
@Suite struct Style9CTests {
    // MARK: The style file

    @Test func style9CFileRoundTrips() throws {
        let data = try style9C.fileData()
        #expect(try ProjectStyle.decode(data) == style9C)
        let text = String(decoding: data, as: UTF8.self)
        #expect(text.contains("\"#b23a30\"") && text.contains("\"metalness\" : \"binary\""))
        // Colors read as hex or [r, g, b]; every key is optional.
        let written = try ProjectStyle.decode(Data(##"{"palette": {"a": [1, 0, 0], "b": "#00f"}, "roughness": [0.2, 0.8]}"##.utf8))
        #expect(written.palette["a"]?.rgb == Vec3(1, 0, 0) && written.palette["b"]?.rgb == Vec3(0, 0, 1))
        #expect(written.colorMode == .palette && written.roughness == Vec2(0.2, 0.8))
        #expect(try ProjectStyle.decode(Data("{}".utf8)) == ProjectStyle())
        #expect(ProjectStyle().colorMode == .range)
        // Presets are valid styles.
        for preset in ProjectStylePreset.allCases {
            #expect(preset.style.problems().isEmpty, "\(preset): \(preset.style.problems())")
            #expect(try ProjectStyle.decode(preset.style.fileData()) == preset.style)
        }
        #expect(ProjectStylePreset.pixelArt.style.palette.count == 16)
        // Problems: unknown keys and presets, bad ranges.
        let bad = ProjectStyle(preset: "glossy", colors: .palette, roughness: Vec2(0.9, 0.2))
        let problems = bad.problems(json: .object(["colour": .string("red")]))
        #expect(problems.contains { $0.contains("unknown key 'colour'") })
        #expect(problems.contains { $0.contains("unknown preset 'glossy'") })
        #expect(problems.contains { $0.contains("roughness") })
        #expect(problems.contains { $0.contains("no palette") })
        // Exclusions.
        #expect(style9C.excludes("Legacy/Old.meshbuild") && !style9C.excludes("Models/Legacy.meshbuild"))
        #expect(ProjectStyle(exclude: ["Models/Rock.meshbuild", "Imported/"]).excludes("Imported/a/b.material"))
        #expect(ProjectStyle(exclude: ["*.proctex"]).excludes("Textures/Brick.proctex"))
    }

    @Test func style9CColorRules() throws {
        // Palette: nearest by OKLab, category palettes first.
        var visitor = StyleVisitor(style: style9C, asset: "a", writes: true)
        var color = Vec3(0.8, 0.2, 0.15)
        visitor.color(&color, at: ["color"])
        #expect(near(color, rgb("#b23a30")))
        var hair = Vec3(0.3, 0.2, 0.1)
        visitor.color(&hair, at: ["hair"], category: "hair")
        #expect(near(hair, rgb("#5a3a22")))
        var water = Vec3(0.1, 0.3, 0.6)
        visitor.color(&water, at: ["water"], category: "water", fallsBack: false)
        #expect(water == Vec3(0.1, 0.3, 0.6), "no water palette and no range: left alone")
        #expect(visitor.issues.map(\.rule) == [.palette, .palette])
        #expect(visitor.issues[0].message.contains("nearest is 'red'"))

        // Range: saturation and value clamped.
        let range = ProjectStyle(colors: .range, saturation: Vec2(0, 0.6), value: Vec2(0.2, 0.9))
        var ranged = StyleVisitor(style: range, asset: "a", writes: true)
        var vivid = Vec3(1, 0, 0)
        ranged.color(&vivid, at: ["c"])
        let hsv = StyleColorMath.hsv(vivid)
        #expect(abs(hsv.y - 0.6) < 0.01 && abs(hsv.z - 0.9) < 0.01)
        var fine = Vec3(0.5, 0.4, 0.3)
        ranged.color(&fine, at: ["d"])
        #expect(ranged.issues.count == 1 && ranged.issues[0].rule == .saturation)

        // Roughness, metalness, wear, texel density, pixel art.
        var surfaces = StyleVisitor(style: style9C, asset: "a", writes: true)
        var roughness: Float = 0.05, metal: Float = 0.6, plastic: Float = 0.3, wear: Float? = nil, side = 64
        surfaces.roughness(&roughness, at: ["r"])
        surfaces.metalness(&metal, at: ["m"])
        surfaces.metalness(&plastic, at: ["p"])
        surfaces.edgeWear(&wear, at: ["w"])
        surfaces.textureSide(&side, covering: 10, at: ["s"])
        #expect(roughness == 0.4 && metal == 1 && plastic == 0 && wear == 0.5 && side == 2048)
        #expect(surfaces.issues.first { $0.rule == .roughness }?.severity == .error)
        var auto = 0
        surfaces.textureSide(&auto, covering: 4, at: ["auto"])
        #expect(auto == 1024 && surfaces.issues.filter { $0.rule == .texelDensity }.count == 1, "automatic sizes take the density silently")
        #expect(style9C.textureResolution(covering: 1.2) == 256 && style9C.textureResolution(covering: 100) == 2048)
        #expect(ProjectStyle().textureResolution(covering: 1) == nil)

        var ppu: Float = 8, pivot = Vec2(0.3, 0)
        var palette = [PixelColor(hex: 0xff1010), PixelColor(hex: 0x00ff00)]
        surfaces.pixelsPerUnit(&ppu, at: ["pixelsPerUnit"])
        surfaces.pixelPivot(&pivot, width: 10, height: 10, at: ["pivot"])
        surfaces.pixelPalette(&palette, at: ["palette"])
        #expect(ppu == 16 && pivot == Vec2(0.3, 0), "3 of 10 pixels is on the grid")
        surfaces.pixelPivot(&pivot, width: 16, height: 16, at: ["pivot"])
        #expect(pivot == Vec2(0.3125, 0))
        #expect(palette == [PixelColor(hex: 0xb23a30), PixelColor(hex: 0x00ff00)])
    }

    // MARK: Hooks

    @Test func style9CMeshBuildHook() throws {
        let database = try project9C("mesh", ["Models/Prop.meshbuild": meshBuild9C, "Legacy/Prop.meshbuild": meshBuild9C])
        defer { try? FileManager.default.removeItem(at: database.project.root) }
        let found = materials(database, "Models/Prop.meshbuild")
        let body = try #require(found["Body"])
        let red = StyleColorMath.linear(rgb("#b23a30"))
        #expect(near(Vec3(body.baseColor.x, body.baseColor.y, body.baseColor.z), red))
        #expect(body.roughness == 0.4 && body.metallic == 1)
        // Look parts: worn edges from the style's edge wear, look textures at its texel density (stone: 1.2 m → 256 px).
        let wall = try #require(found["Wall"])
        #expect(wall.edgeWear != nil)
        let plain = try #require(found["Plain"])
        #expect(plain.edgeWear != nil)
        let looks = textures(database, "Models/Prop.meshbuild")
        #expect(looks.keys.contains { $0.contains("256px") }, "\(looks.keys.sorted())")
        #expect(looks.values.allSatisfy { $0.width == 256 })
        // Excluded files keep their own look.
        let legacy = try #require(materials(database, "Legacy/Prop.meshbuild")["Body"])
        #expect(legacy.roughness == 0.1 && legacy.metallic == 0.7)
    }

    @Test func style9CMaterialTextureClothGroomAndPathHooks() throws {
        let database = try project9C("surfaces", [
            "Materials/Paint.material": ##"{"shading": "pbr", "baseColor": [0.6, 0.05, 0.03, 1], "roughness": 0.05, "metallic": 0.2}"##,
            "Textures/Check.proctex": ##"{"generator": "checker", "width": 8, "height": 8, "columns": 2, "rows": 2, "colorA": [0.85, 0.2, 0.2], "colorB": [0.5, 0.47, 0.42]}"##,
            "Cloth/Cape.cloth": ##"{"shape": "cape", "color": [0.7, 0.15, 0.1], "roughness": 0.99}"##,
            "Grooms/Hair.groom": ##"{"rootColor": [0.3, 0.2, 0.1], "tipColor": [0.4, 0.25, 0.15]}"##,
        ])
        defer { try? FileManager.default.removeItem(at: database.project.root) }
        let red = StyleColorMath.linear(rgb("#b23a30"))
        let paint = try #require(materials(database, "Materials/Paint.material").values.first)
        #expect(near(Vec3(paint.baseColor.x, paint.baseColor.y, paint.baseColor.z), red) && paint.roughness == 0.4 && paint.metallic == 0)

        let check = try #require(textures(database, "Textures/Check.proctex")["Check"]).image
        let first = Vec3(Float(check.pixels[0]), Float(check.pixels[1]), Float(check.pixels[2])) / 255
        #expect(near(first, rgb("#b23a30"), 2 / 255) || near(first, rgb("#7d7468"), 2 / 255), "\(first)")

        let cape = try #require(materials(database, "Cloth/Cape.cloth")["cloth"])
        #expect(near(Vec3(cape.baseColor.x, cape.baseColor.y, cape.baseColor.z), red) && cape.roughness == 0.9)

        let fur = try #require(materials(database, "Grooms/Hair.groom")["fur"])
        #expect(near(Vec3(fur.baseColor.x, fur.baseColor.y, fur.baseColor.z), StyleColorMath.linear(rgb("#5a3a22"))), "the hair palette")

        // Characters and paths style through the same fields (their importers call the same hook).
        var character = CharacterBuild(colors: CharacterColors(skin: Vec3(0.9, 0.2, 0.1), body: Vec3(0.5, 0.47, 0.42)))
        character.attachments = [CharacterAttachment(name: "Hat", asset: "Models/Prop.meshbuild", color: Vec3(0.6, 0.64, 0.7))]
        let changes = character.applyStyle(style9C, asset: "Characters/Hero.character")
        #expect(near(character.colors.skin!, rgb("#b23a30")) && near(character.colors.body!, rgb("#7d7468")))
        #expect(near(character.attachments[0].color!, rgb("#9aa3ad")))
        #expect(changes.map(\.field).sorted() == ["attachments[0].color", "colors.body", "colors.skin"])
        var path = PathBuild()
        path.profiles = [PathProfile()]
        path.profiles[0].roughness = 0.1
        path.applyStyle(style9C)
        #expect(path.profiles[0].roughness == 0.4)
    }

    @Test func style9CPixelArtAndTerrainHooks() throws {
        let sprite = ##"{"width": 4, "height": 4, "palette": ["#00ff00", "#ff1010"], "pixelsPerUnit": 8, "pivot": [0.3, 0], "layers": [{"name": "Art", "cels": [["1122", "1122", "1122", "1122"]]}]}"##
        let terrain = ##"{"size": [4, 4], "resolution": 9, "layers": [{"name": "Ground", "color": [0.5, 0.47, 0.42]}]}"##
        let database = try project9C("pixels", ["Sprites/Hero.sprite": sprite, "Levels/Ground.terrain": terrain])
        defer { try? FileManager.default.removeItem(at: database.project.root) }
        // The importer's texture and the sheet games draw both follow the style.
        let sheet = try #require(database.spriteSheet(path: "Sprites/Hero.sprite"))
        #expect(sheet.pixelsPerUnit == 16 && sheet.pivot == Vec2(0.25, 0))
        let corner = (sheet.extrude * sheet.image.width + sheet.extrude) * 4
        #expect(Array(sheet.image.pixels[corner..<corner + 3]) == [0xb2, 0x3a, 0x30])
        let texture = try #require(textures(database, "Sprites/Hero.sprite").values.first).image
        #expect(Array(texture.pixels[corner..<corner + 3]) == [0xb2, 0x3a, 0x30])
        // The terrain's automatic albedo bakes at 256 px/m x 4 m.
        let albedo = textures(database, "Levels/Ground.terrain").values.map(\.width)
        #expect(albedo.contains(1024), "\(albedo)")
    }

    // MARK: Check and apply

    @Test func style9CCheckFindsMismatchesAndApplyFixesThem() throws {
        let sprite = ##"{"width": 4, "height": 4, "palette": ["#ff1010"], "pixelsPerUnit": 8, "pivot": [0.3, 0]}"##
        let database = try project9C("check", [
            "Models/Prop.meshbuild": meshBuild9C, "Legacy/Prop.meshbuild": meshBuild9C, "Sprites/Hero.sprite": sprite,
            "Materials/Fine.material": ##"{"shading": "pbr", "baseColor": [0.4452, 0.04231, 0.02956, 1], "roughness": 0.5}"##,
        ])
        defer { try? FileManager.default.removeItem(at: database.project.root) }
        let report = database.styleCheck()
        #expect(report.checked == 3 && report.excluded == ["Legacy/Prop.meshbuild"])
        func issue(_ asset: String, _ field: String) -> StyleIssue? { report.issues.first { $0.asset == asset && $0.field == field } }
        let color = try #require(issue("Models/Prop.meshbuild", "parts[0].color"))
        #expect(color.rule == .palette && color.severity >= .warning && color.message.contains("'red'"))
        #expect(issue("Models/Prop.meshbuild", "parts[0].roughness")?.fix == .double(0.4))
        #expect(issue("Models/Prop.meshbuild", "parts[0].metallic")?.rule == .metalness)
        #expect(issue("Models/Prop.meshbuild", "parts[1].color")?.rule == .palette)
        #expect(issue("Models/Prop.meshbuild", "parts[2].color") == nil, "a look's own color is left alone")
        #expect(issue("Models/Prop.meshbuild", "parts[2].wear")?.severity == .info)
        #expect(issue("Sprites/Hero.sprite", "pixelsPerUnit")?.severity == .error)
        #expect(issue("Sprites/Hero.sprite", "pivot")?.rule == .pixelGrid)
        #expect(issue("Sprites/Hero.sprite", "palette[0]")?.rule == .paletteLock)
        #expect(!report.issues.contains { $0.asset == "Materials/Fine.material" }, "\(report.issues.filter { $0.asset == "Materials/Fine.material" })")
        #expect(report.summary.contains("2 of 3"))
        #expect(report.issues.first!.severity == .error, "sorted worst first")

        // Fixes go into the files' JSON at the issues' paths; the rest of the file stays.
        let roughnessOnly = database.styleFixes(rules: [.roughness])
        #expect(roughnessOnly.count == 1 && roughnessOnly[0].issues.allSatisfy { $0.rule == .roughness })
        let fixes = database.styleFixes()
        #expect(fixes.map(\.path) == ["Models/Prop.meshbuild", "Sprites/Hero.sprite"])
        for fix in fixes { try fix.new.write(to: database.project.url(forAssetPath: fix.path)) }
        _ = database.refresh()
        #expect(database.styleCheck().issues.isEmpty, "\(database.styleCheck().issues.map(\.message))")
        let fixed = try JSONDecoder().decode(JSONValue.self, from: Data(contentsOf: database.project.url(forAssetPath: "Models/Prop.meshbuild")))
        guard case .object(let file) = fixed, case .array(let parts)? = file["parts"], case .object(let plain) = parts[2] else {
            Issue.record("not a mesh build: \(fixed)")
            return
        }
        #expect(plain["wear"] == .double(0.5) && plain["color"] == nil && plain["segments"] == nil, "only the fixes are added")
        // A check against another style, without writing it.
        #expect(database.styleCheck(style: ProjectStylePreset.lowPoly.style).issues.contains { $0.rule == .metalness })
        #expect(database.styleCheck(style: ProjectStyle(colors: .free)).issues.isEmpty)
    }

    @Test func style9CEditingTheStyleReimportsWhatItStyles() throws {
        let database = try project9C("reimport", style: nil, ["Models/Prop.meshbuild": meshBuild9C])
        defer { try? FileManager.default.removeItem(at: database.project.root) }
        #expect(materials(database, "Models/Prop.meshbuild")["Body"]?.roughness == 0.1)
        #expect(database.styleCheck().checked == 0, "no style, nothing to check")
        let warnings = try database.writeProjectStyle(style9C)
        #expect(warnings.isEmpty, "\(warnings)")
        #expect(database.projectStyle() == style9C)
        #expect(materials(database, "Models/Prop.meshbuild")["Body"]?.roughness == 0.4)
        var checkOnly = style9C
        checkOnly.applyOnImport = false
        try database.writeProjectStyle(checkOnly)
        #expect(materials(database, "Models/Prop.meshbuild")["Body"]?.roughness == 0.1)
        #expect(!database.styleCheck().issues.isEmpty)
        // A bad style file imports with warnings.
        var bad = style9C
        bad.preset = "glossy"
        #expect(try database.writeProjectStyle(bad).contains { $0.contains("unknown preset") })
        try database.writeProjectStyle(nil)
        #expect(database.projectStyle() == nil)
        #expect(materials(database, "Models/Prop.meshbuild")["Body"]?.roughness == 0.1)
    }

    @Test func style9CCookShipsTheStyle() throws {
        #expect(AssetCooker.shippedAsWritten.contains(ProjectStyleImporter().name))
        #expect(AssetImporterRegistry.builtIn.importer(forExtension: "style")?.name == "style")
    }
}
