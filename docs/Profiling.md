# Profiling: GPU passes and memory budgets

> Since the repository split, `Editor` runs from [acro-game-engine/editor](https://github.com/acro-game-engine/editor), and `Demo`, `SampleGame`, `Projects/SampleGame` and the web player `WebPlayer` are in [acro-game-engine/samples](https://github.com/acro-game-engine/samples); both depend on this engine (by path, `../engine`). Commands below that use them run there.

Acro measures GPU cost per render pass and tracks memory per asset type and per system. Budgets
per platform live in `Project.json`. This page covers the editor panels, the MCP tools agents use,
and the command-line checks for CI.

## Measure GPU time per pass, not frame time

Every backend times its passes with GPU timestamps: Metal counter samples, Vulkan timestamp
queries, WebGPU `timestamp-query`, and WebGL 2's `EXT_disjoint_timer_query_webgl2` where the
browser exposes it. These numbers lag the CPU by a frame or two. Unlike the command buffer's span,
they exclude time the GPU spends waiting for a drawable.

On macOS the frame time is capped by presentation (vsync or the compositor), so it isn't GPU cost.
Use the per-pass numbers. A pass name that repeats in a frame is numbered from the second
occurrence on: `shadow`, `shadow#2`.

## In the editor

- **Profiler panel** (tabbed after Stats): a timeline of the last 600 frames, each one a bar of its
  passes stacked in their colors. Below the bars are lanes for draws and triangles, and one for GPU
  memory. Hover a frame to see its passes. The table lists every pass over the newest 120 frames
  with its median, p95 and share of the frame. **Capture 120 Frames** runs `profiler.capture`;
  **Pause** freezes the view while recording continues.
- **Memory panel**: memory now, by entry (see below). Each entry that has a budget for the chosen
  platform gets a bar, orange near the limit and red over it. **Check Project** estimates every asset
  of the project against that platform's budget, as `Editor --memory-check` does.

The editor's own UI is part of the frame and of GPU memory. To measure a game without the editor,
run it under `GameRunner` or `Demo` with the game's MCP server (`ENGINE_MCP=http`), which has the
same `profiler.*` tools.

## MCP tools

| Tool | What it does |
|---|---|
| `profiler.capture {frames, name}` | Records the next N frames (default 120). Returns `passes` slowest first (`ms` = median, `mean`, `p95`, `share`, `frames`), `gpu`, `update`, `render`, `frame`, `draws`, `triangles` and `gpuMemoryMB`. Saved to `Library/Profiles/<name>.json`. |
| `profiler.top {count, frames, capture}` | The slowest passes over the frames already recorded (answers at once), or of a capture. |
| `profiler.compare {before, after?, frames?}` | Which pass got slower. `before` and `after` are capture names or `.json` paths. Without `after`, it captures new frames first, so one call answers. |
| `profiler.list` | The captures from this session and the ones saved in Library/Profiles. |
| `memory.get {platform}` | Memory by entry with totals, the platform's budget and what is over it. |
| `memory.check {platform}` | The whole project's assets estimated against the budgets (same as the command line). |
| `memory.setBudget {platform, set, remove, clear}` | Edits `Project.json` `memory.budgets`. |

A before/after check of a change, in two calls:

```
profiler.capture {"frames": 240, "name": "before"}
… make the change, reload …
profiler.compare {"before": "before", "frames": 240}
→ {"summary": "slower: shadow 1.020 -> 2.310 ms, +1.290 ms (+126%); GPU total +1.304 ms",
   "slower": [{"pass": "shadow", "before": 1.02, "after": 2.31, "delta": 1.29, "percent": 126.5}], …}
```

A pass counts as changed when its median moved by more than `thresholdMs` (0.05) and by more
than `thresholdPercent` (5). `warnings` flags captures from different backends or GPUs.

From the command line, `ENGINE_SCREENSHOT=out.png ENGINE_GPU_PROFILE=before.json swift run Demo`
writes the frames of an automated screenshot run as a capture. `profiler.compare` reads such
files by path.

## Memory entries

| Entry | What it measures |
|---|---|
| `gpu.buffer`, `gpu.texture`, `gpu.renderTarget`, `gpu.transient` | What the backends allocated, measured (`GPUMemory`). Metal counts each resource's `allocatedSize`. Vulkan counts the memory requirements of images and the sizes of buffers. WebGPU and WebGL 2 count the sizes they asked for. |
| `cpu.process` | Resident memory (the physical footprint on macOS, the resident set on Linux). |
| `asset.<kind>` | Loaded assets by kind (`texture`, `mesh`, `animation`, `prefab`, `material`, `animationGraph`), estimated: the CPU copy, and the GPU copy once uploaded. `asset.audio` is the sound files' sizes. |
| `cpu.<system>` / `gpu.<system>` | Systems registered with `MemoryTracker.register`. |

`driverGPUMB` in `memory.get` is what Metal reports for the whole device (`currentAllocatedSize`).

## Budgets

```json
"memory": { "budgets": {
  "default": { "gpu": 2048, "cpu": 4096, "asset.texture": 1024, "maxAsset.texture": 64 },
  "web":     { "gpu": 512, "asset.texture": 256, "maxAsset.texture": 16 }
} }
```

Limits are in megabytes. Each platform (`macos`, `windows`, `linux`, `web`) starts from `default`
and overrides keys of its own. The keys are:

- `gpu`: all GPU memory.
- `cpu`: the process.
- Any entry id (`asset.texture`, `gpu.renderTarget`): that entry's CPU plus GPU bytes.
- `maxAsset.<kind>`: a single asset of that kind.

Textures are estimated as the cook compresses them (one byte per texel, unless `build.textures`
is `asImported`).

- **At import**, an asset over a `maxAsset.<kind>` limit is reported as a warning in the console.
  So are the loaded assets of a kind going over `asset.<kind>`.
- **In CI**, `Editor --memory-check <project> [--platform web] [--json]` loads every asset,
  estimates it, and exits with code 3 when a budget is over (0 when everything fits).
- **Measured**, `GameRunner <target|none> <scene> --memory-check [--frames 120]` runs the scene,
  then checks the measured memory against this platform's budget. It exits with code 3 when a
  budget is over.

## Limits

- `cpu.process` isn't read on Windows or in the browser yet. `cpu` budgets then fall back to the
  sum of the CPU entries.
- Swapchain images aren't counted (the window system owns them). Neither are images in lazily
  allocated (memoryless) memory.
- Asset sizes are estimates from their data. Audio is the file size, not the decoded samples.
