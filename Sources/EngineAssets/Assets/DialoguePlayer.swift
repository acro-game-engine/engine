#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

/// Gives an entity (an NPC, a sign, a quest giver) a conversation from a `.dialogue` file.
/// While the game plays, the dialogue system (`World.addDialogueSystem`) keeps a
/// `DialogueRunner` for it, starts it when `autoStart` is set, follows hot reloads of the file
/// and shows the active conversation in the `DialogueDirector`'s presenter (the default
/// `DialogueBox` widget, or a UI of your own).
///
/// Game code:
///
/// ```swift
/// world.dialogues?.start(npc)                          // talk to this NPC
/// world.dialogue(for: npc)?.setVariable("gold", 25)    // read / set its variables
/// world.dialogues?.setVariable("questDone", true)      // or every dialogue's at once
/// world.dialogues?.onEvent { entity, event in          // events from `event` nodes
///     if event.name == "openGate" { ... }
/// }
/// ```
public struct DialoguePlayer: Component, Codable, Equatable, Sendable {
    public static let componentName = "DialoguePlayer"
    public static var fieldHints: [String: FieldHints] {
        ["dialogue": FieldHints(tooltip: "A .dialogue file: a path under Assets/ or asset:<id>"),
         "startNode": FieldHints(tooltip: "The node to start at (empty: the dialogue's start)"),
         "autoStart": FieldHints(tooltip: "Start the conversation when play begins"),
         "uiLayout": FieldHints(tooltip: "A .ui layout that shows the conversation (empty: the dialogue's own, else the default box)"),
         "subtitles": FieldHints(tooltip: "Play as subtitles: lines show at the bottom and advance by themselves (ambient talk, barks)")]
    }

    /// The `.dialogue` file: a path under `Assets/` or "asset:<id>".
    public var dialogue: String
    /// The node to start at ("" uses the dialogue's start).
    public var startNode: String
    /// Starts when the game starts playing.
    public var autoStart: Bool
    /// The `.ui` layout that shows this conversation (path under `Assets/` or "asset:<id>"; see
    /// `DialogueLayoutKeys`). "" uses the dialogue file's `uiLayout`, else the default box.
    public var uiLayout: String
    /// Plays the conversation as subtitles (Roadmap 5C): each line shows at the bottom of the
    /// screen (the game UI layer's subtitles, styled by the player's settings) for a reading
    /// time, then the next follows by itself; it doesn't take the dialogue box, so ambient talk
    /// and barks run beside the player's own conversation. Choices still open the box.
    public var subtitles: Bool

    public init(dialogue: String = "", startNode: String = "", autoStart: Bool = false, uiLayout: String = "", subtitles: Bool = false) {
        self.subtitles = subtitles
        self.dialogue = dialogue
        self.startNode = startNode
        self.autoStart = autoStart
        self.uiLayout = uiLayout
    }

    private enum CodingKeys: String, CodingKey { case dialogue, startNode, autoStart, uiLayout, subtitles }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(dialogue: try c.decodeIfPresent(String.self, forKey: .dialogue) ?? "",
                  startNode: try c.decodeIfPresent(String.self, forKey: .startNode) ?? "",
                  autoStart: try c.decodeIfPresent(Bool.self, forKey: .autoStart) ?? false,
                  uiLayout: try c.decodeIfPresent(String.self, forKey: .uiLayout) ?? "",
                  subtitles: try c.decodeIfPresent(Bool.self, forKey: .subtitles) ?? false)
    }
}

/// Shows a conversation. The default is the `DialogueBox` widget; a `.ui` layout
/// (`DialogueLayoutPresenter`, or `DialogueView`, which switches between the two) or a game's
/// own UI can conform instead. `present` is called with the runner whenever its state changes
/// (nil when nothing is shown); the presenter answers with `runner.advance()` and
/// `runner.choose(_:)`.
///
/// The director calls `present(_:layout:)`, which passes the `.ui` layout the conversation
/// asks for (the `DialoguePlayer`'s `uiLayout`, else the dialogue's; "" for none). Presenters
/// that don't care implement only `present(_:)`.
@MainActor
public protocol DialoguePresenter: AnyObject {
    func present(_ runner: DialogueRunner?)
    func present(_ runner: DialogueRunner?, layout: String)
}

