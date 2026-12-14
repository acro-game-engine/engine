import Foundation
import Testing
@testable import Engine
@testable import EngineCore
@testable import EngineScene
@testable import EngineAssets
@testable import EngineMeshBuild

// Relative placement (MeshBuildAttach.swift) and sub-builds (MeshBuildInclude.swift): attach,
// anchors, repeat along a path and over a surface, include.

private func close(_ a: Vec3, _ b: Vec3, _ tolerance: Float = 0.003) -> Bool { length(a - b) <= tolerance }

private func part(_ build: MeshBuild, _ name: String) -> MeshBuildPart? { build.parts.first { $0.name == name } }

private func box(_ name: String, position: Vec3 = .zero, size: Vec3 = Vec3(1, 1, 1)) -> MeshBuildPart {
    MeshBuildPart(name: name, shape: .box, position: position, size: size)
}

@Suite struct MeshBuildAttachTests {
    @Test func attachPutsAPartOnTheTargetsSurface() throws {
        var knob = MeshBuildPart(name: "Knob", shape: .sphere, size: Vec3(0.2, 0.2, 0.2))
        knob.attach = MeshBuildAttach(to: "Body", from: .named("right"))
        let build = MeshBuild(parts: [box("Body", position: Vec3(0, 0.5, 0)), knob])
        let expansion = build.expansion()
        #expect(expansion.warnings.isEmpty, "\(expansion.warnings)")
        let placed = try #require(part(expansion.build, "Knob"))
        #expect(close(placed.position, Vec3(0.5, 0.5, 0)), "\(placed.position)")
        #expect(placed.attach == nil && expansion.attached.count == 1)
        let report = expansion.attached[0]
        #expect(report.to == "Body" && close(report.normal, Vec3(1, 0, 0)) && close(report.point, Vec3(0.5, 0.5, 0)))

        // flush: the sphere's own nearest point touches the face; offset moves along the normal.
        var flush = build
        flush.parts[1].attach?.flush = true
        #expect(close(part(flush.expanded(), "Knob")!.position, Vec3(0.6, 0.5, 0)))
        var sunk = build
        sunk.parts[1].attach?.offset = -0.05
        #expect(close(part(sunk.expanded(), "Knob")!.position, Vec3(0.45, 0.5, 0)))

        // at: fractions across the target seen from the side ([z, y] from the right).
        var low = build
        low.parts[1].attach?.at = .fractions(Vec2(0.5, 0.25))
        #expect(close(part(low.expanded(), "Knob")!.position, Vec3(0.5, 0.25, 0)), "\(part(low.expanded(), "Knob")!.position) \(low.expansion().warnings)")

        // It follows edits to the target.
        var wider = build
        wider.parts[0].size = Vec3(2, 1, 1)
        #expect(close(part(wider.expanded(), "Knob")!.position, Vec3(1, 0.5, 0)))
    }

    @Test func attachToTheParentWorksInTheParentsSpace() throws {
        var lamp = MeshBuildPart(name: "Lamp", shape: .cylinder, parent: "Post", size: Vec3(0.2, 0.2, 0.2))
        lamp.attach = MeshBuildAttach(flush: true)  // default: the parent, from the top
        let build = MeshBuild(parts: [box("Post", position: Vec3(1, 1, 0), size: Vec3(0.2, 2, 0.2)), lamp])
        let placed = try #require(part(build.expanded(), "Lamp"))
        #expect(close(placed.position, Vec3(0, 1.1, 0)), "in the post's space: \(placed.position)")
    }

