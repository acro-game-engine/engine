#if canImport(Darwin)
import Darwin
#elseif canImport(Glibc)
import Glibc
#elseif canImport(Musl)
import Musl
#elseif os(Windows)
import WinSDK
import ucrt
#endif
#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// The real Steam: the Steamworks SDK's flat C API (steam_api_flat.h), loaded at run time. The
// library is the SDK's redistributable, which the game ships beside its executable (the export's
// depot step copies it from STEAMWORKS_SDK when that is set); nothing in the engine's repository
// or build comes from the SDK. Looked for, in order: $ACRO_STEAM_API (a full path), next to the
// executable, in a macOS app's Frameworks folder, then by name (the system's search).
//
// Versions: interfaces are fetched through their versioned accessors (SteamAPI_SteamUserStats_v013,
// then older ones), and SteamAPI_InitFlat (SDK 1.58+) is preferred to SteamAPI_Init. Callbacks
// use manual dispatch (SteamAPI_ManualDispatch_*), so no C++ callback objects are needed.
//
// A development run needs Steam to know the app: steam_appid.txt in the working directory (the
// export writes one beside the executable, and keeps it out of the depots), or the app ID given to
// `load(appID:)`, which sets SteamAppId for the process when there is no such file.

#if canImport(Darwin) || canImport(Glibc) || canImport(Musl) || os(Windows)

/// The Steamworks flat API loaded at run time. See the notes at the top of SteamworksBackend.swift.
@MainActor
public final class SteamworksBackend: SteamBackend {
    public private(set) var isRunning = false
    public private(set) var appID: UInt32 = 0
    public private(set) var isSteamDeck = false
    public private(set) var isBigPicture = false
    public private(set) var gameLanguage = ""
    public private(set) var steamID: UInt64 = 0
    /// The library that was loaded.
    public let libraryPath: String

    private let api: API
    private var pipe: Int32 = 0
    private var userStats: UnsafeMutableRawPointer?
    private var remoteStorage: UnsafeMutableRawPointer?
    private var friends: UnsafeMutableRawPointer?
    private var utils: UnsafeMutableRawPointer?
    private var input: UnsafeMutableRawPointer?
    private var inputRunning = false
    /// Steam's CallbackMsg_t (HSteamUser, int, uint8 *, int): the same offsets with Steam's 4-byte
    /// packing (macOS, Linux) and 8-byte packing (Windows) on 64-bit.
    nonisolated(unsafe) private let callback = UnsafeMutableRawPointer.allocate(byteCount: 32, alignment: 8)

    /// The library names tried, in order.
    public static var candidates: [String] {
        var paths: [String] = []
        if let custom = ProcessInfo.processInfo.environment["ACRO_STEAM_API"], !custom.isEmpty { paths.append(custom) }
        #if os(Windows)
        let name = "steam_api64.dll"
        #elseif canImport(Darwin)
        let name = "libsteam_api.dylib"
        #else
        let name = "libsteam_api.so"
        #endif
        if let executable = Bundle.main.executableURL?.deletingLastPathComponent() {
            paths.append(executable.appendingPathComponent(name).path)
            paths.append(executable.deletingLastPathComponent().appendingPathComponent("Frameworks/\(name)").path)
            paths.append(executable.appendingPathComponent("lib/\(name)").path)
        }
        paths.append(FileManager.default.currentDirectoryPath + "/" + name)
        paths.append(name)
        var seen = Set<String>()
        return paths.filter { seen.insert($0).inserted }
    }

    /// Loads the library, starts the Steam API and fetches the interfaces. `appID` (when not 0)
    /// is set as SteamAppId for a development run without steam_appid.txt; `restartIfNecessary`
    /// relaunches the game through Steam when it was started outside it (the process should then
    /// quit: `.initFailed("restarting through Steam")`).
    public static func load(appID: UInt32 = 0, restartIfNecessary: Bool = false) -> Result<SteamworksBackend, SteamStartError> {
        var tried: [String] = []
        for path in candidates {
            tried.append(path)
            guard let symbol = openLibrary(path) else { continue }
            guard let api = API(symbol) else { return .failure(.missingSymbol("SteamAPI_Init / SteamAPI_InitFlat")) }
            if appID != 0 {
                if restartIfNecessary, let restart = api.restartAppIfNecessary, restart(appID) {
                    return .failure(.initFailed("restarting through Steam"))
                }
                setDevelopmentAppID(appID)
            }
            let backend = SteamworksBackend(path: path, api: api)
            if let error = backend.start() { return .failure(error) }
            return .success(backend)
        }
        return .failure(.libraryNotFound(tried))
    }

