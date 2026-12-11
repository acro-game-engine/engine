import Foundation
import Testing
@testable import Engine
@testable import EngineViewport
@testable import EngineKit
@testable import EngineGameUI
@testable import EngineAssets
@testable import EngineCore
@testable import EngineNet
@testable import EngineScene
@testable import EngineText
@testable import EngineUI

// Chat input, links and text (ACRO_NEEDS 28): slash commands and the sticky channel, history,
// name completion, link spans, the server resolving links again from ids (spoofs dropped), the
// profanity filter (client display option and server hook), /roll, font fallback and right-to-left
// display, the HUD's chat box (tabs, colored lines, link tooltips, shift-click links, the edit
// box with focus that keeps game keys from firing), and a networked link from one client to
// another. EngineScene/Gameplay/Social/ChatInput.swift, ChatLinks.swift; Engine/UI/HUD/HUDChatBox.swift.

@MainActor private func draw(_ context: UIContext) {
    let list = UIDrawList()
    list.beginFrame(framebufferSize: (Int(context.viewport.width), Int(context.viewport.height)), scale: 1)
    context.layoutIfNeeded()
    context.draw(into: list)
}

@MainActor @Suite(.serialized) struct ChatTests {
    init() { GameplayComponents.register() }

    // MARK: Edit box logic