    @Test func alignTurnsTheAxisToTheNormalThenAppliesRotation() throws {
        var bolt = MeshBuildPart(name: "Bolt", shape: .cylinder, rotation: Vec3(0, 45, 0), size: Vec3(0.05, 0.1, 0.05))
        bolt.attach = MeshBuildAttach(to: "Plate", from: .named("front"), align: "normal", flush: true)
        let build = MeshBuild(parts: [box("Plate", position: Vec3(0, 1, 0), size: Vec3(1, 1, 0.02)), bolt])
        let placed = try #require(part(build.expanded(), "Bolt"))
        let q = Quat(eulerDegrees: placed.rotation)
        #expect(close(q * Vec3(0, 1, 0), Vec3(0, 0, -1)), "+Y points out of the front face: \(q * Vec3(0, 1, 0))")
        #expect(close(placed.position, Vec3(0, 1, -0.06)), "flush: half its height out of the face: \(placed.position)")
        // The written rotation spins it about the normal: its +X isn't on a world axis.
        let x = q * Vec3(1, 0, 0)
        #expect(abs(abs(x.x) - 0.7071) < 0.01, "\(x)")
        #expect(build.expansion().attached[0].rotation != nil)
    }

    @Test func missesAndBadTargetsWarnAndKeepTheWrittenPlace() throws {
        var a = MeshBuildPart(name: "A", shape: .box, position: Vec3(5, 5, 5), size: Vec3(0.1, 0.1, 0.1))
        a.attach = MeshBuildAttach(to: "Body", from: .named("front"), at: .fractions(Vec2(1.5, 0.5)))
        var b = MeshBuildPart(name: "B", shape: .box, position: Vec3(7, 7, 7))
        b.attach = MeshBuildAttach(to: "Bodyy")
        let build = MeshBuild(parts: [box("Body", position: Vec3(0, 0.5, 0)), a, b])
        let expansion = build.expansion()
        #expect(part(expansion.build, "A")!.position == Vec3(5, 5, 5) && part(expansion.build, "B")!.position == Vec3(7, 7, 7))
        #expect(expansion.warnings.contains { $0.contains("'A'") && $0.contains("misses 'Body'") }, "\(expansion.warnings)")
        #expect(expansion.warnings.contains { $0.contains("'Bodyy' doesn't exist") && $0.contains("'Body'") }, "\(expansion.warnings)")

        // A loop of attachments warns instead of hanging.
        var c = box("C"), d = box("D")
        c.attach = MeshBuildAttach(to: "D")
        d.attach = MeshBuildAttach(to: "C")
        let loop = MeshBuild(parts: [c, d]).expansion()
        #expect(loop.warnings.filter { $0.contains("depends on itself") }.count == 2, "\(loop.warnings)")
    }

    @Test func attachingIsDoneBeforeMirrorAndChainsInOrder() throws {
        // The handle attaches to a body that is itself attached on top of a base; mirrored copies attach mirrored.
        var body = box("Body", size: Vec3(1, 1, 1))
        body.attach = MeshBuildAttach(to: "Base", flush: true)
        var handle = MeshBuildPart(name: "Handle Right", shape: .sphere, size: Vec3(0.2, 0.2, 0.2))
        handle.attach = MeshBuildAttach(to: "Body", from: .named("right"))
        handle.mirror = [.x]
        let build = MeshBuild(parts: [handle, body, box("Base", position: Vec3(0, 0.1, 0), size: Vec3(2, 0.2, 2))])
        let out = build.expanded()
        #expect(close(part(out, "Body")!.position, Vec3(0, 0.7, 0)))
        #expect(close(part(out, "Handle Right")!.position, Vec3(0.5, 0.7, 0)))
        #expect(close(part(out, "Handle Left")!.position, Vec3(-0.5, 0.7, 0)))
    }

