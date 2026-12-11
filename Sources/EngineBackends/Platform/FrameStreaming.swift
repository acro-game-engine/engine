import EngineCore
import EngineGraphics

/// A frame copied off the GPU by `FrameStreaming`: BGRA rows, top first, tightly packed (the
/// swapchain's byte order, handed over without converting).
package struct StreamedFrame: Sendable {
    package var width: Int
    package var height: Int
    package var bgra: [UInt8]

    package init(width: Int, height: Int, bgra: [UInt8]) {
        precondition(bgra.count == width * height * 4)
        self.width = width
        self.height = height
        self.bgra = bgra
    }
}

/// A device that can copy window frames to the CPU without waiting for the GPU (the terminal
/// renderer's frames). Unlike `captureNextFrame`, which makes `endFrame` wait for its frame,
/// a streamed frame arrives a frame or two later, from `takeStreamedFrame`.
@MainActor package protocol FrameStreaming: RenderDevice {
    /// When true, the next frame's window image (after upscaling and window-pass UI) is copied
    /// as it ends. Resets after `beginFrame`.
    var streamNextFrame: Bool { get set }
    /// Streamed frames come back this many times smaller each way (a power of two), each pixel
    /// the average of a block in linear light; 1 (the default) for full size. A frame whose size
    /// it doesn't divide comes back at full size.
    var streamReduction: Int { get set }
    /// The newest streamed frame the GPU has finished since the last call, or nil.
    func takeStreamedFrame() -> StreamedFrame?
}
