import Foundation
import Testing
@testable import Engine
@testable import EngineCore
@testable import EngineScene
@testable import EngineGraphics
@testable import EngineBackends
@testable import EngineAssets
@testable import EngineRendering

// `Sprite` components drawn by `SceneRenderer` (SceneRenderer+Sprites.swift): the game path
// (`prepare` / `draw`, what GameRunner and exported games use).

@MainActor private final class SceneSpriteTestHost: SceneRenderHost {
    let device: RenderDevice
    let quality = RenderQuality.low
    let debugDraw = DebugDraw()
    let renderSize = (width: 96, height: 64)
    var aspectRatio: Float { 96.0 / 64.0 }
    var clearColor = Vec4(0, 0, 0, 1)
    var clearDepth: Float = 1
    var postProcess: PostProcessSettings?
    let postProcessor: PostProcessor? = nil
    var temporalNoiseFrame: Int?

    init(device: RenderDevice) { self.device = device }

    func jittered(_ projection: Mat4) -> Mat4 { projection }
}

@MainActor @Suite(.serialized) struct SceneSpriteGPUTests {
    /// Two red 1.5-unit sprites seen head-on: one at x = -1.5 in the open, one at x = +1.5
    /// behind a cube (hidden). The camera clears to black.
    static func world() -> World {
        let world = World()
        world.spawn(SceneEnvironment(ambientIntensity: 1, fogDensity: 0))
        world.spawn(Transform.looking(from: Vec3(0, 0, 6), at: .zero),
                    Camera(fovY: 60 * .pi / 180, near: 0.1, far: 50, clearColor: Vec4(0, 0, 0, 1)))
        let red = SpriteAtlasHandle("test.red")
        world.spawn(Transform(position: Vec3(-1.5, 0, 0)), Sprite(atlas: red, size: Vec2(1.5, 1.5)))
        world.spawn(Transform(position: Vec3(1.5, 0, 0)), Sprite(atlas: red, size: Vec2(1.5, 1.5)))
        world.spawn(Transform(position: Vec3(1.5, 0, 1), scale: Vec3(2, 2, 0.2)), MeshRenderer(mesh: .cube))
        world.propagateTransforms()
        return world
    }

    /// The frame's pixels (RGBA8) per backend.
    static func render(drawsSprites: Bool = true, register: Bool = true) throws -> [String: [UInt8]] {
        var out: [String: [UInt8]] = [:]
        try TestDevices.forEachBackend { device, frames in
            let host = SceneSpriteTestHost(device: device)
            let renderer = try SceneRenderer(device: device, quality: .low)
            renderer.drawsSprites = drawsSprites
            if register {
                let image = Image(width: 4, height: 4, pixels: (0..<16).flatMap { _ in [255, 0, 0, 255] as [UInt8] })
                renderer.registerSpriteAtlas(try SpriteAtlas(device: device, packed: .grid(image: image, columns: 1, rows: 1)),
                                             key: "test.red")
            }
            let world = world()
            let target = try device.makeRenderTarget(RenderTargetDescriptor(width: 96, height: 64, multisampled: false))
            var pixels: [UInt8]?
            for _ in 0..<2 {  // the first frame uploads the meshes
                try frames.run { frame in
                    renderer.prepare(world: world, engine: host)
                    renderer.renderShadows(frame: frame)
                    frame.renderPass(into: target, clearColor: host.clearColor) { pass in renderer.draw(pass) }
                    device.readBack(target) { pixels = $0.pixels }
                }
            }
            device.waitIdle()
            out["\(device.backend)"] = try #require(pixels)
        }
        return out
    }

    static func isRed(_ pixels: [UInt8], x: Int, y: Int) -> Bool {
        let i = (y * 96 + x) * 4
        return pixels[i] > 200 && pixels[i + 1] < 40 && pixels[i + 2] < 40
    }

    // Screen x of world x = ±1.5 at the sprites' depth: 48 ± 1.5 / (6 tan 30°) * 32 ≈ 48 ± 13.9 (aspect 1.5 → half width 48 px).
    static let left = (x: 48 - 14, y: 32), right = (x: 48 + 14, y: 32)

    @Test func gamePathDrawsSpritesDepthTestedAgainstTheScene() throws {
        for (backend, pixels) in try Self.render() {
            #expect(Self.isRed(pixels, x: Self.left.x, y: Self.left.y), "\(backend): the open sprite draws")
            #expect(!Self.isRed(pixels, x: Self.right.x, y: Self.right.y), "\(backend): the cube hides the sprite behind it")
        }
    }

    @Test func spritesAreSkippedWhenTurnedOffOrTheirAtlasIsUnknown() throws {
        for (backend, pixels) in try Self.render(drawsSprites: false) {
            #expect(!Self.isRed(pixels, x: Self.left.x, y: Self.left.y), "\(backend): drawsSprites false")
        }
        for (backend, pixels) in try Self.render(register: false) {
            #expect(!Self.isRed(pixels, x: Self.left.x, y: Self.left.y), "\(backend): no atlas named test.red")
        }
    }
}