    private init(path: String, api: API) {
        libraryPath = path
        self.api = api
    }

    deinit { callback.deallocate() }

    /// Sets SteamAppId / SteamGameId for this process unless a steam_appid.txt is there (Steam reads either).
    static func setDevelopmentAppID(_ appID: UInt32) {
        let fm = FileManager.default
        var folders = [fm.currentDirectoryPath]
        if let executable = Bundle.main.executableURL?.deletingLastPathComponent().path { folders.append(executable) }
        guard !folders.contains(where: { fm.fileExists(atPath: $0 + "/steam_appid.txt") }) else { return }
        for key in ["SteamAppId", "SteamGameId"] { Steam.setEnvironment(key, "\(appID)") }
    }

    private func start() -> SteamStartError? {
        if let initFlat = api.initFlat {
            var message = [CChar](repeating: 0, count: 1024)
            let result = initFlat(&message)
            if result != 0 {
                let text = String(decoding: message.prefix { $0 != 0 }.map { UInt8(bitPattern: $0) }, as: UTF8.self)
                return .initFailed(text.isEmpty ? "error \(result) (is Steam running, and does this account own the app?)" : text)
            }
        } else if let initLegacy = api.initLegacy {
            guard initLegacy() else { return .initFailed("is Steam running, and does this account own the app?") }
        }
        isRunning = true
        api.manualDispatchInit?()
        pipe = api.getPipe?() ?? 0
        userStats = api.accessor(["SteamAPI_SteamUserStats_v013", "SteamAPI_SteamUserStats_v012", "SteamAPI_SteamUserStats_v011"])
        remoteStorage = api.accessor(["SteamAPI_SteamRemoteStorage_v016", "SteamAPI_SteamRemoteStorage_v014"])
        friends = api.accessor(["SteamAPI_SteamFriends_v018", "SteamAPI_SteamFriends_v017"])
        utils = api.accessor(["SteamAPI_SteamUtils_v010", "SteamAPI_SteamUtils_v009"])
        input = api.accessor(["SteamAPI_SteamInput_v006", "SteamAPI_SteamInput_v005"])
        let apps = api.accessor(["SteamAPI_SteamApps_v008"])
        let user = api.accessor(["SteamAPI_SteamUser_v023", "SteamAPI_SteamUser_v022", "SteamAPI_SteamUser_v021"])
        if let utils {
            appID = api.fn("SteamAPI_ISteamUtils_GetAppID", SelfU32.self)?(utils) ?? 0
            isSteamDeck = api.fn("SteamAPI_ISteamUtils_IsSteamRunningOnSteamDeck", SelfBool.self)?(utils) ?? false
            isBigPicture = api.fn("SteamAPI_ISteamUtils_IsSteamInBigPictureMode", SelfBool.self)?(utils) ?? false
        }
        if let apps, let language = api.fn("SteamAPI_ISteamApps_GetCurrentGameLanguage", SelfString.self)?(apps) {
            gameLanguage = String(cString: language)
        }
        if let user { steamID = api.fn("SteamAPI_ISteamUser_GetSteamID", SelfU64.self)?(user) ?? 0 }
        // SDKs before 1.61 load the user's stats on request (later ones at start).
        if let userStats { _ = api.fn("SteamAPI_ISteamUserStats_RequestCurrentStats", SelfBool.self)?(userStats) }
        return nil
    }