extension DialoguePresenter {
    public func present(_ runner: DialogueRunner?, layout: String) { present(runner) }
}

/// A line of a conversation played as subtitles (`DialoguePlayer.subtitles`).
public struct DialogueSubtitle: Equatable, Sendable {
    public var entity: Entity
    /// The speaker's name ("" for none).
    public var speaker: String
    public var text: String
    /// The speaker's color, "#RRGGBB" ("" for none).
    public var color: String
    /// The line's localization key ("" for none).
    public var key: String
}

/// The runtime side of `DialoguePlayer`s in one world: a `DialogueRunner` per entity, variables
/// shared between them, event listeners, and the presenter that shows the active conversation.
/// Made by `World.addDialogueSystem(assets:)`; reach it with `world.dialogues`.
@MainActor
public final class DialogueDirector {
    public static let systemName = "dialogue.players"

    /// Where dialogue files load from.
    public var assets: () -> AssetDatabase?
    /// Shows the active conversation (set it to a `DialogueBox` added to your UI).
    public var presenter: (any DialoguePresenter)? {
        didSet {
            oldValue?.present(nil, layout: "")
            presenter?.present(activeRunner, layout: activeLayout)
        }
    }
    /// Variables every dialogue starts with and writes back to, so state carries between
    /// conversations and NPCs (a dialogue's declared defaults apply only to names not here).
    public private(set) var variables: [String: DialogueValue] = [:]
    /// The entity whose conversation is shown (the last one started that is still going).
    public private(set) var activeEntity: Entity?
    /// Conversations playing as subtitles (`DialoguePlayer.subtitles`), with the seconds their
    /// line has shown.
    private var subtitleEntities: [Entity: Double] = [:]
    /// Stretches how long each subtitle line stays (the player's subtitle duration; 1 = normal).
    public var subtitleReadingScale: Double = 1
    /// Seconds a line's voice recording (`DialogueLine.audio`) lasts, when known: a subtitle line
    /// stays at least that long (the face system sets it).
    public var voiceDuration: ((DialogueLine) -> Double?)?

    private weak var world: World?
    private var players: [Entity: Player] = [:]
    private var eventListeners: [Int: (Entity, DialogueEvent) -> Void] = [:]
    private var lineListeners: [Int: (Entity, DialogueLine?) -> Void] = [:]
    private var nextListener = 0

    private struct Player {
        var runner: DialogueRunner
        var source: String
        var asset: AssetID?
        var revision: Int
        var autoStarted: Bool
    }

    private static var byWorld: [ObjectIdentifier: Weak] = [:]
    private struct Weak { weak var director: DialogueDirector? }

    init(world: World, assets: @escaping () -> AssetDatabase?) {
        self.world = world
        self.assets = assets
    }

    static func director(for world: World) -> DialogueDirector? { byWorld[ObjectIdentifier(world)]?.director }

    static func set(_ director: DialogueDirector?, for world: World) {
        byWorld = byWorld.filter { $0.value.director != nil }
        byWorld[ObjectIdentifier(world)] = director.map { Weak(director: $0) }
    }

    /// The active conversation's runner.
    public var activeRunner: DialogueRunner? { activeEntity.flatMap { players[$0]?.runner } }

    /// The `.ui` layout the active conversation asks for: its `DialoguePlayer`'s `uiLayout`, else
    /// the dialogue's; "" for the default box (or when nothing is shown).
    public var activeLayout: String {
        guard let entity = activeEntity else { return "" }
        if let own = world?.get(DialoguePlayer.self, for: entity)?.uiLayout, !own.isEmpty { return own }
        return players[entity]?.runner.dialogue.uiLayout ?? ""
    }

    /// The runner of `entity`'s `DialoguePlayer` (loaded now if needed); nil when it has none or
    /// its dialogue can't be read.
    public func runner(for entity: Entity) -> DialogueRunner? {
        sync(entity)
        return players[entity]?.runner
    }