    @Test func anchorsNamePointsAndCopiesCarryThem() throws {
        var lid = MeshBuildPart(name: "Lid", shape: .cylinder, position: Vec3(0, 1, 0), size: Vec3(0.6, 0.1, 0.6))
        lid.anchors = ["Knob": MeshBuildAnchor(position: Vec3(0, 0.05, 0)), "Side": MeshBuildAnchor(position: Vec3(0.3, 0, 0), normal: Vec3(1, 0, 0))]
        var knob = MeshBuildPart(name: "Knob", shape: .sphere, size: Vec3(0.1, 0.1, 0.1))
        knob.attach = MeshBuildAttach(to: "Lid.Knob")
        var tab = MeshBuildPart(name: "Tab", shape: .box, parent: "Lid", size: Vec3(0.02, 0.1, 0.02))
        tab.attach = MeshBuildAttach(at: .anchor("Side"), align: "normal")  // the parent's anchor
        var leg = MeshBuildPart(name: "Leg Left", shape: .box, position: Vec3(-0.5, 0.5, 0), size: Vec3(0.1, 1, 0.1))
        leg.anchors = ["Foot": MeshBuildAnchor(position: Vec3(-0.05, -0.5, 0))]
        leg.mirror = [.x]
        var shoe = MeshBuildPart(name: "Shoe", shape: .box, size: Vec3(0.1, 0.1, 0.2))
        shoe.attach = MeshBuildAttach(to: "Leg Right.Foot")
        let build = MeshBuild(parts: [lid, knob, tab, leg, shoe])
        let expansion = build.expansion()
        #expect(expansion.warnings.isEmpty, "\(expansion.warnings)")
        #expect(close(part(expansion.build, "Knob")!.position, Vec3(0, 1.05, 0)))
        let placedTab = part(expansion.build, "Tab")!
        #expect(close(placedTab.position, Vec3(0.3, 0, 0)) && close(Quat(eulerDegrees: placedTab.rotation) * Vec3(0, 1, 0), Vec3(1, 0, 0)))
        #expect(close(part(expansion.build, "Shoe")!.position, Vec3(0.55, 0, 0)), "the mirrored leg's foot is reflected")
        #expect(part(expansion.build, "Leg Right")?.anchors?["Foot"] != nil, "copies carry their anchors")

        var unknown = build
        unknown.parts[1].attach = MeshBuildAttach(to: "Lid.Handle")
        #expect(unknown.expansion().warnings.contains { $0.contains("no anchor 'Handle'") && $0.contains("'Knob'") })
    }

    @Test func repeatAlongAPathSpacesCopiesEvenly() throws {
        var post = MeshBuildPart(name: "Post", shape: .box, size: Vec3(0.1, 1, 0.1))
        post.repetition = MeshBuildRepeat(count: 5)
        post.repetition?.along = MeshBuildRepeatAlong(path: [Vec3(0, 0.5, 0), Vec3(4, 0.5, 0)])
        let build = MeshBuild(parts: [post])
        let expansion = build.expansion()
        #expect(expansion.copies == ["Post 2", "Post 3", "Post 4", "Post 5"])
        for (k, name) in ["Post", "Post 2", "Post 3", "Post 4", "Post 5"].enumerated() {
            #expect(close(part(expansion.build, name)!.position, Vec3(Float(k), 0.5, 0)), "\(name)")
        }
        #expect(expansion.patterns == [MeshBuildPatternReport(part: "Post", kind: "along", count: 5, spacing: 1)])

        var spaced = build
        spaced.parts[0].repetition?.along?.spacing = 0.5
        #expect(spaced.expansion().patterns.first?.count == 9)

        // Along a closed sweep ring, turned with it: +X follows the path.
        var ring = MeshBuildPart(name: "Ring", shape: .sweep, position: Vec3(0, 1, 0))
        ring.path = (0..<8).map { k in let a = Float(k) / 8 * 2 * .pi; return Vec3(cosf(a), 0, sinf(a)) }
        ring.closed = true
        var stud = MeshBuildPart(name: "Stud", shape: .box, size: Vec3(0.2, 0.05, 0.05))
        stud.repetition = MeshBuildRepeat(count: 6)
        stud.repetition?.along = MeshBuildRepeatAlong(part: "Ring", align: true)
        let studs = MeshBuild(parts: [ring, stud]).expanded().parts.filter { $0.name.hasPrefix("Stud") }
        #expect(studs.count == 6)
        for s in studs {
            let r = length(Vec3(s.position.x, 0, s.position.z))
            #expect(abs(r - 1) < 0.03 && abs(s.position.y - 1) < 1e-3, "\(s.name) at \(s.position)")
            let x = Quat(eulerDegrees: s.rotation) * Vec3(1, 0, 0)
            #expect(abs(dot(x, normalize(Vec3(s.position.x, 0, s.position.z)))) < 0.1, "\(s.name) runs along the ring")
        }
    }