    public func runFrame() -> [SteamEvent] {
        guard isRunning else { return [] }
        var events: [SteamEvent] = []
        if let runFrame = api.manualDispatchRunFrame, let next = api.manualDispatchNext, let free = api.manualDispatchFree {
            runFrame(pipe)
            while next(pipe, callback) {
                let id = callback.load(fromByteOffset: 4, as: Int32.self)
                let param = callback.load(fromByteOffset: 8, as: UnsafeMutableRawPointer?.self)
                let size = callback.load(fromByteOffset: 16, as: Int32.self)
                switch id {
                case 331 where param != nil && size >= 1:  // GameOverlayActivated_t: uint8 m_bActive first
                    events.append(.overlay(active: param!.load(as: UInt8.self) != 0))
                case 738 where param != nil && size >= 1:  // FloatingGamepadTextInputDismissed_t
                    events.append(.keyboardDismissed(submitted: true))
                case 1102 where param != nil && size >= 12:  // UserStatsStored_t: uint64 game id, EResult (1 = OK)
                    events.append(.statsStored(succeeded: param!.loadUnaligned(fromByteOffset: 8, as: Int32.self) == 1))
                case 104:  // SteamShutdown_t
                    events.append(.shutdown)
                default:
                    break
                }
                free(pipe)
            }
        } else {
            api.runCallbacks?()
        }
        if inputRunning, let input { api.fn("SteamAPI_ISteamInput_RunFrame", SelfBoolArg.self)?(input, false) }
        return events
    }

    public func shutdown() {
        guard isRunning else { return }
        if inputRunning, let input { _ = api.fn("SteamAPI_ISteamInput_Shutdown", SelfBool.self)?(input) }
        inputRunning = false
        api.shutdown?()
        isRunning = false
    }

    // MARK: Stats and achievements

    public func achievement(_ name: String) -> Bool? {
        guard let userStats, let get = api.fn("SteamAPI_ISteamUserStats_GetAchievement", GetAchievement.self) else { return nil }
        var achieved = false
        return get(userStats, name, &achieved) ? achieved : nil
    }

    public func setAchievement(_ name: String) -> Bool {
        guard let userStats else { return false }
        return api.fn("SteamAPI_ISteamUserStats_SetAchievement", SelfName.self)?(userStats, name) ?? false
    }

    public func clearAchievement(_ name: String) -> Bool {
        guard let userStats else { return false }
        return api.fn("SteamAPI_ISteamUserStats_ClearAchievement", SelfName.self)?(userStats, name) ?? false
    }

    public func statInt(_ name: String) -> Int32? {
        guard let userStats, let get = api.fn("SteamAPI_ISteamUserStats_GetStatInt32", GetStatInt.self) else { return nil }
        var value: Int32 = 0
        return get(userStats, name, &value) ? value : nil
    }

    public func statFloat(_ name: String) -> Float? {
        guard let userStats, let get = api.fn("SteamAPI_ISteamUserStats_GetStatFloat", GetStatFloat.self) else { return nil }
        var value: Float = 0
        return get(userStats, name, &value) ? value : nil
    }

    public func setStat(_ name: String, int value: Int32) -> Bool {
        guard let userStats else { return false }
        return api.fn("SteamAPI_ISteamUserStats_SetStatInt32", SetStatInt.self)?(userStats, name, value) ?? false
    }

    public func setStat(_ name: String, float value: Float) -> Bool {
        guard let userStats else { return false }
        return api.fn("SteamAPI_ISteamUserStats_SetStatFloat", SetStatFloat.self)?(userStats, name, value) ?? false
    }

    public func indicateProgress(_ name: String, current: UInt32, max: UInt32) -> Bool {
        guard let userStats else { return false }
        return api.fn("SteamAPI_ISteamUserStats_IndicateAchievementProgress", Progress.self)?(userStats, name, current, max) ?? false
    }

    public func storeStats() -> Bool {
        guard let userStats else { return false }
        return api.fn("SteamAPI_ISteamUserStats_StoreStats", SelfBool.self)?(userStats) ?? false
    }

    public func resetAllStats(achievementsToo: Bool) -> Bool {
        guard let userStats else { return false }
        return api.fn("SteamAPI_ISteamUserStats_ResetAllStats", SelfBoolArgBool.self)?(userStats, achievementsToo) ?? false
    }

