#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineScene

// EngineSteam (Roadmap 7C): Steam integration as an optional layer. Nothing here links the
// Steamworks SDK: `SteamworksBackend` loads its library (libsteam_api.dylib / .so,
// steam_api64.dll) at run time and calls its flat C API, so the engine builds, tests and runs
// without the SDK, and a game without the library (or not started from Steam) simply has no
// Steam. Everything above the backend talks to `SteamBackend`, which `FakeSteamBackend`
// implements in memory for tests and for trying a game's Steam features without the client.
//
// Layers:
// - `SteamBackend`: the calls the engine makes (stats and achievements, Remote Storage, rich
//   presence, the overlay, Steam Input, Steam Deck checks) and the callbacks it reads back.
// - `Steam` (Steam.swift): runs a backend for a game: achievements and stats sync
//   (`SteamAchievements`), cloud saves (`SteamCloudSaves` behind `SaveGames.cloud`), rich
//   presence from the scene, overlay callbacks (the game pauses), Steam Deck defaults.
// - `SteamDepots` (SteamDepots.swift): the export step that lays out depots for `steamcmd`.

/// What Steam told the game since the last frame (`SteamBackend.runFrame`).
public enum SteamEvent: Equatable, Sendable {
    /// The overlay opened (true) or closed (Shift+Tab, the Steam button on a Deck).
    case overlay(active: Bool)
    /// The floating gamepad keyboard closed (`submitted` false: cancelled).
    case keyboardDismissed(submitted: Bool)
    /// Stats and achievements reached Steam's servers (or didn't).
    case statsStored(succeeded: Bool)
    /// The Steam client is shutting down: save and quit.
    case shutdown
}

/// Why Steam didn't start.
public enum SteamStartError: Error, Equatable, Sendable, CustomStringConvertible {
    /// No libsteam_api / steam_api64 next to the game or in `ACRO_STEAM_API`.
    case libraryNotFound([String])
    /// The library is missing a function the engine needs (a very old SDK).
    case missingSymbol(String)
    /// `SteamAPI_Init` failed: Steam isn't running, the app ID is unknown, or the account doesn't own it.
    case initFailed(String)
    /// Not on this platform (WebAssembly).
    case unsupportedPlatform

    public var description: String {
        switch self {
        case .libraryNotFound(let tried): "No Steamworks library found (tried \(tried.joined(separator: ", "))); set ACRO_STEAM_API or ship it next to the game"
        case .missingSymbol(let name): "The Steamworks library has no \(name) (SDK too old)"
        case .initFailed(let message): "SteamAPI_Init failed: \(message)"
        case .unsupportedPlatform: "Steam isn't available on this platform"
        }
    }
}

/// The calls the engine makes to Steam. `SteamworksBackend` is the real one; `FakeSteamBackend`
/// keeps everything in memory. Names are Steam's API names (achievements, stats, Remote Storage
/// files, rich presence keys).
@MainActor
public protocol SteamBackend: AnyObject {
    /// Whether the connection to the Steam client is up.
    var isRunning: Bool { get }
    var appID: UInt32 { get }
    /// Running on a Steam Deck (`ISteamUtils::IsSteamRunningOnSteamDeck`).
    var isSteamDeck: Bool { get }
    /// Started from Big Picture mode (a TV, a controller in hand).
    var isBigPicture: Bool { get }
    /// The language the player picked for the game in Steam ("english", "german", "schinese"; "" unknown).
    var gameLanguage: String { get }
    /// The player's Steam ID (0 unknown).
    var steamID: UInt64 { get }

    /// Pumps Steam's callbacks (call once a frame) and returns the ones the engine cares about.
    func runFrame() -> [SteamEvent]
    func shutdown()

    // Stats and achievements (ISteamUserStats)
    /// Whether `name` is unlocked; nil for an achievement the app doesn't define, or before stats arrived.
    func achievement(_ name: String) -> Bool?
    func setAchievement(_ name: String) -> Bool
    func clearAchievement(_ name: String) -> Bool
    func statInt(_ name: String) -> Int32?
    func statFloat(_ name: String) -> Float?
    func setStat(_ name: String, int value: Int32) -> Bool
    func setStat(_ name: String, float value: Float) -> Bool
    func indicateProgress(_ name: String, current: UInt32, max: UInt32) -> Bool
    /// Sends changed stats and achievements to Steam (the overlay shows unlocks then).
    func storeStats() -> Bool
    func resetAllStats(achievementsToo: Bool) -> Bool

