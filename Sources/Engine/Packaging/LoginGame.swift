#if os(WASI)
import WASIFoundation
import JavaScriptKit
#else
import Foundation
#endif
import EngineCore
import EngineNet
import EngineUI
import EngineViewport
import EngineKit
import EngineGameUI

// The login, character select and character create screens (ACRO_NEEDS 15, docs/Accounts.md
// "Client"), built with the UI kit and the game theme, in front of a networked game: when the
// player picks a character, the account service's connect token and server address go to
// `makeGame` (NetPlayerGame in exported players and web builds, GameRunner's client), which then
// runs in this game's place. Exported players: `--login https://login.example.com`; web builds:
// `?login=https://login.example.com`; GameRunner: `--login <url>`.
//
// The refresh token is remembered per device (`AcroLoginSessionStore` in the game's user data
// folder; IndexedDB in a browser), so the next start goes straight to character select. Keyboard:
// Tab between fields, Enter submits; with no characters, the create screen opens.
//
// In a browser the screen's state is on `acro.login` (JSON: screen, status, email, characters)
// for pages and tests.

@MainActor
public final class AcroLoginGame: Game {
    public let login: AcroLoginClient
    /// Makes the game to play once a character is selected (its token and servers are in the selection).
    public var makeGame: (AcroSelection) throws -> any Game
    /// The game's name over the login form.
    public var title: String
    /// Races and classes offered on the create screen (the service may restrict them further).
    /// With the character creator (the default) the races are its races: the built-in ones and
    /// the `.race` files in `assets`.
    public var races = ["Human", "Elf", "Dwarf", "Orc"]
    /// The create screen shows the character creator: a 3D preview with race, body type and
    /// preset pickers, sliders, colors and parts; the appearance is saved with the character.
    public var showsCharacterCreator = true
    /// The game's assets (its `.race` files); nil: the built-in races.
    public var assets: AssetDatabase?
    /// The creator while the create screen is open.
    public private(set) var creator: CharacterCreator?
    private var sceneRenderer: SceneRenderer?
    private var backdrop: VStack!
    public var classes = ["Warrior", "Mage", "Ranger", "Priest"]
    /// The game that runs after selection.
    public private(set) var game: (any Game)?
    public private(set) var screen = "login"
    public private(set) var status = ""
    public private(set) var characters: [AcroCharacter] = []
    public private(set) var realms: [AcroRealm] = []

    public let ui = UIContext.gameUI()
    private weak var engine: Engine?
    private var panel: VStack!
    private var statusLabel: Label!
    private var busy = false

    public init(login: AcroLoginClient, title: String, makeGame: @escaping (AcroSelection) throws -> any Game) {
        self.login = login
        self.title = title
        self.makeGame = makeGame
    }

    public func setup(engine: Engine) throws {
        self.engine = engine
        backdrop = VStack(spacing: 0, alignment: .center, name: "login.backdrop")
        backdrop.justify = .center
        backdrop.style.position = .absolute(.fill())
        backdrop.background = ui.theme.fieldBackground
        panel = VStack(spacing: 12, alignment: .stretch, padding: EdgeInsets(28), name: "login.panel")
        panel.background = ui.theme.panelBackground
        panel.borderColor = ui.theme.panelBorder
        panel.cornerRadius = 12
        panel.style.width = 480
        statusLabel = Label("", role: .secondary, name: "login.status")
        statusLabel.wraps = true
        backdrop.addChild(panel)
        ui.root.addChild(backdrop)
        if let remembered = login.remembered {
            showBusy("Logging in as \(remembered.email)…")
            login.refresh { [weak self] result in
                switch result {
                case .success: self?.loadCharacters()
                case .failure(let error): self?.showLogin(email: remembered.email, message: Self.message(error))
                }
            }
        } else {
            showLogin()
        }
    }

    public func update(engine: Engine, dt: Float) {
        if let game {
            game.update(engine: engine, dt: dt)
            return
        }
        login.poll()
        ui.update(engine: engine, dt: dt)
        if screen == "create", let creator {
            creator.update(input: engine.input, dt: dt, aspect: engine.aspectRatio, pointerFree: !ui.wantsPointer)
        }
    }

    public func renderOffscreen(engine: Engine, frame: Frame) {
        if let game {
            game.renderOffscreen(engine: engine, frame: frame)
        } else {
            if screen == "create", let creator { creator.renderOffscreen(engine: engine, frame: frame) }
            ui.draw(into: engine.ui)
        }
    }

