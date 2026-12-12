import Foundation
import Testing
@testable import Engine
@testable import EngineCore
@testable import EngineScene
@testable import EngineGameplay
@testable import EngineAssets
@testable import EngineUI
@testable import EngineGameUI

// Roadmap 7C: achievements and stats (Data Table definitions, unlocks, progress, the record saved
// through SaveGame), Steam over the fake backend (achievements and stats sync, cloud saves, rich
// presence, the overlay), the unlock toast, and the Steam depot layout. Scratch folders only;
// app and depot IDs are placeholders.

private func scratch(_ name: String) -> URL {
    FileManager.default.temporaryDirectory.appendingPathComponent("Achievements7C-\(name)-\(UUID().uuidString)", isDirectory: true)
}

private let definitions7C = AchievementTable.definitions(AchievementTable.starter)

@MainActor
@Suite struct Achievements7CTests {
    // MARK: Definitions

    @Test func steam7CStarterTableReadsAsDefinitions() throws {
        #expect(definitions7C.map(\.id) == ["firstSteps", "collector", "secretRoom"])
        let collector = try #require(definitions7C.first { $0.id == "collector" })
        #expect(collector.stat == "coins" && collector.threshold == 100 && !collector.isManual)
        #expect(definitions7C[0].isManual && definitions7C[2].hidden)
        #expect(AchievementTable.validate(AchievementTable.starter).isEmpty)
    }

    @Test func steam7CValidationCatchesWhatATableCannot() {
        var table = AchievementTable.starter
        table.rows.append(DataTableRow(id: "broken", values: ["stat": .string("kills"), "steamName": .string("first Steps!")]))
        table.rows.append(DataTableRow(id: "orphan", values: ["name": .string("Orphan"), "threshold": .int(5), "nameKey": .string("ach.orphan")]))
        let localization = Localization(baseLanguage: "en", language: "en")
        let issues = AchievementTable.validate(table, localization: localization).map { "\($0.row ?? "").\($0.column ?? "")" }
        #expect(issues.contains("broken.threshold"))  // a stat needs a threshold
        #expect(issues.contains("broken.steamName"))  // letters, digits and _ only
        #expect(issues.contains("broken.name"))
        #expect(issues.contains("orphan.stat"))  // a threshold without a stat
        #expect(issues.contains("orphan.nameKey"))  // no such localized string
    }

    @Test func steam7CNamesComeFromLocalizationWhenKeyed() {
        let localization = Localization(baseLanguage: "en", language: "fr")
        localization.add(["ach.collector": "Collectionneur", "achievement.unlocked": "Succès débloqué"], language: "fr")
        let definition = AchievementDefinition(id: "collector", name: "Collector", nameKey: "ach.collector", descriptionKey: "ach.missing")
        #expect(definition.displayName(localization) == "Collectionneur")
        #expect(definition.displayDescription(localization) == "")
        let values = UIBuild.achievementToastValues(definition, localization: localization)
        #expect(values["achievement.title"] == .string("Succès débloqué"))
        #expect(values["achievement.hasIcon"] == .bool(false))
    }

    // MARK: Achievements

    @Test func steam7CStatsUnlockAtTheirThresholdWithProgressEvents() {
        let achievements = Achievements(definitions: definitions7C)
        let store = MemoryAchievementStore()
        achievements.store = store
        var events: [AchievementEvent] = []
        achievements.onEvent { events.append($0) }

        achievements.addStat("coins", 30)
        #expect(events.map(\.kind) == [.progress])  // passed 25%
        achievements.addStat("coins", 30)
        #expect(events.map(\.kind) == [.progress, .progress])  // 50%
        #expect(achievements.progress("collector")?.fraction == 0.6)
        #expect(!achievements.isUnlocked("collector"))
        achievements.addStat("coins", 40)
        #expect(achievements.isUnlocked("collector"))
        #expect(events.last?.kind == .unlocked && events.last?.id == "collector")
        #expect(store.record?.unlocked["collector"] != nil)  // unlocks save at once

        // Manual unlocks; a second unlock and an unknown id do nothing.
        #expect(achievements.unlock("firstSteps"))
        #expect(!achievements.unlock("firstSteps"))
        #expect(!achievements.unlock("nope"))
        #expect(achievements.warnings.contains("no achievement 'nope'"))
        #expect(achievements.unlockedIDs == ["firstSteps", "collector"])

        // Stat changes save at most every saveInterval.
        let saves = store.saveCount
        achievements.addStat("coins")
        achievements.update(dt: 1)
        #expect(store.saveCount == saves)
        achievements.update(dt: achievements.saveInterval)
        #expect(store.saveCount == saves + 1 && store.record?.stats["coins"] == 101)

        achievements.reset("collector", stats: true)
        #expect(!achievements.isUnlocked("collector") && achievements.stat("coins") == 0)
    }