    @Test func repeatOnSpreadsCopiesOverASurface() throws {
        var bolt = MeshBuildPart(name: "Bolt", shape: .cylinder, size: Vec3(0.04, 0.02, 0.04))
        bolt.repetition = MeshBuildRepeat(count: 12)
        bolt.repetition?.on = MeshBuildRepeatOn(part: "Plate", seed: 3, flush: true, facing: .named("top"))
        let build = MeshBuild(parts: [box("Plate", position: Vec3(0, 0.01, 0), size: Vec3(1, 0.02, 1)), bolt])
        let out = build.expansion()
        #expect(out.warnings.isEmpty, "\(out.warnings)")
        let bolts = out.build.parts.filter { $0.name.hasPrefix("Bolt") }
        #expect(bolts.count == 12)
        for b in bolts {
            #expect(abs(b.position.y - 0.03) < 1e-3 && abs(b.position.x) <= 0.5 && abs(b.position.z) <= 0.5, "\(b.name) \(b.position)")
        }
        var least: Float = .infinity
        for i in bolts.indices { for j in bolts.indices where j > i { least = min(least, length(bolts[i].position - bolts[j].position)) } }
        #expect(least > 0.12, "evenly spread, not clumped: \(least)")
        // The same seed gives the same spots; another seed others.
        #expect(build.expanded() == out.build)
        var other = build
        other.parts[1].repetition?.on?.seed = 4
        #expect(other.expanded().parts.filter { $0.name.hasPrefix("Bolt") }.map(\.position) != bolts.map(\.position))

        // spacing fits as many as the area holds; a region limits where.
        var spaced = build
        spaced.parts[1].repetition?.on = MeshBuildRepeatOn(part: "Plate", spacing: 0.25, facing: .named("top"))
        spaced.parts[1].repetition?.on?.region = MeshBuildRegion(min: Vec3(0, -1, -1), max: Vec3(1, 1, 1))
        let spread = spaced.expansion()
        let count = try #require(spread.patterns.first?.count)
        #expect(count >= 4 && count <= 16, "\(count)")
        #expect(spread.build.parts.filter { $0.name.hasPrefix("Bolt") }.allSatisfy { $0.position.x >= -1e-3 })
    }

    @Test func repeatOnWorksInsideSculptsAndNamesLikeRepeats() throws {
        var stone = MeshBuildPart(name: "Stone", shape: .sphere, parent: "Wall", size: Vec3(0.2, 0.2, 0.2))
        stone.repetition = MeshBuildRepeat(count: 5)
        stone.repetition?.on = MeshBuildRepeatOn(part: "Core", seed: 1, facing: .named("front"))
        let wall = MeshBuildPart(name: "Wall", shape: .sculpt, position: Vec3(0, 1, 0))
        let core = MeshBuildPart(name: "Core", shape: .box, parent: "Wall", size: Vec3(2, 2, 0.3))
        let build = MeshBuild(parts: [wall, core, stone])
        let expansion = build.expansion()
        #expect(expansion.copies == ["Stone 2", "Stone 3", "Stone 4", "Stone 5"], "\(expansion.copies)")
        #expect(expansion.build.parts.filter { $0.name.hasPrefix("Stone") }.allSatisfy { abs($0.position.z + 0.15) < 1e-3 })
        let sculpting = expansion.build.gatheringSculpts(sources: expansion.sources)
        #expect(sculpting.sculptOf["Stone 3"] == "Wall")
    }

