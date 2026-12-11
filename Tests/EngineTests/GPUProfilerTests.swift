import Foundation
import Testing
@testable import Engine
@testable import EngineAssets
@testable import EngineCore
@testable import EngineGraphics

// The GPU profiler's model (GPUProfile.swift): per-pass frames, captures, comparisons and the
// recorder; the GPU memory counters (GPUMemory.swift); memory budgets and reports
// (MemoryBudgets.swift), with the import-time warning on an over-budget project.

private func frame(_ index: Int, _ passes: [(String, Double)], draws: Int = 10, triangles: Int = 1000, memory: Int = 1 << 20) -> GPUProfileFrame {
    GPUProfileFrame(index: index, passes: passes.map { GPUProfilePass(name: $0.0, ms: $0.1) }, updateMs: 1, renderMs: 2, frameMs: 16.7,
                    draws: draws, triangles: triangles, gpuMemoryBytes: memory)
}

@MainActor
@Suite struct GPUProfilerTests {
    @Test func repeatedPassNamesAreNumbered() {
        let passes = GPUProfileFrame.numbered([GPUPassTime(name: "shadow", seconds: 0.001), GPUPassTime(name: "scene", seconds: 0.002),
                                               GPUPassTime(name: "shadow", seconds: 0.0005)])
        #expect(passes.map(\.name) == ["shadow", "scene", "shadow#2"])
        #expect(abs(passes[1].ms - 2) < 1e-9)
    }

    @Test func captureSummarizesPassesSlowestFirst() throws {
        let frames = (0..<10).map { i in frame(i, [("shadow", 1.0), ("scene", i == 9 ? 20 : 3.0), ("ui", 0.5)]) }
        let capture = GPUProfileCapture(name: "GPUProfilerTests a", frames: frames, backend: "metal", device: "Test GPU")
        #expect(capture.timed && capture.frames == 10)
        #expect(capture.passes.map(\.pass) == ["scene", "shadow", "ui"])
        // The median ignores the one hitch; the max and p95 don't.
        #expect(capture.pass("scene")?.ms == 3 && capture.pass("scene")!.p95 == 20)
        #expect(capture.gpu.ms == 4.5)
        #expect(capture.pass("scene")?.share == 0.667)
        #expect(capture.draws.ms == 10 && capture.triangles.ms == 1000 && capture.gpuMemoryMB == 1)
        #expect(capture.top(1).map(\.pass) == ["scene"])

        // Round trip through JSON, as profiler.capture saves it.
        let url = FileManager.default.temporaryDirectory.appendingPathComponent("GPUProfilerTests-\(UUID().uuidString).json")
        defer { try? FileManager.default.removeItem(at: url) }
        try capture.save(to: url)
        #expect(try GPUProfileCapture.load(from: url) == capture)
    }

    @Test func untimedFramesMakeAnUntimedCapture() {
        let capture = GPUProfileCapture(name: "GPUProfilerTests null", frames: [frame(0, []), frame(1, [])])
        #expect(!capture.timed && capture.passes.isEmpty && capture.gpu.ms == 0)
    }

    @Test func comparisonNamesThePassThatGotSlower() {
        let before = GPUProfileCapture(name: "before", frames: (0..<20).map { frame($0, [("shadow", 1.0), ("scene", 3.0), ("bloom", 0.40), ("ui", 0.50)]) },
                                       backend: "metal", device: "GPU")
        let after = GPUProfileCapture(name: "after", frames: (0..<20).map { frame($0, [("shadow", 2.5), ("scene", 3.02), ("ui", 0.2), ("ssao", 0.8)], draws: 12) },
                                      backend: "metal", device: "GPU")
        let comparison = GPUProfileComparison(before, after)
        #expect(comparison.slower.map(\.pass) == ["shadow", "ssao"])
        #expect(comparison.slower[0].before == 1 && comparison.slower[0].after == 2.5 && comparison.slower[0].delta == 1.5)
        #expect(comparison.slower[0].percent == 150)
        #expect(comparison.slower[1].before == nil && comparison.slower[1].percent == nil)
        // Removed passes count as faster; a 0.02 ms change is noise.
        #expect(comparison.faster.map(\.pass) == ["bloom", "ui"])
        #expect(comparison.unchanged == 1)
        #expect(comparison.summary.hasPrefix("slower: shadow 1.000 -> 2.500 ms, +1.500 ms (+150%)"))
        #expect(comparison.draws == [10, 12] && comparison.warnings.isEmpty)
        #expect(comparison.gpu.delta == 1.62)

        let same = GPUProfileComparison(before, before)
        #expect(same.slower.isEmpty && same.faster.isEmpty && same.summary.hasPrefix("no pass changed"))
        let otherGPU = GPUProfileComparison(before, GPUProfileCapture(name: "vk", frames: [frame(0, [])], backend: "vulkan", device: "GPU"))
        #expect(otherGPU.warnings.count == 2)
    }

