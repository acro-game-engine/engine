# Gameplay scripting: Swift game modules vs embedded Lua / Wasm

> Since the repository split, `Editor` runs from [acro-game-engine/editor](https://github.com/acro-game-engine/editor), and `Demo`, `SampleGame`, `Projects/SampleGame` and the web player `WebPlayer` are in [acro-game-engine/samples](https://github.com/acro-game-engine/samples); both depend on this engine (by path, `../engine`). Commands below that use them run there.

Decision record for card 606 (epic #548). What we have: game code in Swift, built as a game
module and hot-reloaded by the editor (README › Game modules and hot reload). The question: is
that enough, or should the engine embed a scripting runtime (Lua, or a WebAssembly runtime such
as wasm3 / WAMR / Wasmtime) for gameplay code?

## Measured: Swift game modules

M5 MacBook Air, debug build, editor playing the starter scene with SampleGame's components; a
one-line change in `SampleGame.swift`, then `game.reload` (five runs):

| Step | Time |
|---|---|
| `swift build --target SampleGame` (one file recompiled) | 1.26–1.41 s (0.9 s when nothing changed: mostly swift-build planning) |
| Link the target's objects into a module | 0.16–0.24 s |
| Load (copy, `dlopen` binding ~Engine symbols, register) | 0.12–0.15 s |
| Swap (serialize game components, unload, re-register, restore; scene and snapshot) | < 1 ms |
| **Command to new code running** | **1.57–1.71 s** |

The game kept playing through the reload with its state (positions, components' runtime fields,
physics) intact. A compile error leaves the old code running and puts the diagnostics in the
console.

**Update (card 657):** reloads now skip SwiftPM after the first build: the `swiftc` command line
SwiftPM used for the game target is cached and replayed as one `swiftc -emit-library` call that
compiles and links the module (README › Game modules › Faster rebuilds). Same one-line change
while playing, measured on a loaded machine (other builds running, load average 10–25):

| | Direct `swiftc` | `swift build` + link (before) |
|---|---|---|
| Compile (+ link) | 0.8–1.3 s (0.42–0.52 s idle) | 1.4–2.9 s + 0.2–0.35 s |
| **Command to new code running** | **0.95–2.07 s, median 0.93–1.17 s** | **1.8–3.4 s, median 2.26 s** |

On an idle machine that is about 0.7 s against the 1.57–1.71 s above. The swap grew from < 1 ms
to 5–9 ms: it now also converts the undo history and writes a crash-recovery checkpoint. The game
target is compiled whole; games can now be several targets (library targets are linked from
SwiftPM's objects), so stable code can move out of the target that is recompiled.

**Update (1.32):** the first build skips SwiftPM too. Library targets in the game's own package
are compiled with one direct `swiftc` call each (into `.build/game-modules/<config>-libraries/`),
then the game target against them and the host's compiled engine modules, and a change in a
library target recompiles it directly. Installed editors ship those modules (`EngineModules`, see
`GameModuleHost.swift`), so a new project's game code builds in about a second there too, without
an engine checkout.

**Update (1.33.2):** binary modules only load with the compiler *and SDK* that built them, so the
release archives also carry the engine's source (`EngineSource`) and `modules.json` records the
SDK and each module's exact compile settings. An editor whose Xcode SDK (or compiler) differs from
the release machine's rebuilds the modules once, in the background at launch, into
`~/Library/Caches/Acro/engine-modules/<key>` (`GameModuleRebuild.swift`); game builds wait for it.

## Comparison

Swift figures are measured above; Lua and Wasm figures are typical published ones, not measured in this engine.

| | Swift game modules (built) | Lua (e.g. Lua 5.4 / LuaJIT) | Wasm runtime |
|---|---|---|---|
| Iteration (one-line change) | ~1.7 s, with play state kept | ~10–50 ms to re-run a chunk; state kept only if the script is written for it (tables survive, closures don't) | compile to Wasm (Rust/AssemblyScript/C: 0.2–2 s) + instantiate (ms); state lives in linear memory, lost on re-instantiate unless serialized |
| Safety | No sandbox: game code runs natively with full access. In the editor, play mode runs it in a child process (`Editor --play-host`, the editor's docs/PlayHost.md), so a crash, `fatalError` or endless loop ends play with a crash report and the editor goes on; with that setting off (or in a shipped game) a crash ends the process, and unsaved editor edits are kept in recovery files | Sandboxed by construction (only what we bind); errors are catchable; infinite loops need instruction hooks | Strong sandbox (linear memory, explicit imports), fuel/epoch interruption; traps are catchable |
| Debugging | Full: Xcode / lldb attach to the editor, breakpoints in game code, Swift types, the same profiler | Separate debugger (mobdebug / VS Code adapters), print debugging in practice; no engine-side types | Poor in-engine: DWARF in Wasm is patchy across runtimes; mostly logging |
| Performance | Native, same as engine code; direct access to `World` queries, no marshalling | Interpreter 10–50× slower than Swift for math-heavy code (LuaJIT 2–5×, but no iOS JIT); every ECS access crosses a binding | Interpreted (wasm3) ~5–15× slower; JIT/AOT runtimes near native, but every host call marshals across the boundary and component data must be copied into linear memory |
| Engine API surface | All of Engine, typed, nothing to maintain | Hand-written or generated bindings for every type and call; reflection (`FieldDescriptor`, Codable) helps for components only | Same binding problem as Lua, plus a memory-layout ABI for shared data |
| Platforms | macOS, Linux, Windows (linked against the host's import library; no fast rebuilds yet). **iOS/tvOS: no** — loading code at run time is forbidden, so shipping builds link the game statically (fine) and on-device hot reload is impossible | Everywhere, including iOS (interpreted) and consoles | Everywhere with an interpreter; JITs not on iOS |
| Ship path | Link the game target into the app normally; the module ABI is only for the editor | Ship scripts as assets; patchable without an app update (store policies permitting) | Ship `.wasm` as assets; same |
| MCP / agent friendliness | Good: agents already edit Swift files, `game.reload` returns compiler errors and a structured report; the type checker catches mistakes before they run | Agents write Lua well, errors only at run time; reload is near-instant so the loop is fast; needs docs for our bindings | Agents must also drive a second toolchain; slowest loop of the three |
| Cost to build | Done (this card) | Weeks: runtime, bindings, ECS bridge, inspector integration, debugger story | More than Lua: runtime choice, ABI, toolchain per language |

## Scripts without registration

A `Script` (a component with `init()` and `update(_ context:)`) needs no registration. Before
every build (editor reload, `GameRunner`, Build Game, `script.new`) the host scans the game
target's Swift files for types conforming to `Script` (directly, through an extension, or through
a protocol in the target that refines it) and rewrites `Sources/<Target>/ScriptRegistry.generated.swift`
when its contents change. That file defines a second entry point, `acro_scripts_v1`, called after
the hand-written `acro_module_v1`; a type the hand-written one already registered is skipped. The
hand-written entry point is optional: without it the module is named after its target, so a game
can be only script files. Exported games call both entry points the same way.

The scan is textual (comments and strings ignored). Generic, nested, local and `private` types
are left out and listed at the end of the generated file; register those by hand. Plain
`Component`s aren't discovered: they have no required `init()`, and usually come with systems
that go in the entry point anyway.

## Recommendation

Stay Swift-only for gameplay code, with game modules and hot reload as built. The iteration loop
(~1.7 s, state preserved) is already in the range where scripting's advantage is small, while
Swift keeps the things a scripting layer would cost: native performance, the whole typed engine
API with no bindings to maintain, one debugger, one language for engine and game, and compile
errors an agent can read before anything runs. The two real gaps are safety (game code can crash
the editor) and run-time code on iOS; neither needs a second language yet.

Revisit embedding a runtime (Wasm before Lua, for its sandbox and language choice) only if one of
these becomes a requirement: modding / user-generated content, downloadable gameplay updates on
iOS or consoles, or running untrusted code (e.g. agent-written code in a shared editor).

## Follow-up card suggestions

Done in card 657: faster rebuilds (direct `swiftc`), crash recovery files (autosave + fatal-signal
hook, offered on the next launch), multi-target games, `willUnload` / `didLoad` state hooks (ABI
1.1), undo kept across reloads, no more Objective-C duplicate-class noise. Still open:

1. ~~**Real crash isolation**~~ (done: out-of-process play). A Swift trap can't be caught and
   continued from in-process (no unwinding; leaving the signal handler with `siglongjmp` skips
   deinitializers and `defer`s and leaves locks, the runtime's exclusivity-tracking list and the
   world's iteration state broken), so the editor plays the game in a child process instead: the
   world is simulated there and mirrored into the editor every frame (`WorldMirrorSource` /
   `WorldMirrorTarget`, EngineNet), including network play, playtests and game code reloads while
   playing; see the editor's docs/PlayHost.md. Still open: running a crashed game's last frames
   again under a debugger automatically, and isolation for shipped games (a launcher process).
2. **Incremental direct compiles** for large game targets (an output file map and `-incremental`,
   or a long-lived build service), once a game target is big enough for whole-module recompiles
   to hurt.
3. **Fast rebuilds on Windows**: game modules load there (linked against the host's import
   library, see `GameModule.swift`), but every reload is `swift build` and a link, because the
   captured `swiftc` plan assumes POSIX paths and quoting.
4. **Only if needed:** a Wasm scripting prototype (WAMR or wasm3) for sandboxed mods, behind the same
   `GameModule` registration shape.