    @Test func includeDrawsAnotherBuildAsChildren() throws {
        var wheel = MeshBuild(parts: [
            MeshBuildPart(name: "Tyre", shape: .torus, size: Vec3(0.6, 0.2, 0.6)),
            MeshBuildPart(name: "Hub", shape: .cylinder, parent: "Tyre", position: Vec3(0, 0.1, 0), size: Vec3(0.2, 0.1, 0.2)),
        ])
        wheel.parts[0].anchors = ["Rim": MeshBuildAnchor(position: Vec3(0.3, 0, 0))]
        wheel.animations = [MeshBuildAnimation(name: "Drive", motions: [MeshBuildMotion(part: "Tyre", kind: .spin)])]
        let files = ["Props/Wheel.meshbuild": wheel]
        let loader = MeshBuildIncludeLoader(root: "Car.meshbuild") { ref in
            let path = ref.hasPrefix("Assets/") ? String(ref.dropFirst(7)) : ref
            return files[path].map { (path, $0) }
        }
        var front = MeshBuildPart(name: "Wheel Left", shape: .include, position: Vec3(-1, 0.3, 0), size: Vec3(2, 2, 2))
        front.build = "Props/Wheel.meshbuild"
        front.overrides = ["Hub": .object(["color": .array([.double(1), .int(0), .int(0)])]), "Nope": .object([:])]
        front.mirror = [.x]
        var cap = MeshBuildPart(name: "Cap", shape: .sphere, size: Vec3(0.05, 0.05, 0.05))
        cap.attach = MeshBuildAttach(to: "Wheel Left/Tyre.Rim")
        let car = MeshBuild(parts: [box("Body", position: Vec3(0, 0.8, 0)), front, cap])
        let expansion = MeshBuild.$includeLoader.withValue(loader) { car.expansion() }
        let names = expansion.build.parts.map(\.name)
        #expect(names.contains("Wheel Left/Tyre") && names.contains("Wheel Left/Hub") && names.contains("Wheel Right/Hub"), "\(names)")
        let hub = try #require(part(expansion.build, "Wheel Left/Hub"))
        #expect(hub.parent == "Wheel Left/Tyre" && hub.color == Vec3(1, 0, 0) && close(hub.position, Vec3(0, 0.2, 0)) && close(hub.size, Vec3(0.4, 0.2, 0.4)))
        #expect(part(expansion.build, "Wheel Left/Tyre")!.parent == "Wheel Left")
        #expect(expansion.warnings.contains { $0.contains("'Nope'") }, "\(expansion.warnings)")
        #expect(!expansion.copies.contains("Wheel Left/Tyre") && expansion.copies.contains("Wheel Right"))
        #expect(expansion.source(of: "Wheel Left/Hub") == "Wheel Left" && expansion.includeFiles["Wheel Left"] == "Props/Wheel.meshbuild")
        #expect(expansion.build.animations.first?.allTracks.contains { $0.part == "Wheel Left/Tyre" } == true)
        // An anchor of an included part, scaled with it.
        #expect(close(part(expansion.build, "Cap")!.position, Vec3(-1 + 0.6, 0.3, 0)), "\(part(expansion.build, "Cap")!.position)")
        // Placed through the include part.
        let placed = MeshBuild.$includeLoader.withValue(loader) { car.placedParts() }
        let tyre = try #require(placed.first { $0.name == "Wheel Right/Tyre" })
        #expect(close(Vec3(tyre.matrix.c3.x, tyre.matrix.c3.y, tyre.matrix.c3.z), Vec3(1, 0.3, 0)))

        // Without a loader, and with a loop.
        #expect(car.expansion().warnings.contains { $0.contains("can't be read here") })
        var loopy = MeshBuild(parts: [MeshBuildPart(name: "Self", shape: .include)])
        loopy.parts[0].build = "Car.meshbuild"
        let selfIncluding = loopy
        let loopLoader = MeshBuildIncludeLoader(root: "Car.meshbuild") { _ in ("Car.meshbuild", selfIncluding) }
        let looped = MeshBuild.$includeLoader.withValue(loopLoader) { loopy.expansion() }
        #expect(looped.warnings.contains { $0.contains("includes itself") } && looped.build.parts.count == 1, "\(looped.warnings)")
    }