    /// Starts `entity`'s conversation (at `node`, default the component's `startNode` or the
    /// dialogue's start) and makes it the one shown. Returns its runner.
    @discardableResult
    public func start(_ entity: Entity, at node: String? = nil) -> DialogueRunner? {
        guard let runner = runner(for: entity) else { return nil }
        let component = world?.get(DialoguePlayer.self, for: entity)
        if component?.subtitles == true {
            subtitleEntities[entity] = 0
            runner.start(at: node ?? component.flatMap { $0.startNode.isEmpty ? nil : $0.startNode })
            return runner
        }
        activeEntity = entity
        runner.start(at: node ?? component.flatMap { $0.startNode.isEmpty ? nil : $0.startNode })
        presenter?.present(runner.isActive ? runner : nil, layout: activeLayout)
        return runner
    }

    /// Stops `entity`'s conversation (default: the active one).
    public func stop(_ entity: Entity? = nil) {
        guard let entity = entity ?? activeEntity, let runner = players[entity]?.runner else { return }
        runner.stop()
    }

    /// Sets a variable in the shared store and in every loaded dialogue.
    public func setVariable(_ name: String, _ value: DialogueValue) {
        variables[name] = value
        for player in players.values { player.runner.setVariable(name, value) }
    }

    public func variable(_ name: String) -> DialogueValue? { variables[name] }

    /// Calls `handler` when any dialogue reaches an `event` node, with the entity it belongs to.
    @discardableResult
    public func onEvent(_ handler: @escaping (Entity, DialogueEvent) -> Void) -> DialogueListener {
        nextListener += 1
        eventListeners[nextListener] = handler
        return DialogueListener(id: nextListener)
    }

    /// Calls `handler` whenever any conversation shows a line (with it) or stops showing one
    /// (nil: options, the end, a stop), with the entity whose `DialoguePlayer` runs it, whether
    /// shown in the box or as subtitles. Faces lip-sync to lines this way (FaceSystem.swift).
    @discardableResult
    public func onLine(_ handler: @escaping (Entity, DialogueLine?) -> Void) -> DialogueListener {
        nextListener += 1
        lineListeners[nextListener] = handler
        return DialogueListener(id: nextListener)
    }

    public func removeListener(_ listener: DialogueListener) {
        eventListeners[listener.id] = nil
        lineListeners[listener.id] = nil
    }

    /// The lines of conversations playing as subtitles, oldest conversation first.
    public var subtitles: [DialogueSubtitle] {
        subtitleEntities.keys.sorted { $0.index < $1.index }.compactMap { entity in
            guard let runner = players[entity]?.runner, case .line(let line) = runner.state else { return nil }
            return DialogueSubtitle(entity: entity, speaker: line.speaker?.displayName ?? "",
                                    text: line.text, color: line.speaker?.color ?? "", key: line.key)
        }
    }

    /// Seconds a subtitle line of `text` stays: about 3.3 words a second, at least 1.5 s, times `subtitleReadingScale`.
    public func subtitleDuration(_ text: String) -> Double {
        let words = text.split(whereSeparator: { $0 == " " || $0 == "\n" }).count
        return max(1.5, 0.9 + Double(words) * 0.3) * max(subtitleReadingScale, 0.25)
    }

    /// Advances conversations playing as subtitles: a line moves on after its reading time;
    /// choices open the box (the conversation becomes the active one).
    private func updateSubtitles(dt: Double) {
        for (entity, elapsed) in subtitleEntities.sorted(by: { $0.key.index < $1.key.index }) {
            guard let runner = players[entity]?.runner else {
                subtitleEntities[entity] = nil
                continue
            }
            switch runner.state {
            case .line(let line):
                let shown = elapsed + dt
                let voice = line.audio.isEmpty ? nil : voiceDuration?(line)
                if shown >= max(subtitleDuration(line.text), voice.map { $0 + 0.25 } ?? 0) {
                    subtitleEntities[entity] = 0
                    runner.advance()
                } else {
                    subtitleEntities[entity] = shown
                }
            case .choices:
                subtitleEntities[entity] = nil
                activeEntity = entity
                presenter?.present(runner, layout: activeLayout)
            case .idle, .finished:
                subtitleEntities[entity] = nil
            }
        }
    }

