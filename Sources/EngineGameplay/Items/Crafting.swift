#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// Crafting (Roadmap 5B): recipes turn input items (and money or other currencies) into output
// items, take a time per craft and may need a crafting station of a kind nearby. Recipes come
// from recipe tables (a `.table` with `inputs` and `outputs` columns, EngineAssets/Assets/
// RecipeTable.swift) named by `Inventory.recipes` or a station's `CraftingStation.recipes`, or
// from code (`world.crafting.register`). The server runs crafting: `startCrafting` checks the
// recipe and queues a job; the "items" system advances it and each finished craft is one atomic,
// stored inventory edit (inputs out, outputs in), checked again then, so materials sold or moved
// meanwhile fail the craft instead of duplicating anything. Clients ask through the inventory's
// net path (`InventoryOp.craft`, EngineNet/Net/InventoryNet.swift).

/// One recipe: what it takes, what it makes, how long, and where.
public struct CraftingRecipe: Codable, Equatable, Sendable {
    /// The row id: how requests and tools name it.
    public var id: String
    public var name: String
    public var description: String
    /// An image asset.
    public var icon: String
    /// A group for crafting windows ("Weapons", "Cooking").
    public var category: String
    /// Items taken per craft (from the bags; equipment isn't touched).
    public var inputs: [ItemGrant]
    /// Items given per craft.
    public var outputs: [ItemGrant]
    /// Seconds per craft (0: at once).
    public var time: Double
    /// The `CraftingStation.kind` needed in range (empty: anywhere).
    public var station: String
    /// Money taken per craft.
    public var money: Int
    /// Other currencies taken per craft, by name.
    public var currencies: [String: Int]
    /// The `level` stat needed.
    public var level: Int
    /// A stat formula condition (`blacksmithing >= 20`); empty: none.
    public var requires: String

    public init(id: String, name: String = "", description: String = "", icon: String = "", category: String = "", inputs: [ItemGrant] = [],
                outputs: [ItemGrant] = [], time: Double = 0, station: String = "", money: Int = 0, currencies: [String: Int] = [:], level: Int = 0,
                requires: String = "") {
        self.id = id
        self.name = name
        self.description = description
        self.icon = icon
        self.category = category
        self.inputs = inputs
        self.outputs = outputs
        self.time = time
        self.station = station
        self.money = money
        self.currencies = currencies
        self.level = level
        self.requires = requires
    }