    @Test func steam7CTheRecordRoundTripsThroughASaveGameSlot() throws {
        let folder = scratch("saves")
        defer { try? FileManager.default.removeItem(at: folder) }
        let saves = SaveGames(app: "Achievements7C", directory: folder)
        try saves.save(slot: "player", state: ["level": 3], sceneName: "Level3.scene")

        let first = Achievements(definitions: definitions7C)
        first.store = SaveGameAchievementStore(saves: saves)
        try first.load()
        first.unlock("secretRoom", date: Date(timeIntervalSince1970: 1_000_000))
        first.addStat("coins", 42)
        first.flush()

        // The record is a system slot: load menus don't list it.
        #expect(saves.exists(slot: SaveGameAchievementStore.defaultSlot))
        #expect(saves.list().map(\.slot) == ["player"])
        #expect(saves.list(includeSystemSlots: true).map(\.slot).contains("_achievements"))

        let second = Achievements(definitions: definitions7C)
        second.store = SaveGameAchievementStore(saves: saves)
        try second.load()
        #expect(second.isUnlocked("secretRoom"))
        #expect(second.record.unlocked["secretRoom"] == Date(timeIntervalSince1970: 1_000_000))
        #expect(second.stat("coins") == 42)

        // A stat already past a threshold unlocks on load (e.g. the table's threshold was lowered).
        var lowered = definitions7C
        lowered[1].threshold = 40
        let third = Achievements(definitions: lowered)
        third.store = SaveGameAchievementStore(saves: saves)
        try third.load()
        #expect(third.isUnlocked("collector"))
    }

    // MARK: Steam (fake backend)

    @Test func steam7CAchievementsAndStatsSyncWithSteam() {
        let backend = FakeSteamBackend(appID: 1000, achievements: ["firstSteps", "collector", "secretRoom"], intStats: ["coins"])
        backend.unlockRemotely("secretRoom")  // unlocked on another machine
        backend.intStats["coins"] = 70

        let achievements = Achievements(definitions: definitions7C)
        achievements.store = MemoryAchievementStore(AchievementRecord(unlocked: ["firstSteps": Date()], stats: ["coins": 20]))
        var events: [AchievementEvent] = []
        achievements.onEvent { events.append($0) }
        try? achievements.load()
        let steam = Steam(backend: backend)
        steam.connect(achievements)

        // Steam's unlock comes over without a toast; ours goes up; the larger stat wins.
        #expect(achievements.isUnlocked("secretRoom"))
        #expect(events.contains { $0.kind == .synced && $0.id == "secretRoom" })
        #expect(!events.contains { $0.kind == .unlocked })
        #expect(backend.storedAchievements["firstSteps"] == true)
        #expect(achievements.stat("coins") == 70)

        // Unlocks are sent and stored at once; stats wait for the commit interval.
        achievements.addStat("coins", 10)
        #expect(backend.intStats["coins"] == 80 && backend.storedIntStats["coins"] == 70)
        #expect(backend.progressShown.contains { $0.name == "collector" && $0.current == 80 && $0.max == 100 })
        steam.update(dt: 1)
        #expect(backend.storedIntStats["coins"] == 70)
        steam.update(dt: steam.commitInterval)
        #expect(backend.storedIntStats["coins"] == 80)
        achievements.addStat("coins", 20)
        #expect(backend.storedAchievements["collector"] == true && backend.storedIntStats["coins"] == 100)

        // An achievement Steam doesn't define warns but still unlocks here.
        let extra = Achievements(definitions: definitions7C + [AchievementDefinition(id: "local", name: "Local only")])
        extra.connect(SteamAchievements(backend: backend))
        #expect(extra.unlock("local"))
        #expect(backend.calls.contains("setAchievement local") && backend.achievements["local"] == nil)

        // Shutting down commits and clears rich presence.
        steam.setScenePresence("Scenes/level3.scene")
        #expect(backend.richPresence == ["scene": "level3", "status": "Playing level3", "steam_display": "#Status_Playing"])
        achievements.addStat("coins", 1)
        steam.shutdown()
        #expect(backend.storedIntStats["coins"] == 101 && backend.richPresence.isEmpty && backend.didShutdown)
        #expect(!steam.isRunning && steam.update().isEmpty)
    }

