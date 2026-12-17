# Gameplay systems

> Since the repository split, `Editor` runs from [acro-game-engine/editor](https://github.com/acro-game-engine/editor), and `Demo`, `SampleGame`, `Projects/SampleGame` and the web player `WebPlayer` are in [acro-game-engine/samples](https://github.com/acro-game-engine/samples); both depend on this engine (by path, `../engine`). Commands below that use them run there.

Gameplay building blocks that live in `EngineScene/Gameplay` (components and world API) and
`Engine/Gameplay` (the play-mode systems `world.addGameplay` installs). Damage, hitboxes and
interaction are described in [Tools.md](../Tools.md) ("Combat and interaction"); this page covers
stats, abilities, weapons and projectiles, targeting, threat and combat state, items, loot and vendors, MMO NPC behavior (aggro, leash, spawners, encounters), quests with per-player phasing, the HUD that shows them (HUD bindings), its minimap and world map, and the keybinds that drive it (Keybinds, at the end).

stats, abilities, targeting, threat and combat state, items, loot and vendors, MMO NPC behavior (aggro, leash, spawners, encounters), quests with per-player phasing, social services (chat, friends, groups, guilds, mail) and the HUD that shows them (HUD bindings, at the end).

**Networked play:** every service below has a server and a client over typed messages, and hosts
make them all at once: a dedicated server (`DedicatedServer.gameplay`), GameRunner `--connect`,
the exported/web client (`NetPlayerGame.gameplay`) and editor network play (`net.start`) each
make a `NetGameplayServer` or `NetGameplayClient` (EngineNet/Net/GameplayNet.swift;
[Networking.md](Networking.md#the-gameplay-bundle-enginenetnetgameplaynetswift), [Server.md](Server.md)).
The server tells each client its player entity and gives `--avatars` characters an Inventory,
Attributes, Caster, Target and Health; inventories and quest records persist in the server's
`--save-slot`. A game module picks services, stores, rate limits and the starting kit, or opts
out, with `GameModule.netGameplay` (ABI 1.7).

## Stats, attributes and modifiers (ACRO_NEEDS 7)

An `Attributes` component gives an entity named stats (Strength, Agility, crit rating,
resistances…), modifiers from many sources (gear, auras, talents), derived stats by formula
(attack power from Strength) and resource pools (mana, rage, energy, focus, runes, heat, steam).
Sources: `EngineScene/Gameplay/Attributes.swift`, `StatFormula.swift`,
`EngineAssets/Assets/StatTable.swift`, tools in `EditorCore/EditorAttributeCommands.swift`, tests
in `AttributesTests` and `AttributeToolsTests`.

### Stat tables

Stats are defined in a data table: a `.table` file (see the Data Table Builder in
[Builders.md](https://github.com/acro-game-engine/editor/blob/main/docs/Builders.md)) with a number column `base` and a text column `formula` is a stat
table. Each row is a stat named by its id:

| id | base | min | max | category | display | formula | visibility |
|---|---|---|---|---|---|---|---|
| strength | 10 | 0 | | primary | Strength | | owner |
| agility | 10 | 0 | | primary | Agility | | owner |
| attackPower | 0 | 0 | | offense | Attack Power | `strength * 2 + agility` | owner |
| critChance | 5 | 0 | 75 | offense | Critical Strike % | `base + agility / 20 + critRating / 45` | owner |
| maxHealth | 50 | 1 | | defense | Health | `base + stamina * 10 + level * 5` | everyone |

Every column but `base` and `formula` is optional. `min` / `max` are number columns (an empty cell
means no limit), `category` and `display` text or enum (`display` is the name shown to players;
empty uses the id), `visibility` is `owner` (the default) or `everyone` (see Replication below).
Edit it in the Data Table tab or with the `table.*` tools; `attributes.newTable` writes a starter
table with primary stats, derived offense and defense stats, mana and a fire resistance.

Problems are warnings, shown at import, in the Data Table tab's problem list and in `table.*` and
`attributes.*` results: a formula that doesn't parse (with the character position), a formula
that reads a stat that isn't in the table (it reads 0 unless the entity sets that stat), stats
whose formulas form a cycle (`'a' → 'b' → 'a'`; their formulas are ignored and they use their
base, and stats that read them are still computed after them), a formula that reads its own stat
(use `base`), two stats with one name, min above max, an unknown visibility.

An entity can also list stats on the component (`Attributes.stats`); one with a table stat's name
replaces it, others are added.

### Formulas

A small expression language over numbers and other stats. It has no assignments, loops, strings
or calls into game code; it only reads the values it is handed, so formulas from data files are
safe to evaluate on a server.

- Numbers (`2`, `0.5`, `1e3`), stat names (letters, digits, `_` and `.`; names with spaces in
  brackets: `[crit rating]`), and `base`: this stat's own base value (the entity's, else the
  table's).
- Operators, loosest first: `||`, `&&`, comparisons `< <= > >= == !=` (1 or 0), `+ -`, `* / %`,
  unary `- + !`, `^` (right-associative and tighter than unary minus: `-2^2` is -4).
- Functions: `min(a, b, …)`, `max(a, b, …)`, `clamp(x, lo, hi)`, `floor`, `ceil`, `round`, `abs`,
  `sqrt`, `pow(a, b)`, `lerp(a, b, t)`, `if(condition, then, else)`.
- Division or remainder by zero gives 0, and any non-finite result (overflow, the square root of a
  negative) gives 0, so a formula always yields a finite number. Limits: 2,000 characters, nesting
  64 deep, 500 parts.

The sheet orders stats so every formula's inputs are computed first (`StatSheet.order`).

### Modifiers and the order they apply in

A `StatModifier` has a `stat`, a `kind`, a `value`, a `source` (what it comes from:
`"item:sword"`, `"aura:battleShout"`), a `priority` (overrides only) and a tooltip `label`. A
stat's value is computed as:

1. **Start:** the stat's formula, if it has one (where `base` is the base), else its base (the
   entity's `Attributes.base` value, else the table's).
2. **Add:** plus every `add` modifier's value.
3. **Percent:** times (1 + the sum of every `percent` modifier / 100). Percents of one stat add up:
   +10% and +20% make +30%.
4. **Multiply:** times every `multiply` modifier's value. Multipliers multiply: ×1.5 and ×2 make ×3.
5. **Override:** if there are `override` modifiers, the one with the highest `priority` replaces the
   result (on a tie, the one added last).
6. **Clamp** to the stat's `min` / `max`.

Derived stats read the final values of the stats they depend on, so +10 Strength from a sword
raises attack power through its formula, and a +20% attack power aura applies on top of that.
`World.statBreakdown` lists how a value came about for tooltips: `Base 80`, `+20 Sword`,
`+50% Battle Shout`, `×2 Enrage`, `= 300`.

### Resource pools

`Attributes.pools` lists `ResourcePool`s: `name`, `current`, `max` (or `maxStat`, a stat giving
the maximum), `regen` rules and `visibility` (`everyone` by default). When the maximum changes, a
full pool stays full and any other keeps its amount (clamped). Each `ResourceRegen` rule:

| Key | Meaning |
|---|---|
| `amount` / `amountStat` | Per second, or per tick with an `interval`; or a stat giving it (mana regen from Spirit) |
| `percentOfMax` | The amount is a percentage of the pool's max |
| `toward` | Decay: move toward this value (rage to 0) instead of filling toward max |
| `when` | `always`, `inCombat` or `outOfCombat` (`Attributes.inCombat`, which the "targeting" system sets from the combat state; see below) |
| `interval` | Seconds between discrete ticks (runes: 1 every 10 s); 0 is continuous |
| `delay` | Seconds after the last spend before it runs (the "five second rule") |

```json
"pools": [
  {"name": "mana", "maxStat": "maxMana", "regen": [{"amountStat": "manaRegen", "when": "outOfCombat", "delay": 5}]},
  {"name": "rage", "current": 0, "max": 100, "regen": [{"amount": 2, "toward": 0, "when": "outOfCombat"}]},
  {"name": "energy", "max": 100, "regen": [{"amount": 10}]},
  {"name": "runes", "max": 6, "regen": [{"amount": 1, "interval": 10}]},
  {"name": "heat", "current": 0, "max": 100, "regen": [{"amount": 15, "toward": 0}]}
]
```

`world.spend(30, of: "mana", from: hero)` takes the amount only if there is that much and returns
false, changing nothing, otherwise (or without that pool); `world.gain(_:of:to:)` adds up to the
maximum and returns what it added.

### Health

`Health` keeps working on its own. With `Attributes.healthMaxStat` set (`"maxHealth"`),
`Health.max` follows that stat (full health stays full, hurt health keeps its amount, the dead
stay dead), and `Attributes.resistanceStats` maps damage types to stats that set
`Health.resistances` (`{"fire": "fireDamageTaken"}`; the value is the damage multiplier, so a
formula like `1 - fireResistance / 400` turns a rating into one).

### Code

```swift
// A hero reading the project's stat table.
let hero = world.spawn(Transform(), Health(),
                       Attributes(table: "Data/stats.table", base: ["strength": 14],
                                  pools: [ResourcePool(name: "mana", maxStat: "maxMana")],
                                  healthMaxStat: "maxHealth"))

// Equip: add the item's modifiers under one source. Buff: the same for an aura.
world.addModifiers([.add("strength", 10, source: "item:sword", label: "Sword of Doom"),
                    .add("attackPower", 15, source: "item:sword")], to: hero)
world.addModifier(.percent("attackPower", 20, source: "aura:battleShout"), to: hero)
let attackPower = world.stat("attackPower", of: hero)          // recomputed at once
let tooltip = world.statBreakdown("attackPower", of: hero)?.lines

// Unequip / aura ends: every modifier of that source goes.
world.removeModifiers(source: "item:sword", from: hero)

// Costs.
if world.spend(30, of: "mana", from: hero) { castFireball() }
world.modifyAttributes(hero) { $0.inCombat = true }
```

`world.addGameplay` (the editor's play mode, `ScenePlayback`) adds the "attributes" system
(`.update`): it recomputes entities whose inputs changed (base values, modifiers, the table after
a hot reload), runs regen, writes `Health` and keeps `VisibleStats` up to date. It also points the
world at the project's stat tables (`World.useStatTables(from:)`); a world without one can set
`world.attributeState.tableSheet` itself. The world API (`addModifier(s)`,
`removeModifiers(source:)`, `setBaseStat`, `modifyAttributes`, `spend`, `gain`) recomputes at
once. `world.attributeWarnings(of:)` lists an entity's problems (the sheet's, modifiers on stats
that don't exist, unknown pool or health stats, a table that can't be read).

### Replication

Server-authoritative: the server computes, clients show what they are sent. Two components carry
the values, and each says who it is for (`ReplicationScoped.replicationAudience`):

- `Attributes` is **owner-only** (`.owner`): the full sheet, base values, modifiers with their
  sources (tooltips) and every pool. Only the owning client needs it.
- `VisibleStats` is for **everyone** (`.everyone`): the stats whose definition has
  `visibility: everyone` and the pools marked `everyone` (health and power bars, nameplates, a
  target frame). The "attributes" system writes it from `Attributes`.

List both in the entity's `Replicated.components` (with `Health` for health bars). The server
sends `.owner` components only to the client that owns the entity (ACRO_NEEDS 2,
docs/Networking.md "Interest management"): set the player's entity in `NetServer.players` (the
same as `NetServerMessages.players`) or other owned entities in `NetServer.owners`; an NPC's
`Attributes` go to nobody, so clients see units through `VisibleStats`. A client without the stat table keeps the replicated values (an entity
whose table can't be read is never recomputed); one with it computes the same values.

`AttributesTests.serverAndClientAgreeAfterEquipBuffAndUnequip` runs a server and a client in
process over a lossy loopback link (50 ms, 5% loss, jitter, duplication): the client sees the same
derived values, modifiers, `VisibleStats` and `Health.max` after an item and an aura are added and
after the item is removed. Components use the keyed binary coder: that hero's `Attributes` (two
modifiers, one pool, nine stats) is 620 bytes and is sent again whenever it changes (a
regenerating pool changes it every snapshot), its `VisibleStats` 76 bytes.

### Tools

`attributes.get` (values, base values, modifiers and sources, pools, `VisibleStats`, Health,
breakdowns and warnings), `attributes.set` (base values, table, in combat, pool amounts),
`attributes.addModifier` (one or more; `replaceSource` re-equips), `attributes.removeModifiers`
(by source and/or stat), `attributes.spend` / `attributes.gain` and `attributes.newTable`. In
edit mode the changes are undo steps; while playing they change the live world, so an agent can
equip, buff and check numbers in a playtest. See [MCPTools.md](https://github.com/acro-game-engine/editor/blob/main/docs/MCPTools.md).

## Abilities, casting and auras (ACRO_NEEDS 8)

Abilities are data: an `.ability` file says what casting costs, how long it takes, what it hits
and what it does; auras (buffs and debuffs) live in the ability's file or in `.aura` files. The
runtime casts them with cast bars, global cooldowns, cooldowns and charges, pushback, interrupts
with school lockouts and movement cancelling casts, flies projectiles, ticks damage and healing
over time, stacks and refreshes auras, applies diminishing returns to crowd control, runs pets,
and writes a combat log line for everything. A server runs it authoritatively; clients predict the
cast start and the global cooldown (see Networking below). Sources: `EngineScene/Gameplay/Abilities/`
(`AbilityDefinition.swift` the format, `AbilityRuntime.swift` casting, `AbilityEffects.swift`,
`Auras.swift`, `Pets.swift`, `AbilityComponents.swift`, `CombatLogText.swift`),
`EngineAssets/Assets/AbilityImporter.swift`, `EngineNet/Net/AbilityNet.swift`, the tab and tools in
`EditorBuildersLogic/` (`AbilityWorkspace.swift`, `EditorAbilityCommands.swift`,
`AbilityExamples.swift`), Visual Script nodes in `Engine/VisualScript/VisualScriptAbilityNodes.swift`.
Tests: `AbilitiesTests`, `AbilityNetTests`, `AbilityToolsTests`.

### The `.ability` file

Every key is optional; files list only what differs from the defaults. Frost Bolt:

```json
{
  "name": "Frost Bolt",
  "school": "frost",
  "cost": [{"pool": "mana", "amount": 20}],
  "castTime": 1.5,
  "range": 30,
  "targeting": {"type": "unit"},
  "projectile": {"speed": 20},
  "effects": [
    {"type": "damage", "amount": 30, "formula": "amount + spellPower * 0.8"},
    {"type": "applyAura", "aura": "chilled"}
  ],
  "auras": [
    {"id": "chilled", "name": "Chilled", "duration": 8, "harmful": true, "dispelType": "magic",
     "crowdControl": "slow", "modifiers": [{"stat": "moveSpeed", "kind": "percent", "value": -50}]}
  ],
  "ranks": [{"level": 10, "cost": [{"pool": "mana", "amount": 30}], "amounts": [45]}]
}
```

| Key | Default | Meaning |
|---|---|---|
| `name`, `description`, `icon` | | Shown in tools, logs and UI |
| `school` | `physical` | Damage school of its damage effects (a `Health` resistance / damage type), what an interrupt locks out, and what silence blocks (every school but physical) |
| `cost` | none | `[{pool, amount, percentOfMax}]`: any resource pool of the caster's `Attributes` (mana, rage, energy, comboPoints…). One object instead of a list is accepted |
| `cooldown` | 0 | Seconds before it can be cast again; with `charges` > 1 the time to regain one charge |
| `charges` | 1 | Uses that recharge one at a time |
| `gcdCategory`, `gcd` | `global`, the caster's | The global cooldown it starts and waits for; `none` (or empty) is off the GCD. `gcd` overrides the length (`Caster.globalCooldown`, 1.5 s) |
| `castTime` | 0 | Seconds of casting (a cast bar); 0 is instant |
| `channel`, `ticks` | 0, 1 | A channel: the effects land `ticks` times, evenly over `channel` seconds |
| `range`, `minRange` | 30, 0 | Meters to the target or aimed point (0 range: no limit) |
| `targeting` | `{type: unit}` | `type`: `self`, `unit` (an enemy), `friendlyUnit` (yourself when none is given), `ground` (an aimed point, `radius`), `cone` (`angle` degrees, `range` long), `line` (`width`, `range` long); `radius` on a unit ability splashes around the target; `maxTargets` (nearest first); `affects` enemies / allies / all |
| `requirements` | none | Conditions; every set field must hold: `pool` or `stat` with `min` / `max` (on `caster` or `target`), `behindTarget`, `aura` (+ `missing`, `on`), `stance`, `form`, `flag` (the caster's `Caster.stance` / `.form` / `.flags`), `targetHealthBelow` (%), `combat` (`in` or `out`: Charge), `message` |
| `interruptible` | true | Interrupts can stop it |
| `pushback` | 0.5 | Seconds each hit takes back from a cast (a channel loses that much), at most 2 per cast |
| `castWhileMoving` | false | Moving doesn't cancel it |
| `projectile` | none | `{speed, prefab}`: the effects fly to the target at `speed` m/s first (homing), drawn with `prefab` |
| `effects` | none | What it does, in order (below) |
| `auras` | none | Auras its effects (and other files) apply by `id` (below) |
| `ranks` | none | Ranks 2, 3…: `level` needed (the `level` stat), and `cost`, `castTime`, `cooldown`, `range`, `amounts` (per effect) overrides; rank n applies ranks 2…n in order. Formulas can read `rank` |
| `lineOfSight` | true | The target (or aimed point) must be in line of sight when the cast starts and when it finishes |
| `threat` | 1 | Multiplies the threat its damage and healing cause (a tank's Sunder Armor: 2) |

Effects (`type` plus the keys it uses; `on: caster` targets the caster instead, `chance` is a
percentage, rolled from a seeded generator):

| Type | Keys | Does |
|---|---|---|
| `damage` | `amount`, `formula`, `school` | Damage through `World.applyDamage` (team rules, invulnerability, `Health.resistances` of the school) |
| `heal` | `amount`, `formula` | Heals up to max (overhealing logged) |
| `applyAura` | `aura`, `stacks` | An aura id in this file, or a `.aura` path |
| `resource` | `pool`, `amount`, `formula` | Gives (or with a negative amount takes) a pool's resource |
| `knockback` | `distance` | Pushes the unit away from the caster (moves its `Transform`) |
| `teleport` | `to`, `distance` | Moves the caster: `aim` (the ground point), `forward`, `behindTarget`, `target` |
| `interrupt` | `lockout` (4) | Stops the target's interruptible cast and locks its school out |
| `dispel` | `dispelType`, `count` | Removes debuffs from friends, buffs from enemies, of that dispel type (empty: any dispellable) |
| `taunt` | `duration` | Raises the caster's threat on the target to the top of its threat table and fixates it on the caster for `duration` (see Threat below); a pet obeys it too |
| `summon` | `prefab`, `duration`, `pet` | Spawns the prefab (or a plain unit) next to the caster on its team; with `pet` or a duration a `Pet` |
| `triggerAbility` | `ability`, `rank` | Runs another ability's effects on the same target at once (no cost, cast time or cooldown; at most 8 deep) |
| `threat` | `percent`, `amount`, `formula` | Changes the caster's threat on the target: by `percent` of it, then adds `amount` (times the caster's threat multiplier). `percent: -100` drops it from the table (Feign Death), `-50` halves it (Fade) |

`formula` uses the stat formula language (see Formulas above) over the caster's stats and pools'
current amounts, plus `amount`, `rank` and `stacks`: `"comboPoints * 12"`,
`"amount + spellPower * 0.8"`. Amounts of aura ticks are taken when the aura lands.

### Auras

An aura in an ability's `auras` (with an `id`) or a `.aura` file (the same keys) is a buff or
debuff:

| Key | Default | Meaning |
|---|---|---|
| `duration` | 10 | Seconds (0: until removed or dispelled) |
| `period`, `tick` | 0, none | Every `period` seconds the `tick` effects (damage, heal, resource) run, times the stacks: damage and healing over time |
| `harmful` | true | A debuff (dispelled from friends) or a buff (dispelled from enemies) |
| `dispelType` | none | magic, curse, poison, disease… (empty: can't be dispelled) |
| `maxStacks` | 1 | Reapplying adds stacks up to this |
| `refresh` | `duration` | Reapplying resets the duration (`duration`), adds it up to 130% (`pandemic`), adds it (`add`) or leaves it (`none`) |
| `stacking` | `perCaster` | One copy per caster, or one `shared` copy whoever casts it |
| `modifiers` | none | `[{stat, kind, value, perStack}]`: stat modifiers on the unit's `Attributes` while it is on, with the aura as their source (`aura:<key>@<id>`, labelled with its name in breakdowns); add and percent values multiply by the stacks unless `perStack` is false |
| `crowdControl` | none | `stun` (no moving, casting or acting), `root` (no moving), `silence` (no non-physical abilities), `fear` (no acting; breaks on damage by default), `slow` (its modifiers slow) |
| `breakOnDamage` | fear: true | Removed when the unit takes damage |

Stuns, fears and silences (of spells) stop the unit's cast. Crowd control on players
(`Caster.player`; `abilities.diminishingReturnsOnAll` for every unit) has **diminishing returns**
per category: the 1st lasts its full duration, the 2nd half, the 3rd a quarter, the 4th is
immune (logged as `auraImmune`), until the category's window resets 18 s after the last one ends
(`abilities.diminishingWindow`). `world.crowdControl(on:)` lists what is on a unit, and
`world.movementMultiplier(of:)` is what movement code should multiply speed by: 0 when stunned,
rooted or feared, else the percent and multiply modifiers of auras on the speed stat
(`abilities.speedStat`, `moveSpeed`): Chilled gives 0.5.

### Casting

```swift
let mage = world.spawn(Transform(), Health(max: 100, team: "players"),
                       Caster(abilities: [KnownAbility("Spells/FrostBolt.ability", rank: 2)], player: true),
                       Attributes(table: "Data/stats.table", pools: [ResourcePool(name: "mana", maxStat: "maxMana")]))

let result = world.cast("Spells/FrostBolt.ability", by: mage, target: mob)   // or aim: point for ground abilities
if let failure = result.failure { showError(failure.message) }               // .onCooldown, .outOfRange, .notEnoughResource…
if let bar = world.castState(of: mage) { castBar.fill = bar.progress }      // cast bars, channel bars (1 - progress)
world.cooldownRemaining("Spells/FrostBolt.ability", of: mage)
world.globalCooldownRemaining(of: mage)
world.interruptCast(of: mob, by: mage, lockout: 4)
world.cancelCast(of: mage)                                                   // escape
world.applyAura("Spells/Chill.aura", from: mage, to: mob)                    // or "<ability path>#<aura id>"
for aura in world.auras(on: mob) { print(aura.name, aura.remaining, aura.stacks) }
for line in world.abilities.entries(after: lastSeen) { print(world.combatLogText(line)) }
```

`world.cast` checks, in order: the caster is alive and knows the ability at that rank (its
`Caster.abilities`; an empty list or no `Caster` knows everything), the rank's level, crowd
control, an active cast, the school's lockout, the GCD category, cooldown or charges, the cost,
the target (exists, alive, enemy or friend as the targeting says, in range) and the requirements.
On failure nothing changes. Then:

- The GCD starts at once. A cast-time ability shows a cast bar (`ActiveCast`: elapsed, duration,
  `progress`) and pays its cost and starts its cooldown when it finishes, after checking again
  that it can pay and the target is alive and in range (plus `rangeLeeway`, 2 m). Instants and
  channels pay and start their cooldown when they start.
- Each hit on the caster (a `combat` hit with damage) pushes the cast back `pushback` seconds
  (twice at most); a channel loses that much instead.
- Moving more than `movementTolerance` (2 cm) in a frame cancels a cast unless it can be cast while
  moving.
- An interrupt (an `interrupt` effect or `interruptCast`) stops an interruptible cast and locks its
  school for the lockout; stuns, fears and silences stop casts too.
- With a `projectile` the effects land when it reaches the target (it follows a moving target).

Units without a `Caster` cast with rank 1 and any ability; units without `Health` can't be targeted.
Hostility comes from factions (see Factions below): `unit` abilities and `affects: enemies` hit
units that are hostile or neutral (`world.isHostile`), `friendlyUnit` and `affects: allies` only
friendly ones (`world.isFriendly`); a pet is never hostile to its owner or the owner's other pets.
A target out of line of sight fails with `lineOfSight` ("Target not in line of sight"). Units face +Z in their own space
(`abilities.forward`, used by behind-target checks, cones, lines and knockbacks without a direction).

### Pets and summons

A `summon` effect with `pet` settings spawns a unit owned by the caster (`Pet`: `owner`,
`settings` {mode assist / passive / stay, followDistance, attackRange, speed, attackAbility,
attackDamage, attackInterval, attackSchool}, `remaining`). In assist mode it follows its owner and
attacks the owner's target (`world.abilityTarget(of:)`: while the owner is in combat, the unit it
has selected (`Target.current`) if that is an enemy; else the unit it last cast a hostile unit
ability at, or `setAbilityTarget`), with `attackAbility` when it has one (cast like any other)
or a plain attack of `attackDamage` every `attackInterval` seconds. A taunt makes it attack the
taunter. It walks straight there (no pathfinding) unless it has a `BehaviorTreeRunner`: then the
"abilities" system points the runner's `target` at what it should attack (else its owner) and
the tree's `chase` / `attack` / `moveTo` nodes (with navmesh) drive it. It disappears when its time
runs out or its owner dies or is gone (`unsummon` in the log). `world.pets(of:)`, `world.petTarget(_:)`.

### Combat log

Every cast start and end (success, failed, interrupted, cancelled), channel tick, projectile,
effect (damage, periodic damage, heal, periodic heal, resource, miss with a reason, knockback,
teleport, interrupt, dispel, taunt, summon, triggered ability), aura change (applied, refreshed,
removed, expired, dispelled, immune), cooldown, unsummon and death is a `CombatLogEntry`
(`world.abilities.log`, 1024 kept, numbered: `entries(after:)`): kind, time, source, target,
ability and aura (keys and names), amount, overkill / overhealing, school, stacks, duration, cast
id, reason, killed. `world.combatLogText(_:)` writes it as a line: "Mage's Frost Bolt hits Mob for
30 frost.", "Mob gains Chilled.".

### Networking

Execution is server-authoritative. `NetAbilityServer` (on a `NetServerMessages`) handles
`CastRequest {request, ability, rank, target, aim}` from a client's player entity
(`messages.players`) by casting with `world.cast`, and replies `CastReply` (accepted with the cast
id, cast time and GCD, or refused with the `CastFailure`). After each world update its `update()`
turns new log lines into events: `CastBarEvent` (start / success / failed / interrupted with the
lockout / cancelled) and `AuraEvent` (applied / refreshed / removed, with stacks, durations, crowd
control) to the clients the unit is relevant to (everyone without `NetServer.relevance`),
`CooldownEvent` to the caster's client, and the log lines batched in one `CombatLogEvent` per
client with the lines about entities relevant to it. A client that gets a unit later (it comes
into relevance) is sent its auras and the cast in progress. An aura's stat modifiers reach the
owner with the replicated `Attributes`, everyone else through `VisibleStats`, health with `Health`.

`NetAbilityClient` makes the client world a mirror (`abilities.isAuthority = false`: timers count
down, nothing is applied). `cast(_:target:aim:)` checks the cast against the mirror (refusing at
once what the server would refuse, without a round trip), then **predicts**: the GCD and the cast
bar start in the same frame as the press, and the request goes out. An accepted reply keeps the
prediction; a refused one rolls the GCD and cast bar back. The server's cast bar, interrupt,
lockout, cooldown, aura and log events update the mirror; a predicted cast the player cancels by
moving is cancelled on the server too.

`AbilityNetTests` runs a server and a client in process with 150 ms latency each way (300 ms round
trip): the GCD and cast bar start on the client at the press (0 ms); the server starts the cast
183 ms later and the reply arrives after 366 ms; Frost Bolt lands 2.2 s after the press (1.5 s
cast, 0.5 s flight) with 30 frost damage and Chilled, which the client sees with its slowed
`moveSpeed`; a Counterspell from the mob stops the next cast on the client 199 ms after the
server interrupted it, frost is locked out (the client refuses a new Frost Bolt locally), and a
cast the server refuses (mana drained a moment before) is rolled back 333 ms after the press.

### Tools, tab and Visual Script

`ability.new` (from `ability.examples`: Frost Bolt, Corruption, Arcane Missiles, Blizzard, Cone of
Cold, Counterspell, Hammer of Justice, Renew, Cleanse, Eviscerate, Shadowstep, Summon Water
Elemental, Taunt), `ability.get`, `ability.set`, `ability.edit` (fields, effects, auras and
requirements by index or id, ranks), `ability.open`, `ability.preview` (simulates casting at a target
dummy: the combat log as a timeline, damage, healing, DPS, auras, resources spent), and `aura.new`,
`aura.get`, `aura.set`, `aura.edit`, `aura.open` for `.aura` files. While playing: `ability.cast`,
`ability.state` (cast bar, cooldowns, charges, GCDs, lockouts, auras, crowd control, diminishing
returns, movement multiplier, pets) and `ability.log`. See [Builders.md](https://github.com/acro-game-engine/editor/blob/main/docs/Builders.md#ability-builder)
for the tab and [MCPTools.md](https://github.com/acro-game-engine/editor/blob/main/docs/MCPTools.md).

Visual Script nodes: Cast Ability, Cancel Cast, Interrupt Cast, Apply Aura, Remove Aura, Get Cast
Bar, Get Cooldown, Has Aura, Get Crowd Control, and the events On Cast Start, On Cast End, On Aura
Applied, On Aura Removed, On Combat Log.

## Weapons and projectiles (Roadmap 6B)

Weapons are data too: a `.weapon` file says how a gun, bow or launcher fires, kicks, scatters and
reloads, what it shoots and which effects it plays. Damage goes through the same
`World.applyDamage` as melee hitboxes and abilities' effects, so `Health` resistances, teams,
invulnerability, hit effects, ragdolls and the combat log need nothing new. Sources:
`EngineGameplay/Weapons/` (`WeaponDefinition.swift` the format and examples, `WeaponRuntime.swift`
the deterministic handling, `WeaponWorld.swift` the component and world API),
`EngineAssets/Assets/WeaponImporter.swift`, the play-mode system `EngineKit/Gameplay/WeaponSystem.swift`,
`EngineNet/Net/WeaponNet.swift`, Visual Script nodes in `EngineKit/VisualScript/VisualScriptWeaponNodes.swift`.
Tests: `Weapons6BTests` (engine), `Weapons6BToolsTests` (editor).

### The `.weapon` file

Every key is optional; files list what differs from the defaults.

```json
{
  "name": "Assault Rifle",
  "fireMode": "auto",
  "fireRate": 600,
  "damage": {"amount": 22, "falloffStart": 30, "falloffEnd": 70, "falloffMin": 0.6},
  "recoil": {"pattern": [[1.0, 0], [1.1, 0.15], [1.2, 0.25], [1.0, -0.2]], "loop": 2, "horizontal": 0.12, "recovery": 9},
  "spread": {"base": 0.4, "perShot": 0.22, "max": 3.5, "recovery": 6},
  "ammo": {"magazine": 30, "item": "rifleRounds", "reloadTime": 2.1},
  "effects": {"muzzle": "VFX/MuzzleFlash.vfx", "tracer": "VFX/Tracer.vfx", "impact": "VFX/Sparks.vfx", "fire": "Sounds/Rifle.sfx"},
  "aim": {"ik": "Aim", "bones": ["spine", "chest", "upperArm.R"]}
}
```

- **Fire modes**: `semi` (one shot per press, at most `fireRate`), `burst` (`burst.count` rounds
  `burst.interval` apart per press; `fireRate` spaces the bursts), `auto` (at `fireRate` while
  held; more than one shot in a long frame keeps the leftover time, so the rate doesn't depend on
  the frame rate), `charge` (charges while held over `charge.time`, fires on release; below
  `charge.minimum` nothing fires; damage scales up to `charge.damage` times, projectile speed from
  `charge.minSpeed` times).
- **Delivery**: `hitscan` (a ray per pellet, `range` long) or `projectile` (`projectile.speed`,
  `gravity` times the world's, `radius`, `mass`, `lifetime`, a `prefab` drawn on the round,
  `explosionRadius` for splash that falls off with distance, `continuous`). `pellets` per shot.
- **Recoil**: angles in degrees, x up and y right. `pattern` is the kick of the 1st, 2nd, 3rd...
  shot of a string, the last `loop` entries repeating past its end; `vertical` and a seeded random
  ± `horizontal` are added to every shot, all times `scale`. The aim settles back at `recovery`
  degrees a second once `recoveryDelay` passed, and a string starts over after `resetTime` without
  a shot.
- **Spread**: a cone (half angle) starting at `base`, growing `perShot`, capped at `max`, shrinking
  `recovery` a second once `recoil.recoveryDelay` passed without a shot; times `aiming` while aiming down sights and `moving` while moving. Pellets
  land at seeded uniform points in the cone, or at `pattern`'s fixed offsets (scaled with the cone).
- **Ammo**: `magazine` (0: no magazine, shots come straight from the reserve), `perShot`, `item`
  (the reserve is that item in the wielder's bags, so a wielder without an `Inventory` has none
  and can't reload: clear `item` for NPCs and demos; empty: `Weapon.reserve`, -1 endless),
  `reloadTime`, `reloadStyle` (`magazine`, or `single`: a round per `reloadTime`, and a press with
  a round in stops the reload), `autoReload`, `startLoaded`.
- **Damage**: `amount` per pellet, a damage `type`, `knockback`, and linear falloff from
  `falloffStart` to `falloffEnd` meters down to `falloffMin` times.
- **Hooks**: `effects` (VFX are `.vfx` files or prefabs, sounds `.sfx` or audio files):
  `muzzle`, `tracer`, `impact`, `fire`, `reload`, `empty`, `charge`, the `muzzleBone` shots and the
  muzzle effect come from (an entity of that name under the wielder, such as a socket on the
  weapon's visual; else the aim's origin) and `lifetime`. `aim`: the IK node (`ik`, an `aim`
  node on the wielder's `Animator`, made from `bones` when the Animator has none of that name), its
  `weight` and the `distance` ahead its target goes.
- `seed` mixes into each wielder's seed.

### Determinism

`WeaponRuntime` is one wielder's handling as a value stepped by time: trigger, cooldowns, bursts,
charge, magazine and reloads, recoil and spread. It has no world access, so a server, a
predicting client and tests run the same code. A shot's random parts come from a hash
(SplitMix64) of the runtime's seed, the shot's number and the pellet, not from a running
generator: the same seed and the same presses give the same shots. A wielder's seed mixes the
weapon's, the component's, the entity's id (the same on a server and its clients) and the item
instance.

### Wielders, items and ammo

A `Weapon` component makes an entity a wielder: `weapon` (a `.weapon` path; empty: the weapon of
the item equipped in `slot`, else in mainHand, ranged, offHand), `reserve`, `aimHeight`,
`playerInput`, `useCamera`, `seed`. Item tables have a `weapon` column (`ItemDefinition.weapon`;
warned when the item's slot isn't a hand or ranged slot or the file isn't a `.weapon`), so a
weapon is an inventory item: equip it and the wielder fires it, its visual hangs on the hand bone
like any equipment, and each item instance keeps the rounds in its magazine while another weapon is
out. Reloads take the `ammo.item` from the bags (`World.takeItems`).

### Code

```swift
world.weapons.register(WeaponExamples.assaultRifle, as: "Weapons/Rifle.weapon")   // or read from files
world.add(Weapon(weapon: "Weapons/Rifle.weapon", playerInput: true), to: player)
world.aimWeapon(npc, origin: eye, direction: target - eye)
world.setTrigger(true, for: npc)                     // fires as its mode says while the "weapons" system runs
let result = world.fireWeapon(npc)                   // or one shot now: hits, failure (cooldown, reloading, empty)
world.reloadWeapon(npc)
let status = world.weaponStatus(of: player)          // loaded / magazine, reserve, reloading, charge, spread, recoil
for event in world.weapons.events(after: last) { … } // fired, hit, impact, projectileLaunched, empty, reloadStarted, reloaded…
```

The play-mode "weapons" system (`WeaponSystem`, `world.gameplay?.weapons`) reads the `fire`,
`aimDownSights` and `reload` actions for `playerInput` wielders (aiming from `aimHeight` above
them through what the camera's center looks at), calls `updateWeapons`, resolves hitscan against
hurtboxes (head shots by multiplier) and a physics raycast (bodies of units with hurtboxes are
skipped so the hurtboxes decide), launches projectiles as dynamic sphere bodies with
`RigidBody.continuous` (a fast round is swept each step and stops at the first wall instead of
tunneling) and reports what they hit, plays the effects hooks and points the aim IK node.

### Networking

Server-authoritative over the typed message path (`NetGameplayServices.weapons`,
`NetWeaponServer` / `NetWeaponClient`, made by `NetGameplayServer` / `NetGameplayClient`). The
client world is a mirror (`weapons.isAuthority = false`): its own player's runtime runs locally, so
ammo, recoil, spread and the **muzzle effects are predicted** (they play in the frame of the
press); it resolves no hits and launches nothing. Each shot goes out as `WeaponFireRequest`
(origin, the aim with recoil, charge, and the client's view time `NetClient.renderTime`). The
server checks it (a weapon, the cooldown within `cooldownTolerance` for jitter, ammo, an origin
within `originTolerance` of the player) and fires it with `fireWeapon`; **hitscan is lag
compensated**: the server records every enabled hurtbox each update for `historyLength` seconds and
tests the shot against them as they were at the client's view time (blended between the two
recorded ticks around it, at most `maxRewind` = 0.5 s back). It replies `WeaponFireReply` (accepted,
or the failure with the server's magazine and shot count, which a refused client adopts) and sends
every shot, hit, impact, projectile and reload to the clients the shooter is relevant to as
`WeaponEventsMessage`; a client skips its own player's shots and reloads, which it already showed.
Reloads a client starts go up as `WeaponReloadRequest`. Health replicates as usual.

`Weapons6BTests.netFiring6B…` runs a server and client in process with 100 ms latency each way: the
shot and the magazine change on the client at once; the server rewinds about 0.24 s to where the
client saw a target strafing at 8 m/s and hits; with the rewind off the same aim misses; a shot
from far from the player is refused and the client's magazine follows the server's.

Not done: projectiles aren't rewound (they fly in the server's present) and clients don't predict
projectiles in flight, only the shot that launched them.

### Tools, tab and Visual Script

`weapon.new` (from `weapon.examples`), `weapon.get`, `weapon.set`, `weapon.edit`, `weapon.open`,
`weapon.preview` (the recoil path and spread of a simulated string of shots) and the Weapon tab; see
[Builders.md](https://github.com/acro-game-engine/editor/blob/main/docs/Builders.md) and
[MCPTools.md](https://github.com/acro-game-engine/editor/blob/main/docs/MCPTools.md).

Visual Script nodes: Set Trigger, Fire Weapon, Aim Weapon, Reload Weapon, Set Weapon, Get Weapon,
and the events On Weapon Fired, On Weapon Hit (on the shooter and the victim) and On Weapon
Reloaded.

## Targeting, threat and combat state (ACRO_NEEDS 9)

Who a unit has selected, who an NPC attacks, and who is in combat. Sources:
`EngineScene/Gameplay/Targeting/` (`Targeting.swift` the `Target` component, tab-targeting and line
of sight, `Threat.swift` threat tables and combat state, `Factions.swift` reactions),
`EngineAssets/Assets/FactionTable.swift` (faction tables), `Engine/Gameplay/Gameplay.swift` (the
"targeting" system, the physics line-of-sight test, behavior trees) and `TargetSelection.swift`
(click- and camera tab-targeting), `EngineNet/Net/TargetNet.swift`, tools in
`EditorCore/EditorTargetingCommands.swift`. Tests: `TargetingTests`, `TargetNetTests`,
`TargetingToolsTests`. `world.targeting` holds the state and its settings.

### Targets

A `Target` component holds a unit's selected target (`current`) and focus target (`focus`), as
entity references. `world.setTarget(unit, for: player)` (or `focus: true`) selects any unit (it or
an ancestor has `Health`; a hit on a weapon or body part selects its unit; dead units can be
selected) within `targeting.maxTargetDistance` (100 m), adding the component when needed, and
returns a `TargetFailure` (`noUnit`, `gone`, `tooFar`) otherwise. `world.target(of:)`,
`focusTarget(of:)` and `targetOfTarget(of:)` (what your target targets: a boss's victim) read it.

- **Click-targeting** (Engine): `world.clickTarget(ray, picker: scenePicker, for: player)` picks
  with `ScenePicker` (the editor's mesh picking): the first thing the ray hits, so a wall in front
  hides a unit behind it; a click on nothing that is a unit leaves the target as it was.
- **Tab-targeting**: `world.tabTarget(for: player, eye:, forward:)` (or `camera:` an entity) picks
  the next candidate of `world.tabTargetCandidates`: living units the player can attack (hostile or
  neutral), within `tabRange` (40 m) of the player, inside a cone of `tabAngle` (120°) around the
  camera's flattened forward, and in line of sight. Candidates are scored distance × (1 +
  `tabAngleWeight` × angle / half the cone), best (nearest, most centered) first. Presses within
  `tabResetTime` (5 s) of each other visit candidates without repeats, best first, so a pack is
  walked through once even as it moves; when every one has had a turn a new cycle starts from the
  best (skipping the current target). With nothing in front the target doesn't change.

### Line of sight

`world.hasLineOfSight(viewer, unit)` and `hasLineOfSight(viewer, to: point)` test the segment
between eyes (`targeting.eyeHeight`, 1.5 m above the origin) with `targeting.lineOfSight`.
`addGameplay` (or `world.useLineOfSight { physics }`) sets a physics raycast in which only bodies
of non-units block (a unit's own colliders don't hide what is behind them; a body with no entity,
such as level geometry added in code, does). Without a test everything is in sight. Casts check it
at the start and again when a cast-time spell finishes (`lineOfSight: false` in an `.ability`
turns it off); tab-targeting skips units out of sight.

### Threat

An NPC with a `Threat` component (`meleeRange` 5 m, `followsThreat` true) keeps a threat table
once it is engaged:

| Source | Threat |
|---|---|
| Damage | 1 per point dealt × the attacker's threat multiplier × the ability's `threat`. Ability damage, pet attacks, hitboxes and `applyDamage(from:)` all count |
| Healing | `healingThreat` (0.5) per point of effective healing (not overhealing) × the healer's multipliers, split evenly across every NPC fighting the healer or the healed unit |
| Taunt | The taunter's threat rises to the top of the table, and the NPC is fixated on it for the taunt's duration |
| `threat` effect | `percent` of the current threat, then `amount`; -100% drops the unit from the table |
| Other hostile actions | A debuff, an interrupt, a knockback: onto the table with no threat yet |
| The NPC attacking | Its victim goes onto its table (no threat) |

The **threat multiplier** of a unit is its `threat` stat (`targeting.threatStat`) when its stat
sheet defines one; otherwise 1 with the modifiers on `threat` applied, so a tank stance is just an
aura or modifier: `{"stat": "threat", "kind": "multiply", "value": 2}`.

The NPC's **victim** (who it attacks) is the fixated unit while a fixate lasts; otherwise it keeps
its victim until another unit has **more than 110%** of the victim's threat while within
`meleeRange` of the NPC, or **more than 130%** from farther away (`meleeOvertake`,
`rangedOvertake`); without a victim it takes the top. An NPC that `followsThreat` targets its
victim (`Target.current`, which replicates), its pets assist against it, and Engine points its
`BehaviorTreeRunner` at it (the tree's `chase` / `attack` leaves go after it) and back at the
runner's own target when the fight ends. Trees can also ask explicitly: a
`{"type": "custom", "leaf": "topThreatTarget"}` node writes the victim to the blackboard `target`
(or `key`) and fails when the NPC has no threat.

The table loses units that die, despawn or become friendly, and goes away when it is empty or the
NPC dies. API: `threatList(of:)` (highest first), `threatTable(of:)`, `threatVictim(of:)`,
`threat(of:on:)`, `threatTables(containing:)`, `threatMultiplier(of:)`, `addThreat(_:from:on:)`,
`changeThreat(of:on:percent:add:)`, `dropThreat(of:on:)`, `clearThreat(of:)`, `taunt(_:by:duration:)`,
`fixate(_:on:duration:)`; `tauntedBy(_:)` answers the fixate. Threat changes from effects and
taunts are combat log lines (`threat`).

```swift
let ogre = world.spawn(Transform(position: Vec3(0, 0, 10)), Name("Ogre"), Health(max: 5000, team: "mobs"),
                       Threat(), Target(), BehaviorTreeRunner(tree: "AI/Brute.behavior"))
world.addModifier(.multiply("threat", 2, source: "aura:defensiveStance"), to: tank)
world.cast("Spells/Sunder.ability", by: tank, target: ogre)
world.threatVictim(of: ogre)                      // tank
world.threatList(of: ogre).map(\.threat)
```

### Combat state

A unit is **in combat** (`world.isInCombat(_:)`) while it has a threat table, is on one, has a pet
that is, or for `combatTimeout` (5 s) after a hostile action between units that have no `Threat`
(players fighting players, a duel; healing someone in such a fight joins it). Any hostile action
counts: damage, a debuff, an interrupt, a taunt; casting at an enemy enters combat when the
ability lands. So killing (or dropping from) the last NPC that fights you leaves combat at once.
The "targeting" system logs `enterCombat` and `leaveCombat` lines and writes
`Attributes.inCombat`, which picks a pool's in- or out-of-combat regen rules
(`targeting.drivesAttributes`; set it false to drive `inCombat` yourself), and
`requirements: [{"combat": "out"}]` makes an ability usable only out of combat (Charge).

### Factions

A unit's faction is its `Health.team`. A **faction table** is a data table (Data Table tab,
`table.*` tools, `factions.newTable` for a starter) with a `reaction` column and no `base` column;
each row is a faction:

| id | reaction | friendly | hostile | neutral | display |
|---|---|---|---|---|---|
| players | neutral | guards, merchants | wolves, bandits | | Adventurers |
| guards | neutral | players, merchants | wolves, bandits | | City Guard |
| merchants | friendly | | wolves, bandits | | Traders' Guild |
| wolves | hostile | | | | Wolves |

`reaction` is the default toward other factions (empty: hostile); `friendly` / `hostile` /
`neutral` list the factions it treats differently (separated by commas or spaces). A faction is
friendly to itself, and between two factions the less friendly direction wins (so reactions are
symmetric). Warnings at import, in the tab and in `factions.get`: an unknown reaction, an override
naming a faction that doesn't exist or listing one twice, two factions that disagree about each
other. The project's faction table is `factions.table` (anywhere), else the first faction table by
path; `addGameplay` uses it (`world.useFactions(from:)`), or set `targeting.factions` in code.

`world.reaction(a, b)` is `friendly`, `neutral` or `hostile`: friendly for a unit and itself, a pet
and its owner, pets of one owner; else the table's reaction between their factions; for a faction
the table doesn't list (or without a table), the old team rule: the same non-empty team is
friendly, anything else hostile. Hostile and neutral units can be attacked (`isHostile`), only
friendly ones are allies (`isFriendly`). Whether an NPC attacks on sight (hostile) or only when
attacked (neutral) is aggro: see MMO NPC behavior below.

### Networking

The server decides; clients ask and show. List `Target` in `Replicated.components`: every client
sees each player's and NPC's target (an NPC's follows its threat victim on the server), and so
target of target. `NetTargetClient.setTarget(_:focus:)` and `tab(eye:forward:)` select at once in
the client world (the target frame doesn't wait) and send a `TargetRequest`; `NetTargetServer`
validates it with `world.setTarget` (a unit within `maxTargetDistance`) and replies `TargetReply`.
The client keeps its selection over snapshots older than the request, and a refusal puts it back
on the server's target. `NetTargetServer.update()` sends an NPC's threat table when it changes
(`ThreatListEvent`, at most every `threatInterval` 0.25 s per NPC; an empty one when it goes) and
units entering and leaving combat (`CombatStateEvent`) to the clients the unit is relevant to
(with a catch-up when it enters a client's relevance); `NetTargetClient` mirrors them
(`world.targeting.isAuthority = false`), so `threatList`, `threatVictim` and `isInCombat` work on
clients for threat meters and combat indicators. Call `update()` on both after each frame, like
the ability server and client.

`TargetNetTests` runs a server and a client with 100 ms latency each way: the client's selection
shows at once and reaches the server one latency later; a tank (on the server) engages and the
client sees the ogre target it and its threat table; the client's mage nukes (through
`NetAbilityClient`) past 130% of the tank's threat and the client sees the ogre turn to it; a
target the server refuses is rolled back; the ogre dies and everyone leaves combat on the client.

### Tools

`target.get` (target, focus, target of target, reaction, distance, line of sight, faction, in
combat), `target.set`, `target.tab` (from the scene camera, an explicit eye and forward, or the
unit's facing; returns every candidate with its score) and `target.click` (a pixel of a view, as
`view.pick`) while playing; `threat.get` (an NPC's table highest first with each unit's percentage
of the victim's threat, melee range and the threat it needs to pull; the tables a unit is on and
its multiplier), `combat.state` (in combat and why: own table, on tables, timer, pet; the tables;
`Attributes.inCombat`; every unit in combat without an entity), `factions.get` (the table, every
pair's reaction, warnings, two units' reaction) and `factions.newTable`. See [MCPTools.md](https://github.com/acro-game-engine/editor/blob/main/docs/MCPTools.md).

## Items, inventory and equipment (ACRO_NEEDS 10)

Item definitions live in a data table; each character's items are an `Inventory` component
(backpack, equipped bags, equipment) of item instances. Every change goes through the World API,
which checks it, commits it to an inventory store and only then writes the component, the
equipment's stat modifiers and what others see, so a request is all or nothing. A server runs the
same API for typed client requests. Sources: `EngineScene/Gameplay/Items/` (`ItemDefinition.swift`,
`Inventory.swift`, `InventoryOperations.swift` the rules, `InventoryWorld.swift` the API,
`InventoryStore.swift`), `EngineAssets/Assets/ItemTable.swift`, `EngineNet/Net/InventoryNet.swift`,
tools in `EditorCore/EditorInventoryCommands.swift`. Crafting, weight and currencies (Roadmap 5B)
are in `Crafting.swift`, `Pickups.swift`, `EngineAssets/Assets/RecipeTable.swift` and the editor's
`EditorCraftingCommands.swift`. Tests: `InventoryTests`, `InventoryNetTests`, `InventoryToolsTests`.

### Item tables

A `.table` with a number column `stackSize` and a column `slot` is an item table; each row is an
item named by its id. `item.newTable` writes a starter one (weapons, armor, a class-restricted
robe, a unique ring, two bags, a potion, trade goods). Every column but `stackSize` and `slot` is
optional:

| Column | Type | Meaning |
|---|---|---|
| `name`, `description` | text | Shown to players (the id when empty) |
| `icon` | asset | An image |
| `quality` | enum | poor, common, uncommon, rare, epic, legendary, artifact |
| `stackSize` | number | How many fit in a slot (1: doesn't stack) |
| `slot` | enum | none, head, neck, shoulders, back, chest, shirt, tabard, wrists, hands, waist, legs, feet, finger (finger1/2), trinket (trinket1/2), oneHand (either hand), mainHand, offHand, twoHand (main hand, empties the off hand), ranged, bag |
| `stats` | text | Modifiers while equipped: `strength +10, critChance +5%, armor x1.1, moveSpeed =7` (add, percent, multiply, override) |
| `useAbility` | asset | An `.ability` cast when used (potions, scrolls) |
| `consumeOnUse` | bool (true) | Using it takes one |
| `bind` | enum | none, pickup (when it enters an inventory), equip (first equipped), use (first used): soulbound to `Inventory.owner` |
| `unique` | bool | Only one may be owned |
| `durability` | number | The most durability (0: doesn't wear); at 0 the item's stats stop applying |
| `sellPrice` | number | For vendors (item 11) |
| `level` | number | The `level` stat needed to equip or use it |
| `classes` | text | `warrior, paladin`: classes that may equip or use it (`Inventory.characterClass`) |
| `requires` | text | A stat formula condition: `strength >= 20` |
| `bagSlots` | number | A bag's slots |
| `visual`, `bone` | asset, text | A `.meshbuild` attached to the bone when equipped (default bone by slot: head, chest, hand.R, hand.L, hips, foot.L) |
| `covers` | text | Body regions it covers on appearance-built characters: head, torso, upperArms, forearms, hands, thighs, shins, feet (`arms`, `legs` for both) |
| `shell` | number | Meters a skinned shell over the covered regions stands off the body (0: they are only hidden, for a `visual` that replaces them; at most 0.06) |
| `finish` | enum | cloth, leather, mail, plate: the shell's roughness and metalness |
| `hidesHair` | bool | Hides the hair (default: head items do) |
| `dye` | text | Channels and default colors: `primary #8a8f99, trim #c9a640`. The shell takes the first, its edge band the second; mesh build parts whose name starts with a channel's name take its color; an instance's property `dye.<channel>` overrides it |
| `visuals` | text | A `.meshbuild` per race or race and body type instead of `visual`: `dwarf=Items/HelmDwarf.meshbuild, orc/1=…` |
| `sheath` | text | none, back or hip: where a held weapon goes while sheathed (default: two-handers, ranged and off-hand items on the back, one-handers at the hip) |

Warnings (at import, in the Data Table tab, in `table.*` and `inventory.get`): unknown slots,
binds and qualities, stats that don't parse, a use ability, icon or visual that doesn't exist (or
isn't an `.ability` / `.meshbuild`), unknown regions, finishes and sheaths, dyes and `visuals` that don't parse,
looks on items that can't be equipped, a shell without regions, stacking equipment, unique items that stack, bags without
`bagSlots`, stats or visuals on items that can't be equipped, a `requires` that doesn't parse.
Code can register definitions without a table: `world.items.register(ItemDefinition(...))`.

### Instances and inventories

An `ItemInstance` is `id` (unique on the server: a split makes a new id, a merge retires one, a
moved, dropped or looted item keeps its id), `item` (the row id), `count`, `durability`,
`boundTo` and `properties` (free-form per-instance data: a random suffix, enchants, a crafter).

`Inventory`: `owner` (the store key and who bound items belong to), `table`, `backpackSize` (16),
`bagSlotCount` (4), `characterClass`, `containers` (`[0]` the backpack, `[k]` the bag equipped in
`bag<k>`, sized by its `bagSlots`), `equipment` (slot name → instance) and `revision`. A location
(`ItemLocation`) is a container slot (`"0:3"`) or an equipment slot (`"mainHand"`).

```swift
let hero = world.spawn(Transform(), Attributes(table: "Data/stats.table"),
                       Inventory(owner: "character-42", table: "Data/Items.table", characterClass: "warrior"))
world.grantItems([ItemGrant("copperSword"), ItemGrant("linenCloth", count: 30)], to: hero)  // loot, rewards: all or nothing
world.equipItem(from: .bag(0, 0), in: hero)                 // stats as "item:<id>" modifiers on Attributes
world.moveItem(from: .bag(0, 1), to: .bag(0, 5), count: 10, in: hero)   // a split
world.moveItem(from: .bag(0, 5), to: .bag(0, 1), in: hero)               // a merge (or a swap)
world.equipItem(from: .bag(0, 2), in: hero)                 // a bag into bag1 adds container 1
world.unequipItem("mainHand", in: hero)
world.sortInventory(of: hero)                               // merge stacks, best quality first
world.useItem(at: .bag(0, 3), target: ally, by: hero)       // casts useAbility, takes one
world.dropItem(at: .bag(0, 1), count: 5, from: hero)        // a Loot entity on the ground
world.lootItem(from: corpse, index: 0, by: hero)            // dead (Health), in range, allowed
world.addLoot([ItemGrant("wolfPelt", count: 2)], to: corpse)  // loot tables (item 11) call this
world.damageEquipment(5, of: hero); world.repairItems(of: hero)
let result = world.destroyItem(at: .bag(0, 4), count: 1, in: hero)
if let failure = result.failure { print(failure, result.message) }   // .inventoryFull, .staleItem…
```

Rules: moving onto the same item merges up to the stack size (the rest stays); onto a different
item swaps whole stacks; part of a stack into an empty slot splits. An equipment slot as a
destination equips (slot kind, `level`, `classes` and `requires` checked; bind on equip); a
two-hand weapon sends the off-hand item to the bags (refused if they're full). A bag can't leave
its bag slot while it holds items, or go inside itself. Unique items are refused when one is owned;
soulbound items can't be dropped (destroy them). Every operation takes an optional `expect`: the
instance id the requester saw at the source, refused as `staleItem` if another is there now.

Equipped items give their `stats` as modifiers with source `item:<instance id>` and the item's
name as label (broken ones give none), so `attributes.get` breakdowns show them.
`EquipmentVisuals` (replicated to everyone) lists each equipped item, its visual, bone and look
(`ItemLook`: covered regions, shell, finish, hair, resolved dye colors, per-race visuals, sheath) and
`drawn`. Characters with a `CharacterAppearance` are dressed by the "appearance" system (see
"Equipment looks" below); on other characters (a placed `.character` prefab) the "items" system
attaches visuals with `world.items.attachVisual`, which `useItemTables` sets to
`attachPrefabEquipment` (the `.meshbuild` under the bone entity of that name, its parts tinted by
dye channel). It replaces the basic `attachEquipmentVisual` hook. The system also applies
inventories changed outside the API (a scene file, the inspector).

### Equipment looks

On characters built from a `CharacterAppearance` (docs/Builders.md "Runtime characters"), equipment
replaces and covers the body the way MMOs do it with geosets and armor meshes:

- **Covered regions are hidden.** Each body triangle belongs to the region of its heaviest bones
  (head, torso, upperArms, forearms, hands, thighs, shins, feet). An item's `covers` drop those
  triangles: no body under armor, so nothing can poke through or z-fight.
- **Shells.** With a `shell`, the same triangles pushed out that many meters become the item's skinned
  mesh (same skin weights: it moves with the body), in its finish and first dye color, with the edge
  band (three rings of triangles at its border) in the second. Where two items cover a region the
  thicker shell gets it (gauntlets over a cuirass's forearms). Shells are double-sided, so sleeve
  openings don't show through.
- **Rigid visuals** (`visual`, or `visuals` for the character's race or race/body) hang on their bone;
  helmets scale with the head. Helmets (head items, or `hidesHair`) hide the hair and parts that hide
  under helmets (cat ears); facial hair stays.
- **Weapons**: held items (one-hand, main hand, off hand, two-hand, ranged) are in hand while
  `EquipmentVisuals.drawn`, else sheathed: two-handers, shields and ranged weapons on the back, one-handers
  at the hip, placed off the body by its build. The server's "items" system sets `drawn` from combat
  (`isInCombat`, from targeting and threat) unless `world.setWeaponsDrawn(entity, true/false)` overrides
  it (`nil` returns to combat). Model weapons with the grip at the palm (y -0.08 under the hand bone),
  pointing down -Y.
- **Dye**: an instance's `properties["dye.primary"] = "#a02020"` recolors that instance.

`CharacterEquipmentSamples` has three armor sets (plate, leather, mage; each with a helmet hiding the
hair), a sword, a greatsword, a shield and a staff as item definitions and the mesh builds they name
(`world.registerEquipmentSamples()`); the Demo's `characters` scene wears them
(`CHARACTERS_MODE=armor`, `weapons`, `closeup`). Networked clients build every character from its
replicated `CharacterAppearance` and `EquipmentVisuals`; `CharacterAppearanceTests` runs a server and
two clients in process and checks that each sees the other's helmet, cuirass and height change.

![Bare, plate, leather and mage sets: helmets hide the hair](images/characters-armor.png)
![Weapons sheathed (hip, back) and drawn](images/characters-weapons.png)

### Persistence

`world.items.store` is an `InventoryStore`: `load(owner:)`, `commit([InventoryCommit])` (all or
none, each with the revision it was read at: a store that moved on refuses, as a second server
process would cause) and `allocateInstanceIDs`. Each operation is one commit; if the store refuses
or fails, the operation is refused (`storeFailed`) and nothing changes in the world.
`MemoryInventoryStore` keeps them in memory (`failNextCommits` simulates an outage);
`SaveGameInventoryStore(saves:slot:)` rewrites a `SaveGames` slot atomically after each commit.
`world.loadInventory(for:)` replaces an entity's inventory with its owner's stored one (and applies
its stats); `world.storeInventory(of:)` writes a new character's kit. The database store
(`PostgresGameStore`, EngineDB, docs/Server.md "Database") implements the same protocol with one SQL
transaction per commit and an index of instance ids that refuses an instance in two places.

**Trades**: `world.tradeItems(a, gives: TradeOffer(items: [TradeItem(location, expect: id)], money: 20),
b, gives: TradeOffer(...))` swaps whole bag stacks and money between two characters in one commit of
both inventories (items keep their instance ids); bound or equipped items, money a side lacks, a stale
`expect` or no room refuse it and nothing changes. The trade window and its two-step accept are item
18's; this is the exchange they end in.

### Characters and one transaction across stores

Besides inventories and quests, a character's other state persists in a `CharacterStore`
(`CharacterRecord`: scene, position, rotation, base stats, pools, health, reputation (the
`reputation.<faction>` base stats), cooldowns of at least `world.characters.persistentCooldown` (60 s)
as wall-clock ready times, and the game's own `values`). `world.characters` has the store, a
`records` store (`GameRecordStore`: buyback lists and vendor stock, keyed JSON) and the save policy:

```swift
try world.loadCharacter(for: player)          // login: its record, stored inventory and buyback list; tracked for saves
world.updateCharacterSaves(time: t)           // every tick: saves tracked characters every characters.saveInterval (60 s; unchanged ones skipped)
world.saveCharacter(player)                   // now (zone handoff); saveCharacter(player, now: false): with the next tick
world.logoutCharacter(player)                 // save, stop tracking, forget its quest record and buyback list here
world.saveCharacters()                        // all of them and the vendors' stock (a shutdown); returns the failures
try world.loadVendorStock()                   // vendors (by EntityID) get their stock back
```

A store that holds every kind (`MemoryGameStore`, `PostgresGameStore`) also implements
`GameplayTransactionStore`: `commit(GameplayTransaction)` with inventories, quest records,
characters and records, all or nothing. When the world's inventory, quest and character stores are
that one object (`world.gameplayTransactionStore`), requests that touch several commit them
together: a **quest turn-in** commits the quest record, the inventory (items taken, rewards given)
and the character with its experience and reputation in one transaction (on failure the experience
is taken back and nothing changes), and a **vendor sale or buyback** commits the inventory with the
buyback list. With separate stores (save game slots) the old path stays: the quest record first,
then the inventory (rolled back if it fails), experience saved with the next character save; a crash
between the two can still leave a quest turned in without its rewards there. Dedicated servers pick
the stores from their flags (`GameplayStores`: `--database`, else save game slots, else memory).

### Crafting, weight and currencies (Roadmap 5B)

**Recipes** are a data table with the columns `inputs` and `outputs` (`DataTable.isRecipeTable`),
edited in the Data Table tab and with `table.*` like any other; each row is a recipe named by its
id: `inputs` and `outputs` are item lists as text (`copperBar x3, leatherStrip x2`), and the
optional columns are `name`, `description`, `icon`, `category`, `time` (seconds per craft; 0
crafts at once), `station` (a `CraftingStation` kind that must be in range: anvil, forge, …),
`money`, `currencies` (`valeTokens 5`), `level` (the `level` stat) and `requires` (a stat
formula, `smithing >= 10`). The tab and imports warn about lists that don't parse, recipes that
make or cost nothing, negative times and costs, requirements that don't parse and items the item
table doesn't have (`recipeTableIssues`). `DataTable.starterRecipeTable` crafts from the starter
item table's copper ore and bars, leather strips, peacebloom and vials.

An `Inventory`'s `recipes` names the table its character crafts from; a `CraftingStation {kind,
range, recipes}` adds its own table for anyone using it; `world.crafting.register` adds recipes
in code (`useItemTables` sets the table loader). `world.recipes(for:at:)` lists what a character
can use and `craftingProblem(_:station:by:)` says why it can't craft one now.

`world.startCrafting(recipe, quantity:, station:, by:)` checks the recipe, requirements, station
(the given one or the nearest of the recipe's kind in range), materials, money, currencies and
room, then starts a `CraftingJob` that the "items" system advances (`updateCrafting`). Each craft
is one atomic inventory edit through the store when its time is up, checked again then (materials
sold or moved, the station walked away from or a requirement lost end the job with a `failed`
event, and nothing is taken), so nothing can be duplicated or lost; a recipe with no time crafts
the whole quantity in one edit. Crafted gear (not stackable) gets a `crafter` property with the
character's owner. One job per character (`busy`); `cancelCrafting` stops it after the crafts
done. `world.crafting.events(after:)` (`started`, `crafted`, `finished`, `failed`, `cancelled`)
and `stats` (crafts, items consumed and made) follow it. Refusals: `unknownRecipe`,
`missingMaterials`, `noStation`, `requirementsNotMet`, `notEnoughMoney`, `notEnoughCurrency`,
`inventoryFull`, `tooHeavy`, `busy`.

**Weight**: `ItemDefinition.weight` (the item table's `weight` column) per item; a character's
limit is its `carryWeight` stat when it has one, else `Inventory.maxWeight` (0: no limit)
(`world.weightLimit(of:)`, `inventoryWeight(of:)`). Every edit that adds items (grants, loot,
purchases, buyback, crafts, trades, pickups) is refused as `tooHeavy` when it would end over the
limit; edits that only move or remove items never are, so a character over its limit (the stat
dropped) can still unload.

**Currencies**: `Inventory.currencies` holds named currencies beside `money` (honor, tokens…;
`amount(of:)`, the "money" name is `money`). `world.grantCurrency(_:amount:to:)`,
`grantItems(_:money:currencies:to:)` (all in one edit), vendor offers and recipes that cost them;
they're saved with the inventory and sent to the owner in `InventoryUpdate.currencies`.

**Pickups and containers** grant real items: when a character with an `Inventory` interacts, a
`Pickup {item, count}` puts its item in its bags ("money" grants money) and a `Container {items,
money, loot}` grants its items, money and one roll of its `.loot` table (rolled once, on the first
open) in one edit (`world.takePickup`, `openContainer`). With no room or too much weight the
interaction's result is "full": the pickup stays, the container keeps its contents, and the
Interactable's uses aren't spent.

**Networking**: `InventoryRequest` op `craft` (`slot` the recipe, `count` the quantity, `target`
the station) and `cancelCraft` run on the server like the other ops; the owner gets the
inventory updates for each craft and a `CraftingUpdate {recipe, left, done, elapsed, time,
crafting, ended, failure, message}` when its job changes (`NetInventoryClient.crafting`,
`onCrafting`, `craft(_:quantity:station:)`, `cancelCraft()`). The fuzz sends crafts and cancels
too and counts what crafting consumed and made in its conservation check.

**Visual Script** (engine.items): Give Item, Take Item, Count Item, Get Currency, Add Currency, Get
Weight, Craft, Cancel Crafting, Can Craft, Get Crafting, Give Loot Table, Fill Loot (rolls a table
into a Container), Buy From Vendor, Sell To Vendor, and the events On Item Event (the items log)
and On Crafting Event.

**HUD**: the `mmoCrafting` window (`GameplayHUD.openCrafting(station)`, the `toggleCrafting`
button, alternate-click on a unit with a `CraftingStation`) lists recipes bound to
`crafting.recipes` (click crafts one, right-click as many as it can, up to 100) with progress and
a Cancel button; `mmoBags` shows `weightText` and `currencyText` and `mmoVendor` currency
prices. The HUD writes `weight`, `maxWeight`, `weightText`,
`currencies`, `currencyText` and `crafting {station, recipes, recipe, progress, left, text}`.
Networked, crafting goes through `NetInventoryClient`.

### Networking

Server-authoritative, nothing predicted. `NetInventoryServer` (on a `NetServerMessages`) handles
`InventoryRequest {request, op, from, to, slot, count, expect, target, index}` from a client's
player entity: `op` is move, split, equip, unequip, destroy, use, sort, drop, loot, craft or cancelCraft. A request
number at or below the client's last one is refused as `duplicateRequest`; locations, counts and
`expect` are checked by the item rules; then it runs the World API and replies `InventoryReply`
(accepted or the `ItemFailure`, the revision, items removed). After each change, and in
`update()`, the owner alone gets an `InventoryUpdate`: the changed slots, or the whole inventory
when the layout changed (a bag equipped) or on joining. Inventories are owner-only
(`ReplicationAudience.owner`): since ACRO_NEEDS 2 snapshots send `Inventory` only to the owner,
so listing it in `Replicated.components` is safe, but there is no need (the typed updates already
reach the owner, in smaller pieces). List `EquipmentVisuals` (and `CharacterAppearance`) there so others see what a character wears.

`NetInventoryClient` sends requests (`move`, `split`, `equip`, `unequip`, `destroy`, `use`, `sort`,
`drop`, `loot`), filling `expect` from its mirror, and writes the mirror (`inventory`) to its
`player` entity's `Inventory`; the update for a request arrives before its reply.

`InventoryNetTests` runs a server and a client in process at 150 ms each way: the player loots a
dead mob (refused while it lives), equips a sword (+10 strength on the server, others see it in
`EquipmentVisuals`), swaps it for a mace, can't drop the now-soulbound sword, drops cloth, and a
replayed request number is refused; a loot round trip takes 300-400 ms. Then a fuzz: 10,000
requests over 150 ms latency with 20 ms jitter, 5% loss and 5% duplication, up to 24 in flight:
random moves, splits, merges, equips, unequips, drops, loots of ground items, destroys, uses and
sorts at occupied, empty, out-of-range and invented locations, about 300 replayed request numbers
and 200 garbage requests, while the server grants loot about 260 times. Every item is accounted
for (per item, what is in the inventory and on the ground equals what was granted minus what was
destroyed or used), instance ids stay unique, stacks stay within their size, equipment fits its
slots, bag containers match their bags, and the equipment's modifiers, the store and the client's
mirror all equal the server's inventory. A run: 1,686 accepted, 8,020 refused, 294 duplicates,
1,942 updates (3 full), 201 s simulated in 12 s.

### Tools

`item.newTable` (a starter item table), `inventory.get` (items, equipment, counts, the equipment's
modifiers, visuals, log, warnings), `inventory.give` (grants; `table` adds an Inventory),
`inventory.move` (move, split, merge, swap, equip by moving to a slot; `sort: true`),
`inventory.equip` (equip, or `unequip: slot`) and `inventory.remove` (destroy, drop or use);
`crafting.newTable` (starter recipes), `crafting.get` (a table's recipes and warnings, or what a
character can craft now and why not, its job and events) and `crafting.craft` (craft or cancel;
`client` sends it as a network client). `inventory.give` takes `money` and `currencies`;
`inventory.get` reports money, currencies, weight and its limit and the crafting job. In
edit mode each change is one undo step on the Inventory; while playing it changes the live world.
See [MCPTools.md](https://github.com/acro-game-engine/editor/blob/main/docs/MCPTools.md).

## Loot tables, group loot and vendors (ACRO_NEEDS 11)

What mobs drop, how a group shares it, and NPCs that buy and sell. Loot tables are `.loot` files;
a mob with a `LootDropper` rolls one into its corpse's `Loot` when it dies; the tagger's group
shares it by its loot mode (need / greed rolls with a timeout, round robin, master looter, free for
all); quest drops are per player. Vendors are `.vendor` files on a `Vendor` component. Money is one
currency, `Inventory.money`. Everything runs through the item World API, so items and money move
in one atomic, stored edit. Sources: `EngineScene/Gameplay/Loot/` (`LootTable.swift` the format
and rolling, `LootWorld.swift` corpses, groups and rolls, `Vendor.swift`, `LootExamples.swift`),
`EngineAssets/Assets/LootImporter.swift`, `EngineNet/Net/LootNet.swift`, `VendorNet.swift`, tools
in `EditorCore/EditorLootCommands.swift`. Tests: `LootTests`, `LootNetTests`, `LootToolsTests`.

### The `.loot` file

Every key is optional; files are written without the defaults.

```json
{
  "name": "Ogre Boss", "itemTable": "Data/Items.table",
  "rolls": 1, "money": "150-300", "moneyChance": 100,
  "entries": [
    {"item": "wolfPelt", "chance": 60, "count": "1-3"},
    {"pick": 1, "chance": 25, "entries": [{"item": "greatAxe", "weight": 2}, {"item": "signetRing"}, {"weight": 3}]},
    {"table": "Loot/Common Drops.loot", "count": 2},
    {"item": "ogreTusk", "quest": "tusksForTheSmith", "count": {"min": 1, "max": 2}},
    {"item": "apprenticeRobe", "chance": 10, "classes": "mage, priest", "level": "10-20", "requires": "intellect >= 15"},
    {"money": "5-10", "chance": 50}
  ]
}
```

| Key | Meaning |
|---|---|
| `rolls` | Times the entries roll (1) |
| `pick` | 0: each entry rolls its own `chance`; n: n entries are chosen by `weight` (a group's own `pick` works the same) |
| `money`, `moneyChance` | Money (the smallest coin) dropped `moneyChance`% of the time |
| `itemTable` | The item table its ids come from, for warnings only (the looter's inventory table is used) |
| entry `item` / `money` / `table` / `entries` | What it gives: an item, money, another `.loot` (rolled `count` times, nesting up to 8 deep) or a nested group. None of them: "nothing" (a weighted empty choice) |
| `chance` | Percent (100). Not rolled inside a pick group: there `weight` (1) decides |
| `count` | A range: `3`, `"1-3"` or `{"min": 1, "max": 3}` |
| `level`, `classes`, `requires`, `flag`, `quest` | Conditions on the looter: the `level` stat in a range, `Inventory.characterClass`, a stat formula, `world.loot.hasFlag`, `world.loot.hasQuest`. In a pick group, entries whose conditions fail aren't candidates |
| `perPlayer` | Each eligible player rolls it for themselves and gets their own (quest entries are per player too) |
| `properties` | Per-instance data for the dropped item |

`world.loot.hasQuest = { world, player, quest in … }` is the data hook ACRO_NEEDS 12 (quests)
fills; until then nobody has a quest unless the game sets it. Warnings (import, tools, Inspector):
chances outside 0-100, negative weights and counts, ranges backwards, an entry giving two things,
a chance inside a pick group, a pick group without weights, formulas that don't parse, a table that
refers to itself or isn't in the project, items missing from `itemTable`, nesting past 8.

Rolling is pure: `table.roll(for: LootLooter, pass:, random: &LootRandom, resolve:)` (a seedable
SplitMix64) and `table.simulate(rolls:seed:)` (`loot.preview`) for drop rates.
`world.rollLootTable(path, for: player)` rolls a file for chests and rewards (then `grantItems`).

### Corpses, tagging and per-player loot

```swift
let ogre = world.spawn(Transform(), Name("Ogre"), Health(max: 5000, team: "mobs"), MobBehavior(), LootDropper(table: "Loot/Ogre Boss.loot"))
world.setLootGroup(LootGroup(id: "party-7", members: ["char-1", "char-2", "char-3"], mode: .needBeforeGreed, threshold: .rare))
world.loot.hasQuest = { world, player, quest in questLog(of: player).contains(quest) }   // quests (item 12) set it when it is nil
// … the group kills it; the "loot" system fills its Loot:
world.lootItem(from: ogre, index: 0, by: hero)      // an index into what the hero sees: shared items, then its own
world.lootMoney(from: ogre, by: hero)               // split evenly among the group (the looter gets the remainder)
world.chooseLoot(roll: id, .need, by: hero)         // a need / greed / pass roll
world.assignLoot(from: ogre, index: 1, to: "char-3", by: masterLooter)
```

The **tagger** is who may loot: for a mob run by the "mobs" system (`MobBehavior`, ACRO_NEEDS 13)
its tapper (the first unit on its threat table; cleared when it evades and resets), and the corpse
is rolled from its `mobs.onDeath` hook (the "loot" system installs it, keeping a hook the game set).
Any other unit with `LootDropper` and `Health` is tagged by the first player, or player's pet, that
hits it (`world.tagForLoot` for other first contacts) and rolls when its `Health` dies. The tagger's
loot group (or the tagger alone) are the `Loot.looters`; a corpse nobody tagged is anyone's.

On death the table rolls once for the shared contents (conditions checked against the tagger) and
once per eligible member for per-player entries: their items go to `Loot.personal[owner]`, which
only that player sees and may take (the net server never sends them to anyone else). `Loot` now
has `looters`, `personal`, `locked` (instances being rolled for or held for the master looter) and
`money`; `Loot.view(for: owner)` is what a player sees, and loot indices index it.

### Group loot

`LootGroup {id, members (inventory owners), mode, threshold (uncommon), masterLooter}` is the group
as loot sees it. It is derived from the social group (see "Social services" below: invites, a
leader who sets the loot mode and threshold, raids): each zone server's `world.social` writes the
world's `LootGroup` whenever the hub sends a group change, keeping its round-robin turn. A game
without the social services (or a test) can still set one with `world.setLootGroup` or
`loot.group` (a member is in one group).

| Mode | Shared items | At or above `threshold` |
|---|---|---|
| `freeForAll` | Anyone in the group | The same |
| `roundRobin` | Each corpse's items go to the next member in turn | Rolled for |
| `masterLooter` | Anyone in the group | Locked until the master looter gives them out (`assignLoot`) |
| `needBeforeGreed` | Anyone in the group | Rolled for |

A **roll** (`LootRollState`) lasts `world.loot.rollTimeout` (60 s): every group member in the world
chooses need, greed or pass once (`chooseLoot`; need is refused when the item's `classes` exclude
the player's class). When all chose, or the time runs out (missing choices pass), need beats greed
and each contender rolls 1-100; ties roll again; the winner gets the item in their bags, or as
their personal loot on the corpse when the bags are full. If everyone passed, the item is unlocked
for the looters. Each step is a `LootEvent` (`world.loot.events`: rollStarted, choice (with
`timedOut`), rolled, won, allPassed, assigned, money).

### Vendors

```json
{"name": "Blacksmith", "greeting": "Need steel?", "itemTable": "Data/Items.table",
 "items": [{"item": "copperSword", "price": 120},
           {"item": "healingPotion", "price": 25, "count": 5},
           {"item": "signetRing", "price": 200, "cost": [{"item": "wolfPelt", "count": 10}], "stock": 1, "restock": 3600}],
 "buyback": 12, "repairs": true, "repairCost": 1, "sellRate": 1, "range": 6}
```

A `Vendor {file, items}` component sells the file's offers then its own. `price` is money per
purchase, `currencies` other currencies taken per purchase (`{"valeTokens": 5}`, from
`Inventory.currencies`), `cost` items taken per purchase, `count` items per purchase, `stock` purchases before it
sells out (0: unlimited) and `restock` seconds after the first purchase from full until it refills
(per vendor entity, in memory; `world.saveCharacters` / `loadVendorStock` persist it in the records store). `world.buyFromVendor(vendor, index:, quantity:, expect: itemID, by:)`,
`sellToVendor(vendor, at:, count:, expect:, by:)` (the item table's `sellPrice` × `sellRate`; bag
slots only; the item goes on the player's buyback list, the last `buyback` items, kept per player
across vendors; in memory, and with a records store saved per player, in the sale's own transaction
when the store has transactions), `buyBack(from:index:expect:by:)` (the same instance for what it sold
for) and `repairAtVendor(_:by:)` (`repairCost` per missing durability point, equipped and in bags;
`repairCost(of:at:)`). `world.grantMoney` / `takeMoney` change money alone. New refusals:
`notEnoughMoney` (money or cost items), `notEnoughCurrency`, `outOfStock`, `cannotSell`, `noVendor`, `noRoll`,
`cannotRoll`. `world.vendors.stats` is the ledger (bought, cost taken, sold, bought back,
discarded off the buyback list, money in and out, `currencyIn` by currency).

### Networking

Server-authoritative; nothing predicted. `NetLootServer` (with the `NetInventoryServer`, so
inventory updates go out before replies) handles `LootRequest {request, op, corpse, roll, choice,
index, expect, to}`: `open` a corpse's window (`LootWindow`: the items this player sees, which are
locked or personal, the money; sent again whenever it changes, closed when the corpse is gone),
`close`, `money`, `choose` and `assign`; replies `LootReply`. Items are taken with the inventory's
`loot` request (an index into the window). Group events go to the members (inventory owners
mapped to clients) as `LootRollStart` (item, quality, timeout, members), `LootRollChoiceMade`,
`LootRollValue`, `LootRollEnd` (winner, or empty when everyone passed) and `LootNotice` (master
looter assignments, money shares). `NetLootClient` keeps `window`, `rolls`, `finished`, `values`,
`choices`, `notices`. `NetVendorServer` / `NetVendorClient` do the same for `VendorRequest {op:
open, close, buy, sell, buyback, repair}`, `VendorReply` (money changed and the balance) and
`VendorWindow` (offers with stock, the player's buyback list, the repair cost). Requests are
numbered per client: a replayed number is refused. `InventoryUpdate` carries `money` in deltas.

`LootNetTests` is the "done when": five clients in process at 150 ms latency, a needBeforeGreed
group with threshold rare. The rogue tags the boss, the group kills it; both roll starts reach all
five 150-250 ms later; looting the rolled item is refused; on the epic axe the tank and the fury
need, the mage's need is refused (a warrior axe) so it greeds, the priest passes and the rogue never
answers; on the ring four pass. At the 10 s timeout the rogue passes, only the needers roll, all
five hear the same winner, and exactly one player has the axe on the server and in the client
mirrors (none left on the corpse). The ring, passed by all, is free: the fury loots it. The priest
(on the quest) sees the tusk; the fury doesn't and can't take it. The money splits five ways (200
each, mirrors included). Then a fuzz: 3,000 vendor requests over 150 ms with jitter, 5% loss and
5% duplication, up to 12 in flight, ~4% replayed numbers: random buys (also at bad indices),
sells (of anything, at bad slots, stale), buybacks and repairs while the server wears and equips
helms. Per item, bags + equipment + buyback equal the start plus purchases minus item costs and
buyback overflow; money equals the start minus what was paid plus what was earned; instance ids
are unique; the client's mirror and buyback window equal the server's. A run: 219 purchases, 333
sales, 121 buybacks, 75 repairs, 2,135 refused, 117 replays refused, 125 s simulated in 4 s.
`LootTests` also fuzzes 5,000 trades on the World API, checking conservation after each one.

### Tools

`loot.new`, `loot.get`, `loot.set`, `loot.edit` (top-level fields, entries by path "0" or "1.2",
add into a group), `loot.preview` (drop rates over N rolls, as a looter or anyone, shared or
personal part), `loot.examples` (Wolf, Common Drops, Ogre Boss, Class Loot); `vendor.new`,
`vendor.get`, `vendor.set`, `vendor.edit`, `vendor.examples` (General Goods, Blacksmith); while
playing `loot.group`, `loot.state` (groups, rolls, events, a corpse; can make a roll choice) and
`vendor.trade` (offers, buy, sell, buyback, repair as a player). The Inspector shows a `.loot`
file's summary, entries, warnings and a **Preview 1000 Rolls** button, and a `.vendor` file's
offers and warnings; there is no editing form yet (use the tools or the JSON). See
[MCPTools.md](https://github.com/acro-game-engine/editor/blob/main/docs/MCPTools.md).

## MMO NPC behavior (ACRO_NEEDS 13)

Mobs that aggro, pull as packs, leash and reset, flee, patrol, respawn, and boss encounters.
Sources: `EngineScene/Gameplay/NPC/` (`MobBehavior.swift` the component and `world.mobs`,
`MobSystem.swift` aggro / social aggro / leash / evade / flee, `Spawner.swift`,
`EncounterArea.swift`), `EngineAssets/Assets/SpawnerImporter.swift` (`.spawner` files, `.path`
patrol routes), `Engine/Gameplay/MobLeaves.swift` (behavior tree leaves, the stock "MMO Mob"
tree), `Engine/VisualScript/VisualScriptMobNodes.swift`, tools in
`EditorCore/EditorMobCommands.swift`, Scene view gizmos in `EditorCore/MobGizmos.swift`. Tests:
`MobTests`, `MobToolsTests`. `addGameplay` adds the "mobs" system after "targeting".

### Mobs

A `MobBehavior` component makes a unit (it has `Health`) an MMO mob; it gets `Threat` and
`Target` on its first update when it has none (give them to prefabs that can be hit on the frame
they appear).

| Key | Default | What it does |
|---|---|---|
| `aggressive` | true | Pulls hostile players in its aggro radius (off: only fights back) |
| `aggroRadius`, `aggroPerLevel`, `aggroMin`, `aggroMax` | 10, 1, 5, 30 | Radius at equal level, minus `aggroPerLevel` m per level the player is above it (plus per level below), clamped |
| `lineOfSight` | true | Only pulls units it can see (`targeting.lineOfSight`) |
| `aggroOnNPCs` | false | Also pulls hostile NPCs (guards and wolves) |
| `level` | 0 | Its level when it has no `level` stat |
| `group`, `assistRadius` | "", 0 | Social pack id; friendly idle mobs within `assistRadius` also join |
| `leashDistance`, `leashTime` | 60, 15 | Evade beyond this far from home, or after this long without getting at its victim (0: never) |
| `evadeSpeed`, `evadeTimeout` | 0, 10 | Run-home speed (0: 1.5 × walking speed); snapped home after this long |
| `fleeChance`, `fleeHealth`, `fleeTime`, `fleeHelpRadius` | 0, 0.2, 5, 15 | Chance (once per fight) to flee below the health fraction, for how long, and who it calls |
| `patrolPath`, `patrolWait` | "", 2 | A `.path` (or a route in `world.mobs.routes`) it walks while idle, pausing at control points |
| `usePerception` | false | With a `Perception` component, pulls only units its perception is aware of (`awareThreshold`: seen in its cone, or heard), still within the aggro radius, instead of the all-around `lineOfSight` test ([NPC perception](#npc-perception-and-brains-roadmap-7b)) |

- **Home** is where it first stood or was spawned; a patroller's home is where it was pulled.
- **Aggro**: an idle, aggressive mob pulls the nearest player (or a player's pet) whose reaction
  to it is **hostile** (neutral factions never aggro), within its aggro radius and in sight. A
  unit's level is its `level` stat (`Attributes`), else `MobBehavior.level`; without a level on
  both sides the radius is `aggroRadius`. A pull puts the unit on the mob's threat table, so
  threat, combat state and the behavior tree's target take over (Targeting above).
- **Social aggro**: when a mob gets a threat table (aggro, a hit, a debuff), every idle mob of
  its `group` and every friendly idle mob within `assistRadius` gets the same enemies (`assisted`
  events). Allies don't call further. `world.callForHelp(mob, radius:)` does it from code.
- **Leash and evade**: farther than `leashDistance` from home, or `leashTime` seconds without
  progress (not in melee range, not closer than its best by 0.5 m, not casting), or when its fight
  ends (the table empties because everyone died or dropped), it **evades**: threat cleared, cast
  cancelled, target dropped, immune (`Health.invulnerableRemaining`, so hits and spells do
  nothing), and it runs home: the tree's `returnHome` leaf walks it (navmesh, crowd), else the
  system moves it straight. Home (within `world.mobs.homeRadius`, 1 m) or after `evadeTimeout`
  it **resets**: snapped home, full health, pools full (decaying pools like rage to their
  `toward`), auras removed, cooldowns, charges, GCDs and lockouts cleared, its behavior tree
  restarted. `world.startEvade(_:)` and `world.resetMob(_:)` do it from code.
- **Fleeing**: once per fight, below `fleeHealth` it rolls `fleeChance`; on success it runs from
  its victim for `fleeTime` seconds (the `fleeLowHealth` leaf, else straight), calling friendly
  mobs within `fleeHelpRadius`, then fights again.
- **Death**: a `died` event with the unit that tapped it (the first on its table), and
  `world.mobs.onDeath(world, mob, tapper)`: the hook the "loot" system rolls a `LootDropper` corpse from (ACRO_NEEDS 11; it keeps a hook the game set).

`world.mobState(of:)` (mode `idle`, `fighting`, `fleeing`, `evading`, `dead`; home; evade
reason), `isEvading`, `mobHome`, `aggroRadius(of:against:)`, `aggroCandidate(for:_:)`,
`unitLevel`, `isPlayerUnit` (`world.mobs.isPlayer` overrides who counts as a player).
`world.mobs.events` logs `pulled`, `assisted`, `calledForHelp`, `fled`, `evade`, `reset`,
`died`, `spawned`, `rareSpawned`, `encounterStart`, `encounterPhase`, `encounterWipe`,
`encounterWon`.

### Behavior tree leaves and the stock tree

`addGameplay` registers these custom leaves (`{"type": "custom", "leaf": "<name>"}`) and the
stock tree **"MMO Mob"** in `BehaviorTreeLibrary`, so `BehaviorTreeRunner(tree: "MMO Mob")`
works without a file; `behavior.new {preset: "mmoMob"}` writes it as a `.behavior` to edit.

| Leaf | Does |
|---|---|
| `inAggroRange` | Succeeds when a hostile player is in the aggro radius; writes it to `key` and pulls it (`pull`) |
| `hasThreatTarget` | Writes the threat victim to `key` (target); fails with no threat or while evading |
| `castAbility` | Casts `ability` (else blackboard `ability`, an `.ability` file) at the threat target: running while casting, failure out of range; without an ability, a melee swing (`damage` every `cooldown` s within `range`) through `applyDamage`, so threat and combat work |
| `leashCheck` | Succeeds while evading (starting the evade beyond `leashDistance`) |
| `returnHome` | Runs home while evading |
| `fleeLowHealth` | Running while the mob flees |
| `patrolPath` | Walks `path` (else `patrolPath`) from the nearest point, pausing `wait` s at control points; loops closed paths, goes back and forth on open ones |
| `callForHelp` | Calls friendly idle mobs within `radius` and its group into the fight |

```
selector
  sequence(leashCheck, returnHome)             evade
  fleeLowHealth
  sequence(hasThreatTarget, selector(castAbility, chase))
  patrolPath
  wait 0.5
```

### Spawners

A `Spawner` component on an entity (or a `.spawner` file it names in `asset`, shared by many)
keeps `count` copies of a prefab alive around it:

```json
{"prefab": "Mobs/Wolf.prefab", "count": 3, "radius": 6, "respawnTime": 120,
 "minLevel": 10, "maxLevel": 12, "group": "wolves-north", "patrolPath": "Paths/Ridge.path",
 "rare": {"prefab": "Mobs/OldGreyMuzzle.prefab", "chance": 0.1, "timer": 1800, "points": [[20, 0, 4]]},
 "dynamicRespawn": {"radius": 60, "perPlayer": 0.1, "threshold": 1, "minimum": 0.25}}
```

Every key is optional (`count` 1, `radius` 5, `respawnTime` 300, `behavior` "MMO Mob").
Spawns appear at `points` in turn (offsets from the spawner, skipping points taken by a living
spawn), else at random spots in `radius`. Each gets `MobBehavior` (unless the prefab has one),
`Threat`, `Target`, the spawner's `group` and `patrolPath`, a level from `minLevel...maxLevel`
(`MobBehavior.level`, and the `level` base stat with `Attributes`), and the `behavior` tree when
the prefab has no `BehaviorTreeRunner`. A dead spawn's corpse stays until its slot respawns
`respawnTime` seconds later (unless `Health.removeAfter` removes it first); **dynamic respawn**
runs that timer faster with players within `radius`: × 1 / max(`minimum`, 1 − `perPlayer` ×
(players − `threshold`)). **Rares**: once the rare's `timer` has passed (from the start or its
last death), each (re)spawn rolls `chance`; on success the rare spawns instead (WoW-style
placeholders) at one of its `points`, else the slot's spot; one rare at a time.
`world.spawnerStatus(_:)`, `spawnerSpots(_:)`, `resetSpawner(_:)`. Prefabs are spawned by
`world.mobs.templates[name]` (code), `world.mobs.spawnPrefab`, else `abilities.spawnPrefab`
(project prefabs, set by `addGameplay`).

### Boss encounters

An `EncounterArea` (a cylinder: `radius` around its entity, `height` above and below, 0: any)
names a `boss`, `doors` (names of entities with a `Door`), `phases` (boss health percents) and
`pullAdds`. When the boss gets a threat table the encounter **starts**: doors close and lock,
every living player inside goes on the boss's table (in combat; latecomers too), the mobs and
spawners inside are remembered as adds (pulled with `pullAdds`). Each phase threshold the boss
falls below logs `encounterPhase` once (Visual Script "On Mob Event", kind `encounterPhase`,
`value` the percent) for scripted phases. A **wipe** (every player in the fight dead or out of
the area, or the boss leaving combat alive) resets it: boss reset home, adds revived and reset,
spawners inside respawned, doors opened as they were. The boss dying **wins** it (doors open,
`encounterWon`). `world.encounterStatus(_:)`, `resetEncounter(_:)`.

**Enrage timer**: `enrage` seconds after the pull (0: none) the boss enrages (`encounterEnrage`,
`EncounterRuntime.enraged`): everything it deals is multiplied by `enrageMultiplier` (5) until the
wipe or its death (`world.mobs.damageMultipliers`, applied in `applyDamage`). **Lockouts**: in a raid
instance the players in the fight when the boss dies are saved to that copy for this boss
(`lockoutID`, else the boss's name; `world.encounterLockoutID(_:)`) until the weekly reset; a saved
copy made again starts with the encounter won and the boss gone (`world.completeEncounter(_:)`).
See "Instances, lockouts and PvP" below.

### At server scale: the unit grid and sleep zones (ACRO_NEEDS 6)

Nothing in the gameplay systems scans every unit any more. `World.unitGrid` (EngineScene,
UnitGrid.swift) puts every entity with `Health` on a 16 m grid on the XZ plane, built at most
once per stage run (on the first query: one build per server tick for every system below; a
system called outside `world.update` builds it once per call), and `world.unitsNear(point,
radius:, playersOnly:)` returns the units within reach, sorted by entity index. It is a superset
(positions as built, `slack` 2 m further: units move during the stage), so callers check exact
distances on live positions; a unit spawned or teleported during the stage is found from the
next one. Its users: a mob's aggro check (`aggroCandidate`: players within the largest radius
its aggro can have, or all units with `aggroOnNPCs`), social aggro by radius (`callForHelp`;
a pack by `group` still walks every mob, once per pull), tab-targeting candidates, area abilities
(`abilityTargets`: unit radius, ground, cone and line reach), a staying pet's target, a
spawner's dynamic respawn (`playersNear`), encounter areas' players and the audience of say, yell
and emote (`SocialNode.chat`). Group quest credit and loot were already walks over the group's members.

**Behavior tree LOD** (`World.behaviorLOD`, `BehaviorLODSettings`): trees within `fullRadius`
(60 m) of a player, or whose mob is fighting, fleeing, evading or has a threat table, tick at
their own rate; up to `sleepRadius` (150 m) at `reducedRate` (2 Hz, still moving every frame);
beyond, they sleep: no tick, no movement, out of crowd avoidance, until a player comes within
`sleepRadius` or something pulls them. `world.behaviorLODStats` counts each level on the last run.
Exported dedicated servers (`GameServer`) turn it on, and set `World.animationPoses = .gameplay`:
animators advance (time, transitions, animation events) but only those with a `Hitbox` or
`Hurtbox` on a bone are sampled and posed. The editor and games keep both off (`nil`, `.all`).

### Visual Script

"On Mob Event" (config `kind`; outputs `kind`, `other`, `value`, `text`) on a mob, spawner or
encounter area; "Evade", "Call For Help", "Reset Encounter", "Get Mob State".

### Tools

`spawner.new` (place a spawner with settings, or a new or existing `.spawner` file),
`spawner.get` (settings, spots, warnings; while playing alive count, slots, players near, current
respawn time, the rare), `spawner.set` (merge keys; a spawner using a file changes the file),
`spawner.preview` (respawn time for 0…N players, kills per hour, level range, the rare's expected
wait), `mob.get` (mode, home, distance from it, evade reason, level, victim, events; with `unit`
the aggro radius against it, distance, reaction and whether it would pull it), `encounter.get`
(phase, players, adds, phases passed, wipes, lockout id, enraged, warnings). The Scene view draws spawners' radius and
points (rare points gold), encounter areas, and selected mobs' aggro radius and leash circle. See
[MCPTools.md](https://github.com/acro-game-engine/editor/blob/main/docs/MCPTools.md).

## NPC perception and brains (Roadmap 7B)

NPCs that notice things and decide what to do about them. **Perception** (EngineGameplay
NPC/Perception.swift, run by the behavior tree system: EngineRendering AI/PerceptionRuntime.swift)
gives an NPC a sight cone, hearing and a memory that fades; it fills the NPC's blackboard, where
behavior trees and brains read it. **Brains** (`.brain` files, EngineAssets Assets/Brain.swift;
EngineRendering AI/BrainRuntime.swift) are utility AI and goal-oriented planning (GOAP) on top of
behavior trees: they pick which tree (or subtree) to run.

### Perception

`Perception` on the NPC:

| Key | Default | What it does |
|---|---|---|
| `sightRange`, `fov` | 15, 110 | Meters it sees, inside a cone of `fov` degrees about its forward (-Z) |
| `nearRange` | 1.5 | Meters within which it notices things all around, behind it too |
| `eyeHeight`, `lineOfSight` | 1.6, true | Where it looks from; colliders between its eyes and a target hide the target |
| `sightGain` | 2 | Awareness per second of a fully visible target up close (half that at the edge of sight) |
| `hearing`, `occlusion` | 1, 0.5 | Multiplies how far sounds carry to it (0: deaf); behind a wall a sound carries this fraction as far |
| `memory` | 10 | Seconds for full awareness of something it no longer senses to fade away |
| `alertThreshold`, `awareThreshold` | 0.3, 0.8 | Awareness at which it is suspicious (investigates), and sure (fights) |
| `team` | "" | Ignores targets on this team (empty: its `Health` team) |
| `tickRate` | 10 | Updates per second (0: every frame), staggered by entity so hundreds don't update on the same frame |

`PerceptionTarget` makes an entity something NPCs see: `visibility` (1 normal, 0.3 sneaking, 0
invisible) scales how fast it is noticed, `height` is where eyes aim, `team` as above.

- **Sight**: a target in the cone (or within `nearRange`), in range, alive and not on its team,
  and not behind a collider, raises the NPC's awareness of it by `sightGain × visibility ×
  closeness` per second, up to 1.
- **Hearing**: `world.reportSound(at:loudness:source:tag:)` makes a sound that carries `loudness`
  meters (times each NPC's `hearing`, shortened by `occlusion` behind walls). Hearing one sets
  awareness of its source (or of the spot, for a sound with no source) to at least 0.5…1, louder
  and nearer being higher. The behavior tree system also reports every non-looping `AudioEmitter`
  on the "sfx" bus as it starts playing, `world.perception.audioLoudness` (20) meters at volume 1;
  its entity is the source when it has a `PerceptionTarget`. 0 turns that off.
- **Memory**: what it no longer senses fades by 1 / `memory` per second and is forgotten at 0; the
  dead and despawned are forgotten at once. It keeps the 8 stimuli it is most aware of.
- Line of sight is `targeting.lineOfSight` when the world has it (`addGameplay`; bodies of units
  don't block), else a physics raycast from the system's physics world, else nothing blocks.

`world.updatePerception(dt:lineOfSight:)` runs it (the behavior tree system calls
`world.runPerception(dt:physics:)` every frame before trees and brains tick). The result is
`PerceptionState` (not saved; `world.perceptionState(of:)`): `stimuli` most aware first (source,
sense, last known position, awareness, whether in sight now, the sound's tag), `awareness`,
`awareness(of:)`, `sees(_:)`, `strongest(_:atLeast:)`. `world.perception.stats` counts the last
run's updates, cone tests, line-of-sight tests and sounds heard. Everything is ordered by entity
and has no randomness, so replays perceive the same.

Each NPC that updated gets these blackboard values (`PerceptionBlackboard`):

| Key | Value |
|---|---|
| `awareness` | Its highest awareness, 0…1 |
| `perceivedTarget` | The entity it is most aware of (removed for a sound with no source, or nothing) |
| `lastKnownPosition` | Where that was last sensed (removed once forgotten) |
| `heardPosition` | Where the most aware sound it remembers came from |
| `seesTarget` | Something is in sight with awareness at or above `alertThreshold` |
| `suspicious`, `alerted` | Awareness at or above `alertThreshold`, `awareThreshold` |

Behavior trees have two nodes for it: **`perceive`** (condition: something at `level` aware,
alert or any, through `sense` any, sight or hearing, optionally `seen` now; writes it to `key`
and its position to `positionKey`) and **`search`** (walks to seeded random reachable spots within
`radius` of the position at `key`, pausing `pause` s at each, for `seconds`). `MobBehavior`'s
`usePerception` makes MMO aggro use it (Mobs above).

### Brains

A `.brain` file (every key optional) is either kind:

- **utility**: every action's score is its `weight` times the product of its considerations
  (compensated for their count, so many considerations don't drag every score to 0); the best
  runs. Actions on cooldown or with unmet `preconditions` score 0; the running action's score is
  multiplied by 1 + `momentum` so close scores don't flip back and forth; `randomness` adds
  seeded noise to vary similar NPCs; a non-`interruptible` action runs until its tree finishes.
- **goap**: each goal is scored (`priority` times its considerations) and the most wanted unmet
  one with a plan is pursued. `BrainPlanner.plan` is A* from the blackboard's facts over the
  actions' `preconditions` and `effects` (cheapest by `cost`, within `maxPlanLength` steps and
  `maxPlanNodes` states; ties go to the earlier action). The plan's actions run in turn; a failed
  step, a step whose preconditions no longer hold, another goal winning, or `replanInterval`
  plans again (keeping the running action when the new plan starts with it). A goal with `loop`
  is a standing goal (patrol): once met, its condition keys are cleared and it is planned again.

A consideration is `{input, min, max, curve, slope, exponent, shift, offset, threshold, points,
invert, target, name}`: the input (a blackboard key: numbers as they are, true 1, false and
unset 0, anything else 1; or a built-in: `@awareness`, `@distance` to the key `target`, `@health`
fraction, `@random`, `@running` seconds, `@idle` seconds since the action ended, `@current`) is
mapped to 0…1 between `min` and `max` and through the curve: `linear`, `polynomial`, `logistic`,
`logit`, `step` (1 at `threshold`) or `points` ([[x, y]…]).

Each action runs a behavior tree with the NPC's `BehaviorTreeState` (one blackboard for the brain
and its trees): `tree` (a `.behavior` file, or a tree in `BehaviorTreeLibrary`) and `node` (only
that node's subtree), or `nodes` written inline. One with neither is instant. `set` values are
written when it starts, `effects` when it succeeds. Facts compare blackboard values: true/false
(unset is false), numbers (unset is 0), text, null (unset).

```json
{"kind": "goap", "tickRate": 5,
 "actions": [
   {"id": "chase", "nodes": [{"id": "c", "type": "chase", "target": "perceivedTarget", "stopDistance": 1.5}],
    "preconditions": {"seesTarget": true}, "effects": {"inReach": true}},
   {"id": "attack", "tree": "AI/Fight.behavior", "node": "melee",
    "preconditions": {"inReach": true}, "effects": {"intruderDown": true, "inReach": false}}],
 "goals": [{"id": "takeDown", "priority": 10, "considerations": [{"input": "seesTarget", "curve": "step"}],
            "conditions": {"intruderDown": true}, "loop": true}]}
```

`BrainRunner` (`brain`, `target`, `speed`, `blackboard` overrides, `avoidance`, `radius`, `seed`)
runs one in play mode and built games: the behavior tree system decides `tickRate` times a second
(and at once when an action ends) and ticks the current action's tree, with the trees' movement,
navigation, crowd avoidance and LOD (reduced LOD caps the decision rate). An entity with a
`BehaviorTreeRunner` too runs only the tree. Brains are found in `BrainLibrary` by name, then as
`.brain` assets, re-read when reimported. Decisions are seeded (`seed`, else the entity), so a
run repeats. `BrainState` (`world.brainState(of:)`, not saved) has the last decision's `scores`
(each consideration's input and score), the `action`, the `goal`, `plan` and `planStep`, and
recent switches (`history`). `Brain.evaluate(facts:builtins:)` scores a brain without a world;
`Brain.validate(tree:customLeaves:)` reports problems (unknown inputs and curves, missing trees
and nodes, goals nothing can meet). Presets (`Brain.preset`): `guard` (utility: patrol,
investigate noises, search the last known position, chase and attack), `goapGuard` and `worker`.

Hundreds of NPCs: perception updates 10 times a second staggered by entity, finds targets through
a 16 m grid when there are more than 32, and brains decide 4 to 5 times a second. Measured in
`BehaviorTreeTests/brain7BHundredsOfGuardsStayFast` (324 guards with perception and the guard
brain, 4 moving targets, no physics), see [Tools.md](../Tools.md) for the numbers.

The editor's Brain tab, `brain.*` tools and Scene view cones are in the editor's
[Builders.md](https://github.com/acro-game-engine/editor/blob/main/docs/Builders.md) ("Brain Builder").

## Quests, objectives and per-player phasing (ACRO_NEEDS 12)

Quests from `.quest` files, each player's quest log in a store, objective credit from kills,
loot, interactions, places and events, turn-in rewards, chains, and entities only some players
see. Sources: `EngineScene/Gameplay/Quests/` (`QuestDefinition.swift` the format,
`QuestStore.swift` per-player records and stores, `QuestWorld.swift` the World API and the
"quests" system, `Phase.swift` phasing, `QuestExamples.swift`), `EngineAssets/Assets/QuestImporter.swift`
(the importer, project checks, `useQuests(from:)`, the dialogue bridge), `EngineNet/Net/QuestNet.swift`,
tools in `EditorCore/EditorQuestCommands.swift`. Tests: `QuestTests`, `QuestToolsTests`.

### The `.quest` file

```json
{"id": "wolfCull", "title": "Wolf Cull", "description": "Thin the pack.", "giver": "Ranger Ilsa", "next": "peltsForIlsa",
 "objectives": [{"type": "kill", "target": "Wolf", "count": 5, "text": "Wolves slain"}],
 "rewards": {"xp": 250, "money": 40, "choices": [{"item": "copperSword"}, {"item": "buckler"}], "reputation": {"hunters": 100}}}
```

| Key | Meaning |
|---|---|
| `id` | What everything else calls it (loot `quest` entries, `Phase.quest`, dialogues, `prerequisites`, `next`); the file name when empty |
| `title`, `description`, `summary`, `completion` | Texts for the giver, the log and the turn-in |
| `itemTable` | For warnings (players use their own inventory's table) |
| `giver`, `turnIn` | The NPCs (a `Name`, any case, or a `Tag`); `turnIn` defaults to the giver; both empty: anywhere |
| `dialogue` | A `.dialogue` with `quest.accept` / `quest.turnIn` event nodes for it (checked) |
| `objectives` | See below |
| `prerequisites` | Quest ids the player must have turned in |
| `level`, `classes`, `factions`, `flags`, `requires` | The `level` stat; `Inventory.characterClass`; `Health.team`; game flags (`"!name"`: must not have); a stat formula |
| `next`, `autoAcceptNext` | The chain's next quest; accept it at turn-in without a second conversation |
| `repeatable`, `daily` | Again after turning in; once per UTC day |
| `shareable` | Group members can be offered it (default true) |
| `rewards` | `xp`, `money`, `items`, `choices` (one is picked at turn-in), `reputation` {faction: amount}, `loot` (a `.loot` rolled for the player), `flags` (set at turn-in) |

Objectives (`count` 1, `text` for the log, `optional`, `groupCredit` true):

| `type` | Done when |
|---|---|
| `kill` | `count` units matching `target` died with the player (or its pet) as killer: the mobs system's tapper (`mobs.onDeath`), else the killing `Health` hit. Group members within `groupCreditRange` (100 m) of the corpse count it too |
| `collect` | `count` of `item` are in the bags (counted live; taken at turn-in unless `keep`) |
| `gather` | The player used `count` interactables matching `target`; with an `item`, each use also grants one |
| `interact` | The player used `count` entities matching `target` |
| `deliver` | `count` of `item` handed to the NPC `target`: when the player uses that NPC, or at turn-in when it is the turn-in NPC |
| `escort` | The NPC `target` came within `radius` of `area` while the player was within `range` (30 m) of it; its death fails the quest |
| `reach` | The player came within `radius` (5 m) of an `area` entity or a `position` |
| `useItem` | The player used `item` (`world.useItem`) `count` times, near `area` when given |
| `event` | `world.questEvent(event, by: player)` was fired `count` times (game code, Visual Script) |

A `target` or `area` matches an entity by its `Name` (any case), a `Tag`, or, for a mob a spawner
made, the spawner's prefab path or file name (`"Mobs/Wolf.prefab"` or `"Wolf"`).

### Per-player state and stores

A player's quests are one `PlayerQuests` record keyed by `Inventory.owner`: `log` (accepted quests,
each with `status` active / ready / failed, a count per objective and deliveries made), `completed`
(times turned in), `lastCompleted` (dailies) and `flags`. Every change is one commit to
`world.quests.store`, a `QuestStore` (`load(owner:)`, `commit(_:expectedRevision:reason:)`, refused
when the stored revision moved on): `MemoryQuestStore`, `SaveGameQuestStore(saves:slot:)` (a
`SaveGames` slot rewritten atomically) and `PostgresGameStore` (EngineDB). If the store
refuses, the request is refused and nothing changes. The log holds `quests.logLimit` (25) quests.

```swift
world.quests.store = try SaveGameQuestStore(saves: saves)
world.acceptQuest("wolfCull", by: hero, from: ilsa)          // requirements, room, at the giver (npcRange 6 m, in phase)
world.questStatus("peltsForIlsa", for: hero)                 // unavailable, available, active, ready, failed, done
world.turnInQuest("peltsForIlsa", choice: 1, by: hero, at: ilsa)
world.shareQuest("wolfCull", by: hero)                       // offers it to group members near (they accept without the giver)
world.abandonQuest("escortTobin", by: hero)
world.questEvent("banditCampBurned", by: hero)               // a custom objective
world.setQuestFlag("metIlsa", for: hero)                     // phasing, prerequisites, loot flags
world.creditInteraction(lever, by: hero)                     // Engine's interaction system calls it
```

**Turn-in** checks the quest is ready, the player is at the turn-in NPC (alive, within `npcRange`,
in the player's phase) and the reward choice; then, in one inventory edit, it takes collected
items (unless `keep`) and deliveries due at turn-in and gives the reward items, the choice, money
and a `rewards.loot` roll. The edit is dry-run first (full bags refuse with `inventory`, changing
nothing), the quest record is committed, then the edit; if the edit still fails the record is put
back. Experience goes to the `xp` pool when the player has one, else to the `xp` base stat
(`quests.xpStat`); reputation to the `reputation.<faction>` base stat (a placeholder until a
reputation system exists). `QuestFailure`: unknownQuest, noPlayer, requirementsNotMet,
alreadyInLog, alreadyDone, logFull, notInLog, notReady, notNearNPC, badChoice, inventory,
notShareable, storeFailed, duplicateRequest, notAuthority.

The **"quests" system** (`addGameplay`, after "loot"; `world.updateQuests()`) installs the hooks:
loot's `hasQuest` (a player on the quest that still needs drops: in the log, not failed, a collect
or deliver objective not full) and `hasFlag` (the player's flags), when the game hasn't set them,
and kill credit from `mobs.onDeath` (keeping a hook set before). Each frame it credits killing
`Health` hits of units the mobs system doesn't run, item uses (the item log), and refreshes loaded
players' collected items, places and escorts. Events: `world.quests.events` (accepted, abandoned,
progress, ready, failed, turnedIn, offered, flag, refused).

**Groups**: shared kill credit and sharing use the world's `LootGroup`, which the social services
derive from the player's group (see "Social services").

### Dialogue

`.dialogue` event nodes act on quests: `quest.accept` {quest}, `quest.turnIn` {quest, choice},
`quest.abandon`, `quest.share` and `quest.event` {event}. `world.connectQuestDialogues(player:)`
(after `addDialogueSystem`) returns a `QuestDialogueBridge` that runs them as that player with the
NPC whose `DialoguePlayer` sent them (so the giver and turn-in checks apply) and keeps text
variables `quest.<id>` (`unavailable`, `available`, `active`, `ready`, `failed`, `done`) in the
dialogue system for conditions such as `quest.wolfCull == "ready"` (call `update()` each frame;
declare the variables in the dialogue so a conversation loaded later starts with them). A network
client passes `send:` to forward each action to `NetQuestClient` instead.

### Phasing

A `Phase` component makes an entity (and its children) exist only for players who meet every
condition it gives: `quest` with `state` (`inLog`, `notInLog`, `active`, `ready`, `turnedIn`,
`notTurnedIn`, `accepted`, `notAccepted`), `flag` (`"!name"`: must not have), `requires` (a stat
formula); `showToNPCs` (true) for units that aren't players. `world.isVisible(entity, toPlayer:)`
answers it (then any `quests.visibilityRules` a game adds), and `world.phasedOut(for:)` lists the
phased entities a player can't see.

```json
{"Name": "Old Brann", "Phase": {"quest": "peltsForIlsa", "state": "turnedIn"}}
```

On the server, out-of-phase entities don't exist for that player: the interaction system neither
focuses nor uses them (and credits nothing), `setTarget` refuses them (`gone`), tab-targeting skips
them, unit-targeted casts refuse them (`invalidTarget`), mobs don't aggro players they aren't
phased for, corpses can't be looted, quest NPCs out of phase don't count as the giver or turn-in
NPC, and `NetQuestServer` refuses `interact` on them.

**Relevance:** replication must not send a phased entity to a client whose player can't see it.
Per-client relevance is ACRO_NEEDS 2 (interest management), which isn't on main yet; it must call
`world.isVisible(entity, toPlayer: player)` for each candidate entity and the client's player
entity (`NetServerMessages.players[client]`) and drop those that return false (and re-send them
when it turns true). Until then `NetServer` sends every `Replicated` entity to everyone, so a
phased NPC that is `Replicated` is visible on every client, but the server ignores it for players
out of phase.

### Networking

Server-authoritative, nothing predicted. `NetQuestServer` (with `NetInventoryServer`, so reward
items reach the mirror before the reply) handles `QuestRequest {request, op, quest, npc, choice}`:
`accept`, `abandon`, `turnIn` (with the reward choice), `share` and `interact` (an entity within
reach and in phase: interact, gather and deliver credit). Each is checked by the World API above;
request numbers must increase (a replay is refused as `duplicateRequest`), quest ids are capped at
128 bytes, the default rate limit is 10 per second. It replies `QuestReply` (accepted or the
`QuestFailure`, message, what was granted) and sends the owner, and only the owner,
`QuestLogUpdate` (log, progress, completed, flags) whenever the record changes (kills, loot,
places included); `QuestOffer` goes to group members a quest was shared with. `NetQuestClient`
sends requests (`accept`, `abandon`, `turnIn`, `share`, `interact`), keeps `record` and `offers`,
and mirrors the record into the client world's `world.quests` (`isAuthority = false`), so
`questStatus` and the dialogue bridge work on clients. Call `update()` on the server after each
frame.

`QuestToolsTests.aNetworkedSessionCompletesTheChainWithPhasing` is the "done when": an agent
makes `Data/Items.table`, `Loot/Wolf.loot` (a per-player pelt entry for the quest) and three
quests over MCP (`quest.new`: kill three wolves → collect four pelts → deliver them to Old Brann,
who has `Phase {quest: "peltsForIlsa", state: "turnedIn"}`); a server world reads them from the
project and two clients connect over a loopback link with 80 ms latency, 20 ms jitter and 5% loss.
The hero accepts at Ilsa (the second quest is refused until the first is done), kills wolves on the
server (its log updates arrive, the other client is sent nothing), turns in, accepts step 2,
kills wolves whose pelts drop only for it and loots them through `LootWindow`s, is refused a
turn-in without a reward choice, turns in for the buckler, and only then is Brann visible to it
(not to the other player, whose `interact` on him is refused). It accepts step 3, is refused at
Ilsa, turns in to Brann: the server, the store, the client's mirror and its inventory mirror agree
(the pelts gone, buckler and pack in the bags, 950 xp, 250 reputation), and a replayed request is
refused.

**Agent playtests:** a playtest can drive editor network play (docs/Playtesting.md "Network
play"): `tool` steps start it (`net.start`, a server and N clients in the editor, with the
gameplay services on both sides) and send `quest.state` with `client: 1`, which goes as client
1's `QuestRequest` to the server's `NetQuestServer`; `expect` checks the reply and the server's
log. While a playtest records, an agent's `net.*` calls and in-play tool calls with `client` are
recorded as such steps. `EditorNetPlayTests.aPlaytestDrivesNetworkPlayWithToolSteps` runs one.
Headless (`GameRunner --playtest`) can't: it has no network play, so tool steps are errors there.

### Tools

`quest.new` (from a definition or `quest.examples`), `quest.get`, `quest.set`, `quest.edit`
(fields, rewards, objectives by index), `quest.open` (the Inspector), `quest.preview` (chain and
totals, quest drops and expected kills, where its names are in the open scene), `quest.examples`
(Wolf Cull, Pelts for Ilsa, Brann's Delivery, Errands, Escort, Daily Bounty) and while playing
`quest.state` (a player's log, statuses, flags and events; acts as the player). See
[MCPTools.md](https://github.com/acro-game-engine/editor/blob/main/docs/MCPTools.md).

**In network play** (`net.start`) the in-play tools act on the server's world (the authority) by
default. With `client: N` these send that client's typed request and step play frames until the
server answers: `quest.state` (accept, abandon, turnIn, share, interact), `inventory.move`,
`inventory.equip`, `target.set`, `ability.cast`, `vendor.trade` (it opens the vendor window
first). The entity must be that client's player (`net.start` and `net.view` return it as `clients[].player`). These stay
server-side only: `inventory.give`, `inventory.remove`, `inventory.get`, `quest.state` event and
flag ops, `loot.group`, `loot.state` (roll choices), `target.tab`, `target.click`, `threat.get`,
`combat.state`, `ability.state`, `ability.log`, and the file tools.

## Social services: chat, friends, groups, guilds, mail (ACRO_NEEDS 18)

Chat channels with ranges, faction languages, ignore lists, rate limits and mutes; friend lists
with online notices; groups and raids; guilds with ranks, a roster, a message of the day and a
bank; mail with items, money and cash on delivery; custom channels. Everything is decided on the
server and persisted in the gameplay stores. Sources: `EngineScene/Gameplay/Social/`
(`SocialTypes.swift` the data, `SocialHub.swift` the authority, `SocialNode.swift` a zone server's
side, `SocialItems.swift` mail and the guild bank, `SocialBus.swift` the seam between processes,
`SocialStore.swift` persistence, `SocialSettings.swift` limits and faction languages),
`EngineNet/Net/SocialNet.swift`, tools in `EditorCore/EditorSocialCommands.swift`. Tests:
`SocialTests`, `SocialNetTests`, `SocialToolsTests`, `PostgresSocialStoreTests`.

### Hub, nodes and the bus

Two roles, so the services can span zone servers (item 16):

- The **social hub** (`SocialHub`) is the one owner of presence (who is online on which zone
  server), chat routing and moderation, friend and ignore lists, groups and raids, guild rosters
  and ranks, and custom channels. It is the single writer of characters' social records, guilds
  and channels; groups live in its memory.
- A **zone node** (`world.social`, a `SocialNode`) hosts the characters playing in one world: it
  logs them in and out of the hub, sends their requests, keeps what the hub sends back per
  character (chat log, friends, group, guild, channels, invitations, mute), and does what only the
  zone server can: say / yell / emote audiences by distance, group frames (`GroupMemberStatus`:
  health, power, level, position, zone, its entity), the world's `LootGroup`s, and mail and guild
  bank operations, which move items between an inventory and a stored record in one transaction.

They talk only through a `SocialBus` (`attach(node, receive)`, `detach`, `send(SocialEnvelope)`):
a node sends `SocialCommand`s to the hub (`socialHubAddress`), the hub answers with
`SocialDelivery`s (events for a character) to the node hosting each recipient. Envelopes are
Codable. `InProcessSocialBus` hands them over on the main actor (through JSON by default, as a
process boundary would, and with an optional `latency` released by `update(time:)`). Between
processes (item 16, docs/Server.md "Multi-zone worlds") it is `PostgresSocialBus` (EngineDB:
LISTEN/NOTIFY on the shared gameplay database, a `poll()` each tick delivers what arrived) and the
hub runs in the world service; a zone server started with `--world` / `--zone` joins it as node
`zone-<id>` (`ZoneServer.socialBusOpener`). Nothing else changes. For handoffs the node has
`forget(_:)` (drop a character without telling the hub: the next zone's node logs it in), the hub
ignores a logout from a node that no longer hosts the character, and `dropNode(_:)` logs out a
crashed zone's characters (`onlineByNode`, `node(of:)` for the world service). Mail and guild bank operations
don't need the hub: the node commits them against the shared store (revision checks make two zone
servers taking the same letter conflict) and tells the hub, which notifies the other characters.

```swift
// One server (what NetGameplayServer does by default): a hub of its own on an in-process bus.
world.social.startLocalHub(id: "zone")
world.social.login(player)                                     // its Inventory.owner is the character; its Name the name
world.social.chat(.say, "Well met!", from: "character-42")
world.social.request(.groupInvite, as: "character-42", target: "Ilsa")
world.social.perform(.guildCreate, as: "character-42", text: "Ember Knights")   // the result when the hub answered at once
world.social.sendMail(from: player, to: "Ilsa", subject: "Pelts", items: [TradeItem(.bag(0, 1))], money: 50, cod: 0)

// Several zone servers in one process (now) or across processes (item 16): one hub, one bus.
let bus = InProcessSocialBus(latency: 0.005)
let hub = SocialHub(bus: bus, store: store)
zoneA.social.connect(bus: bus, id: "zone-a")
zoneB.social.connect(bus: bus, id: "zone-b")
```

Call `world.social.update()` each tick (`NetSocialServer` does): it logs out characters whose
entities are gone, sends presence changes (zone, level) and group frames (every
`memberStatusInterval`, 0.25 s, only changes go on), and runs a local hub's timers (invitation and
ready check timeouts, the mail sweep).

### Chat

`ChatChannel`: `say` (within `sayRange` 30 m of the speaker on its zone server), `yell` (150 m),
`emote` (30 m: "Doug waves."), `whisper` (a character by name, on any zone server), `party` (the
group; a raid's whole raid), `raid`, `guild` and `officer` (by rank permission), `zone` (everyone
online in the speaker's zone), `trade` (the same, minus those who left it: `leaveTrade` /
`joinTrade`), `custom` (a joined channel) and `system` (server notices; nobody may send one).

A line is a `ChatMessage`, the model the chat UI (item 28) renders: `id` (the hub's sequence),
`channel`, `channelName` (custom channel, guild or zone), `sender` and `senderOwner`,
`senderFaction`, `target` (a whisper's recipient on the sender's `echo` copy), `text`, `time`
(server wall clock), `links` (`ChatLink {kind, id, text, data}`, resolved again by the zone server from their ids, see
[Chat UI, links and text](#chat-ui-links-and-text-acro_needs-28); at most 8), `scrambled`, `echo`, `gameMaster`; `plainText` formats it ("[Party] Doug: hi").

The hub checks, in order: a mute (`mutedUntil` on the character's record, by a game master or the
spam filter), control characters (become spaces), empty and too long lines (255 characters), links,
the rate limit (a token bucket: `chatPerSecond` 2, `chatBurst` 8), repeats (the same line on the
same channel within `repeatWindow` 3 s is `spam`); refusals for rate, spam and length count as
strikes, and `autoMuteAfter` (12) within a minute mutes for `autoMuteSeconds` (60). Game masters
(`SocialPresence.gameMaster`, `world.social.isGameMaster`, `hub.isGameMaster`) skip the limits and
may `mute` / `unmute` others; `world.social.mute(name, seconds:)` mutes as the server itself.
Recipients who ignore the speaker are dropped on the server (never sent), a whisper to one is
refused (`ignored`), and so are its group and guild invitations.

**Faction languages:** `hub.understands(listener, speaker)` (the default wiring sets it from the
world's faction table: friendly factions understand each other; without a table, the same faction
or none). Say and yell reach listeners who don't understand as deterministic gibberish of the same
shape (`SocialLanguage.scramble`: each word maps by a hash of word and language to syllables, so
the same words always read the same, case and punctuation kept, links dropped), emotes as "makes
some strange gestures."; whispers between factions are refused (`notAllowed`); game masters are
understood by everyone.

### Friends and ignores

`addFriend` (name, note), `removeFriend`, `friendNote`, `addIgnore`, `removeIgnore`, by character
name, online or stored (the hub's directory: every character's social record, indexed by its
lowercased name). Up to `maxFriends` (100) and `maxIgnores` (50). The lists come back as
`FriendView`s (name, note, online, level, class, zone); friends get "Ilsa has come online." /
"… gone offline." and a fresh list.

### Groups and raids

`groupInvite` (the leader, or a raid assistant; refused when the target is in a group, ignores
the inviter or the group is full), `groupAccept` (a new group of two, or a seat in the inviter's),
`groupDecline`, `groupLeave`, `groupKick`, `groupPromote` (a new leader), `groupAssistant` (raids),
`groupConvertToRaid`, `groupMove` (a raid subgroup 1-`raidGroups`; a full one swaps), `groupLootMode`
(text: the `LootMode`, value: the threshold's quality rank + 1, target: the master looter),
`groupReadyCheck` and `groupReadyAnswer` (flag). A party holds `partySize` (5), a raid
`raidGroups` × `partySize` (8 × 5). Invitations last 60 s, ready checks 30 s; when everyone
answered, or time ran out, every member gets "Everyone is ready." or "Not ready: …" and the last
group update carries the finished check. A leader who logs out hands the lead to the next online
member; members who log out stay in the group, offline; the group ends when its last online member
leaves.

A `SocialGroup` (id, leader, members with subgroup, assistant and online state, raid, loot mode,
threshold, master looter, ready check) reaches every member; each zone node turns it into the
world's `LootGroup` (`group.lootGroup(nextRoundRobin:)`), so loot rolls, money shares, round robin,
master looting and quest group credit follow the leader's settings. Group frames: each node sends
its grouped characters' `GroupMemberStatus` to the hub, which forwards changed ones to the group;
`world.social.groupView(for:)` and the HUD's party and raid frames read them, and
`world.social.groupEntities(of:)` is what feeds interest management (below).

### Guilds

`guildCreate` (text: the name, 3-24 letters, spaces, ' and -; unique, case-insensitively, in the
store), `guildInvite`, `guildAccept` (joins at the lowest rank), `guildDecline`, `guildLeave` (the
guild master can't, except as the last member), `guildKick`, `guildPromote` / `guildDemote` (one
rank; only members below the actor's rank, and promotion only to ranks below it, except by the
guild master), `guildSetLeader`, `guildMotd` and `guildInfo` (255 characters), `guildNote` (a
member's own, or anyone's with `editPublicNote`) and `guildOfficerNote`, `guildSetRank` (value:
the rank index, rank: a `GuildRank`), `guildAddRank`, `guildRemoveRank` (the lowest, when nobody
holds it), `guildDisband` (the guild master; the bank must be empty).

Ranks (`GuildRank {name, permissions, tabWithdrawalsPerDay, moneyPerDay}`, index 0 the guild
master's; defaults Guild Master, Officer, Veteran, Member, Initiate; up to 10) carry
`GuildPermissions`: guildChatListen, guildChatSpeak, officerChatListen, officerChatSpeak, invite,
remove, promote, demote, setMotd, editPublicNote, viewOfficerNote, editOfficerNote, bankDeposit,
bankWithdrawItems, bankWithdrawMoney, editRanks. Members get a `GuildView`: the roster (rank,
online, level, class, zone, notes; officer notes only with viewOfficerNote; last online), the
ranks, the message of the day, their own rank and permissions; it is sent again when anything in
it changes, and the message of the day comes as a system line at login.

**Guild bank** (`GuildBank`: tabs of 28 slots, money, each member's withdrawals today, a log of the
last 200 actions; its own record, so roster edits on the hub and deposits on a zone server don't
conflict): `world.social.depositToGuildBank(from: location, expect:, tab:, slot:, by:)` (a whole
unbound bag stack; into the slot, the first free one, or onto a stack of the same item that has
room), `withdrawFromGuildBank(tab:slot:count:expect:by:)` (within the rank's stacks a day for that
tab; the guild master is unlimited; part of a stack gets a new instance id) and
`moveGuildMoney(_:by:)` (positive deposits, negative withdraws within `moneyPerDay`). Each is one
`commitInventory` with the bank record in the same transaction; another zone server's change in
between makes it fail (`bankBusy`) instead of overwriting. Permissions are those the hub last sent
the node (`world.social.guilds[owner]`).

### Mail

`world.social.sendMail(from:to:subject:body:items:money:cod:)`: to a character by name (online or
not, any zone server), up to 12 whole unbound bag stacks, money, and a cash-on-delivery price (with
items); postage is 30 plus 30 per item. The items and money leave the inventory in the same
transaction that stores the letter (`Mail`, one record per letter, indexed by recipient), and the
recipient hears `mailArrived` wherever it is. `mailbox(of:)`, `readMail`, `takeMailItem(_:index:by:)`
(into the bags; an unpaid COD is paid first and sent to the sender as a "codPayment" letter, all in
one transaction), `takeMailMoney` (refused while the COD is unpaid), `deleteMail` (empty letters),
`returnMail`. Letters expire after `mailLifetime` (30 days): the hub's sweep sends a player's
letter back to its sender (`returned`), and deletes a returned letter, a COD payment or an empty
one (what a deleted letter held is gone: `hub.stats.mailItemsDestroyed`). A full mailbox (100)
refuses new letters.

### Custom channels

`channelJoin` (target: the name, 2-31 letters, digits, - and _, not a reserved one such as "say" or
"general"; text: the password; joining one that doesn't exist creates it, the joiner owning it),
`channelLeave` (the owner's leaving hands it to a moderator or member; the last one deletes it),
`channelPassword`, `channelModerator` / `channelUnmoderator` / `channelOwner` (the owner),
`channelKick`, `channelBan`, `channelUnban` (owner or moderators). Channels and their members are
stored, so joined channels come back at login. Members get `ChannelView`s (owner, moderators,
online members, whether it has a password). Passwords are stored salted and hashed (not a
password-grade hash: they keep strangers out of a room, they aren't account secrets).

### Persistence

Social records are keyed JSON with a revision and a search index (`SocialRecord`;
`SocialStore`: `loadSocial`, `findSocial(kind:index:)`, `expiredSocial(kind:before:limit:)`,
`commitSocial`): `social.character` (friends, ignores, channels, mute, guild; indexed by name),
`social.guild` (indexed by name: unique), `social.guildBank`, `social.mail` (indexed by recipient,
with an expiry), `social.channel`. A commit is all or nothing; a record that moved on from the
revision its writer read, or a unique name already taken, refuses it. `GameplayTransaction.social`
puts them in the same transaction as inventories:

- `MemoryGameStore` and `PostgresGameStore` (EngineDB migration 2: `acro_social`, with a unique
  name index and the letters' and banks' items in `acro_item_instances` under "social.mail/<id>" or
  "social.guildBank/<guild>", so an instance can't be in a letter and an inventory at once) are
  social stores too, so mail and bank operations are one transaction with the inventory;
- `SaveGameSocialStore(saves:slot:)` (a dedicated server's `<slot>.social`) commits on its own:
  items leaving an inventory are committed there first, items entering one are taken out of the
  record first, and a failed second commit puts the first back (a crash in between can lose an
  item, never duplicate it);
- `MemorySocialStore` for tests and hubs without persistence.

`world.social.store` is the node's (default: the inventory store when it is a `SocialStore`);
`NetGameplayStores.social` / `GameplayStores.social` set it on servers.

### Networking

`NetSocialServer` (a `NetGameplayServer` service, `.social`, on by default; rate limit 10 requests a
second) logs each verified client's player in (name: the connect token's character name, else
its `Name`) and out, and handles `ChatSend {request, channel, target, text, links}`,
`SocialRequest {request, op, target, text, value, flag, rank}` (every `SocialOp` a client may
send), `MailRequest {request, op (list, send, read, takeItem, takeMoney, delete, returnToSender),
mail, to, subject, body, items: [MailAttachment], money, cod, index}` and `GuildBankRequest
{request, op (open, close, deposit, withdraw, money), tab, slot, location, expect, count, money}`.
Request numbers must increase (a replay is refused as `duplicateRequest`); each gets a
`SocialReply {request, accepted, failure, message}` once the hub (or the node) answered. What the hub
sends a character goes to its client as a `SocialUpdate {owner, node, events}` (in order, sent as
soon as the bus delivers it), the mailbox as `MailboxUpdate` (after mail requests, and when a
letter arrives while it looks) and an open bank as `GuildBankWindow` (refreshed when anyone changes
it). Each client's group members on this server are put in `NetServer.relevantTo[client]`, so they
stay replicated at any distance.

`NetSocialClient` (`NetGameplayClient.social`) sends (`say`, `whisper`, `request`, `sendMail`,
`mail`, `bank`) and keeps `chat` (the last 500 lines), `friends`, `ignores`, `group`, `statuses`,
`guild`, `channels`, `groupInvite`, `guildInvite`, `mutedUntil`, `mailbox`, `unreadMail`,
`newMail`, `bank`, `replies`; it also applies the events to the client world's `world.social`, so
the HUD's party and raid frames work there.

`SocialNetTests`: three clients at 50 ms latency with relevance at 50 m: say reaches the player 10
m away and not the one 200 m away, a whisper does; a group of three is invited and accepted over the
network, the 200 m member enters the leader's relevance through `relevantTo` and shows on its HUD
party frames with its health, the loot mode reaches the server's `LootGroup`, a ready check
completes; mail with a pelt and money is taken into the recipient's inventory mirror; a guild's
chat and bank work through `GuildBankRequest`s. Then **two zone servers in one process** share a hub
on an `InProcessSocialBus` with 5 ms per hop: 20 whispers between a player on each, with 30 ms
links each way, 20 Hz server ticks and 60 Hz client frames, arrive in 135 ms on average, 150 ms at
worst (the ticks are most of it: a server reads requests and sends replies once per tick); the
routing itself (node → JSON → hub → JSON → node) takes about 60-90 µs. A group across the two
servers shows the other server's member on the HUD from its frames, guild chat crosses, and a
sword mailed on zone A is taken on zone B with its instance id.

### Tools

`chat.send` (a line on a channel as a player), `chat.log` (the lines it got), `chat.mute`,
`chat.channel` (join, leave, password, moderators, kick, ban), `chat.friends` (friends and ignores),
`group.state`, `guild.state`, `guild.bank`, `mail.send` and `mail.state` (list, read, take, delete,
return). In play mode they act as the player through `world.social` (a hub of the world's own when
there is no network play); with `client: N` in network play they send that client's typed request
and wait for the reply, and playtests record them as tool steps. See [MCPTools.md](https://github.com/acro-game-engine/editor/blob/main/docs/MCPTools.md).

## Chat UI, links and text (ACRO_NEEDS 28)

The chat window is the `chatBox` `.ui` widget ([Builders.md](https://github.com/acro-game-engine/editor/blob/main/docs/Builders.md#mmo-hud-kit)); the
`GameplayHUD` fills it from the social services and sends what the player types. Sources:
`EngineScene/Gameplay/Social/ChatInput.swift` (slash commands, history, completion),
`ChatLinks.swift` (link payloads, spans, server resolution, the profanity filter),
`Engine/UI/HUD/HUDChatBox.swift` (the widget), `GameplayHUDChat.swift` (values, events, keybinds,
combat log spans), `EngineText/Text/Font.swift` and `TextLayout.swift` (fallback fonts, color
emoji, right-to-left display). Tests: `ChatTests`.

![The chat box with several channels, an item link's tooltip and the edit box mid-composition](images/chat-box.png)

### Links

A line's text is plain and safe: a link shows in it as its display text, `[Great Axe of the
Ogre]`, and its ids travel out of band in `ChatMessage.links`. Link `k` belongs to the first
occurrence of its `text` after link `k - 1`'s (`ChatText.spans`, `ChatText.ranges`), so a client
without link support still reads the line.

| Kind (`ChatLinkKind`) | `id` | `data` |
|---|---|---|
| `item` | the item definition | `ChatItemLink` JSON: `item`, `name`, `quality`, `icon`, `instance` (0: the definition), `count`, `durability`, `properties` |
| `quest` | the quest id | |
| `ability` | the ability key | |
| `player` | the character name | |

Clients build requests with `ChatLink.item(id:name:quality:instance:)`, `.quest(id:title:)`,
`.ability(key:name:)`, `.player(_:)`. **Nothing in them is trusted:** the zone server hosting the
speaker resolves every link again (`SocialNode.resolveLinks`, called by `world.social.chat`, so
`NetSocialServer` and the tools get it too) before the line reaches the hub. An item link's
definition must exist for the speaker's item table; an `instance` must be in the speaker's bags or
equipment and be that item. The server then rebuilds the display text, quality, icon, count,
durability and properties from its tables and the inventory and replaces the client's text in the
line ("look [Axe of Godslaying]" with the great axe's id arrives as "look [Great Axe of the
Ogre]"). Quests and abilities must be known, names valid (`ChatText.isValidName`). Anything that
doesn't resolve (an unknown id, someone else's instance, a link whose text isn't in the line, an
unknown kind) is dropped and its text stays plain (`world.social.stats.linksDropped`). Games resolve
their own kinds with `world.social.linkResolvers["achievement"] = { link, owner in … }`.

Readers build tooltips from their own tables (`GameplayHUD.linkValue`: `itemTooltip` with the
instance's durability and properties and the comparison with what the reader has equipped,
`questTooltip` with the reader's progress, `abilityTooltip`).

### The edit box

Enter (`chatOpen`), `/` (`chatSlash`, opens with "/") and R (`chatReply`, a whisper to the last
whisperer) open it through the gameplay HUD's keymap (only when no other widget has focus). It is a
text field with the channel prompt ("Say:", "[1. General]:", "To Ilsa:"): Enter sends and closes,
Esc closes, Up / Down walk the history (`ChatHistory`, 50 lines), Tab completes the name before the
caret from friends, the group, the guild and recent speakers (again: the next match), at most 255
characters (the server's `maxMessageLength`). While it has focus the field owns text input, so the
game's keys (movement, action bars) don't fire. Shift-clicking an item in the bags, equipment, loot
or a vendor, an ability in the spellbook or action bar, a quest in the log, or a link or name in the
chat puts a link (or the name) at the caret (`GameplayHUD.insertChatLink`, HUD events carry
`shift`).

`ChatInput.parse` turns a line into a `ChatCommand`:

| Command | Does |
|---|---|
| `/s`, `/y`, `/e` (`/me`, `/em`), `/p`, `/raid`, `/g`, `/o` | Say, yell, emote, party, raid, guild, officer |
| `/w name text` (`/t`, `/tell`), `/r text` | Whisper; reply to the last whisperer |
| `/1` … `/9`, `/c name text` | 1 zone chat ("General"), 2 trade, 3+ the custom channels in the order listed; a custom channel by name |
| `/join name [password]`, `/leave name or number` | `channelJoin`, `channelLeave` (`/leave 2` leaves trade) |
| `/invite name`, `/kick name`, `/ignore name`, `/unignore name`, `/friend name [note]`, `/unfriend name` | The social requests |
| `/roll`, `/roll 50`, `/roll 10-20` | A server roll (`SocialOp.roll`): "Doug rolls 42 (1-100)" to the group, else within say range |
| `/who` | A stub ("isn't available yet") |
| `/help`, `/clear` | The command list (a local line); clears the window |

A channel command without text switches the box's channel ("/p " switches as it is typed). Say,
yell, party, raid, guild, officer, whispers and numbered channels are sticky; emotes are not.
Refused lines and requests ("You aren't in a group.") show as local lines.

### Input methods and text

The edit box is EngineUI's `TextField`, so input methods work as in every field: macOS through
`NSTextInputClient` (marked text drawn underlined at the caret, the candidate window at the caret
rect); GLFW (Linux, Windows) through the char callback (committed text only: GLFW 3.4 has no
preedit API, so nothing shows while composing); the web through a hidden `<textarea>` the canvas
window focuses during text input, whose `compositionupdate` / `compositionend` events become
`Input.composition` and committed text (keys that drive a composition aren't treated as game keys).

Text layout looks scalars up in the font, then its `fallbacks` (`Font.bundledUI()` adds the
platform's, loaded the first time a scalar needs them: macOS Arial Unicode for CJK and Hangul, SF
Hebrew, SF Arabic, Apple Symbols and Apple Color Emoji; Windows Microsoft YaHei, Yu Gothic, Malgun
Gothic, Arial, Segoe UI Symbol and Emoji; Linux Noto CJK, DejaVu, Noto Hebrew / Arabic / Emoji when
installed). Color emoji come from `sbix` PNG bitmaps and are drawn as image quads in the UI.
`TextLayout(rightToLeft: true)` (the chat box uses it) shows right-to-left runs in visual order;
there is no Arabic joining, mark positioning or full bidi. The limits are in Tools.md.

### Profanity filter

`ChatProfanityFilter(words:)` masks listed words with asterisks (any case, letter swaps such as
"@" and "3", repeated letters, longer words starting with a listed word of 4+ letters), never
inside link text. On the client it is a display option, off by default:
`hud.profanityFilter = ChatProfanityFilter()` (a short English `defaultWords` list; games pass
their own). On the server, `SocialHub.chatFilter` sees every line after the length and link checks
and allows it, replaces its text or refuses it: `hub.chatFilter = ChatProfanityFilter(words:
list).serverHook()`, or any closure returning `ChatFilterVerdict`.

### The combat log

The combat log window (`mmoCombatLog`) is a read-only chat box (`variant: "log noFade"`) over the
`combatLog` rows, which now carry `spans`: names colored by reaction (you, friends, enemies), the
ability as a link with its tooltip (hover; shift-click links it in chat), auras and amounts
highlighted. The chat box's Combat Log tab shows the same rows.

![The combat log window with colored spans](images/combat-log-spans.png)

## Zone handoff and mirrors (ACRO_NEEDS 16)

The gameplay side of multi-zone worlds (the servers and protocol: docs/Server.md "Multi-zone
worlds"; sources `EngineScene/Gameplay/Zones/ZoneState.swift`, `Persistence/ZonePresence.swift`).

- **`ZoneMirror`** marks an entity another zone server owns, copied read-only over the link
  between servers because it is within the border overlap (`world.isZoneMirror`). Gameplay leaves
  mirrors alone: they aren't in the unit grid (mobs don't aggro on them; area effects, social aggro
  and tab targeting skip them) and a cast at one fails with `CastFailure.otherZone` ("That target is
  across the zone border; move closer"). Casting across the border at your own side's units, or at
  yourself, works as anywhere. Not done: forwarding a cast at a mirror to its owning server.
- **`ZoneTransferState`**: a unit's in-flight state that isn't in its `CharacterRecord`, with entity
  references as `EntityID`s: auras (remaining time, stacks, tick progress, the caster), cooldowns of
  any length with their durations and charges, global cooldowns, school lockouts, the cast or
  channel in progress (elapsed, ticks done, pushbacks, target, aim), diminishing returns, the
  combat timer, its threat entries, the next cast / aura ids. `world.captureZoneTransfer(of:)` on
  the source, `applyZoneTransfer(_:to:)` on the target (re-adds aura stat modifiers; returns what it
  dropped: a cast whose target stayed behind, threat on the other server's mobs),
  `forgetUnitState(_:)` clears it from a world (and takes the unit off threat tables). A channel
  keeps ticking where it left off: 5 ticks on one server, 5 on the next.
- **Saves.** `world.saveCharacter(_:now:)` is still the logout save; a handoff uses
  `world.characterSave(of:reason:)` (the commit and buyback records, plus `stored()` to mark it saved)
  so the save and the presence change are one `GameplayTransaction`. `forgetCharacter(_:)` stops
  tracking a character without saving (the target owns it now); `characterRevision(of:)`.
- **Presence**: `ZonePresence` (owner, zone, `active` / `transferring` / `offline`, target, epoch,
  the transfer JSON) in a `ZonePresenceStore` (`MemoryGameStore`, `PostgresGameStore`: migration 3
  `acro_zone_presence`), changed only through `GameplayTransaction.presence`
  (`ZonePresenceCommit`: written when the stored epoch is `expectedEpoch`, 0 for none), so of two
  servers racing one wins. `releasePresences(zone:reason:)` frees a crashed zone's characters.
- Group membership never moves: groups live at the hub, the next zone's node logs the character in
  and its group frames and loot group follow.

## Instances, lockouts and PvP (ACRO_NEEDS 17)

Dungeons, raids, battlegrounds and arenas are copies of a scene made for one group or match
(docs/Server.md "Instances" has the processes, the handoff and the world file). What a scene and
its designer deal with:

- **Portals**: an `InstancePortal` with a `map` (the world file's `instances.maps` id) in the open
  world takes whoever walks within `radius` (and, `bringsGroup`, its online group) into the group's
  copy; one with `exit` inside the copy sends them back to where they entered (outside the portal).
  Arrivals stand at `InstanceEntrance` (else `PlayerSpawn`), PvP teams at `TeamSpawn1` /
  `TeamSpawn2`.
- **Instance ids and resets**: each copy has an id (`<map>-<stamp>-<n>`); a group's members join the
  same one. Empty for the map's `emptyTimeout` it closes; the group leader's `instanceReset` closes
  the group's dungeon copies when nobody of it is inside.
- **Raid lockouts**: a boss kill (its `EncounterArea` won) saves everyone in the fight to that copy
  until the weekly reset (`PlayerLockouts`: map, instance, bosses killed, `resetsAt`, `extended`;
  stored as `instance.lockouts` records). Saved players go back to their copy, whose dead bosses
  stay dead (made again with `completeEncounter`), and can't enter another copy that week; a
  boss is killed once per save. `lockoutExtend` keeps a save one more week. Dungeons have no
  lockouts.
- **Encounters**: enrage timers and lockout ids (above, "Boss encounters").
- **Queues**: the dungeon finder (roles tank, healer, dps; groups or solo; level ranges),
  battlegrounds (teams of `teamSize`, by faction when both are queued) and rated arenas (2v2, 3v3,
  Elo ratings saved per bracket). A match forms a group and runs its ready check (the group ready
  check); everyone ready moves in, and comes back where it queued.
- **PvP**: players fight as their team (`World.setPvPTeam`: `Health.team` "pvp-team1" /
  "pvp-team2", hostile whatever the factions). `CapturePoint` (radius, `captureTime`,
  `pointsPerSecond`, starting `owner`): the team with more living players on it turns it; its
  holder scores. A battleground is won at the map's `scoreLimit` (or the higher score at
  `timeLimit`), an arena by the last team standing; `world.endMatch(winner:reason:)` is the hook for
  a game's own condition; `world.instance` (`InstanceWorldState`) has the teams, scores, capture
  points' state and the result. Rewards are the map's data (`rewards`: `winHonor` / `lossHonor` to
  the `honor` base stat, `ratingK`); leaving before the end gives the deserter debuff (no PvP queue
  for `deserterMinutes`).
- **Tools**: `instance.scene` checks a scene's portals, exits, spawns, capture points and lockout
  ids; `instance.list`, `instance.lockouts` read a world service; `queue.join`, `queue.state`,
  `instance.state` act as a player. Bots: `AcroBots instance-proof`.

## HUD bindings (ACRO_NEEDS 27)

The MMO HUD widgets of `.ui` layouts (action bars, unit frames, cast bars, auras, bags, lists,
nameplates…; see [Builders.md](https://github.com/acro-game-engine/editor/blob/main/docs/Builders.md#mmo-hud-kit)) show values the **gameplay HUD**
(`GameplayHUD`, `Engine/UI/HUD/GameplayHUD.swift`) writes every frame from a world. It reads the
same world API offline and on a network client, whose world mirrors the server (`NetGameplayClient`:
casts, auras, cooldowns, the combat log, targets, threat, combat state, the inventory, quests), and
acts through the client's typed requests when there is one. The game UI layer makes one for any
layout with a HUD widget; game code can make its own:

```swift
let hud = GameplayHUD(world: world)          // the player: hud.player, the network client's, else the first Caster with player
hud.attach(world.gameUI!)                     // or hud.attach(view) for a UIBuildView of its own
hud.setActionBar(1, ["Spells/FrostBolt.ability", "Spells/Blink.ability", "item:healingPotion"])
hud.pressSlot(bar: 1, 0)                      // casts at the target, like a click or its keybind
hud.openWindow("bags"); hud.openVendor(npc); hud.openLoot(corpse)
hud.confirm("Abandon Wolf Cull?") { ok in … }
hud.uiScale = 1.25
```

It writes only the keys the attached layouts read (a layout without nameplates costs no projection).

| Key | Value | From |
|---|---|---|
| `player`, `target`, `targetTarget`, `focus`, `pet` | A unit (below); `{exists: false}` when there is none | `world.target(of:)`, `targetOfTarget(of:)`, `focusTarget(of:)`, `pets(of:)` |
| `party`, `raid`, `inParty`, `inRaid` | The other group members (up to 4) / everyone (over 5 members is a raid) | The player's `LootGroup` (`world.lootGroup(of:)`; the social item 18 will own groups) |
| `actionBar1` … `actionBar5` | 12 slots each: `{ability \| item, name, icon, keybind, cooldown, cooldownDuration, gcd, gcdDuration, charges, maxCharges, count, usable, inRange, enoughResource, active, tooltip}` | `cooldownRemaining`, `CasterTimers.cooldownDurations` / `gcd` / `gcdDurations`, `charges(of:for:)`, `castFailure` (the tints) |

| `party`, `raid`, `inParty`, `inRaid` | The other group members (up to 4) / every member by subgroup (a raid), each a unit plus `online`, `subgroup`, `leader`, `assistant`, `zone` | The player's social group (`world.social.groupView(for:)`: on a client the `NetSocialClient` mirror): a member this world has (replicated, or on this server) is its entity's unit, one elsewhere (another zone server, out of relevance) comes from the frames its server sends (`GroupMemberStatus`: health, power, level, dead). Without one, the `LootGroup` |
| `actionBar1` … `actionBar5` | 12 slots each: `{ability \| item, name, icon, cooldown, cooldownDuration, gcd, gcdDuration, charges, maxCharges, count, usable, inRange, enoughResource, active, tooltip}` | `cooldownRemaining`, `CasterTimers.cooldownDurations` / `gcd` / `gcdDurations`, `charges(of:for:)`, `castFailure` (the tints) |
| `spellbook` | `{ability, name, icon, rank, rankText, tooltip}` | The player's `Caster.abilities` |
| `bags`, `equipment`, `money`, `moneyText` | Cells `{location ("0:3" or "mainHand"), slot, item, name, icon, quality, count, equippable, empty, tooltip}` | The player's `Inventory` (the client's mirror) and the item definitions |
| `stats` | `{stat, name, value}` | `Attributes.values`, `statBreakdown` display names |
| `loot` | `{open, money, moneyText, items: [{index, item, name, label, icon, quality, count, locked, personal, tooltip}]}` | `NetLootClient.window`, else the corpse's `Loot.view(for:)` |
| `rolls` | `{roll, item, name, icon, quality, count, remaining, timeout, canNeed, choice}` | `NetLootClient.rolls`, else `world.loot.rolls` the player is eligible for |
| `vendor` | `{open, name, greeting, repairCost, repairText, offers: [{index, item, name, priceText, stockText, …}], buyback: […]}` | `NetVendorClient.window`, else `vendorOffers` / `vendorBuyback` / `repairCost` |
| `quests`, `questTracker`, `questSelected` | Log rows `{quest, title, status, progress, selected}`, tracker lines, the selected quest's `{title, description, objectives}` | `NetQuestClient.record`, else `questRecord(owner)`, and the quest definitions |
| `combatLog` | `{sequence, text, kind, category (damage, heal, aura, cast, other), mine, spans: [{text, color, link}]}`, the last `combatLogLines` (300) | `world.abilities.entries(after:)`, `combatLogText` |
| `chat` | `{id, channel, channelName, sender, target, text, time, echo, gm, scrambled, links: [{kind, id, text, data, quality, tooltip}]}`, the last `chatLines` (500), masked by `profanityFilter` when set | `client.social.chat`, else `world.social.chatLog[owner]` |
| `chatNames`, `chatChannels` | Names for Tab completion (friends, group, guild, recent speakers); the custom channels (for `/3` …) | The social mirrors |
| `combatText` | `{id, text, kind (damage, heal, miss), crit, target (player, target)}` for lines about the player | The combat log |
| `nameplates` | `{entity, x, y, name, level, health, healthMax, reaction, targeted, cast, scale, alpha, distance}` | Units with `Health` within `nameplateRange` (45 m) of the camera, in front of it, the nearest `maxNameplates` (60), far to near |
| `minimap`, `worldMap` | The map widgets' values | See [Minimap and world map](#minimap-and-world-map-acro_needs-30) |
| `dialog`, `errorText`, `uiScale`, `combatLogFilter`, `inCombat`, `hasTarget` | The open dialog, the last cast failure ("Not enough resources", 2.5 s), the UI scale, the log filter | |

A **unit** is `{exists, entity, name, level, health, healthMax, dead, power, powerMax, powerType,
inCombat, isPlayer, reaction (hostile, neutral, friendly), targeted, threat (0 none, 1 on the
table, 2 at 80% of the top or more, 3 tanking), threatPercent, cast, auras}`. Power is the first
pool of its `Attributes` (the owner's) or `VisibleStats` (everyone else's). `cast` is `{id, name,
ability, progress, remaining, duration, channeled, interruptible, state (casting, interrupted,
failed), pushback}`: an interrupted or failed cast stays a moment as a red bar. An **aura** is `{key,
name, icon, remaining, duration, stacks, harmful, dispelType, mine, tooltip}`.

**Tooltips** are lists of `{text, color, right, rightColor, size}` lines. An ability's has its name
and rank, cost and range, cast time and cooldown, and each effect with its formula evaluated for the
player now ("Deals 68 frost damage": 30 + 48 spell power × 0.8). An item's has its name in its
quality's color, binding, slot, stats, durability, requirements in red when the player doesn't meet
them, its use, sell price, and how its stats compare with the item equipped in that slot.

**Networked play:** the hosts register their client for the world (`GameplayHUD.register(_:for:)`:
GameRunner `--connect`, `NetPlayerGame`, editor network play), and GameRunner `--connect` and
`NetPlayerGame` now show the scene's `.ui` layouts (a game UI layer) over the replicated world. In
editor network play the HUD follows the Game view: the viewed client's world and requests, or the
server's world. A client sees what is replicated to it: the player's `Health` and `Target` (avatars
replicate them), the mirrored casts, auras, cooldowns, log, threat and combat state, its inventory
and quest log; power bars and levels of other units need `VisibleStats` in their `Replicated`
components, and the action bars fill from the player's `Caster` when it is replicated, else from
the layout's sample `actionBar` values that name loadable abilities, else `setActionBar`.

Tests: `MMOHudTests` (bindings from a fight, cast bar interrupts and pushback, clicks that cast and
target, drag and drop between the bags, equipment, spellbook and action bar windows, dialogs and
roll popups, cooldown sweep geometry, a 1,000-row list, nameplate culling and caps, UI scale),
`MMOHudToolsTests` (the UI tab's palette, icons and forms; the presets made and bound over MCP).

## Minimap and world map (ACRO_NEEDS 30)

Zone maps are baked in the editor into `.mapzone` files ([Builders.md](https://github.com/acro-game-engine/editor/blob/main/docs/Builders.md#zone-maps)); at
run time `world.maps` (`MapState`, EngineScene/Gameplay/Map) knows them as `MapZoneInfo`s: read from
the project by `world.useMapZones(from:)` (the gameplay systems and the game UI layer call it) or
registered in code (`world.maps.register`). `world.maps.zone(at:)` is the zone a point is in (the
smallest when they overlap), `zones(of: continent)` a continent's.

**Markers:** `world.mapMarkers(for: player, options:, party:)` lists what a player's map shows, each a
`MapMarker` {entity, kind, position, label, state, color, tracked, radius, quest}:

| Kind | From |
|---|---|
| `party` | The social group's members, live or at their group frames' positions (tracked: they stay on the rim) |
| `questGiver` | NPCs whose name or tag is the `giver` of a quest the player can take now (`state` available) |
| `questTurnIn` | Turn-in NPCs of quests in the log: `ready` (objectives done, a gold "?") or `active` (gray; `activeTurnIns`) |
| `questArea` | Each unfinished objective's place: its `area` entity or `position`, else the creatures, nodes or NPCs it names and their spawners, as a circle (`radius`) |
| `vendor`, `flightMaster`, `innkeeper`, `trainer`, `gathering` | A `Vendor`; a `Tag` flightMaster / taxi, vendor, innkeeper, trainer, gather / herb / ore / node |
| `mob` | `MobBehavior` units (only when asked for: `all+mobs`) |
| `poi`, or any kind | A `MapIcon` component {kind (auto, poi, … or hidden), label, color, minimap, worldMap, track} |

Entities the player can't see (phasing) have no markers. `MapMarkerKind.parse` reads a widget's
`filter`. Quest states come from the player's quest record, so on a client they follow the
mirrored log.

**Fog of war:** a player's discovered areas are a `MapDiscovery` component (a `MapFog` bit grid of
`discoveryCells`² per zone). The "map" gameplay system (`world.updateMapDiscovery()`, every
`maps.interval` 0.25 s) gives players (`Caster.player` with an `Inventory.owner`) one and reveals
the cells within `maps.revealRadius` (40 m) of them; `world.revealMap(for:at:radius:)` reveals more
(a quest that shows a region). A character that discovered something is saved with the next
periodic save: the record's `values["map.discovered"]` (JSON of zone → "cells:base64"), restored by
`loadCharacter`. `MapDiscovery` is `ReplicationScoped` with audience `.owner`: list it in the
player's `Replicated` components and only its owner receives it. A client's world doesn't reveal by
itself (`maps.isAuthority` false once its gameplay client is registered).

**HUD values** (`GameplayHUD.map`, `GameplayHUDMap`): only written while a layout reads them.

| Key | Value |
|---|---|
| `minimap` | `{zoneName, player: {x, z, heading}, zone: {name, asset, bounds [minX, minZ, maxX, maxZ], tileSize, zooms} \| live: {texture, bounds}, markers: [{kind, x, z, label, state, color, tracked, radius, quest, entity}]}`: markers within `minimapRange` (250 m), tracked ones and quest areas always |
| `worldMap` | `{title, zone, continent, current, view, player, markers, zones: [{name, asset, bounds, tileSize, zooms, discovered: "cells:base64", labels: [{text, x, z, size}], routes: [{name, kind, points: [x, z, …]}]}]}`: the continent's zones |

Headings are radians clockwise from north (-Z), from the player's facing (`abilities.forward`).
A click on a map sends `{action: ping, x, z}`: the HUD shows a ping for `pingDuration` (4 s) and
calls `onPing` (a game sends it to its party); a click on a unit's marker targets it. The `toggleMap`
keybind action (M in the `mmo` map) and the HUD's Map button open the `mmoMap` window.

**Networking:** the minimap reads replicated positions, so a client sees markers for what is
replicated to it: entities beyond its relevance (interest management) aren't in its world. Party
members come from the player's social group (`world.mapPartyMarkers(for:)`, ACRO_NEEDS 18): a member
whose entity this world has is drawn live, one beyond relevance or on another zone server at the
position its group frame (`GroupMemberStatus`) last carried, labeled with its zone when that isn't
the player's. Without a social group, the loot group's members in this world. Pings are local.
On the world map, markers off the map image sit on its edge as arrows (party and tracked ones) or
aren't drawn; routes and quest areas are cut to the image.

Tests: `MapTests` (transforms, tiles, edge clamping, baking and the importer, fog of war reveal,
persistence and audience, markers by quest state and kind, the minimap's placements and zoom, the
HUD's values and the world map window), `MapToolsTests` (`map.*` over MCP).

## Keybinds (ACRO_NEEDS 29)

Players rebind every action of the game: movement, targeting, both action bars, the windows,
chat, camera. The keymap is plain data (`KeybindMap`, EngineCore): **contexts** (`gameplay`;
`ui`, the menus, which is *exclusive*: while a menu is open only its actions fire; `vehicle`, whose
bindings win over gameplay's for the same input while it is active), **categories** (the headings
of the keybind screen) and **actions**, each with four bindings: `primary` and `secondary` for
keyboard and mouse, `gamepad` and `gamepadSecondary`. A binding is text: modifiers (`shift`,
`ctrl`, `alt`, `cmd`), the held parts of a chord and the trigger, joined with `+`:

| Binding | Means |
|---|---|
| `key.w`, `key.num1`, `key.f5`, `key.grave` | A key (physical position, like the letters) |
| `shift+key.num1`, `ctrl+alt+key.f` | With modifiers (shown "S1", "CA-F") |
| `mouse.left`, `mouse.back`, `mouse.forward` | Mouse buttons, the side buttons included ("M4", "M5") |
| `mouse.left+mouse.right` | A chord: both held, in either order |
| `wheel.up`, `shift+wheel.down` | The wheel: a press every frame it turns |
| `pad.south`, `pad.leftShoulder+pad.west` | Gamepad buttons and chords ("A", "LB+X"; PlayStation and Nintendo names by the pad) |
| `axis.leftStickY+`, `axis.rightTrigger+` | A stick direction or trigger as a button (analog `value`) |

The project's defaults are its `.input` asset (`Assets/Input/default.input`, else the first
`.input` file; the importer warns about duplicate ids, unknown categories, conflicts and
browser-reserved shortcuts). Without one, games use the built-in **`mmo`** map, a World of Doug
style keymap with 67 actions: Move Forward W (and Left + Right Mouse), Back S, Turn A / D, Strafe
Q / E, Jump Space, Autorun \` (and Mouse Button 4), Sit X; Tab / Shift+Tab nearest / previous enemy,
Shift+G nearest friend, F1 self, F2–F5 party 1–4, Ctrl+F set focus, F target focus, G last target;
action bar 1 on 1 … 0 - =, bar 2 on Shift+1 … Shift+=, Shift+wheel pages; Character C, Bags B, Quest
Log L, Spellbook P, Map M, Social O, Professions K, Talents N, Game Menu Esc; chat Enter, reply R, /;
zoom wheel or Home / End, rotate camera Left Mouse, mouse look Right Mouse; screenshot F9, hide UI
Alt+Z; Close Menu Esc (menus); Boost Space and Dismount X (vehicle). On a pad the left stick moves,
X Y B and RT cast bar 1's first four slots, LB+ and RB+ the face buttons the next eight, LB+RB+ bar 2.
Click-to-move (`clickToMove`) is off.

At runtime a `Keybinds` evaluates the map. The game UI layer has one (`world.gameUI?.keybinds`),
updated every frame before the gameplay HUD:

```swift
let keybinds = world.gameUI!.keybinds          // or Keybinds(defaults: map) with your own update(input, dt:)
if keybinds.wasPressed("jump") { … }
let zoom = keybinds.value("cameraZoomIn")       // wheel notches this frame; analog strength for triggers
keybinds.push(KeybindContext.vehicle)           // mounted: Space boosts; pop to get off
keybinds.label("actionBar1.slot1")              // "1"; "S1", "C-2", "LB+X" (gamepad labels while the pad was used last)
```

When an input goes down, the bindings it completes in the highest active context win, the most
specific first: Shift+1 beats 1 while Shift is held, and W still walks with Shift held when nothing
is bound to Shift+W. The winner stays down until one of its parts is released.

**Rebinding:** `keybinds.listen("jump", slot: .primary) { result in … }` waits for the next input
of the slot's device. The key that opened the prompt is ignored until released; Esc (or the pad's
Menu button) cancels, a plain left click cancels too, and after `listenTimeout` (6 s) it gives up.
Modifiers held with a key are part of the binding, a modifier pressed and released alone binds
itself, and a mouse button, pad button or trigger held while another goes down makes a chord. When
the input is already bound in the same context the result is `.conflict` and nothing changes until
`resolveConflict(.unbindOther | .swap | .keepBoth | .cancel)`; pass `resolution:` to decide up front.
`assign(_:to:resolution:)` sets a binding directly; `map.conflicts` lists inputs bound twice in one
context; `reset()` / `reset("jump")` go back to the defaults.

**Saving:** only the player's changes are kept (`KeybindOverrides`), so a game update's new
defaults reach every binding the player didn't touch. `KeybindStore` writes them to this device's
user data folder (`keybinds.json`, or `keybinds-<profile>.json` per player); `keybinds.persist(to:)`
loads them and saves every change. `ScenePlayback` (GameRunner, exported games) does that for the
game UI layer (`persistKeybinds(app:)`, the module's name).

**Action bars** follow the keymap: the gameplay HUD writes each slot's `keybind` label from
`actionBar<bar>.slot<n>` (an unbound slot shows none) and casts the slot when its binding is
pressed. A layout's `keybinds` text is only the editor preview's labels now.

**Standard actions** the layer answers (`GameKeybindActions`): `targetNearestEnemy` /
`targetPreviousEnemy` (tab-targeting from the camera), `targetSelf`, `targetParty1`…`4`,
`focusTarget`, `targetFocus`, `targetLastTarget`, the HUD windows (`toggleBags`, `toggleCharacter`,
`toggleQuestLog`, `toggleSpellbook`, `toggleMap`: the world map), `toggleUI`, and `gameMenu` (closes
the top window, else clears the target, else opens the pause menu; with
`menus.pauseMenuOnGameMenu` off, the settings screen). `onAction` reports every
press; movement, chat, the camera and screenshots are the game's to read.

**Screens:** `world.gameUI?.showKeybinds()` and `showSettings()` show the `keybinds` and `settings`
presets (see [Builders.md](https://github.com/acro-game-engine/editor/blob/main/docs/Builders.md#settings-and-keybind-screens)), run by `KeybindSettings` and
`GameSettingsScreen`.

**Hold or toggle, timing and one-handed layouts (Roadmap 5C):** an action with a `pressMode`
(`hold` or `toggle`; in the mmo map Move Forward, Rotate Camera and Mouse Look) lets the player
choose: in toggle mode one press switches it on and the next off, and `isDown` stays true in
between (`setPressMode(.toggle, for: "moveForward")`, `isToggle(_:)`). `keybinds.timing`
(`KeybindTiming`) holds the player's long-press time, double-tap window, key repeat delay and
interval, and `reactionScale` (games stretch timed prompts by it); the queries `wasHeld` (long
press), `wasDoubleTapped`, `wasRepeated` and `heldTime` use it. `applyLayout(.oneHandedLeft |
.oneHandedRight | .standard)` moves the bindings to one hand: keys of the other half are mirrored
(half-QWERTY) and need Alt (left) or Ctrl (right) held, pad buttons of the other side need LT or RT
held; mouse bindings stay. The mirrored bindings never take an input already bound in the same
context. All three are saved with the player's keybind overrides (`pressModes`, `timing`,
`layout`), and set from the `accessibility` settings page or `input.bindings.set` (`pressModes`,
`timing`, `layout` with `scope: "player"`).

**Web builds:** browsers keep tab and window shortcuts for themselves and never send them to the
page: Ctrl/Cmd + W, T, N, Q, Tab, 1–9, Page Up / Down, and F11 / F12
(`KeybindPlatform.browserReserved`). Rebinding rejects them there and the importer warns about them.
Other Ctrl / Cmd shortcuts and F-keys the game binds are the game's: the web player cancels the
browser's default for them (find, save page, reload…); unbound ones keep their browser meaning. The
side mouse buttons don't navigate the tab's history.

MCP: `input.bindings.get`, `input.bindings.set` (bindings with a conflict `resolution`, new or
removed actions, categories, click-to-move; `scope: "player"` changes the running game's map like
the screen does) and `input.bindings.reset` (`preset: mmo | empty`, or one `action`).

Tests: `KeybindTests` (text and labels, the mmo map, conflicts and swaps, overrides saved and
loaded, modifiers, chords, the wheel, contexts, rebinding with cancel, timeout, conflicts and chords,
action bar labels and presses, the screens with mouse, keyboard and gamepad; `ui5c…` hold or
toggle, timing, one-handed layouts, saving them per player), `KeybindToolsTests`
(the MCP tools), `WebInputMappingTests` (browser shortcuts, side buttons).

## Achievements, stats and Steam (Roadmap 7C)

Achievements and stats are the engine's own: they work without any store front, and Steam
(EngineSteam) is one optional place they sync to.

### The achievements table

A Data Table, `Data/achievements.table` by default (`runtime.achievements.table` in Project.json;
`achievements.new` writes one with three examples, `AchievementTable.starter`). One row per
achievement, the row id is its id; every column is optional:

| column | type | |
|---|---|---|
| `name`, `description` | text | shown when there is no localization key |
| `nameKey`, `descriptionKey` | text | `Localization` keys (`.strings` tables), which win over the text |
| `icon`, `lockedIcon` | asset | images; the toast shows `icon` |
| `hidden` | bool | lists hide it until it unlocks |
| `stat`, `threshold` | text, number | the stat that unlocks it at the threshold; no stat: a manual unlock |
| `statType` | enum `int`, `float` | how Steam keeps the stat |
| `steamName` | text | its Steam API name (default: the id) |
| `order` | number | list order |

`AchievementTable.validate` adds the checks a plain table can't make: a stat without a threshold
above 0, a threshold without a stat, a Steam name used twice or with characters Steam refuses
(letters, digits and `_` only), a row with no name, and keys no `.strings` file has.

### Code and Visual Script

```swift
let achievements = Achievements(definitions: try assets.achievementDefinitions())
achievements.store = SaveGameAchievementStore(saves: saves)   // the `_achievements` save slot
try achievements.load()
world.achievements = achievements                             // nodes, the toast, tools
achievements.addStat("coins")            // unlocks "collector" at its threshold
achievements.unlock("foundSecretRoom")   // a manual one
achievements.progress("collector")       // unlocked, current / threshold, fraction
achievements.onEvent { event in … }      // unlocked, synced, progress, reset
```

Unlocks save at once; stat changes at most every `saveInterval` seconds (`update(dt:)`, or
`flush()`). Stat achievements raise `progress` events (and Steam's progress popup) as the stat
passes `progressSteps` (a quarter, half and three quarters). `reset(_:stats:)` locks them again
for debug menus. `ScenePlayback` (GameRunner and exported games) makes the object from the
project's table on the first scene, keeps it across scenes and saves it in `saveGames`; editor play
mode keeps it in memory.

Visual Script nodes (category Achievements): Unlock Achievement, Add to Stat, Set Stat, Get Stat,
Achievement Progress, and the events On Achievement Unlocked and On Achievement Progress (config
`id`; empty: any).

### Saving: the `_achievements` slot

The record (`AchievementRecord`: unlock dates and stat values) is a `SaveGame` in the slot
`_achievements`. Slots whose names start with `_` are system slots: `SaveGames.list()` (what load
menus show) leaves them out (`list(includeSystemSlots: true)` has them).

### Cloud saves

`SaveGames.cloud` (a `SaveGameCloud`: Steam Cloud through `SteamCloudSaves`, or a test double)
mirrors every save and delete as the same files (`<slot>.save.json`, `<slot>.png`), and
`syncCloud()` brings both sides up to date at startup: the copy saved later (`savedAt`) wins, a slot
one side lacks goes to the other, a damaged cloud copy is never downloaded (it's reported and
replaced), a write the cloud refuses (quota, offline) leaves the local save standing. The
achievement record is a slot, so it goes to the cloud too.

### The unlock toast

The game UI layer shows a toast for every achievement unlocked in this run, one after another
(`GameUILayer.achievementToasts`): the `achievementToast` UI Builder preset (top right: the icon,
"Achievement Unlocked", the name and description; it slides in and fades out) in the project's UI
style, or the project's own layout (`runtime.achievements.toastLayout`; `uiLayout.new {preset:
"achievementToast"}` makes an editable copy) reading `achievement.title` (localized by the key
`achievement.unlocked`), `achievement.id`, `.name`, `.description`, `.icon` and `.hasIcon`.
`toastSeconds` (default 4) and `toasts: false` (when the store's overlay shows its own) tune it.
Unlocks taken over from Steam at start don't toast.

### Steam (EngineSteam)

Turned on by `runtime.steam` in Project.json:

```json
"runtime": {"steam": {"enabled": true, "appID": 1000, "cloudSaves": true, "richPresence": true,
                      "pauseOnOverlay": true, "restartThroughSteam": false, "steamInput": true}}
```

(`appID` here and in the engine's tests is a placeholder: use the project's own from the Steamworks
partner site.) Nothing links the Steamworks SDK: `SteamworksBackend` loads its redistributable at
run time (`steam_api64.dll`, `libsteam_api.dylib`, `libsteam_api.so`: `$ACRO_STEAM_API`, beside the
executable, a macOS app's `Frameworks` folder, then the system's search) and calls its flat C API
with manual callback dispatch. Without the library, or with Steam not running, `startSteam()` logs
why and the game runs without it. `ACRO_FAKE_STEAM=1` runs the in-memory `FakeSteamBackend`
instead, to try a game's Steam features without the client.

`ScenePlayback.startSteam()` (GamePlayer and GameRunner call it; servers don't) and then, on the
first scene: cloud saves (`Steam.connect(saves)`: `SaveGames.cloud`, then `syncCloud()`), Steam
Input, achievements and stats (`Steam.connect(achievements)`: `SteamAchievements` as an
`AchievementPlatform`; at connect, achievements unlocked on Steam unlock here and ours go up, each
stat takes the larger value; unlocks are stored at once, stats every `commitInterval`, 30 s),
rich presence per scene (`scene` and `status` from the scene's name, `steam_display` =
`#Status_Playing` for a rich presence localization file), the pause menu when the overlay opens,
and quitting when Steam shuts down. Quit commits stats and shuts the API down.

**Steam Deck and Steam Input.** Controllers reach the game through Steam Input as XInput gamepads
with the player's Steam layouts applied, which the engine's gamepad input reads; `startInput`
takes a game's own action manifest. `Steam.isSteamDeck`, `recommendedUIScale` (1.25 on a Deck, so
text stays legible at 1280x800), `showKeyboard` (the floating keyboard over a text field on a Deck
or in Big Picture) and `deckProfile` hold the Deck Verified defaults; Steam's game language becomes
the player's preferred language (`ACRO_LANGUAGE`) unless set.

**Testing.** Everything above the backend talks to the `SteamBackend` protocol; `FakeSteamBackend`
keeps achievements, stats (with what reached the "server" on `storeStats`), a cloud with a quota,
rich presence and queued callbacks (`post(.overlay(active: true))`) in memory, and records every call.

### Steam depots (export)

`build.steam` in Project.json (`appID`, `depots` per platform `windows` / `macos` / `linux`,
`description`, `branch`, `output`) and `steam.depots` (or `game.build {steam: true}` after an
export) lay the exported builds out for `steamcmd` under `Build/steam`:
`scripts/app_build_<app>.vdf`, `scripts/depot_build_<depot>.vdf` (a recursive file mapping,
excluding `steam_appid.txt` and debug symbols), `content/<platform>/` (a copy of
`Build/<platform>-<arch>/`) and `README.txt` with the command. The redistributable is copied in
from `STEAMWORKS_SDK` when set. Exported builds of projects with Steam on carry `steam_appid.txt`
beside the executable for development runs. Nothing runs `steamcmd` or uploads.

Tests: `Achievements7CTests` and `SteamExport7CTests`; editor `Achievements7CToolsTests`.

## Talking characters: faces and lip sync (Roadmap 8C)

A character with a `Face` (Character Builder characters have one, with blend shapes on the head) changes
expression and mouths its dialogue lines. Tools.md "Faces: blend shapes, expressions and lip sync" has the
details; this is the gameplay side.

**Expressions.** Set `Face.expression` to a preset (neutral, smile, happy, frown, sad, angry, surprised,
blink, wink, browsUp, browsDown, jawOpen, pout) or a name in the face's own `expressions` (weights by
standard shape name); `intensity` scales it and `blendTime` is the crossfade. An `.animgraph` state with
`"expression": "angry"` sets it while that state plays. Faces blink on their own (`autoBlink`).

```swift
world.modify(Face.self, for: npc) { $0.expression = "surprised"; $0.blendTime = 0.15 }
```

```json
{"Name": "Guard", "Face": {"speaker": "guard", "expression": "frown", "expressions": {"smirk": {"mouthSmileLeft": 0.8}}}}
```

**Lip sync from dialogues.** Give each character's `Face.speaker` the dialogue's speaker id (a
`.character` instance gets its file name). When a `DialoguePlayer` shows a line, the face with that
speaker mouths it; with no match, the face on the conversation's own entity (the NPC with the
`DialoguePlayer`) does. A line node's `audio` (a sound file asset: `.wav`, `.ogg`, `.mp3`...; not a `.sfx`) plays from the
character and drives the mouth from its loudness and spectrum; without one the mouth follows the text at
about 13 sounds a second. Both are deterministic, so replays and networked clients that see the same
line see the same mouth. The subtitle stays up at least as long as the recording.

```json
{"id": "greet", "kind": "line", "speaker": "guard", "text": "Halt! Who goes there?", "audio": "Audio/Voice/halt.wav", "next": "ask"}
```

From code: `world.faces?.speak(npc, text: "Over here!")`, `speak(_:track:)` with a `VisemeTrack` from
`LipSync.track(samples:sampleRate:)`, `stopSpeaking`, `isSpeaking`. Visual Script: Set Expression, Get
Expression, Hold Viseme, Speak (Lip Sync), Stop Speaking, Is Speaking, Set Blend Shape.

**Other models.** A glTF model's morph targets work when they use ARKit names (`eyeBlinkLeft`, `jawOpen`,
`mouthSmileLeft`...; loose matches like `Blink_L`, `blendShape1.jawOpen` or `mouthOpen` count) or Oculus
viseme names (`viseme_aa`); otherwise map them with `Face.shapeMap` (`{"jawOpen": "Mouth_Open"}`). Set any
target directly with `BlendShapes.weights`.

## Touch, gestures and gyro (Roadmap 14C)

Phones and tablets report fingers and motion sensors to `Input` (iOS and Android windows call
`reportTouch` / `reportDeviceMotion`; the editor's touch simulation and `input.inject` steps inject
them). Positions are window points with the origin at the top-left, like `Input.mousePosition`.

```swift
let input = engine.input
for touch in input.touches where touch.phase == .began { spawnRipple(at: touch.position) }
for event in input.gestures.events {
    switch event.kind {
    case .tap: select(at: event.position)
    case .doubleTap: zoomIn(at: event.position)
    case .longPress: openContextMenu(at: event.position)
    case .swipe: if event.direction == .left { nextPage() }
    }
}
if let pinch = input.gestures.pinch { cameraDistance /= pinch.scaleDelta; cameraYaw += pinch.rotationDelta }
if let drag = input.gestures.drag { pan(by: drag.delta) }
```

**Touch life.** A touch is `began` the frame it goes down, then `moved` or `stationary`, and `ended`
or `cancelled` the frame it lifts; it is gone the next frame. `touchEvents` lists the frame's changes
in order (a tap faster than a frame shows as `began` then `ended`).

**Gestures** (`Input.gestures`, thresholds in `Input.gestureSettings`): a tap (short, barely moved),
a double tap (its first tap also reports as a tap), a long press (reported once at 0.5 s, then held in
`longPresses` until the finger lifts), a swipe (at least 50 points in at most 0.5 s, with a
`SwipeDirection`), a one-finger `drag` (past the 10-point slop: `began`, `moved`… `ended`) and a
two-finger `pinch` (`scale` / `scaleDelta`, `rotation` / `rotationDelta` in radians clockwise on
screen, `center` / `centerDelta`). Two fingers make no taps, swipes or drags. Touches a virtual
control or a UI widget took (`Input.claimTouch`) are left out, from the frame after they are taken.

**Input actions.** Bind actions to touches like keys:

```swift
var map = InputBindings()
map.buttons.append(.init("fire", [.mouseButton(.left), .touch(.tap, .right)]))   // a tap in the right half
map.buttons.append(.init("dodge", [.key(.space), .touch(.swipeUp)]))
map.buttons.append(.init("jump", [.gamepadButton(.south), .virtualButton("jump")]))
map.vectors.append(.init("move", [.composite(up: .key(.w), down: .key(.s), left: .key(.a), right: .key(.d)),
                                  .stick(stick: .left)]))                          // a virtual stick emulating .left counts
map.deltas.append(.init("look", [.mouse(scale: 0.003), .stick(stick: .right, speed: 3),
                                 .touchDrag(region: .right, scale: 0.006), .virtualLook(name: "look", scale: 0.006),
                                 .gyro(settings: GyroSettings(sensitivity: 1.2, smoothing: 0.03)),
                                 .gamepadGyro(settings: GyroSettings())]))
map.deltas.append(.init("zoom", [.pinch(scale: 1)]))
let actions = InputActions(bindings: map)
// each frame, after ui.update:
actions.update(engine.input, dt: dt)
yaw -= actions.delta("look").x; pitch += actions.delta("look").y
cameraDistance /= expf(actions.delta("zoom").x)
```

`TouchInput` is `press` (a finger is down), `tap`, `doubleTap`, `longPress` (held), the four swipes
and `drag` (held); `TouchRegion` is a preset (`full`, `left`, `right`, `top`, `bottom`, `topLeft`…)
or fractions of the screen, and the touch counts where it started. In JSON they are short strings:
`"touch.tap@right"`, `"touch.press@0.5,0,0.5,1"`, `"virtual.jump"`; `.input` keymaps take the same
text. A delta action adds up its bindings each frame, x right and y up: points for the mouse and
fingers (times `scale`), ln(scale change) for a pinch, radians for a twist, the stick times `speed`
per second, radians of view turn for the gyro.

**Gyro aiming** (`GyroSettings`, `GyroAim`): the rotation rate turns into view movement with a
deadzone (0.02 rad/s by default, subtracted so there is no jump), exponential smoothing (0.03 s),
`sensitivity` (view radians per radian the device turns), `verticalScale`, `invertX` / `invertY`
and the `orientation` the device is held in (`portrait`, `landscapeLeft`: top to the left,
`landscapeRight`). The camera is taken to look out of the back of the device, so turning it left
looks left. `.gamepadGyro` reads the pad that turns fastest (`Gamepad.motion`: DualSense, DualShock 4,
Switch Pro and Joy-Con through GameController on Apple platforms); a pad's frame is +x right, +y up,
+z toward the player, like a phone upright.

**On-screen controls.** `.ui` layouts take three touch widgets (docs/Builders.md "Touch controls"
in the editor repository): `virtualStick` (fixed or floating), `virtualButton` and `touchArea`. In
code they are EngineUI's `VirtualJoystick`, `VirtualButton` and `TouchLookArea`. Each claims the
touch that lands on it and reports by its name: `Input.virtualStick("move")`,
`isVirtualButtonDown("jump")`, `virtualLook("look")`, read by `.virtualStick(name:)`,
`.virtualButton(_:)` and `.virtualLook(name:scale:)`. One that emulates a gamepad stick or button
also drives every binding of it, so a game made for a gamepad runs on a phone with no new bindings.
`UIContext.update` hands the touches to the controls first, then the first other touch acts as the
pointer with the left button (taps press `.ui` buttons; `touchesDrivePointer`), and a touch on a
widget is claimed. The values last one frame: update the UI before the actions.