    private enum CodingKeys: String, CodingKey { case id, name, description, icon, category, inputs, outputs, time, station, money, currencies, level, requires }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(id: try c.value(.id, ""), name: try c.value(.name, ""), description: try c.value(.description, ""), icon: try c.value(.icon, ""),
                  category: try c.value(.category, ""), inputs: try c.value(.inputs, []), outputs: try c.value(.outputs, []),
                  time: try c.value(.time, 0), station: try c.value(.station, ""), money: try c.value(.money, 0),
                  currencies: try c.value(.currencies, [:]), level: try c.value(.level, 0), requires: try c.value(.requires, ""))
    }

    /// The name shown to players (the first output's id, else the recipe id, when it has none).
    public var displayName: String { name.isEmpty ? id : name }

    /// Problems with the recipe alone; `known` checks item ids (an item table).
    public func problems(known: ((String) -> Bool)? = nil) -> [String] {
        var out: [String] = []
        if outputs.isEmpty { out.append("it makes nothing (no outputs)") }
        if inputs.isEmpty, money == 0, currencies.isEmpty { out.append("it costs nothing (no inputs, money or currencies)") }
        for grant in inputs + outputs where grant.item.isEmpty || grant.count < 1 {
            out.append("'\(grant.item)' ×\(grant.count): an item needs an id and a count of at least 1")
        }
        if Set(inputs.map(\.item)).intersection(outputs.map(\.item)).count > 0 { out.append("an item is both an input and an output") }
        if time < 0 || !time.isFinite { out.append("time \(time) is negative") }
        if money < 0 { out.append("money is negative") }
        for (name, amount) in currencies.sorted(by: { $0.key < $1.key }) where amount < 1 || name.isEmpty || name == Inventory.moneyCurrency {
            out.append("currency '\(name)' \(amount): a currency needs a name other than money and an amount of at least 1")
        }
        if level < 0 { out.append("level is negative") }
        if !requires.isEmpty {
            do { _ = try StatFormula(requires) } catch { out.append("requires: \(error)") }
        }
        if let known {
            for grant in inputs + outputs where !grant.item.isEmpty && !known(grant.item) { out.append("no item '\(grant.item)' in the item table") }
        }
        return out
    }

    /// Parses an item list: `ironBar x2, leatherStrip, coal ×3` (or `ironBar 2`); `,` or `;`
    /// between entries. Entries that don't parse are reported and skipped.
    public static func parseItems(_ text: String) -> (items: [ItemGrant], problems: [String]) {
        var items: [ItemGrant] = [], problems: [String] = []
        for raw in text.split(whereSeparator: { $0 == "," || $0 == ";" || $0 == "\n" }) {
            let entry = raw.trimmingCharacters(in: .whitespaces)
            if entry.isEmpty { continue }
            let words = entry.split(separator: " ", omittingEmptySubsequences: true).map(String.init)
            var count = 1
            var nameWords = words
            if words.count >= 2, let last = words.last {
                var number = Substring(last)
                if number.hasPrefix("x") || number.hasPrefix("×") || number.hasPrefix("*") { number = number.dropFirst() }
                if let n = Int(number) {
                    count = n
                    nameWords.removeLast()
                }
            } else if let only = words.first, only.contains("×") || only.contains("*") {
                let parts = only.split(whereSeparator: { $0 == "×" || $0 == "*" }).map(String.init)
                if parts.count == 2, let n = Int(parts[1]) {
                    count = n
                    nameWords = [parts[0]]
                }
            }
            let name = nameWords.joined(separator: " ")
            guard nameWords.count == 1, count >= 1, name.first?.isLetter == true || name.first == "_" else {
                problems.append("'\(entry)' isn't an item and a count (ironBar x2, leatherStrip)")
                continue
            }
            items.append(ItemGrant(name, count: count))
        }
        return (items, problems)
    }

    /// The text form `parseItems` reads.
    public static func itemsText(_ items: [ItemGrant]) -> String {
        items.map { $0.count == 1 ? $0.item : "\($0.item) x\($0.count)" }.joined(separator: ", ")
    }

    /// Parses currencies: `honor 10, arenaTokens 2`.
    public static func parseCurrencies(_ text: String) -> (currencies: [String: Int], problems: [String]) {
        let parsed = parseItems(text)
        var out: [String: Int] = [:]
        for grant in parsed.items { out[grant.item, default: 0] += grant.count }
        return (out, parsed.problems)
    }
}

/// A set of recipes by id, in table order.
public struct RecipeCatalog: Equatable, Sendable {
    public var recipes: [CraftingRecipe]
    /// Problems found reading it.
    public var problems: [String]

    public init(_ recipes: [CraftingRecipe] = [], problems: [String] = []) {
        var seen = Set<String>()
        self.recipes = recipes.filter { seen.insert($0.id).inserted }
        self.problems = problems
    }

    public subscript(id: String) -> CraftingRecipe? { recipes.first { $0.id == id } }
}

/// A place to craft at: an anvil, a forge, a cooking fire. Recipes whose `station` is this
/// `kind` need one within `range` meters. With `recipes`, it also offers that recipe table's
/// recipes to anyone using it (on top of the character's own `Inventory.recipes`).
public struct CraftingStation: Component, Equatable, Sendable {
    public static let componentName = "CraftingStation"
    public static var fieldHints: [String: FieldHints] {
        ["kind": FieldHints(tooltip: "What kind of station it is (anvil, forge, cookingFire): recipes name it in their `station`"),
         "range": FieldHints(range: 0...50, step: 0.5, tooltip: "Meters from which a character may craft here (0: any distance)"),
         "recipes": FieldHints(tooltip: "A recipe table (.table) it offers to anyone using it (optional)")]
    }

