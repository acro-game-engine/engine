#if canImport(Darwin)
import Darwin
#elseif canImport(Glibc)
import Glibc
#elseif canImport(Android)
import Android
#elseif canImport(Musl)
import Musl
#elseif os(Windows)
import ucrt
#endif
#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAssets
import EngineCore
import EngineGameplay
import EngineScene

// Steam for a running game (Roadmap 7C). `ScenePlayback` (GameRunner, exported games) starts it
// when `runtime.steam.enabled` and the Steamworks library loads; games and tests can make one
// over any backend:
//
// ```swift
// let steam = Steam(backend: FakeSteamBackend(appID: 0, achievements: ["collector"], intStats: ["coins"]))
// steam.connect(achievements)            // unlocks and stats both ways (SteamAchievements)
// steam.connect(saves)                   // SaveGames.cloud = Steam Cloud, then syncCloud()
// steam.setScenePresence("Level 3")      // rich presence
// steam.onOverlay = { open in if open { ui.showPauseMenu() } }
// steam.update()                         // every frame: callbacks, Steam Input, stats commits
// ```
//
// Steam Deck: `isSteamDeck`, `deckProfile` (the defaults a Deck Verified review checks: legible
// UI at 1280x800, gamepad glyphs, the on-screen keyboard for text) and `localizationLanguage`
// (Steam's game language as a `Localization` code, used when the player picked none).
// Steam Input: Steam presents controllers to the game as an XInput gamepad by default, which the
// engine reads like any other (the Deck-friendly default: no game-side setup, and players' own
// layouts in Steam apply). A game with its own action manifest passes it to `startInput`; the
// export doesn't write one yet.
//
// Rich presence: `setScenePresence` sets `status` (shown in the friends list of games without a
// localization file) and `steam_display` = "#Status_Playing", which the rich presence localization
// file uploaded on the partner site turns into text ("#Status_Playing" "Playing %scene%"), with
// `scene` set to the scene's name.

/// Steam's achievements and stats as an `AchievementPlatform`.
@MainActor
public final class SteamAchievements: AchievementPlatform {
    public let backend: any SteamBackend
    /// Stats changed since the last `storeStats` (committed by `Steam.update` every `commitInterval`).
    public private(set) var hasUncommittedStats = false

    public init(backend: any SteamBackend) {
        self.backend = backend
    }

    public var platformName: String { "steam" }
    public var isAvailable: Bool { backend.isRunning }

    public func unlockedAchievements(among names: [String]) -> Set<String>? {
        var known = false
        var unlocked = Set<String>()
        for name in names {
            guard let achieved = backend.achievement(name) else { continue }
            known = true
            if achieved { unlocked.insert(name) }
        }
        return known || names.isEmpty ? unlocked : nil
    }

    public func unlockAchievement(_ name: String) {
        if !backend.setAchievement(name) { EngineLog.warning("Steam: no achievement '\(name)' in the app's Steamworks settings") }
    }

    public func clearAchievement(_ name: String) { _ = backend.clearAchievement(name) }

    public func stat(_ name: String, type: AchievementStatType) -> Double? {
        switch type {
        case .int: backend.statInt(name).map(Double.init)
        case .float: backend.statFloat(name).map(Double.init)
        }
    }

    public func setStat(_ name: String, _ value: Double, type: AchievementStatType) {
        let ok: Bool
        switch type {
        case .int: ok = backend.setStat(name, int: Int32(clamping: Int64(value.rounded())))
        case .float: ok = backend.setStat(name, float: Float(value))
        }
        if ok { hasUncommittedStats = true }
    }

    public func indicateProgress(_ name: String, current: Int, max: Int) {
        _ = backend.indicateProgress(name, current: UInt32(clamping: current), max: UInt32(clamping: max))
    }

    public func commit() {
        if backend.storeStats() { hasUncommittedStats = false }
    }
}

/// Steam Cloud (Remote Storage) as the place `SaveGames` mirrors its slots to.
@MainActor
public final class SteamCloudSaves: SaveGameCloud {
    public let backend: any SteamBackend
    public init(backend: any SteamBackend) { self.backend = backend }
    public var isEnabled: Bool { backend.isRunning && backend.isCloudEnabled }
    public func files() -> [SaveCloudFile] { backend.cloudFiles() }
    public func read(_ name: String) -> Data? { backend.cloudRead(name) }
    @discardableResult public func write(_ name: String, _ data: Data) -> Bool { backend.cloudWrite(name, data) }
    @discardableResult public func delete(_ name: String) -> Bool { backend.cloudDelete(name) }
}