    /// The system's per-frame work: loads runners for new `DialoguePlayer`s, follows file
    /// changes, auto-starts, advances subtitle conversations, and drops runners of removed entities.
    public func update() {
        guard let world else { return }
        defer { updateSubtitles(dt: Double(world.time.delta)) }
        var seen = Set<Entity>()
        var autoStart: [Entity] = []
        world.query(DialoguePlayer.self) { entity, component in
            seen.insert(entity)
            if component.autoStart, players[entity]?.autoStarted != true { autoStart.append(entity) }
        }
        for entity in seen { sync(entity) }
        for entity in players.keys where !seen.contains(entity) {
            if activeEntity == entity { activeEntity = nil; presenter?.present(nil, layout: "") }
            players[entity] = nil
            subtitleEntities[entity] = nil
        }
        for entity in autoStart where players[entity] != nil {
            players[entity]?.autoStarted = true
            start(entity)
        }
    }

    /// Loads or reloads `entity`'s runner to match its component and the file.
    private func sync(_ entity: Entity) {
        guard let world, let component = world.get(DialoguePlayer.self, for: entity), let assets = assets() else { return }
        let id = assets.assetID(forTableValue: component.dialogue)
        if let id, assets.pack == nil { _ = assets.asset(id) }  // reimports when out of date
        let revision = id.map { assets.pack == nil ? assets.revision(of: $0) : 0 } ?? -1
        if let player = players[entity], player.source == component.dialogue, player.asset == id {
            guard player.revision != revision, let id, let fresh = assets.dialogueContents(of: id) else { return }
            players[entity]?.revision = revision
            player.runner.replace(fresh)
            return
        }
        guard let id, let dialogue = assets.dialogueContents(of: id) else {
            players[entity] = nil
            return
        }
        let runner = DialogueRunner(dialogue)
        for (name, value) in variables where dialogue.variable(name) != nil { runner.setVariable(name, value) }
        runner.onVariableChange { [weak self] name, value in self?.variables[name] = value }
        runner.onEvent { [weak self] event in
            guard let self else { return }
            for handler in eventListeners.values { handler(entity, event) }
        }
        runner.onStateChange { [weak self, weak runner] state in
            guard let self else { return }
            if case .line(let line) = state {
                for handler in lineListeners.values { handler(entity, line) }
            } else {
                for handler in lineListeners.values { handler(entity, nil) }
            }
            guard activeEntity == entity else { return }
            switch state {
            case .line, .choices: presenter?.present(runner, layout: activeLayout)
            case .idle, .finished:
                activeEntity = nil
                presenter?.present(nil, layout: "")
            }
        }
        let autoStarted = players[entity]?.autoStarted ?? false
        players[entity] = Player(runner: runner, source: component.dialogue, asset: id, revision: revision, autoStarted: autoStarted)
    }
}

extension World {
    /// Adds the system that runs `DialoguePlayer` components (see `DialogueDirector`), loading
    /// dialogue files from `assets`. Returns the director (also `world.dialogues`). Calling it
    /// again replaces the previous one.
    @MainActor @discardableResult
    public func addDialogueSystem(assets: @escaping () -> AssetDatabase?) -> DialogueDirector {
        ComponentRegistry.register(DialoguePlayer.self)
        removeDialogueSystem()
        let director = DialogueDirector(world: self, assets: assets)
        DialogueDirector.set(director, for: self)
        addSystem(DialogueDirector.systemName, stage: .update) { _ in director.update() }
        return director
    }

    /// Removes the dialogue system (hiding its conversation).
    @MainActor public func removeDialogueSystem() {
        if let old = DialogueDirector.director(for: self) { old.presenter = nil }
        DialogueDirector.set(nil, for: self)
        removeSystem(named: DialogueDirector.systemName)
    }

    /// The dialogue system, when one was added.
    @MainActor public var dialogues: DialogueDirector? { DialogueDirector.director(for: self) }

    /// The runner of `entity`'s `DialoguePlayer`.
    @MainActor public func dialogue(for entity: Entity) -> DialogueRunner? { dialogues?.runner(for: entity) }
}