    public var kind: String
    public var range: Float
    public var recipes: String

    public init(kind: String = "anvil", range: Float = 4, recipes: String = "") {
        self.kind = kind
        self.range = range
        self.recipes = recipes
    }

    private enum CodingKeys: String, CodingKey { case kind, range, recipes }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self), d = CraftingStation()
        self.init(kind: try c.value(.kind, d.kind), range: try c.value(.range, d.range), recipes: try c.value(.recipes, d.recipes))
    }
}

/// A character's crafting in progress: `left` crafts of `recipe` to go, the current one
/// `elapsed` of `time` seconds along.
public struct CraftingJob: Codable, Equatable, Sendable {
    public var recipe: String
    /// The station it crafts at (nil: none needed).
    public var station: Entity?
    /// Crafts left, the current one included.
    public var left: Int
    /// Crafts finished so far.
    public var done: Int
    /// Seconds into the current craft.
    public var elapsed: Double
    /// Seconds per craft.
    public var time: Double

    public init(recipe: String, station: Entity? = nil, left: Int, done: Int = 0, elapsed: Double = 0, time: Double) {
        self.recipe = recipe
        self.station = station
        self.left = left
        self.done = done
        self.elapsed = elapsed
        self.time = time
    }

    /// 0…1 through the current craft.
    public var progress: Double { time > 0 ? Swift.min(1, Swift.max(0, elapsed / time)) : 1 }
    /// Seconds until the current craft finishes.
    public var remaining: Double { Swift.max(0, time - elapsed) }
}

/// What happened to a craft (`World.crafting.events`; Visual Script "On Crafting Event").
public enum CraftingEventKind: String, Codable, CaseIterable, Sendable {
    case started, crafted, finished, failed, cancelled
}

public struct CraftingEvent: Equatable, Sendable {
    public var sequence: Int
    public var entity: Entity
    public var recipe: String
    public var kind: CraftingEventKind
    /// Crafts done in the job so far (crafted, finished) or asked for (started).
    public var count: Int
    /// Why it failed or was cancelled.
    public var failure: ItemFailure?
    public var message: String
}

/// Counters of what crafting did (`World.crafting.stats`).
public struct CraftingStats: Equatable, Sendable {
    public var started = 0
    public var crafted = 0
    public var failed = 0
    public var cancelled = 0
    /// Items crafting took and made, by item.
    public var consumed: [String: Int] = [:]
    public var made: [String: Int] = [:]
}

/// The world's recipes, crafting jobs and log (`World.crafting`).
@MainActor
public final class CraftingState {
    /// Reads a recipe table by path (EngineAssets sets it: `World.useItemTables(from:)`).
    public var recipeLoader: ((String) -> RecipeCatalog?)?
    var registered: [CraftingRecipe] = []
    /// Character → its crafting in progress.
    public internal(set) var jobs: [Entity: CraftingJob] = [:]
    public private(set) var events: [CraftingEvent] = []
    public var eventCapacity = 256
    public private(set) var lastSequence = 0
    public internal(set) var stats = CraftingStats()
    /// Crafts needing more than this many at once are refused.
    public var maxQuantity = 1000

    public init() {}

    /// Makes `recipe` known to everyone without a table (code, tests); it wins over tables.
    public func register(_ recipe: CraftingRecipe) {
        registered.removeAll { $0.id == recipe.id }
        registered.append(recipe)
    }

    public func unregisterAll() { registered.removeAll() }

    /// Events after `sequence` (oldest first).
    public func events(after sequence: Int) -> ArraySlice<CraftingEvent> {
        guard let first = events.firstIndex(where: { $0.sequence > sequence }) else { return [] }
        return events[first...]
    }