/// What a Steam Deck wants by default (Deck Verified's checks): the screen, a UI scale that keeps
/// text legible there, gamepad glyphs and the on-screen keyboard for text fields.
public struct SteamDeckProfile: Equatable, Sendable {
    /// The Deck's screen (16:10).
    public var screenWidth = 1280
    public var screenHeight = 800
    /// The UI scale new players start with on a Deck (text at least 9 px tall at 1280x800).
    public var uiScale: Float = 1.25
    /// Show gamepad buttons in prompts rather than keys.
    public var gamepadGlyphs = true
    /// Open the floating keyboard when a text field takes focus.
    public var onScreenKeyboard = true
    public init() {}
}

/// Steam for a running game: see the notes at the top of Steam.swift.
@MainActor
public final class Steam {
    public let backend: any SteamBackend
    public var settings: SteamRuntimeSettings
    public private(set) lazy var achievementsPlatform = SteamAchievements(backend: backend)
    public private(set) lazy var cloud = SteamCloudSaves(backend: backend)
    public var deckProfile = SteamDeckProfile()
    /// Whether the overlay is open now.
    public private(set) var overlayActive = false
    /// Called when the overlay opens (true) or closes; `ScenePlayback` opens the pause menu.
    public var onOverlay: ((Bool) -> Void)?
    /// Called when the Steam client is shutting down (save, then quit).
    public var onShutdown: (() -> Void)?
    /// The events of the last `update`.
    public private(set) var lastEvents: [SteamEvent] = []
    /// The rich presence keys set now.
    public private(set) var presence: [String: String] = [:]
    /// Seconds between commits of changed stats (achievements commit at once).
    public var commitInterval = 30.0
    private var sinceCommit = 0.0
    private weak var achievements: Achievements?

    public init(backend: any SteamBackend, settings: SteamRuntimeSettings = SteamRuntimeSettings(enabled: true)) {
        self.backend = backend
        self.settings = settings
    }

    /// Starts the real Steam (`SteamworksBackend`) for `settings`, or the in-memory one when
    /// ACRO_FAKE_STEAM=1. Fails when Steam integration is off, the library isn't there or Steam
    /// isn't running; the game then runs without it.
    public static func start(settings: SteamRuntimeSettings, environment: [String: String] = ProcessInfo.processInfo.environment)
        -> Result<Steam, SteamStartError> {
        if environment["ACRO_FAKE_STEAM"] == "1" {
            let fake = FakeSteamBackend(appID: settings.appID ?? 0)
            fake.matchmaking = FakeSteamMatchmaking().client(steamID: fake.steamID, name: "Player")
            return .success(Steam(backend: fake, settings: settings))
        }
        switch SteamworksBackend.load(appID: settings.appID ?? 0, restartIfNecessary: settings.restartThroughSteam ?? false) {
        case .success(let backend): return .success(Steam(backend: backend, settings: settings))
        case .failure(let error): return .failure(error)
        }
    }

    public var isRunning: Bool { backend.isRunning }
    public var isSteamDeck: Bool { backend.isSteamDeck }

    // MARK: Lobbies

    /// Steam's matchmaking: the real client's, or the fake backend's (`FakeSteamBackend.matchmaking`).
    public var matchmaking: (any SteamMatchmaking)? {
        (backend as? any SteamMatchmaking) ?? (backend as? FakeSteamBackend)?.matchmaking
    }

    /// A lobby backend over Steam's matchmaking (Roadmap 8B, SteamLobbies.swift) for a `Lobby`;
    /// nil without Steam. Its callbacks arrive through `update`, so keep calling it.
    public func makeLobbyBackend() -> SteamLobbyBackend? {
        guard backend.isRunning, let matchmaking else { return nil }
        return SteamLobbyBackend(steam: matchmaking)
    }

    // MARK: Achievements, saves, input

    /// Syncs `achievements` with Steam now and keeps them in step (unlocks at once, stats every `commitInterval`).
    public func connect(_ achievements: Achievements) {
        self.achievements = achievements
        achievements.connect(achievementsPlatform)
    }

    /// Mirrors `saves` to Steam Cloud and syncs them now (when `settings.cloudSaves` isn't false
    /// and the player has the cloud on). Returns what the sync did.
    @discardableResult
    public func connect(_ saves: SaveGames) -> SaveCloudSyncReport {
        guard settings.cloudSaves ?? true else { return SaveCloudSyncReport() }
        saves.cloud = cloud
        return saves.syncCloud()
    }

    /// Starts Steam Input with the action manifest at `manifestPath` (when `settings.steamInput`
    /// isn't false). The export writes `steam_input_manifest.vdf` beside the executable.
    @discardableResult
    public func startInput(manifestPath: String?) -> Bool {
        guard settings.steamInput ?? true else { return false }
        return backend.startInput(manifestPath: manifestPath)
    }

    /// The UI scale a new player should start with here: the Deck profile's on a Steam Deck, else nil.
    public var recommendedUIScale: Float? { isSteamDeck ? deckProfile.uiScale : nil }

    /// Steam's game language as a `Localization` code ("german" → "de"), nil when Steam doesn't say.
    public var localizationLanguage: String? { Self.localizationCode(steamLanguage: backend.gameLanguage) }

