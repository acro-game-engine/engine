import Foundation
import Testing
@testable import Engine
@testable import EngineCore
@testable import EngineScene
@testable import EngineGraphics
@testable import EngineBackends
@testable import EngineAssets
@testable import EngineRendering

// Screen-space ambient occlusion, indirect light and reflections (Roadmap 8A;
// SceneRenderer+ScreenSpace.swift, screen_space*.comp / .glsl).

@Suite struct ScreenSpace8ASettingsTests {
    @Test func screenSpace8AEffectsAreOffOnLowAndGrowWithQuality() {
        #expect(RenderQuality.low.ambientOcclusionSlices == 0)
        #expect(RenderQuality.low.screenSpaceGIRays == 0)
        #expect(RenderQuality.low.screenSpaceReflectionSteps == 0)
        for levels in [RenderQuality.allCases.map(\.ambientOcclusionSlices), RenderQuality.allCases.map(\.ambientOcclusionSteps),
                       RenderQuality.allCases.map(\.screenSpaceGIRays), RenderQuality.allCases.map(\.screenSpaceGISteps),
                       RenderQuality.allCases.map(\.screenSpaceReflectionSteps)] {
            #expect(levels == levels.sorted() && levels[1] > 0, "\(levels)")
        }
        #expect(RenderQuality.high.screenSpaceHalfResolution && !RenderQuality.ultra.screenSpaceHalfResolution)
    }