    func record(_ entity: Entity, _ recipe: String, _ kind: CraftingEventKind, count: Int, failure: ItemFailure? = nil, message: String = "") {
        lastSequence += 1
        events.append(CraftingEvent(sequence: lastSequence, entity: entity, recipe: recipe, kind: kind, count: count, failure: failure, message: message))
        if events.count > eventCapacity { events.removeFirst(events.count - eventCapacity) }
    }
}

@MainActor
enum CraftingAttachment {
    private struct Entry {
        weak var world: World?
        let state: CraftingState
    }

    private static var entries: [ObjectIdentifier: Entry] = [:]

    static func state(for world: World) -> CraftingState {
        let key = ObjectIdentifier(world)
        if let entry = entries[key], entry.world === world { return entry.state }
        entries = entries.filter { $0.value.world != nil }
        let state = CraftingState()
        entries[key] = Entry(world: world, state: state)
        return state
    }
}

extension World {
    /// The world's recipes, crafting jobs, events and counters.
    public var crafting: CraftingState { CraftingAttachment.state(for: self) }

    /// The recipes `entity` can use: registered ones, its `Inventory.recipes` table's, then
    /// `station`'s own table's (an id seen first wins).
    public func recipes(for entity: Entity, at station: Entity? = nil) -> [CraftingRecipe] {
        let state = crafting
        var all = state.registered
        var tables: [String] = []
        if let path = get(Inventory.self, for: entity)?.recipes, !path.isEmpty { tables.append(path) }
        if let station, let path = get(CraftingStation.self, for: station)?.recipes, !path.isEmpty { tables.append(path) }
        for path in tables { all += state.recipeLoader?(path)?.recipes ?? [] }
        return RecipeCatalog(all).recipes
    }

    /// The recipe `id` as `entity` sees it (see `recipes(for:at:)`).
    public func recipe(_ id: String, for entity: Entity, at station: Entity? = nil) -> CraftingRecipe? {
        recipes(for: entity, at: station).first { $0.id == id }
    }

    /// The station `entity` would craft `recipe` at: `station` when given (checked), else the
    /// nearest of its kind in range. Nil with no error when the recipe needs none.
    public func craftingStation(for recipe: CraftingRecipe, near entity: Entity, preferring station: Entity? = nil) -> Result<Entity?, ItemError> {
        guard !recipe.station.isEmpty else { return .success(nil) }
        let here = abilityPosition(entity)
        func fits(_ candidate: Entity) -> Bool {
            guard isAlive(candidate), let s = get(CraftingStation.self, for: candidate), s.kind == recipe.station,
                  isVisible(candidate, toPlayer: entity) else { return false }
            return s.range <= 0 || length(abilityPosition(candidate) - here) <= s.range
        }
        if let station {
            return fits(station) ? .success(station) : .failure(ItemError(.noStation, "needs a \(recipe.station) in reach"))
        }
        var candidates: [(Entity, Float)] = []
        query(CraftingStation.self) { candidate, s in
            if s.kind == recipe.station { candidates.append((candidate, length(abilityPosition(candidate) - here))) }
        }
        for (candidate, _) in candidates.sorted(by: { $0.1 < $1.1 }) where fits(candidate) { return .success(candidate) }
        return .failure(ItemError(.noStation, "needs a \(recipe.station) nearby"))
    }