    public func render(engine: Engine, pass: RenderPass) {
        if let game { return game.render(engine: engine, pass: pass) }
        if screen == "create", let creator { creator.draw(pass) }
    }

    // MARK: Screens

    private func setPanel(_ screen: String, _ children: [Widget], focus: Widget? = nil) {
        self.screen = screen
        // The create screen with the creator: the panel on the left, the preview behind it.
        let besidePreview = screen == "create" && creator != nil
        panel.style.position = besidePreview ? .absolute(Anchors(left: 24, top: 24, bottom: 24)) : .flow
        panel.style.width = besidePreview ? 430 : 480
        backdrop.background = besidePreview ? nil : ui.theme.fieldBackground
        panel.removeAllChildren()
        panel.addChildren([Label(title, role: .heading, name: "login.title")] + children + [statusLabel])
        ui.focus(focus)
        publish()
    }

    private func setStatus(_ text: String, error: Bool = false) {
        status = text
        statusLabel.text = text
        statusLabel.color = error ? ui.theme.errorTextColor : nil
        publish()
    }

    private func showBusy(_ text: String) {
        setPanel("busy", [])
        setStatus(text)
    }

    public func showLogin(email: String = "", message: String = "") {
        let emailField = TextField(text: email, placeholder: "Email", name: "login.email")
        let password = TextField(placeholder: "Password", name: "login.password")
        password.isSecure = true
        let submit = { [unowned self, unowned emailField, unowned password] (register: Bool) in
            guard !busy else { return }
            let (address, secret) = (emailField.text, password.text)
            guard !address.isEmpty, !secret.isEmpty else { return setStatus("Enter your email and password.", error: true) }
            busy = true
            setStatus(register ? "Creating your account…" : "Logging in…")
            let done: @MainActor (Result<AcroSession, AcroLoginError>) -> Void = { [weak self] result in
                guard let self else { return }
                busy = false
                switch result {
                case .success: loadCharacters()
                case .failure(let error): setStatus(Self.message(error), error: true)
                }
            }
            if register { login.register(email: address, password: secret, completion: done) } else { login.login(email: address, password: secret, completion: done) }
        }
        emailField.onSubmit = { [unowned self, unowned password] _ in ui.focus(password) }
        password.onSubmit = { _ in submit(false) }
        let buttons = HStack(spacing: 8, [Button("Log in", role: .primary, name: "login.submit") { submit(false) },
                                          Button("Create account", name: "login.register") { submit(true) }])
        setPanel("login", [Label("Log in or create an account.", role: .secondary), emailField, password, buttons],
                 focus: email.isEmpty ? emailField : password)
        setStatus(message, error: !message.isEmpty)
    }

    private func loadCharacters() {
        showBusy("Loading your characters…")
        login.realms { [weak self] result in
            guard let self else { return }
            if case .success(let realms) = result { self.realms = realms }
            login.characters { [weak self] result in
                guard let self else { return }
                switch result {
                case .success(let characters):
                    self.characters = characters
                    if characters.isEmpty { showCreate() } else { showCharacters() }
                case .failure(let error):
                    if error.code == "email_unverified" { showVerify(message: Self.message(error)) } else { showLogin(message: Self.message(error)) }
                }
            }
        }
    }

    private func showCharacters(message: String = "") {
        var rows: [Widget] = []
        var first: Widget?
        for character in characters {
            let realm = realms.first { $0.id == character.realmID }
            let play = Button("Play", role: .primary, name: "login.play.\(character.id)") { [unowned self] in select(character) }
            let delete = Button("Delete", name: "login.delete.\(character.id)") { [unowned self] in confirmDelete(character) }
            let info = VStack(spacing: 2, [Label(character.name, name: "login.character.\(character.id)"),
                                           Label("\(character.race) \(character.characterClass) · \(character.realm)"
                                                 + (realm.map { " (\($0.status), \($0.load))" } ?? ""), role: .caption)])
            info.style.grow = 1
            info.style.shrink = 1
            info.style.width = 0
            rows.append(HStack(spacing: 8, [info, play, delete]))
            if first == nil { first = play }
        }
        let footer = HStack(spacing: 8, [Button("New character", name: "login.new") { [unowned self] in showCreate() },
                                         Button("Log out", name: "login.logout") { [unowned self] in logOut() }])
        setPanel("characters", [Label("Choose a character (\(login.session?.email ?? "")).", role: .secondary)] + rows + [Separator(), footer], focus: first)
        setStatus(message, error: !message.isEmpty)
    }

