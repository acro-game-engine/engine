import Foundation
#if canImport(Darwin)
import Darwin
#elseif canImport(Glibc)
import Glibc
#elseif canImport(Musl)
import Musl
#elseif os(Windows)
import WinSDK
#endif
import EngineAssets
import EngineAudio
import EngineBackends
import EngineCore
import EngineGraphics
import EngineNet
import EnginePhysics
import EngineRendering
import EngineScene
import EngineText
import EngineUI
import EngineViewport
import EngineKit
import EngineGameUI

/// A game module loaded into this process (`GameModuleLoader.load`).
///
/// The library stays mapped for the life of the process, also after the host lets go of the
/// module: the Swift runtime caches type metadata and protocol conformances from loaded
/// images and has no way to forget them, and Darwin's dyld doesn't unmap images with Swift or
/// Objective-C metadata anyway. Unloading a module means detaching everything that refers to
/// its types (see the editor's `EditorGameModule`); the old code is never called again. Each
/// load maps a new copy under a unique name, so a rebuilt library always loads afresh.
@MainActor
public final class LoadedGameModule {
    /// What the module registered.
    public let module: GameModule
    /// The library that was loaded (before copying).
    public let sourceURL: URL
    /// The uniquely named copy that is mapped.
    public let loadedURL: URL
    /// When it was loaded.
    public let loadedAt = Date()
    /// How many "Class X is implemented in both" warnings the Objective-C runtime printed while
    /// mapping it (filtered out; see `GameModuleLoader.load`).
    public package(set) var duplicateClassWarnings = 0
    let handle: UnsafeMutableRawPointer

    init(module: GameModule, sourceURL: URL, loadedURL: URL, handle: UnsafeMutableRawPointer) {
        self.module = module
        self.sourceURL = sourceURL
        self.loadedURL = loadedURL
        self.handle = handle
    }
}

/// Loads game modules (see GameModule.swift).
@MainActor
public enum GameModuleLoader {
    private static var loads = 0

    /// Where loaded copies go: a folder per process under the temporary directory.
    public static var copiesFolder: URL {
        FileManager.default.temporaryDirectory
            .appendingPathComponent("swift-game-modules", isDirectory: true)
            .appendingPathComponent(String(ProcessInfo.processInfo.processIdentifier), isDirectory: true)
    }

    /// Copies the library at `url` to a unique name (unless `copy` is false: the caller made
    /// a unique file already), maps it, checks it and calls its entry point.
    public static func load(_ url: URL, copy: Bool = true) throws -> LoadedGameModule {
        #if os(macOS) || os(Linux)
        guard FileManager.default.fileExists(atPath: url.path) else { throw GameModuleError.notFound(url.path) }
        let loadedURL = copy ? try makeCopy(of: url) : url
        // RTLD_LOCAL: two versions of a module may define the same symbols.
        let (opened, duplicates) = filteringDuplicateClassWarnings { dlopen(loadedURL.path, RTLD_NOW | RTLD_LOCAL) }
        guard let handle = opened else {
            throw GameModuleError.loadFailed(dlerror().map { String(cString: $0) } ?? "dlopen failed")
        }
        // A copy of Engine inside the module would define the marker at another address.
        if let theirs = dlsym(handle, GameModuleABI.engineMarker), theirs != acroHostMarkerAddress {
            throw GameModuleError.embedsEngine(url.lastPathComponent)
        }
        let main = dlsym(handle, GameModuleABI.entryPoint) ?? dlsym(handle, GameModuleABI.legacyEntryPoint)
        let scripts = dlsym(handle, GameModuleABI.scriptsEntryPoint)
        let module = try register(main: main, scripts: scripts, url: url)
        let loaded = LoadedGameModule(module: module, sourceURL: url, loadedURL: loadedURL, handle: handle)
        loaded.duplicateClassWarnings = duplicates
        return loaded
        #elseif os(Windows)
        guard FileManager.default.fileExists(atPath: url.path) else { throw GameModuleError.notFound(url.path) }
        let loadedURL = copy ? try makeCopy(of: url) : url
        // The module imports Engine from Engine.dll, which the host has loaded already: the
        // loader binds the import to that copy by name, so host and module share one Engine.
        let path = loadedURL.withUnsafeFileSystemRepresentation { String(cString: $0!) }
        guard let module = path.withCString(encodedAs: UTF16.self, { LoadLibraryW($0) }) else {
            throw GameModuleError.loadFailed(windowsErrorMessage(GetLastError()))
        }
        let handle = UnsafeMutableRawPointer(module)
        if let theirs = GetProcAddress(module, GameModuleABI.engineMarker),
           unsafeBitCast(theirs, to: UnsafeMutableRawPointer.self) != acroHostMarkerAddress {
            throw GameModuleError.embedsEngine(url.lastPathComponent)
        }
        let main = (GetProcAddress(module, GameModuleABI.entryPoint) ?? GetProcAddress(module, GameModuleABI.legacyEntryPoint))
            .map { unsafeBitCast($0, to: UnsafeMutableRawPointer.self) }
        let scripts = GetProcAddress(module, GameModuleABI.scriptsEntryPoint).map { unsafeBitCast($0, to: UnsafeMutableRawPointer.self) }
        let gameModule = try register(main: main, scripts: scripts, url: url)
        return LoadedGameModule(module: gameModule, sourceURL: url, loadedURL: loadedURL, handle: handle)
        #else
        throw GameModuleError.unsupported
        #endif
    }

