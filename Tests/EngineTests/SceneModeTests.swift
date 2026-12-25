import Foundation
import Testing
@testable import Engine
@testable import EngineAssets
@testable import EngineCore
@testable import EngineKit
@testable import EngineRendering
@testable import EngineScene
@testable import EngineViewport

// 2D scenes: orthographic cameras, the mode saved in scene files, and the flat gizmo.

@MainActor @Suite struct SceneModeTests {
    @Test func orthographicCameraShowsItsHeight() {
        for reversed in [false, true] {
            let camera = Camera(near: 1, far: 101, reversedZ: reversed, isOrthographic: true, orthographicHeight: 10)
            let projection = camera.projection(aspect: 2)
            // The corners of a 20 x 10 view, at any depth.
            for z: Float in [-1, -50, -101] {
                let corner = projection * Vec4(10, 5, z, 1)
                #expect(abs(corner.x - 1) < 1e-5 && abs(corner.y - 1) < 1e-5 && corner.w == 1)
            }
            let near = (projection * Vec4(0, 0, -1, 1)).z, far = (projection * Vec4(0, 0, -101, 1)).z
            #expect(abs(near - (reversed ? 1 : 0)) < 1e-5 && abs(far - (reversed ? 0 : 1)) < 1e-5)
        }
    }

    @Test func olderCamerasLoadAsPerspective() throws {
        let camera = Camera(isOrthographic: true, orthographicHeight: 7)
        let data = try JSONEncoder().encode(camera)
        #expect(try JSONDecoder().decode(Camera.self, from: data) == camera)
        var fields = try #require(try JSONSerialization.jsonObject(with: data) as? [String: Any])
        fields["isOrthographic"] = nil
        fields["orthographicHeight"] = nil
        let old = try JSONDecoder().decode(Camera.self, from: JSONSerialization.data(withJSONObject: fields))
        #expect(!old.isOrthographic && old.projection(aspect: 1) == Camera().projection(aspect: 1))
    }

    @Test func theModeIsSavedWithTheWholeWorld() throws {
        let world = World()
        world.assignsEntityIDs = true
        let entity = world.spawn(Name("A"), Transform())
        let threeD = try world.save()
        #expect(!String(decoding: threeD, as: UTF8.self).contains("\"mode\""), "3D scenes are written as before")
        #expect(SceneMode(sceneFile: threeD) == .threeD)

        let undo = UndoStack(world: world)
        try undo.perform(SetSceneModeCommand(.twoD))
        let twoD = try world.save()
        #expect(SceneMode(sceneFile: twoD) == .twoD)
        #expect(SceneMode(sceneFile: try world.save([entity])) == .threeD, "a prefab has no mode")
        let other = World()
        _ = try other.load(twoD)
        #expect(other.sceneMode == .threeD && other.entityCount == 1, "loading adds to a world, it doesn't change its mode")
        #expect(try undo.undo() && world.sceneMode == .threeD)
        #expect(try undo.redo() && world.sceneMode == .twoD)
        #expect(SceneMode(sceneFile: Data("nonsense".utf8)) == .threeD)
    }

    @Test func theFlatGizmoStaysInThePlane() throws {
        let world = World()
        let entity = world.spawn(Transform(position: Vec3(1, 2, 0)))
        let camera = Camera(near: 0.1, far: 100, isOrthographic: true, orthographicHeight: 10)
        let view = ViewportProjection(SceneView(view: Mat4.lookAt(eye: Vec3(0, 0, 10), target: .zero), projection: camera.projection(aspect: 1)),
                                      size: Vec2(500, 500), pixelScale: 1)
        let gizmo = TransformGizmo()
        gizmo.is2D = true
        let frame = try #require(gizmo.frame(view: view, world: world, selection: [entity], primary: entity))
        #expect(gizmo.visibleHandles(frame) == [.plane(2), .axis(0), .axis(1), .screen])
        gizmo.mode = .rotate
        #expect(gizmo.visibleHandles(frame) == [.ring(2)])
    }

    @Test func movesSnapToDiamondCells() throws {
        let world = World()
        let entity = world.spawn(Transform(position: Vec3(0.1, 0.05, 3)))
        let camera = Camera(near: 0.1, far: 100, isOrthographic: true, orthographicHeight: 10)
        let view = ViewportProjection(SceneView(view: Mat4.lookAt(eye: Vec3(0, 0, 10), target: .zero), projection: camera.projection(aspect: 1)),
                                      size: Vec2(500, 500), pixelScale: 1)
        let gizmo = TransformGizmo()
        gizmo.is2D = true
        gizmo.snapping.isEnabled = true
        gizmo.snapping.diamondCell = SceneMode.isometricCell
        let start = try #require(view.project(Vec3(0.1, 0.05, 3)))
        func drag(by offset: Vec2) -> Vec3? {
            for (phase, p) in [(ViewportPointer.Phase.pressed, start), (.dragged, start + offset), (.released, start + offset)] {
                _ = gizmo.handle(ViewportPointer(position: p, phase: phase), view: view, world: world, selection: [entity], primary: entity)
            }
            return world.get(Transform.self, for: entity)?.position
        }
        // 50 points a unit: to about (0.56, -0.19), in the cell centered on (0.5, -0.25).
        #expect(drag(by: Vec2(23, 12)) == Vec3(0.5, -0.25, 3))
        #expect(SceneMode.isometricCellCenter(at: Vec2(0.3, 0.05)) == .zero)
        #expect(SceneMode.isometricCellCenter(at: Vec2(0.3, 0.15)) == Vec2(0.5, 0.25))
    }
}