    @Test func steam7COverlayShutdownLanguageAndDeckDefaults() {
        let backend = FakeSteamBackend(appID: 1000)
        let steam = Steam(backend: backend)
        var overlay: [Bool] = []
        var shutdowns = 0
        steam.onOverlay = { overlay.append($0) }
        steam.onShutdown = { shutdowns += 1 }
        steam.openOverlay("achievements")
        steam.update()
        backend.post(.overlay(active: true))  // repeated: reported once
        backend.post(.overlay(active: false))
        backend.post(.shutdown)
        steam.update()
        #expect(overlay == [true, false] && shutdowns == 1 && backend.overlayPages == ["achievements"])

        #expect(steam.recommendedUIScale == nil && !steam.showKeyboard())
        backend.isSteamDeck = true
        #expect(steam.recommendedUIScale == 1.25 && steam.showKeyboard() && backend.keyboardShown == 1)
        backend.gameLanguage = "schinese"
        #expect(steam.localizationLanguage == "zh-Hans")
        #expect(steam.preferSteamLanguage(environment: ["ACRO_LANGUAGE": "fr"]) == nil)

        // Settings turn features off.
        let quiet = Steam(backend: FakeSteamBackend(), settings: SteamRuntimeSettings(enabled: true, richPresence: false, steamInput: false))
        #expect(!quiet.setPresence("status", "x") && !quiet.startInput(manifestPath: nil))
        #expect(Steam.start(settings: SteamRuntimeSettings(enabled: true), environment: ["ACRO_FAKE_STEAM": "1"]).map(\.isRunning) == .success(true))
    }

    @Test func steam7CWithoutTheLibrarySteamDoesNotStart() {
        // No SDK is installed or committed: loading fails cleanly with the paths tried.
        guard case .failure(let error) = SteamworksBackend.load(appID: 0) else {
            Issue.record("a Steamworks library loaded; this machine has the SDK installed")
            return
        }
        if case .libraryNotFound(let tried) = error {
            #expect(!tried.isEmpty)
        }
        #expect(!error.description.isEmpty)
    }

    // MARK: Cloud saves

