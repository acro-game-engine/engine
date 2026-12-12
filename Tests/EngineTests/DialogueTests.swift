import Foundation
import Testing
@testable import Engine
@testable import EngineCore
@testable import EngineScene
@testable import EngineGraphics
@testable import EngineBackends
@testable import EngineText
@testable import EnginePhysics
@testable import EngineAudio
@testable import EngineAssets
@testable import EngineNet
@testable import EngineUI
@testable import EngineRendering

// Dialogues: the file model, validation, expressions, the runner, editing, the importer, the
// DialoguePlayer system and the default DialogueBox.

private func makeProject() throws -> Project {
    let url = FileManager.default.temporaryDirectory.appendingPathComponent("DialogueTests-\(UUID().uuidString)", isDirectory: true)
    return try Project.create(at: url, name: "Dialogue")
}

private let gate = """
{
  "start": "hello",
  "speakers": [{"id": "guard", "name": "Gate Guard", "color": "#E0A040"}],
  "variables": [{"name": "gold", "type": "number", "default": 5}, {"name": "paid", "type": "bool"}],
  "nodes": [
    {"id": "hello", "type": "line", "speaker": "guard", "text": "Toll is 10. You have {gold}.", "key": "gate.hello", "next": "ask"},
    {"id": "ask", "type": "choice", "text": "Well?", "choices": [
      {"text": "Pay", "key": "gate.pay", "next": "pay", "condition": "gold >= 10"},
      {"text": "Leave", "next": "bye"}]},
    {"id": "pay", "type": "set", "changes": [{"variable": "gold", "op": "subtract", "value": 10}, {"variable": "paid", "value": true}], "next": "open"},
    {"id": "open", "type": "event", "event": "openGate", "args": {"speed": 2}, "next": "check"},
    {"id": "check", "type": "condition", "condition": "paid && gold == 0", "next": "broke", "else": "bye"},
    {"id": "broke", "type": "line", "speaker": "guard", "text": "Spent it all, eh?", "next": "bye"},
    {"id": "bye", "type": "end"}
  ]
}
"""

private func decode(_ json: String) throws -> DialogueAsset { try DialogueAsset.decode(Data(json.utf8)) }

@MainActor
@Suite struct DialogueTests {
    // MARK: Model