    // MARK: Remote Storage

    public var isCloudEnabled: Bool {
        guard let remoteStorage else { return false }
        let account = api.fn("SteamAPI_ISteamRemoteStorage_IsCloudEnabledForAccount", SelfBool.self)?(remoteStorage) ?? false
        let app = api.fn("SteamAPI_ISteamRemoteStorage_IsCloudEnabledForApp", SelfBool.self)?(remoteStorage) ?? false
        return account && app
    }

    public func cloudFiles() -> [SaveCloudFile] {
        guard let remoteStorage, let count = api.fn("SteamAPI_ISteamRemoteStorage_GetFileCount", SelfI32.self),
              let nameAndSize = api.fn("SteamAPI_ISteamRemoteStorage_GetFileNameAndSize", FileNameAndSize.self) else { return [] }
        let timestamp = api.fn("SteamAPI_ISteamRemoteStorage_GetFileTimestamp", SelfNameI64.self)
        var files: [SaveCloudFile] = []
        for index in 0..<max(count(remoteStorage), 0) {
            var size: Int32 = 0
            guard let cName = nameAndSize(remoteStorage, index, &size) else { continue }
            let name = String(cString: cName)
            let seconds = timestamp?(remoteStorage, name) ?? 0
            files.append(SaveCloudFile(name: name, size: Int(size), modified: Date(timeIntervalSince1970: Double(seconds))))
        }
        return files
    }

    public func cloudRead(_ name: String) -> Data? {
        guard let remoteStorage, let sizeOf = api.fn("SteamAPI_ISteamRemoteStorage_GetFileSize", SelfNameI32.self),
              let read = api.fn("SteamAPI_ISteamRemoteStorage_FileRead", FileRead.self) else { return nil }
        let size = sizeOf(remoteStorage, name)
        guard size > 0 else { return size == 0 ? Data() : nil }
        var data = Data(count: Int(size))
        let got = data.withUnsafeMutableBytes { read(remoteStorage, name, $0.baseAddress!, size) }
        return got == size ? data : nil
    }

    public func cloudWrite(_ name: String, _ data: Data) -> Bool {
        guard let remoteStorage, let write = api.fn("SteamAPI_ISteamRemoteStorage_FileWrite", FileWrite.self),
              data.count <= Int(Int32.max) else { return false }
        return data.withUnsafeBytes { bytes in
            let empty: UInt8 = 0
            return withUnsafePointer(to: empty) { fallback in
                write(remoteStorage, name, bytes.baseAddress ?? UnsafeRawPointer(fallback), Int32(data.count))
            }
        }
    }

    public func cloudDelete(_ name: String) -> Bool {
        guard let remoteStorage else { return false }
        return api.fn("SteamAPI_ISteamRemoteStorage_FileDelete", SelfName.self)?(remoteStorage, name) ?? false
    }

    // MARK: Friends

    public func setRichPresence(_ key: String, _ value: String?) -> Bool {
        guard let friends else { return false }
        return api.fn("SteamAPI_ISteamFriends_SetRichPresence", SelfNameValue.self)?(friends, key, value ?? "") ?? false
    }

    public func clearRichPresence() {
        guard let friends else { return }
        api.fn("SteamAPI_ISteamFriends_ClearRichPresence", SelfVoid.self)?(friends)
    }

    public func activateOverlay(_ dialog: String) {
        guard let friends else { return }
        api.fn("SteamAPI_ISteamFriends_ActivateGameOverlay", SelfNameVoid.self)?(friends, dialog)
    }

    public func activateOverlayToWebPage(_ url: String) {
        guard let friends else { return }
        // k_EActivateGameOverlayToWebPageMode_Default.
        api.fn("SteamAPI_ISteamFriends_ActivateGameOverlayToWebPage", OverlayWeb.self)?(friends, url, 0)
    }

    // MARK: Input