    @Test func recorderKeepsARingAndFinishesCaptures() {
        let recorder = GPUProfileRecorder()
        recorder.capacity = 4
        recorder.backend = "metal"
        var finished: [GPUProfileCapture] = []
        recorder.capture(frames: 3, name: "GPUProfilerTests three") { finished.append($0) }
        recorder.capture(frames: 1) { finished.append($0) }
        #expect(recorder.isCapturing)
        for i in 0..<6 { recorder.record(frame(i, [("scene", Double(i))])) }
        #expect(recorder.frames.map(\.index) == [2, 3, 4, 5])
        #expect(recorder.recent(2).map(\.index) == [4, 5])
        #expect(finished.map(\.name) == ["capture-1", "GPUProfilerTests three"] && !recorder.isCapturing)
        #expect(finished[1].frames == 3 && finished[1].pass("scene")?.ms == 1 && finished[1].backend == "metal")
        #expect(recorder.captureOrder == ["capture-1", "GPUProfilerTests three"])
        let recent = recorder.captureRecent(frames: 2, name: "GPUProfilerTests recent")
        #expect(recent.pass("scene")?.mean == 4.5 && recorder.captures["GPUProfilerTests recent"] == recent)
    }

    @Test func gpuMemoryCountersFollowTokens() {
        let counters = GPUMemoryCounters()
        var buffer: GPUMemoryAllocation? = counters.track(.buffer, bytes: 1000)
        var texture: GPUMemoryAllocation? = counters.track(.texture, bytes: 4096)
        #expect(counters.snapshot()[.buffer] == GPUMemoryUsage(bytes: 1000, count: 1))
        #expect(counters.snapshot().totalBytes == 5096 && counters.snapshot().peakBytes == 5096)
        texture = nil
        #expect(counters.snapshot()[.texture] == GPUMemoryUsage())
        #expect(counters.snapshot().totalBytes == 1000 && counters.snapshot().peakBytes == 5096)
        counters.resetPeak()
        #expect(counters.snapshot().peakBytes == 1000)
        buffer = nil
        #expect(counters.snapshot().totalCount == 0 && buffer == nil && texture == nil)
        #expect(GPUMemory.textureBytes(width: 4, height: 4, format: .rgba8Unorm, mipLevels: 3) == (16 + 4 + 1) * 4)
        #expect(GPUMemory.textureBytes(width: 8, height: 8, format: .bc7Srgb) == 64)
        #expect(GPUMemory.textureBytes(width: 2, height: 2, format: .depth32Float, samples: 4) == 64)
    }

    @Test func memoryReportCarriesGPUKindsAndRegisteredSystems() {
        var gpu = GPUMemorySnapshot()
        gpu.usage[.texture] = GPUMemoryUsage(bytes: 3 << 20, count: 2)
        gpu.usage[.renderTarget] = GPUMemoryUsage(bytes: 1 << 20, count: 1)
        MemoryTracker.register("GPUProfilerTests system") { (cpuBytes: 2048, gpuBytes: 0) }
        defer { MemoryTracker.unregister("GPUProfilerTests system") }
        let report = MemoryTracker.report(gpu: gpu, process: 64 << 20)
        #expect(report.measured)
        #expect(report.entry("gpu.texture")?.gpuBytes == 3 << 20 && report.entry("gpu.texture")?.count == 2)
        #expect(report.entry("cpu.GPUProfilerTests system")?.cpuBytes == 2048)
        #expect(report.gpuBytes == 4 << 20 && report.cpuBytes == 64 << 20)
        let over = MemoryBudgetCheck.violations(report, budget: ["gpu": 2, "cpu": 100, "gpu.renderTarget": 0.5], platform: "macos")
        #expect(over.map(\.key) == ["gpu", "gpu.renderTarget"])
        #expect(over[0].usedMB == 4 && over[0].budgetMB == 2 && over[0].message == "gpu uses 4.0 MB, over the macos budget of 2.0 MB")
    }
}

@MainActor
@Suite struct MemoryBudgetTests {
    private func temporaryProject(_ name: String) throws -> Project {
        let root = FileManager.default.temporaryDirectory.appendingPathComponent("MemoryBudgetTests-\(name)-\(UUID().uuidString)")
        return try Project.create(at: root)
    }