    @MainActor @Test func importerReimportsIncludersWhenAnIncludedFileChanges() throws {
        let url = FileManager.default.temporaryDirectory.appendingPathComponent("MeshBuildAttachTests-\(UUID().uuidString)", isDirectory: true)
        let project = try Project.create(at: url, name: "Attach")
        defer { try? FileManager.default.removeItem(at: project.root) }
        let database = AssetDatabase(project: project)
        let wheelID = try database.createMeshBuild(MeshBuild(parts: [MeshBuildPart(name: "Tyre", shape: .torus)]), at: "Props/Wheel.meshbuild")
        var include = MeshBuildPart(name: "Wheel", shape: .include, position: Vec3(0, 0.5, 0))
        include.build = "Props/Wheel.meshbuild"
        let carID = try database.createMeshBuild(MeshBuild(parts: [include]), at: "Car.meshbuild")
        database.refreshAsync()
        database.waitForAll()
        func childNames() throws -> [String] {
            let prefab = try #require(database.prefab(AssetReference(carID)))
            return prefab.roots.first?.children.first?.children.map(\.name) ?? []
        }
        #expect(try childNames() == ["Wheel/Tyre"])
        #expect(database.record(carID)?.importError == nil)

        try database.writeMeshBuild(MeshBuild(parts: [MeshBuildPart(name: "Tyre", shape: .torus), MeshBuildPart(name: "Hub", shape: .cylinder)]),
                                    to: wheelID)
        database.refreshAsync()
        database.waitForAll()
        #expect(try childNames() == ["Wheel/Tyre", "Wheel/Hub"], "the car was reimported with the wheel's new part")
    }

    @Test func newFieldsRoundTripThroughJSON() throws {
        let json = #"""
        {"parts": [
          {"name": "A", "anchors": {"Tip": [0, 1, 0], "Side": {"position": [1, 0, 0], "normal": [1, 0, 0]}}},
          {"name": "B", "attach": "A.Tip"},
          {"name": "C", "attach": {"to": "A", "from": [1, 0, 0], "at": [0.2, 0.8], "align": "normal", "offset": 0.01, "flush": true}},
          {"name": "D", "repeat": {"along": {"path": [[0,0,0],[1,0,0]], "spacing": 0.1, "align": true}}},
          {"name": "E", "repeat": {"count": 5, "on": {"part": "A", "seed": 2, "region": {"min": [0,0,0], "max": [1,1,1]}}}},
          {"name": "F", "shape": "include", "build": "Props/Wheel.meshbuild", "overrides": {"Tyre": {"color": [0, 0, 0]}}}
        ]}
        """#
        let build = try AssetJSON.decoder().decode(MeshBuild.self, from: Data(json.utf8))
        #expect(build.parts[0].anchors?["Tip"] == MeshBuildAnchor(position: Vec3(0, 1, 0)))
        #expect(build.parts[1].attach?.to == "A.Tip")
        #expect(build.parts[2].attach?.from == .vector(Vec3(1, 0, 0)) && build.parts[2].attach?.at == .fractions(Vec2(0.2, 0.8)))
        #expect(build.parts[3].repetition?.along?.spacing == 0.1 && build.parts[4].repetition?.on?.seed == 2)
        #expect(build.parts[5].shape == .include && build.parts[5].build == "Props/Wheel.meshbuild")
        #expect(try AssetJSON.decoder().decode(MeshBuild.self, from: build.fileData()) == build)
    }
}