    /// Opens the create screen for `realms` without logging in (screenshots and tests of the
    /// screen; creating still needs a session).
    public func previewCreateScreen(realms: [AcroRealm]) {
        self.realms = realms
        showCreate()
    }

    private func showCreate(message: String = "") {
        if showsCharacterCreator, creator == nil, let engine {
            if sceneRenderer == nil { sceneRenderer = try? SceneRenderer(engine: engine) }
            creator = CharacterCreator(renderer: sceneRenderer, assets: assets)
        }
        let open = realms.filter { $0.status != "closed" }
        let name = TextField(placeholder: "Name", name: "login.create.name")
        name.maxLength = 16
        let realm = Dropdown(options: open.isEmpty ? ["(no realms)"] : open.map { "\($0.name) (\($0.status), \($0.load))" }, name: "login.create.realm")
        let race = Dropdown(options: creator.map { c in c.races.ids.map { c.races[$0]?.name ?? $0 } } ?? races, name: "login.create.race")
        let characterClass = Dropdown(options: classes, name: "login.create.class")
        let create = { [unowned self, unowned name, unowned realm, unowned race, unowned characterClass] in
            guard !busy, open.indices.contains(realm.selectedIndex) else { return }
            busy = true
            setStatus("Creating \(name.text)…")
            var new = AcroNewCharacter(realmID: open[realm.selectedIndex].id, name: name.text, race: race.selectedOption?.lowercased() ?? "",
                                       characterClass: characterClass.selectedOption?.lowercased() ?? "")
            if let creator {
                // The appearance from the creator (its race picker is the race).
                new.race = creator.appearance.race
                new.appearance = creator.appearanceJSON
            }
            login.createCharacter(new) { [weak self] result in
                guard let self else { return }
                busy = false
                switch result {
                case .success(let character):
                    characters.append(character)
                    showCharacters()
                case .failure(let error): setStatus(Self.message(error), error: true)
                }
            }
        }
        name.onSubmit = { _ in create() }
        func row(_ label: String, _ control: Widget) -> Widget {
            let title = Label(label, role: .secondary)
            title.style.width = 70
            control.style.grow = 1
            return HStack(spacing: 8, [title, control])
        }
        var buttons: [Widget] = [Button("Create", role: .primary, name: "login.create.submit") { create() }]
        if !characters.isEmpty { buttons.append(Button("Back", name: "login.create.back") { [unowned self] in showCharacters() }) }
        else { buttons.append(Button("Log out", name: "login.logout") { [unowned self] in logOut() }) }
        var rows: [Widget] = [Label("Make a character.", role: .secondary), row("Name", name), row("Realm", realm)]
        if let creator {
            creator.panel.style.grow = 1
            creator.panel.style.shrink = 1
            rows += [row("Class", characterClass), creator.panel]
        } else {
            rows += [row("Race", race), row("Class", characterClass)]
        }
        setPanel("create", rows + [HStack(spacing: 8, buttons)], focus: name)
        setStatus(message, error: !message.isEmpty)
    }

    private func showVerify(message: String) {
        let code = TextField(placeholder: "Code from the email", name: "login.verify.code")
        let submit = { [unowned self, unowned code] in
            guard !busy, let email = login.session?.email else { return }
            busy = true
            login.verify(email: email, code: code.text) { [weak self] result in
                guard let self else { return }
                busy = false
                switch result {
                case .success: loadCharacters()
                case .failure(let error): setStatus(Self.message(error), error: true)
                }
            }
        }
        code.onSubmit = { _ in submit() }
        setPanel("verify", [Label("Check your email for a code.", role: .secondary), code,
                            HStack(spacing: 8, [Button("Verify", role: .primary, name: "login.verify.submit") { submit() },
                                                Button("Log out", name: "login.logout") { [unowned self] in logOut() }])], focus: code)
        setStatus(message, error: true)
    }

    private func confirmDelete(_ character: AcroCharacter) {
        let confirm = Button("Delete \(character.name)", role: .primary, name: "login.delete.confirm") { [unowned self] in
            guard !busy else { return }
            busy = true
            login.deleteCharacter(id: character.id) { [weak self] result in
                guard let self else { return }
                busy = false
                switch result {
                case .success:
                    characters.removeAll { $0.id == character.id }
                    if characters.isEmpty { showCreate() } else { showCharacters(message: "\(character.name) was deleted.") }
                case .failure(let error): showCharacters(message: Self.message(error))
                }
            }
        }
        let cancel = Button("Keep", name: "login.delete.cancel") { [unowned self] in showCharacters() }
        setPanel("delete", [Label("Delete \(character.name) for good? Their items and progress go too.", role: .secondary), HStack(spacing: 8, [confirm, cancel])],
                 focus: cancel)
    }