    /// Calls the module's entry points (the main one, then the generated scripts one; at least
    /// one) on a new `GameModule`, named after the library (its target) when they set no name.
    static func register(main: UnsafeMutableRawPointer?, scripts: UnsafeMutableRawPointer?, url: URL) throws -> GameModule {
        guard main != nil || scripts != nil else { throw GameModuleError.noEntryPoint(url.lastPathComponent) }
        typealias Entry = @convention(c) (UnsafeMutableRawPointer) -> Int32
        let mainEntry = main.map { unsafeBitCast($0, to: Entry.self) }
        let scriptsEntry = scripts.map { unsafeBitCast($0, to: Entry.self) }
        let module = GameModule()
        let version = withExtendedLifetime(module) {
            GameModuleABI.callEntryPoints(Unmanaged.passUnretained(module).toOpaque(),
                                          main: mainEntry.map { entry in { entry($0) } },
                                          scripts: scriptsEntry.map { entry in { entry($0) } })
        }
        guard version == GameModuleABI.version else { throw GameModuleError.versionMismatch(version) }
        if module.name.isEmpty { module.name = defaultName(for: url) }
        return module
    }

    /// A module's name from its library's: "SampleGame-3.dylib" (a numbered copy) → "SampleGame".
    static func defaultName(for url: URL) -> String {
        let base = url.deletingPathExtension().lastPathComponent
        if let dash = base.lastIndex(of: "-"), dash != base.startIndex,
           !base[base.index(after: dash)...].isEmpty, base[base.index(after: dash)...].allSatisfy(\.isNumber) {
            return String(base[..<dash])
        }
        return base
    }

    #if os(Windows)
    /// The system's text for a Win32 error code, with the code.
    static func windowsErrorMessage(_ code: DWORD) -> String {
        var buffer: LPWSTR?
        let flags = DWORD(FORMAT_MESSAGE_ALLOCATE_BUFFER | FORMAT_MESSAGE_FROM_SYSTEM | FORMAT_MESSAGE_IGNORE_INSERTS)
        let length = withUnsafeMutablePointer(to: &buffer) { pointer in
            pointer.withMemoryRebound(to: WCHAR.self, capacity: 1) {
                FormatMessageW(flags, nil, code, 0, $0, 0, nil)
            }
        }
        defer { if let buffer { LocalFree(buffer) } }
        guard length > 0, let buffer else { return "Windows error \(code)" }
        let text = String(decodingCString: buffer, as: UTF16.self).trimmingCharacters(in: .whitespacesAndNewlines)
        // 126 (module not found) is usually a missing dependency, not the module itself.
        let hint = code == 126 ? " (a DLL it depends on wasn't found: Engine.dll or the Swift runtime)" : ""
        return "\(text) (Windows error \(code))\(hint)"
    }
    #endif

    /// Runs `body` (a `dlopen`) with standard error going to a temporary file, then passes on
    /// what was printed except the Objective-C runtime's "Class X is implemented in both A
    /// and B" lines, returning how many it dropped.
    ///
    /// Every Swift class on Darwin, not only NSObject subclasses, is registered with the
    /// Objective-C runtime under its mangled name, so mapping a second copy of a module
    /// (a reload) re-registers the same names and the runtime warns once per class. Here that
    /// is expected and harmless: Swift code finds types through metadata pointers, not class
    /// names, and the old copy is never called again. The only way to avoid the registration
    /// is a different module name per build, which SwiftPM-built objects can't have. Lines
    /// from other threads in that window are passed on after it, in order.
    static func filteringDuplicateClassWarnings<T>(_ body: () -> T) -> (T, Int) {
        #if canImport(Darwin)
        var template = Array((NSTemporaryDirectory() + "game-module-stderr-XXXXXX").utf8CString)
        let file = template.withUnsafeMutableBufferPointer { mkstemp($0.baseAddress!) }
        guard file >= 0 else { return (body(), 0) }
        let path = String(cString: template)
        unlink(path)
        fflush(stderr)
        let saved = dup(2)
        dup2(file, 2)
        let result = body()
        fflush(stderr)
        dup2(saved, 2)
        close(saved)
        lseek(file, 0, SEEK_SET)
        var data = Data()
        var buffer = [UInt8](repeating: 0, count: 16 * 1024)
        while true {
            let count = buffer.withUnsafeMutableBytes { read(file, $0.baseAddress, $0.count) }
            if count <= 0 { break }
            data.append(contentsOf: buffer[0..<count])
        }
        close(file)
        var dropped = 0
        let kept = String(decoding: data, as: UTF8.self).split(separator: "\n", omittingEmptySubsequences: false).filter { line in
            let duplicate = line.hasPrefix("objc[") && line.contains(" is implemented in both ")
            if duplicate { dropped += 1 }
            return !duplicate
        }.joined(separator: "\n")
        if !kept.isEmpty { FileHandle.standardError.write(Data(kept.utf8)) }
        return (result, dropped)
        #else
        return (body(), 0)
        #endif
    }

    /// A unique path in `copiesFolder` for a new copy of a library named like `url`.
    public static func uniqueCopyURL(for url: URL) throws -> URL {
        let folder = copiesFolder
        try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
        loads += 1
        let base = url.deletingPathExtension().lastPathComponent
        let ext = url.pathExtension.isEmpty ? libraryExtension : url.pathExtension
        return folder.appendingPathComponent("\(base)-\(loads).\(ext)")
    }

    private static func makeCopy(of url: URL) throws -> URL {
        let destination = try uniqueCopyURL(for: url)
        try? FileManager.default.removeItem(at: destination)
        try FileManager.default.copyItem(at: url, to: destination)
        return destination
    }

    /// "dylib" on Apple platforms, "dll" on Windows, "so" elsewhere.
    public static var libraryExtension: String {
        #if canImport(Darwin)
        "dylib"
        #elseif os(Windows)
        "dll"
        #else
        "so"
        #endif
    }
}