    @Test func everyKeyIsOptionalAndRoundTrips() throws {
        let empty = try decode("{}")
        #expect(empty.nodes.isEmpty && empty.start.isEmpty)
        let node = try decode(#"{"nodes": [{"id": "a"}]}"#).nodes[0]
        #expect(node.type == .line && node.next.isEmpty && node.position == nil)
        let variable = try decode(#"{"variables": [{"name": "x", "default": true}]}"#).variables[0]
        #expect(variable.type == .bool, "the type is guessed from the default")

        let dialogue = try decode(gate)
        let again = try DialogueAsset.decode(try dialogue.fileData())
        #expect(again == dialogue)
        #expect(dialogue.node("check")?.elseNext == "bye")
        #expect(dialogue.speaker("guard")?.parsedColor != nil)
    }

    @Test func validationFindsProblems() throws {
        #expect(try decode(gate).validate().isEmpty)
        let bad = try decode("""
            {"start": "nope", "speakers": [{"id": "a", "color": "red"}], "variables": [{"name": "n", "type": "number"}],
             "nodes": [
              {"id": "x", "type": "line", "speaker": "ghost", "text": "{missing}", "next": "y"},
              {"id": "x", "type": "choice"},
              {"id": "c", "type": "condition", "condition": "n >"},
              {"id": "s", "type": "set", "changes": [{"variable": "n", "op": "toggle"}, {"variable": "q", "value": 1}]},
              {"id": "e", "type": "event"}
             ]}
            """)
        let messages = bad.validate(assetExists: { _ in false }).map(\.description)
        func has(_ text: String) -> Bool { messages.contains { $0.contains(text) } }
        #expect(has("start node 'nope'"))
        #expect(has("used by more than one node"))
        #expect(has("speaker 'ghost'"))
        #expect(has("{missing}"))
        #expect(has("'y', which doesn't exist"))
        #expect(has("no options"))
        #expect(has("the condition 'n >'"))
        #expect(has("toggle needs a bool"))
        #expect(has("'q' isn't a declared variable"))
        #expect(has("the event has no name"))
        #expect(has("isn't #RRGGBB"))
        let unreachable = try decode(#"{"nodes": [{"id": "a", "type": "end"}, {"id": "b", "type": "end"}]}"#).validate()
        #expect(unreachable.contains { $0.node == "b" && $0.message.contains("no path") })
    }

    @Test func expressions() throws {
        let vars: [String: DialogueValue] = ["gold": 12, "paid": false, "name": "Ann", "rep.town": 3]
        func eval(_ s: String) throws -> DialogueValue { try DialogueExpression(s).evaluate { vars[$0] } }
        #expect(try eval("gold >= 10 && !paid") == .bool(true))
        #expect(try eval("gold > 20 or paid") == .bool(false))
        #expect(try eval("(gold - 2) * 2 / 4") == .number(5))
        #expect(try eval("name == \"Ann\"") == .bool(true))
        #expect(try eval("name + '!'") == .text("Ann!"))
        #expect(try eval("rep.town = 3") == .bool(true), "a single = compares")
        #expect(try eval("-gold + 2") == .number(-10))
        #expect(try eval("unknown") == .bool(false))
        #expect(try DialogueExpression("a && (b || c)").variableNames == ["a", "b", "c"])
        #expect(throws: DialogueExpression.ParseError.self) { try DialogueExpression("gold >") }
        #expect(throws: DialogueExpression.ParseError.self) { try DialogueExpression("(gold") }
        #expect(throws: DialogueExpression.ParseError.self) { try DialogueExpression("") }
    }

    // MARK: Runner

    @Test func runnerWalksTheGraph() throws {
        let runner = DialogueRunner(try decode(gate))
        var events: [DialogueEvent] = []
        var changes: [String] = []
        runner.onEvent { events.append($0) }
        runner.onVariableChange { name, _ in changes.append(name) }
        runner.start()
        guard case .line(let line) = runner.state else { Issue.record("expected a line"); return }
        #expect(line.text == "Toll is 10. You have 5.")
        #expect(line.speaker?.displayName == "Gate Guard")
        runner.advance()
        guard case .choices(let poor) = runner.state else { Issue.record("expected choices"); return }
        #expect(poor.options.map(\.text) == ["Leave"], "the pay option's condition is false")
        #expect(poor.prompt == "Well?")

        runner.setVariable("gold", 10)
        runner.start(at: "ask")
        guard case .choices(let rich) = runner.state else { Issue.record("expected choices"); return }
        #expect(rich.options.map(\.text) == ["Pay", "Leave"])
        #expect(runner.choose(0))
        // pay → open (event) → check (paid && gold == 0) → broke
        guard case .line(let broke) = runner.state else { Issue.record("expected a line"); return }
        #expect(broke.node == "broke")
        #expect(runner.number("gold") == 0 && runner.bool("paid") == true)
        #expect(events == [DialogueEvent(name: "openGate", args: ["speed": .int(2)], node: "open")])
        #expect(changes == ["gold", "gold", "paid"])
        runner.advance()
        #expect(runner.state == .finished)
        #expect(!runner.isActive)
        #expect(runner.choose(0) == false)
    }

    @Test func localizationAndHotReload() throws {
        let runner = DialogueRunner(try decode(gate))
        runner.useLocalization(["gate.hello": "Péage: 10. Vous avez {gold}."])
        runner.start()
        guard case .line(let line) = runner.state else { Issue.record("expected a line"); return }
        #expect(line.text == "Péage: 10. Vous avez 5.")

        var edited = try decode(gate)
        edited.nodes[0].key = ""
        edited.nodes[0].text = "New text {gold}"
        edited.variables.append(DialogueVariable(name: "visits", type: .number, defaultValue: .int(1)))
        runner.setVariable("gold", 7)
        runner.replace(edited)
        guard case .line(let reloaded) = runner.state else { Issue.record("expected a line"); return }
        #expect(reloaded.text == "New text 7", "variables survive a reload")
        #expect(runner.number("visits") == 1)
        edited.nodes.remove(at: 0)
        edited.start = "ask"
        runner.replace(edited)
        #expect(runner.state == .finished, "the shown node was deleted")
    }

    @Test func keysLookUpTheGameStringsWithoutALocalizeClosure() throws {
        // A key only this test uses, in its own source, so other suites never see it.
        let loc = Localization.current
        loc.add(["loc4c.dlg.hello": .text("Hallo {gold}")], language: loc.language, source: "loc4c.dialogueTest")
        defer { loc.removeAll(source: "loc4c.dialogueTest") }
        var dialogue = try decode(gate)
        dialogue.nodes[0].key = "loc4c.dlg.hello"
        let runner = DialogueRunner(dialogue)
        runner.start()
        guard case .line(let line) = runner.state else { Issue.record("expected a line"); return }
        #expect(line.text == "Hallo 5")
        // A key no table has shows the file's text.
        dialogue.nodes[0].key = "loc4c.dlg.missing"
        let other = DialogueRunner(dialogue)
        other.start()
        guard case .line(let fallback) = other.state else { Issue.record("expected a line"); return }
        #expect(fallback.text == "Toll is 10. You have 5.")
    }

    @MainActor @Test func checkerReportsMissingAndUntranslatedKeys() throws {
        let project = try makeProject()
        defer { try? FileManager.default.removeItem(at: project.root) }
        let assets = AssetDatabase(project: project)
        assets.refresh()
        let dialogue = try decode(gate)
        #expect(!assets.dialogueIssues(dialogue).contains { $0.message.hasPrefix("localization") }, "no string tables: not localized")
        try assets.createStringTable(StringTable(baseLanguage: "en", languages: ["en", "de"], strings: [
            StringTableEntry(key: "gate.hello", texts: ["en": "Toll is 10. You have {gold}."])]), at: "dialogue.strings")
        let messages = assets.dialogueIssues(dialogue).map(\.message)
        #expect(messages.contains("localization: no string table has the key 'gate.pay' (the text written here shows)"))
        #expect(messages.contains("localization: 1 key isn't translated into de: 'gate.hello'"))
    }

    @Test func listenersCanRestartFromAnEventAndLoopsStop() throws {
        let looping = try decode(#"{"variables": [{"name": "n"}], "nodes": [{"id": "a", "type": "set", "changes": [{"variable": "n", "op": "add", "value": 1}], "next": "a"}]}"#)
        let runner = DialogueRunner(looping)
        runner.maxStepsWithoutStopping = 50
        runner.start()
        #expect(runner.state == .finished)
        #expect(runner.number("n") == 50)
        #expect(runner.history.contains { if case .warning = $0 { return true } else { return false } })

        let events = try decode("""
            {"nodes": [{"id": "e", "type": "event", "event": "go", "next": "x"}, {"id": "x", "type": "line", "text": "X"},
                       {"id": "y", "type": "line", "text": "Y"}]}
            """)
        let jumper = DialogueRunner(events)
        jumper.onEvent { [unowned jumper] _ in jumper.start(at: "y") }
        jumper.start()
        guard case .line(let line) = jumper.state else { Issue.record("expected a line"); return }
        #expect(line.node == "y")
    }

    // MARK: Editing

    @Test func editsAddConnectRenameAndRemove() throws {
        var d = try decode(gate)
        d = try d.applying(DialogueEdit(addNodes: [DialogueNode(type: .line, text: "Hi"), DialogueNode(id: "hello", type: .end)],
                                        connect: [DialogueConnection(from: "ask", to: "line", text: "Chat"),
                                                  DialogueConnection(from: "check", to: "line", branch: "else"),
                                                  DialogueConnection(from: "line", to: "bye")]))
        #expect(d.node("line")?.text == "Hi")
        #expect(d.node("hello2")?.type == .end, "a taken id gets a number")
        #expect(d.node("ask")?.choices.last == DialogueChoice(text: "Chat", next: "line"))
        #expect(d.node("check")?.elseNext == "line")
        #expect(d.node("line")?.next == "bye")
        #expect(d.nodes.allSatisfy { $0.position != nil }, "new nodes are placed")

        d = try d.applying(DialogueEdit(updateNodes: ["bye": .object(["id": .string("farewell")]), "hello": .object(["text": .string("Yo")])]))
        #expect(d.node("hello")?.text == "Yo" && d.node("hello")?.speaker == "guard", "other fields stay")
        #expect(d.node("broke")?.next == "farewell", "links follow a rename")
        d = try d.applying(DialogueEdit(removeNodes: ["farewell"], start: "ask"))
        #expect(d.node("broke")?.next == "")
        #expect(d.start == "ask")
        #expect(throws: DialogueError.self) { try d.applying(DialogueEdit(updateNodes: ["zzz": .object([:])])) }
        #expect(throws: DialogueError.self) { try d.applying(DialogueEdit(connect: [DialogueConnection(from: "ask", to: "nowhere")])) }

        d = try d.applying(DialogueEdit(variables: [DialogueVariable(name: "gold", type: .number, defaultValue: .int(50))],
                                        removeVariables: ["paid"], generateKeys: "gate", layout: true))
        #expect(d.variable("gold")?.initialValue == .number(50))
        #expect(d.variable("paid") == nil)
        #expect(d.node("broke")?.key == "gate.broke")
        #expect(d.node("hello")?.key == "gate.hello", "existing keys stay")
        #expect(d.node("ask")?.choices[1].key == "gate.ask.1")
        #expect(d.node("ask")?.position?.x == 0, "layout puts the start in the first column")
        #expect(d.node("pay")?.position?.x == DialogueAsset.layoutSpacing.x)
        #expect(d.localizationEntries.contains { $0.key == "gate.pay" && $0.text == "Pay" })
    }

    // MARK: Importer and the DialoguePlayer system

    @Test func importerAndDialoguePlayerSystem() throws {
        let project = try makeProject()
        defer { try? FileManager.default.removeItem(at: project.root) }
        let assets = AssetDatabase(project: project)
        let id = try assets.createDialogue(try decode(gate), at: "Talk/gate.dialogue")
        #expect(assets.isDialogue(id))
        #expect(assets.dialogue(path: "Assets/Talk/gate.dialogue")?.nodes.count == 7)
        #expect(assets.dialogue(path: "asset:\(id)")?.start == "hello")

        var broken = try decode(gate)
        broken.speakers[0].portrait = "Art/none.png"
        let warnings = try assets.writeDialogue(broken, to: id)
        #expect(warnings.contains { $0.contains("Art/none.png") })

        let world = World()
        let director = world.addDialogueSystem(assets: { assets })
        #expect(world.dialogues === director)
        let npc = world.spawn(DialoguePlayer(dialogue: "Talk/gate.dialogue", autoStart: true))
        let other = world.spawn(DialoguePlayer(dialogue: "Talk/gate.dialogue", startNode: "ask"))
        var seen: [(Entity, String)] = []
        director.onEvent { entity, event in seen.append((entity, event.name)) }
        let box = RecordingPresenter()
        director.presenter = box
        world.update(dt: 1.0 / 60)
        #expect(director.activeEntity == npc)
        guard case .line(let line)? = world.dialogue(for: npc)?.state else { Issue.record("expected the auto-started line"); return }
        #expect(line.node == "hello")
        #expect(box.shown.last == "hello")

        // Shared variables reach every loaded runner and later ones.
        director.setVariable("gold", 20)
        #expect(world.dialogue(for: other)?.number("gold") == 20)
        let runner = try #require(director.start(other))
        guard case .choices(let choices) = runner.state else { Issue.record("expected choices"); return }
        #expect(choices.options.count == 2)
        #expect(box.shown.last == "ask")
        runner.choose(0)
        #expect(seen.map(\.1) == ["openGate"] && seen.first?.0 == other)
        #expect(director.variable("gold") == .number(10), "runner changes write back to the shared store")

        // Hot reload: rewriting the file swaps the graph into the runner.
        var edited = broken
        edited.nodes[0].text = "Changed!"
        try assets.writeDialogue(edited, to: id)
        world.update(dt: 1.0 / 60)
        guard case .line(let changed)? = world.dialogue(for: npc)?.state else { Issue.record("expected a line"); return }
        #expect(changed.text == "Changed!")

        // Finishing hides the box; despawning drops the runner.
        world.dialogue(for: other)?.stop()
        world.despawn(npc)
        world.update(dt: 1.0 / 60)
        #expect(director.activeEntity == nil)
        #expect(box.shown.last == "-")
        world.removeDialogueSystem()
        #expect(world.dialogues == nil)
        #expect(!world.systemNames(in: .update).contains(DialogueDirector.systemName))
    }

    // MARK: DialogueBox

    @Test func dialogueBoxShowsLinesAndChoices() throws {
        let ui = UIContext()
        ui.setViewport(size: Vec2(800, 600), scale: 1)
        let box = DialogueBox()
        box.charactersPerSecond = 0
        ui.root.addChild(box)
        let runner = DialogueRunner(try decode(gate))
        runner.setVariable("gold", 10)
        box.present(runner)
        #expect(box.isHidden, "an idle runner hides the box")
        runner.start()
        box.present(runner)
        #expect(!box.isHidden)
        #expect(box.nameLabel.text == "Gate Guard")
        #expect(box.textView.text == "Toll is 10. You have 10.")
        #expect(box.textView.isComplete)
        box.continueOrComplete()
        box.present(runner)
        #expect(box.optionButtons.count == 2)
        #expect(box.textView.text == "Well?")
        #expect(box.handleEvent(.key(KeyEvent(key: .num2))))
        #expect(runner.state == .finished)
        box.present(runner)
        #expect(box.isHidden)

        box.charactersPerSecond = 10
        runner.start()
        box.present(runner)
        #expect(!box.textView.isComplete, "typing out")
        box.continueOrComplete()
        #expect(box.textView.isComplete, "the first continue shows the whole line")
        #expect(runner.currentNode == "hello")
    }

    @Test func dialogueBoxPortraitsLoadTheSpeakersTexture() throws {
        var dialogue = try decode(gate)
        dialogue.speakers[0].portrait = "Art/guard.png"
        let texture = DialogueTestsTexture()
        var asked: [String] = []
        let box = DialogueBox()
        box.charactersPerSecond = 0
        let runner = DialogueRunner(dialogue)
        runner.start()
        box.present(runner)
        #expect(box.portrait.shownImage == nil, "no loader: the initial is drawn")
        box.portraitTextures = { path in asked.append(path); return texture }
        guard case .image(let shown, _, _)? = box.portrait.shownImage else { Issue.record("expected the portrait texture"); return }
        #expect(shown === texture)
        #expect(asked == ["Art/guard.png"])
        // Code's own choice wins; a nil answer falls back to the texture.
        box.portraitImage = { _ in nil }
        box.present(runner)
        #expect(box.portrait.shownImage != nil)
        // A texture that isn't loaded yet keeps the initial until it is.
        box.portraitTextures = { _ in nil }
        #expect(box.portrait.shownImage == nil)
    }

    // MARK: .ui layouts

    @Test func layoutKeysAndTheStarterLayout() throws {
        #expect(DialogueLayoutKeys.problems(in: .dialogue).isEmpty, "the starter layout uses every key it needs")
        #expect(DialogueLayoutKeys.problems(in: UIBuild()).count == 3)
        #expect(UIBuild.preset("dialogue") == .dialogue && UIBuild.presetNames.contains("dialogue"))
        #expect(DialogueLayoutKeys.choiceIndex(ofEvent: "choice3") == 2)
        #expect(DialogueLayoutKeys.choiceIndex(ofEvent: "choice0") == nil && DialogueLayoutKeys.choiceIndex(ofEvent: "continue") == nil)

        var dialogue = try decode(gate)
        dialogue.speakers[0].portrait = "Art/guard.png"
        let runner = DialogueRunner(dialogue)
        runner.setVariable("gold", 10)
        runner.start()
        let line = DialogueLayoutKeys.values(for: runner.state, text: "Toll")
        #expect(line["speaker"] == .string("Gate Guard") && line["speakerColor"] == .string("#E0A040"))
        #expect(line["text"] == .string("Toll") && line["portrait"] == .string("Art/guard.png") && line["hasPortrait"] == .bool(true))
        #expect(line["isLine"] == .bool(true) && line["isChoice"] == .bool(false) && line["active"] == .bool(true))
        runner.advance()
        let choices = DialogueLayoutKeys.values(for: runner.state)
        #expect(choices["text"] == .string("Well?") && choices["choiceCount"] == .int(2))
        #expect(choices["choice1"] == .string("Pay") && choices["hasChoice2"] == .bool(true) && choices["hasChoice3"] == .bool(false))
        let idle = DialogueLayoutKeys.values(for: nil)
        #expect(idle["active"] == .bool(false) && idle.count == DialogueLayoutKeys.allValueKeys.count)
    }

    @Test func layoutPresenterDrivesALayout() throws {
        let ui = UIContext()
        ui.setViewport(size: Vec2(800, 600), scale: 1)
        let presenter = DialogueLayoutPresenter()
        presenter.charactersPerSecond = 0
        ui.root.addChild(presenter)
        #expect(presenter.isHidden, "nothing to show")
        let runner = DialogueRunner(try decode(gate))
        runner.setVariable("gold", 10)
        runner.start()
        presenter.present(runner)
        #expect(!presenter.isHidden)
        #expect(presenter.view.value("speaker") == .string("Gate Guard"))
        #expect(presenter.view.value("text") == .string("Toll is 10. You have 10."))
        #expect(presenter.view.press("continue"))
        presenter.present(runner)
        #expect(presenter.view.value("choice2") == .string("Leave") && presenter.view.value("isChoice") == .bool(true))
        #expect(presenter.view.press("choice2"))
        #expect(runner.state == .finished)
        presenter.present(runner)
        #expect(presenter.isHidden)

        // Typing: the first continue shows the whole line.
        presenter.charactersPerSecond = 10
        runner.start()
        presenter.present(runner)
        #expect(!presenter.isTextComplete && presenter.view.value("text") == .string(""))
        presenter.continueOrComplete()
        #expect(presenter.isTextComplete && presenter.view.value("text") == .string("Toll is 10. You have 10."))
        #expect(runner.currentNode == "hello")

        // A click on the panel (not a button) continues; the number keys pick options.
        ui.layoutIfNeeded()
        let text = try #require(presenter.view.widget("text"))
        let point = Vec2(text.frame.x + 4, text.frame.y + text.frame.height / 2)
        #expect(ui.hitTest(point) != nil)
        ui.pointerMoved(to: point)
        ui.pointerButton(.left, down: true)
        ui.pointerButton(.left, down: false)
        #expect(runner.currentNode == "ask")
        presenter.present(runner)
        #expect(presenter.handleEvent(.key(KeyEvent(key: .num2))))
        #expect(runner.state == .finished)
    }

    @Test func dialogueViewShowsTheLayoutAConversationNames() throws {
        let project = try makeProject()
        defer { try? FileManager.default.removeItem(at: project.root) }
        let assets = AssetDatabase(project: project)
        try assets.createUIBuild(.dialogue, at: "UI/talk.ui")
        try assets.createUIBuild(.dialogue, at: "UI/shop.ui")
        var withLayout = try decode(gate)
        withLayout.uiLayout = "UI/talk.ui"
        try assets.createDialogue(withLayout, at: "Talk/gate.dialogue")
        try assets.createDialogue(try decode(gate), at: "Talk/plain.dialogue")
        #expect(assets.dialogueIssues(withLayout).isEmpty)
        var broken = withLayout
        broken.uiLayout = "Talk/plain.dialogue"
        #expect(assets.dialogueIssues(broken).contains { $0.description.contains("isn't a .ui file") })
        broken.uiLayout = "UI/none.ui"
        #expect(assets.dialogueIssues(broken).contains { $0.description.contains("UI/none.ui") })

        let ui = UIContext()
        ui.setViewport(size: Vec2(800, 600), scale: 1)
        let view = DialogueView(assets: { assets })
        view.box.charactersPerSecond = 0
        view.configureLayout = { $0.charactersPerSecond = 0 }
        ui.root.addChild(view)
        let world = World()
        let director = world.addDialogueSystem(assets: { assets })
        director.presenter = view
        let own = world.spawn(DialoguePlayer(dialogue: "Talk/gate.dialogue"))
        let player = world.spawn(DialoguePlayer(dialogue: "Talk/gate.dialogue", uiLayout: "UI/shop.ui"))
        let plain = world.spawn(DialoguePlayer(dialogue: "Talk/plain.dialogue"))
        let missing = world.spawn(DialoguePlayer(dialogue: "Talk/plain.dialogue", uiLayout: "UI/none.ui"))
        world.update(dt: 1.0 / 60)

        // The dialogue's own layout.
        director.start(own)
        #expect(director.activeLayout == "UI/talk.ui")
        let talk = try #require(view.activeLayout)
        #expect(view.box.isHidden && !talk.isHidden)
        #expect(talk.view.value("speaker") == .string("Gate Guard"))
        // Continuing in the layout moves the director's runner on.
        #expect(talk.view.press("continue"))
        #expect(world.dialogue(for: own)?.currentNode == "ask")
        #expect(talk.view.value("isChoice") == .bool(true), "the director re-presents on every state change")

        // The player's layout wins over the dialogue's.
        director.start(player)
        #expect(director.activeLayout == "UI/shop.ui")
        let shop = try #require(view.activeLayout)
        #expect(shop !== talk && talk.isHidden && !shop.isHidden)

        // No layout, or one that can't be loaded: the default box.
        director.start(plain)
        #expect(view.activeLayout == nil && !view.box.isHidden && shop.isHidden)
        director.start(missing)
        #expect(view.activeLayout == nil && !view.box.isHidden)

        // Clicks on the box reach it; elsewhere they pass through to the game.
        ui.layoutIfNeeded()
        #expect(ui.hitTest(Vec2(20, 20)) == nil)
        let box = view.box.frame
        let center = Vec2(box.x + box.width / 2, box.y + 12)
        #expect(ui.hitTest(center) != nil)
        ui.pointerMoved(to: center)
        ui.pointerButton(.left, down: true)
        ui.pointerButton(.left, down: false)
        #expect(world.dialogue(for: missing)?.currentNode == "ask", "a click on the box continues")

        world.dialogue(for: missing)?.stop()
        #expect(view.activeLayout == nil && view.box.isHidden)
    }

    // MARK: Subtitle conversations (Roadmap 5C)

    @Test func ui5cSubtitleConversationsAdvanceAloneAndOpenTheBoxForChoices() throws {
        let project = try makeProject()
        defer { try? FileManager.default.removeItem(at: project.root) }
        let assets = AssetDatabase(project: project)
        try assets.createDialogue(try decode(gate), at: "Talk/gate.dialogue")
        // The key is optional and round-trips.
        let player = DialoguePlayer(dialogue: "Talk/gate.dialogue", autoStart: true, subtitles: true)
        #expect(try JSONDecoder().decode(DialoguePlayer.self, from: JSONEncoder().encode(player)) == player)
        #expect(try JSONDecoder().decode(DialoguePlayer.self, from: Data(#"{"dialogue":"a"}"#.utf8)).subtitles == false)

        let world = World()
        let director = world.addDialogueSystem(assets: { assets })
        let box = RecordingPresenter()
        director.presenter = box
        let npc = world.spawn(player)
        world.update(dt: 0.1)
        #expect(director.activeEntity == nil && box.shown.allSatisfy { $0 == "-" }, "subtitles don't take the box")
        let line = try #require(director.subtitles.first)
        #expect(line.entity == npc && line.speaker == "Gate Guard" && line.color == "#E0A040" && line.key == "gate.hello")
        #expect(line.text == "Toll is 10. You have 5.")
        #expect(director.subtitleDuration("one two") == 1.5 && director.subtitleDuration(String(repeating: "word ", count: 10)) > 3.5)
        // After its reading time the line moves on; the choice opens the box.
        for _ in 0..<30 { world.update(dt: 0.1) }
        #expect(director.subtitles.isEmpty)
        #expect(director.activeEntity == npc && box.shown.last == "ask")
    }
}

@MainActor private final class DialogueTestsTexture: GPUTexture {
    var width = 8, height = 8
    var format = TextureFormat.rgba8Unorm
    var mipLevelCount = 1
}

@MainActor private final class RecordingPresenter: DialoguePresenter {
    var shown: [String] = []
    func present(_ runner: DialogueRunner?) { shown.append(runner?.currentNode ?? "-") }
}

// MARK: Lip sync (Roadmap 8C)

/// A test voice at 16 kHz: 0.2 s of silence, 0.3 s of an open vowel (800 and 1200 Hz), 0.2 s of
/// hiss (high-passed noise), 0.2 s of silence.
private func testVoice() -> [Float] {
    let rate: Float = 16_000
    var samples = [Float](repeating: 0, count: Int(rate * 0.2))
    for i in 0..<Int(rate * 0.3) {
        let t = Float(i) / rate
        samples.append(0.5 * sinf(2 * .pi * 800 * t) + 0.35 * sinf(2 * .pi * 1200 * t))
    }
    var seed: UInt32 = 12345
    var last: Float = 0
    for _ in 0..<Int(rate * 0.2) {
        seed = seed &* 1_664_525 &+ 1_013_904_223
        let noise = Float(seed >> 8) / Float(1 << 24) - 0.5
        samples.append((noise - last) * 0.6)
        last = noise
    }
    samples += [Float](repeating: 0, count: Int(rate * 0.2))
    return samples
}

extension DialogueTests {
    @Test func face8CVisemesFromTextAreTimedToTheLine() throws {
        // m a m a: 0.6 + 1 + 0.6 + 1 units over one second.
        let track = LipSync.track(text: "mama", duration: 1)
        #expect(track.keys.map(\.viseme) == [.PP, .aa, .PP, .aa, .sil])
        let times = track.keys.map(\.time)
        for (time, expected) in zip(times, [0, 0.1875, 0.5, 0.6875, 1] as [Float]) { #expect(abs(time - expected) < 1e-5) }
        #expect(track == LipSync.track(text: "mama", duration: 1), "deterministic")
        // Punctuation pauses; digraphs are one sound.
        let sentence = LipSync.track(text: "Thank you, Shep.")
        #expect(sentence.keys.first?.viseme == .TH && sentence.keys.contains { $0.viseme == .CH })
        #expect(sentence.keys.contains { $0.viseme == .sil && $0.time > 0 })
        #expect(abs(sentence.duration - (LipSync.speakingDuration("Thank you, Shep.") + 0.1)) < 1e-4)
        // Sampling crossfades from one key into the next.
        let mid = track.sample(at: 0.1875 + track.blend / 2)
        #expect(abs((mid[.aa] ?? 0) - 0.5) < 1e-4 && (mid[.PP] ?? 0) > 0.4)
        #expect(track.sample(at: 2).isEmpty)
    }

    @Test func face8CVisemesFromAudioFollowLoudnessAndSpectrum() throws {
        let samples = testVoice()
        let track = LipSync.track(samples: samples, sampleRate: 16_000)
        #expect(track == LipSync.track(samples: samples, sampleRate: 16_000), "deterministic")
        #expect(abs(track.duration - 0.9) < 1e-3)
        // Silence, then the vowel from 0.2 s, the hiss from 0.5 s, silence from 0.7 s (to a window).
        let window = 1 / LipSync.windowRate
        #expect(track.keys.first?.viseme == .sil)
        let vowel = try #require(track.keys.first { $0.viseme != .sil })
        #expect(vowel.viseme == .aa && abs(vowel.time - 0.2) <= window + 1e-4)
        let hiss = try #require(track.keys.first { $0.viseme == .SS })
        #expect(abs(hiss.time - 0.5) <= window + 1e-4)
        #expect(track.keys.last?.viseme == .sil && abs(track.keys.last!.time - 0.7) <= window + 1e-4)
        // Stereo gives the same track as its mono mix.
        let stereo = samples.flatMap { [$0, $0] }
        #expect(LipSync.track(samples: stereo, channelCount: 2, sampleRate: 16_000) == track)
    }

    @MainActor @Test func face8CDialogueLinesMakeTheirSpeakerTalk() throws {
        let world = World()
        let npc = world.spawn(Transform(), Name("Guard"))
        let hero = world.spawn(Transform(), Name("Hero"), Face(speaker: "hero", autoBlink: false))
        let guardFace = world.spawn(Transform(), Name("Face"), Face(autoBlink: false))
        world.setParent(guardFace, to: npc)
        let faces = FaceSystem(voices: { audio in
            audio == "Audio/hi.wav" ? FaceVoice(track: LipSync.track(samples: testVoice(), sampleRate: 16_000), clip: "", duration: 0.9) : nil
        })
        func line(_ speaker: String, _ text: String, audio: String = "") -> DialogueLine {
            DialogueLine(node: "n", speakerID: speaker, speaker: nil, text: text, key: "", hasNext: true, audio: audio)
        }
        // The face whose speaker id matches says the line, from its text.
        faces.handleLine(line("hero", "Hello"), conversation: npc, in: world)
        #expect(faces.isSpeaking(hero) && !faces.isSpeaking(guardFace))
        #expect(faces.speech(of: hero)?.track == LipSync.track(text: "Hello"))
        // An unknown speaker: the conversation's own character; a recording drives the track.
        faces.handleLine(line("guard", "Halt", audio: "Audio/hi.wav"), conversation: npc, in: world)
        #expect(!faces.isSpeaking(hero), "the previous line of the conversation stopped")
        #expect(faces.speech(of: guardFace)?.track.keys.contains { $0.viseme == .SS } == true)
        // The line going away closes the mouth.
        faces.handleLine(nil, conversation: npc, in: world)
        #expect(!faces.isSpeaking(guardFace))
        // The voice field round-trips in the file.
        let node = DialogueNode(id: "a", speaker: "hero", text: "Hi", audio: "Audio/hi.wav")
        let decoded = try JSONDecoder().decode(DialogueNode.self, from: JSONEncoder().encode(node))
        #expect(decoded.audio == "Audio/hi.wav")
    }
}