    /// Why `entity` can't craft `recipe` `quantity` times now (unknown recipe, requirements, no
    /// station, missing materials or currency for the first craft, already crafting), or nil.
    public func craftingProblem(_ recipeID: String, quantity: Int = 1, station: Entity? = nil, by entity: Entity) -> ItemError? {
        guard isAlive(entity), let inventory = get(Inventory.self, for: entity) else { return ItemError(.noInventory, "no Inventory on that entity") }
        guard crafting.jobs[entity] == nil else { return ItemError(.busy, "already crafting") }
        guard quantity >= 1, quantity <= crafting.maxQuantity else { return ItemError(.badCount, "craft 1 to \(crafting.maxQuantity) at a time") }
        guard let recipe = recipe(recipeID, for: entity, at: station) else { return ItemError(.unknownRecipe, "no recipe '\(recipeID)'") }
        if let problem = recipeRequirementProblem(recipe, for: entity) { return ItemError(.requirementsNotMet, problem) }
        if case .failure(let error) = craftingStation(for: recipe, near: entity, preferring: station) { return error }
        for input in recipe.inputs {
            let have = inventory.bagItems.reduce(0) { $0 + ($1.item.item == input.item ? $1.item.count : 0) }
            if have < input.count {
                let name = items.definition(input.item, table: inventory.table)?.displayName ?? input.item
                return ItemError(.missingMaterials, "needs \(input.count) \(name), has \(have)")
            }
        }
        if inventory.money < recipe.money { return ItemError(.notEnoughMoney, "needs \(recipe.money) money, has \(inventory.money)") }
        for (currency, amount) in recipe.currencies.sorted(by: { $0.key < $1.key }) where inventory.amount(of: currency) < amount {
            return ItemError(.notEnoughCurrency, "needs \(amount) \(currency), has \(inventory.amount(of: currency))")
        }
        return nil
    }

    func recipeRequirementProblem(_ recipe: CraftingRecipe, for entity: Entity) -> String? {
        let values = get(Attributes.self, for: entity)?.values ?? [:]
        if recipe.level > 1, (values["level"] ?? 1) < Float(recipe.level) { return "requires level \(recipe.level)" }
        if !recipe.requires.isEmpty {
            guard let formula = try? StatFormula(recipe.requires) else { return "its requirement '\(recipe.requires)' doesn't parse" }
            if formula.evaluate({ values[$0] ?? 0 }) == 0 { return "requires \(recipe.requires)" }
        }
        return nil
    }

    /// Starts crafting `recipe` `quantity` times (at `station`, or the nearest station of its
    /// kind). A recipe without a time crafts at once, every time in one edit (all or nothing);
    /// otherwise a job starts and the "items" system finishes one craft every `time` seconds,
    /// each as one atomic stored edit, stopping when materials run out. Authority only.
    @discardableResult
    public func startCrafting(_ recipeID: String, quantity: Int = 1, station: Entity? = nil, by entity: Entity) -> ItemResult {
        guard items.isAuthority else { return refuse(entity, "craft", ItemError(.invalidRequest, "crafting runs on the server")) }
        if let problem = craftingProblem(recipeID, quantity: quantity, station: station, by: entity) {
            crafting.stats.failed += 1
            return refuse(entity, "craft", problem)
        }
        let recipe = recipe(recipeID, for: entity, at: station)!
        let at = (try? craftingStation(for: recipe, near: entity, preferring: station).get()) ?? nil
        let state = crafting
        state.stats.started += 1
        state.record(entity, recipe.id, .started, count: quantity)
        if recipe.time <= 0 {
            let result = craft(recipe, times: quantity, by: entity)
            if result.succeeded {
                state.record(entity, recipe.id, .finished, count: quantity)
            } else {
                state.stats.failed += 1
                state.record(entity, recipe.id, .failed, count: 0, failure: result.failure, message: result.message)
            }
            return result
        }
        state.jobs[entity] = CraftingJob(recipe: recipe.id, station: at, left: quantity, time: recipe.time)
        return ItemResult(message: "crafting \(recipe.displayName)", item: recipe.id, revision: get(Inventory.self, for: entity)?.revision ?? 0)
    }

    /// Stops `entity`'s crafting (the craft in progress is lost; nothing was taken for it yet).
    @discardableResult
    public func cancelCrafting(by entity: Entity) -> ItemResult {
        guard let job = crafting.jobs.removeValue(forKey: entity) else { return refuse(entity, "cancelCraft", ItemError(.busy, "not crafting")) }
        crafting.stats.cancelled += 1
        crafting.record(entity, job.recipe, .cancelled, count: job.done, failure: nil, message: "cancelled")
        return ItemResult(message: "cancelled", item: job.recipe, revision: get(Inventory.self, for: entity)?.revision ?? 0)
    }