    @Test func steam7CCloudSavesMirrorAndSyncBetweenMachines() throws {
        let home = scratch("home"), laptop = scratch("laptop")
        defer {
            try? FileManager.default.removeItem(at: home)
            try? FileManager.default.removeItem(at: laptop)
        }
        let backend = FakeSteamBackend(appID: 1000)
        let cloud = SteamCloudSaves(backend: backend)
        let thumb = Image(width: 2, height: 2, pixels: [UInt8](repeating: 120, count: 16))

        // Saving at home mirrors the slot and its thumbnail.
        let homeSaves = SaveGames(app: "Cloud7C", directory: home)
        homeSaves.cloud = cloud
        try homeSaves.save(slot: "slot1", state: ["gold": 5], sceneName: "A.scene", thumbnail: thumb, date: Date(timeIntervalSince1970: 1000))
        #expect(Set(backend.cloud.keys) == ["slot1.save.json", "slot1.png"])

        // A new machine downloads it; a slot only it has goes up.
        let laptopSaves = SaveGames(app: "Cloud7C", directory: laptop)
        try laptopSaves.save(slot: "slot2", state: ["gold": 1], date: Date(timeIntervalSince1970: 500))
        laptopSaves.cloud = cloud
        let first = laptopSaves.syncCloud()
        #expect(first.downloaded == ["slot1"] && first.uploaded == ["slot2"] && first.problems.isEmpty)
        #expect(try laptopSaves.load(slot: "slot1").state([String: Int].self) == ["gold": 5])
        #expect(laptopSaves.thumbnail(slot: "slot1") != nil)

        // The later save wins either way; equal ones are left alone.
        try laptopSaves.save(slot: "slot1", state: ["gold": 9], date: Date(timeIntervalSince1970: 2000))
        let second = homeSaves.syncCloud()
        #expect(second.downloaded == ["slot1", "slot2"])
        #expect(try homeSaves.load(slot: "slot1").state([String: Int].self) == ["gold": 9])
        #expect(homeSaves.syncCloud().unchanged == ["slot1", "slot2"])

        // A damaged cloud copy is reported and replaced by the good local one.
        backend.cloud["slot2.save.json"] = (Data("{not json".utf8), Date())
        let damaged = homeSaves.syncCloud()
        #expect(damaged.problems.count == 1 && damaged.uploaded == ["slot2"])
        #expect(try laptopSaves.load(slot: "slot2").info.slot == "slot2")

        // Deleting removes the cloud copy; a full cloud keeps the local save.
        try homeSaves.delete(slot: "slot2")
        #expect(backend.cloud["slot2.save.json"] == nil)
        backend.cloudQuota = 10
        try homeSaves.save(slot: "slot3", state: ["gold": 1])
        #expect(homeSaves.exists(slot: "slot3") && backend.cloud["slot3.save.json"] == nil)
        #expect(homeSaves.syncCloud().problems == ["The cloud refused 'slot3'"])

        // With the cloud off nothing moves.
        backend.isCloudEnabled = false
        #expect(homeSaves.syncCloud() == SaveCloudSyncReport())
    }

    @Test func steam7CSteamConnectsSavesToTheCloudUnlessTurnedOff() throws {
        let folder = scratch("connect")
        defer { try? FileManager.default.removeItem(at: folder) }
        let backend = FakeSteamBackend(appID: 1000)
        let saves = SaveGames(app: "Cloud7C", directory: folder)
        try saves.save(slot: "a", state: 1)
        let off = Steam(backend: backend, settings: SteamRuntimeSettings(enabled: true, cloudSaves: false))
        off.connect(saves)
        #expect(saves.cloud == nil && backend.cloud.isEmpty)
        let report = Steam(backend: backend).connect(saves)
        #expect(report.uploaded == ["a"] && saves.cloud != nil)
    }

    // MARK: The toast and ScenePlayback