    // Remote Storage (Steam Cloud)
    /// Whether both the player's account and the app have Steam Cloud on.
    var isCloudEnabled: Bool { get }
    func cloudFiles() -> [SaveCloudFile]
    func cloudRead(_ name: String) -> Data?
    func cloudWrite(_ name: String, _ data: Data) -> Bool
    func cloudDelete(_ name: String) -> Bool

    // Friends: rich presence and the overlay
    /// Sets (or with nil clears) one rich presence key ("status", "steam_display", "steam_player_group").
    func setRichPresence(_ key: String, _ value: String?) -> Bool
    func clearRichPresence()
    /// Opens the overlay at a page: "friends", "community", "players", "settings", "achievements", "stats".
    func activateOverlay(_ dialog: String)
    func activateOverlayToWebPage(_ url: String)

    // Steam Input and the Deck keyboard
    /// Starts Steam Input, with the game's action manifest when one is given.
    func startInput(manifestPath: String?) -> Bool
    /// Shows the floating gamepad keyboard over a text field (Steam Deck, Big Picture).
    func showFloatingKeyboard(multiline: Bool, x: Int32, y: Int32, width: Int32, height: Int32) -> Bool
}

/// A Steam that lives in memory: tests, and running a game's Steam features without the client
/// (`ACRO_FAKE_STEAM=1` in GameRunner). It behaves like the real one where the engine relies on
/// it: achievements and stats only exist when defined, changes reach the "server" on
/// `storeStats`, the cloud has a quota, and events queue until `runFrame`.
@MainActor
public final class FakeSteamBackend: SteamBackend {
    public var isRunning = true
    public var appID: UInt32
    public var isSteamDeck = false
    public var isBigPicture = false
    public var gameLanguage = "english"
    public var steamID: UInt64 = 76_561_197_960_265_728  // the first individual account ID (a placeholder)

    /// The app's achievements (API names) and whether each is unlocked, as the client sees them.
    public var achievements: [String: Bool]
    /// The app's stats: INT stats and FLOAT stats.
    public var intStats: [String: Int32]
    public var floatStats: [String: Float]
    /// What reached the "server" (copied on `storeStats`).
    public private(set) var storedAchievements: [String: Bool] = [:]
    public private(set) var storedIntStats: [String: Int32] = [:]
    public private(set) var storedFloatStats: [String: Float] = [:]
    public private(set) var storeCount = 0
    /// Every progress popup shown: (name, current, max).
    public private(set) var progressShown: [(name: String, current: UInt32, max: UInt32)] = []

    /// Steam Cloud's files, and whether it's on.
    public var cloud: [String: (data: Data, modified: Date)] = [:]
    public var isCloudEnabled = true
    /// Bytes the cloud takes before writes fail.
    public var cloudQuota = 100 * 1_048_576

    public private(set) var richPresence: [String: String] = [:]
    /// The overlay pages opened, in order.
    public private(set) var overlayPages: [String] = []
    public private(set) var inputManifest: String?
    public private(set) var inputStarted = false
    public private(set) var keyboardShown = 0
    public private(set) var didShutdown = false
    /// Lobbies (Roadmap 8B): a player of an in-memory matchmaking hub (`FakeSteamMatchmaking`);
    /// several fake backends share one hub for several players in one process.
    public var matchmaking: FakeSteamMatchmaking.Client?
    /// Every call, in order ("setAchievement collector", "storeStats"): what tests check.
    public private(set) var calls: [String] = []
    private var pending: [SteamEvent] = []

    public init(appID: UInt32 = 0, achievements: [String] = [], intStats: [String] = [], floatStats: [String] = []) {
        self.appID = appID
        self.achievements = Dictionary(uniqueKeysWithValues: achievements.map { ($0, false) })
        self.intStats = Dictionary(uniqueKeysWithValues: intStats.map { ($0, 0) })
        self.floatStats = Dictionary(uniqueKeysWithValues: floatStats.map { ($0, 0) })
    }

    /// Queues a callback for the next `runFrame` (the overlay opening, Steam shutting down).
    public func post(_ event: SteamEvent) { pending.append(event) }

    /// Unlocks an achievement as if another machine had (it shows up on the next sync).
    public func unlockRemotely(_ name: String) {
        achievements[name] = true
        storedAchievements[name] = true
    }

    public func runFrame() -> [SteamEvent] {
        defer { pending = [] }
        return pending
    }

