#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

/// Ready-made `.quest` files (`quest.examples`), written against the starter item table
/// (`item.newTable`) and the Wolf loot table (`loot.examples`). The first three are a chain: kill
/// wolves, collect pelts (a quest drop), deliver them to a hunter who appears only once the
/// pelts are turned in (a `Phase {quest: "peltsForIlsa", state: "turnedIn"}` on him).
public enum QuestExamples {
    public struct Example: Codable, Equatable, Sendable {
        public var name: String
        public var description: String
        public var quest: QuestDefinition
    }

    public static let all: [Example] = [
        Example(name: "Wolf Cull", description: "Chain step 1: kill five wolves (group members nearby share the kills). Experience and money; leads to Pelts for Ilsa.",
                quest: QuestDefinition(id: "wolfCull", title: "Wolf Cull", description: "The wolves have grown bold. Thin the pack: five should do.",
                                       summary: "Kill 5 wolves for Ranger Ilsa.", completion: "Good hunting.", itemTable: "Data/Items.table",
                                       giver: "Ranger Ilsa", objectives: [.kill("Wolf", 5, text: "Wolves slain")], next: "peltsForIlsa",
                                       rewards: QuestRewards(xp: 250, money: 40))),
        Example(name: "Pelts for Ilsa", description: "Chain step 2: collect six pelts, which drop only while you have the quest (a per-player loot entry with quest \"peltsForIlsa\"). Kept for step 3; a choice of rewards.",
                quest: QuestDefinition(id: "peltsForIlsa", title: "Pelts for Ilsa", description: "Bring me six good pelts. Old Brann at the lodge will want them.",
                                       summary: "Collect 6 wolf pelts.", itemTable: "Data/Items.table", giver: "Ranger Ilsa",
                                       objectives: [.collect("wolfPelt", 6, keep: true, text: "Wolf pelts")], prerequisites: ["wolfCull"],
                                       next: "brannsDelivery", autoAcceptNext: true,
                                       rewards: QuestRewards(xp: 300, choices: [ItemGrant("copperSword"), ItemGrant("buckler")], flags: ["metIlsa"]))),
        Example(name: "Brann's Delivery", description: "Chain step 3: bring the pelts to Old Brann, who is phased in only after step 2 (Phase {quest: \"peltsForIlsa\", state: \"turnedIn\"}). Turned in to him; the pelts are taken then.",
                quest: QuestDefinition(id: "brannsDelivery", title: "Brann's Delivery", description: "Take the pelts to Old Brann at the hunting lodge.",
                                       itemTable: "Data/Items.table", giver: "Ranger Ilsa", turnIn: "Old Brann",
                                       objectives: [.deliver("wolfPelt", 6, to: "Old Brann", text: "Pelts delivered")], prerequisites: ["peltsForIlsa"],
                                       rewards: QuestRewards(xp: 400, money: 120, items: [ItemGrant("travelersPack")], reputation: ["hunters": 250]))),
        Example(name: "Errands", description: "Gather (each herb gives a potion), interact with a notice board, reach a watchtower; one optional objective.",
                quest: QuestDefinition(id: "errands", title: "Errands", itemTable: "Data/Items.table", giver: "Mayor",
                                       objectives: [QuestObjective(type: .gather, text: "Herbs picked", target: "Herb", item: "healingPotion", count: 3),
                                                    QuestObjective(type: .interact, text: "Notice read", target: "Notice Board"),
                                                    QuestObjective(type: .reach, text: "Watchtower found", area: "Watchtower", radius: 8),
                                                    QuestObjective(type: .useItem, text: "Drink a potion (optional)", item: "healingPotion", optional: true)],
                                       rewards: QuestRewards(xp: 150, items: [ItemGrant("linenCloth", count: 5)]))),
        Example(name: "Escort", description: "Keep a merchant alive until he reaches the crossroads; his death fails the quest (abandon and retake it).",
                quest: QuestDefinition(id: "escortTobin", title: "Safe Passage", giver: "Merchant Tobin",
                                       objectives: [QuestObjective(type: .escort, text: "Tobin escorted", target: "Merchant Tobin", area: "Crossroads", radius: 6)],
                                       level: 5, rewards: QuestRewards(xp: 500, money: 75))),
        Example(name: "Daily Bounty", description: "A daily: kill bandits and burn their camp (a custom event fired by a Visual Script or game code). Warriors and paladins of the guards only.",
                quest: QuestDefinition(id: "dailyBounty", title: "Bounty: Bandits", giver: "Bounty Board",
                                       objectives: [.kill("Bandit", 8), QuestObjective(type: .event, text: "Camp burned", event: "banditCampBurned")],
                                       level: 10, classes: ["warrior", "paladin"], factions: ["guards", "players"], daily: true,
                                       rewards: QuestRewards(money: 200, reputation: ["guards": 75]))),
    ]

    public static func named(_ name: String) -> Example? {
        all.first { $0.name.lowercased() == name.lowercased() || $0.quest.id.lowercased() == name.lowercased() }
    }
}