    @Test func screenSpace8ASettingsDefaultOffAndRoundTrip() throws {
        let plain = PostProcessSettings()
        #expect(!plain.ambientOcclusion && !plain.screenSpaceGI && !plain.screenSpaceReflections && !plain.screenSpaceLighting)
        // Older files (no keys) load with the effects off.
        let old = try JSONDecoder().decode(PostProcessSettings.self, from: Data(#"{"tonemapper":"aces","bloom":true}"#.utf8))
        #expect(!old.screenSpaceLighting && old.ambientOcclusionRadius == plain.ambientOcclusionRadius)
        var look = PostProcessSettings(ambientOcclusion: true, ambientOcclusionIntensity: 1.5, ambientOcclusionRadius: 0.8,
                                       screenSpaceGI: true, screenSpaceGIIntensity: 0.7, screenSpaceGIDistance: 6,
                                       screenSpaceReflections: true, screenSpaceReflectionsIntensity: 0.9,
                                       screenSpaceReflectionsMaxRoughness: 0.4, screenSpaceReflectionsDistance: 30)
        let decoded = try JSONDecoder().decode(PostProcessSettings.self, from: JSONEncoder().encode(look))
        #expect(decoded == look && decoded.screenSpaceLighting)
        #expect(look.validationWarnings().isEmpty)
        look.ambientOcclusionRadius = 9
        look.screenSpaceReflectionsMaxRoughness = 0
        let warnings = look.validationWarnings()
        #expect(warnings.contains { $0.hasPrefix("ambientOcclusionRadius") })
        #expect(warnings.contains { $0.hasPrefix("screenSpaceReflectionsMaxRoughness") })
        // Inspector hints exist for every new field.
        for key in ["ambientOcclusion", "ambientOcclusionIntensity", "ambientOcclusionRadius", "screenSpaceGI", "screenSpaceGIIntensity",
                    "screenSpaceGIDistance", "screenSpaceReflections", "screenSpaceReflectionsIntensity",
                    "screenSpaceReflectionsMaxRoughness", "screenSpaceReflectionsDistance"] {
            #expect(PostProcessSettings.fieldHints[key] != nil, "\(key)")
        }
    }

    @Test func screenSpace8AVolumesFadeTheEffectsIn() {
        var on = PostProcessSettings()
        on.ambientOcclusion = true
        on.ambientOcclusionIntensity = 2
        on.screenSpaceReflections = true
        on.screenSpaceReflectionsIntensity = 1
        let half = PostProcessSettings().blended(to: on, weight: 0.5)
        #expect(half.ambientOcclusion && half.screenSpaceReflections && !half.screenSpaceGI)
        #expect(abs(half.ambientOcclusionIntensity - 1) < 1e-5 && abs(half.screenSpaceReflectionsIntensity - 0.5) < 1e-5)
        let same = on.blended(to: on, weight: 0.3)
        #expect(same.ambientOcclusionIntensity == 2 && same.screenSpaceReflectionsIntensity == 1 && !same.screenSpaceGI)
    }

    /// The lit shaders read the record on Metal, Vulkan and WebGPU (storage buffer 4, binding 28);
    /// the GLSL ES (WebGL 2) variants are built without it.
    @Test func screenSpace8AShaderSources() throws {
        let shaders = WebGPUShaderTests.root.appendingPathComponent("Sources/EngineCore/Shaders")
        func read(_ name: String) throws -> String { try String(contentsOf: shaders.appendingPathComponent(name), encoding: .utf8) }
        let surface = try read("mesh_surface.glsl")
        #expect(surface.contains("#include \"screen_space.glsl\"") && surface.contains("vec4 screenSpaceParams;"))
        let include = try read("screen_space.glsl")
        #expect(include.contains("binding = 28") && include.contains("#ifdef NO_CONTACT_SHADOWS\n#define NO_SCREEN_SPACE"))
        for variant in ["mesh", "mesh_probes", "mesh_mask", "mesh_paint", "mesh_weather", "mesh_terrain", "mesh_graph"] {
            #expect(try read("\(variant).frag.wgsl").contains("@binding(28)"), "\(variant).frag.wgsl")
            #expect(try read("\(variant).frag.metal").contains("[[buffer(24)]]"), "\(variant).frag.metal")
            #expect(!(try read("\(variant).frag.gles").contains("screenSpaceRecord")), "\(variant).frag.gles")
        }
        // Every pass is generated for Metal, Vulkan and WebGPU (the effects stay off on WebGPU and WebGL 2).
        for pass in ["screen_space_prep.comp", "screen_space_ao.comp", "screen_space_gi.comp", "screen_space_reflect.comp",
                     "screen_space_denoise.comp", "screen_space_reflect_blur.comp", "screen_space_history.frag"] {
            for suffix in ["spv", "metal", "wgsl"] {
                #expect(FileManager.default.fileExists(atPath: shaders.appendingPathComponent("\(pass).\(suffix)").path), "\(pass).\(suffix)")
            }
        }
        // The frame block's new rows sit between the probes and the weather in both languages.
        let swift = try String(contentsOf: WebGPUShaderTests.root.appendingPathComponent(
            "Sources/EngineRendering/Rendering/SceneRenderer.swift"), encoding: .utf8)
        let probes = try #require(swift.range(of: "var probes = Vec4.zero"))
        let rows = try #require(swift.range(of: "var screenSpaceParams = Vec4.zero"))
        let weather = try #require(swift.range(of: "var weatherMap = Mat4.identity"))
        #expect(probes.upperBound < rows.lowerBound && rows.upperBound < weather.lowerBound)
        #expect(MemoryLayout<ScreenSpaceParams>.size == 3 * 64 + 11 * 16)
    }
}

/// `SceneRenderer`'s host for these tests: a 96x64 main view at `quality`, with a post-processor
/// (the effects need one for their history image).
@MainActor private final class ScreenSpace8AHost: SceneRenderHost {
    let device: RenderDevice
    let quality: RenderQuality
    let debugDraw = DebugDraw()
    let renderSize = (width: 96, height: 64)
    var aspectRatio: Float { 96.0 / 64.0 }
    var clearColor = Vec4(0, 0, 0, 1)
    var clearDepth: Float = 1
    var postProcess: PostProcessSettings?
    let postProcessor: PostProcessor?

    init(device: RenderDevice, quality: RenderQuality) throws {
        self.device = device
        self.quality = quality
        postProcessor = try PostProcessor(device: device)
    }

    func jittered(_ projection: Mat4) -> Mat4 { projection }
}

@MainActor @Suite(.serialized) struct ScreenSpace8AGPUTests {
    enum Scene { case corner, mirror }

    /// `corner`: a white floor meeting a wall that the sun (`sun` its intensity) lights bright red, the camera looking
    /// into the corner: the floor near the wall is occluded and lit red by its bounce.
    /// `mirror`: a dark glossy floor under a bright white block standing on it, seen at a low
    /// angle: the floor in front of the block mirrors it.
    static func world(_ scene: Scene, look: PostProcessSettings, sun: Float) -> World {
        let world = World()
        _ = world.spawn(look)
        _ = world.spawn(SceneEnvironment(skyColor: Vec3(0.5, 0.55, 0.6), groundColor: Vec3(0.3, 0.3, 0.3), ambientIntensity: 0.35,
                                         fogDensity: 0))
        func box(_ position: Vec3, _ scale: Vec3, _ material: String) {
            _ = world.spawn(Transform(position: position, scale: scale), MeshRenderer(mesh: .cube, material: MaterialHandle(material)))
        }
        switch scene {
        case .corner:
            // The sun from the camera's side, grazing the floor, full on the wall.
            let toLight = normalize(Vec3(0, 0.35, 1))
            _ = world.spawn(Transform(rotation: .lookRotation(forward: -toLight)), DirectionalLight(intensity: sun, castsShadows: false))
            _ = world.spawn(Transform.looking(from: Vec3(0, 1.2, 2.2), at: Vec3(0, 0.2, -1)),
                        Camera(fovY: 60 * .pi / 180, near: 0.05, far: 50, clearColor: Vec4(0.2, 0.3, 0.5, 1)))
            box(Vec3(0, -0.05, 0), Vec3(6, 0.1, 6), "ss8a.white")
            box(Vec3(0, 1, -1.05), Vec3(6, 2, 0.1), "ss8a.red")
        case .mirror:
            let toLight = normalize(Vec3(0.3, 1, 0.6))
            _ = world.spawn(Transform(rotation: .lookRotation(forward: -toLight)), DirectionalLight(intensity: 1.5, castsShadows: false))
            _ = world.spawn(Transform.looking(from: Vec3(0, 0.35, 2.5), at: Vec3(0, 0.25, 0)),
                        Camera(fovY: 50 * .pi / 180, near: 0.05, far: 50, clearColor: Vec4(0.02, 0.02, 0.02, 1)))
            box(Vec3(0, -0.05, 0), Vec3(8, 0.1, 8), "ss8a.glossy")
            box(Vec3(0, 0.4, -0.5), Vec3(0.8, 0.8, 0.4), "ss8a.white")
        }
        world.propagateTransforms()
        return world
    }

    /// The main view's pixels (RGBA8) after `frames` frames (each frame's image is the next one's
    /// history, as the HDR path's capture does), per backend, and the renderer's status.
    static func render(_ scene: Scene, look: PostProcessSettings, quality: RenderQuality = .high, frames count: Int = 12,
                       sun: Float = 1.2) throws
        -> [String: (pixels: [UInt8], status: ScreenSpaceEffectsStatus)] {
        var out: [String: (pixels: [UInt8], status: ScreenSpaceEffectsStatus)] = [:]
        try TestDevices.forEachBackend { device, frames in
            let host = try ScreenSpace8AHost(device: device, quality: quality)
            let renderer = try SceneRenderer(device: device, quality: quality)
            try renderer.registerMaterial(Material(baseColor: Vec4(0.8, 0.8, 0.8, 1), roughness: 0.9), key: "ss8a.white")
            try renderer.registerMaterial(Material(baseColor: Vec4(0.9, 0.05, 0.03, 1), roughness: 0.9), key: "ss8a.red")
            try renderer.registerMaterial(Material(baseColor: Vec4(0.05, 0.05, 0.05, 1), roughness: 0.03), key: "ss8a.glossy")
            let world = world(scene, look: look, sun: sun)
            let target = try device.makeRenderTarget(RenderTargetDescriptor(width: 96, height: 64, multisampled: false))
            var pixels: [UInt8]?
            for _ in 0..<count {
                try frames.run { frame in
                    renderer.prepare(world: world, engine: host)
                    renderer.renderShadows(frame: frame)
                    frame.renderPass(into: target, clearColor: host.clearColor) { pass in renderer.draw(pass) }
                    // What the post-processor does with the HDR image right after the scene pass.
                    _ = host.postProcessor?.sceneEffect?(target.texture)
                    device.readBack(target) { pixels = $0.pixels }
                }
            }
            device.waitIdle()
            if let folder = ProcessInfo.processInfo.environment["SS8A_DUMP"], let pixels {
                let name = "\(scene)-\(look.ambientOcclusion ? "ao" : "")\(look.screenSpaceGI ? "gi" : "")\(look.screenSpaceReflections ? "ssr" : "")"
                try? Image(width: 96, height: 64, pixels: pixels)
                    .writePNG(to: URL(fileURLWithPath: folder).appendingPathComponent("\(name)-\(quality)-\(device.backend).png"))
            }
            out["\(device.backend)"] = (try #require(pixels), renderer.screenSpaceStatus)
        }
        return out
    }

    static func channel(_ p: [UInt8], _ c: Int, x: Range<Int>, y: Range<Int>) -> Double {
        var sum = 0, n = 0
        for row in y { for col in x { sum += Int(p[(row * 96 + col) * 4 + c]); n += 1 } }
        return Double(sum) / Double(max(n, 1))
    }

    static func luminance(_ p: [UInt8], x: Range<Int>, y: Range<Int>) -> Double {
        (channel(p, 0, x: x, y: y) + channel(p, 1, x: x, y: y) + channel(p, 2, x: x, y: y)) / 3
    }

    /// Rows of the floor just below the wall in `corner` (the wall's base is near the middle row).
    static func baseRow(_ p: [UInt8]) -> Int {
        // The first row from the bottom where the image turns red (the wall).
        for y in stride(from: 63, through: 0, by: -1) where channel(p, 0, x: 40..<56, y: y..<(y + 1)) > channel(p, 1, x: 40..<56, y: y..<(y + 1)) + 40 {
            return y
        }
        return 32
    }

    @Test func screenSpace8AStatusFollowsSettingsAndQuality() throws {
        var look = PostProcessSettings()
        look.ambientOcclusion = true
        look.screenSpaceGI = true
        look.screenSpaceReflections = true
        let high = try Self.render(.corner, look: look, frames: 3)
        for (backend, result) in high {
            #expect(result.status.ambientOcclusion && result.status.indirectLight && result.status.reflections, "\(backend)")
            #expect(result.status.gridWidth == 48 && result.status.gridHeight == 32, "\(backend): half resolution on high")
            #expect(result.status.hadHistory, "\(backend): last frame's image")
        }
        let low = try Self.render(.corner, look: look, quality: .low, frames: 2)
        for (backend, result) in low {
            #expect(result.status == ScreenSpaceEffectsStatus(), "\(backend): off on low")
        }
        let ultra = try Self.render(.corner, look: look, quality: .ultra, frames: 2)
        for (backend, result) in ultra { #expect(result.status.gridWidth == 96, "\(backend): full resolution on ultra") }
    }

    @Test func screenSpace8AOcclusionDarkensTheCreaseOnly() throws {
        // Ambient light only: the sun off.
        var look = PostProcessSettings()
        let off = try Self.render(.corner, look: look, sun: 0)
        look.ambientOcclusion = true
        look.ambientOcclusionIntensity = 2
        look.ambientOcclusionRadius = 1.5  // a coarse 96x64 image: a radius of several texels
        let on = try Self.render(.corner, look: look, sun: 0)
        for (backend, plain) in off {
            let occluded = try #require(on[backend]).pixels
            let base = Self.baseRow(plain.pixels)
            let crease = (base + 1)..<min(base + 6, 64)
            let a = Self.luminance(plain.pixels, x: 20..<76, y: crease), b = Self.luminance(occluded, x: 20..<76, y: crease)
            // The floor at the wall's base darkens; the open floor near the camera barely changes.
            #expect(b < a - 3, "\(backend): crease \(a) -> \(b)")
            let open = Self.luminance(plain.pixels, x: 20..<76, y: 58..<64), openOn = Self.luminance(occluded, x: 20..<76, y: 58..<64)
            #expect(abs(open - openOn) < 3, "\(backend): open floor \(open) -> \(openOn)")
        }
        if let metal = on["metal"]?.pixels, let vulkan = on["vulkan"]?.pixels {
            let worst = zip(metal, vulkan).map { abs(Int($0) - Int($1)) }.max() ?? 0
            #expect(worst <= 12, "metal and vulkan differ by \(worst)")
        }
    }

    @Test func screenSpace8AIndirectLightBouncesTheRedWallOntoTheFloor() throws {
        var look = PostProcessSettings()
        let off = try Self.render(.corner, look: look)
        look.screenSpaceGI = true
        let on = try Self.render(.corner, look: look)
        for (backend, plain) in off {
            let lit = try #require(on[backend]).pixels
            let base = Self.baseRow(plain.pixels)
            let floor = (base + 1)..<min(base + 10, 64)
            // Red relative to green on the floor near the wall goes up.
            let before = Self.channel(plain.pixels, 0, x: 20..<76, y: floor) - Self.channel(plain.pixels, 1, x: 20..<76, y: floor)
            let after = Self.channel(lit, 0, x: 20..<76, y: floor) - Self.channel(lit, 1, x: 20..<76, y: floor)
            #expect(after > before + 4, "\(backend): floor red - green \(before) -> \(after)")
        }
    }

    @Test func screenSpace8AReflectionsMirrorTheBlockInTheGlossyFloor() throws {
        var look = PostProcessSettings()
        let off = try Self.render(.mirror, look: look)
        look.screenSpaceReflections = true
        let on = try Self.render(.mirror, look: look)
        for (backend, plain) in off {
            let mirrored = try #require(on[backend]).pixels
            // Below the block (its base is about two thirds down the image) the floor brightens.
            var best = 0.0
            for y in 36..<60 {
                let gain = Self.luminance(mirrored, x: 38..<58, y: y..<(y + 1)) - Self.luminance(plain.pixels, x: 38..<58, y: y..<(y + 1))
                best = max(best, gain)
            }
            #expect(best > 10, "\(backend): the brightest gain under the block is \(best)")
            // Off to the side of the block, nothing to reflect: little change.
            let side = abs(Self.luminance(mirrored, x: 0..<10, y: 50..<64) - Self.luminance(plain.pixels, x: 0..<10, y: 50..<64))
            #expect(side < 4, "\(backend): side changed by \(side)")
        }
    }
}