    @Test func platformBudgetsLayerOverDefault() throws {
        let settings = MemoryBudgetSettings(budgets: ["default": ["gpu": 2048, "asset.texture": 1024], "web": ["gpu": 512]])
        #expect(settings.budget(for: "web") == ["gpu": 512, "asset.texture": 1024])
        #expect(settings.budget(for: "macos") == ["gpu": 2048, "asset.texture": 1024])
        #expect(settings.validationError() == nil)
        #expect(MemoryBudgetSettings(budgets: ["xbox": [:]]).validationError() != nil)
        #expect(MemoryBudgetSettings(budgets: ["web": ["gpu": -1]]).validationError() != nil)

        // In Project.json, and absent when empty.
        var project = try temporaryProject("settings")
        defer { try? FileManager.default.removeItem(at: project.root) }
        project.settings.memory = settings
        try project.saveSettings()
        let json = try String(contentsOf: project.settingsURL, encoding: .utf8)
        #expect(json.contains("\"memory\"") && json.contains("\"asset.texture\""))
        #expect(try Project.open(at: project.root).settings.memory == settings)
        project.settings.memory = MemoryBudgetSettings()
        try project.saveSettings()
        #expect(!(try String(contentsOf: project.settingsURL, encoding: .utf8)).contains("\"memory\""))
    }

    @Test func assetEstimatesCountMeshesTexturesAndClips() {
        var asset = ImportedAsset()
        asset.add("mesh", .mesh(MeshGeometry(vertices: Array(repeating: MeshVertex(position: Vec3(0, 0, 0), normal: Vec3(0, 1, 0), uv: Vec2(0, 0)), count: 3),
                                             indices: [0, 1, 2])))
        asset.add("albedo", .texture(TextureAsset(image: Image(width: 16, height: 16, pixels: [UInt8](repeating: 255, count: 16 * 16 * 4)),
                                                  generatesMipmaps: false)))
        asset.add("walk", .animation(AnimationClip(name: "walk", channels: [
            AnimationChannel(target: 0, path: .translation, sampler: AnimationSampler(times: [0, 1], values: [0, 0, 0, 1, 1, 1])),
        ])))
        let raw = AssetMemoryEstimate.of(asset)
        #expect(raw.byKind["mesh"]?.cpuBytes == 3 * MemoryLayout<MeshVertex>.stride + 12)
        #expect(raw.byKind["texture"]?.cpuBytes == 1024 && raw.byKind["texture"]?.gpuBytes == 1024)
        #expect(raw.byKind["animation"]?.cpuBytes == 8 * 4 && raw.byKind["animation"]?.gpuBytes == 0)
        // Cooked textures are block-compressed: a quarter of the GPU memory.
        #expect(AssetMemoryEstimate.of(asset, compressedTextures: true).byKind["texture"]?.gpuBytes == 256)
    }

    @Test func importWarnsWhenAnAssetGoesOverBudget() throws {
        var project = try temporaryProject("import")
        defer { try? FileManager.default.removeItem(at: project.root) }
        project.settings.memory = MemoryBudgetSettings(budgets: [
            "default": ["maxAsset.texture": 0.5], "web": ["maxAsset.texture": 0.1, "asset.texture": 0.2],
        ])
        try project.saveSettings()
        let size = 512
        let pixels: [UInt8] = (0..<size * size).flatMap { i -> [UInt8] in [UInt8(i % 256), UInt8(i / 256 % 256), 90, 255] }
        try Image(width: size, height: size, pixels: pixels).pngData()
            .write(to: project.assetsURL.appendingPathComponent("MemoryBudgetTests big.png"))
        try Image(width: 8, height: 8, pixels: [UInt8](repeating: 200, count: 256)).pngData()
            .write(to: project.assetsURL.appendingPathComponent("MemoryBudgetTests small.png"))
        let database = AssetDatabase(project: project)
        let report = database.refresh()
        _ = database.waitForAll(timeout: 60)
        for record in database.allRecords { _ = database.asset(record.id) }
        let warnings = report.warnings
        // 512² takes over 0.5 MB (GPU copy with mips plus the pixels kept): over both per-asset limits.
        #expect(warnings.contains { $0.hasPrefix("MemoryBudgetTests big.png:") && $0.contains("over the default budget") && $0.contains("maxAsset.texture") })
        #expect(warnings.contains { $0.hasPrefix("MemoryBudgetTests big.png:") && $0.contains("over the web budget") })
        #expect(warnings.contains { $0.contains("with it, the loaded assets' asset.texture") && $0.contains("web") })
        #expect(!warnings.contains { $0.hasPrefix("MemoryBudgetTests small.png") && $0.contains("maxAsset") })
        let entries = database.memoryEntries()
        #expect(entries.first { $0.id == "asset.texture" }?.count == 2)
    }
}
