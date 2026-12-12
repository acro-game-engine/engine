#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAssets
import EngineCore
import EngineScene
import EngineGameplay
import EngineViewport
import EngineGraphics
import EngineBackends
import EngineText
import EnginePhysics
import EngineAudio
import EngineUI
import EngineRendering
import EngineNet

// Visual script nodes for items, inventories, crafting, loot and vendors (Roadmap 5B): give,
// take and count items, currencies and weight, craft and cancel, roll loot tables into bags or
// a chest, buy from and sell to vendors, and the events On Item Event (the item log: grants,
// loot, crafts, purchases, sales, refusals) and On Crafting Event. Everything goes through the
// World API, so a script changes inventories the way a server request does: checked, atomic,
// stored.

@MainActor
package enum VisualScriptItemNodes {
    package static func register() {
        VisualScriptNodes.addProvider("engine.items") {
            for definition in definitions() { VisualScriptNodes.register(definition) }
        }
    }

    /// `ok` and `failure` from an item result.
    static func report(_ c: VisualScriptNodeContext, _ result: ItemResult) {
        c.set("ok", .bool(result.succeeded))
        c.set("failure", .string(result.failure?.rawValue ?? ""))
    }

    static let resultPins = [VisualScriptPin("ok", .bool), VisualScriptPin("failure", .string, doc: "An ItemFailure name when refused (inventoryFull, tooHeavy, missingMaterials…)")]

    static func optionalEntity(_ c: VisualScriptNodeContext, _ name: String) throws -> Entity? {
        let e = try c.entity(name)
        return e == .invalid || !c.world.isAlive(e) ? nil : e
    }

    static func definitions() -> [VisualScriptNodeDefinition] {
        typealias S = VisualScriptEngineSupport
        let entity = VisualScriptPin("entity", .entity, doc: "Unconnected: this entity (it needs an Inventory)")
        let item = VisualScriptPin("item", .string, required: true, doc: "An item table row id")
        let count = VisualScriptPin("count", .int, default: .int(1))
        let actions = "grant, take, loot, craft, buy, sell, buyback, repair, use, drop, destroy, equip, unequip, move, split, sort, currency, money, trade, refused"
        return [
            // Inventory.
            S.action("inventory.give", "Give Item", "Items",
                     "Puts `count` `item` in `entity`'s bags (World.grantItems): all or nothing, refused when they don't fit, are too heavy, unknown or a unique item already owned.",
                     [entity, item, count], resultPins) { c in
                report(c, c.world.giveItem(try c.string("item"), count: try c.int("count"), to: try c.liveEntity("entity")))
                return .next
            },
            S.action("inventory.take", "Take Item", "Items",
                     "Takes `count` `item` from `entity`'s bags (smallest stacks first; not equipment), or nothing when it has fewer (failure missingMaterials).",
                     [entity, item, count], resultPins) { c in
                report(c, c.world.takeItems(try c.string("item"), count: try c.int("count"), from: try c.liveEntity("entity")))
                return .next
            },
            S.pure("inventory.count", "Count Item", "Items", "How many `item` `entity` has (bags and equipment), and its free bag slots.",
                   [entity, item], [VisualScriptPin("count", .int), VisualScriptPin("freeSlots", .int)]) { c in
                let inventory = c.world.get(Inventory.self, for: try c.liveEntity("entity"))
                c.set("count", .int(inventory?.count(of: try c.string("item")) ?? 0))
                c.set("freeSlots", .int(inventory?.freeSlotCount ?? 0))
            },
            S.pure("inventory.currency", "Get Currency", "Items", "How much `currency` `entity` has (\"money\" or empty: Inventory.money).",
                   [entity, VisualScriptPin("currency", .string, default: .string("money"))], [VisualScriptPin("amount", .int)]) { c in
                c.set("amount", .int(c.world.get(Inventory.self, for: try c.liveEntity("entity"))?.amount(of: try c.string("currency")) ?? 0))
            },
            S.action("inventory.addCurrency", "Add Currency", "Items",
                     "Adds `amount` of `currency` (\"money\" or empty: money; any other name: Inventory.currencies) to `entity`. A negative amount takes it, refused (notEnoughMoney / notEnoughCurrency) when it has less.",
                     [entity, VisualScriptPin("currency", .string, default: .string("money")), VisualScriptPin("amount", .int, default: .int(1))],
                     resultPins) { c in
                report(c, c.world.grantCurrency(try c.string("currency"), amount: try c.int("amount"), to: try c.liveEntity("entity")))
                return .next
            },
            S.pure("inventory.weight", "Get Weight", "Items",
                   "What `entity`'s items weigh, its limit (the carryWeight stat, else Inventory.maxWeight; 0: none) and whether it is over it.",
                   [entity], [VisualScriptPin("weight", .float), VisualScriptPin("limit", .float), VisualScriptPin("overLimit", .bool)]) { c in
                let e = try c.liveEntity("entity")
                let weight = c.world.inventoryWeight(of: e), limit = c.world.weightLimit(of: e)
                c.set("weight", .float(weight))
                c.set("limit", .float(limit))
                c.set("overLimit", .bool(limit > 0 && weight > limit))
            },
            S.event("event.itemEvent", "On Item Event",
                    "Runs when this entity's inventory changes or a change is refused (config `action`; empty: any): \(actions). `item` and `count` say what; `message` why it was refused.",
                    event: "itemEvent", config: [VisualScriptConfigKey("action", doc: "Only this action (empty: any)")],
                    outputs: [VisualScriptPin("action", .string), VisualScriptPin("item", .string), VisualScriptPin("count", .int),
                              VisualScriptPin("message", .string)]),
            // Crafting.
            S.action("crafting.craft", "Craft", "Crafting",
                     "Starts crafting `recipe` `quantity` times for `entity` at `station` (unconnected: the nearest station of the recipe's kind). Refused (unknownRecipe, missingMaterials, noStation, requirementsNotMet, busy…) with `message`; a recipe with a time finishes later (On Crafting Event).",
                     [entity, VisualScriptPin("recipe", .string, required: true), VisualScriptPin("quantity", .int, default: .int(1)),
                      VisualScriptPin("station", .entity)], resultPins + [VisualScriptPin("message", .string)]) { c in
                let result = c.world.startCrafting(try c.string("recipe"), quantity: try c.int("quantity"), station: try optionalEntity(c, "station"),
                                                   by: try c.liveEntity("entity"))
                report(c, result)
                c.set("message", .string(result.message))
                return .next
            },
            S.action("crafting.cancel", "Cancel Crafting", "Crafting", "Stops `entity`'s crafting (the craft in progress takes nothing).", [entity],
                     resultPins) { c in
                report(c, c.world.cancelCrafting(by: try c.liveEntity("entity")))
                return .next
            },
            S.pure("crafting.canCraft", "Can Craft", "Crafting",
                   "Whether `entity` could start `recipe` `quantity` times now (at `station`, or the nearest), and why not (`failure`, `reason`).",
                   [entity, VisualScriptPin("recipe", .string, required: true), VisualScriptPin("quantity", .int, default: .int(1)),
                    VisualScriptPin("station", .entity)],
                   [VisualScriptPin("can", .bool), VisualScriptPin("failure", .string), VisualScriptPin("reason", .string)]) { c in
                let problem = c.world.craftingProblem(try c.string("recipe"), quantity: try c.int("quantity"), station: try optionalEntity(c, "station"),
                                                      by: try c.liveEntity("entity"))
                c.set("can", .bool(problem == nil))
                c.set("failure", .string(problem?.failure.rawValue ?? ""))
                c.set("reason", .string(problem?.message ?? ""))
            },
            S.pure("crafting.state", "Get Crafting", "Crafting",
                   "`entity`'s crafting in progress: whether it is `crafting`, the `recipe`, `progress` (0…1) through the current craft, crafts `left` and `done`.",
                   [entity], [VisualScriptPin("crafting", .bool), VisualScriptPin("recipe", .string), VisualScriptPin("progress", .float),
                              VisualScriptPin("left", .int), VisualScriptPin("done", .int)]) { c in
                let job = c.world.craftingJob(of: try c.liveEntity("entity"))
                c.set("crafting", .bool(job != nil))
                c.set("recipe", .string(job?.recipe ?? ""))
                c.set("progress", .float(job?.progress ?? 0))
                c.set("left", .int(job?.left ?? 0))
                c.set("done", .int(job?.done ?? 0))
            },
            S.event("event.craftingEvent", "On Crafting Event",
                    "Runs when this entity's crafting has an event (config `kind`; empty: any): \(CraftingEventKind.allCases.map(\.rawValue).joined(separator: ", ")). `count` is crafts done (or asked for, started); `failure` why it failed.",
                    event: "craftingEvent", config: [VisualScriptConfigKey("kind", doc: "Only this kind (empty: any)")],
                    outputs: [VisualScriptPin("kind", .string), VisualScriptPin("recipe", .string), VisualScriptPin("count", .int),
                              VisualScriptPin("failure", .string)]),
            // Loot.
            S.action("loot.give", "Give Loot Table", "Loot",
                     "Rolls the .loot `table` for `entity` (its conditions checked against it) and puts the items and money in its bags in one edit, all or nothing. `items` lists what it rolled ({item, count}), `money` the money.",
                     [entity, VisualScriptPin("table", .asset, required: true)],
                     resultPins + [VisualScriptPin("items", .array), VisualScriptPin("money", .int)]) { c in
                let target = try c.liveEntity("entity")
                guard let drop = c.world.rollLootTable(try c.string("table"), for: target) else { throw VisualScriptError("no loot table '\(try c.string("table"))'") }
                report(c, c.world.grantItems(drop.items, money: drop.money, to: target))
                c.set("items", .array(drop.items.map { .map(["item": .string($0.item), "count": .int($0.count)]) }))
                c.set("money", .int(drop.money))
                return .next
            },
            S.action("loot.fill", "Fill Loot", "Loot",
                     "Rolls the .loot `table` (for `looter`, unconnected: anyone) into `entity`'s Loot, for players to loot it like a corpse or chest (World.addLoot). `count` is how many stacks it added.",
                     [VisualScriptPin("entity", .entity, doc: "Unconnected: this entity"), VisualScriptPin("table", .asset, required: true),
                      VisualScriptPin("looter", .entity)], [VisualScriptPin("count", .int), VisualScriptPin("money", .int)]) { c in
                let target = try c.liveEntity("entity")
                guard let drop = c.world.rollLootTable(try c.string("table"), for: try optionalEntity(c, "looter")) else {
                    throw VisualScriptError("no loot table '\(try c.string("table"))'")
                }
                c.world.addLoot(drop.items, to: target)
                if drop.money > 0 { c.world.modify(Loot.self, for: target) { $0.money += drop.money } }
                c.set("count", .int(drop.items.count))
                c.set("money", .int(drop.money))
                return .next
            },
            // Vendors.
            S.action("vendor.buy", "Buy From Vendor", "Vendors",
                     "`entity` buys offer `index` of `vendor` `quantity` times: money, cost items and currencies out, items in, in one edit (refused: notEnoughMoney, notEnoughCurrency, outOfStock, tooFar…).",
                     [entity, VisualScriptPin("vendor", .entity, required: true), VisualScriptPin("index", .int), VisualScriptPin("quantity", .int, default: .int(1))],
                     resultPins) { c in
                report(c, c.world.buyFromVendor(try c.liveEntity("vendor"), index: try c.int("index"), quantity: try c.int("quantity"),
                                                by: try c.liveEntity("entity")))
                return .next
            },
            S.action("vendor.sell", "Sell To Vendor", "Vendors",
                     "`entity` sells `count` (0: the whole stack) of the item at `location` (\"0:3\": container:slot) to `vendor` for its sellPrice × the vendor's sellRate; it goes on the buyback list. `money` is what it earned.",
                     [entity, VisualScriptPin("vendor", .entity, required: true), VisualScriptPin("location", .string, required: true),
                      VisualScriptPin("count", .int)], resultPins + [VisualScriptPin("money", .int)]) { c in
                guard let location = ItemLocation(text: try c.string("location")) else { throw VisualScriptError("'\(try c.string("location"))' isn't a location (\"0:3\")") }
                let n = try c.int("count")
                let result = c.world.sellToVendor(try c.liveEntity("vendor"), at: location, count: n > 0 ? n : nil, by: try c.liveEntity("entity"))
                report(c, result)
                c.set("money", .int(result.money))
                return .next
            },
        ]
    }

    package static func addEventSource(to runtime: VisualScriptRuntime) {
        var lastItem = runtime.world.items.log.last?.sequence ?? 0
        var lastCraft = runtime.world.crafting.lastSequence
        runtime.addEventSource("engine.items") { runtime in
            let world = runtime.world
            let entries = world.items.log.filter { $0.sequence > lastItem }
            lastItem = world.items.log.last?.sequence ?? lastItem
            let crafts = Array(world.crafting.events(after: lastCraft))
            lastCraft = world.crafting.lastSequence
            guard !runtime.instances.isEmpty else { return }
            for entry in entries where world.isAlive(entry.entity) {
                let outputs: [String: VisualScriptValue] = ["action": .string(entry.action), "item": .string(entry.item), "count": .int(entry.count),
                                                            "message": .string(entry.message)]
                VisualScriptEngineSupport.raise("itemEvent", from: entry.entity, outputs: outputs, in: runtime) {
                    VisualScriptEngineSupport.nameMatches($0, entry.action, key: "action")
                }
            }
            for event in crafts where world.isAlive(event.entity) {
                let outputs: [String: VisualScriptValue] = ["kind": .string(event.kind.rawValue), "recipe": .string(event.recipe), "count": .int(event.count),
                                                            "failure": .string(event.failure?.rawValue ?? "")]
                VisualScriptEngineSupport.raise("craftingEvent", from: event.entity, outputs: outputs, in: runtime) {
                    VisualScriptEngineSupport.nameMatches($0, event.kind.rawValue, key: "kind")
                }
            }
        }
    }
}