    public func startInput(manifestPath: String?) -> Bool {
        guard let input, let start = api.fn("SteamAPI_ISteamInput_Init", SelfBoolArgBool.self) else { return false }
        // Explicit RunFrame calls (runFrame above), so input updates with the game's frame.
        inputRunning = start(input, true)
        if inputRunning, let manifestPath {
            _ = api.fn("SteamAPI_ISteamInput_SetInputActionManifestFilePath", SelfName.self)?(input, manifestPath)
        }
        return inputRunning
    }

    public func showFloatingKeyboard(multiline: Bool, x: Int32, y: Int32, width: Int32, height: Int32) -> Bool {
        guard let utils else { return false }
        // EFloatingGamepadTextInputMode: 0 single line, 1 multiple lines.
        return api.fn("SteamAPI_ISteamUtils_ShowFloatingGamepadTextInput", Keyboard.self)?(utils, multiline ? 1 : 0, x, y, width, height) ?? false
    }

    // MARK: Loading

    private typealias SelfBool = @convention(c) (UnsafeMutableRawPointer) -> Bool
    private typealias SelfVoid = @convention(c) (UnsafeMutableRawPointer) -> Void
    private typealias SelfU32 = @convention(c) (UnsafeMutableRawPointer) -> UInt32
    private typealias SelfU64 = @convention(c) (UnsafeMutableRawPointer) -> UInt64
    private typealias SelfI32 = @convention(c) (UnsafeMutableRawPointer) -> Int32
    private typealias SelfString = @convention(c) (UnsafeMutableRawPointer) -> UnsafePointer<CChar>?
    private typealias SelfBoolArg = @convention(c) (UnsafeMutableRawPointer, Bool) -> Void
    private typealias SelfBoolArgBool = @convention(c) (UnsafeMutableRawPointer, Bool) -> Bool
    private typealias SelfName = @convention(c) (UnsafeMutableRawPointer, UnsafePointer<CChar>) -> Bool
    private typealias SelfNameVoid = @convention(c) (UnsafeMutableRawPointer, UnsafePointer<CChar>) -> Void
    private typealias SelfNameI32 = @convention(c) (UnsafeMutableRawPointer, UnsafePointer<CChar>) -> Int32
    private typealias SelfNameI64 = @convention(c) (UnsafeMutableRawPointer, UnsafePointer<CChar>) -> Int64
    private typealias SelfNameValue = @convention(c) (UnsafeMutableRawPointer, UnsafePointer<CChar>, UnsafePointer<CChar>) -> Bool
    private typealias GetAchievement = @convention(c) (UnsafeMutableRawPointer, UnsafePointer<CChar>, UnsafeMutablePointer<Bool>) -> Bool
    private typealias GetStatInt = @convention(c) (UnsafeMutableRawPointer, UnsafePointer<CChar>, UnsafeMutablePointer<Int32>) -> Bool
    private typealias GetStatFloat = @convention(c) (UnsafeMutableRawPointer, UnsafePointer<CChar>, UnsafeMutablePointer<Float>) -> Bool
    private typealias SetStatInt = @convention(c) (UnsafeMutableRawPointer, UnsafePointer<CChar>, Int32) -> Bool
    private typealias SetStatFloat = @convention(c) (UnsafeMutableRawPointer, UnsafePointer<CChar>, Float) -> Bool
    private typealias Progress = @convention(c) (UnsafeMutableRawPointer, UnsafePointer<CChar>, UInt32, UInt32) -> Bool
    private typealias FileWrite = @convention(c) (UnsafeMutableRawPointer, UnsafePointer<CChar>, UnsafeRawPointer, Int32) -> Bool
    private typealias FileRead = @convention(c) (UnsafeMutableRawPointer, UnsafePointer<CChar>, UnsafeMutableRawPointer, Int32) -> Int32
    private typealias FileNameAndSize = @convention(c) (UnsafeMutableRawPointer, Int32, UnsafeMutablePointer<Int32>) -> UnsafePointer<CChar>?
    private typealias OverlayWeb = @convention(c) (UnsafeMutableRawPointer, UnsafePointer<CChar>, Int32) -> Void
    private typealias Keyboard = @convention(c) (UnsafeMutableRawPointer, Int32, Int32, Int32, Int32, Int32) -> Bool

