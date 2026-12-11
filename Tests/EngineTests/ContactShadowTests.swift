import Foundation
import Testing
@testable import Engine
@testable import EngineCore
@testable import EngineScene
@testable import EngineGraphics
@testable import EngineBackends
@testable import EngineAssets
@testable import EngineRendering

// Sun contact shadows (SceneRenderer+ContactShadows.swift, contact_shadows.comp / .glsl).

/// `SceneRenderer`'s host for these tests: a 96x64 main view at `quality`, optionally temporal.
@MainActor private final class ContactShadowTestHost: SceneRenderHost {
    let device: RenderDevice
    let quality: RenderQuality
    let debugDraw = DebugDraw()
    let renderSize = (width: 96, height: 64)
    var aspectRatio: Float { 96.0 / 64.0 }
    var clearColor = Vec4(0, 0, 0, 1)
    var clearDepth: Float = 1
    var postProcess: PostProcessSettings?
    let postProcessor: PostProcessor? = nil
    var temporalNoiseFrame: Int?

    init(device: RenderDevice, quality: RenderQuality) {
        self.device = device
        self.quality = quality
    }

    func jittered(_ projection: Mat4) -> Mat4 { projection }
}

@Test func contactShadowsAreOffOnLowAndGrowWithQuality() {
    #expect(RenderQuality.low.contactShadowSteps == 0)
    let steps = RenderQuality.allCases.map(\.contactShadowSteps)
    #expect(steps == steps.sorted() && RenderQuality.medium.contactShadowSteps > 0)
}

@Test func contactShadowLengthRoundTripsAndDefaultsWhenMissing() throws {
    var sun = DirectionalLight()
    #expect(sun.contactShadowLength > 0.01 && sun.contactShadowLength < 0.2)
    sun.contactShadowLength = 0.12
    #expect(try JSONDecoder().decode(DirectionalLight.self, from: JSONEncoder().encode(sun)).contactShadowLength == 0.12)
    let old = #"{"color":[1,1,1],"intensity":2,"castsShadows":true,"shadowExtent":30,"shadowDistance":60,"shadowBias":0.0005}"#
    #expect(try JSONDecoder().decode(DirectionalLight.self, from: Data(old.utf8)).contactShadowLength == DirectionalLight().contactShadowLength)
}

@MainActor @Suite(.serialized) struct ContactShadowGPUTests {
    /// A thin board 2 cm above a floor, lit by a low sun from +x, seen from above: the board's
    /// shadow falls 4 cm to its -x side, within the shadow map's depth bias (it misses it) and
    /// within the contact shadow's reach.
    static func world(contactLength: Float) -> World {
        let world = World()
        let toLight = normalize(Vec3(1, 0.5, 0))
        world.spawn(Transform(rotation: .lookRotation(forward: -toLight)),
                    DirectionalLight(intensity: 2, contactShadowLength: contactLength))
        world.spawn(SceneEnvironment(ambientIntensity: 0.2, fogDensity: 0))
        world.spawn(Transform.looking(from: Vec3(0, 0.35, 0.12), at: Vec3(-0.02, 0, 0)),
                    Camera(fovY: 50 * .pi / 180, near: 0.05, far: 50, clearColor: Vec4(0.2, 0.3, 0.5, 1)))
        var floor = MeshRenderer(mesh: .cube)
        floor.tint = Vec3(0.8, 0.8, 0.8)
        world.spawn(Transform(position: Vec3(0, -0.05, 0), scale: Vec3(4, 0.1, 4)), floor)
        world.spawn(Transform(position: Vec3(0, 0.022, 0), scale: Vec3(0.06, 0.004, 0.06)), MeshRenderer(mesh: .cube))
        world.propagateTransforms()
        return world
    }

    /// The main view's pixels (RGBA8), per backend.
    static func render(quality: RenderQuality, contactLength: Float, temporal: Int? = nil) throws -> [String: [UInt8]] {
        var out: [String: [UInt8]] = [:]
        try TestDevices.forEachBackend { device, frames in
            let host = ContactShadowTestHost(device: device, quality: quality)
            host.temporalNoiseFrame = temporal
            let renderer = try SceneRenderer(device: device, quality: quality)
            let world = world(contactLength: contactLength)
            let target = try device.makeRenderTarget(RenderTargetDescriptor(width: 96, height: 64, multisampled: false))
            var pixels: [UInt8]?
            // Two frames: the first uploads the meshes.
            for _ in 0..<2 {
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

    static func luminance(_ p: [UInt8]) -> [Int] {
        stride(from: 0, to: p.count, by: 4).map { (Int(p[$0]) + Int(p[$0 + 1]) + Int(p[$0 + 2])) / 3 }
    }

    @Test func boardShadowsTheFloorOnlyWithContactShadows() throws {
        let off = try Self.render(quality: .high, contactLength: 0)
        let on = try Self.render(quality: .high, contactLength: 0.08)
        for (backend, offPixels) in off {
            let a = Self.luminance(offPixels), b = Self.luminance(try #require(on[backend]))
            let darker = zip(a, b).filter { $0 - $1 > 20 }.count
            let lighter = zip(a, b).filter { $1 - $0 > 4 }.count
            // A visible patch of the floor darkens (the board's shadow), nothing gets lighter.
            #expect(darker >= 8, "\(backend): \(darker) pixels darkened")
            #expect(lighter == 0, "\(backend): \(lighter) pixels lightened")
        }
        // The backends agree.
        if off.count == 2, let metal = on["metal"], let vulkan = on["vulkan"] {
            let worst = zip(Self.luminance(metal), Self.luminance(vulkan)).map { abs($0 - $1) }.max() ?? 0
            #expect(worst <= 12, "metal and vulkan differ by \(worst)")
        }
    }

    @Test func noiseIsScreenFixedWithoutATemporalFilterAndTurnsWithOne() throws {
        let still = try Self.render(quality: .medium, contactLength: 0.08)
        let again = try Self.render(quality: .medium, contactLength: 0.08)
        let turned = try Self.render(quality: .medium, contactLength: 0.08, temporal: 3)
        for (backend, pixels) in still {
            #expect(again[backend] == pixels, "\(backend): a still frame repeats exactly")
            #expect(turned[backend] != pixels, "\(backend): a temporal frame turns the dither")
        }
    }
}