    @Test func slashCommandsAndTheStickyChannel() {
        var input = ChatInput(customChannels: ["traders", "lfg"])
        #expect(input.parse("hello") == .send(.say, text: "hello"))
        #expect(input.parse("/p pull at 3") == .send(ChatTarget(.party), text: "pull at 3"))
        #expect(input.parse("still party") == .send(ChatTarget(.party), text: "still party"), "party is sticky")
        #expect(input.parse("/e waves.") == .send(ChatTarget(.emote), text: "waves."))
        #expect(input.sticky == ChatTarget(.party), "emotes aren't sticky")
        #expect(input.parse("/w Ilsa meet me") == .send(ChatTarget(.whisper, "Ilsa"), text: "meet me"))
        #expect(input.parse("again") == .send(ChatTarget(.whisper, "Ilsa"), text: "again"))
        #expect(input.parse("/r hi") == .local("Nobody has whispered you yet."))
        input.received(ChatMessage(channel: .whisper, sender: "Tobin", text: "psst"))
        #expect(input.parse("/r sure") == .send(ChatTarget(.whisper, "Tobin"), text: "sure"))
        #expect(input.parse("/g") == .switchChannel(ChatTarget(.guild)))
        #expect(input.sticky == ChatTarget(.guild))
        #expect(input.parse("/1 lfm") == .send(ChatTarget(.zone), text: "lfm"))
        #expect(input.parse("/2 wts") == .send(ChatTarget(.trade), text: "wts"))
        #expect(input.parse("/4 any tanks?") == .send(ChatTarget(.custom, "lfg"), text: "any tanks?"))
        #expect(input.parse("/9 x") == .local("You aren't in a channel 9."))
        #expect(input.parse("/raid go") == .send(ChatTarget(.raid), text: "go"))
        #expect(input.parse("/o hi") == .send(ChatTarget(.officer), text: "hi"))
        #expect(input.parse("/y HELP") == .send(ChatTarget(.yell), text: "HELP"))
        #expect(input.parse("/s back to say") == .send(.say, text: "back to say"))
        #expect(input.parse("/join traders secret") == .request(.channelJoin, target: "traders", text: "secret"))
        #expect(input.parse("/leave 3") == .request(.channelLeave, target: "traders", text: ""))
        #expect(input.parse("/invite Brann") == .request(.groupInvite, target: "Brann", text: ""))
        #expect(input.parse("/kick Brann") == .request(.groupKick, target: "Brann", text: ""))
        #expect(input.parse("/ignore Gob") == .request(.addIgnore, target: "Gob", text: ""))
        #expect(input.parse("/friend Mara best healer") == .request(.addFriend, target: "Mara", text: "best healer"))
        #expect(input.parse("/roll") == .roll(low: 1, high: 100))
        #expect(input.parse("/roll 50") == .roll(low: 1, high: 50))
        #expect(input.parse("/roll 10-20") == .roll(low: 10, high: 20))
        if case .local(let text) = input.parse("/who Brann") { #expect(text.contains("isn't available")) } else { Issue.record("/who is a stub") }
        if case .local(let text) = input.parse("/help") { #expect(text.contains("/w <name>") && text.contains("/roll")) } else { Issue.record("/help") }
        if case .local(let text) = input.parse("/dance") { #expect(text.contains("Unknown command")) } else { Issue.record("unknown") }
        #expect(input.parse("   ") == .none)
        #expect(input.parse("/clear") == .clear)
        #expect(ChatTarget(.custom, "lfg").prompt(customChannels: ["traders", "lfg"]) == "[4. lfg]:")
        #expect(ChatTarget(.whisper, "Ilsa").prompt() == "To Ilsa:")
    }

    @Test func historyAndNameCompletion() {
        var history = ChatHistory()
        history.add("one")
        history.add("two")
        history.add("two")
        #expect(history.lines == ["one", "two"])
        #expect(history.up("draft") == "two")
        #expect(history.up("two") == "one")
        #expect(history.up("one") == nil)
        #expect(history.down() == "two")
        #expect(history.down() == "draft", "back to what was being typed")

        let names = ["Ilsa", "Ilyana", "Brann"]
        let first = ChatInput.complete("/w il", caret: 5, names: names)
        #expect(first?.text == "/w Ilsa" && first?.caret == 7)
        let second = ChatInput.complete(first!.text, caret: first!.caret, names: names, previous: first!.completion, prefix: first!.prefix)
        #expect(second?.text == "/w Ilyana", "Tab again cycles")
        #expect(ChatInput.complete("hi br there", caret: 5, names: names)?.text == "hi Brann there")
        #expect(ChatInput.complete("/w zz", caret: 5, names: names) == nil)
    }

    // MARK: Links

    @Test func linkSpansKeepIdsOutOfBand() {
        let axe = ChatLink.item(ItemDefinition(id: "greatAxe", name: "Great Axe of the Ogre", quality: .epic), instance: ItemInstance(id: 77, item: "greatAxe", durability: 90))
        #expect(axe.text == "[Great Axe of the Ogre]")
        #expect(axe.itemPayload?.instance == 77 && axe.itemPayload?.quality == "epic" && axe.itemPayload?.durability == 90)
        let text = "WTS [Great Axe of the Ogre] and [Great Axe of the Ogre], pst [Ilsa]"
        let spans = ChatText.spans(text, links: [axe, axe, .player("Ilsa")])
        #expect(spans.map(\.text) == ["WTS ", "[Great Axe of the Ogre]", " and ", "[Great Axe of the Ogre]", ", pst ", "[Ilsa]"])
        #expect(spans.map(\.link) == [nil, 0, nil, 1, nil, 2])
        #expect(ChatText.ranges("no links here", links: [axe]) == [nil])
        #expect(ChatText.isValidName("Ilsa") && ChatText.isValidName("Zoë") && !ChatText.isValidName("<b>x") && !ChatText.isValidName("a"))
    }

    @Test func theServerResolvesLinksFromIdsAndDropsSpoofs() throws {
        let h = SocialTests.Harness()
        h.world.items.register(ItemDefinition(id: "greatAxe", name: "Great Axe of the Ogre", quality: .epic, slot: .twoHand,
                                              stats: [ItemStat("strength", 18)], durability: 100))
        h.world.quests.register(QuestDefinition(id: "wolfCull", title: "Wolf Cull"))
        h.world.abilities.register(AbilityDefinition(name: "Frost Bolt"), as: "frostBolt")
        h.spawn("Doug")
        h.spawn("Ilsa", at: 5)
        h.give("Doug", "greatAxe")
        let axe = try #require(h.inventory("Doug").allItems.first { $0.item.item == "greatAxe" }?.item)

        // An honest client's links: its own axe (instance), a quest, an ability, a name.
        let links: [ChatLink] = [.item(id: "greatAxe", name: "Great Axe of the Ogre", quality: "epic", instance: axe.id),
                                 .quest(id: "wolfCull", title: "Wolf Cull"), .ability(key: "frostBolt", name: "Frost Bolt"), .player("Ilsa")]
        h.world.social.chat(.say, "WTS [Great Axe of the Ogre], or [Wolf Cull] help, [Frost Bolt] rank, ask [Ilsa]", from: "doug", links: links)
        let line = try #require(h.lastLine("Ilsa"))
        #expect(line.links.map(\.kind) == ["item", "quest", "ability", "player"])
        #expect(line.links[0].itemPayload?.instance == axe.id && line.links[0].itemPayload?.durability == 100)
        #expect(line.text == "WTS [Great Axe of the Ogre], or [Wolf Cull] help, [Frost Bolt] rank, ask [Ilsa]")

        // A spoofed item link: fake name and stats in the client's text and data. The server
        // rebuilds it from the definition: the text says what the item is, the data its real quality.
        var spoof = ChatLink.item(id: "greatAxe", name: "Axe of Godslaying", quality: "legendary")
        spoof.data = ChatItemLink(item: "greatAxe", name: "Axe of Godslaying", quality: "legendary", durability: 9999,
                                  properties: ["strength": "+500"]).json
        let dropped = h.world.social.stats.linksDropped
        h.world.social.chat(.say, "look [Axe of Godslaying]!", from: "doug", links: [spoof])
        let rewritten = try #require(h.lastLine("Ilsa"))
        #expect(rewritten.text == "look [Great Axe of the Ogre]!")
        #expect(rewritten.links.first?.itemPayload == ChatItemLink(item: "greatAxe", name: "Great Axe of the Ogre", quality: "epic"))

        // Someone else's instance, an unknown item, a quest that doesn't exist, a bad name and an
        // unknown kind are dropped; their text stays plain.
        h.give("Ilsa", "greatAxe")
        let ilsasAxe = try #require(h.inventory("Ilsa").allItems.first { $0.item.item == "greatAxe" }?.item)
        let bad: [ChatLink] = [.item(id: "greatAxe", name: "Great Axe of the Ogre", instance: ilsasAxe.id), .item(id: "excalibur", name: "Excalibur"),
                               .quest(id: "nope", title: "Nope"), .player("<script>"), ChatLink(kind: "achievement", id: "x", text: "[Hero]")]
        h.world.social.chat(.say, "[Great Axe of the Ogre] [Excalibur] [Nope] [<script>] [Hero]", from: "doug", links: bad)
        let stripped = try #require(h.lastLine("Ilsa"))
        #expect(stripped.links.isEmpty)
        #expect(stripped.text == "[Great Axe of the Ogre] [Excalibur] [Nope] [<script>] [Hero]")
        #expect(h.world.social.stats.linksDropped == dropped + 5)
        // A game resolves its own kinds.
        h.world.social.linkResolvers["achievement"] = { link, _ in link.id == "x" ? ChatLink(kind: "achievement", id: "x", text: "[Hero of the Vale]") : nil }
        h.world.social.chat(.say, "got [Hero]", from: "doug", links: [ChatLink(kind: "achievement", id: "x", text: "[Hero]")])
        #expect(h.lastLine("Ilsa")?.text == "got [Hero of the Vale]" && h.lastLine("Ilsa")?.links.count == 1)
    }

    // MARK: Filter and roll

    @Test func profanityFilterMasksWordsButNotLinks() {
        let filter = ChatProfanityFilter(words: ["darn", "heck"])
        #expect(filter.filter("Darn it, what the HECK") == "**** it, what the ****")
        #expect(filter.filter("d4rn and h3ck and daaarn") == "**** and **** and ******")
        #expect(filter.filter("darning socks") == "******* socks", "longer words starting with a 4+ letter word")
        #expect(filter.filter("check the heckle") == "check the ******")
        let message = ChatMessage(channel: .say, text: "darn, [Darn Blade]", links: [ChatLink(kind: "item", id: "x", text: "[Darn Blade]")])
        #expect(filter.filter(message) == "****, [Darn Blade]", "link text is never changed")
        #expect(ChatProfanityFilter(words: []).filter("darn") == "darn")
        #expect(!ChatProfanityFilter.defaultWords.isEmpty)
    }

    @Test func theServerFilterHookAndRolls() throws {
        let h = SocialTests.Harness()
        h.spawn("Doug")
        h.spawn("Ilsa", at: 5)
        h.spawn("Brann", at: 200)
        h.hub.chatFilter = ChatProfanityFilter(words: ["darn"]).serverHook()
        h.say("Doug", .say, "darn it")
        #expect(h.lastLine("Ilsa")?.text == "**** it")
        h.hub.chatFilter = { message, _ in message.text.contains("gold4sale") ? .refuse("spam sites aren't allowed") : .allow }
        #expect(h.say("Doug", .say, "visit gold4sale").failure == .notAllowed)
        h.hub.chatFilter = nil

        // A roll goes to the roller and the characters in say range (no group); in a group, to the group.
        let roll = try #require(h.world.social.result(of: h.world.social.roll(as: "doug", low: 1, high: 100)))
        #expect(roll.succeeded)
        let line = try #require(h.lastLine("Ilsa"))
        #expect(line.channel == .system && line.text.hasPrefix("Doug rolls ") && line.text.hasSuffix("(1-100)"))
        let number = Int(line.text.split(separator: " ")[2]) ?? 0
        #expect((1...100).contains(number))
        #expect(h.lastLine("Doug")?.text == line.text)
        #expect(h.chat("Brann").allSatisfy { !$0.text.contains("rolls") }, "Brann is 200 m away")
        h.op("Doug", .groupInvite, "Brann")
        h.op("Brann", .groupAccept)
        _ = h.world.social.roll(as: "doug", low: 5, high: 5)
        #expect(h.lastLine("Brann")?.text == "Doug rolls 5 (5-5)")
        #expect(h.world.social.result(of: h.world.social.roll(as: "doug", low: 10, high: 2))?.failure == .badRequest)
    }

    // MARK: Text

    @Test func fontFallbackAndRightToLeftDisplay() throws {
        // Visual order: a Hebrew run reversed in place, numbers inside it kept, Latin around it.
        let mixed = Array("ab שלום 12 עולם cd".unicodeScalars)
        let visual = String(String.UnicodeScalarView(TextLayout.visualOrder(mixed)))
        #expect(visual == "ab םלוע 12 םולש cd")
        #expect(String(String.UnicodeScalarView(TextLayout.visualOrder(Array("(שלום)".unicodeScalars)))) == "(םולש)")
        #expect(TextLayout.visualOrder(Array("plain".unicodeScalars)) == Array("plain".unicodeScalars))

        let font = try Font.bundledUI()
        #expect(font.glyphWithFallback(for: "A").fallback == 0)
        let layout = TextLayout("Hi 你好", font: font, size: 16)
        #expect(layout.glyphs.count == 5)
        if Font.systemFallbackPaths.contains(where: { FileManager.default.fileExists(atPath: $0.path) }) {
            // CJK from a platform font, with a real outline and advance.
            let han = font.glyphWithFallback(for: "你")
            #expect(han.fallback > 0 && han.glyph != 0)
            #expect(layout.glyphs[3].fallback == han.fallback && layout.width > TextLayout("Hi ", font: font, size: 16).width + 20)
            // Caret offsets follow the same fonts (the text field's IME caret lands right).
            let offsets = TextMetrics.caretOffsets("你好", font: font, size: 16)
            #expect(offsets.count == 3 && offsets[2] > offsets[1] && offsets[1] > 8)
            #if os(macOS)
            // Color emoji from Apple Color Emoji's sbix bitmaps, drawn as images in the atlas.
            let smile = font.glyphWithFallback(for: "😀")
            #expect(smile.fallback > 0)
            let emojiFont = font.resolve(smile.fallback)
            #expect(emojiFont.hasColorBitmap(smile.glyph))
            let atlas = GlyphAtlas()
            let info = try #require(atlas.info(for: smile.glyph, in: emojiFont))
            #expect(info.isColor && info.extent.x > 0.5 && info.extent.x < 2)
            #endif
        }
    }

    // MARK: The HUD's chat box

    /// The MMO HUD on a game UI layer with real input frames (keys, text, IME), the world's own
    /// social hub, Doug and his party logged in.
    @MainActor final class HUDRig {
        let showcase = MMOHUDShowcase(mobs: 2)
        let ui = UIContext.gameUI()
        let input = Input()
        let layer: GameUILayer
        let view: UIBuildView
        let hud: GameplayHUD
        var world: World { showcase.world }
        var box: HUDChatBox { view.widget("chat") as! HUDChatBox }

        init() {
            layer = showcase.world.addGameUI(assets: { nil }, in: ui.root)
            layer.automaticGameplayHUD = false
            layer.input = input
            ui.setViewport(size: Vec2(1280, 720), scale: 1)
            view = layer.show(UIBuild.mmoHud)
            hud = GameplayHUD(world: showcase.world)
            hud.camera = showcase.camera
            layer.gameplayHUD = hud
            _ = showcase.world.social.startLocalHub()
            for entity in showcase.party { _ = showcase.world.social.login(entity) }
            showcase.engage()
            frame()
        }

        /// One frame: `keys` held, `text` committed, `composition` marked, `textKeys` pressed while typing.
        func frame(_ keys: [Key] = [], text: String? = nil, composition: String? = nil, textKeys: [Key] = [], shift: Bool = false) {
            input.beginFrame()
            for key in Key.allCases { input.setKey(key, down: keys.contains(key) || (shift && key == .leftShift)) }
            if let composition { input.setComposition(composition, selectedUTF16: composition.utf16.count..<composition.utf16.count) }
            if let text { input.commitText(text) }
            for key in textKeys { input.textKeyEvent(key, modifiers: [], isRepeat: false) }
            input.endEvents()
            showcase.world.update(dt: 1.0 / 60)  // the layer (a world system) updates the keybinds and the HUD
            ui.update(input: input, dt: 1.0 / 60, viewportSize: Vec2(1280, 720), scale: 1)
            draw(ui)
        }
    }

    @Test func theChatBoxSendsLinkedLinesWithIMEAndKeepsGameKeysWhileTyping() throws {
        let rig = HUDRig()
        let box = rig.box
        #expect(!box.isEditing && box.tabs.map(\.title) == ["General", "Combat Log", "Whispers"])
        // Enter (the chatOpen keybind) opens the edit box with focus; the game's keys stop.
        rig.frame([.enter])
        #expect(box.isEditing && box.field.isFocused)
        rig.frame()
        #expect(rig.input.isTextInputActive, "the field owns text input")
        rig.frame([.w])
        #expect(!rig.layer.keybinds.isDown("moveForward"), "W types instead of moving")
        // Typing, a shift-clicked axe from the bags, then an IME composition (marked text) and its commit.
        rig.frame(text: "Selling ")
        let bags = try #require(rig.hud.openWindow("bags"))
        rig.frame()
        let grid = try #require(bags.widget("bagGrid") as? HUDItemGrid)
        let axeIndex = try #require(rig.hud.values["bags"]?.arrayItems?.firstIndex { $0.text("item") == "greatAxe" })
        grid.send(UIBuildHUD.use, cell: grid.cellForPin(axeIndex), extra: ["shift": .bool(true)])
        #expect(box.field.text == "Selling [Great Axe of the Ogre]" && box.pendingLinks.count == 1)
        rig.frame(text: " for ")
        rig.frame(composition: "きん")
        #expect(rig.ui.composition?.text == "きん", "marked text reaches the focused field")
        rig.frame(text: "金")
        #expect(box.field.text == "Selling [Great Axe of the Ogre] for 金")
        // Enter sends on the sticky channel (say); the server resolved the link from its instance.
        rig.frame(textKeys: [.enter])
        #expect(!box.isEditing)
        let line = try #require(rig.world.social.chatLog["ilsa"]?.last)
        #expect(line.sender == "Doug" && line.text == "Selling [Great Axe of the Ogre] for 金")
        #expect(line.links.first?.itemPayload?.instance != 0 && line.links.first?.itemPayload?.quality == "epic")
        rig.frame()
        // The line in the box: colored spans, the link with the axe's tooltip (compared to the sword).
        let row = try #require(rig.hud.values["chat"]?.arrayItems?.last)
        let tip = HUDTooltipLine.lines(row["links"]?.arrayItems?.first?["tooltip"])
        #expect(tip.first?.text == "Great Axe of the Ogre" && tip.first?.color == "#A335EE")
        #expect(tip.contains { $0.text.hasPrefix("Compared to equipped") })
        rig.frame()
        let hit = try #require(box.hitLinks.first { $0.link.text("kind") == "item" })
        rig.input.mousePosition = hit.rects[0].center
        rig.frame()
        rig.frame()
        #expect(rig.view.shownTooltip.first?.text == "Great Axe of the Ogre", "hovering the link shows the item's tooltip")
        let runs = HUDChatBox.runs(row, combat: false, timestamps: false)
        #expect(runs.map(\.text) == ["Doug", " says: ", "Selling ", "[Great Axe of the Ogre]", " for 金"])
        #expect(runs[3].color == "#A335EE" && runs[0].link?.text("kind") == "player")

        // "/" opens with a slash; "/p " switches the channel as it is typed; Esc closes.
        rig.input.mousePosition = Vec2(-100, -100)
        rig.frame([.slash])
        #expect(box.isEditing && box.field.text == "/")
        rig.frame(text: "p ")
        #expect(box.chatInput.sticky == ChatTarget(.party) && box.field.text == "")
        rig.frame(textKeys: [.escape])
        #expect(!box.isEditing)
        rig.frame()
        // Up recalls the last line; /help shows locally; a refusal (not in a party) shows as a line.
        rig.frame([.enter])
        rig.frame(textKeys: [.up])
        #expect(box.field.text == "Selling [Great Axe of the Ogre] for 金")
        box.field.setText("/help")
        rig.frame(textKeys: [.enter])
        rig.frame()
        #expect(box.shownLines().last?.line.text("text").contains("Chat commands") == true)
        rig.frame([.enter])
        rig.frame(text: "pull now")
        rig.frame(textKeys: [.enter])
        rig.frame()
        #expect(box.shownLines().last?.line.text("text") == "You aren't in a group.", "the party line was refused")

        // A whisper from Ilsa: R replies to her; Tab completes names.
        rig.world.social.chat(.whisper, "you there?", from: "ilsa", to: "Doug")
        rig.frame()
        rig.frame()
        rig.frame([.r])
        #expect(box.isEditing && box.chatInput.sticky == ChatTarget(.whisper, "Ilsa"))
        rig.frame(text: "yes, ask il")
        rig.frame(textKeys: [.tab])
        #expect(box.field.text == "yes, ask Ilsa")
        rig.frame(textKeys: [.enter])
        #expect(rig.world.social.chatLog["ilsa"]?.last?.text == "yes, ask Ilsa")
        rig.frame()
        // Tabs: Whispers shows only whispers, Combat Log the colored combat log.
        box.selectTab(2)
        rig.frame()
        #expect(box.shownLines().allSatisfy { $0.line.text("channel") == "whisper" || $0.line["local"] != nil })
        box.selectTab(1)
        rig.frame()
        let combat = box.shownLines().filter { $0.combat }
        #expect(!combat.isEmpty && combat.contains { $0.line["spans"]?.arrayItems?.contains { $0["link"]?.text("kind") == "ability" } == true }, "abilities are links")
        #expect(box.drawnLines > 0 && box.drawnLines <= box.visibleLineCount)

        // The client-side profanity filter is off by default; turned on, it masks the box's lines.
        rig.world.social.chat(.say, "darn ogres", from: "ilsa")
        rig.frame()
        #expect(rig.hud.values["chat"]?.arrayItems?.last?.text("text") == "darn ogres")
        rig.hud.profanityFilter = ChatProfanityFilter(words: ["darn"])
        rig.frame()
        #expect(rig.hud.values["chat"]?.arrayItems?.last?.text("text") == "**** ogres")

        // A name's menu: Invite asks the server.
        box.selectTab(0)
        rig.frame()
        let name = try #require(box.hitLinks.last { $0.link.text("kind") == "player" && $0.link.text("id") == "Ilsa" })
        rig.ui.pointerMoved(to: name.rects[0].center)
        rig.ui.pointerButton(.right, down: true)
        rig.ui.pointerButton(.right, down: false)
        draw(rig.ui)
        rig.ui.pointerMoved(to: name.rects[0].center)
        draw(rig.ui)
        let groupsBefore = rig.world.social.groupInvites["ilsa"]
        #expect(groupsBefore == nil)
        // The menu's items: Whisper, Invite, … (Invite is the second).
        let invite = try #require(box.menuItemCenter(1))
        rig.ui.pointerMoved(to: invite)
        rig.ui.pointerButton(.left, down: true)
        rig.ui.pointerButton(.left, down: false)
        #expect(rig.world.social.groupInvites["ilsa"]?.from == "Doug")
    }

    @Test func aLinkCrossesTheNetworkServerValidatedAndHoverable() throws {
        let s = SocialNetTests.Session(latency: 0.03)
        let zone = SocialNetTests.Zone(network: s.network, node: "zone", bus: nil, store: MemoryGameStore(), clock: s.clock, relevance: 50)
        s.zones = [zone]
        let axe = ItemDefinition(id: "greatAxe", name: "Great Axe of the Ogre", quality: .epic, slot: .twoHand,
                                 stats: [ItemStat("strength", 18)], durability: 100)
        zone.world.items.register(axe)
        let doug = zone.add("Doug", at: 0, network: s.network, salt: 1, clock: s.clock)
        let ilsa = zone.add("Ilsa", at: 5, network: s.network, salt: 2, clock: s.clock)
        doug.world.items.register(axe)
        ilsa.world.items.register(axe)
        #expect(s.run(until: { [doug, ilsa].allSatisfy { !$0.social.owner.isEmpty } }))
        _ = zone.world.grantItems([ItemGrant("greatAxe")], to: zone.players[0])
        #expect(s.run(until: { doug.gameplay.inventory?.inventory?.count(of: "greatAxe") == 1 }))
        let mine = try #require(doug.gameplay.inventory?.inventory?.allItems.first { $0.item.item == "greatAxe" }?.item)

        // Doug links his axe (as a shift-click from his bags does).
        let link = ChatLink.item(id: "greatAxe", name: "Great Axe of the Ogre", quality: "epic", instance: mine.id)
        #expect(s.reply(doug, doug.social.say("WTS [Great Axe of the Ogre]", links: [link]))?.accepted == true)
        #expect(s.run(until: { ilsa.social.chat.last?.links.count == 1 }))
        let got = try #require(ilsa.social.chat.last)
        let payload = try #require(got.links.first?.itemPayload)
        #expect(payload.instance == mine.id && payload.name == "Great Axe of the Ogre" && payload.quality == "epic" && payload.durability == 100)

        // Ilsa's chat box: the link is hoverable, with the tooltip built from her client's item table.
        let ui = UIContext.gameUI()
        let view = UIBuildView(UIBuild(widgets: [UIBuildWidget(id: "chat", type: .chatBox, anchor: .bottomLeft, width: 440, height: 200,
                                                               event: "chat", bind: "chat")]))
        ui.root.addChild(view)
        ui.setViewport(size: Vec2(1280, 720), scale: 1)
        let hud = GameplayHUD(world: ilsa.world, client: ilsa.gameplay)
        hud.attach(view)
        hud.update(dt: 1.0 / 60)
        draw(ui)
        let box = try #require(view.widget("chat") as? HUDChatBox)
        let hit = try #require(box.hitLinks.first { $0.link.text("kind") == "item" })
        ui.pointerMoved(to: hit.rects[0].center)
        draw(ui)
        #expect(view.shownTooltip.first?.text == "Great Axe of the Ogre" && view.shownTooltip.first?.color == "#A335EE")
        #expect(view.shownTooltip.contains { $0.text == "+18 Strength" })

        // A spoof: a made-up name and stats on the axe definition, and an instance Doug doesn't own.
        var fake = ChatLink.item(id: "greatAxe", name: "Axe of Godslaying", quality: "legendary")
        fake.data = ChatItemLink(item: "greatAxe", name: "Axe of Godslaying", quality: "legendary", durability: 9999,
                                 properties: ["strength": "+500"]).json
        #expect(s.reply(doug, doug.social.say("behold [Axe of Godslaying]", links: [fake]))?.accepted == true)
        #expect(s.run(until: { ilsa.social.chat.last?.text.hasPrefix("behold") == true }))
        let rewritten = try #require(ilsa.social.chat.last)
        #expect(rewritten.text == "behold [Great Axe of the Ogre]", "the server's name, not the client's")
        #expect(rewritten.links.first?.itemPayload?.quality == "epic" && rewritten.links.first?.itemPayload?.properties.isEmpty == true)
        let stolen = ChatLink.item(id: "greatAxe", name: "Great Axe of the Ogre", quality: "epic", instance: mine.id &+ 999)
        #expect(s.reply(doug, doug.social.say("mine now [Great Axe of the Ogre]", links: [stolen]))?.accepted == true)
        #expect(s.run(until: { ilsa.social.chat.last?.text.hasPrefix("mine now") == true }))
        #expect(ilsa.social.chat.last?.links.isEmpty == true, "an instance Doug doesn't own is stripped")
        #expect(zone.world.social.stats.linksDropped == 1)
    }
}