    /// Crafts `recipe` `times` times in one edit: inputs, money and currencies out, outputs in.
    func craft(_ recipe: CraftingRecipe, times: Int, by entity: Entity) -> ItemResult {
        let owner = get(Inventory.self, for: entity)?.owner ?? ""
        let result = run(entity, "craft", item: recipe.id, count: times) { edit in
            for input in recipe.inputs {
                do { try edit.removeItems(input.item, count: input.count * times) } catch let error as ItemError where error.failure == .notEnoughMoney {
                    throw ItemError(.missingMaterials, error.message)
                }
            }
            if recipe.money > 0 { try edit.changeCurrency(Inventory.moneyCurrency, by: -recipe.money * times) }
            for (currency, amount) in recipe.currencies.sorted(by: { $0.key < $1.key }) { try edit.changeCurrency(currency, by: -amount * times) }
            var placed: [ItemLocation] = []
            for output in recipe.outputs {
                let d = try edit.require(output.item)
                var properties = output.properties
                // Gear remembers its maker; stackables don't, so they still stack.
                if d.maxStack == 1, !owner.isEmpty, properties["crafter"] == nil { properties["crafter"] = owner }
                var left = output.count * times
                while left > 0 {
                    let n = Swift.min(left, d.maxStack)
                    placed += try edit.add(ItemInstance(item: output.item, count: n, properties: properties))
                    left -= n
                }
            }
            return ItemResult(placed: placed, item: recipe.id)
        }
        if result.succeeded {
            let state = crafting
            state.stats.crafted += times
            for input in recipe.inputs { state.stats.consumed[input.item, default: 0] += input.count * times }
            for output in recipe.outputs { state.stats.made[output.item, default: 0] += output.count * times }
        }
        return result
    }

    /// Advances crafting jobs: each finished craft is checked again (recipe, station, materials)
    /// and committed; a refused one ends the job (`failed`). The "items" system runs it.
    public func updateCrafting(dt: Float? = nil) {
        let state = crafting
        guard items.isAuthority, !state.jobs.isEmpty else { return }
        let step = Double(Swift.max(dt ?? time.delta, 0))
        for entity in state.jobs.keys.sorted(by: { $0.index < $1.index }) {
            guard var job = state.jobs[entity] else { continue }
            guard isAlive(entity), has(Inventory.self, for: entity) else {
                state.jobs[entity] = nil
                continue
            }
            job.elapsed += step
            var ended = false
            while job.elapsed + 1e-9 >= job.time, job.left > 0 {
                let problem: ItemError?
                if let recipe = recipe(job.recipe, for: entity, at: job.station) {
                    if let reason = recipeRequirementProblem(recipe, for: entity) {
                        problem = ItemError(.requirementsNotMet, reason)
                    } else if case .failure(let error) = craftingStation(for: recipe, near: entity, preferring: job.station) {
                        problem = error
                    } else {
                        let result = craft(recipe, times: 1, by: entity)
                        problem = result.failure.map { ItemError($0, result.message) }
                    }
                } else {
                    problem = ItemError(.unknownRecipe, "no recipe '\(job.recipe)'")
                }
                if let problem {
                    state.stats.failed += 1
                    state.record(entity, job.recipe, .failed, count: job.done, failure: problem.failure, message: problem.message)
                    ended = true
                    break
                }
                job.elapsed -= job.time
                job.left -= 1
                job.done += 1
                state.record(entity, job.recipe, .crafted, count: job.done)
            }
            if !ended, job.left == 0 { state.record(entity, job.recipe, .finished, count: job.done) }
            state.jobs[entity] = ended || job.left == 0 ? nil : job
        }
    }

    /// `entity`'s crafting in progress, or nil.
    public func craftingJob(of entity: Entity) -> CraftingJob? { crafting.jobs[entity] }
}