    /// The library's global functions, and a lookup for the rest.
    private struct API {
        let symbol: (String) -> UnsafeMutableRawPointer?
        let initFlat: (@convention(c) (UnsafeMutablePointer<CChar>) -> Int32)?
        let initLegacy: (@convention(c) () -> Bool)?
        let shutdown: (@convention(c) () -> Void)?
        let runCallbacks: (@convention(c) () -> Void)?
        let restartAppIfNecessary: (@convention(c) (UInt32) -> Bool)?
        let manualDispatchInit: (@convention(c) () -> Void)?
        let getPipe: (@convention(c) () -> Int32)?
        let manualDispatchRunFrame: (@convention(c) (Int32) -> Void)?
        let manualDispatchNext: (@convention(c) (Int32, UnsafeMutableRawPointer) -> Bool)?
        let manualDispatchFree: (@convention(c) (Int32) -> Void)?

        init?(_ symbol: @escaping (String) -> UnsafeMutableRawPointer?) {
            self.symbol = symbol
            func load<T>(_ name: String, _ type: T.Type) -> T? { symbol(name).map { unsafeBitCast($0, to: type) } }
            initFlat = load("SteamAPI_InitFlat", (@convention(c) (UnsafeMutablePointer<CChar>) -> Int32).self)
            initLegacy = load("SteamAPI_Init", (@convention(c) () -> Bool).self)
            guard initFlat != nil || initLegacy != nil else { return nil }
            shutdown = load("SteamAPI_Shutdown", (@convention(c) () -> Void).self)
            runCallbacks = load("SteamAPI_RunCallbacks", (@convention(c) () -> Void).self)
            restartAppIfNecessary = load("SteamAPI_RestartAppIfNecessary", (@convention(c) (UInt32) -> Bool).self)
            manualDispatchInit = load("SteamAPI_ManualDispatch_Init", (@convention(c) () -> Void).self)
            getPipe = load("SteamAPI_GetHSteamPipe", (@convention(c) () -> Int32).self)
            manualDispatchRunFrame = load("SteamAPI_ManualDispatch_RunFrame", (@convention(c) (Int32) -> Void).self)
            manualDispatchNext = load("SteamAPI_ManualDispatch_GetNextCallback", (@convention(c) (Int32, UnsafeMutableRawPointer) -> Bool).self)
            manualDispatchFree = load("SteamAPI_ManualDispatch_FreeLastCallback", (@convention(c) (Int32) -> Void).self)
        }

        func fn<T>(_ name: String, _ type: T.Type) -> T? { symbol(name).map { unsafeBitCast($0, to: type) } }

        /// The first of an interface's versioned accessors the library has, called.
        func accessor(_ names: [String]) -> UnsafeMutableRawPointer? {
            for name in names {
                if let get = fn(name, (@convention(c) () -> UnsafeMutableRawPointer?).self) { return get() }
            }
            return nil
        }
    }

    /// Opens a library and returns its symbol lookup.
    private static func openLibrary(_ path: String) -> ((String) -> UnsafeMutableRawPointer?)? {
        #if os(Windows)
        guard let module = path.withCString(encodedAs: UTF16.self, { LoadLibraryW($0) }) else { return nil }
        return { name in GetProcAddress(module, name).map { unsafeBitCast($0, to: UnsafeMutableRawPointer.self) } }
        #else
        if path.contains("/"), access(path, R_OK) != 0 { return nil }
        guard let handle = dlopen(path, RTLD_NOW | RTLD_LOCAL) else { return nil }
        return { name in dlsym(handle, name) }
        #endif
    }
}

#else

/// No dynamic libraries here (WebAssembly): Steam never starts.
@MainActor
public enum SteamworksBackend {
    public static var candidates: [String] { [] }
    public static func load(appID: UInt32 = 0, restartIfNecessary: Bool = false) -> Result<FakeSteamBackend, SteamStartError> {
        .failure(.unsupportedPlatform)
    }
}

#endif
