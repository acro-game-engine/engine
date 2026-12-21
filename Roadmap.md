# Roadmap

Planned engine features, grouped into waves. Builder-specific gaps stay in [Tools.md](Tools.md);
when an item here ships, move its notes to the changelog and Tools.md, then delete it from this
file.

Every item that adds content follows the builder pattern from Tools.md: a JSON file under
`Assets/` (every key optional), an importer, MCP tools (`<name>.new`, `.get`, `.set`, `.edit`,
`.open`, plus a `.preview` PNG and `.examples`), and an editor tab. That way an AI agent can author
and apply the feature in a few calls, and problems come back as warnings.

## How waves work

A wave is three tasks that three background agents can build at once, each in its own worktree,
without editing the same code much. Within a wave, each task belongs to a different area (lane)
and lists the modules it touches. The rendering lane gets at most one task per wave, since every
rendering feature edits `EngineRendering` and the shaders.

Waves are ordered by importance and by what they need: a wave only builds on earlier waves. The
first wave left is the most important, and later waves are progressively less. Shipped tasks are
removed from this file: their notes are in CHANGELOG.md, and what they left is in Tools.md. The
waves were renumbered from 1 on 2026-12-21: references such as "Roadmap 8B" in the changelog,
Tools.md, the docs and code comments use the old numbers.

A few files are edited by almost every task: the Demo scene list, the `BuiltinCommands` list,
the builder registry, `CHANGELOG.md`, `docs/MCPTools.md` and `Tools.md`. Merge the tasks of a
wave into main one at a time, and resolve these files during each merge. Before merging, check
that test component names and demo scene names don't clash between tasks.

| Wave | Task A | Task B | Task C |
|---|---|---|---|
| 1 | Windows dedicated servers | Templates: what's left | Debugger for game code |
| 2 | Biome painter | Snapping, align and undo history | In-editor AI chat panel |
| 3 | Destruction | Squad tactics | Templates: survival and arena |
| 4 | Subsurface scattering | Vehicles | Text-to-level and dungeons |
| 5 | Motion matching | Telemetry and auto-balance |  |
| 6 | Interactive tutorials and video capture | AI agent cookbook | Sample game gallery |
| 7 | GPU smoke and fire | Texture painter | Scene diff/merge and large files |
| 8 | UV unwrapping and baking | Packages | Quests and encounters |
| 9 | Runtime character creator | Split-screen and cinematic cameras | Screen reader |
| 10 | Hardware ray tracing | Mounts, flying and swimming | Ropes, soft bodies and fluids |
| 11 | Virtual textures | Procedural creatures | Modding |
| 12 | Meshlets and mesh shaders | Visual Script compiled to Swift |  |

---

## Wave 1: loose ends and a debugger for game code

### 1A. Windows dedicated servers

Lane: multiplayer. Touches `Engine/Server`, `EngineKit/Server`, `GameRunner`.

- **Windows dedicated servers:** the transports already run on Winsock (`UDPTransport`,
  WebSocket, `PunchTransport`, `RendezvousServer`), but `DedicatedServer`, `RendezvousHost`,
  `ServerHealthEndpoint` and `ServerLog` are compiled for macOS and Linux only (POSIX signals,
  `usleep` / `clock_gettime`, BSD sockets for the health endpoint). Port them (console control
  handler for shutdown, the health endpoint over `NetSocket`), and the Windows server export.

### 1B. Templates: what's left

Lane: gameplay. Touches the samples' project templates, `PlaytestHeadlessHost` and the
behavior tree runner.

What the action and platformer templates left:

- **Menus in headless playtests:** `PlaytestHeadlessHost` has no UI tree, so a playtest can't
  press a menu button (the action template's title screen New Game is checked by a test instead).
- **Behavior tree facing:** trees turn an NPC's -Z toward where it goes, while Character Builder
  characters face +Z; the action template's grunts turn themselves (`turnSpeed: 0` and a script).
  A per-tree or per-runner forward axis would remove the workaround.

### 1C. Debugger for game code

Lane: editor. Touches `EditorPlayHost.swift` / `EditorPlayHostChild.swift`, the Script Editor and a
new debugger panel.

- Set breakpoints in game Swift code from the editor and inspect variables and entity state while
  paused, using LLDB with the hot-reloaded module. Pairs with the Visual Script debugger.
- LLDB attaches to the play-host process (editor docs/PlayHost.md), so a stopped game doesn't freeze
  the editor. Left: driving LLDB from the editor (breakpoints in the Script Editor's gutter, the
  paused stack and variables in a panel, continue and step), and breakpoints that survive a
  game-code reload.

## Wave 2: painting worlds, editor comfort

### 2A. Biome painter

Lane: world. Touches the Terrain Builder in `EditorBuildersWorld` and a new `.biome` importer.

- Paint biomes that drive terrain layers, scatter, grooms, weather and ambient sound together,
  with blending at the borders. Uses a `.biome` file and `biome.paint` so an agent can lay out a
  world in a few calls.

### 2B. Snapping, align and undo history

Lane: editor. Touches `TransformTool.swift`, `ViewportTool.swift` and the undo system.

- **Snapping and align tools:** vertex, edge and surface snapping for the move gizmo, align and
  distribute, drop to ground, and pivot snapping. Includes `scene.align`/`scene.snap` MCP tools
  so agent-placed props sit flush.
- **Undo history browser:** a visual undo timeline across the scene and every builder tab, with
  thumbnails, jumping to any step, and branches kept when you undo and then edit.

### 2C. In-editor AI chat panel

Lane: AI tooling. Touches a new panel in `EditorCore` and `EditorMCP.swift`.

- A docked panel that talks to Claude using the editor's own MCP tools. Shows tool calls as they
  run, with undo grouping per request, and can attach the selection or a viewport screenshot.

## Wave 3: destruction, tactics, the big templates

### 3A. Destruction

Lane: physics. Touches `EngineMeshBuild` (fracture) and `EnginePhysics`.

- Mesh Builder Voronoi fracture is baked when a part is imported. Pieces break off when hit hard
  enough, with debris pooling and VFX/sound hooks.

### 3B. Squad tactics

Lane: NPC AI. Touches the behavior system and navigation.

- Cover points generated from the navmesh, flanking, suppression roles and shared squad memory,
  built on perception, the navmesh and crowds.

### 3C. Templates: survival and arena

Lane: templates. Touches `Projects/` only.

- **Open-world survival:** streaming, biomes, weather, day/night, inventory and crafting.
- **Online arena:** lobby, replication, rollback option, dedicated server and the network
  debugger.

## Wave 4

### 4A. Subsurface scattering

**Pulled forward (2026-11-27): done** as skin and eye shading, see Tools.md "Skin and eyes".

Lane: rendering. Touches `EngineRendering` lighting.

- A screen-space diffusion profile for skin and wax, and thin-surface transmission for leaves and
  ears. Pairs with grooms and facial blend shapes.

### 4B. Vehicles

Lane: physics. Touches `EnginePhysics` and a new `.vehicle` tab.

- Raycast wheels with suspension, tire friction curves, a drivetrain and a `.vehicle` builder.

### 4C. Text-to-level and dungeons

Lane: content. Touches new MCP tools and the GridMap builder in `EditorBuildersWorld`.

- **Text-to-level:** one MCP call turns a short brief into a level. It lays out GridMap rooms,
  terrain, paths and scatter, then checks that the level can be walked through, using navigation.
- **Dungeon generator:** rooms, corridors, keys and locks from a seed, built from GridMap pieces.
  Checked to be solvable using navigation, with a `.dungeon` file and tools to regenerate it. An
  agent can then tweak single rooms.

## Wave 5

### 5A. Motion matching

Lane: animation. Touches the Animation Graph in `EngineAssets` and `EditorBuildersAnimation`.

- Pick poses from a clip database by trajectory and pose features. It is an Animation Graph node,
  so it mixes with state machines and IK.

### 5B. Telemetry and auto-balance

Lane: AI tooling. Touches a new telemetry module, `GameRunner`, and Scene view overlays.

- **Analytics and telemetry:** opt-in gameplay event logging from exported games (deaths,
  positions, timings) to a file or an endpoint you host. The editor shows heatmaps and paths in
  the Scene view, and `telemetry.*` MCP tools let an agent find balance problems.
  - Done (ACRO_NEEDS 35, docs/LiveOps.md "Telemetry"): the basics. Opt-in client telemetry
    (`TelemetryConsent`, `TelemetryClient`; exported players, GameRunner clients, web builds, bots):
    session start and end, zone changes, deaths, quest completions, frame-rate buckets and a game's own
    events, batched to the account service (`POST /v1/telemetry`, `acro_telemetry_events`) with an
    anonymous install id, caps, rate limits and a retention period; shown on the realm's Grafana
    dashboard. Also from item 35: Prometheus metrics, GM tools over MCP with an audit log, crash reports.
  - Still open: positions and timings, heatmaps and paths in the Scene view, `telemetry.*` MCP tools.
- **Auto-balance:** agents play many headless runs and tune Data Table values toward targets you
  set (win rate, time to kill, economy curves). Every change is reported with before and after
  numbers. Builds on agent playtesting, telemetry and the dedicated server build.

## Wave 6: documentation and learning

### 6A. Interactive tutorials and video capture

Lane: editor. Touches a new tutorial overlay and capture commands in `EditorCore`.

- **Interactive tutorials:** step-by-step tutorials in the editor that highlight the UI and check
  each step through the command registry (so the same tutorials can test the editor). Covers a
  first scene, first builder and first game module.
- **Video capture:** record GIFs and MP4s of the editor or a running game (`capture.*` MCP tools),
  with a cursor overlay, for docs, bug reports and the sample gallery.

### 6B. AI agent cookbook

Lane: docs. Touches `Evals/` and `docs/` only.

- Tested MCP recipes for common tasks (make a character, build a level, tune a material, groom a
  creature), run as evals in `Evals/` so they stay correct.

### 6C. Sample game gallery

Lane: templates. Touches `Projects/` only.

- Small complete games, one per major feature, each with a write-up and checked by agent
  playtesting in CI.

## Wave 7

### 7A. GPU smoke and fire

Lane: rendering. Touches VFX rendering in `EngineRendering` and the VFX Builder.

- Grid-based 3D fluid volumes (advection, pressure solve, temperature) for smoke, fire and
  explosions in the VFX Builder, raymarched with lighting and shadows. Wind and weather affect
  them.

### 7B. Texture painter

Lane: content. Touches a new painting tab in `EditorBuildersMesh` and proctex.

- Paint albedo, roughness, metallic and normal maps on meshes in layers, with masks, brushes from
  proctex noise, and the result saved as builder data an agent can edit.

### 7C. Scene diff/merge and large files

Lane: team. Touches scene serialization tools, `Scripts/` and `ProjectScaffold.swift`.

- **Scene and prefab diff and merge:** readable diffs of scene, prefab and builder JSON by entity
  and component, plus a 3-way merge tool and a git merge driver.
- **Large-file asset storage:** Git LFS setup in new projects for textures, audio and glTF, or
  content-addressed storage so the Library cache and cooked output can be shared across machines.

## Wave 8

### 8A. UV unwrapping and baking

Lane: content. Touches `EngineMeshBuild`.

- Automatic UV unwrapping and packing, lightmap UVs, and baking normal, AO and curvature maps from
  high-poly to low-poly, including Mesh Builder sculpts.

### 8B. Packages

Lane: editor. Touches the asset database and a package browser panel.

- Share builder files, presets, styles and scripts as versioned packages across projects, with
  dependency resolution and a package browser in the editor.

### 8C. Quests and encounters

Lane: gameplay. Touches gameplay components, `SaveGames.swift` and Dialogue templates.

- Fetch, defeat, escort and delivery encounters made from items, NPCs and Dialogue templates,
  scaled by difficulty. Needs a basic quest state model (objectives and rewards, saved through
  `SaveGame`). Quest graphs were not picked, so keep it minimal.
- **Status (2026-12-02):** the quest model is done, bigger than planned (ACRO_NEEDS 12,
  docs/Gameplay.md "Quests, objectives and per-player phasing"): `.quest` files (kill, collect,
  gather, interact, deliver, escort, reach, use item and custom event objectives; prerequisites,
  chains, repeatable and daily; xp, money, item, choice, reputation and loot rewards), per-player
  records in a `QuestStore` (memory or `SaveGame`), group kill credit, dialogue event nodes,
  `Phase` per-player phasing, typed net messages and `quest.*` tools. Still to do: the encounter
  templates scaled by difficulty, a quest log / tracker `.ui`, quest markers, Visual Script nodes,
  phasing in replication relevance (ACRO_NEEDS 2).

## Wave 9

### 9A. Runtime character creator

Lane: animation. Touches the Character Builder runtime and a default `.ui` layout.

- A customizer players use in game, with body and face sliders (blend shapes), outfits
  (equipment attachments), groom and color choices. Saved through `SaveGame` and replicated in
  multiplayer.
- **Status (2026-12-02, ACRO_NEEDS 31):** done on the item 31 branch: `CharacterAppearance`
  (replicated) built at run time by the "appearance" system from `.race` data (8 built-in races x 2
  body types), body and face sliders as deformations of one cached body (about 7–10 ms a change, 43–55 ms in full plate,
  release), region-covering equipment with skinned shells, helmets hiding hair, sheathed weapons, dye;
  the `CharacterCreator` on the account create screen; `race.*` / `appearance.*` tools. Saved as the
  account character's appearance and sent in the connect token (not `SaveGame`). Open: authored blend
  shapes, armor authored on the skeleton, a barber.

### 9B. Split-screen and cinematic cameras

Lane: cameras. Touches the camera rigs, the Timeline builder and multi-view rendering setup.

- **Split-screen:** local split-screen for 2 to 4 players, with input devices assigned per player,
  a game UI layer per viewport and a render-scale budget per view.
- **Cinematic camera tools:** camera rails on `.path` curves, look-at and framing constraints,
  depth-of-field focus pulls, shot cuts and blends as a Timeline camera track, and an in-game
  photo mode (free camera, post-FX sliders, hide UI).

### 9C. Screen reader

Lane: text and UI. Touches `EngineUI` and platform accessibility bridges.

- Game UI layouts expose labels and focus order to VoiceOver, Orca and Narrator. The UI Builder
  warns about elements without labels.

## Wave 10

### 10A. Hardware ray tracing

Lane: rendering. Touches `EngineGraphics` backends and `EngineRendering`.

- Ray-traced shadows, reflections and AO through Metal ray tracing and Vulkan ray queries, used
  when the GPU supports it and falling back to the raster paths.

### 10B. Mounts, flying and swimming

Lane: animation. Touches locomotion, the Animation Graph and 3D navigation.

- **Mounts and riding:** mount and dismount, a rider attached with IK to saddle sockets, mount
  locomotion through the Animation Graph, and mounts NPCs can ride.
- **Flying and swimming:** locomotion modes for flight (glide, hover, flap) and swimming (surface
  and underwater, with buoyancy from water), plus 3D volume navigation for flying and swimming
  NPCs.

### 10C. Ropes, soft bodies and fluids

Lane: physics. Touches `EnginePhysics` and VFX particles.

- **Ropes and chains:** constraint chains that can be swung on, climbed and attached to bodies or
  bones. Drawn as `.path`-style sweeps or chain-link instances.
- **Soft bodies and fluids:** jiggle and squash soft bodies (shape matching, can also be applied
  to character parts) and small-scale SPH particle fluids for pours, splashes and slime, drawn
  through the VFX renderer.

## Wave 11

### 11A. Virtual textures

Lane: rendering. Touches `EngineRendering` texture sampling and the cooker.

- Streaming page-based textures for large terrains and texture-heavy scenes, with a feedback
  pass, a page cache and Library-cooked tiles.

### 11B. Procedural creatures

Lane: content. Touches `EngineMeshBuild` (rigging, skinning) and the Mesh Builder.

- Mesh Builder bodies get an automatic rig, skin weights and procedural walk cycles for any number
  of legs. Works with IK foot placement and grooms.

### 11C. Modding

Lane: platform. Touches asset loading at runtime and the export pipeline.

- `.acro` mod packs made of builder files and visual scripts, loaded at runtime in a sandbox (no
  native code). Includes a mod browser in exported games, load order and conflict reports.

## Wave 12

### 12A. Meshlets and mesh shaders

Lane: rendering. Touches `EngineGraphics` and `EngineRendering` geometry.

- Cluster-based geometry with per-cluster LOD and culling (a small Nanite-style path), using mesh
  shaders where available and compute plus indirect draws elsewhere.

### 12B. Visual Script compiled to Swift

Lane: scripting. Touches the Visual Script compiler in `EditorBuildersLogic` and the game-module
build.

- Shipping builds turn `.vscript` graphs into Swift that runs in the game module, at native speed
  and with the same behavior. Tests run both forms and compare the results.
