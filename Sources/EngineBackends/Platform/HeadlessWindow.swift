import EngineCore
import EngineGraphics

/// The null backend's window (`GraphicsBackend.null`): no OS window, no events, a fixed
/// framebuffer size. The main loop ends when something calls `requestClose` (`Engine.quit`).
@MainActor
package final class HeadlessWindow: PlatformWindow {
    package private(set) var shouldClose = false
    package private(set) var closeReason: String?
    package var title: String
    package let framebufferSize: (width: Int, height: Int)
    package var contentScale: Float { 1 }

    package init(title: String, width: Int, height: Int) {
        self.title = title
        framebufferSize = (max(width, 1), max(height, 1))
    }

    /// No OS events: input only changes through injection (`Engine.inputPlayer`, MCP).
    package func pollEvents(into input: Input) {}
    package func applyCursor(_ cursor: CursorShape, captured: Bool) {}

    package func requestClose(reason: String) {
        shouldClose = true
        closeReason = closeReason ?? reason
    }

    package func setIcon(_ image: Image) {}
    package func destroy() {}
}