    @Test func steam7CScenePlaybackLoadsTheTableAndShowsTheToast() throws {
        let project = try Project.create(at: scratch("project"), name: "Achievements7C")
        defer { try? FileManager.default.removeItem(at: project.root) }
        let database = AssetDatabase(project: project)
        _ = try database.createDataTable(AchievementTable.starter, at: AchievementTable.defaultPath)
        let saves = scratch("playback")
        defer { try? FileManager.default.removeItem(at: saves) }
        let data = try World().save()
        let context = UIContext.gameUI()
        let runtime = ProjectRuntimeSettings(achievements: AchievementSettings(toastSeconds: 1), steam: SteamRuntimeSettings(enabled: true))
        let playback = ScenePlayback(module: GameModule(), context: GameContext(input: Input()), runtime: runtime, assets: { database },
                                     log: { _ in }) { _ in data }
        playback.uiRoot = context.root
        playback.saveGames = SaveGames(app: "Achievements7C", directory: saves)
        #expect(playback.startSteam(environment: ["ACRO_FAKE_STEAM": "1"]))
        let backend = try #require(playback.steam?.backend as? FakeSteamBackend)
        try playback.load("Scenes/main.scene")

        let achievements = try #require(playback.world.achievements)
        #expect(achievements.definitions.count == 3 && achievements.platforms.count == 1)
        #expect(backend.richPresence["scene"] == "main")
        let layer = try #require(playback.gameUI)
        achievements.unlock("firstSteps")
        playback.world.update(dt: 1.0 / 60)
        #expect(layer.achievementToasts.current?.id == "firstSteps")
        #expect(layer.achievementToasts.view?.values["achievement.name"] == .string("First Steps"))
        #expect(backend.calls.contains("setAchievement firstSteps"))
        for _ in 0..<80 { playback.world.update(dt: 1.0 / 60) }
        #expect(layer.achievementToasts.current == nil && layer.achievementToasts.shownCount == 1)

        // The overlay opening pauses; the record survives a scene change.
        backend.post(.overlay(active: true))
        playback.world.update(dt: 1.0 / 60)
        #expect(layer.menuController.pauseMenu != nil)
        try playback.load("Scenes/main.scene")
        #expect(playback.world.achievements === achievements)
        #expect(try playback.saveGames?.load(slot: "_achievements").state(AchievementRecord.self).unlocked["firstSteps"] != nil)
        playback.shutdownPlatformServices()
        #expect(backend.didShutdown)
    }

    @Test func steam7CTheToastPresetAndCooking() throws {
        #expect(UIBuild.presetNames.contains("achievementToast"))
        let toast = try #require(UIBuild.preset("achievementToast"))
        #expect(toast.widgets.contains { $0.bind == "achievement.icon" })

        // The table and its icons ship though no scene names them.
        let project = try Project.create(at: scratch("cook"), name: "Cook7C")
        defer { try? FileManager.default.removeItem(at: project.root) }
        try FileManager.default.createDirectory(at: project.url(forAssetPath: "UI"), withIntermediateDirectories: true)
        try Image(width: 4, height: 4, pixels: [UInt8](repeating: 200, count: 64)).pngData().write(to: project.url(forAssetPath: "UI/coin.png"))
        let database = AssetDatabase(project: project)
        database.scan()
        var table = AchievementTable.starter
        table.rows[1].values["icon"] = .string("UI/coin.png")
        let tableID = try database.createDataTable(table, at: AchievementTable.defaultPath)
        let iconID = try #require(database.id(forPath: "UI/coin.png"))
        try FileManager.default.createDirectory(at: project.url(forAssetPath: "Scenes"), withIntermediateDirectories: true)
        try World().save().write(to: project.url(forAssetPath: "Scenes/Main.scene"))
        database.scan()
        let report = try AssetCooker.plan(database: database, options: CookOptions(scenes: ["Scenes/Main.scene"]))
            .run(to: project.root.appendingPathComponent("out"))
        let pack = try AssetPack(url: URL(fileURLWithPath: report.packPath))
        #expect(pack.contains(tableID) && pack.contains(iconID))
    }

    // MARK: Depots