    private func logOut() {
        login.logout { [weak self] _ in
            self?.characters = []
            self?.showLogin()
        }
    }

    /// Selects `character` and starts the game with its connect token.
    public func select(_ character: AcroCharacter) {
        guard !busy else { return }
        busy = true
        setStatus("Entering \(character.realm) as \(character.name)…")
        login.select(characterID: character.id) { [weak self] result in
            guard let self else { return }
            busy = false
            switch result {
            case .success(let selection):
                do {
                    let next = try makeGame(selection)
                    if let engine { try next.setup(engine: engine) }
                    game = next
                    screen = "playing"
                    ui.focus(nil)
                    publish()
                } catch {
                    showCharacters(message: "Can't start the game: \(error)")
                }
            case .failure(let error): showCharacters(message: Self.message(error))
            }
        }
    }

    static func message(_ error: AcroLoginError) -> String {
        if case .service(_, let code, let message, let retry) = error, code == "rate_limited" || code == "locked", let retry {
            return message.isEmpty ? "Try again in \(retry) seconds." : message
        }
        return error.description
    }

    /// `acro.login` in a browser: `{ screen, status, email, characters: [{ id, name, realm }] }`.
    private func publish() {
        #if os(WASI)
        func quoted(_ s: String) -> String {
            "\"" + s.replacingOccurrences(of: "\\", with: "\\\\").replacingOccurrences(of: "\"", with: "\\\"") + "\""
        }
        let list = characters.map { "{\"id\":\($0.id),\"name\":\(quoted($0.name)),\"realm\":\(quoted($0.realm))}" }.joined(separator: ",")
        let json = "{\"screen\":\(quoted(screen)),\"status\":\(quoted(status)),\"email\":\(quoted(login.session?.email ?? "")),\"characters\":[\(list)]}"
        if let acro = JSObject.global.acro.object { acro.login = .string(json) }
        #endif
    }
}

#if !os(WASI)
extension AcroLoginClient {
    /// Runs a completion-style call to the end on this thread, delivering through `poll` (a
    /// command-line tool's synchronous code; never on a game's frame).
    public func wait<T>(timeout: Double = 30, _ start: (@escaping @MainActor (Result<T, AcroLoginError>) -> Void) -> Void) throws -> T {
        var outcome: Result<T, AcroLoginError>?
        start { outcome = $0 }
        let deadline = Date().addingTimeInterval(timeout)
        while outcome == nil {
            poll()
            if outcome != nil { break }
            guard Date() < deadline else { throw AcroLoginError.network("timed out") }
            Thread.sleep(forTimeInterval: 0.005)
        }
        return try outcome!.get()
    }

    /// Logs in (or registers, `register`), finds the character named `character` (making it with
    /// `race` / `characterClass` on the first realm when missing) and selects it: what a headless
    /// client or a bot does instead of the screens. Credentials from the caller, never logged.
    public func loginAndSelect(email: String, password: String, register: Bool = false, character name: String,
                               race: String = "human", characterClass: String = "warrior") throws -> AcroSelection {
        let resumed = session != nil || (remembered != nil && (try? wait({ self.refresh(completion: $0) })) != nil)
        if resumed {
            // The remembered session on this device.
        } else if register {
            do {
                _ = try wait { self.register(email: email, password: password, completion: $0) }
            } catch let error as AcroLoginError where error.code == "email_taken" {
                _ = try wait { self.login(email: email, password: password, completion: $0) }
            }
        } else {
            _ = try wait { self.login(email: email, password: password, completion: $0) }
        }
        let characters: [AcroCharacter] = try wait { self.characters(completion: $0) }
        let found: AcroCharacter
        if let existing = characters.first(where: { $0.name.lowercased() == name.lowercased() }) {
            found = existing
        } else {
            let realms: [AcroRealm] = try wait { self.realms(completion: $0) }
            guard let realm = realms.first(where: { $0.status != "closed" }) else { throw AcroLoginError.badRequest("the login service has no open realm") }
            found = try wait { self.createCharacter(AcroNewCharacter(realmID: realm.id, name: name, race: race, characterClass: characterClass), completion: $0) }
        }
        return try wait { self.select(characterID: found.id, completion: $0) }
    }
}
#endif