    public func shutdown() {
        calls.append("shutdown")
        didShutdown = true
        isRunning = false
    }

    public func achievement(_ name: String) -> Bool? { isRunning ? achievements[name] : nil }

    public func setAchievement(_ name: String) -> Bool {
        calls.append("setAchievement \(name)")
        guard isRunning, achievements[name] != nil else { return false }
        achievements[name] = true
        return true
    }

    public func clearAchievement(_ name: String) -> Bool {
        calls.append("clearAchievement \(name)")
        guard isRunning, achievements[name] != nil else { return false }
        achievements[name] = false
        return true
    }

    public func statInt(_ name: String) -> Int32? { isRunning ? intStats[name] : nil }
    public func statFloat(_ name: String) -> Float? { isRunning ? floatStats[name] : nil }

    public func setStat(_ name: String, int value: Int32) -> Bool {
        calls.append("setStat \(name) \(value)")
        guard isRunning, intStats[name] != nil else { return false }
        intStats[name] = value
        return true
    }

    public func setStat(_ name: String, float value: Float) -> Bool {
        calls.append("setStat \(name) \(value)")
        guard isRunning, floatStats[name] != nil else { return false }
        floatStats[name] = value
        return true
    }

    public func indicateProgress(_ name: String, current: UInt32, max: UInt32) -> Bool {
        calls.append("indicateProgress \(name) \(current)/\(max)")
        guard isRunning, achievements[name] != nil else { return false }
        progressShown.append((name, current, max))
        return true
    }

    public func storeStats() -> Bool {
        calls.append("storeStats")
        guard isRunning else { return false }
        storedAchievements = achievements
        storedIntStats = intStats
        storedFloatStats = floatStats
        storeCount += 1
        pending.append(.statsStored(succeeded: true))
        return true
    }

    public func resetAllStats(achievementsToo: Bool) -> Bool {
        calls.append("resetAllStats \(achievementsToo)")
        for key in intStats.keys { intStats[key] = 0 }
        for key in floatStats.keys { floatStats[key] = 0 }
        if achievementsToo { for key in achievements.keys { achievements[key] = false } }
        return isRunning
    }

    public func cloudFiles() -> [SaveCloudFile] {
        guard isRunning, isCloudEnabled else { return [] }
        return cloud.keys.sorted().map { SaveCloudFile(name: $0, size: cloud[$0]!.data.count, modified: cloud[$0]!.modified) }
    }

    public func cloudRead(_ name: String) -> Data? { isRunning && isCloudEnabled ? cloud[name]?.data : nil }

    public func cloudWrite(_ name: String, _ data: Data) -> Bool {
        calls.append("cloudWrite \(name)")
        guard isRunning, isCloudEnabled else { return false }
        let used = cloud.filter { $0.key != name }.values.reduce(0) { $0 + $1.data.count }
        guard used + data.count <= cloudQuota else { return false }
        cloud[name] = (data, Date())
        return true
    }

    public func cloudDelete(_ name: String) -> Bool {
        calls.append("cloudDelete \(name)")
        guard isRunning, isCloudEnabled else { return false }
        return cloud.removeValue(forKey: name) != nil
    }

    public func setRichPresence(_ key: String, _ value: String?) -> Bool {
        calls.append("setRichPresence \(key)=\(value ?? "")")
        guard isRunning else { return false }
        if let value, !value.isEmpty { richPresence[key] = value } else { richPresence[key] = nil }
        return true
    }

    public func clearRichPresence() {
        calls.append("clearRichPresence")
        richPresence = [:]
    }

    public func activateOverlay(_ dialog: String) {
        calls.append("activateOverlay \(dialog)")
        overlayPages.append(dialog)
        pending.append(.overlay(active: true))
    }

    public func activateOverlayToWebPage(_ url: String) {
        calls.append("activateOverlayToWebPage \(url)")
        overlayPages.append(url)
        pending.append(.overlay(active: true))
    }

    public func startInput(manifestPath: String?) -> Bool {
        calls.append("startInput \(manifestPath ?? "")")
        inputStarted = isRunning
        inputManifest = manifestPath
        return isRunning
    }

    public func showFloatingKeyboard(multiline: Bool, x: Int32, y: Int32, width: Int32, height: Int32) -> Bool {
        calls.append("showFloatingKeyboard")
        guard isRunning, isSteamDeck || isBigPicture else { return false }
        keyboardShown += 1
        return true
    }
}