    /// Steam's API language names and the language codes `Localization` uses.
    public static let languageCodes: [String: String] = [
        "english": "en", "german": "de", "french": "fr", "italian": "it", "spanish": "es", "latam": "es-419", "portuguese": "pt",
        "brazilian": "pt-BR", "russian": "ru", "polish": "pl", "japanese": "ja", "koreana": "ko", "schinese": "zh-Hans",
        "tchinese": "zh-Hant", "thai": "th", "turkish": "tr", "ukrainian": "uk", "dutch": "nl", "swedish": "sv", "danish": "da",
        "finnish": "fi", "norwegian": "no", "czech": "cs", "hungarian": "hu", "romanian": "ro", "bulgarian": "bg", "greek": "el",
        "arabic": "ar", "vietnamese": "vi", "indonesian": "id",
    ]

    public static func localizationCode(steamLanguage: String) -> String? {
        languageCodes[steamLanguage.lowercased()]
    }

    /// Makes Steam's game language the player's preferred one (`ACRO_LANGUAGE`, which
    /// `Localization.systemLanguages` reads) unless that is set already. Returns the code used.
    @discardableResult
    public func preferSteamLanguage(environment: [String: String] = ProcessInfo.processInfo.environment) -> String? {
        guard (environment["ACRO_LANGUAGE"] ?? "").isEmpty, let code = localizationLanguage else { return nil }
        Self.setEnvironment("ACRO_LANGUAGE", code)
        return code
    }

    /// Sets an environment variable of this process.
    static func setEnvironment(_ key: String, _ value: String) {
        #if os(Windows)
        _ = _putenv_s(key, value)
        #elseif !os(WASI)
        setenv(key, value, 1)
        #endif
    }

    /// Opens the floating keyboard over a text field (on a Deck or in Big Picture; false elsewhere).
    @discardableResult
    public func showKeyboard(multiline: Bool = false, x: Int = 0, y: Int = 0, width: Int = 0, height: Int = 0) -> Bool {
        guard deckProfile.onScreenKeyboard else { return false }
        return backend.showFloatingKeyboard(multiline: multiline, x: Int32(clamping: x), y: Int32(clamping: y),
                                            width: Int32(clamping: width), height: Int32(clamping: height))
    }

    // MARK: Rich presence and the overlay

    /// Sets one rich presence key (nil or "" clears it).
    @discardableResult
    public func setPresence(_ key: String, _ value: String?) -> Bool {
        guard settings.richPresence ?? true else { return false }
        let ok = backend.setRichPresence(key, value)
        if ok { presence[key] = (value ?? "").isEmpty ? nil : value }
        return ok
    }

    /// Rich presence for playing `scene`: `status` and `scene` are its readable name ("Scenes/level3.scene"
    /// → "level3"), `steam_display` is "#Status_Playing" (see the notes at the top of Steam.swift).
    public func setScenePresence(_ scene: String) {
        let name = Self.presenceName(scene)
        setPresence("scene", name)
        setPresence("status", name.isEmpty ? "Playing" : "Playing \(name)")
        setPresence("steam_display", "#Status_Playing")
    }

    static func presenceName(_ scene: String) -> String {
        var name = scene.split(separator: "/").last.map(String.init) ?? scene
        if let dot = name.firstIndex(of: ".") { name = String(name[..<dot]) }
        return name
    }

    public func clearPresence() {
        backend.clearRichPresence()
        presence = [:]
    }

    /// Opens the overlay: "achievements", "friends", "community", "stats", "settings", or a web page.
    public func openOverlay(_ page: String = "achievements") {
        if page.hasPrefix("https://") || page.hasPrefix("http://") {
            backend.activateOverlayToWebPage(page)
        } else {
            backend.activateOverlay(page)
        }
    }

    // MARK: Per frame

    /// Pumps Steam's callbacks (overlay, shutdown), runs Steam Input and commits changed stats.
    @discardableResult
    public func update(dt: Double = 1.0 / 60) -> [SteamEvent] {
        guard backend.isRunning else { return [] }
        let events = backend.runFrame()
        lastEvents = events
        for event in events {
            switch event {
            case .overlay(let active):
                guard active != overlayActive else { continue }
                overlayActive = active
                onOverlay?(active)
            case .shutdown:
                achievements?.flush()
                onShutdown?()
            case .keyboardDismissed, .statsStored:
                break
            }
        }
        sinceCommit += dt
        if achievementsPlatform.hasUncommittedStats, sinceCommit >= commitInterval {
            sinceCommit = 0
            achievementsPlatform.commit()
        }
        return events
    }

    /// Commits stats, clears rich presence and shuts the Steam API down.
    public func shutdown() {
        guard backend.isRunning else { return }
        achievements?.flush()
        if achievementsPlatform.hasUncommittedStats { achievementsPlatform.commit() }
        if !presence.isEmpty { clearPresence() }
        backend.shutdown()
    }
}
