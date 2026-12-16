#if canImport(AppKit)
import AppKit
#elseif os(iOS)
import UIKit
#elseif ENGINE_VULKAN && !os(Android)
import CGLFW
#endif
import EngineCore
import EngineGraphics

/// The system clipboard, as plain text.
@MainActor
public enum Clipboard {
    #if canImport(AppKit)
    public static var string: String? {
        get { NSPasteboard.general.string(forType: .string) }
        set {
            NSPasteboard.general.clearContents()
            if let newValue { NSPasteboard.general.setString(newValue, forType: .string) }
        }
    }
    #elseif os(iOS)
    public static var string: String? {
        get { UIPasteboard.general.string }
        set { UIPasteboard.general.string = newValue }
    }
    #elseif ENGINE_VULKAN && !os(Android)
    /// Needs the engine's window to exist (GLFW must be initialized).
    public static var string: String? {
        get { glfwGetClipboardString(nil).map { String(cString: $0) } }
        set { glfwSetClipboardString(nil, newValue ?? "") }
    }
    #else
    /// No system clipboard without AppKit or GLFW: an in-process one.
    public static var string: String?
    #endif
}