    @Test func steam7CDepotsAreLaidOutForSteamcmd() throws {
        let root = scratch("depots")
        defer { try? FileManager.default.removeItem(at: root) }
        let fm = FileManager.default
        // Two exported builds: Windows and macOS (an .app), each with a development steam_appid.txt.
        let windows = root.appendingPathComponent("Build/windows-x86_64", isDirectory: true)
        try fm.createDirectory(at: windows, withIntermediateDirectories: true)
        try Data("exe".utf8).write(to: windows.appendingPathComponent("Game7C.exe"))
        try Data("pack".utf8).write(to: windows.appendingPathComponent("Game7C.pack"))
        try Data("pdb".utf8).write(to: windows.appendingPathComponent("Game7C.pdb"))
        try SteamDepots.writeAppIDFile(1000, into: windows)
        let mac = root.appendingPathComponent("Build/macos-arm64", isDirectory: true)
        let macOS = mac.appendingPathComponent("Game7C.app/Contents/MacOS", isDirectory: true)
        try fm.createDirectory(at: macOS, withIntermediateDirectories: true)
        try Data("bin".utf8).write(to: macOS.appendingPathComponent("Game7C"))
        try SteamDepots.writeAppIDFile(1000, into: macOS)
        // A fake SDK with only the macOS library.
        let sdk = root.appendingPathComponent("sdk", isDirectory: true)
        try fm.createDirectory(at: sdk.appendingPathComponent("redistributable_bin/osx"), withIntermediateDirectories: true)
        try Data("dylib".utf8).write(to: sdk.appendingPathComponent("redistributable_bin/osx/libsteam_api.dylib"))

        let settings = SteamBuildSettings(appID: 1000, depots: ["windows": 1001, "macos": 1002], description: "Nightly 7C", branch: "beta")
        let output = root.appendingPathComponent("Build/steam", isDirectory: true)
        let report = try SteamDepots.write(settings: settings, sources: [SteamDepotSource(platform: "windows", build: windows),
                                                                         SteamDepotSource(platform: "macos", build: mac)],
                                           to: output, sdk: sdk)

        let app = try String(contentsOf: output.appendingPathComponent("scripts/app_build_1000.vdf"), encoding: .utf8)
        #expect(app.contains("\"AppID\" \"1000\"") && app.contains("\"Desc\" \"Nightly 7C\"") && app.contains("\"SetLive\" \"beta\""))
        #expect(app.contains("\"1001\" \"depot_build_1001.vdf\"") && app.contains("\"1002\" \"depot_build_1002.vdf\""))
        #expect(app.contains("\"ContentRoot\" \"../content/\"") && app.contains("\"BuildOutput\" \"../output/\""))
        let depot = try String(contentsOf: output.appendingPathComponent("scripts/depot_build_1001.vdf"), encoding: .utf8)
        #expect(depot.contains("\"DepotID\" \"1001\"") && depot.contains("\"ContentRoot\" \"../content/windows/\""))
        #expect(depot.contains("\"FileExclusion\" \"steam_appid.txt\"") && depot.contains("\"Recursive\" \"1\""))

        // Content: the builds without development files, the library where the backend looks.
        let content = output.appendingPathComponent("content")
        #expect(try fm.contentsOfDirectory(atPath: content.appendingPathComponent("windows").path).sorted() == ["Game7C.exe", "Game7C.pack"])
        #expect(!fm.fileExists(atPath: content.appendingPathComponent("macos/Game7C.app/Contents/MacOS/steam_appid.txt").path))
        #expect(fm.fileExists(atPath: content.appendingPathComponent("macos/Game7C.app/Contents/Frameworks/libsteam_api.dylib").path))
        #expect(fm.fileExists(atPath: macOS.appendingPathComponent("steam_appid.txt").path))  // the build keeps it
        #expect(report.steamLibraries == ["macos"])
        #expect(report.warnings.count == 1 && report.warnings[0].contains("steam_api64.dll"))
        #expect(report.fileCounts == ["windows": 2, "macos": 2])
        #expect(report.command.hasPrefix("steamcmd +login <account> +run_app_build"))
        #expect(try String(contentsOf: output.appendingPathComponent("README.txt"), encoding: .utf8).contains("'beta' branch"))
        #expect(fm.fileExists(atPath: output.appendingPathComponent("output").path))
        #expect(try String(contentsOf: windows.appendingPathComponent("steam_appid.txt"), encoding: .utf8) == "1000\n")
    }

    @Test func steam7CDepotSettingsAreChecked() {
        #expect(!SteamDepots.validate(nil, platforms: ["windows"]).isEmpty)
        let problems = SteamDepots.validate(SteamBuildSettings(appID: 1000, depots: ["windows": 1000, "linux": 1001, "macos": 1001]),
                                            platforms: ["windows", "linux", "macos", "web"])
        #expect(problems.count == 3)  // a depot that is the app, a depot used twice, a platform Steam doesn't have
        #expect(SteamDepots.validate(SteamBuildSettings(depots: ["linux": 1001]), platforms: ["linux"]) == [
            "build.steam.appID isn't set (the app ID from the Steamworks partner site)"])
        #expect(throws: SteamDepotError.self) {
            try SteamDepots.write(settings: SteamBuildSettings(appID: 1000, depots: ["linux": 1001]),
                                  sources: [SteamDepotSource(platform: "linux", build: scratch("missing"))], to: scratch("out"))
        }
        // Default branch: never set live from a script.
        #expect(!SteamDepots.appBuildVDF(settings: SteamBuildSettings(appID: 1000, branch: "default"), platforms: []).contains("SetLive"))
    }

    @Test func steam7CExportWritesTheAppIDFileOnlyWithSteamOn() throws {
        let folder = scratch("appid")
        defer { try? FileManager.default.removeItem(at: folder) }
        try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
        let executable = folder.appendingPathComponent("Game7C")
        #expect(try GameExporter.writeSteamAppID(runtime: ProjectRuntimeSettings(steam: SteamRuntimeSettings(enabled: false, appID: 1000)),
                                                 executable: executable) == nil)
        #expect(try GameExporter.writeSteamAppID(runtime: ProjectRuntimeSettings(steam: SteamRuntimeSettings(enabled: true)),
                                                 executable: executable) == nil)
        let file = try #require(try GameExporter.writeSteamAppID(runtime: ProjectRuntimeSettings(steam: SteamRuntimeSettings(enabled: true, appID: 1000)),
                                                                 executable: executable))
        #expect(try String(contentsOf: file, encoding: .utf8) == "1000\n")
    }

    @Test func steam7CRuntimeSettingsRoundTripAndValidate() throws {
        let json = #"{"achievements": {"table": "Data/ach.table", "toastSeconds": 3}, "steam": {"enabled": true, "appID": 1000, "cloudSaves": false}}"#
        let settings = try JSONDecoder().decode(ProjectRuntimeSettings.self, from: Data(json.utf8))
        #expect(settings.achievements?.tablePath == "Data/ach.table" && settings.steam?.isEnabled == true && settings.steam?.cloudSaves == false)
        #expect(!settings.isEmpty)
        var bad = settings
        bad.achievements?.toastSeconds = 100
        #expect(bad.validationError()?.contains("toastSeconds") == true)
        #expect(AchievementSettings().tablePath == AchievementTable.defaultPath)
    }
}

@MainActor
@Suite struct SteamExport7CTests {
    @Test func steam7CProjectDepotPlanFindsExportedBuilds() throws {
        var project = try Project.create(at: scratch("plan"), name: "Plan7C")
        defer { try? FileManager.default.removeItem(at: project.root) }
        #expect(throws: SteamDepotError.self) { try GameExporter.steamDepotPlan(for: project) }
        project.settings.build = GameBuildSettings(steam: SteamBuildSettings(appID: 1000, depots: ["linux": 1001, "windows": 1002]))
        let plan = try GameExporter.steamDepotPlan(for: project)
        #expect(plan.platforms == ["windows", "linux"] && plan.sources.isEmpty)
        #expect(plan.output.path.hasSuffix("Build/steam"))
        #expect(throws: SteamDepotError.self) { try plan.run() }  // nothing exported yet

        let linux = project.root.appendingPathComponent("Build/linux-x86_64", isDirectory: true)
        try FileManager.default.createDirectory(at: linux, withIntermediateDirectories: true)
        try Data("bin".utf8).write(to: linux.appendingPathComponent("Plan7C"))
        let report = try GameExporter.layOutSteamDepots(for: project, sdk: nil)
        #expect(report.depotScripts.keys.sorted() == ["linux"] && report.fileCounts["linux"] == 1)
        #expect(throws: SteamDepotError.self) { try GameExporter.layOutSteamDepots(for: project, platforms: ["windows"], sdk: nil) }
    }
}
