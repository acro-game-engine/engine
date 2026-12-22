# Editor builder tools

Builder tools let people and AI agents author game content inside the editor without outside
programs. Each one follows the same pattern as the Mesh Builder:

- **A file type** under `Assets/` (JSON, every key optional) that is the source of truth.
- **An importer** that turns it into engine objects (meshes, materials, prefabs, textures,
  sounds…), so the result is placed, packed and hot-reloaded like any asset.
- **MCP tools** (`<name>.new`, `.get`, `.set`, `.edit`, `.open`) so an agent can build and tweak
  it in a few calls, with problems reported back as warnings.
- **An editor tab** next to the Scene view with a live preview and a sidebar form; every change
  is written to the file as one undo step.

## Shipped

### Mesh Builder (`.meshbuild`)

Models built from shapes (box, sphere, dome, cylinder, cone, capsule, torus, tube, plane,
wedge, pyramid, lathe, extrude, sweep, loft, sculpt, foliage, group pivots) with a part hierarchy, colors, textures, PBR settings, glow, and
keyframe or ready-made animations (spin, bob, swing, pulse, shake). The Mesh Builder tab shows
the model in its own viewport with picking, Move / Rotate / Scale gizmos and live animation
preview. Tools: `meshBuild.new`, `meshBuild.get`, `meshBuild.set`, `meshBuild.edit`,
`meshBuild.open`, `meshBuild.preview`, `meshBuild.compare`, `meshBuild.examples`. See docs/Builders.md › Mesh Builder.
0.17.0 agent-results work:
Agent feedback loop: every result carries `bounds` (size, min, max, base; per-part boxes in
`get`) and spatial warnings (floating, buried, hidden, zero/negative size, out-of-scale parts, a
model off y=0), measured on the generated geometry through the parent chain, mirror / repeat
copies included (the scale check counts each source part once).
`meshBuild.preview` renders a 2x2 PNG (orthographic front/right/top, 3/4 perspective) of the
model in a world of its own, with grid, labels, highlight outline and animation posing (needs the
editor window). `meshBuild.examples` returns three warning-free builds; the tool docs now state
the axes, origin, rotation order, cylinder orientation and reference sizes.
Shapes: `bevel` (rounded boxes and cylinder rims), `lathe` and `extrude` (`profile` in meters,
`size` multiplies it; bad profiles warn and build nothing).
Symmetry: `mirror` ("x" or ["x","z"]) and `repeat` {count, offset, radial} copy a part and its
subtree (repeat, then mirror); mirror copies swap Left/Right, Top/Bottom, Front/Back in names
and play mirrored animations; results list them in `copies`. Importer version 2.
Curves: `sweep` (a circle of `radius` or a `profile` along a centripetal Catmull-Rom `path`,
rotation-minimizing frames, `radii` taper, `closed` loops, `straight: true` mitred corners, capped
ends) and `loft` (`sections` {at, size, roundness superellipse 2^r, or profile} along `axis`
y/z/x, monotone cubic between sections or straight panels, auto-aligned rings, hard profile
corners, capped ends); `deform` on any mesh part (taper, bend, twist, noise, in order, before
mirroring) with edge-length `subdivide` (0-6, default 3, 60k-triangle cap) and normals recomputed
keeping hard edges. Mesh Builder rows for path points, loft sections and deformers; three new
examples (sailboat, gnarled tree, desk lamp). Importer version 3.
Merged with sculpt: the curves' straight-segments switch is `straight: true` (not `smooth`, which
is a sculpt child's melt radius). (Sweeps, lofts and deformed children now work in sculpts: see
"Sculpt looks and mesh fields" below.)
Curves not done: (twist, `up`, loft spines and section turns: see "Shape options" below); deformers always work
along the part's Y (no bend or taper along X or Z; rotate the part instead); bend has no
`center`/range (it bends the whole height); noise is isotropic (no stretched bark grain); UVs are
stretched by deformers; no self-intersection warning for sweeps that cross themselves (viewport
handles: see "Handles and profile panel" below); deformed parts are rebuilt on every check (no geometry cache), so a build with many
large noisy parts takes a second or so to check in release.
Not done: no warning for rotations that make no visible difference (round shapes); spatial checks
use rest-pose AABBs, so a rotated part's box can hide a small gap and parts that collide only
while animating aren't caught; `bounds` in a posed preview are still the rest pose's; preview
labels overlap when part centers line up (extrude bevel and holes, lathe angle and wall: see
"Shape options" below); open lathe ends on the axis use the slant normal; lathe caps use lathe
UVs; the 40° sharp-edge threshold is fixed. No `mirrorName` key (naming rule is fixed); renaming
a source doesn't rename tracks or `partColors` that name its copies explicitly; a drag starting
on a copy may move it for that one drag before selection jumps to the source; mirrored textures
read backwards.
Handles and profile panel (Mesh Builder tab): a selected sweep or ribbon shows its path as a line
(the same centripetal spline, or straight segments) through its parent chain, mirror / repeat
copies excluded, with a dot per point; drag a dot to move the point in the camera's plane, or
click it and drag the Move gizmo's arrows / planes for one axis or plane (snapping follows the
toolbar). A selected loft shows each section's ring (superellipse or profile) and a dot at its
center on the axis (drag along the axis: `at`) and a square on the ring's edge per size component
(drag: `size`; a section shrunk to a point keeps its squares a little way out). The toolbar shows
"Point 2 of 5" / "Section 3 of 4" with Insert (after the selection: halfway along the curve,
or one step past an open end; a section halfway in position, size and roundness), Delete, Up
and Down (a point swaps along the path with its taper; a section trades its shape with its
neighbour, both keeping their positions on the axis). A lathe, extrude or profiled sweep opens a
2D profile panel under the view: grid fitted to the profile (lathe: the axis and the mirrored
silhouette), drag points, drag the ring at an edge's middle to insert a point there, Delete /
Backspace or the Delete button, Insert, and a Snap to grid toggle (off by default: points round
to 0.1 mm; on: to the grid's round step; lathe radii stay ≥ 0). Each drag (or insert-and-drag) and each button is one undo step; while
dragging, the file is written live at most 12 times a second without undo steps
(`MeshBuilderView.beginLiveEdit` / `flushLiveEdit` / `endLiveEdit`,
`EditorSession.applyMeshBuild(_:to:label:previous:)`), so the model and number rows follow.
Points are read and written only through `MeshBuildHandleEdits` (MeshBuildHandleEdits.swift).
Handles / profile panel not done: no handles in the viewport for profiles (the panel only), for
per-point `radii` (the × rows), deformers or a loft section's own `profile` points; no box
select or multi-point drag (Esc now cancels a handle or gizmo drag: see "Reference comparison
and viewport access" below); no keyboard shortcuts for Insert / Delete / reorder in the viewport (buttons
only; Delete / Backspace work in the profile panel); the profile panel can't zoom or pan (it
refits to the profile after each drag) and doesn't reorder points; handles of a sweep that is a
sculpt child are drawn on its pivot, but the live preview remeshes the whole sculpt (slow for
large sculpts: the live writes are throttled, not cheaper). A loft with a `path` shows its spine
as path dots (same edits as a sweep's) plus its sections' rings and dots placed on the spine
(`MeshBuildPart.loftSectionFrames`, turned by `rotate` / `twist`); a section's center drags along
the spine's direction there (`at` changes by the fraction of the spine's length), not along the
curve itself.
Reference comparison and viewport access (MeshBuildCompare.swift, MeshBuildSilhouette.swift;
docs/Builders.md › Comparing with reference images, › Driving the Mesh Builder's view): new tool
`meshBuild.compare` (a tool of its own, not a `reference` key on the preview: other arguments, a
different result and picture, and it runs headless because the scores are measured on the CPU;
the preview stays the quick look). `reference` (front) or `references` {front, right, top, back,
left, persp}: images under the project, subject by alpha or a backdrop color (`background`,
`tolerance`), aligned on the model's box (centered, standing on its bottom; top view centered),
scaled by `referenceSize` {width, height, depth} m or fitted to the model's height (`fit`). The
model's silhouette is rasterized from its triangles on the tile's pixel grid. Per view: `iou`,
sizes, up to six `issues` biggest first (built mirrored: which parts to move across x = 0; an
edge beyond or short of the reference's; bands wider / narrower / taller / shorter with which edge
sticks out; extra / missing areas with place, world extent, share and the part drawing or nearest
them), `profile` (widths at six heights, for lathe profiles and loft sections), `parts` (box on
the image + world extent), `tiles`; `summary` (mean IoU and the first fix), `feedback`, `score`,
`rendered`. Picture: per view the render with the reference outline (cyan) and a difference map
(gray / orange model only / blue reference only), `layout: "sideBySide"` adds the aligned
reference; part boxes and names drawn on the CPU with the UI font (`MeshBuildCanvas`). Headless:
reference and difference tiles and all scores. UI tools: `ui.click` / `ui.drag` / `ui.scroll`
take `viewport` ("scene" or a builder tab's panel id: "meshBuilder", "vfxBuilder"…) with `point`
relative to that view (tab brought to the front; `EditorBuilderTab.viewportWidget`,
`EditorApp.revealViewport` / `viewportInput` / `builderViewport(at:)`, frames fed through the
tab's `update`); a raw window point over a builder view now reaches it too. `ui.drag {release:
false}` holds the button (`EditorApp.heldViewportPointer`; real frames feed that view the held button, `heldViewportInput`, so the window's mouse doesn't end it; Esc cancels and lets go; the next ui.drag continues it, other
pointer actions release first; results say `held`, `viewportName`). `ui.key` passes keys to the
builder tabs' `handleKeys` (as frames do). `view.screenshot {viewport}` crops the window to that
view and returns `rect` and `scale`. The Mesh Builder tab binds Esc to
`MeshBuilderWorkspace.cancelDrag` (handle drag, else gizmo drag; nothing written). Trial (mug,
front + top references, MCP over HTTP to a windowed editor): mean IoU 0.51 (handle on the wrong
side) → 0.89 (mirrored hint) → 0.96 (edge line + `referenceSize`: lathe body 0.1 m with a taper
and wall) → 0.99 (handle moved by the extra / missing areas). Text tuning from the trial: the
mirrored hint (bbox-centered alignment made a wrong-side handle read as a dozen unrelated
misfits), moves mirrored across the model's origin (not the reference's center), the edge lines,
dropping column bands at the reference's side edges (they restated width slivers as "taller"),
and the width profile.
Reference comparison / viewport access not done: alignment is by bounding boxes, so one wrong
part shifts the whole reference (the mirrored hint catches flips; a big stray part still skews
the rest: crop or fix it first); no rotation or perspective matching (references must be
straight-on; persp is only shown); the profile mixes every part in a band (a mug's handle widens
its rows); scores are silhouettes only (no color, no inner detail: a hole you can't see through
doesn't count); thin features under a pixel of the tile vanish from the model mask; one
reference per view (no multi-image averaging); posed or animated models aren't compared (rest
pose); part boxes come from each part's silhouette, so a hidden part has none. Viewport access:
coordinates are points from screenshots, so an agent must re-screenshot after anything that
changes the layout (selecting a lathe or extrude opens the profile panel and shortens the view);
no ui tool for orbiting by angle (right / middle drag works, `ui.drag {button: "right"}`); scroll
is raw wheel units (about 1% zoom each); popped-out builder windows aren't reachable (dock them).
Fixed on the way: clicking a part in the Mesh Builder view that had never been selected from the
form selected nothing (its entity had no id, so picking cleared the selection); the tab now gives
every part an id when it rebuilds. The Mesh Builder's camera can't
frame a small model tightly (framing has a 0.25 m minimum radius): zoom with ui.scroll.
Found in the trial, not fixed: `meshBuild.edit` silently ignores unknown keys (e.g. `set` where
`updateParts` was meant), so an agent's typo looks like a successful no-op; it should warn.
Shape options (importer version 15; MeshBuildCurveOptions.swift, MeshBuildProfileOptions.swift;
every key optional, and files without them build byte-identically: a test digests the old
fixtures' and the 15 older examples' geometry): a loft `path` is a curved spine (smooth
centripetal spline, rotation-minimizing frames like a sweep's, extra rings where it bends):
sections are placed `at` 0-1 of its length (out of range: clamped with a warning), size is
[right, up] of the travel, and a spine starting mostly up (|t.y| > 0.7) starts with an axis-y loft's
[x, z]; `up` steers it. Section `rotate` (degrees, right-handed about the axis/travel,
interpolated with the size: pchip when smooth, linear when straight) and loft `twist` (a number,
spread start to end); a ring at least every 6° of turn. Sweep (and ribbon) `up` (the section's up
stays as near the hint as the path allows, blended back to carried frames where the path runs
along it) and `twist` (a number: degrees start to end by length; a list: per path point,
interpolated; a closed sweep warns unless whole turns). Extrude `holes` (each must be inside the
outline and apart from it and the others, else left out with a warning; bridged to the nearest
visible corner, rightmost first, then ear-clipped; T-junctions split so caps meet the walls) and
extrude `bevel` (quarter round, `segments / 4` steps, or `chamfer: true` 45°; on holes too; clamped
to half the depth, halved until the inset loops stay simple and apart, with a warning). Lathe
`angle` (0-360, from +Z toward +X, cut faces ear-clipped and capped) and `wall` (the profile is the
outside, the inside its inward mitre offset; a rim closes open ends, a profile ending on the axis
gets a floor `wall` thick; too thick for the bends: built solid with a warning; works with `angle`).
Sculpt children with any of these are mesh fields. Sidebar: a "Shape options" block (Up x/y/z and
Twist on sweeps; Spine toggle, its path points, Up, Twist and a turn per section on lofts; Bevel,
Chamfer and holes with point rows on extrudes; Angle and Wall on lathes). Examples: Fruit Bowl
(lathe shell, bananas lofted on spines with repeat), Gear Train (gears with holes and chamfers,
a 120° lathe guard, a twisted crank).
Shape options not done: `wall` would have been `thickness`, but every file already writes the
tube's `thickness` (default 0.1), so a lathe couldn't tell it was set; a loft spine is always a
smooth spline (`straight` still makes straight panels, not a straight-segment spine) and can't be
`closed` (no lofted rings or tyres; sweep those); a loft's `twist` is one number (no per-point list:
use section `rotate`); per-point sweep twist is linear between points (kinks at points with big
changes); extrude bevel corners are mitred (no rounded corners in plan, so a sharp star's tips
get long mitres, capped at 4x); thin or tightly concave outlines get a narrower bevel (with a
warning); holes can't touch the
outline (no slots open to the edge: draw those into the outline) and nested holes (an island in
a hole) aren't supported; hole caps use the outline's UVs; a lathe `wall` offset is per vertex
(very sharp inside bends can pinch; the warning only catches crossings); lathe cut faces use
planar UVs; there are no viewport handles for holes, `up` or turns (number rows only), and a
spine's section handle slides along the local direction rather than the curve; editor rows for
per-point twist lists only show them. Not verified visually: the examples were checked by the
spatial and warning tests, not with `meshBuild.preview` (no GPU window in this run).
Sculpts: shape `sculpt` combines its subtree as signed distance fields in file order (child
`blend` add/subtract/intersect, `smooth` m), sculpt `resolution` (cells on the longest side,
8-128, default 64) and `noise` {amount, scale, seed} (intersects trim cleanly). Every solid shape
works, lathe and extrude included; mirror/repeat copies join after their source. Meshed by dual
contouring (crisp carved edges, gradient normals split above 40°, box-projected UVs in meters),
closed and outward; cached; children stay pivot nodes without meshes; spatial checks, bounds and
`parts(of:)` see only the sculpt; tracks on children warn. Editor: Sculpt button (carved stone
starter), Resolution / Noise rows, Blend / Smooth rows on children, wireframe ghost of a
selected child. Examples: Armchair, Stone Arch. Importer version 3. About 0.6 s for a 20-child
sculpt at resolution 64 (debug build, loaded machine).
Not done: no per-child noise (decimation: see "Game-ready sculpts" below), ellipsoids and oval round shapes use approximate fields (smooth radii vary a
little around them), thin features under about a cell vanish or may leave non-manifold edges,
the ghost is a wireframe of the shape (not the blended result), import of a large sculpt at
resolution 128 takes seconds in a debug build, and `segments` of analytic children is ignored
(fields are exact).
Game-ready sculpts (importer version 17; roadmap 17A for the Mesh Builder; MeshBuildSimplify.swift,
MeshBuildSculptReduce.swift, MeshBuildAtlas.swift, MeshBuildBake.swift, MeshBuildImporter+Bake.swift,
EngineAssets MeshBuildSculptOptions.swift; every key optional, files without them build byte-identically, a
macOS digest test of sculpt meshes taken before the change guards it): a sculpt's `simplify` (true, or
{tolerance m, ratio | triangles}) decimates the contoured surface before its vertices are made: half-edge
collapses ordered by Garland-Heckbert quadric error (as in meshoptimizer: kept vertices are original ones
with their field normals and paint), look boundaries and the 40° creases are feature lines whose vertices
only slide along them (boundary planes in the quadrics), blend bands keep every vertex (exact paint), the
link condition keeps it manifold, and every new edge midpoint and face center must lie within the tolerance
of the true surface (the distance field) and every new face within 20° of its normal there (no bridges over
concave corners, small bumps keep their shading); UVs are projected afterwards. Default tolerance: a quarter
of a cell. With the file's `lod`, sculpts get detail levels 1 and 2 from the same run (0.5% and 1.2% of
the sculpt's size, 35°), finished like the full mesh (look UVs, occlusion and paint copied by position, edge
wear). `bake` ({textureSize 128-2048, default 512; ratio, default 0.1}): decimated to about ratio within 1%
of the size (bands may thin: paint within 0.1 merges), charted (region growing within 45° of the chart's
normal, 60° of the seed's, planar projection turned to its smallest rectangle, one texel density, shelf
packed with gutters, sized down until it fits), and one RGBA texture baked: the full mesh's interpolated
normals in the low mesh's tangent frames exactly as mesh_surface.glsl rebuilds them from the drawn mesh's
tangents (rays both ways along the low normal, front faces only, nearest hit within 3 x tolerance + a cell;
flat areas bake to (0.5, 0.5, 1)), and occlusion from MeshBuildAO run on the full mesh (with the model's
other parts when `ao` is on; the low mesh's vertex occlusion is then cleared), interpolated at the hit;
gutters dilated, the rest the average. The low mesh keeps its atlas UVs (no look UVs), isn't split for
occlusion, and finds edge wear's convex edges on the full mesh. Simplify and Bake checkboxes in the sculpt
rows; `sculptDoc` explains both. Armchair, Teapot and Mossy Stone simplify.
Before -> after (triangles of the whole import at full detail; import time from MeshBuildSculptReduceToolsTests,
debug test build; release from a release editor, `meshBuild.set` round trip), simplify / bake:
Armchair 121,261 -> 18,151 / ~13.9k; Stone Arch 80,976 -> 12,640 / 8,096; Teapot 50,194 -> 6,112 / 5,018;
Mossy Stone 68,714 -> 31,594 (its wide moss band keeps every vertex) / 7,134. Import, debug (full / simplify /
bake): Armchair 4.6 / 10.4 / 12.9 s, Stone Arch 2.6 / 5.1 / 6.2 s, Teapot 1.5 / 2.7 / 3.7 s, Mossy Stone 1.8 /
3.3 / 4.0 s; release: Armchair 0.25 / 0.56 / 0.59 s, Stone Arch 0.12 / 0.20 / 0.23 s, Teapot 0.14 / 0.21 /
0.25 s, Mossy Stone 0.13 / 0.15 / 0.18 s (bake texture 512 px).
Previews (full | simplify | bake, 3/4 and front, and 3x crops) checked by eye: Armchair and Teapot hold
up (a little smoother shading in the Armchair's crevices), Mossy Stone is indistinguishable, the Stone Arch's
plain-color noisy faces lose their fine mottling under simplify (so it stays off there) but keep it baked.
Shared rendering changes: `Material.bakedSurface` / `MaterialAsset.bakedSurface` (not written when false),
`MaterialUniforms.flags.w` = -1 for it (1 is still the planar reflection; never both), and two branches in
mesh_surface.glsl (not material graphs) that only run when flags.w < 0: the occlusion slot read with vUV as
tangent-space normal + occlusion, that normal used as the base under the normal map (for triplanar looks it
replaces triN, so each projection is reoriented onto it), and the look's occlusion read from the ORM
(metallic-roughness slot's R) times the baked one. Demo scenes pbr, gltf, textures and facades render
byte-identical before/after on Metal and Vulkan.
Game-ready sculpts not done: bakes only happen in the `.meshbuild` importer (terrain scatter and character
attachments draw the low mesh with its look but without the baked texture); a sculpt with a `texture` or
`material` asset isn't baked (warning: they use the UVs the atlas replaces); the bake's 1% tolerance makes
small features lumpy (the Teapot's knob) and thins blend bands (some splotching on the knob's glaze line);
charts are planar projections (no LSCM, up to 2x stretch, a folded chart isn't detected) packed in shelves
(no rotation into gaps); mip maps are box filtered across chart gutters (fine for the first few levels); no
per-sculpt bake tolerance or ray distance key; the baked AO uses the vertex AO bake on the full mesh (no
per-texel rays); simplify locks whole blend bands (wide bands, like the Mossy Stone's, keep their density);
noisy plain-color sculpts lose sub-cell mottling under simplify; debug imports pay for the decimation
(about 2x in a debug build: distance-field and normal checks, and edge wear finding its edges on the full mesh; release adds 0.05-0.3 s); LOD level meshes of a baked sculpt reuse level 0's
texture (normals baked for level 0's frames); simplify doesn't apply to non-sculpt parts.
Sculpt looks and mesh fields (importer version 6): sculpt children that set any look field
(color, look, wear, roughness, metallic, glow, texture, material…) keep their own look; the rest
inherit the sculpt's. After dual contouring each vertex is owned by the owning child whose
surface is nearest (|distance|, noise included; subtracts/intersects own their cut only when
they set a look), edges between owners are cut where both are equally close (bisection, then
onto the surface) and triangles split along the cuts (3-owner triangles get a center point), so
the color boundary follows the surface; vertices are split per owner, cut points shared, so no
cracks and no bleeding of UVs/AO. `MeshBuildSculpting.splittingLooks()` (used by the mesh build,
terrain-scatter and character-attachment importers): a one-look sculpt keeps its mesh (with that
look); with several, the sculpt node becomes a pivot (still animated) and each look is a node
`<sculpt>/<first child of that look>` with `mesh/…` and `material/…` sub-assets of that name.
Spatial checks, bounds and `parts(of:)` still use the whole mesh; preview labels name the
sculpt once and `highlight` of a child outlines its look's mesh; clicking a look mesh in the
Mesh Builder selects the sculpt. Sweeps, lofts and any shape with `deform` are sculpt children
through an exact mesh distance field (MeshBuildMeshSDF.swift: welded mesh, BVH nearest-point
query, sign from angle-weighted face/edge/corner pseudo-normals, BVH lower bounds for the
per-block active lists; built at segments >= 32). 3 sweeps + 1 loft + a bent box at
resolution 64: meshing ~0.7 s debug (test), whole set+import+checks ~0.9 s debug and ~70 ms release (separate parts: ~0.5 s / ~20 ms). Armchair is now one sculpt
(fabric frame, linen-fabric cushions); new Teapot example (lathe body/lid, swept spout and
handle, cream knob).
Sculpt looks / mesh field gaps: a child that sets any look field uses all its own look fields
(no per-field inheritance, so setting only `wear` drops the sculpt's color); several looks
cost a mesh, material and draw each (plus a blend layer draw per look that cross-fades textures); a mesh child must be closed (an open deformed lathe or a
sweep crossing itself can get the wrong sign near the gap or crossing); mesh children are
faceted at their own segments (32+), which shows on large smooth sweeps at high resolution;
lathe profiles are polygons in the field, so a coarse profile shows bands (write ~20+ points for
a smooth pot); terrain scatter and character attachments draw the looks but character
`partColors` recolor every look of a sculpt at once.
Sculpt look blending (MeshBuildSculptBlend.swift, MeshBuildImporter+Blends.swift, VertexPaint.swift):
looks meet in a band of half-width 0.75 x the join's smooth (min 4 mm; smooth 0 stays sharp), found by
a band-limited Dijkstra from the cut points; same-texture looks mix color/roughness/metallic/glow in a
new optional vertex paint stream (vertex buffer 2, attributes 14-15, mesh_paint.vert /
mesh_paint(_mask).frag; meshes without it render byte-identically), different textures cross-fade
through alpha-blended "<sculpt>/<child> blend" layers (depth less-or-equal on the same surface, no
dither). Leaf cards get a seeded per-card color jitter in the same stream. Mossy Stone example.
Armchair cushions and the Teapot knob now blend. Debug editor (loaded machine), before -> after:
Armchair new 12.1 -> 11.6 s, set+import ~6.8 -> ~7.0 s; Teapot new 5.1 -> 5.7 s, set+import ~1.85 ->
~2.1 s; the blend pass alone on a 135k-triangle two-look sculpt is 0.37 s debug (of 5.4 s meshing).
Blending gaps: only the nearest boundary counts (a vertex near two different looks blends with one;
triple points get a third each at the center only); groups 8+ of one sculpt don't blend; a look with
a `material` asset or opacity < 1 keeps a sharp line; blend layers have no edge wear and copy (not
re-bake) occlusion; a blend layer per look costs a transparent draw and covers decals in the band;
bands narrower than the sculpt's cells blend over one cell; deformed multi-look sculpts deform each
piece by its own bounds (pre-existing) so layers can drift from their surface; terrain scatter keeps
the paint but character attachments draw sculpts without blending; painted meshes use
mesh_paint.vert, so vertex-shader effects added to mesh.vert (wind sway) must go in
mesh_vertex.glsl to reach painted leaves; material graphs ignore vertex paint; no vertex paint
editing tool (by design).
Realistic surfaces (looks): parts take `look` (23 generated, tileable surfaces: woods, metals,
stone, brick, fabric, glass, ground…), `lookScale` (m per tile), `wear` (0-1) and `grain`
(x|y|z); `color` tints a look to its average color. Each look is albedo (sRGB) + normal map +
ORM (occlusion/roughness/metal, linear), generated on all cores (~25 ms per 512 px set in
release, ~0.3-1 s in debug), cached per look/wear level/resolution per process and stored with
the import. Look UVs are in meters: round shapes wrap around Y in whole tiles, others get
per-triangle box projection. File-level `ao` (off by default since importer version 12: its tessellation took GridMap
starter pieces from 12 to 2-9k triangles each; the examples set it) bakes per-vertex ambient occlusion
from the whole model (voxel ray march on tessellated meshes) into `MeshVertex.tangent.w`'s
magnitude, which mesh_surface.glsl multiplies into the ambient term (Metal and Vulkan from one
GLSL source). `.proctex` gained fbm, ridged, voronoi, cells, woodRings, streaks and a
`normalStrength` companion normal map. Examples use looks; new Weathered Crate and Park Bench.
`meshBuild.preview` (all world captures) now waits for texture loads. Importer version 3.
Merged with sculpt and curves (importer version 5): looks box-project on sculpt, sweep and loft
meshes; splitting meshes for occlusion is capped at about 30k triangles per model (edges half the
occlusion reach), which cut the examples from up to 260k triangles to 10-50k (the tree, with
noise-deformed foliage, is about 100k from its own subdivision) and imports 3-4x faster.
Merged (importer version 8): edge wear on dense meshes (sculpt pieces) only searches the band plus
the longest triangle edge and runs on all cores (the Armchair import went from 885 s to 8 s in a
debug build); foliage and ribbons inside a sculpt are left out with a warning.
Object-space edge wear (importer version 9): the chip noise is 3D value noise (two octaves, as
before) of the fragment's position in the mesh's own space, so a chip on a box edge wraps around it
as one and corners chip as one; chips stay on the model when it moves, turns or is scaled.
`EdgeWear.noiseFrequency` is now cycles per meter (1 / (1.5 x band width), the same chip size as
before) instead of per UV unit; `EdgeWear.chipNoise(at:)` mirrors the shader for tests. Shared
rendering changes: mesh.vert and mesh_skinned.vert write a new varying `vObjectPos` (location 4,
the free slot between vColor and vParams; the vertex position before the model transform, bind
pose when skinned), and mesh_surface.glsl reads it only in the non-material-graph variants
(mesh.frag, mesh_mask.frag), inside the existing `uvRow1.w > 0.5` edge-wear branch, so material
graph and terrain shaders compile to the same SPIR-V/MSL as before. Demo scenes (pbr, gltf,
reflections, sky, textures, facades, skinning) render byte-identical before/after on Metal and
Vulkan.
Object-space edge wear gaps: repeat copies of a part share one mesh, so they show identical chips
(mirror copies show mirrored ones); the noise is axis-aligned value noise, so on an axis-aligned
face the chips are slices through a cubic lattice (not visible as a grid at chip scale, but not as
varied as gradient or cellular chips); a sculpt with several looks chips continuously across the
look meshes (same space), but two separate parts touching don't share an edge band (as before);
grime, scratches and the paint chips inside a face are still in the look textures (box projected
per face).
Plants (importer version 8): shape `foliage` scatters leaf cards (alpha-cutout quads) over the
ellipsoid of its `size` (78% on the shell facing out, tilted and rolled at random, the rest inside;
kept inside the size box) or `on` named parts (along the outer `along` [from, to] of sweeps,
default [0.35, 1], ending at the tips; over any other mesh's surface; a name covers its mirror /
repeat copies); upright looks (grassBlades, flowers, fern) stand crossed tufts on the box's floor,
size.y tall. `cardSize`, `density` (1 = full) or `count`, `seed` (plus the part name):
deterministic; 2 triangles a card (4 a tuft), capped at 12k per part with a warning. Normals are
bent toward the cloud's outward normal (ellipsoid, or the box around the leafy branches) so a
crown shades as one volume; foliage isn't tessellated for AO but gets it (inner cards darker).
Eight generated leaf looks (broadleaf, oakLeaves, mapleLeaves, pineNeedles, fern, grassBlades,
flowers, ivy): a 512 px texture with four shaded sprig variants in its quadrants, albedo with alpha
(push-pull filled under the cutout), normal and ORM, ~1 s per look in debug; materials are mask
(cutoff 0.35-0.42), double-sided and translucent; `color` tints to that average. Ribbons: a
sweep with `ribbon` (width) or `open: true` + `profile` (an open curve) is an uncapped,
double-sided strip; a leaf look on a ribbon or plane maps one sprig along it (fern ribbons are
fronds). Renderer: `MaterialAsset.translucency` (0...1, PBR; packed in the material uniform's
params.z, which only Blinn-Phong used): back faces keep their normals instead of flipping, sunlight
through the leaf adds to the side away from the sun, specular uses each card's face normal (screen
derivatives, plus the normal map's bump) with NoV and VoH at least 0.5, so a bent-normal crown has
scattered glints instead of one shiny blob or a grazing sheen (mesh_surface.glsl; Metal and Vulkan
from one source). Deformers: subdivision has a budget of 8k triangles per part (was 60k); noise
octaves finer than the mesh can show fade out, and noise whose largest lumps don't fit warns.
Results report `triangles`. Examples: Gnarled Tree rebuilt (bark sweeps, oak cards on the branches
plus a crown: 100,796 → ~8.8k triangles), new Shrub (~3k, with grass and wildflower tufts), Potted
Fern (lathe pot, fern ribbons, ~8.7k), Small Pine (needle cards on six whorls, ~11.4k). Editor:
Foliage button (a broadleaf crown), Leaves / Card size / Density / Count / Seed / Grows on / From
rows, Ribbon width and Open profile on sweeps, a leaf look picker on planes and ribbons.
Game-ready plants (importer version 9): wind, detail levels with impostors, verified instancing.
See docs/Builders.md › Game-ready plants. Wind: `SceneEnvironment.wind` (direction, strength,
gustiness; default a 0.5 breeze; `component.setField "SceneEnvironment.wind.strength"`) sways
materials with `MaterialWind` (flutter, bend, height, origin, up in the mesh's space); plant parts
get one at import (leaves flutter 1, sweeps/lofts 0.08, other parts none; file `wind` scales,
0 = still). Sway is in new vertex shaders only (wind.glsl in mesh_wind.vert / mesh_shadow_wind.vert):
trunk bend along the wind ∝ h² / height from the plant's base, a bend²/2h drop, per-vertex flutter
from a noise of the object position, gusts and sway phased by the plant base's world position;
previous-frame sway for motion vectors; shadows and depth prepasses use the same displacement.
Detail levels at import (`lod`, default on for plants; `lodDistances`): level 1 half the cards
(1.3x, about their stems) and other parts (sculpts: their own decimations, since importer version 17) at half the segments and sweep rings, without AO tessellation (or trunk noise)
(AO copied from the nearest full-detail vertex), level 2 a quarter (1.75x, nested subset) and a third
of the segments, level 3 a CPU-baked impostor (since importer version 20 an octahedral card, see "GPU
culling, HLOD and impostors"; `"impostor": "crossed"` keeps the 3 crossed quads with a 512 px albedo +
tangent-space normal atlas; importers can't use the GPU); parts with equal materials merge at levels 1+; all parts
measure to one plant sphere and switch at 8/16/32 x its radius. Results add `lodTriangles` and
`lodDistances`; `meshBuild.preview` is still air at full detail; the tab sways (its own clock).
Instancing already existed (RenderList batches equal mesh + material); verified for prefab copies.
Shared rendering changes: `Material.wind` / `MaterialAsset.wind` (optional, not written when nil),
`Material.sways`, `SceneEnvironment.wind`, `MeshLOD.sphere` / `.materials` / empty level meshes
(draw nothing), `RenderPrep.lodKeys`, `SceneRenderer.windClock`, `PipelineKey.wind`,
`DepthChoice.wind`, `MaterialTraits.alphaTested` also set for swaying materials (their depth batches
keep the material), material buffer 2 bound to both stages for swaying materials only. Demo scene
`forest` (200 Gnarled Trees).
Plants not done: mipmaps are plain box
filters, so distant cards thin out a little (the low alpha cutoff hides most of it; no
coverage-preserving mips or alpha-to-coverage); crossed tufts read as thin lines from straight
above; leaves `on` a part are placed at rest, so an animated branch leaves its leaves
behind unless the foliage is its child; the crown's bent normals come from one ellipsoid or box per
foliage part (lobed crowns need several parts); no control of leaf arrangement on a branch
(phyllotaxis, leaves only on top, droop); translucency is one factor per material (no thickness
map, no subsurface color) and isn't exposed in the Material Builder or materialGraph tools; leaf
sprigs are 256 px each, soft up close; the deform budget is fixed (no per-part override); spatial
checks treat foliage by its box like any part (fine for crowns around branches, but a card cloud
whose box overlaps a part counts as touching it).
Studio light and edge wear (importer version 6): `meshBuild.preview` and the Mesh Builder tab
light models with a neutral gray HDR studio (gradient walls, darker floor, five white softboxes;
made in code, `MeshBuildPreviewEnvironment`) through the existing image-based lighting
(`SceneEnvironment.sky = .map`), so metals get highlights and reflections; the preview takes
`environment` studio|outdoor|flat. Look parts with `wear` get worn convex edges and corners:
paint chipped to bare metal or wood, lighter rubbed wood/stone/brick/leather, polished edges on
rusty and plain metal. Per vertex, the importer stores an edge coordinate (strength - distance to
the nearest convex edge / band width, linear so it interpolates exactly across big flat
triangles) as the tangent's component along the normal, which mesh_surface.glsl already
projects away; the worn surface's color, roughness, metalness, noise frequency and crispness
ride in the two unused w components of the material's UV rows (`EdgeWear`, packed as 24-bit
integers). Shared rendering changes: `Material.edgeWear` / `MaterialAsset.edgeWear` (optional,
not written when nil), `SceneRenderer.MaterialUniforms.uvRow0.w / uvRow1.w`, and a branch in
mesh_surface.glsl (not in material graph or terrain variants) that only runs when
`uvRow1.w > 0`; and the sky under an orthographic view (sky.vert, `SkyUniforms.extra.z`, set by
`EnvironmentLighting.drawSky`) now looks along the view direction everywhere (one flat color)
instead of fanning out by screen position. Demo scenes (pbr, gltf, reflections, sky, textures,
facades, skinning) render byte-identical before/after on Metal and Vulkan.
Looks gaps: edge strength is per part, so where two parts meet nothing wears (only each
part's own edges); concave edges and creases get no wear-specific treatment beyond AO; very
non-uniform entity scale skews the edge band a little (the coordinate is a ratio of tangent
components); edge wear needs a look (plain-colored parts with `wear` get none) and isn't on parts
with a `material` asset or in material graphs; the studio isn't selectable in the tab (always
studio) and has a fixed orientation; textures are 512 px (up close below ~0.3 m the grain gets
soft); textures are duplicated per .meshbuild file in Library (≈1 MB per texture); vertex AO only
darkens ambient light, not direct light; AO is baked at rest pose (moving parts keep it);
debug-build editors spend ~0.5 s per new look on first import.
Preview light and close-ups (2026-12-01). Diagnosis of the "soft light blotches" on smooth skin
(Realistic Human): they were the hard directional key's terminator, not image-based lighting. The preview
and tab key was `Transform(rotation: Quat(eulerDegrees: (-55, 35, 0)))`, which points the light along
(-0.33, -0.82, -0.47): it shone from +Z, the model's back (right, 55 degrees up). A face was lit only at
grazing angles (N.L near 0 over the cheeks and forehead), so every few-degree undulation of the limit
surface flipped between lit and unlit, and the ears' cast shadows ran forward down the jaw (the "strap").
Evidence (front view at 1024 px, 3x nearest crops of the face): the patches are the same with
`environment` studio, outdoor and flat (flat has no image-based lighting at all), the same with the key's
shadows off, and gone with the key off (the studio map alone shades the face smoothly). A CPU model of the
IBL pipeline (SH9 from the 64x32 reduction, the progressive 256-sample GGX prefilter into 512 → 16 px
levels, bilinear lookups as in mesh_surface.glsl) rendering spheres with roughness 0.55, specular-only
and diffuse-only, showed no blotches either: the only structure is a faint grid of bilinear texel
boundaries in the second derivative, far below visibility (its highlight is a little lower than a
2048-sample direct prefilter: the progressive lobes add like Gaussians, GGX's tails don't). So nothing
changed in EnvironmentLighting or the shaders; the softbox edges, map resolution, half floats and normal
precision weren't the cause. Production preview rigs avoid this the same way: model-viewer's neutral
environment is evenly lit from all sides so nothing is lit only at grazing angles; Marmoset and Blender
lookdev scenes use a three-point rig (key, fill, rim) around the model's front; Blender's "shadow
terminator" settings exist because a hard light grazing a smooth-shaded surface shows its facets, and
its documented workarounds are more geometry or larger (softer) lights; hot spots in an HDR's
prefiltered levels (TouchDesigner, XLE) give speckles, not soft patches, and the studio map has none (its
brightest texel is 2.8 against walls of 0.1-0.3). Fix: `MeshBuildPreviewEnvironment.keyAngles` puts the
directional key in front on the right and high (azimuth 35, elevation 50 degrees, `towardKey`), at the
center of the studio's key softbox (now 48 x 36 degrees, radiance 2.8), with intensity 0.9 in the studio
(the softbox carries most of the key, as soft light; 2.2 outdoors, 1.8 flat); fill front left; the rim
strips moved up (elevation 35 +- 20) so they light the head from behind without showing in a close-up's
background. `spawnLights(in:)` is shared by meshBuild.preview, meshBuild.compare's scene and the Mesh
Builder tab, and `fitShadows(in:lo:hi:)` gives the key one shadow map around the model (center, radius
x 1.05, `cascadeCount` 1) instead of cascades over 60 m of view. Metals still reflect the softboxes
(gold, chrome and the Gear Train's brass and steel checked); the board behind the gears now shows their
shadows. No shared rendering code changed, so no demo scene changes.
Sources: https://modelviewer.dev/examples/lightingandenv/ ;
https://google.github.io/filament/Filament.html (IBL, prefiltered importance sampling) ;
https://xlgames-inc.github.io/posts/improvedibl ;
https://forum.derivative.ca/t/fixed-brights-dots-in-environment-light-pbr-specular/220326 ;
https://developer.blender.org/T68920 and https://developer.blender.org/rB9c6a382 (shadow terminator) ;
https://polycount.com/discussion/207889/marmoset-toolbag-3-i-need-suggestions-for-a-realistic-light-setup .
Close-ups: meshBuild.preview takes `focus` (a part name or a point [x, y, z]; a point frames a 30 cm box),
`zoom` (every view), `parts` (only those parts and their children keep their meshes: not drawn, no
shadows, not framed), and `yaw` / `pitch` / `distance` for the perspective view (yaw 0 = from the front
at -Z, 90 = from +X; with any of them and no `views`, the picture is that one view; its caption gives the
angles). The near plane follows the distance, so a camera inside the model's box still sees the rest.
`meshBuild.viewCamera {path?, yaw, pitch, distance, focus}` sets the Mesh Builder tab's camera absolutely
in the same terms and returns it (no arguments: just returns it); each file keeps its own camera, so
reopening a file (after another one or after Close) brings back its view, and only a file's first open
frames it. Gaps: the tab still has no part filter or zoom-to-part button (the tool's `focus` does it); a
`parts` filter hides the other parts' shadows too (a face close-up loses the hair's shadow on the
forehead); the key has no area-light softness of its own (the engine's directional light is hard, so the
softness comes from the map), and the faint band across the Realistic Human's cheek at the nose base and
the cheek undulations under the eyes look like geometry (cage rows; not checked with the light moved); `environment` and the
light can't be turned in the tab.
Triplanar looks (importer version 14): look parts whose UVs were box projected (boxes, bevels,
extrusions, wedges, sculpts and their look pieces and blend layers, sweeps, lofts, deformed
parts) and the round shapes whose caps met the sides on a curve (spheres, hemispheres, capsules,
tori, bevelled or deformed cylinders / cones / tubes / lathes) are drawn triplanar: the lit shader
projects albedo, normal and ORM along the object's three axes from the object-space position, in
meters x 1 / lookScale with the part's grain and offset, and blends them by the object-space
normal (weights max(|n| - 0.5, 0)², so only directions within ~15° of halfway between two axes
mix and most pixels fetch one projection). Each projection uses `MeshGeometry.lookProjected`'s
box axes, so flat faces are unchanged and `grain` still orients wood. Normal maps per projection
are Reoriented-Normal-Mapped onto the surface normal in that projection's frame (Golus), blended
and turned to world space by the model's cofactor matrix; fetches use textureGrad with the
object position's screen derivatives (no mip seams where projections switch). Edge wear,
vertex paint (mesh_paint.frag) and sculpt blend layers work unchanged. Plain cylinders, cones,
tubes and lathes keep their wrapped UVs (tried on a brick lathe vase: triplanar cross-faded two
projections around the sloped sides, worse than the seamless wrap). Diagnosis before: bevels changed grain direction along a
triangle row, sculpts had a sawtooth seam following the triangles where projections switched,
lofts and sweeps hard vertical / zig-zag seams on rounded corners and bends, spheres a straight
seam at the cap line. Shared rendering changes: `TriplanarMapping`, `Material.triplanar` /
`MaterialAsset.triplanar` (optional, not written when nil), `SceneRenderer.MaterialUniforms.triplanar`
(an 8th vec4; the skin and wind blocks already pad the material to 8), three new vertex outputs
(locations 11-13: the model matrix's columns) in mesh_vertex.glsl and mesh_skinned.vert, and a
branch in mesh_surface.glsl that only runs when `material.triplanar.x > 0`. Demo scenes pbr,
gltf, textures and facades render byte-identical before/after on Metal and Vulkan.
Triplanar not done: biplanar (2 fetches) wasn't needed with the sharp weights (one fetch per
texture on most pixels, up to three in the blend bands and corners); the blend bands cross-fade
structured looks (brick, planks) instead of following mortar lines, visible on 45° bevels and
sphere diagonals (a sphere trades its hard cap line for soft bands; a shader-side cylindrical
wrap blended into a cap projection would suit round shapes better); a lathe's smooth bowl still
has the cap line where its normal passes 45° up; faces at about 45° (a star extrusion's points, a loft's sloped shoulder) still
stretch the one projection they pick, as before; the alpha-tested shadow pass, material graphs,
terrain splats and `material` assets still use UVs; a per-part blend sharpness isn't exposed;
merged far detail levels of plants use the first part's texture offset; each lit mesh draw now
interpolates three more vec3s (the model matrix), also for non-triplanar materials.
Subdivision cages (importer version 16; MeshBuildCage.swift, MeshBuildCageSubdivision.swift,
MeshBuildCage+Sculpt.swift, EngineAssets MeshBuildCageTypes.swift; every key optional, old files
build byte-identically): shape `cage` with `points` (meters as written, `size` multiplies them),
`faces` (quads, triangles, n-gons; windings that disagree with their neighbours are flipped with a
warning, an inside-out closed cage is turned out), `creases` [[a, b, sharpness 0-10]] ([a, b] = 10),
`cornerPoints`, `levels` 0-4 (default 2), `from` box|sphere|cylinder|plane or {shape, segments}
and `weld`. Catmull-Clark per OpenSubdiv's Sdc catmark scheme: semi-sharp creases with the
uniform rule (sharpness - 1 per level, 10 infinite, fractions blend smooth and sharp edge points,
rule changes blended by `ComputeFractionalWeightAtVertex`'s average of the worn-off sharpness;
DeRose, Kass & Truong 1998), boundary edges and non-manifold edges infinitely sharp
(VTX_BOUNDARY_EDGE_ONLY: Sdc's literal default VTX_BOUNDARY_NONE makes boundary faces holes, so
EDGE_ONLY is the setting OpenSubdiv's Far tutorials use; pointed boundary corners via
`cornerPoints`), then a projection onto the limit surface (smooth n/(n+5) masks, crease
1/6-4/6-1/6, corner fixed) with limit normals from Halstead et al.'s tangent masks at smooth
points and per-sector face normals elsewhere, so normals are hard across edges still sharp after
the last level. Per-face box UVs in meters (looks re-project and draw triplanar as for sculpts).
Triangles capped at 60k per part (levels drop with a warning). Cached by inputs. Rigging access:
`MeshBuildPart.cageMesh(warnings:)` returns `MeshBuildCageMesh` (the welded, oriented `cage`,
`pointSources` back to file points and mirrors, per-level `stencils`, `vertexPoints`, and
`weights(ofVertex:)` giving each output vertex as weights of cage points; cage point i is point i
at every level). Mirror: a cage with `mirror` welds to its mirror image (points on the parent's
mirror plane, computed through the part's position / rotation / reflection, are shared; faces
lying in it dropped; points on both sides warn) and makes no mirror copies, so its children need
their own `mirror`; `weld: false` keeps copies (and copies children). Deform runs on the smooth
mesh; sculpt children use the mesh field (open cages are left out with a warning). The tools
(`meshBuild.new` / `set` / `edit`) and the editor write a `from` out as points and faces
(`MeshBuild.materializingCages()`, size becomes [1, 1, 1]) so agents read them back and edit them.
Editor: Cage button (a rounded 2x2x2 box cage, written out), Cage rows (levels, weld, crease rows
a / b / sharpness with Add crease, corner points), viewport: the welded cage's wireframe over the
smooth surface, creases in orange, a dot per cage point (drag in the camera plane, or select and
use the Move gizmo; points on a welded mirror plane stay on it; the mirrored half follows since it
is the same points; toolbar title "Cage point i"; Insert / Delete / reorder are off for cage
points). Examples: Sports Car (welded half cages for body and canopy, wheel arches from lifted
ring bottoms, a 1.5 shoulder crease; ~37k triangles) and Fox Head (~22k; one 96-point head cage, rings
front to back from a round skull into a pointed snout with a narrower crown; thick corner-pointed
ear cages sunk into the skull, mirrored with weld false, with inner-ear cages; pointed cheek-tuft
cages). The first Fox Head showed dark smudges where the ears met the head: not normals (the head
alone rendered clean) and not AO (they stayed with ao off) but the thin ears' base rings and caps
poking out through the skull at a grazing angle, their downward faces dark; the rebuilt ears sit
well inside the head, both checked with
meshBuild.preview and the Mesh Builder tab (cage wireframe and point dots over the welded body).
Stylized Human example (~47k triangles, 1.77 m, A-pose): welded half cages of rings for the shirt
(a collar rim whose last rings turn in and run down inside), pants hips, head (10 half rings of 9)
and hair (a shell following the head's rings out from a tilted hairline, its edge's inner ring
tucked inside the skull, plus flattened pointed fringe / temple / sideburn clump cages); tube cages
along paths for arms, sleeves, mitten hands + thumb, legs and sneakers, mirrored with weld false;
sphere eyes (iris, pupil, glowing glint), ears and nose, capsule brows, a sweep smile. Fitted with
meshBuild.compare to front + right silhouettes drawn by Scripts/make-human-reference.py (no CC0
front + side turnaround of one figure turned up; see Projects/SampleGame/References/StylizedHuman):
the first build scored a mean IoU of 0.91, the fitted one front 0.935 / right 0.926 (400 px
tiles). What the fitting and the renders taught: a neck capsule
sunk through the torso's top cap drew a jagged dark AO line round the collar in the Mesh Builder
view (gone with a real collar opening); a hair shell's thick edge reads as a helmet with a dark
underside lip, so keep the edge thin at the back; nape clumps laid over skin looked like claws
(removed); levels 3 on head / torso / hair (86k triangles) looked the same as levels 2 (47k).
Gaps found: mirrored `weld: false` cages warned "weld only matters with mirror; it is ignored"
for every original and copy at import, because the expansion cleared `mirror` but not `weld`
(fixed: MeshBuildExpansion drops a cage's weld with its mirror). meshBuild.preview / compare
called right after the .meshbuild file was rewritten on disk (not through the tools) rendered the
previous import while already reporting the new file's warnings (meshBuild.set avoids it). No
ring / loft helper for cages: every cage here came from an external script turning rings into
points, quads and caps; bands whose rings sit at one height (the hair's edge lip, the collar
turned in) are easy to wind wrongly (the tool flips them, naming only face indices). compare: the
"taller / shorter" column bands span separate pieces (side view: chest and face in one column), so
a 1 cm nose / fringe difference read "25% taller … 0.141 m past the reference at the top"; one
"14% taller at x 0.158–0.302" line on one side only of a symmetric model and reference stayed to
the end (a pixel of centering?); on a thin 1.8 m figure the default tile is ~4.6 mm a pixel, so a
one-pixel contour error costs ~5% IoU and the score flattens near 0.93 (a mean contour distance in
mm would say more); no zoom / region option for the difference map (cropped with a stdlib PNG
script). Viewport: ui.scroll zooms about the view's center, not the `point` given; meshBuild.set
leaves a part selected, so the view shows its cage dots until an empty spot is clicked.
Realistic Human example (17 parts after the fix pass below; first 58k triangles at levels 1; 1.755 m,
A-pose; the user asked for a realistic version of the Stylized Human): generated by
Scripts/make-realistic-human.py (also writes
MeshBuildExamples+RealisticHuman.swift with --swift), which casts rings of rays at smooth distance fields and
turns the hits into cage points. Head: a welded half cage of 33 rows x 22 columns (rows on the brow, lid
margins, nose tip, nostrils, lips; columns on the nose wing, eye corners, mouth corner), almond eye holes whose
margins turn in behind themselves round separate eyeballs (iris, pupil, clear cornea dome for the glint, lash
sweep), the rings round each eye pulled into ellipses and the lid crease sunk; lips are welded cages sunk into
the face (a crisp vermilion border in a lip color); ring-cage ears; a hair shell with clump ripples and comb
grooves, closed at the crown by a quad grid, its edge tucked under the skin. T-shirt with the collar rim computed from the neck
surface (+3.5 mm), trousers as one welded cage over both legs (a crotch seam chain on x = 0 joining the hips'
half rings to the leg rings), arms whose tube ends in a palm with five finger/thumb tubes sunk in, sleeves
following the arm field, shoes with a sole whose arch is lifted. References: Scripts/make-human-reference.py
--realistic (Richer's average figure via Proko; face thirds from UW CSE 458; no CC0 front + side photo pair
found). Fit: first full build mean IoU 0.81 (front 0.90, right 0.72: the shoes were 3 cm too long and the
side view's alignment is by the bounding boxes, so the toes and buttocks shift everything); final front 0.927,
right 0.902. Lessons: a head sampled from many smooth-min'd ellipsoids came out lumpy (cheek streaks), measured
head sections (front, width, back per height, superellipse exponents) plus Gaussian bumps for brow, cheekbones,
jaw angle, chin and folds were smooth; different exponents in front of and behind the widest point drew a crease
from the ear to the jaw (use one); an inverse limit fit (cage += target - limit, approximate Catmull-Clark
masks) keeps lids and lips crisp (without it the eyeballs poked through the lids) but amplifies ripples, so the
corrections are smoothed and only the eye / nose / mouth region gets the full fit; a 44-triangle pole at the
hair's crown pinched visibly (a quad-grid Coons cap fixed it, but the same cap on the scalp folded: the head's
columns crowd the face, so a cap's front and back edges can't match; the scalp keeps its pole under the hair);
a narrow nose bridge between two columns folded the cage (a V-shaped dark crease at levels 1), as did ring
points pulled sideways at the eye's inner corner (check quads for twists: the two triangle normals of a quad
should agree); a capsule sleeve stuck out above the
shoulder, and a palm box ending past the finger bases looked like a mitten cuff (the palm's last ring now
rounds off under the knuckles); a loose crew neck showed the background through the open shirt; the nostrils
are under-resolved in the cage, and dark ovals sunk into the underside first floated 6 mm below the nose (cast
rays to find the underside), then at levels 1 poked out of the shrunken limit surface as dark spots on the
nose's side (removed). Checked close up with meshBuild.preview (focus builds: only some parts, moved to the
ground), view.screenshot camera shots of the placed model and the Mesh Builder view.
Gaps found: parts can't use the skin material (subsurface, lobes, pores): `material` needs a .material asset
and an example can't ship one, so skin is plain PBR (roughness 0.5); one color per part, so lips and nostrils
are separate parts sunk into the head (no per-point color or painting on cages); still no cage helpers (grid
with holes, rings along a path, caps, or a fit that makes the limit surface pass through given points: all in
an outside script); a grid cage's dense face rows run round the whole head (no per-region levels), hence the
48k-triangle head; meshBuild.preview has no camera / zoom / part filter for close-ups (added since: `focus`, `zoom`, `parts`, `yaw`, `pitch`, `distance`, and meshBuild.viewCamera for the tab); the Mesh Builder view
resets its camera when a file is opened, Frame keeps the angles, and orbit / pan through ui.drag are relative
with no way to set yaw, pitch and distance; camera shots of the scene show shadow-map stair steps under the
chin and the sun can leave the face backlit; smooth skin in the studio preview shows soft light blotches that
change with the environment (also with ao and the fit off; fixed 2026-12-01: the key light shone from behind, see "Preview light and close-ups"); the cage tests
cap an example at 60k triangles, which a figure with a dense face only meets at levels 1 (fine on these dense
cages; the fingers needed 10-point rings not to look faceted).
Fix pass after review (hands and face not good enough): each arm is now one cage with its hand (arm rays
cast at the palm ring's 12 angles so rings line up; analytic palm rings; the palm's end ring closed by a 4 x 2
grid whose cell pairs are extruded into fingers with knuckle loops and tapered rounded tips; two faces on the
thumb side near the wrist extruded into a thumb leaving outward and palm-ward then curling toward the
fingers): no cuff or step at the knuckles. Head, lips and arms at levels 2, the rest at 1: 126k triangles, so
MeshBuildCageToolsTests gives this example a 150k allowance (60k for the others). Face: 24 columns (finer
over the nose) and 35 rows; rays for the rows under the nose tip fan down from inside the nose so the rows
spread over the columella, nostrils and wings (horizontal rays bunched them at the tip); nostrils are two
cage points per side pushed up into the nose (geometry, no dark inserts); a septum fill under the bridge
(the bridge capsule floated in front of the face at the seam and made a V crease); fuller cheeks, a jaw-line
ridge, a mouth-corner dimple plus a small ridge beside it, the lower third 4 mm shorter, lips sunk deeper and
closer together in a desaturated rose (0.7, 0.47, 0.43); a submental fill under the chin (the dark band
there was the shadowed underside of a sharp jaw-to-throat corner, not flipped normals). Skin (0.8, 0.6,
0.49), roughness 0.55. IoU front 0.925, right 0.902. Tool notes: meshBuild.open of the same file keeps
the Mesh Builder camera, so resetting it needs another file opened in between; a stale "Recover unsaved
work?" dialog after killing the editor covered the view until dismissed; extruding faces of a cage (the
fingers, thumb) is another missing cage helper.
Second review pass (face at 3/4 not mergeable): the "strap" from below the ear to the jaw angle was the
ear's cast shadow from meshBuild.preview's grazing studio key light (gone with the ears removed, with ao off it
stayed; absent in scene camera shots), shortened by flattening the ear (flare 14 -> 3 degrees); the section
field's front and back halves now blend their depth over a wide band (a curvature step ran along the widest
points). Cheek lumps and the crease down the nose side were single cage points the rays placed a little off:
the head grid now gets 6 rounds of Taubin smoothing (lambda 0.5, mu -0.53, lid margins fixed) before the limit
fit, which removed them; this is the relax brush the cage tools lack. The jaw is wider below the cheek (the
rows narrowed 4-5 mm between y 1.56 and 1.55, the sag), the chin 3 mm further forward under the lower lip, a
softer jaw-angle bump instead of the jaw-line ridge, the sternocleidomastoid moved behind the jaw, the lips sunk
into a face that bulges under them (no step). Hands: the points between fingers move 16 mm out along the hand
and the web thins, so the gaps start a third of the way up the first segment as a U, with a scalloped knuckle
row; the thumb is 16% shorter and 10-15% thicker; the palm swells toward the thumb near the wrist (thenar).
Still 126k triangles; IoU front 0.926, right 0.901.
Painted colour variation (2026-12-02): parts take `paint` (MeshBuildPaint.swift), closing the "one color per
part" gap above: soft spots (`center`, `radius` or [x, y, z], `falloff`) in the part's space, or on cages
lists of cage `points` carried through the subdivision stencils; `mix` toward or `multiply` by a colour at a
`strength`, optional `roughness` factor; welded cages paint both halves. Stored as vertex paint, multiplied
into the material's base colour, so plain, texture and skin looks all draw it (new mesh_skin_paint(_probes).frag
variants: skin shading never had vertex paint). Research: facial colour zones as texture artists paint them
(warm, lighter top; reddish middle band of cheeks, nose and ears; cooler jaw and upper lip on men:
3dreference.notion.site/Human-Face-Color-Zones-fdf70717d6974ca6a08660cce9fa1294), hemoglobin and melanin
maps of real faces (redness on cheeks, nose, ears, lips; Jimenez et al. 2010, "A Practical Appearance Model
for Dynamic Facial Color", iryoku.com/skincolor), and stylized blush as a soft low-opacity airbrush over
cheeks, nose and ears (tips.clip-studio.com/en-us/articles/16966; instructables.com/Hand-Painted-Game-
Texture-Character-Skin). The Realistic Human: lighter forehead, redder cheeks, nose tip and wings, darker
nostrils and eye sockets, cooler jaw, a warm ring round the mouth, lips deeper at the parting line and corners,
ears redder with a darker concha, a little redness over the knuckles (multiply strengths 0.45-0.85, colours
within ~20% of white except the nostrils). Stylized Human: a cheek blush (multiply [1, 0.78, 0.76] at 0.6) and
a warmer nose and ears. Lessons: put spot centers on the surface (the script raycasts the head field:
`on_face`), a spot whose ellipsoid only grazes the surface barely shows; thin dark details don't survive
realistic skin (a dark line painted on the skin between the lips was spread out by the subsurface blur;
[0.2, 0.2, 0.2] at full strength only dimmed it), so they need geometry or occlusion. The lips stay their own
sunk cages: painting them into the face would need a much denser face grid round the mouth, and the lips
look's gloss makes them read pale whatever their albedo. Gaps: no paint brush in the viewport (strokes are
edited as rows: center and radius numbers, no picking a point on the surface), no way to list cage points
from a selection, no noise / mottling stroke (freckles, blotches), paint is per vertex (coarse on low-poly
parts; it doesn't tessellate them for the AO bake), sculpts ignore it.
Cages not done: no Chaikin crease rule, semi-sharp (non-infinite) corner sharpness, face-varying
UVs or hole tags; limit normals at crease and boundary points are averaged face normals per
sector (not OpenSubdiv's crease tangent masks), and points still smooth-ruled where the final
level's ring isn't a closed fan of quads keep their level position (not the limit); the
subdivided surface moves inside the cage, so the spatial checks and bounds see the smooth mesh
(not the cage); `deform` bends the smooth mesh rather than the cage (fine for bend / taper,
noise adds no new detail); no box select, multi-point drag, extrude / insert edge loop / delete
point tools in the viewport (topology is edited in the file: faces name points by index), no
handle to pick an edge for a crease (number rows only), no per-point mirror ghost dots; a welded
mirror plane is the parent's plane, so a half cage must sit on it; the UV seams follow the box
projection; triangle budget fixed at 60k per part; the inspector still shows the unused Segments row on cages;
the viewport point drag was exercised through the helpers and tests, not by a scripted mouse drag; WebAssembly build not run here (no `%@` or
String formats in the new files, the `#if os(WASI)` import pattern followed).
Skin, lips and eye looks (2026-12-01, importer 18; fixes the Realistic Human's "parts can't use the
skin material" gap): `look: "skin"` / `"lips"` / `"eye"` with optional inline `skin` {style
realistic | stylized, tone, subsurface, radius, falloff, transmission, roughness, pores, poreScale,
sheen} and `eye` {iris name or sRGB, irisSize, pupilSize, limbalRing, sclera, veins, irisDepth}
blocks fill the existing `MaterialAsset` subsurface / specularLobes / detailNormal / eye blocks
(EngineMeshBuild/MeshBuildSkinLooks.swift), so the scene, `meshBuild.preview`, the Mesh Builder
tab and placed copies all get the skin shader with no renderer change. An eye sphere's mesh is
`MeshGeometry.eyeball` gazing down the part's -Z; mirror copies are laid out in their own
right-handed frame (gaze and up reflected) instead of reflected, since the eye shader builds its
frame from the tangent and the UVs (a reflected copy would put the iris on the back). Files without
the keys encode and import exactly as before (the new code only runs for parts whose look is skin,
lips or eye). The Realistic Human now uses skin on head / ears / arms, lips on the lips and one
eye-look sphere per eye (the iris, pupil and cornea spheres are gone; IoU front 0.92, right 0.899, the same as before the change);
the Stylized Human's skin parts use `style: "stylized"` (a third of the scattering, no pores, its
cartoon eyes and glints kept). Pixel checks (studio preview and scene camera shots, 2-3x crops):
the eye look's refracted iris, limbal ring and wet glint read far better than the stacked spheres;
skin is softer and warmer at the shadow line with faint pores. Gaps: transmission is OFF in every
preset: the skin shader's thickness from shadow-map comparison ladders (skin.glsl
`skinSunTransmittance`) lights hard-edged bright patches on lit skin within ~0.3 of the terminator
(Jimenez's `0.3 - N.L` wrap lets lit pixels in), visible from transmission 0.05 up, in the studio
preview, the outdoor preview and under a scene sun; the Character Builder's human uses 0.5, so it
likely shows them too (not checked). It needs a smooth thickness (a depth read, or filtered
comparisons) or a fade on lit pixels; not changed here because skin.glsl's compiled outputs share
the shadow code another agent is changing. Ears therefore don't glow red when back-lit. One
subsurface profile per frame (the first skin material's), so lips' 6 mm radius is ignored when the
face draws first. Skin on sculpt children / blend layers is untested (the look key keeps skin pieces
apart from plain ones). The eye look on non-sphere shapes only warns. The scene shots show
shadow-map stair steps along the nose's cast shadow, sharper now that the skin is lighter there
(the shadow filtering work, not this). The Mesh Builder tab shows the skin (checked from behind only: ui.drag with the right button did not orbit its camera in that session). Web: the EngineMeshBuild target builds with the Wasm SDK (no browser run); the new code is plain Swift
following the `#if os(WASI)` pattern, and WebGL 2 / WebGPU already have the skin shaders.
Close-up sun shadows (2026-12-01; the "stair steps under the chin" above): reproduced with the new
`shadowface` demo scene (`SHADOWFACE_BUILD=<the example saved as .meshbuild>`, camera / sun / split lambda /
skin transmission from env) and 3x nearest-neighbour crops. Defect: texel density, with a kernel too small
for it. The first cascade covered 0-4 m (practical split, lambda 0.75: the uniform term dominates the first
split when the near plane is 5 cm), so a 2048 tile gave 3 mm texels, about 10 screen pixels each on a face
close-up; the 3x3 tent (Castaño's optimized PCF, 4 taps) only rounds a magnified texel grid, so its
iso-lines kept the steps (head shadow on the shirt, nose shadow; low quality: one bilinear tap on 13 mm
texels, blocky). Not acne or peter-panning; the rectangular steps under the jaw itself are the mesh build's
baked `ao`, not the sun shadow (gone with ao off). Fix: (1) disk PCF, hardware comparison taps on a Vogel
spiral turned per pixel by interleaved gradient noise (low 4 taps / 1.5 texels, medium 8 / 2, high 12 / 2.5,
ultra 16 / 3: `RenderQuality.shadowFilterTaps` / `shadowFilterSoftness`), full radius in the first cascade and
the same world width in coarser ones down to one texel (thin casters far away stay); the steps become a fine,
screen-fixed dither. (2) `DirectionalLight.cascadeSplitLambda` default 0.75 -> 0.9: first cascade 0-1.8 m,
1.4 mm texels at 2048, middle cascades finer too, the last unchanged (its far cap sets its size); saved
scenes keep their value. (3) the normal offset grows with the filter radius times sin(angle to the light)
(Holbert), which removed a dark smudge in the mouth-corner dimple. Cascades are still sphere-fitted and
texel-snapped, so edges don't shimmer. Cost (M5, 2560x1440, scene pass median of 3 alternating 200-frame
runs, depth pass unchanged): face close-up high 4.04 -> 4.53 ms, low 4.25 -> 4.45, ultra 3.48 -> 4.74,
shadows2 4.72 -> 5.04, skinning 1.69 -> 2.18. Sources: Castaño, "Shadow Mapping Summary" (2013, the tent);
MJP, "A Sampling of Shadow Techniques" (therealmjp.github.io/posts/shadow-maps: receiver-plane bias, optimized
PCF, cascade stabilization); "Contact-hardening Soft Shadows Made Fast" (gamedev.net r4906: Vogel disk + IGN);
Jimenez, "Next Generation Post Processing in Call of Duty: Advanced Warfare" (2014, IGN); Holbert, "Normal
Offset Shadows" (2011); Zhang et al., practical split scheme (2006); Bend Studio, "Inside Bend: Screen Space
Shadows" (bendstudio.com/blog/inside-bend-screen-space-shadows) and Unreal's contact shadows docs. Skin
transmission (same pass): the ladder in skin.glsl compared against the cascade's depth bias (0.0005 depth
units, about 3 cm with the default light), so every point within 3 cm of the lit side read as lit and the
whole shadow side of a face lit up, with a hard red line at the terminator; it now uses `cascadeShadowUnbiased`
(disk-filtered, no bias) and only shows where N.L < 0.1 (smoothstep down to -0.3). About 0.25 looks right on
the Realistic Human (0.5 makes a backlit nose glow strongly red). Not done: screen-space contact shadows (the
forward pass has no scene depth texture bound; it needs a depth prepass resolve and a new binding on every
backend), PCSS contact hardening (the sun's real penumbra under a chin is a millimeter or two, so it would
bring the steps back), receiver-plane depth bias; the dither is screen-fixed with no temporal filter to
resolve it (visible as grain in 3x crops, mostly on low's 4 taps); local-light transmission still uses its
biased lookups.
Smooth baked occlusion (2026-12-02, importer 19; the rectangular steps under the Realistic Human's jaw that
the shadow pass found were `ao`): diagnosed in the `shadowface` scene with ao-on / ao-off pairs, their
luminance ratio (the bake's visible share) and 3x nearest crops (jaw / neck, cheek, ear base, fingers,
collar). Cause: MeshBuildAO marched 24 rays per vertex through a voxel grid of the surfaces, sampled
nearest, with the cell sized from the model (reach / 12: 2.2 cm on a 1.75 m figure, 26 cm reach, rays
starting 2.5 cells = 5.5 cm off the surface). Every vertex used the same fixed ray directions, so
neighbors switched hit / miss together at the same cell faces: steps of 0.2-0.3 in occlusion with
rectangular outlines. The 2-pass one-ring smoothing was meant to hide them, but the cage meshes are
dense (2.7 mm edges on the head and arms) so it spread about 5 mm, a quarter of a cell. Measured on the
import: head occlusion jumps up to 0.32 across one 2.7 mm edge (p999 slope 184 / m). The 5.5 cm start
also skipped real creases (lips, ear folds, finger webs) and the 26 cm reach with a 0.35 floor per hit
made broad dark blobs. Fix: rays are traced against the exact triangles (the sculpt baker's
MeshBuildSurfaceBaker.RayTree, new `nearestDistance`), 48 cosine-distributed rays per vertex turned by
an angle hashed from the position (no shared pattern to line up), starting 2e-5 x the model's size off
the surface, reach a tenth of the model (Substance's default max occluder distance relative to the
bounds: 17.5 cm on a person, 4 cm on the teapot), a hit weighted by a smoothstep of its distance (1 at the surface, 0 at the reach; (1 - d / reach)^2 was tried and left a box standing on a slab too light beside it) so contacts and
creases darken and far parts add little, then 3 passes of smoothing along the mesh (neighbors fading out past a quarter of the reach, so coarse meshes keep their contacts) that weld split
vertices (UV seams, split normals) and don't mix across hard edges (normals more than 60 degrees apart);
tessellation edges unchanged (7.5% of the model, so triangle counts stay the same; 0.4 x reach pushed the Potted Fern and Gnarled Tree over their plant triangle limits). Baked sculpts drop their second smoothing pass. Result: no steps
anywhere in the crops; ear concha and helix, finger webs, under the nose and the lip line now darken,
the jaw / neck is a soft gradient. Older examples (Fox Head, Sports Car, Armchair, Teapot, Mossy Stone,
Gear Train) look the same or better: crisper contact under the fox's eyes and at its chest, the car's
lights and wheel arches, the armchair's inner arms; the gear faces read a touch grayer (axle, guard and
crank within 4 cm are real occluders the old 1.3 cm start skipped). Import time (release, the
`shadowface` scene's new "figure imported in" line, min of 3, two other agents building): Realistic
Human 0.32 -> 0.71 s (0.14-0.29 s with ao off), Armchair 0.61 -> 0.60, Sports Car 0.10 -> 0.28, Gear
Train 0.25 -> 0.24, Fox Head 0.08 -> 0.14, Stylized Human 0.13 -> 0.37 (the human's ~65k vertices x 48 rays). Sources: Substance 3D Bakers,
"Ambient Occlusion from Mesh" (max occluder distance, relative to bounding box, cosine vs uniform
distribution) helpx.adobe.com/substance-3d-bake/bakers-settings/ambient-occlusion-from-mesh.html; a
Marmoset Toolbag 5 AO distance guide (3dartist.neocities.org/ao_distance/ao_distance: unlimited distance
grays flat areas, tune it until they read white); NVIDIA's OptiX Prime baking sample (per-vertex
cosine-distributed hemisphere rays averaged into one value); Sloan et al., "Ambient Obscurance Baking on
the GPU" (2013, per-vertex AO fitted with an edge regularizer, i.e. smoothing along the mesh); GPU Gems 3
ch. 12 (per-vertex occlusion is fine where it varies smoothly; long triangles need finer vertices). Gaps:
occlusion is still per vertex, so sparse meshes (decimated sculpts' flat faces, coarse primitives past
the tessellation budget) interpolate it across long triangles; no bent normals; ray count and reach
aren't settable per file; the luminance-ratio images show 8-bit contour banding that is quantization,
not the bake.
Sun contact shadows and temporal shadow noise (2026-12-02; the first two gaps above). Existing pieces reused:
the camera depth prepass (`renderDepthPrepass`, already shared by particles, volumetric fog, depth of field and
the subsurface pass; now also by contact shadows, and DoF / subsurface reuse theirs), compute passes and the
probes' storage-buffer-in-fragment pattern. There was no SSAO then (Roadmap 8A added GTAO, below) and there is no plain
TAA in the engine (TAAU and FSR 3 are the temporal filters). Binding: the lit mesh shaders use all seven texture slots (material 1-5, environment 6,
BRDF table 7), so instead of a new texture binding on every backend the mask is a storage buffer (slot 2,
binding 26), one uint per pixel: the view depth the ray started from (float, low 8 bits cleared) | visibility
(8 bits); an empty buffer is bound when there is none. WebGL 2 has neither compute nor storage buffers, so its
GLSL ES variants compile with `-DNO_CONTACT_SHADOWS` (every mesh_surface.glsl includer's `compile-shaders: gles`
line) and `contactShadowsAvailable` is false there. Pass (contact_shadows.comp, after Bend's sample code): from
each pixel's world position a ray `DirectionalLight.contactShadowLength` (default 5 cm) toward the sun, sampled
evenly in screen space with perspective-correct depth (depth/w and 1/w linear), `RenderQuality.contactShadowSteps`
samples (low 0 / 8 / 12 / 16) shifted by IGN; a sample occludes if the depth buffer is in front of the ray by more
than a bias (0.07% of depth plus the surface's own depth step to the neighbor across the ray, as Bend's code
pushes its shadowing depth back; no step at edges over 2%) and by less than the thickness (the ray length: the
usual "every pixel is this thick" heuristic, so a ray passing in front of a far background, e.g. behind an ear,
doesn't shadow it: no halos). As in Bend's code the first samples shadow fully on their own and the rest are
dealt to four interleaved sets whose occlusions are averaged (partial shadows instead of hit/miss pixel
patterns); the last quarter of the ray fades. Half resolution (one ray per 2x2) below ultra. Then a separable
bilateral Gaussian over the words (contact_shadows_blur.comp, rows into a second buffer and columns back; only
words within 0.5% + 1 mm of the center's depth), radius 4 words without a temporal filter, 2 with one. Lit shaders
(contact_shadows.glsl) take a 1.5-word tent over the 3x3 words around the pixel, counting only words whose depth
is within 0.5% + 1 mm of the fragment's (depth-aware upsampling; edge fragments of the surface behind a
silhouette find their own surface's words; a sliver too thin to own a word takes the nearest word within 10%
in depth), fade it out where the shading N.L < 0.05 and multiply it into the sun's shadow. Temporal: `SceneRenderHost.temporalNoiseFrame`
(Engine: `frameCount` while a temporal upscaler runs, else nil) goes into `shadowParams.w` mod 64 and shifts the
IGN of both the disk PCF and the march by 5.588238 px per frame (Jimenez); without TAAU / FSR 3 it is 0, so
stills are unchanged frame to frame. Results (shadowface, Realistic Human, 3x crops in the session scratchpad):
the nose now casts a sharp shadow onto the upper lip that the shadow map's depth bias (about 3 cm with the
default light) erased entirely, the upper eyelid shadows the eyeball, the brow ridge darkens the upper lid;
no acne on cheeks, no halos around the head, ears or props (pbr, shadows2, skinning checked). Cost (M5,
2560x1440, per-pass GPU times, median of 3 alternating 200-frame runs with `ENGINE_CONTACT_SHADOWS=0/1`, two
other agents building, so +-0.2 ms): shadowface medium +0.36 ms (march 0.35, prepass replaces the skin-only one
+0.01, scene pass +0.0), high +1.00 (march 0.57, prepass +0.06, scene +0.37: the 3x3 mask read), ultra +2.32
(full-resolution march 1.92, scene +0.38); shadows2 high +2.12 (the full prepass of the city 0.94 is most of it,
march 0.62, scene +0.56); pbr high +1.19 (prepass 0.30, march 0.44, scene +0.45). Scenes that already have a
prepass (particles, volumetric fog, depth of field) don't pay it again. Before tuning, a full-resolution march
with per-sample clip-space lerps and a dynamically indexed vec4 cost 1.5-2 ms at high; screen-space stepping,
depth linearized from z alone, half resolution and skipping the mask read where the shadow map is already
black or the surface faces away brought it down. Low quality (no contact shadows) is unchanged.
Review fix pass (same day): the first version showed a blocky checker on the sclera and a mottled upper lid
(the half-resolution march's per-word noise, which a 3x3 tent couldn't hide, with lid and eyeball words mixed
by the loose 1% depth tolerance), coarse stair-stepped dither on the nose shadow's edges without TAA, and a thin
light line along the nose's underside. Fixes: the bilateral blur above and the tighter tolerance (sclera smooth,
softly shadowed by the lid; shadow edges soft at 1x without TAA); the line was the N.L fade, not the march (a
debug view of the mask showed the shadow reaching the crease): the fade used the geometric normal over 0..0.1,
which switched the contact shadow off in the crease where the shading still had light; it now uses the shading
normal over 0..0.05. Tried and dropped: treating samples at the ray's depth but in front of the receiver's
extrapolated plane as occluders (it shadowed the shadow-side cheek), and a 2%-of-depth thickness (it holed the
nose's shadow). Cost after the fix pass (min of 3 runs, the machine at load 15-22, so rough): shadowface medium
+0.76 ms (march and blur 0.62), high +1.39 (0.87), ultra +3.16 (2.94: full resolution march plus blur; ultra
could go to half resolution too if that's too much).
Sources: Bend Studio, "Inside Bend: Screen Space Shadows" (bendstudio.com/blog/inside-bend-screen-space-shadows;
the page itself is an intro, the details are in its SIGGRAPH 2023 talk and the Apache-2.0 sample code
bend_sss_gpu.h in code_final_candidate.zip: hard samples, four averaged sample sets, fade-out samples, surface
thickness as a fraction of depth, the neighbor-depth push-back against self-shadowing, edge detection at 2%);
Unreal Engine docs, "Contact Shadows in Unreal Engine" (per-light length, screen or world units; constant sample
count, so longer rays are noisier); Jimenez 2014 (IGN and its per-frame 5.588238 offset).
Not done: contact shadows only on the `prepare` camera (not `renderView` views such as the Mesh Builder
preview, reflections or probe bakes), and only for the sun (not point / spot lights); decals, fur and lit
particles don't read the mask; a crease where occluder and receiver meet at nearly the same depth (the nose's
underside against the lip) can still leave a faint one-pixel seam at 3x; occluders off screen or
hidden behind nearer geometry cast nothing (screen-space limit); rays are world-length, so on close-ups 16
samples spread over ~200 px and thin occluders can be missed between samples (TAAU fills them in); the
`ENGINE_VULKAN_VALIDATION=1` run failed to create an instance on this machine (layer present but
vkCreateInstance -6), so Vulkan was checked without validation; WebGPU only checked by compiling (naga), not run
in a browser; local-light transmission still uses its biased lookups; the low-quality grain on the shirt in
shadowface is receiver acne in the 1024 map, not the disk dither (it doesn't change with the noise frame).

### VFX Builder (`.vfx`)

Effects as stacks of GPU particle emitters, each with placement and a start `delay`. Presets:
fire, smoke, sparks, explosion, magic hit, rain, snow, dust, portal. Imported as a prefab of
`ParticleEmitter` children (placed or spawned like a model; `ParticleEmitter.startDelay` and
`PrefabNode.particles` are new engine fields). The VFX Builder tab previews it looping with
Restart, Loop and Pause, a ground plane and a background color. Tools: `vfx.new`, `vfx.get`,
`vfx.set`, `vfx.edit`, `vfx.open`. Not done in 0.15.0: sub-emitter links and particle textures in `.vfx`.
See docs/Builders.md › VFX Builder.
0.16.0 gap-fill: particle
textures (image, `.proctex`, `.sprite` with tag, flipbooks) and sub-emitter links (birth, death,
collision; new birth trigger in the particle shaders) done, GPU-tested on Metal and Vulkan.
Touches shared particle shaders, `ParticleSystem` (4 counts per workgroup) and
`PrefabNode.subEmitterNodes`. Still not done: `vfx.new` / `vfx.get` don't report import warnings
(`AssetDatabase` keeps no per-asset warnings); sub-emitters can't nest (runtime limit); long
emitter rows are cut off in the tab.

### Sound Builder (`.sfx`)

Sound effects generated from synth parameters (square/saw/sine/noise, pitch envelope and
slide, vibrato, attack/sustain/decay, low/high-pass, arpeggio, bit crush), with presets (jump,
coin, laser, explosion, hit, power-up, blip) plus Randomize and Mutate. Rendered by pure-Swift
DSP, deterministic per seed, and loadable anywhere an audio file is (`AudioEmitter.clip`). The
Sound Builder tab has a waveform view, Play / Auto-play and the parameters form. Tools:
`sfx.new`, `sfx.get`, `sfx.set`, `sfx.edit`, `sfx.play`, `sfx.open`. See docs/Builders.md › Sound Builder.

### Music Builder (`.music`)

Songs written theory first: key (root + scale or mode), tempo, time signature, swing; sections with
Roman-numeral progressions (sevenths, sus, add9, inversions, borrowed and secondary chords, chord
lengths) and bar counts; an arrangement order; tracks with pattern generators driven by the chords
(bass, chords, arpeggio, melody, drum grooves with fills) and explicit notes per section (the piano
roll, optional snap to scale). Built-in pure-Swift synth presets (lead, soft lead, pad, bass, sub
bass, pluck, bell, keys, strings, organ, chip square / pulse / triangle) with tweakable oscillators,
unison, FM, ADSR, filter and filter envelope, vibrato; a synthesized drum kit (three kits); per-track
volume, pan, reverb and echo sends; master reverb, echo and a look-ahead limiter. Rendered block by
block as it streams, so `.music` loads anywhere an audio file does (`AssetDatabase.play` loops it on
the music bus) without stalling; deterministic on every platform. Generate from mood + genre + seed;
per-track Randomize / Mutate, Fill Melody, suggest next chord. Music Builder tab (module
EditorBuildersAudio): arrangement timeline, piano roll, song / section / arrangement / track forms,
Play / Play Section / Stop / Loop. Tools: `music.new`, `music.get`, `music.set`, `music.edit`,
`music.generate`, `music.suggestChords`, `music.play`, `music.open`. See docs/Builders.md › Music
Builder. Render time (release, M-series Mac): 60-150x real time, 1-2 s for a 2-3 minute song;
streaming renders about 256 frames at a time on the game thread.
MIDI and WAV: Export MIDI… (type 1: tempo, meter, key signature, section markers, every played
note per track, GM programs from the presets, drums on channel 10, velocity, volume / pan / reverb
controllers), Import MIDI… in the Assets panel (type 0 and 1; first tempo, meter and key or a key
found from the notes; tracks and channels to note tracks, GM program to the closest preset, channel
10 to drums; quantize, sustain pedal, swing found; sections at markers or every N bars with repeats
reused; Roman numerals guessed per section, best effort), Export WAV… (song or section, loops, tail,
16-bit or float, sample rate; renders in the background with progress and Cancel), and WAV export
in the Sound Builder. Engine: `MIDIFile`, `MusicBuild.midiFile` / `fromMIDI`, `MusicWAVExport`.
Tools `music.exportMidi`, `music.importMidi`, `music.exportWav`, `sfx.exportWav`. Gaps: tempo and
meter changes in a MIDI file are reported, not followed (the song keeps the first, so later parts
drift); pitch bends, aftertouch, mod wheel and other controllers are skipped; a program change in
the middle of a track is ignored (the first wins); quantizing to 16ths loses triplets (choose 12 or
24, or 0); pickup bars are not detected (bar 1 starts at tick 0); chords are guessed one per bar or
longer from triads and common borrowed chords (no sevenths, no inversions, no chord changes inside a
bar); modes are written to MIDI as their parent major key signature (the "acro:key" text keeps the
mode for re-import); no MIDI file drag-and-drop from the OS (the editor has no file drop); `.mid`
files aren't previewed or kept as assets (they are converted on import); chipPulse and chipDrums
come back as chipSquare and drums from files other programs wrote; sampled instruments export with
their SoundFont preset's GM program (bank 0), else the track's synth preset's; `music.exportWav` renders on the calling thread (debug builds are slow); the WAV
export row has no waveform preview and no normalize option.
Not done: adaptive music (switching sections by game state, intensity layers, stingers,
transitions on the bar), beat / bar / section callbacks for gameplay, per-section tempo or meter
changes (key changes work), tempo ramps, automation (filter
sweeps, volume fades), effects per track beyond the two sends (no EQ, compressor, distortion,
chorus), velocity or note-length editing in the piano roll (click adds or removes only; no drag to
move or resize, no zoom, no box select, no copy between sections), audio waveform in the tab, the
playhead is not shown while a section-only preview plays another section, drum grooves for odd
meters are basic (bars of 5 or 7 beats extend the 4/4 groove), melodies follow fixed rules (no
motif library, call-and-response or counter-melodies), suggested chords use a fixed table of
common moves, chord symbols in the generated JSON may spell borrowed notes with sharps in sharp
keys, and the loop seam is only clean when the song is rewound by the stream (a fully decoded
`SoundBuffer` loop cuts ringing notes at the end).
Sampled instruments and SoundFonts: a track's `samples` plays recorded sounds (WAV, Ogg, MP3 or
`.sfx` in the project) as key zones with root note, key and velocity ranges, loop points or
one-shot, tune, gain, pan and an envelope, under the track's synth tweaks (envelope, filter,
vibrato); one sample with a root plays across the keyboard; Hermite interpolation with sample-rate
conversion; stereo samples. Drum tracks map drum names to samples, the rest stay synthesized.
`.sf2` files import (`SoundFontImporter`, pure-Swift parser); a preset becomes WAV files and zones
(key / velocity ranges, root key, tuning, loop modes, volume envelope, pan, attenuation).
Missing samples warn and fall back to the synth preset. Samples are import dependencies (editing
one reimports the song and the open Music Builder plays it again), are found in `Assets/` or a
mounted pack, and ship in cooked packs (`.music` and `.sfx` now ship as written, and a song's
sample paths are followed). Tools: `music.importSoundFont`; `music.edit` / `music.set` take
`samples`; Sound (Synth preset / Samples) controls in the track sidebar. Render time (release,
M-series Mac, 100-150 s generated songs, every track sampled): 127-154x real time vs 77-102x for
the same songs on the synth. Not done for samples: SoundFont modulators, filter, LFOs and
modulation envelope, exclusive classes (hi-hat choke groups; the closed hat still chokes an open
one), key-scaled envelopes, scale tuning, chorus / reverb sends, the envelope's delay, 24-bit
samples (read as 16-bit), ROM samples; no direct `.sf2` playback (a preset is extracted to WAVs,
and undo doesn't delete them); no velocity-to-filter or velocity curve (velocity scales volume
linearly); no anti-aliasing when a sample is pitched far up (Hermite only; fine within an octave
or two); a zone naming a WAV doesn't read its `smpl` loop (set `loopStart` / `loopEnd`; the SFZ import does read it); zone ranges and
velocity ranges are shown in the sidebar but edited only as JSON (MCP or the file); samples
decode on the thread that starts the song (once per file, then cached; a big sample set can
stall `AssetDatabase.play` the first time); a song played from a `SoundBuffer` without a
project or pack finds samples only through `MusicSampleLibrary` sources.
SFZ import and built-in instruments: `.sfz` files import (`SFZImporter`, `SFZInstrument`, pure
Swift): `<control>` (default_path, note_offset, octave_offset), `<global>` / `<master>` /
`<group>` / `<region>` inheritance, `#define` / `$VAR`, `#include`, comments; opcodes sample,
lokey / hikey / key (numbers or names like c4, f#3), lovel / hivel, pitch_keycenter (or
`sample`), pitch_keytrack (0 on one-key regions and drums), tune, transpose, volume, pan,
loop_mode / loop_start / loop_end and the loopmode / loopstart / loopend aliases (a WAV's own
`smpl` loop otherwise), offset / end (the copy is cut), ampeg_attack / hold / decay / sustain /
release. The samples a song plays are copied into the project (`AssetDatabase.importSFZ`) so
packing and hot reload work unchanged; drum tracks map regions to drums by General MIDI note.
Tool `music.importSfz`; the track sidebar's import row takes `.sfz` as well as `.sf2`. SFZ round
robins (`seq_length` / `seq_position`) become a zone's `roundRobin` takes and random layers
(`lorand` / `hirand`) do too (played in turn, not at random); on a drum track each velocity range
of a drum becomes one of its `layers`. Round robins (`MusicSampleZone.roundRobin`): each note a
zone plays uses its next take, cycling per zone and starting over with every render, so renders
stay deterministic; drum zones take velocity `layers`. A `pedalHat` drum (General MIDI 44; it
chokes the open hat) joins the kit. 38 CC0 / public-domain instruments ship with the editor
(EditorBuildersAudio/Instruments, about 16 MB of Ogg Vorbis; every library, commit and file in its
LICENSE.md), listed by category: Keys (grand piano, electric piano, harpsichord, church organ),
Strings (strings, pizzicato strings, solo violin, cello, contrabass, upright bass, harp), Brass
(trumpet, trombone, French horn, tuba, brass section), Woodwinds (flute, clarinet, oboe, bassoon,
tenor sax, recorder, harmonica), Guitars & Bass (acoustic, nylon, clean electric and overdrive
guitars, electric bass), Choir (choir aahs), Percussion (glockenspiel, marimba, vibraphone,
xylophone, tubular bells, timpani, hand percussion kit), Drums (rock kit, epic percussion,
orchestral drum kit) and World/FX (kalimba, steel drum, ukulele, accordion). Sources: VCSL, VSCO 2
CE, Virtuosity Drums, Karoryfer (Shinyguitar, Swagbass, bigcat cello, Hadzi-Fia vowel), FreePats
and jSteelDrum (Unlicense). The sidebar's **Built-in** row (grouped by category), `music.instruments`
and `music.useInstrument` copy one into `Assets/Instruments/<name>/` and play it on a track (with
its General MIDI program for MIDI export); `music.new` / `music.generate` `sampled: true` (and
Generate's Built-in instruments box) pick built-ins by genre and mood (rock / pop: rock kit,
electric bass, guitars; lofi: piano, electric bass, a filtered rock kit; dungeon / mysterious:
choir, cello, glockenspiel, harp; battle / epic: brass section, choir, epic percussion; calm:
acoustic guitar, flute, harp, vibraphone, hand percussion). Gaps: release triggers are
skipped, random layers play in turn rather than at random, SFZ round-robin regions only group
when their key and velocity ranges match exactly, `loop_mode=one_shot` plays as no_loop (the note length still cuts it), keyswitches,
CC / channel / random conditions, curves, velocity tracking and velocity curves, filters, LFOs,
the pitch / filter envelopes, `off_by` / `group` choke groups, `ampeg_delay` and effects aren't
played (listed in `unsupported`); FLAC samples aren't decoded (a warning; convert to WAV or
Ogg); `pitch_keytrack` other than 0 or 100 is ignored; offset / end copies are written as 16-bit
WAV; an `.sfz` dropped through Assets › Import… copies only the text file (bring its samples
folder too, or import it from disk with `music.importSfz`). The built-ins have one or two
velocity layers; only the drum kits have round robins (rock kit: 2-3 takes per drum, soft and loud
layers on kick, snare and closed hat; the other kits 1-3 takes); about a minor third between
samples, mono except the strings, choir and brass section, trimmed tails (piano 3 to 6 s), and
loops cut by the curation script (crossfaded; some vibrato pulse is audible on long held strings
and the choir); timpani pitches follow the library's own SFZ mapping and read up to half a
semitone off a pitch meter. The choir is one bass singer layered five times (CC0 has no recorded
choir; no "ooh", no women's voices, so it gets thin above about D4), the brass section is horn,
trombone and trumpet mixed (trumpet alone at the top), the rock kit is a jazz-club kit mixed
close and EQ'd for punch, guitars are single plucked notes (no strums, chords, slides or
palm mutes), the overdrive guitar is muddy on full chords, and the electric piano is an FM
(TX81Z) piano rather than a Rhodes. Not found under CC0 / public domain: a celesta, a music box,
orchestral hits, a recorded choir, a Rhodes or Wurlitzer, and a steel-string flat-top acoustic
guitar (the acoustic guitar is Shinyguitar's archtop); no synth-style instruments; electronic and
chiptune songs keep their synths when generated with `sampled`.

### Post-FX Builder (`.postfx`)

Saved camera looks: tonemapper, exposure and auto exposure, bloom, color grading (contrast,
lift, gamma, gain, saturation), vignette, chromatic aberration and film grain, in the engine's
single tonemap pass on both backends. Presets (neutral, cinematic, warm, cold, noir, retro),
assigned per camera (`Camera.postFX`) or blended by `PostFXVolume` (box or sphere, blend
distance, priority). The Post-FX tab previews a sample scene with a before/after split.
Tools: `postfx.new`, `postfx.get`, `postfx.set`, `postfx.edit`, `postfx.assign`, `postfx.open`.
Not done in 0.15.0: depth of field, LUT grading, a split preview inside the Scene view. See docs/Builders.md › Post-FX Builder.
0.16.0 gap-fill: all of the
above done, GPU-tested on Metal and Vulkan with existing looks byte-identical: depth of field
(`dof.frag` before bloom; focal length is a setting, `focusTarget` auto-focus), LUT grading
(`LUTImporter` for `.cube` and strip PNGs, applied after tonemapping and before lift/gain so
ScreenFade is unchanged; PostFX importer version 2), Scene view split preview
(`view.scenePostFX`, View menu). `tonemap.frag` push constants are now 120 of 128 bytes. Not
done: gizmos get graded with the scene when the preview is on; `view.screenshot {source:
"viewport"}` skips the preview; the `lut` field is plain text (no picker, no neutral strip
maker); a strip PNG on the normal texture importer breaks under texture compression;
transparent surfaces take the blur of what's behind them (prepass is opaque only); engine users
without `SceneRenderer` must set `PostProcessor.assets` for LUTs.

### Data Table (`.table`)

Typed spreadsheets for game data: columns (number, text, bool, color, enum, asset reference,
row reference) with defaults, min/max and enum options; validation warnings (wrong type,
unknown enum case, dangling asset or row reference, duplicate ids). The Data Table tab is a
grid with sort, filter, bulk edit and CSV import/export. Game code reads rows by id with typed
access (`assets.dataTable(path:)?.row("goblin")?.number("hp")`), hot-reloaded while playing.
Tools: `table.new`, `table.get`, `table.set`, `table.edit`, `table.query`, `table.importCsv`,
`table.exportCsv`, `table.open`. See docs/Builders.md › Data Table Builder.

### Terrain Builder (`.terrain`)

Heightmap terrain with 16-bit heights, split into chunks (smooth seam normals, optional extra
LOD meshes, a triangle-mesh collider per chunk), brushes (raise, lower, smooth, flatten, noise
with radius, strength and falloff), a splat map of texture layers (flat colors, images or
`.proctex`, baked into one albedo texture), and scatter rules (mesh builds or meshes placed by
density, slope, height and layer rules on a stable seed, drawn instanced). The Terrain Builder
tab sculpts and paints by dragging on the terrain. Tools: `terrain.new`, `terrain.get`,
`terrain.set`, `terrain.edit`, `terrain.open`, `terrain.sculpt`, `terrain.paint`,
`terrain.scatter`. See docs/Builders.md › Terrain Builder. Not yet: runtime LOD switching (the extra
LOD meshes are generated but nothing swaps them in), per-pixel GPU splat blending with normal
maps (layers are baked to one albedo). Other builders follow terrain through `Terrain.heightAt`
(the Path Builder does).
0.16.0 gap-fill: runtime LOD
switching (new `MeshLOD` component, skirts between chunks, `lodDistance`; editor views now
switch too via `shadowFocus`), per-pixel GPU splat blending of up to 8 layers with normal maps
(`mesh_terrain.frag` through the material-graph path, key "terrain-splat"), and graph
`.material` files as layers (alpha-blended overlay pass) done, GPU-tested on Metal and Vulkan.
Importer version 1 → 4; `.terrain` heights and `writeTerrain` unchanged. Still not done: overlay and
ground pick LOD levels independently (can differ for a frame); one LOD viewpoint per frame for
all views; graph layers get 4 textures (the mask takes the fifth); graph layers aren't in the
baked albedo; the overlay lift may show at grazing angles; atlas cells clamp rather than wrap
(half-texel seam at tile repeats), layer images resampled to one cell size (16–512); a terrain
looks washed out for a frame while textures load; more than 8 layers falls back to the baked
albedo.


### Pixel Sprite Builder (`.sprite`)

Pixel art drawn in the editor: palette-indexed cels (row strings, `.` transparent), layers with
opacity, frames with per-frame durations, and tags (loop, once, ping-pong) that become
`SpriteClip`s. Palette presets: pico8, db16, db32, gameboy, grayscale. Imported as one
nearest-filtered atlas texture (frame i in grid cell i); `SpriteAssetLibrary` hands out atlases
and animators with hot reload. The tab has pencil, line, rect, fill, eraser, picker, mirror
drawing, onion skin and a playing preview of the selected tag. Tools: `sprite.new`,
`sprite.get`, `sprite.set`, `sprite.draw`, `sprite.edit`, `sprite.open`. Not done in 0.15.0: selections
and copy/paste between cels; layer blend modes other than normal; importing PNG sprite sheets;
frame events on tags; tool keyboard shortcuts; the Scene view doesn't draw `Sprite` components.
0.16.0 gap-fill: all of the
above done: selections and copy/paste (tab, `sprite.draw` move/copy/clear, `sprite.edit
copyCels`), PNG sheet import (`sprite.importSheet`, texture inspector row), tag frame events,
canvas shortcuts (new `EditorShortcutClaiming`), blend modes (multiply, add, screen, overlay),
`SceneRenderer` draws `Sprite`s with depth in every view, the editor's and games' alike
(SceneRenderer+Sprites.swift; game code's own atlases through `registerSpriteAtlas`), tab
checked in the running editor. Still not done: clicking a sprite's quad doesn't select it (only
its icon) and Frame Selection zooms too close (`ViewportToolContext.worldBounds` only knows
meshes); `merged` copies and `compositeRows` ignore blend modes and opacity.

### Tilemap Builder (`.tilemap`)

2D levels: tile sets from a sliced sheet or packed images, with per-tile collision shapes
(full, half, slopes, polygon), one-way platforms, tags, properties and animation; layers with
draw order, parallax and opacity; flipped and rotated cells; auto-tiling terrain sets (16-tile
edges or 47-tile blob); and object points and areas for game code. Imported as layer chunk
meshes plus merged `Collider2D` shapes; `TilemapSpriteDrawer` draws through `SpriteBatch` with
parallax and animated tiles, and `assets.tilemap(path:)` reads the map. A 32-tile starter set
is written when no tile set is given. Tools: `tilemap.new`, `.get`, `.set`, `.edit`, `.open`,
`.paint`, `.fill`, `.erase`. Not done in 0.15.0: `.sprite` tile sets (the source enum is ready); placed
prefabs don't play animated tiles or apply parallax; one-way platforms only block from below,
even when rotated; `assets.tilemap(path:)` doesn't work in cooked games (the JSON isn't
shipped); canvas keyboard shortcuts; the tab not yet seen in the running editor.
0.16.0 gap-fill: all of the
above done: `.sprite` tile sets (tile i = frame i, tags animate), 2D physics now uses world
poses through parents (`Physics2DECS`), `AssetCooker.keepsSource` ships tilemap JSON, new `TilemapMotion` component plays animated
tiles and parallax in placed prefabs (`builtin.tilemapMotion`), one-way platforms follow
rotation and flips, canvas shortcuts (Fill is G, since F frames the selection), tab checked in
the running editor. Still not done: sideways one-way platforms aren't merged down a column (one box
per cell); parallax ignores parent scale; `TilemapMotion` doesn't run in edit mode; the toolbar
is too wide for the panel and squeezes the file name.

### GridMap Builder (`.gridmap`)

3D levels from modular pieces (`.meshbuild`, glTF / OBJ models, scene-file prefabs or mesh
references) on a grid, by floor and layer (floor, walls, props), with 90° rotation and flips.
Brushes: cells, line, rectangle, outline, box, enclosed flood fill and a seeded random set.
Auto-joining walls pick single, end, straight, corner, tee or cross variants. Imported as a
prefab with equal pieces drawn instanced and one merged collider per chunk per floor; the map
reimports when a piece changes. Ships a starter piece library. The tab edits floor by floor
with lower floors faded. Tools: `gridMap.new`, `.get` (with a text picture of a floor), `.set`,
`.edit`, `.open`, `.paint`, `.fill`, `.erase`. Not done in 0.15.0: multi-cell auto-join pieces; `.prefab`
variant files as pieces, and built-in meshes inside prefab pieces; mirrored mesh-build
animations; a cache for inline glTF piece imports (slow reimports with big models); keyboard
shortcuts; faded floors not checked with every material in the running editor.
0.16.0 gap-fill: all of the
above done: piece import cache (`GridMapPieceCache`, also reimports when a piece's buffers or
textures change), multi-cell auto-join pieces (brushes lay them side by side), `.prefab`
variants and built-in meshes as pieces (`GridMapPieceVariants`, variants applied to the base's
data off the main thread), mirrored mesh-build animations, keyboard shortcuts, faded floors
checked in the running editor (glowing parts now fade too). `World.stableID` is now
`nonisolated`. Still not done: faded pieces show their inner surfaces through themselves (see-through
objects don't write depth; needs a renderer feature); variants ignore where an added child sits
among its siblings; nested prefab instances inside a variant's base aren't synced.

### Path Builder (`.path`)

Splines that generate geometry: swept cross-sections (flat, box, tube or a custom outline,
with cable sag) and repeated pieces (shapes, `.meshbuild`, meshes; mirrored, upright or tilted),
with per-point and automatic banking, per-point width, colliders, and terrain following on
`.terrain` heightmaps (the path reimports when the terrain is sculpted). Presets: road, rail,
river, fence, cable, wall. Spline math is shared with `LineRenderer` and `CameraPath`
(`Spline.swift`). The tab drags control points with the Move gizmo. Tools: `path.new`,
`.get`, `.set`, `.edit`, `.open`, `.sample`. Not done in 0.15.0: carving or flattening terrain under a
road; junctions; a runtime component that moves objects along a path; adding points by
clicking the ground; miter correction for sharp profiles; a missing piece is reported with
Terrain's "scatter '<name>'" wording; the tab not yet tried in the running editor.
0.16.0 gap-fill: all of the
above done: `PathFollower` component (loop / ping-pong, orient, events; play mode, exports,
GameRunner), click to add or insert points, `path.flattenTerrain` (flatten, carve, raise)
writing the `.terrain`, T and X junctions (`junctions`, `addJunctions`), miter correction,
"piece" wording, tab checked in the running editor. `AssetCooker.keepsSource` is now `sprite`, `tilemap`, `path`, `terrain`. Still not done: terrain shaping ignores banking and shapes each path alone; junctions of three
or more roads aren't merged, no roundabouts; a faint seam where a patch meets a box road's edge
and the main road's center line runs through the junction; cut-back assumes straight roads
at the crossing; `path.get` doesn't report junctions; side-offset pieces (lamps, posts) aren't
mitered. 0.19 follow-up: the cooker follows `PathFollower.path` given as a plain file path; Visual
Script nodes drive followers (`pathFollower.*`, On Path Follower Event).

### Behavior Tree Builder (`.behavior`)

NPC AI: sequence, selector and parallel composites; invert, repeat, cooldown and succeed
decorators; conditions (can see target with physics line of sight, within range, health below,
blackboard check) and actions (move to, patrol, chase, flee, attack, wait, play animation, set
blackboard, custom). Presets: patrol, guard, chaser, coward. A `BehaviorTreeRunner` component
runs a tree in play mode, `ScenePlayback` and built games; game code registers custom leaves
(`BehaviorTreeLeaves.register`). The tab tints each node running / success / failure for the
selected entity while playing. Tools: `behavior.new`, `.get`, `.set`, `.edit`, `.open`,
`.assign`, `.debug`. Sequences resume their running child by default (`memory: false` for
guarded branches). Not done in 0.15.0: a node-graph canvas (the tab is an outline); navmesh pathfinding
(movement is straight-line steering on XZ); a parented entity's local position is treated as
world space.
0.16.0 gap-fill: node-graph
canvas (drag to reparent / reorder), world-space movement under parents, and grid navigation
done (`Navigation.swift`: walkable grid baked from static colliders, A* with smoothing,
`world.findPath`, `NavigationArea` component, `behavior.navigation` tool; moveTo, patrol, chase
and flee follow paths). Tab checked in the running editor. Still not done: a true multi-layer navmesh
(no stacked floors, no walking under bridges), moving obstacles, avoidance between NPCs, drawing
the grid in the Scene view; the first bake happens on the first frame something walks (can stall
near the 250k-cell cap); a grid baked in edit mode doesn't carry into play mode; the canvas is
narrow next to the sidebar and clips parameter summaries.
Roadmap 2C (navmesh and crowds): a baked navmesh (`AI/Navigation/`: recast-style voxel columns
from downward rays, erosion, single-layer regions, planar rectangle polygons with detail heights,
`NavigationLink` off-mesh links for jumps, drops and ladders), A* over polygons with the funnel,
ORCA crowd avoidance between behavior tree agents, surface following and link crossing for
transform-moved agents, a Library bake cache cooked into packs, the Scene view overlay, and tools
`navigation.bake`, `navigation.query`, `navigation.overlay`. Demo scenes `navmesh` and `crowd`.
Gaps: polygons are cell-aligned rectangles (no contour simplification or triangulation), so
diagonal walls give stair-stepped edges and more polygons than recast; one surface per collider
per voxel column (a single mesh collider with two floors over the same spot only bakes its top);
no moving obstacles or runtime tile rebakes (rebake the whole mesh); character-controller and
dynamic-body agents walk at off-mesh links rather than jumping across them; avoidance covers
behavior tree agents only (not the player or other characters) and has no static-obstacle
lines (the navmesh keeps transform-moved agents off walls); no standalone `NavigationAgent`
component; the Behavior Tree tab has no bake button (use the tools); exports ship only navmeshes
baked in the editor (others bake at load); no playtest (demo scenes aren't project scenes):
reachability and avoidance are asserted in `NavMeshTests`.
Roadmap 7B added two nodes for NPC perception: `perceive` (a condition on what the entity's
`Perception` is aware of) and `search` (walk around a last known position); see the Brain Builder
below.

### Brain Builder and NPC perception (`.brain`, `Perception`, Roadmap 7B)

NPC perception: `Perception` gives an NPC a sight cone (range, field of view, an all-around near
range) tested for line of sight, hearing of sounds from `world.reportSound` and of one-shot
`AudioEmitter`s on the "sfx" bus, and a memory whose awareness fades over `memory` seconds;
`PerceptionTarget` marks what can be seen (visibility for stealth). The behavior tree system runs
it each frame and writes `awareness`, `perceivedTarget`, `lastKnownPosition`, `heardPosition`,
`seesTarget`, `suspicious` and `alerted` to the blackboard; the `perceive` and `search` nodes use
it, and `MobBehavior.usePerception` (off by default) lets MMO aggro use it. Brains: `.brain` files
are utility AI (scored actions, considerations with response curves, momentum, seeded noise) or
GOAP (goals planned with A* over actions' preconditions and effects, standing `loop` goals), whose
actions run behavior trees, subtrees of `.behavior` files or inline nodes; a `BrainRunner` runs one
with the behavior tree system's movement, navigation, crowd avoidance and LOD. Presets: guard,
goapGuard, worker. The editor's Brain tab edits it as a form with curves drawn, previews what it
would pick, and while playing debugs the selected NPC live (scores, action, goal and plan,
switches, what it perceives); the Scene view draws sight cones and hearing radii. Tools:
`brain.new`, `.get`, `.set`, `.edit`, `.open`, `.examples`, `.preview`, `.assign`, `.state`.
Deterministic for a seed (`BrainRunner.seed`; perception has no randomness). Demo scene `brain7b`
(samples): guards patrol, hear a thrown bottle and investigate, chase the thief they see and search
where they lost it. Formats in docs/Gameplay.md ("NPC perception and brains").

Performance (`BehaviorTreeTests/brain7BHundredsOfGuardsStayFast`, a debug build on an Apple M5
laptop, no physics): 324 guards with `Perception` (tickRate 10, 15 m sight) and the utility guard
brain (tickRate 5) and 4 moving targets cost 6.1 ms a frame in all (perception, decisions, action
trees and movement, avoidance off), of which perception is 0.26 ms; 12.3 ms (perception 0.5 ms)
while another Swift build ran on the same machine. Release builds are several
times faster. With physics, each visible target in a cone costs one raycast per update.
Gaps: perception sees `PerceptionTarget`s only (not every unit), from one eye point to one aim
point (no partial cover or lighting); sounds have no propagation around corners (a wall only
shortens them); memory is per NPC (no shared squad knowledge, 12B); the GOAP planner searches
forward over blackboard facts only (no numeric effects such as "ammo − 1", no per-action
procedural preconditions); the Brain tab's form doesn't edit facts, curve points or inline trees
(use `brain.edit`); no visual graph of plans.

### UI / HUD Builder (`.ui`)

Menus and HUDs: panels, stacks, labels, images, buttons, bars and spacers placed by anchors and
offsets, themed per layout (`Widget.themeOverride`), with `{key}` text, value bindings,
`visibleWhen` and button events. Presets: hud, menu. Game code shows a layout with
`UIBuildView` (a `Widget` that reloads when the file changes) and drives it with `set(key,
value)` and `on(event)`. The tab previews at 8 screen sizes with drag to move, a widget tree
with drag-and-drop, and an Interact mode. Tools: `uiLayout.new`, `.get`, `.set`, `.edit`, `.open`
(`ui.*` is the editor's UI automation). Not done in 0.15.0: animation and transitions; sliders, toggles
and text fields; gamepad navigation order; scaling the whole layout with screen size; images a
layout uses aren't cooked automatically (`--include`); color pickers.
0.16.0 gap-fill: all of the
above done: runtime game UI layer (`UILayoutPlayer` component, `world.gameUI` / `GameUILayer`
in the Game view, GameRunner and exports; `uiLayout.place`), layout images cooked (`ui` in
`followsReferences`, with Timeline's `pathReferences` hunk copied in), `scaleMode` scaling,
slider / toggle / text field widgets bound to keys, show / hide transitions and tweens,
gamepad navigation order, color pickers. Tab checked in the running editor. Still not done: the
editor preview's Interact mode doesn't pass typing to text fields; a focused `TextField` keeps
all four arrow keys, so a gamepad can't leave it; transitions only step while the layout is drawn.
0.19 follow-up: the cooker follows a `UILayoutPlayer`'s layout named by path; Visual Script nodes for the
game UI layer (`gameUI.*`, On Game UI Event).

### Dialogue Builder (`.dialogue`)

Branching conversations: line, choice (with conditions), condition, set, event and end nodes;
speakers; typed variables; `{variable}` text; localization keys; and a small expression
language. The checker reports missing links, unknown speakers or variables, type mismatches
and unreachable nodes. `DialoguePlayer` and `world.dialogues` run conversations for game code
(variables, events, hot reload); `DialogueBox` is the default widget behind the
`DialoguePresenter` protocol. The tab is a graph view with a play-through preview. Tools:
`dialogue.new`, `.get`, `.set`, `.edit`, `.play` (headless play-through), `.open`. Not done in 0.15.0:
speaker portraits aren't loaded from their texture; GameRunner and built games show no box
unless the host sets `ScenePlayback.dialoguePresenter`; picking a `.ui` layout as the presenter;
clicking the box over the Game view is untested in the real app.
0.16.0 gap-fill: all of the
above done: `.ui` layouts as the dialogue presenter (`DialogueLayoutPresenter` via
`DialogueLayoutKeys`; `DialogueView` picks the default box or a layout; `DialoguePlayer.uiLayout`
or the file's `uiLayout`; "dialogue" preset in `uiLayout.new`), portraits loaded and cropped,
clicks over the Game view checked in the running editor. Out-of-scope fix: the editor now pumps
asset loads every frame (loads stalled while a builder tab covered the Scene and Game views,
holding MCP replies up to 300 s). With no host presenter, `ScenePlayback` puts a `DialogueView`
on the game UI layer, so GameRunner and exported games show conversations. 0.19 follow-up: `.dialogue`
files ship as written (they had no data in a pack) with the portraits and `uiLayout` they name, and a
`DialoguePlayer`'s dialogue and layout named by path are followed; `dialogue.setLayout` / `dialogue.layout`
nodes. Still not done: the layout preview draws at about 0.26 scale in a small window;
`DialogueGraphView` re-lays out node text every frame (about 64 ms in debug); Space and Enter
reach game input while the box has focus.
Lip sync (Roadmap 8C): a line node's `audio` names its recording; speaking characters' faces mouth
the line from the recording or its text ("Faces" below).

### Timeline Builder (`.timeline`)

Cutscenes: camera (positions, look-at, FOV, cuts, `CameraPath` moves), transform, animation,
audio (incl. `.sfx`), particles (`.vfx` or prefabs), screen fade and event tracks, keyed with
`Easing`. `TimelinePlayer` plays, pauses, seeks and skips (skip lands on the final state) and
reports events; `ScreenFade` folds into the post pass. The tab plays a copy of the scene with a
scrubbable track strip. Tools: `timeline.new`, `.get`, `.set`, `.edit`, `.open`, `.sample`.
Not done in 0.15.0: a dialogue track; the tab's preview doesn't play animation clips or sounds; a
parented camera is posed wrong (local transforms); sounds and effects named by path need
`--include` in cooked games; the last fade stays until `stop()`; the tab not yet tried in the
running editor.
0.16.0 gap-fill: all of the
above done: dialogue track (with `wait`), world-space camera keys through parents, the cooker
ships files named by path for every `followsReferences` importer (incl. `vscript`), the preview
plays clips, sounds and conversations, `holdFade` (off by default clears the fade at the end),
tab checked in the running editor. Still not done: no step button in the preview to get past a held
`wait` key without clicking through the conversation (graphs can, with `timeline.releaseDialogue`);
preview sound only covered in code, not listened to. 0.19 follow-up: `timeline.clearFade` (and
`TimelinePlayer.clearFade()`) lets a `holdFade` timeline's fade go; `timeline.dialogue` reports `wait` keys.

### Animation Graph Builder (`.animgraph`) and glTF clip import

glTF animations import as clips (`<file>#animation/<name>`, cached, packed, hot-reloaded);
`World.animationRig(of:)` binds an `Animator` to a placed model; `Animator` saves with scenes.
Graphs have float / bool / trigger parameters, clip or 1D blend-space states, transitions from a
state or Any State with conditions, exit time and crossfade, and additive layers;
`Animator.graph` names one and keeps its state across reloads. One play-mode system
(`addSceneAnimationSystem`) drives graph and asset-clip animators everywhere. The tab is a node
editor with a live model preview and parameter controls. Tools: `animGraph.new`, `.get`, `.set`,
`.edit`, `.open`, `.assign`. Not done in 0.15.0: 2D blend spaces, sub-state machines, layer masks and
override layers; retargeting clips to a different skeleton layout; editing clip events;
auto-framing the preview; animators advance one at a time on the main thread.
0.16.0 gap-fill: all of the
above done: retargeting (`AnimationRetarget.swift`: `AnimationSkeleton`, options with bone map
and a `mixamoHumanoid` preset, `AnimationClip.retargeted`, `Animator.retarget` / `.animgraph`
`retarget`, `animGraph.bones`; glTF importer version 5), 2D blend spaces (`blend2D`), layer
masks and override layers, sub-state machines (flattened, `Combat/Slash` paths), glTF clip
events (`animGraph.clipEvents` / `.setClipEvents`), preview auto-frame, parallel animators
(`addSceneAnimationSystem(jobs:)`, identical results on 1 and 4 threads). `.character` external
clips are retargeted with it. Still not done: events of non-glTF clips (a `.character`'s generated clips) can't
be edited; renaming an outer state doesn't update inner transitions that exit to it; no MCP tool
for the tab's level (`builder.select` now sets the selection: states, transitions, parameters, layers).
IK (roadmap 1B): graphs have an `ik` list run after the states and layers, before the pose
reaches the bones (`Animator.ik`, AnimationIK.swift): `twoBoneIK` (root, middle, end; `pole` in
the character's space or the animated bend), `aim` (a chain turns so the last bone's `aimAxis`
points at the target, shared along the chain, `maxAngle` per bone), `chainIK` (FABRIK, tails and
tentacles) and `footPlacement` (`legs`, `pelvis`: a ray down from above each foot against
physics (`World.attachedPhysics`), the pelvis drops so the lower foot reaches, feet align to the
normal up to 40 degrees, planted feet lock until they lift or slide 0.25 m). Every node has a
`weight` times its float `weightParameter`; targets are world points (`target`,
`Animator.setIKTarget`) or an entity followed by `Name` (`targetEntity`). Both animation systems
run it on the main thread after the parallel sampling. A graph's nodes replace the animator's
(run-time targets kept by name). The tab lists nodes with a settings grid (bones as
comma-separated names) and an Add IK menu; `animGraph.edit` `addIK` / `updateIK` / `removeIK`;
problems for bone counts, duplicate names, weight parameters and (with a preview) unknown bones.
Not done: no IK gizmos or target handles in the viewport (targets are typed or follow entities);
the aim's shared turn isn't exactly `weight` of the way for chains (it converges at weight 1);
two-bone and FABRIK keep bones' twist by shortest-arc turns only (no twist distribution, no
per-joint limits in FABRIK); foot placement uses one ray per foot (no toe/heel rays, so feet over
an edge use the ankle's ground), doesn't raise the pelvis for ground above the base, and its
locks snap instead of blending out; the preview has no physics, so foot placement does nothing
in the graph tab; bones IK moves that no clip drives start from the rest pose each frame (a game
moving them by hand is overwritten).

### Character Builder (`.character`)

Rigged characters from templates (humanoid, quadruped, bird, blob) with proportion sliders,
region colors and `.meshbuild` gear attached to bones. Skeletons, skinned bodies and stock clips
(idle, walk, run, jump, attack, die, with footstep / hit events) are generated in code per
template. Imported as a prefab with an `Animator` set up: a `locomotion` blend on `speed` and
`jump` / `attack` / `die` triggers. Garments from `.cloth` files (`cloth` key; "Cloth" below) are fitted, skinned
and simulated. The tab plays clips with a bones overlay. Tools:
`character.new`, `.get`, `.set`, `.edit`, `.open`, `.bones`. Not done in 0.15.0: glTF clips on a character
skeleton; skeleton editing; per-part colors in an attachment; authored clip curves; animation
in the edit-mode Scene view; clips in GameRunner (no asset database); looks unchecked in the
running editor. The prefab writes `Animator`'s Codable layout by hand, so changing
`Animator`'s stored properties needs that copy updated (CharacterTests catches it).
0.16.0 gap-fill: one clip
loader (`AssetClipLoader` / `addAssetAnimationSystem` removed), the prefab encodes a real
`Animator` (no hand-written layout), edit-mode animation (View › Animate in Scene View,
`view.animateInEditMode`; pose applied only while rendering), external glTF clips in `clips`
with `boneMap` (plain name match, rotation and scale only), per-part colors in attachments,
clips in GameRunner (`ScenePlayback.projectAssets`) and built games, tab checked in the running
editor (color fields fixed to convert sRGB). `Animator.swift` moved to
`Sources/EngineAssets/Animation/` (with the blend-space and layer-mask code it uses). External
clips are retargeted (`AnimationClip.retargeted`: rest poses corrected, both rigs should rest
alike, glTF translations dropped). Still not done: edit-mode animation propagates transforms twice per frame;
skeleton editing and authored clip curves.
Ragdoll and IK (roadmap 1B): `ragdoll` {enabled, mass, strength, blendTime, bones: [{bone,
radius, swing, minAngle, maxAngle, mass}]} puts a `Ragdoll` on the prefab: bodies sized from the
body shapes per template (`CharacterRig.ragdollBones`; humanoid: hips, spine, head, upper and lower
arms and legs; ball joints with swing and twist at shoulders, hips, spine and neck, hinges at elbows
and knees), the file's entries changing single values. `ik` {footPlacement, lookAt, lookTarget,
handIK} puts IK nodes on the Animator ("Feet", "Look", "Hand.L" / "Hand.R";
`CharacterRig.ikNodes`). Importer version 2. The tab has a Ragdoll section (settings, a body
picker with its radius, limits and mass, Automatic to drop a change, Test Ragdoll / Get Up on a
physics floor in the preview, automatic bodies when the file has none) and an IK grid. Tools:
`character.ragdoll` (lists bodies with parents, limits and masses; enabled, mass, strength,
blendTime, bones merged by name, resetBones, remove; `test` drops the open tab's preview) and
`character.ik`. The `Ragdoll` component (EnginePhysics, Ragdoll.swift) works on any skeleton
with named bones: `animated` (kinematic hit boxes following the animation; ray hits report the
bone), `partial` (`hit`: dynamic bodies pulled back to the animation, `weight` of their pose shown
for `duration`), `full` (`goLimp`) and back (`getUp`: blends from the frozen physics pose over
`blendTime`, moving the root under the pelvis onto the ground). Bodies of one ragdoll never
collide (`BodyDescriptor.group`), the ECS sync leaves them alone, and a `CharacterController` on
the same entity ignores them. `Joint` / `JointDescriptor` gained `limits` (`JointLimits`: swing
cone, twist or hinge range) solved as one-sided soft rows. Visual Script nodes `ik.setTarget`,
`ik.setWeight`, `ragdoll.enable`, `ragdoll.applyImpulse`, `ragdoll.state`. Demo scene `ik`.
Not done: no viewport gizmos for ragdoll capsules or joint limits (the physics debug view shows
the bodies only in demos; the tab draws none); partial ragdolls drive bodies by velocity, not
joint motors, so strong hits on light limbs snap back quickly; no get-up animation (the pose
blends straight back, the root keeps its yaw rather than facing where the body lies); getting up
doesn't check that the spot under the pelvis is free; ragdoll state isn't networked or saved
mid-fall (the component saves its mode, not the bodies); the Test Ragdoll push is fixed (backwards,
0.6 m/s); quadruped, bird and blob ragdolls are rough (blob arms are spheres; bird wings have no
lift); `character.ragdoll {test}` needs the editor window. Play mode starts physics for a ragdoll even in a scene with no `Collider` (`World.needsPhysics`).
Removed 2026-12-21: the realistic humanoid below is gone (its three CharacterHuman*.swift files deleted); every humanoid is the generic body of shapes per bone, `style` decodes any value as `toy`, and the scalp is the top of the head sphere. The paragraph is kept as history.
Realistic humanoid (2026-11-27): `style` realistic (default for humanoid) | toy (the old capsule
body). The realistic body (EngineMeshBuild: CharacterHumanBody.swift builds the anatomy,
CharacterHumanField.swift the field and mesher, CharacterHumanSimplify.swift the decimation) is one
distance field of about 200 smooth-blended ellipsoids, round cones and tori laid along the rig's bones
(so every proportion slider moves it): ribcage, pecs, clavicles, trapezius, deltoids, biceps and
triceps, forearm bellies, a hand with a palm, thenar pads, four three-segment fingers (relaxed curl,
fanned) and a thumb, abdomen, pelvis, glutes, thighs, knees, calves, ankles; a Loomis head (cranium ball,
brow ridge, eye sockets, eyeball mounds the lids lie on, a nose with bridge, tip, wings, columella and
nostrils, lips with a cupid's bow and mouth line, philtrum, chin, jaw and ramus, cheekbones and cheeks,
ears with helix, concha, lobe and tragus), a neck with sternocleidomastoids and an Adam's apple. Shapes
blend inside groups (head, neck, torso, each arm, palm, each finger, thumb, each leg, each shoe);
groups join the body with a radius that is large only near their joint (shoulder, hip, knuckle), so
fingers never web and arms never fuse to the ribs. The eye openings are almond carves (angular
corners, canthal tilt) through the lids to the eyeball. Pieces are meshed separately with surface nets
on a rectilinear grid only in blocks near the surface: the head and neck (1.7 mm on the face, 4.2 mm
elsewhere), each forearm and hand (2.1 mm), the T-shirt and trousers (5.5 mm, 3 mm at the collar) and
each shoe (3.4 mm). Skin under clothing isn't meshed (each skin piece is cut inside its sleeve or
collar). Clothing is the body field grown by an ease (looser low on the torso), with a drape over the
belly, sine folds, a hem at the hips, sleeves to mid-arm, a crew collar with a ribbed band, hollow just
inside every opening; trousers fall straight from the knee onto the shoes; shoes have a heel counter,
instep, toe box, collar, tongue and a 2 cm sole. Each piece is simplified by quadric edge collapses
(to at most 22%, within 0.15 mm on skin, 0.4 mm on cloth), then its surviving vertices are projected
onto the field, given normals from its gradient and ambient occlusion baked from it (in
`tangent.w`). Skin weights: each shape names a bone chain (torso: hips, spine, chest, neck, head; arm:
chest, upper arm, forearm, hand; leg: hips, thigh, shin, foot) blended across each joint over a few
cm; a vertex mixes the chains of the shapes nearest it (softmax over distance), smoothed over the
mesh, top four kept. The rig's arms rest 7 degrees out (an A-pose) in the realistic style so sleeves
and hands clear the body; the toy style keeps them straight down. About 150k triangles in all
(skin and lips 78k, shirt 36k, trousers 20k, shoes 9k, eyes 6k), built once per proportions and cached
(`HumanBodyCache`); release build on an M5: 0.9-1.1 s (the head piece is the long pole), first use
only (the importer runs off the main thread; demo scenes build it in their init).
Parts and materials (`CharacterRig.bodyParts`, `CharacterBodyPart`, `CharacterPartLook`; the importer
makes `mesh/body <part>` and `material/body <part>`, entities "Body Skin", "Body lips"...):
`skin` (exposed skin, region skin, `MaterialAsset.skin` with the region color: subsurface,
two specular lobes, pores), `lips` (skin preset, redder, smoother), `body` (shirt), `legs`
(trousers), `accent` (shoe uppers), `shoe.sole` (dark rubber), `eyes` (both eyeballs, region eyes:
`MeshGeometry.eyeball` turned into each socket with its tangents, `MaterialAsset.eye` with the
region color as the iris). `bodyMeshes` still returns (region, mesh) pairs. Humanoid defaults
changed: skin (0.86, 0.67, 0.55), eyes brown (0.3, 0.19, 0.1). `CharacterRig.humanScalp` is the
head skin above a hairline (forehead, temples, sideburns, around the ears, nape) 1.5 mm out in the
head bone's space; `humanHead` gives the cranium, ears and chin for fitting colliders. Demo `fur`:
the humanoid wears its hair on that scalp with colliders refit to the new head (cranium, face, ears,
neck, shoulders); `FUR_VIEW=face|face3q|faceside|eye|hand|torso|body|body3q|bodyside|bodyback`,
`FUR_HUMAN_CLIP=walk`, `FUR_TIMING=1` prints the body's build time and triangles, `HUMAN_TIMING=1`
each piece's. IK and Combat demos use `bodyParts`. Importer version 4.
Gaps: no finger, toe, jaw, eyelid or eye bones (fingers are shaped, not posable; eyes don't
look); blend shapes, expressions and lip sync came with Roadmap 8C ("Faces" below; the jaw and lids are
shapes, not bones); clothing is a fixed offset of the body (no cloth
simulation, folds are procedural sine ripples, sleeves and hems don't swing); the T-shirt, trousers
and shoes are the only outfit (no `outfit` key, no bare body: skin under clothing isn't meshed);
`segments` is ignored by the realistic body; the build takes about a second on first use (cached
after); faces vary only through the proportion sliders (no face shape keys, sex or age); nails are
shaped but not colored separately; eyebrows and stubble are not modeled; the hairline of
`humanScalp` follows the simplified mesh (a little jagged under the hair); the builder tab has no
style picker (`character.set` with `style`, or edit the file).

### Material Builder (`.material` graphs)

Node-graph surfaces as an optional `graph` key in `.material` files: textures (images or
`.proctex`, normal maps), triplanar, noise, scrolling / rotating UVs, 24 math ops, blend modes,
fresnel, time, vertex color and more, feeding every PBR output. Presets: basic, lava, water,
hologram, stone, pulse. Compiled at import with no run-time shader compiler: generated SPIR-V /
MSL replaces `graphSurface()` in a `-O0` template (`mesh_graph.frag`); constants sit in a storage
buffer, so tweaks don't recompile. Metal and Vulkan pixels match. Works on models and mesh
builds; the tab previews on shapes or the selection. Tools: `materialGraph.new`, `.get`, `.set`,
`.edit`, `.open`, `.nodes`, `.assign` (`material.get` / `.set` edit plain materials). Not done in 0.15.0:
terrain layers and decals; graph opacity in shadows and the depth prepass (masked graphs cast
solid shadows); planar reflections; dragging links on the canvas; UV noise shows a sphere's seam
(use `position` or `triplanar`).
0.16.0 gap-fill: masked
graphs cut out their shadows and depth prepass (new graph depth / shadow templates; optional
depth fragments on `MaterialGraphProgram`), graph materials on decals (`Decal.material`,
`decal_graph.frag`), planar reflections on graphs using 3 or fewer textures, dragging and
deleting links on the canvas, and the Selected preview shape done, GPU-tested on Metal and
Vulkan. `mesh_surface.glsl` is unchanged; the new `material_graph.glsl` repeats its
MATERIAL_GRAPH block (keep the two in sync by hand). Out-of-scope fix: nil asset handles can be
set through `setField` (`ReflectedAsString`), which also fixes `Decal.texture`. Still not done: graphs
with 4 or 5 textures get no planar reflections (no free slot); graph decals use the analytic
BRDF fit for environment specular (depth takes the BRDF table's slot); the skinned masked-graph
shadow path has no GPU test; the canvas shows only about two node columns at default size; UV
noise seam.

### Visual Script Builder (`.vscript`)

Node-graph game logic run by a VM with no compile step (edits apply on the next frame while
playing; runaway graphs stop after 100,000 node runs). Events (lifecycle, keys, input actions,
3D / 2D collisions and triggers, timers, custom, sprite clips); flow, data and world nodes;
get / set nodes generated for every reflected component field; engine nodes (sound, effects,
raycast, forces, scenes, tweens, data tables, sprite clips). `VisualScript` components run
graphs in play mode and built games; game modules add nodes and events (`game.scriptNode`,
`world.sendScriptEvent`). The tab has typed pins, live flow highlight, hover values,
breakpoints, search-to-add and collapse-to-function. Tools: `vscript.new`, `.get`, `.set`,
`.edit`, `.nodes`, `.validate`, `.open`, `.attach`. Not done in 0.15.0: step over / into (breakpoints pause
after the frame); macros, reroutes and node groups; find by tag (no Tag component); editing
function pins in the tab; a collapsed selection with no exec wire out reads zeros; background
imports run only structural checks; the canvas not yet seen in the running editor.
0.16.0 gap-fill: all of the
above done: builder nodes and events (animation graphs, dialogue, timelines, behavior trees, UI
layouts; `Sources/Engine/VisualScript/`), a Tag component (Swift type `Tags`, saved as "Tag"),
step over / into / out by recording the breakpoint's flow to the end of its event and stepping
the record (`vscript.step`, F10 / F11 / Shift+F11 / F5; the scene shows the end of the frame),
editing function pins, collapse with no exec wire out, main-actor checks on background imports
(`AssetImporterMainActorChecks`), reroutes, groups and macros, canvas checked in the running
editor. Out-of-scope fix: calls of pure functions now compute their outputs. Still not done: groups
don't work inside functions; reroutes and macro-inlined nodes don't glow or show live values;
a breakpoint in fixed update can miss its recording. `ui.show` uses `world.gameUI`, so it works
in GameRunner and exported games. 0.19 follow-up: nodes for `PathFollower`, `world.findPath` /
`bakeNavigation`, `world.gameUI`, timeline `holdFade` and `wait` dialogue keys, and
`DialoguePlayer.uiLayout` (Sources/Engine/VisualScript/VisualScriptBuilderLinkNodes.swift).

### Groom Builder (`.groom`)

Fur and hair any mesh can wear. The file (GroomBuild.swift, every key optional): `style` shell
(short fur, moss, velvet) | cards (hair, manes, feathers) | strands (reserved, draws as cards),
`length`, `lengthVariation`, `density` (strands or cards per cm²), `thickness` [root, tip],
`clumping`, `curl`, `frizz`, `gravity`, `stiffness`, `rootColor` / `tipColor` (sRGB, `FieldHints(srgb:)`),
`colorNoise`, `specular`, `mask` {texture, vertexPaint channel, parts, invert}, `combDirection`
("normal" | "followSurface" | [x,y,z]) with `combStrength`, `flowTexture`, `wind`, `shells`,
`cardWidth`, `cardSegments`, `strandsPerCard`, `lod` {shells, cards, distances}, `comb` and `cut`
strokes (spheres in the mesh's space, applied in order: what the brushes and agents write), `seed`,
`previewMesh`. Hair styling (cards; GroomStyling.swift; positions in the hair's bounds, -1...1
over the furry area's box, face toward +Z, so presets fit any head): `part` {style none | center |
side | curve, offset, crown, points (curve, mesh space), strength, width (bare line)}, `scalpHug`
(how far along a strand it lies on the scalp before it falls), `volume` (lift off the scalp),
`sweepBack` (front hair combed away from the face), `collide` (default on) and `colliders`
[{center, radius | radii (ellipsoid) | end (capsule)}] in mesh space, `rootPlacement` even
(blue-noise dart throwing, default) | random, `hairlineWidth` (cards thin out and shorten within
it of the hair's edge: open mesh edges and bald vertices, by Dijkstra over the welded mesh),
`innerLayer` (short flat wide cards hiding the scalp), `flyaways` (a few strays instead of global
frizz), `clumpSize`, `cardTaper`, `wave`, `curlFrequency`, `lengthProfile` {front, back, top,
sides}, `hemline` {back, front, softness} (a blunt cut height; present means on), `fringe`
{amount, length, sweep} (bangs), `tie` {point, tail, radius} (ponytail). Presets: shortFur,
shaggyFur, velvet, moss, tufts (grass-like), the hairstyles straightHair, shortCrop, bob, bangs,
longStraight, wavy, curly, ponytail (`GroomBuild.hairstyleNames`), mane, feathers, each with a
GPU budget in `groom.presets`.
How it draws: `GroomImporter` (EngineMeshBuild) makes `material/fur`, a `MaterialAsset` whose new
`fur` (`MaterialFur`) carries the whole groom plus its mask and flow maps downsampled to 128 px
(so fur geometry can be built anywhere), the full mask texture in the metallic-roughness slot, and
a preview prefab. A new `GroomRenderer` component (next to a `MeshRenderer`; EditorIcons "brush",
Add Component entry, registered by `SkeletalAnimation.registerComponents` and GamePlayer) names that
material. `SceneRenderer.syncGroomMeshes` builds the fur meshes from the entity's mesh on a
background job (`FurBuild`, `JobSystem` background priority; `buildsFurInBackground`, `furBuildSeconds`)
the first time a (mesh, groom) pair draws and registers them once built (the fur draws from then
on, at the earliest the next frame; with `blocksOnAssetLoading`, screenshots and tools, at once; an
edited groom keeps drawing its previous meshes, `RenderPrep.furTags`, until the new ones swap in),
keyed by a hash of the groom's geometry fields (GroomGeometry.swift):
a shell mesh (furry triangles; comb vector and length factor in the tangent; skin kept) and, for
cards, guide curves turned into strips, one mesh per card detail level. Guides (`GroomGeometry.guides`):
roots spaced evenly (or random), thinned at the hairline and off the part line; each grows in
about 30 small steps: along the scalp (snapped to the closest point of the mesh plus a lift that
grows with `volume`) following the comb field (part, sweep back, fringe, comb strokes, toward a
tie) for `scalpHug` of its length or until it leaves the hair area, then falling under gravity,
pushed out of the mesh and the colliders at every step; hemline-trimmed, resampled to
`cardSegments` + 1 points, curled / waved / frizzed across the strand, pulled into tapered clumps
toward a leader on its side of the part, and pushed out once more along its whole length. Old
files (no `scalpHug`, no tie) grow the old way (out along the normal, leaning to the comb), plus
the collision. For dynamics: `GroomGeometry.Guide` has `points` (root first, evenly spaced at
rest), per-point `normals` (card facing), `layer` (outer, inner, flyaway), `clump` (its leader's
index), `width`, `length`, `skin`; card `i` is guide `i` and `GroomGeometry.cardSpans(guides:fraction:)`
gives each guide's vertices (two per point, left then right) and indices in a card mesh. `RenderPrep` adds the fur
items after the entity's own: an opaque undercoat shell in the root color (all copies of one
mesh and groom in one instanced draw; all that draws past the last `lod.distances` entry, the
fur-tinted far look), then one instance per shell (its height in `params.y`, the shell count in
the instance color's alpha) inner to outer and the fins; how many shells is set by screen size
(`RenderPrep.furShellCount`: about one per `SceneRenderer.furPixelsPerShell`, default 3, pixels of
the fur's projected length at its bounds' distance, at least 6, at most the level's `shells`; the
fraction of the color's alpha says how many shells each drawn one stands for, and mesh_fur.frag
makes it that much more opaque, `furShellCode`), alpha blended in the transparent pass
(equal bounds and an item-order tie-break keep that order; consecutive copies still share a
draw: GroomTests checks 3 entities x 8 shells = one blended draw of 24, each copy inner to outer). Skinned fur shares its
entity's pose: `RenderList` now merges consecutive skinned items with the same skin, mesh and
material into one batch. Shaders (Metal and Vulkan from one GLSL source, the `fur` scene renders
byte-identical): `fur.glsl` in mesh_fur.vert / mesh_fur_skinned.vert (shells pushed out along the
normal, leaning by the comb, drooping by gravity, bent by wind and the springs; cards bent toward
their tips) and mesh_fur.frag (strands from a 3D cell grid on the bind-pose surface position, so
they stay put on animated meshes and need no UVs; clumping, curl, frizz, random lengths, the mask
texture's length per pixel; all of it in `fur_strands.glsl`, shared with the shadow casters).
Anti-aliasing (fur_strands.glsl): coverage is analytic and filtered, never a hard hit: the
pixel's footprint from screen-space derivatives of the strand coordinates smooths each strand's
edge over a pixel (TressFX-style distance-to-axis coverage); strands thinner than a pixel draw a
pixel wide at (true width / pixel width) opacity (Frostbite's thin visibility); and once strands
are about a pixel apart the pattern blends continuously into its average (density x strand
area of the strands alive at that height), keeping tufts three spacings wide (smooth noise:
their own length and color) until those near a pixel too. Shells and fins are alpha blended
(shells drawn inner to outer need no sorting: the classic shell order), undercoat opaque, no
depth writes above it; where shells have blended to their alike average and the surface faces
the view, only every 2nd (4th) draws, more opaque, to save shading. Fins (GroomFins.swift,
Lengyel 2001): a strip on every furry edge rising along the fur, strands across it like card
strands, shown at the silhouette only (faded by the surface's and the fin's own facing) and only
while their strands are wider than a pixel, so close-ups get strands at the outline instead of
shell layers. Cards are opaque with hashed alpha per MSAA sample (Wyman & McGuire 2017): the
coverage picks how many samples (dithered rounding), a hash of the pixel and strand picks which
(gl_SampleMask), so overlapping cards fill a pixel where alpha-to-coverage would cover the same
samples for every layer; with one sample (TAAU, FSR 3) it is a per-frame stochastic alpha test
the upscaler averages; WebGL 2 and WebGPU (no sample mask there / through naga) alpha-test
(`// compile-shaders: wgsl <flags>` is the new WGSL counterpart of the gles marker). Edge-on cards
fade to 35%. The shadow casters hash-test the same filtered coverage per texel. Shading: shaded with a hair model (Marschner as
approximated by Karis 2016: R, a white highlight shifted toward the tip; TRT, a broader one in the
fiber's color shifted toward the root; TT, light through the fibers, a bright rim when the sun is
behind; a multiple-scattering diffuse that saturates toward the fiber color deeper in shadow;
shells take their diffuse from the surface normal, cards from the strand and the view), ambient
occlusion from root to tip by how many strands light crosses (length x thickness / spacing,
lighter where clumps open gaps and for bright fibers), ambient or image-based light, clustered
point and spot lights (same model, their shadows) and fog. Shadows: two shells per groom (nearest
0.35 and 0.75 of the length, strands widened 1.7x to stand for the shells between) or the cards
(cut at half coverage) draw into the shadow atlas with mesh_fur_depth(_skinned).vert and
mesh_fur_depth.frag (fur.glsl with `FUR_DEPTH`), as alpha-tested casters that keep their
material, so every copy's fur casters are one draw per tile; `GroomRenderer.castsShadows` (default
on, and only when its `MeshRenderer` casts) switches it. Fur reads the sun's shadow at the strand
deep-opacity style (`furSunShadow`; one hardware-filtered compare per depth, spread over a
texel-and-a-half triangle, not three PCF kernels): the cascade is compared at 0.18, 0.69 and 1.79 x a depth set
by the length and density (4 mm-6 cm) toward the light, so the fur's own strands dim the light
gradually (about exp(-distance / depth)) while other casters shadow fully. Fur is left out of the
depth prepass. Secondary motion of shells (and of cards past detail level 1): a damped
spring per joint (skinned) or per entity (rigid) pulled toward a lag behind its velocity
(RenderPrep+Fur.swift), plus `SceneEnvironment.wind` x the groom's `wind`.
Hair dynamics (card hair at detail levels 0 and 1; HairSimulation.swift, SceneRenderer+HairSim.swift):
built with the cards, a `HairRig` holds every guide's rest points, who follows whom, the colliders
(each moving with the joint of the base vertex nearest its center on a skinned mesh, else with the
entity), which rest points sit inside a collider (left alone by it) and which lie on the scalp
from the root on (held there, so parts and the hair lying on the head keep the style). Per
entity a `HairSimulation` keeps world-space points: clump leaders (and strands without a clump)
are simulated, followers take their leader's offset from rest at the same point along the strand
and are then kept at their lengths and out of the colliders, the inner layer rides the scalp. A
frame: the strands follow 70% of the root's motion rigidly (`follow`; the rest is inertia), then
up to four substeps of at most 1/120 s, Verlet: gravity only by how far the root is tilted from
its rest (the grown shape already hangs), wind (`SceneEnvironment.wind` x `wind`, gusts rolling
across the scene and fluttering along each strand), air damping and a pull toward the rest shape
carried by the root (by `stiffness`, stronger at the root); then follow-the-leader
inextensibility (Müller et al. 2012, with its velocity correction), each segment first bent
toward its rest direction, pushed out of the colliders (every substep) and the scalp mesh (the
last substep; `GroomSurface` queries in the mesh's space), set back to its length and pushed out
again (where a tip is wedged between two colliders the colliders win over the length). Guides
run in parallel batches on `JobSystem.shared`. The cards are then rewritten in world space
(`GroomGeometry.writeCard`, shared with `cards`) into a mesh per entity ("groom:sim:<entity>",
`VertexPaint` stream = last frame's positions) copied to the GPU in `renderShadows` /
`beginViews` (`RenderDevice.updateBuffer`); the card item draws it unskinned with an identity
transform and color w -1 (fur.glsl: nothing more bends it) with mesh_fur_sim.vert (motion vectors
from attribute 14), and casts with the plain fur casters. Level 1 steps every other frame; a
first frame, a pause over 0.5 s or a jump over 1.5 m starts at rest. `SceneRenderer.simulatesHair`
(default on) and `hairSimulationSeconds`. Cost (M5, release, the demo's 2208 guides of which 268
simulated, 9 points each): 0.5 ms of render-thread time per frame with the job system (1.3 ms
on one thread), so about 0.25 ms per 1,000 guides (0.6 ms of CPU); fur meshes 70-100 ms on a
background job, and the frame they swap in ~4 ms (registering three card levels and the
simulated mesh) where the first frame used to stall 75 ms. Demo: `FUR_SHAKE=1` turns the
humanoid sharply (1.1 rad in 0.3 s, held, back) every 3 s, `FUR_SIM=0` the springs,
`FUR_SYNC=1` builds on the render thread, `FUR_PX_PER_SHELL=<n>`, and `FUR_TIMING=1` doesn't
wait for assets and prints the first frames' render prep, the slowest one and the simulation's mean.
Hooks: Mesh Builder parts take `groom`; `.character` files take `grooms` {region: groom} (skinned
with the body) and attachments take `groom` (its `mask.parts` picks the attachment's parts; a part's
own `groom` wins); terrain scatter rules take `groom` (every prop wears it; shell fur batches across
props). Shared changes: `PrefabNode.groom`, `Material.fur` / `MaterialAsset.fur`,
`MaterialTraits.fur`, `PipelineKey.fur`, `SceneRenderer.DepthChoice.fur` (fur casters' depth
pipeline), `PipelineDescriptor.alphaToCoverage` (Metal
`isAlphaToCoverageEnabled`, Vulkan `alphaToCoverageEnable`; fur no longer uses it),
`RenderPrep.items` / `missingKeys` settable inside EngineRendering, a "brush" Lucide icon;
`RenderList` merges consecutive transparent items of one skin, mesh and material into one draw
and breaks transparent distance ties by item order.
Tools: `groom.new`, `.get`, `.set`, `.edit` (changes, addComb, addCut, clearStrokes), `.open`,
`.preview` (3/4 view and a close-up PNG), `.examples` (fox fur with strokes, long hair, moss patch),
`.presets`, `.apply` {groom, target: {entity} | {character, part} | {meshBuild, part}, remove}
(one undo step; warns about meshes without UVs, fur too dense for the triangle count and masks
that cover nothing, and reports the fur triangles). The Groom Builder tab grows the fur live on the
preview mesh in a breeze, with preset, comb direction, settings, Hairstyle (cards only: part with a style dropdown, length
profile, hemline, fringe, tie, colliders), mask and detail-level forms and
Mask / Restore / Length / Comb brushes that write `cut` / `comb` strokes (one undo step per drag).
Demo scene `fur`: a shaggy walking quadruped (skinned shells), a humanoid with styled hair cards on a
scalp riding its head bone (side part, lying on the scalp then falling to the shoulders, inner
layer, flyaways, soft hairline; head, neck and shoulder colliders) and three mossy rocks in the wind
(`FUR_VIEW=hair|hairfront|hairside|hairback|creature|moss` close-ups, `FUR_HAIR=<hairstyle preset>`,
`FUR_TIMING=1` prints the hair's build time, `FUR_OFF=1`, `FUR_WIND=0`, `FUR_SUN=back` puts the sun low
behind the close-ups for the backlit rim). Hairstyles 2026-11-27:
hair build (guides + 3 card levels, release, M5) 40-58 ms for the demo's ~2100 guides (was a few ms
before styling), 28 ms shortCrop, 40-65 ms bob / bangs / longStraight / ponytail / wavy, ~95 ms
curly (16 segments); hair close-up at the old framing scene pass 5.48 -> 5.66 ms (fur off 3.91 ms),
at the new closer framing 6.35 ms (fur off 3.95 ms).
Performance (M5, release, 1440p high, `ENGINE_SCREENSHOT_FRAME=200 ENGINE_VSYNC=0`, scene pass GPU
time with and without fur): the whole `fur` scene 2.75 -> 4.56 ms
(+1.8 ms, 5 more draws for 3 furry entities and 3 rocks: every shell of every rock is one draw);
creature close-up (filling most of the view, 32 shells) 2.77 -> 7.42 ms; hair close-up 2.57 -> 4.65 ms;
moss close-up 3.69 -> 5.53 ms (other builds were running, so take these as upper bounds). Preset
budgets (`groom.presets`) are set from these: shell fur costs about shells x covered pixels, so
fewer shells (`lod`) or shorter fur are the levers.
Fur shadows and the hair model (same setup, median of 3 runs alternating with a build of the
previous commit, `depth` = the shadow atlas pass): whole scene shadow 0.15 -> 0.37 ms, scene pass
6.3 -> 5.8 ms (within the run-to-run noise of about +-0.5 ms on this machine); hair close-up shadow
0.16 -> 0.42 ms, scene 6.1 -> 6.1 ms; creature shadow 0.11 -> 0.29 ms, scene 5.9 -> 6.4 ms; moss
shadow 0.18 -> 0.44 ms, scene 5.9 -> 6.6 ms. So about +0.2-0.3 ms of shadow pass per view and up to
~0.5 ms of fragment work (three filtered shadow lookups per fur fragment instead of one);
`GroomRenderer.castsShadows = false` takes the casting half back.
Filtered coverage (same setup, scene pass, the fastest of 3 runs alternating with the previous
commit; the machine was busy, so +-1 ms): whole scene 6.7 -> 6.7 ms; creature close-up 6.0 ->
14.2 ms; hair close-up 5.8 -> 7.5 ms; moss close-up 4.7 -> 6.9 ms; shadow pass unchanged. The
creature close-up pays for blending: every shell fragment the fur covers is now shaded (before,
most were discarded and outer-first shells rejected the rest by depth), about 2.3 ms for coverage
and blending and the rest shading (three PCF kernels per fragment for the sun's deep shadow were
another ~4-5 ms, hence the single hardware compares). Frame-to-frame change in the 3x crops (mean
absolute difference, frames 120 -> 121, a shimmer measure): creature 30.7 -> 5.0, hair 19.0 ->
3.7, moss 1.2 -> 0.04.
Hair dynamics and shell count (same setup, scene pass GPU, fastest of 3 runs alternating with
the previous commit; the GPU was shared with other agents' runs, so absolute numbers are about
1.5x the ones above): whole scene 10.5 -> 6.5 ms; hair 7.2 -> 5.5 ms; hairfront 2.7 -> 2.8 ms;
hairside 14.9 -> 10.9 ms; hairback 14.9 -> 13.4 ms; creature 19.9 -> 15.4 ms (fur off 3.4 ms:
the fur's own cost 16.5 -> 12.0 ms, -27%; 4 px per shell gives 12.5 ms, -45%, with slightly
grainier strands); moss 6.3 -> 7.5 / 13.0 -> 12.3 ms (noise). The views with the creature or
the rocks in the background gain from their fewer shells; simulated cards cost the same to draw.
Gaps: shells (and cards past detail level 1) still bend with per-bone (skinned) or per-entity
(rigid) springs, and rigid springs move only in X and Z; simulated hair doesn't collide with
other hair (no self-collision or volume preservation), nor with anything but its groom's colliders
and scalp (not the body mesh, other characters or the world), and the scalp is pushed out of only
where it's right under the strand; a strand wedged between two colliders stretches a little;
followers interpolate their leader (they don't swing on their own); the rig's colliders follow one
joint each (the nearest vertex's strongest), so a collider spanning a joint (a shoulder capsule
on a bending arm) doesn't bend; the inertia `follow` (0.7) and the spring rates aren't groom keys yet;
the simulated mesh is rewritten and uploaded whole every frame (~1.6 MB for 2208 cards, through
`updateBuffer`); fur self-shadowing is only as fine as the shadow cascade (a texel is
millimeters to centimeters, so single strands don't shadow each other, the coat does) and the
deep-opacity depths are set from the groom, not measured; casters are fixed shells (2) and the
cards at the drawn detail level (no cheaper shadow level of detail); fur doesn't cast into the
depth prepass (particles don't collide with it) and point / spot shadows of fur use the same
casters but plain PCF on the receiving fur; the hair model has no environment specular (ambient
light is diffuse only) and no per-light transmission depth for point lights; no
strand rendering (`strands` draws cards); the flow texture and mask texture shape the geometry per
vertex (128 px copies), the mask also cuts per pixel but the flow doesn't; mask textures go
through the texture importer's color space (an sRGB mask reads a little darker); card hair keeps
out of the mesh it grows on and its `colliders` (a scalp cap needs colliders for the rest of the
head, neck and shoulders: nothing fits them automatically; far detail levels bend with the springs
and can still dip into the body); the hairstyle presets assume a head facing +Z with Y up (parts,
hemlines, fringes and ties are in the hair's bounding box, so a tilted or very asymmetric hair area
shifts them); collider radii / end can't be set back to nil from the Hairstyle form; shells on
low-poly or hard-edged meshes split at the edges (warned under 48 triangles); `MeshArray` copies
get no fur; a groom on a sculpt with several looks grows on each look's mesh separately; a new
groom shows nothing until its background build finishes (up to ~100 ms for styled hair) and
registering its meshes still takes a few ms on the render thread; picking and the selection outline use the
base mesh; blended shells sort per entity, not per pixel: where one entity's fur overlaps another's
(a leg in front of the body, the neck against the torso) the one drawn later blends over the
other's outer fringe, a visible seam at the join; a close-up filling the view with shell fur costs
about twice what it did (all covered shell fragments shade; the 2nd/4th-shell thinning only kicks
in where the pattern is averaged and faces the view; the shell count by screen size takes back a
quarter of it, not half: fur 6 cm long fills ~65 px there, 22 shells at 3 px each; thinning every
2nd shell where the surface faces the view while strands are resolved was tried and stippled);
fins are straight along each mesh edge, so on low-poly meshes the close-up outline
shows the polygon; the shell fur's blended fringe has the motion vectors of what's behind it
(the undercoat, or the background past the silhouette), so TAAU can smear the outer fringe of
fast-moving fur; hashed card alpha stipples sparse tips a little at 4x MSAA (TAAU averages it
away); WebGL 2 and WebGPU alpha-test cards (no sample mask), as single-sample hardware did; `groom.preview` shows the preview mesh only (not an arbitrary target); the brushes paint
only on the preview mesh, not on a character in the tab; the editor tab wasn't checked in the
running editor (tests drive the workspace).
### Physics Material (`.physmat`) and Physics v2

What a surface is made of: `friction`, `bounce`, `density`, `climbable`, `footstep` / `impact` /
`scrape` effects (`{sound, vfx, volume, pitch}`), `minImpactSpeed`, `minScrapeSpeed` and `pairs`
(effects against another material, used instead of either one's own); every key optional, unset
numbers keep the `Collider`'s. 17 built-ins (default, wood, metal, stone, concrete, brick, dirt,
grass, sand, mud, ice, rubber, glass, plastic, fabric, ceramic, climbingWall). The importer warns
about out-of-range values, effects naming nothing, missing sounds / VFX and unknown pair
materials. A `PhysicsSurface` component names a material on a collider's entity or an ancestor;
the ECS sync applies it, `physics.materialUnder` / `surfaceMaterialName(of:at:)` answer queries,
and play mode's "physics.surfaceEffects" system (EngineAssets, PhysicsSurfaceEffects.swift) plays
impacts (`PhysicsEvent.speed`), scrapes (`slidingContacts`) and footsteps (every 0.42 × height
walked, and on landing). Mesh Builder parts take `physicsMaterial` (else their `look` implies
one; importer version 13), terrain layers take `physicsMaterial` (chunk colliders get a per-cell
`PhysicsSurfaceGrid`; terrain importer version 5). Tools: `physicsMaterial.new`, `.get`, `.set`,
`.edit`, `.list`, `physics.materialAt`, `character.state`, `character.action`.
Physics v2 in EnginePhysics (CharacterControllerMoves.swift, PhysicsContinuous.swift): character
crouch / ledge grab / hang and shimmy / mantle / climb (`CharacterController.mode`,
`handTargets` for arm IK), jumps off rising platforms keep its speed, `RigidBody.continuous`
(swept after the solve; stops at the first surface, bounces by the pair's restitution).
Visual Script nodes `character.crouch`, `.grabLedge`, `.mantle`, `.drop`, `.state`,
`physics.materialAt`. Demo scene `physics2`; SampleGame `Physics2.scene` with a playtest.
Not done: no editor tab for `.physmat` (inspector `PhysicsSurface` and the tools only; no
`physicsMaterial.open`); pair overrides change only effects, not friction or bounce; per-area
materials only on the collider's own entity (terrain chunks), so a mesh build with several
materials under one root `Collider` uses the root's (most common) one; surfaces are found once
per sync, so a `.physmat` edited while playing applies after `physics.materials.reload()` (the
edit tools do it); continuous collision sweeps translation only with the start rotation, ignores
triangle-mesh moving bodies and sweeps against other bodies where they ended the step (two
fast bodies can pass each other); ledge detection uses rays (a ledge narrower than the probe spacing,
about 0.1 m vertically, can be missed; round tops and ledges at the very end of a wall may not
be found); the hang pose is fixed (hands at height × 1.1); auto-grab on a 2 m wall catches only
near the ground (the hang height); climbing has no ledge-to-climb or climb-to-hang transition,
no stamina, and works only on near-vertical walls; mantling moves without collision along its
path (start and end are checked); crouch, ledge and climb inputs aren't in `NetCharacterInput`
(the state is replicated, the input command still carries only move and jump);
`character.action` isn't recorded in playtests (drive characters with input actions); footstep
stride is a constant fraction of height, no animation-driven foot contacts; IK hand points are
exposed but nothing sets IK targets automatically.

### Combat and interaction (roadmap 3B)

Components in EngineScene (Gameplay/: Damage.swift, HitShapes.swift, Interaction.swift; every key
optional, registered by `GameplayComponents.register()`): `Health`, `Hurtbox`, `Hitbox`,
`Interactable`, `Interactor`, `Door`, `Lever`, `Container`, `Pickup`; `HitboxTrack` on
`Animator.hitboxes`. `World.applyDamage` / `heal` / `combat` (hit log, damage types),
`World.timeScale` / `hitStop`. Play systems in Engine (Gameplay/: `world.addGameplay`, added by the
editor's play mode and `ScenePlayback`): "interaction" and "interaction.devices" (`.update`),
"combat" and "gameFeel" (`.lateUpdate`). `.animgraph` `hitboxes` (the Animation Graph tab's
Hitboxes section, `animGraph.hitboxes`); `.character` `combat` (Character Builder Combat section,
`character.combat`; importer version 3). Tools `combat.inspect`, `combat.simulateHit`,
`combat.overlay`, `interaction.list`, `interaction.use`. Visual Script nodes in
VisualScriptCombatNodes.swift. Demo scene `combat`; SampleGame `Interact.scene` / `Combat.scene`
with playtests. The editor Game view outlines the focused interactable with a second
`SelectionOutlineRenderer` (`World.interactionFocus`).
Not done: damage types are code or per-world data (`World.combat.damageTypes`), not a project
file; `Health.resistances` and `Interactor.items` are dictionaries the inspector can edit but not
add keys to (scene files and `component.setField` can); hitbox tracks are keyed to a state's
normalized cycle, not to clip frames or events, and there is no hitbox gizmo or timeline strip in
the Animation Graph tab's preview (the Scene view overlay draws them while playing); fast swings
are tested once per frame with no sweep, so a thin blade can skip a small hurtbox at low frame
rates; the `.character` default hitbox is a fist sphere (no weapon attachment hitboxes); hit
stop freezes the whole world (no per-entity time scale); camera shake moves the active camera
entity and assumes nothing else edits it after `.lateUpdate` (3C's camera rigs should call or
replace `GameFeel` rather than fight it); hit flashes and the focus highlight both multiply
`MeshRenderer.tint`, so an entity flashed while highlighted can keep a wrong tint until its
highlight ends; exported games and GameRunner get the tint highlight and the prompt text but no
outline (`SceneRenderer.renderOffscreen` in EngineRendering has no hook for it); prompts are a
billboard `TextMesh` (no icon glyphs, no UI-layer prompt); the glyph is the action's first
keyboard or gamepad binding, switching on the last device pressed; doors swing their transform
only (a door with a static `Collider` doesn't move its body: make the panel kinematic); levers
toggle one target by name; containers hand over everything at once (into the interactor's
`Inventory` when it has one, since 5B; no take-one-item window);
`interaction.use` and `combat.simulateHit` aren't recorded in playtests (press input actions).
### Camera rigs (`CameraRig`)

Not a file type: a component (EngineRendering/Camera, CameraRig.swift and CameraRigSystem.swift),
ready for the action and platformer templates. A rig is a virtual camera: `mode` thirdPerson |
firstPerson | topDown | sideScroller | fixed, `target` (EntityRef; none follows the rig's own
entity), `targetOffset` (the followed point), `priority`, `enabled`, `camera` (which Camera it
moves: else its own entity's Camera, else the active camera with the lowest index), `fieldOfView`,
`blendTime`, `blendCurve` (an `Easing`), `distance` / `minDistance` / `maxDistance`,
`shoulderOffset`, `yaw` / `pitch` / `minPitch` / `maxPitch`, `autoRecenter` / `recenterDelay` /
`recenterTime`, `headBob` / `headBobFrequency` / `rotateTarget` (first person), `sideDirection` /
`deadZone` / `lookAhead` / `lookAheadTime` (side scroller), `collision` / `collisionRadius` /
`collisionMask` / `pullInTime` / `easeOutTime`, `positionDamping` (per world axis) /
`rotationDamping` (yaw, pitch), and input: `inputEnabled`, `orbitAction` / `zoomAction` /
`recenterAction` (named actions of `CameraRigSystem.actions`, default right stick, d-pad up/down,
right-stick click or middle mouse), `mouseOrbit` (right button held or mouse captured),
`orbitSpeed`, `mouseSensitivity`, `zoomSpeed`, `invertX` / `invertY`. Every key is optional;
`distance`, `pitch` and its limits and the damping are optional fields whose unset value is the
mode's (`CameraRigMode.defaults`). State the system writes (readable in playtests): `isLive`,
`blendWeight`, `cameraPosition`, `probeStart`, `probeEnd`, `probeHit`.
The "cameraRigs" system (`world.addCameraRigs(input:)`, `.lateUpdate`; added by the editor's play
mode, `ScenePlayback` (GameRunner, exported games)) evaluates every enabled rig each frame (standby
rigs too, so a blend follows both ends), picks the live one by priority, blends position (lerp),
rotation (slerp) and field of view over the new rig's `blendTime` (from the pose reached when a
blend is interrupted) and writes the output camera's `Transform` (in its parent's space) and
`fovY`. Switching = raising a priority: `world.activateCameraRig(_:blendTime:)`, the tool
`cameraRig.activate`, the node Activate Camera Rig. Collision sphere-casts from the followed point to
the wanted camera position, retrying past bodies of the target's subtree, its nearest
`CharacterController` / `Ragdoll` ancestor's subtree (ragdoll bones), the rig and the camera; the
camera pulls in within `pullInTime` (never more than a collision radius behind the hit) and eases
out over `easeOutTime`. Smoothing is `1 - exp(-dt / time)` everywhere (tested at 30 vs 144 fps).
Tools: `cameraRig.state`, `.activate`, `.setTarget` (undoable when editing). Visual Script nodes
(VisualScriptCameraNodes.swift): Activate Camera Rig, Set Camera Rig Target, Set Camera Rig Mode,
Live Camera Rig. Editor: Add Component entry (a third-person rig), "camera-rig" icon (rig entities
show as cameras in the hierarchy and get a billboard), Scene view gizmo (each rig's camera as a
small frustum, the followed point and the probe, red past a hit; selected rigs probe the scene's
colliders in edit mode), the Game view caption names the live rig. Demo scene `camerarigs`
(`CAMERARIGS_MODE=orbit|first|top|side`, C next rig, G probes); SampleGame `CameraRigs.scene` and
`Playtests/CameraRigs.playtest.json` (collision in front of a wall, a blend through a visual script).
Gaps: the component lives in EngineRendering (it needs physics queries and `Camera`), not
EngineScene; one output camera at a time (no split-screen brains yet); blends are straight lerps
(no arc around the target, and a blend can pass through a wall since collision is per rig, not on
the blended pose); first person has no collision or near-clip push-back, so a camera against a
wall can see through it; side-scroller dead zone and look-ahead are horizontal (look-ahead along
the view's right only, none vertically); auto-recenter needs the target's +Z to be its facing and
waits for it to move faster than 0.5 m/s; `rotateTarget` sets the target's local rotation (assumes
an unrotated parent); rig input actions live on the system (`CameraRigSystem.actions`), not in the
project's input settings or a visual script's `actions` (playtests declare them in `actions`);
mouse orbit in the editor's Game view needs the right button held (no capture toggle); the
Scene view gizmo's edit-mode probe keeps a second physics world in step with the scene; no camera
shake, no look-at framing of a second target, no per-rig post-FX; the editor features were checked
by tests, not in the running editor.
### Light probes (`ReflectionProbe`, `IrradianceVolume`, `lighting.bake`)

Baked indirect light for interiors (LightProbes.swift, SceneRenderer+Probes.swift, probes.glsl).
`ReflectionProbe` (every key optional): `size` (influence box, centered on the entity and turned with
it; scale ignored), `blendDistance`, `boxProjection`, `projectionSize` (0: the influence box),
`captureOffset`, `intensity`, `priority`, `nearClip`, `farClip`. PBR surfaces in the box reflect the
probe instead of the sky: the reflected ray is intersected with the projection box and the image
looked up from the capture point; overlapping probes blend (higher priority, then smaller boxes
first) and fade over `blendDistance`; what no probe covers keeps the sky's (or hemisphere's)
reflection; planar reflections still win on their plane. `IrradianceVolume`: `size`, `countX/Y/Z`
(probes at cell centers), `blendDistance`, `normalBias`, `viewBias`, `intensity`, `bounces`. Inside
the box, diffuse ambient light (Blinn-Phong and PBR, static and dynamic meshes) comes from the eight
probes around the point instead of the sky: L2 SH, trilinear, a smooth backface weight, probes found
inside geometry turned off (CPU rays at bake time: more than a quarter of 48 rays leaving through
back faces).
Baking is on the GPU, in the offscreen part of a frame, with the device's 2D textures only: six
90° faces per probe (the normal mesh pass and the sky, LDR c / (1 + c) like the planar pass, real
lights; the sun's shadows recentered on the probes' bounds), an equirectangular image
(probe_equirect.frag), then for reflection probes the environment's progressive GGX prefilter
(256 x 128 image, six roughness levels) and for irradiance probes the environment's SH projection
(32 px faces, 64 x 32 image), each stored into one storage buffer by probe_store.comp (images as
half floats, SH as 28 halves per probe). Bounce n is captured with bounce n-1's volumes lighting the
scene (black in the first); reflection probes are captured last, lit by the finished volumes. The
frame draws with the new buffer at once; it is read back, split per probe and cached by a key of
what shapes the bake (transform, box, counts, capture point, bounces; not intensity or biases) in
`Library/Lighting/*.lightprobe`; the cooker ships them (`AssetPackManifest.lighting`) and games
load them (`LightProbeBakeCache.forAssets`) instead of baking. `SceneRenderer.bakesProbesAutomatically`
(default on; off in the editor) bakes probes that have no bake when they appear; a moved probe keeps
its last bake (stale) until baked again. Metal and Vulkan bake bit-identical data (LightProbeTests)
and the `probes` scene renders identically.
Debug: `SceneRenderer.probeDebug` (`showsProbes`: a sphere per probe, mirror balls showing the
probe image, irradiance probes shaded by their SH, red inside geometry; `irradianceOnly`: every
surface shaded with its indirect diffuse light only), `LightProbeDebug.drawVolumes` (influence,
blend and projection boxes, volumes and probe points).
Tools: `lighting.bake` {show} (deferred, needs the window: probe counts, probes inside geometry,
bounces, milliseconds, warnings, cache files), `lighting.debug` {probes, volumes, irradianceOnly}.
View menu: Bake Lighting, Show Light Probes, Irradiance Only. Add Component entries and icons for
both components. Demo scene `probes`: a 12 x 3.6 x 10 m room lit through a 3 x 2 m window
(6 x 3 x 5 volume, two bounces, one room-sized reflection probe; `PROBES_OFF=1`,
`PROBES_VIEW=irradiance|window`, `PROBES_DEBUG=1`, `PROBES_BAKE_EACH_FRAME=1`; keys P, I, G, B).
Performance (M5, release, 1440p high, 4x MSAA, `ENGINE_SCREENSHOT_FRAME=300 ENGINE_VSYNC=0`, other
agents' builds running, so noisy): scene pass of `probes` 2.6-3.7 ms without probes, 7.9-9.5 ms
with them (a later, busier run: 4.8-5.0 ms against 14.2-14.8 ms) (about 1.5-3 ms the reflection probe, 4-5 ms the volume's eight-probe lookup; one probe
instead of eight costs almost nothing, so it is the per-pixel storage-buffer reads, not the math).
The bake of the scene (90 irradiance probes x 2 bounces + 1 reflection probe, about 1,700 passes):
0.3-3.5 s from request to read-back (the first includes pipeline creation); per capture face
0.03-0.1 ms GPU (scene pass at 32 or 128 px), equirect / prefilter 0.01-1.3 ms, stores ~0.
Gaps: no texture slot was free in the mesh shaders, so probes live in a storage buffer and are read
with manual bilinear filtering (that's the per-pixel cost above; a texture atlas, or fewer SH
reads, e.g. per-vertex or per-object SH for small objects, would be cheaper); fur, particles and
decals, material graphs and terrains still use the sky's ambient light, not the probes (the
probe shading lives in separate fragment variants, mesh(_paint)(_mask)_probes.frag, used only
while a frame has probes, because adding any code to the mesh shader made Metal's fast math move
a few pixels of existing scenes by one level; graph materials would need the same variants from
MaterialGraphCompiler); captures include every mesh (dynamic
objects too) and no particles; reflection probe resolution is fixed (128 px faces), bakes are
uncompressed (~350 KB per reflection probe, 64 bytes per irradiance probe); no realtime / per-frame
probe updates (bake again, or `PROBES_BAKE_EACH_FRAME`-style requests); the probe key doesn't
include the scene, so a cached bake stays in use after the room changes until baked again (the
cooker ships every file in Library/Lighting, stale ones too); the editor bakes the viewport's world
(play world while playing) and the bake waits until that world is gathered; the inside-geometry
test needs mesh triangles on the CPU (skinned meshes are ignored); volumes clamp counts to 64 per
axis; the editor's View menu entries weren't clicked in the running editor (tests drive the commands).

### Skin and eyes (roadmap 13A, `subsurface` / `specularLobes` / `detailNormal` / `eye` materials)

Optional blocks on `Material` and `MaterialAsset` (MaterialSkin.swift), so they are in `.material`
files, `material.set` / `material.get` and the Inspector's material form; nil (the default) changes
nothing. A PBR, non-graph, non-fur material with any of them draws with `mesh_skin(_probes).frag`
(`#define SKIN_SHADING` around mesh_surface.glsl + skin.glsl), so every other material keeps its
exact compiled shader (the `character` scene is pixel-identical before / after on Metal and
Vulkan). Per-material values reach the shader as push constants (`SkinPushConstants`, 112 bytes),
so the skinned uniform block layout is unchanged.

- **Subsurface** (`MaterialSubsurface`: `strength` 0...2, `radius` m, `falloff` rgb, `transmission`
  0...1). Separable SSS (Jimenez et al., "Separable Subsurface Scattering", CGF 2015): the
  reference kernel (`SubsurfaceKernel`, d'Eon's profile, 11 taps, 17 on ultra) applied as two 1D
  passes on the resolved HDR scene (`subsurface_blur.frag`, SceneRenderer+Subsurface.swift, run
  through `PostProcessor.sceneEffect` before volumetric fog, depth of field and bloom), stretched to
  `radius` at each pixel's view distance, follow-surface by depth. How it fits forward + 4x MSAA
  without a second target: skin pixels write `-(1 + specular luminance)` to alpha; the resolve
  averages it, the pass takes diffuse = rgb − s (skin specular is near white), blurs only that and
  adds s back. Depth: the particles' / fog's / DOF prepass when there is one, else a prepass of
  just the skin batches. One kernel per frame (the first visible subsurface material's).
  Transmission (Jimenez et al. 2010): thickness from comparison lookups at points stepped toward
  the light from inside the surface (2 / 5 / 10 / 20 mm) through d'Eon's transmittance profile;
  one lookup when thicker than the last step; lights without shadows guess thickness from curvature.
- **Pre-integrated fallback** (Penner, GPU Pro 2): WebGL 2, `RenderQuality.low`, views drawn with
  `renderView` (editor viewports) and `ENGINE_SSS=preintegrated`. Clamped cosine convolved with the
  profile around a ring of the surface's curvature (from `fwidth` of the normal), closed-form
  5-point Gauss-Hermite (no LUT texture, no new binding), per-channel normal bending.
  `ENGINE_SSS=off` = no scattering or transmission (the "before" look).
- **Dual-lobe specular** (`MaterialSpecularLobes`: roughness x 0.75 and x 1.3, second lobe 15%),
  skin F0 0.028. **Detail normal** (`MaterialDetailNormal`: `strength`, `scale` pores per meter):
  analytic value-noise gradient in object space → surface gradient (Mikkelsen 2010), faded by pixel
  footprint.
- **Eye** (`MaterialEye`; Jimenez, "Next-Generation Character Rendering", GDC 2013): one material
  for the whole eyeball. Needs `MeshGeometry.eyeball`'s layout: front half uv = 0.5 + 0.5·(x, y)/r
  along the gaze (+Z gaze, +Y up), back half outside that disc, every tangent = the eye's +X axis,
  cornea bulge 0.08 r over the iris. View ray refracted at the cornea (IOR 1.336) to the iris plane;
  procedural iris (fibers, crypts, collarette, pupil, limbal ring), veined blue-grey sclera with
  wrap lighting, wet GGX highlight (roughness 0.07) plus environment reflection, occlusion toward
  the corners and under the upper lid. Never marked for the screen pass.
- **Presets / names for characters:** `MaterialAsset.skin(_ tone: SkinTone)` (`pale`, `light`,
  `medium`, `tan`, `brown`, `deep`) for exposed skin (the material/region named `skin`);
  `MaterialAsset.eye(iris:)` (`MaterialEye.blue`, `.green`, `.hazel`, `.brown`, `.grey`) for the
  eyeballs (one material `eye` per eyeball, no separate sclera / iris / cornea meshes). Eyeballs:
  `MeshGeometry.eyeball(radius:)`, one entity per eye parented to the head bone with +Z along the
  gaze; if merged into a skinned body mesh, transform the tangents with the positions and don't
  regenerate them. `Material.skin` / `.eye` give the same as `Material`s.
- **Demo:** `--scene skin` (bust with ears and eyes, skin-tone row, 5x eyeball), `SKIN_VIEW=face|ear|eye|tones`,
  `ENGINE_SSS=off|preintegrated`, `SKIN_TRANSMISSION=0...1`.
- **Perf** (Apple M5, 2560x1440 native, 4x MSAA, `ENGINE_VSYNC=0`, frame 200; per pass): bust at
  normal framing 0.9 ms x 2, face filling the screen 1.5-1.9 ms x 2, eye close-up 0.3-0.45 ms x 2;
  skin-only depth prepass ~0.05 ms; transmission ~0.7 ms of the scene pass in the full-face view;
  pre-integrated ~1.7 ms more scene time than off in that view. Frames without subsurface
  materials record no extra pass. Cost scales with skin pixels (taps x 2 loads each).
- **Web:** every new shader compiles to WGSL and GLSL ES. WebGPU runs the screen pass like native
  (not run in a browser in this change); WebGL 2 takes the pre-integrated path by default.
- **Gaps:** one diffusion profile per frame (first visible material); skin under glass or additive
  particles in front of skin get blurred with it (alpha marker); the specular split assumes
  near-white specular (colored lights shift highlights slightly); no stencil / compute
  optimization (a half-res or tile-classified pass would cut the full-screen cost); vertex paint,
  wind and alpha mask are ignored on skin materials; detail normal uses object space (scaled
  meshes scale the pores); eye lid occlusion is a fixed pattern in eye space, not real lids;
  WebGPU/WebGL 2 not checked in a browser; the material form shows the new blocks through the
  generic reflected-field UI (no dedicated widgets).

### Typed gameplay messages (`NetMessage`, ACRO_NEEDS item 5)

Code API, not a builder (no asset, importer, MCP tool or editor tab: messages are Swift types in
the game). EngineNet: `NetMessage` / `NetRequest`, `NetServerMessages` (`on`, `register`, `send`
to one / a set, `broadcast`, `update(time:)`, `players`, `stats`, `onProblem`),
`NetClientMessages` (`on`, `send`, `update()`, `updateRequired`), `NetRateLimit`,
`NetMessageRejected`, `NetCompactEncoder` / `NetCompactDecoder`. See docs/Networking.md, "Typed
gameplay messages". Tests: `NetMessagesTests` (round trip, 48 KB chunked under loss, version
mismatch, rate limit, 100k-frame fuzz).
Since item 1 (dedicated server): game modules register handlers with `GameModule.netMessages`
(ABI 1.6), used by `GameRunner --server`, exported servers and GameRunner clients.
~~Editor network play doesn't set up message handlers for a module~~ Done: `net.start` makes
`NetServerMessages` / `NetClientMessages` with the loaded module's version and handlers, and the
gameplay services (GameplayNet.swift). Not done: no Visual Script nodes; no
auto-registration scan (one line per type); one reliable channel, so a large chunked message
holds up later ones and throughput is about one 1000-byte frame per update; no unreliable typed
messages or payload compression; the protocol version is a single number the game must bump (no
schema hash); the compact encoding needs `init(from:)` to read in `encode(to:)` order (types
that don't set `netEncoding = .keyed`); typed-message counts aren't in `net.stats` or the overlay;
~~no playtest coverage~~ playtests drive editor network play with `tool` steps
(`EditorNetPlayTests.aPlaytestDrivesNetworkPlayWithToolSteps`); none is committed to a project yet.
### Network transports: Windows, Web, IPv6 (ACRO_NEEDS item 4)

Not a content builder (no asset, importer, MCP tools or editor tab: transports are engine code
chosen in the server's and client's code), so the builder rule doesn't apply. `UDPTransport` over
BSD sockets or Winsock with IPv6 / dual-stack, `WebSocketServerTransport` (ws://, wss:// through a
run-time-loaded OpenSSL), `WebSocketClientTransport` (the browser's WebSocket in WebAssembly, a native
TCP / TLS client elsewhere), `MultiTransport` for one NetServer over several transports; the `NetZone`
tool and `Checks/WebNetClient` check them end to end. See docs/Networking.md, "Transports".

Verified: macOS (unit tests, `NetZone check`, the browser check with Playwright Chromium over ws:// on
`[::1]` and wss:// with a self-signed certificate), Linux in Docker (Ubuntu noble, Swift 6.4:
`NetZone check` and a wss:// + UDP pair with the image's libssl3). Gaps:
- **Windows is compile-guarded, not run here**: the Winsock paths (`NetSocket.swift`, `LoadLibrary`
  for OpenSSL) were written blind and are first compiled and run by Windows CI's `NetZone check`
  step on the next push / PR. The Swift Testing suite (`NetTransportTests`) doesn't run on Windows
  CI (no test step there); the Windows sockaddr layout is unit-tested on macOS. wss:// on a Windows
  server needs OpenSSL's DLLs (libssl-3-x64.dll) on PATH; untested.
- The ACRO_NEEDS "done when" with a Windows client is not shown: `NetZone client udp://<server>:7777`
  on a Windows PC against a NetZone server with a browser connected would show it.
- ~~WebSocket is TCP: head-of-line blocking under loss; no WebTransport~~ Done: WebTransport
  (`WebTransportServerTransport`, `WebTransportClientTransport`, `--wt-port`; see the WebTransport
  section below and docs/Networking.md "WebTransport"). WebSocket stays the default and the fallback.
- ~~Games don't get it for free yet~~ Fixed: dedicated servers (`GameRunner --server`, exported
  servers, the Docker image) take WebSocket clients on `--ws-port` (7778 by default; `--cert` / `--key`
  for wss://) next to UDP in one world, `/healthz` counts clients per transport; exported players and
  web builds join with `--connect` / `?server=` / `runtime.network.serverURL` (`NetPlayerGame`), and
  `GameRunner --connect` takes `ws://` / `wss://`. Checked with `Checks/WebNetClient/game-check.mjs`
  (SampleGame: the Web export in Chromium and a native UDP bot see each other walk). GameRunner's
  networked runs are still POSIX-only.
- ~~No keep-alive pings; the server never closes a connection when NetServer drops its client~~ Fixed:
  `NetTransport.closePeer` with `NetCloseReason` codes (kick 4001, timeout 4000, version mismatch 4002,
  shutdown 1001, goodbye 1000), the closing handshake with a 2 s limit, `closeAll` + `drain` on shutdown,
  pings both ways every 15 s with a 45 s idle timeout (data-based on the browser). Tests in
  `NetTransportTests` and `DedicatedServerTests`.
- No permessage-deflate, no text messages.
- New: the web client can't send pings (browsers don't expose them), so a half-open connection on the
  browser side is only found by its data idle timeout (45 s) or NetClient's own 5 s timeout.
- ~~A denied client (`serverFull`) isn't closed from the server's side~~ Fixed with the encryption
  work: the server sends the denial, then a close frame (1013) (`droppedClientsGetACloseFrame`).
- New: the stock web client (`NetPlayerGame`) is an avatar viewer: no camera follow, no client-side
  prediction, no reconnect, no in-game server picker or lobby; the project setting isn't in the
  editor's Settings window yet (Project.json or MCP `settings.setProject`).
- A native wss client verifies against OpenSSL's default trust store, which on macOS (Homebrew) may
  differ from the system keychain.
- Safari / Firefox weren't run against the WebSocket server (Chromium only); the WebNetClient wasm
  builds release only (the debug link needs Foundation.Bundle, the known WebInputSmoke issue).

### Encrypted, authenticated connections (ACRO_NEEDS item 3)

Not a content builder (engine code: no asset, importer, MCP tool or editor tab), so the builder
rule doesn't apply. EngineNet: `NetConnectToken`, `NetConnectTokenIssuer`, `NetConnectTokenValidator`,
`NetKey`, `NetServerSecurity` / `NetClientSecurity` (`.insecureDevelopment` for local work),
`NetSecurityStats`, `NetServer.handshakeRateLimit` / `connectToken(of:)`; NetZoneKit:
`NetDecoderFuzzer`; `NetZone fuzz`, `Scripts/net-fuzz.sh`. Cryptography from swift-crypto. See
docs/Networking.md, "Encrypted, authenticated connections" and "Fuzzing".

Verified: macOS (`NetSecurityTests`, the existing net suites, `NetZone check` with tokens over UDP and
WebSocket, two 30-minute release fuzz runs), Linux arm64 in Docker (`swift:6.4-noble`: builds with BoringSSL, `NetZone check`, 300k-packet fuzz), Chromium (the WebNetClient wasm over wss:// with a token from `NetZone token`; WebPlayer 31.5 MB stripped, within budget). Gaps:
- **No login service yet** (item 15): tokens come from `NetConnectTokenIssuer` in tests and
  `NetZone`'s `--token-key` shortcut, where the client holds the servers' key, which a real client
  must never do. Key distribution and rotation (several valid keys at once) aren't built: one
  `NetKey` per validator.
- **Tokens are opt-in on dedicated servers**: `DedicatedServer` (GameRunner `--server`, exported
  servers) requires them only when a key is configured (`ACRO_TOKEN_KEY` / `--token-key`); without one
  it runs insecure with a `server.insecure` warning (no login service yet). Clients take `--token` /
  `ACRO_CONNECT_TOKEN` / `?token=`. The demo scenes and editor network play stay `.insecureDevelopment`
  (in-process loopback).
- **Windows not compiled here**: swift-crypto supports Windows (BoringSSL), but the first build is
  Windows CI after push; it adds a BoringSSL compile (C, a few minutes cold) to Linux, Windows and
  wasm builds and to their caches. The repo keeps no Package.resolved, so swift-crypto floats within
  3.0..<6.0 (5.2.0 today).
- **No packet encryption in WebAssembly**: swift-crypto builds for wasm but its resource bundles'
  accessors import Foundation, which relinks ICU (WebPlayer 73.4 MB stripped instead of ~30), so wasm
  builds leave it out; browsers reach secure servers only over wss:// (TLS + token) and can't issue or
  validate tokens. A WebCrypto-backed path (async) or an upstream swift-crypto change (no resources
  on WASI) would lift that.
- Token checks use the server's wall clock (unix seconds): servers need NTP; expiry is checked
  only at connect (a connected client stays after its token expires, as in netcode.io).
- One connection per token client id per server, but not across servers (no shared state), and a
  token can be used again until it expires (a stolen token connects until then; tokens are short
  lived, 45 s by default, and sent only over HTTPS).
- Rate limiting is per `PeerID` (IP and port for UDP, per connection for WebSocket), not per IP or
  subnet, and there is no global cap on token decryptions per second (each is one ChaCha20-Poly1305
  over 640 bytes); the transports' own tables (the UDP address table, WebSocket connections) are
  still unbounded / capped separately.
- No re-keying: a session's 64-bit sequence never wraps in practice, but very long sessions use one
  key. The 256-packet replay window drops packets reordered by more than that.
- Fuzzing covers the packet decoders through live endpoints and the token decoder; it is
  mutation-based (no coverage guidance like libFuzzer), and the snapshot decoder is reached only
  through insecure pairs (packets behind the encryption can't be reached by mutation).
- The encrypted-transport alternatives in the research notes (QUIC / MsQuic, DTLS) aren't built for
  native clients (they use the token protocol over UDP); browsers use WebSocket over TLS or, with
  `--wt-port`, WebTransport (see below).

### WebTransport for browsers (unreliable datagrams over HTTP/3)

Not a content builder (engine code: no asset, importer, MCP tool or editor tab), so the builder rule
doesn't apply. `WebTransportServerTransport` (sessions on a UDP port, each a peer, NetConnection packets
as QUIC DATAGRAM frames, `isChannelSecure` true so token rules match wss://, `closePeer` as a
WT_CLOSE_SESSION capsule), `WebTransportClientTransport` (the browser's WebTransport through
JavaScriptKit with a WebSocket fallback; natively over ngtcp2), `NetServerAddress` `https://` URLs
(`#sha256=` certificate hashes, `,wss://` fallbacks), `DedicatedServer` `--wt-port`. QUIC is ngtcp2 1.x
with its OpenSSL 3.5+ or GnuTLS helper, `dlopen`ed by `Sources/CQuic`; HTTP/3, QPACK and the
WebTransport session layer are ours (`WebTransportProtocol.swift`). Why ngtcp2: docs/Networking.md
"WebTransport". Verified: macOS (`WebTransportTests`, `DedicatedServerTests`, `game-check.mjs` with
`TRANSPORT=webtransport` in Playwright's Chromium: browser over WebTransport by certificate hash and a
native UDP bot in one SampleGame scene, a second tab through a 20%-loss UDP relay, a Safari-like tab
falling back to wss://, the 1001 close), Linux in Docker (EngineNet builds; the C layer's handshake,
stream, datagrams and close run against Debian 13's packaged ngtcp2 1.11 + GnuTLS). Gaps:
- **Linux packaging**: Debian 13 (`libngtcp2-crypto-gnutls8`) works; Ubuntu 24.04 ships ngtcp2 0.12
  (pre-1.0 ABI, refused) and OpenSSL 3.0 (no QUIC API), so the Docker server image (Ubuntu noble) needs
  ngtcp2 1.x built from source with GnuTLS; the export's Dockerfile, run.sh and README don't install it
  or expose a UDP port for WebTransport yet. A Linux server wasn't run against Chromium (only the C
  harness, natively on Linux).
- **Windows**: CQuic compiles for it (`LoadLibrary`, `ngtcp2_crypto_ossl.dll`), but nothing was run
  there; DedicatedServer is POSIX-only anyway.
- **Browsers**: only Chromium was run. Firefox (has WebTransport since 114) wasn't; Safari falls back to
  WebSocket (checked by deleting `WebTransport` in Chromium, not in Safari). Chromium speaks
  draft-02 (`ENABLE_WEBTRANSPORT`, `sec-webtransport-http3-draft: draft02`); newer drafts' settings
  (`WT_MAX_SESSIONS`, flow-control capsules) aren't announced, so a browser that drops draft-02 would
  fail the session and fall back to WebSocket.
- **Packet sizes**: QUIC packets are 1452 bytes from the start (no MTU ramp-up) so 1200-byte game
  packets fit a datagram; paths with an MTU under ~1500 drop the larger packets. Chromium lets a page
  send datagrams of only ~1024 bytes at first (`maxDatagramSize`): a client reliable message near the
  1000-byte cap would be dropped until its MTU discovery raises that.
- **Sessions**: one per QUIC connection, datagrams only (no WebTransport streams), connections routed by
  address (no connection migration: `disable_active_migration`, a NAT rebinding drops the session), no
  Retry / address-validation tokens (QUIC's 3x anti-amplification limit only), `Origin` not checked
  (the connect token is the access control), the server's QUIC timers run only when the transport is
  polled (once per tick, 20 Hz).
- The native client doesn't check `#sha256=` hashes (only `verifyCertificate` on / off) and doesn't fall
  back at run time (only when ngtcp2 is missing); the browser falls back when the session fails to open.
- The browser client's idle check is on data (45 s), like the WebSocket one; QUIC's own idle timeout is 30 s.
- The web page's `?server=` needs the `#` URL-encoded (`%23`); `game-check.mjs` didn't run with connect
  tokens in the browser (`DedicatedServerTests` covers tokens over WebTransport natively).

### Stats, attributes and modifiers (`Attributes`, ACRO_NEEDS item 7)

Stat definitions are a stat table: a `.table` with a number column `base` and a text column
`formula` (plus optional `min`, `max`, `category`, `display`, `visibility`), so the Data Table tab
and `table.*` tools edit it and its warnings (formula syntax with position, unknown stats, cycles,
min above max) show at import, in the tab and in tool results. EngineScene (Gameplay/):
`Attributes` (owner-only replication audience), `VisibleStats` (everyone), `StatDefinition`,
`StatSheet` (dependency order, cycle breaking), `StatFormula` (safe expression language),
`StatModifier` (add / percent / multiply / override with priority, by source), `ResourcePool` and
`ResourceRegen` (per second or ticks, in / out of combat, decay toward a value, delay after a
spend, percent of max), `StatBreakdown`; world API `addModifier(s)`, `removeModifiers(source:)`,
`setBaseStat`, `modifyAttributes`, `spend`, `gain`, `stat`, `statBreakdown`,
`attributeWarnings`, `updateAttributes`; `ReplicationAudience` / `ReplicationScoped` and
`Replicated.audience(ofComponent:)` mark owner-only components for interest management. `Health`
follows `healthMaxStat` and `resistanceStats`. EngineAssets: `DataTable.isStatTable`,
`statDefinitions`, `statTableIssues`, `starterStatTable`, `AssetDatabase.statSheet(path:)`,
`World.useStatTables(from:)`. Engine: the "attributes" system in `addGameplay`. Tools
`attributes.get`, `attributes.set`, `attributes.addModifier`, `attributes.removeModifiers`,
`attributes.spend`, `attributes.gain`, `attributes.newTable`. See docs/Gameplay.md. Tests:
`AttributesTests` (formulas, cycles, modifier order, pools, Health, stat tables, a lossy in-process
server and client agreeing after equip, buff and unequip), `AttributeToolsTests`.
Not done: no asset browser "New Stat Table" entry (use `attributes.newTable`, or New Data Table
and add `base` and `formula` columns); no dedicated stat sheet editor or live formula preview in
the Data Table tab (formulas are text cells, checked on save); pools are defined per entity on the
component (no pool templates in a table, no class / race presets); modifiers themselves have no
duration or stacking rules (timed, stacking buffs are auras, item 8, which add and remove their
modifiers; equip is "add a source's modifiers" until items, item 10); ~~`Attributes.inCombat` is set by game code (combat state is item 9)~~ done in item 9: the "targeting" system sets it from the combat state (`targeting.drivesAttributes`); ~~interest
management doesn't exist yet, so owner-only `Attributes` still go to every client (the marker is
there for item 2)~~ done in item 2: `Attributes` go only to the entity's owner (`NetServer.players` /
`owners`; an NPC's go to nobody), others get `VisibleStats`; both components use the keyed binary coder (620 bytes for a hero with nine
stats, two modifiers and one pool) and `Attributes` is resent whole whenever anything in it changes, so a
regenerating pool resends it every snapshot (no per-field deltas, quantization or regen
prediction on clients); clients without the stat table can't break values down (tooltips show the
server's value only); no Visual Script nodes or UI widget bindings for stats and pools yet; no
inspector editor for the `base` / `resistanceStats` dictionaries beyond existing keys (scene files
and `attributes.set` can add them); stat values are `Float`; no playtest covers it (agents use
the `attributes.*` tools while playing).

### Interest management (`NetServer.relevance`, ACRO_NEEDS item 2)

Engine code, not a content builder (no asset, importer or editor tab: relevance is configured
in the server's code, `Replicated` fields in the inspector or scene files, and dedicated-server
flags). EngineNet: `NetRelevanceSettings` (grid cell, radius, hysteresis, distance bands,
enter-notification delay), `NetServer.relevance` / `players` / `owners` / `viewpoints` /
`relevantTo` / `isVisible`, `addRelevanceObserver`, `isRelevant`, `clientsRelevant(to:)`,
`owner(of:)`, `relevanceStats(for:)`, `relevantEntities(of:)`; `Replicated.relevanceRadius` /
`alwaysRelevant`; owner-only components by `ReplicationScoped` `.owner`;
`NetServerMessages.send(_:toClientsRelevantTo:)` / `send(_:relevant:_:)`; a compact `Health`
encoding. MCP: `net.relevance {client, viewpoint?, limit?}`, `net.start {relevanceRadius,
bandwidth}`, `net.stats` (relevant entities, budget drops, bytes per second by component).
Dedicated server: `--relevance <m>`, `--relevance-cell <m>`. Benchmark: `NetZone relevance`
(`NetRelevanceBenchmark`). See docs/Networking.md "Interest management". Tests:
`NetRelevanceTests`, `EditorNetPlayTests.relevanceToolShowsWhatAClientGets`.
Measured: 300 clients and 2,000 NPCs in one process: 46.4 kbit/s mean, 52.2 max per client (worst 1 s window 58.2) under a 6,000 B/s budget, no owner-only leak.
Not done: distance only (no line of sight, frustum or team visibility); a 2D grid rebuilt every
snapshot; per-client snapshot work runs on the job system since item 6 (29 ms per tick on 2 threads,
15 ms on 10, for 300 clients and 2,000 NPCs; 64 ms on one core before), but the capture is serial;
who gets what is per component (`Replicated.fields`, Roadmap 4B, sends only some fields, but to every client that gets the component); distance bands are global (no per-entity rate);
clients with a copy of the scene lose scene entities the server doesn't send them and get them
back with only their replicated components, so streamed worlds need prefabs (item 19);
~~nothing feeds `relevantTo` (groups, item 18) yet~~ Done: `NetSocialServer` (item 18) feeds it
with each client's group members on the same server; per-player phasing (`world.isVisible`) is applied, but
asked per client for every phased entity each snapshot (no caching by quest-record revision), and
without `relevance` typed events about a phased entity still go to everyone; events about an
entity a client doesn't have yet are skipped until the catch-up (`enterNotificationDelay` after
its ack), so a combat log line in that window is lost to it; loot, vendor and quest servers (items 11, 12)
send only to the clients concerned already (windows to the requester, roll events to the group,
quest offers to their target), so nothing there needed scoping; the editor's network play has no players, so its clients see from
the scene camera (or `net.relevance {viewpoint}`); no playtest covers it.

### Network debugger (Roadmap 4B)

Engine code and editor tooling, not a content builder (no asset or importer: what replicates is
the Replicated component, edited in the inspector or scene files). EngineNet: bandwidth per entity
(`NetServer.entityBandwidth(for:limit:)`, `NetEntityBandwidth`, `NetRelevanceStats.topEntities`,
`NetStatsReport.topEntities` and its "top" overlay line, `NetRelevantEntity.bytesPerSecond`);
replicated fields (`Replicated.fields`, `fields(of:)`, `replicates(_:)`, `set(_:replicated:fields:)`;
partial components on the wire behind `NetComponentCoder.partialMarker`, merged into the client's
value); desync replay (`NetDesyncRecorder`, `NetServer.desyncRecorder`, `NetClient.desyncRecorder`,
`NetDesyncFrame`, `NetDesyncReport.compare(server:client:lagFrames:names:)`). Editor: the Network
panel (NetworkDebuggerPanel.swift, tabbed after Memory: per-client RTT, loss, down kbit/s,
relevant entities, budget drops, last snapshot; bytes by component and by entity for the client
picked; Record Desync, Compare and the divergence's timeline; Play with 2 Clients when idle), the
Inspector's Replication section (InspectorReplicationSection.swift: a Replicated toggle, a box per
component, Fields to pick fields, notes for owner-only and missing components). MCP:
`net.bandwidth {client, limit}`, `net.desync.start {client, frames}`, `net.desync.stop`,
`net.desync.report {lagFrames}`, `net.replicate {entity, component, replicated, fields, priority}`;
`net.stats` and `net.relevance` carry the per-entity numbers. See docs/Networking.md "Network
debugger". Tests: `NetworkingTests.replicatedFieldsSendOnlyTheListedFields`,
`desyncReplayFindsTheFirstDivergingFrame`, `desyncReplayToleratesValuesHeldByTheBudget`,
`NetRelevanceTests.bandwidthByEntityFindsTheBusiestEntities`; editor `EditorNetPlayTests`
(`bandwidthAndDesyncTools`, `replicateToolMarksComponentsAndFieldsInTheSceneFile`,
`inspectorReplicationSectionAndNetworkPanel`).
Measured: a three-field component sent with one field is 9 bytes instead of 60; 12 movers under
10% loss and jitter compare in sync over 100+ frames, and a client-side change is found within a
few ticks, alone and named.
Not done: no Swift attribute or macro for marking replicated fields in code (set `Replicated.fields`
or `Replicated(components:fields:)`); fields are top-level only and go together (no per-field
deltas); the panel has no graphs over time (tables refreshed four times a second) and no per-entity
view of what a client receives beyond `net.relevance`; desync replay compares replicated components
only (not client-side simulation), skips predicted components, records one client at a time in the
editor, keeps whole frames in memory (1,800 by default), and has no dedicated-server endpoint; the
per-entity numbers are pre-compression estimates; no demo scene and no playtest covers it.

### Server-scale simulation (ACRO_NEEDS item 6)

Engine code, no builder. EngineNet: `NetServer.jobs` (snapshots built on the job system,
sent in client order), `NetServer.lastTimings` (`NetServerTimings`), `ServerProfiler`
(`ServerProfileReport`, `ServerProfileSummary`). EngineScene: `World.unitGrid` / `unitsNear`
(`UnitGrid`), `World.behaviorLOD` (`BehaviorLODSettings`, `BehaviorLODStats`, `PlayerProximity`),
`World.animationPoses` (`AnimationPosePolicy`), `World.allowsHitStop`, `World.systemTimer`
(`WorldSystemTimer`), `World.asStageRun`; `EntityID._rawHashValue(seed:)`. Engine: `ZoneBenchmark`,
`GameRunner --zone-benchmark`; `DedicatedServer.profiler`, `/healthz` `profile`, `GET /profile`.
MCP: `server.profile {reset?}` (editor network play). See docs/Server.md "Profiling" and "Zone
scale", docs/Networking.md "On the job system", docs/Gameplay.md "At server scale". Tests:
`ServerScaleTests`, `EditorNetPlayTests.serverProfileToolReportsSystemsAndPhases`.
Measured: see docs/Server.md "Zone scale" (150 players, 800 mobs, ~140 in combat: about 11 ms per
tick on 2 threads, under 15 ms pinned to 2 CPUs in a Linux container; the 300 / 2,000 relevance run
29 ms on 2 threads, 64 ms before).

Gaps:
- The state capture's compare-and-encode runs on the job system since 7A (see "Staged system
  scheduler"); its gather and merge are still serial. The gameplay systems still run one after
  another: none of them can declare access yet (see the 7A gaps); behavior trees and the mobs
  system lead.
- Per-pair replication cost is lower but still dictionary-based (`[EntityID: …]` per client:
  views, baselines, versions, priorities); a dense-index rewrite of `NetVersionedState` and the
  client state would cut the encode phase further. Two threads gain 1.5×, not 2× (the main
  thread waits for the slowest batch; hub clients cost most).
- `NetAbilityServer.update` encodes the combat log once per distinct set of relevant lines:
  15-20 ms in a tick where 100 casts land at once (the benchmark's synchronized novas); a
  per-line encoding cache would fix it. Instant casts' events now go at `update()` instead of
  with each request.
- The unit grid is 2D and rebuilt per stage run (not incremental); units moved or spawned during
  a stage are found from the next one (queries reach 2 m further to cover movement).
- Behavior tree LOD only helps where mobs are far from players: in the benchmark's 800 m zone
  only ~5% sleep and it saves little; on a 2 km map 19% sleep and 17% run at 2 Hz, and the
  behavior tree system costs 15% less (2.3 vs 2.7 ms): most of its cost is per-frame steering and
  crowd avoidance of awake mobs, not the trees. Sleeping mobs don't move at all (no "simulate in
  bulk" catch-up).
- Animation LOD poses only animators with `Hitbox` / `Hurtbox` targets; there is no marker for
  other gameplay that reads bones (attachments, IK targets). No physics LOD: every character
  controller steps every fixed step (1.4 ms for 950 in the benchmark).
- Navigation: path replans are time-sliced (`pathRequestsPerFrame`, 48), but the benchmark's
  flat navmesh needs ~7 queries per tick (0.06 ms), so batching and caching paths weren't
  needed and aren't done; a dense dungeon may differ.
- The benchmark's bots run in the server's process (and CPU quota in the container); a run with
  150 separate client machines over real sockets hasn't been done. Its ~140 mobs in combat are
  more than the done-when's 100 (`--map 2000` gives ~100).
- `NetRelevanceBenchmark` ids are seeded now; with random ids, runs differed by a few tenths of
  a kbit/s (ties sorted differently), which is still true of real servers.

### Staged system scheduler and parallel capture (Roadmap 7A)

Engine code, no builder. EngineScene: `SystemAccess`, `SystemResource` (`.component(T.self)`,
`.named("…")`, `.hierarchy`), `World.addSystem(_:stage:access:before:after:_:)`, `World.jobs`,
`World.parallelSystems`, `World.systemLevels(in:)`, `World.systemAccess(named:)`
(Jobs/SystemAccess.swift, Jobs/SystemLane.swift, Scene/World+Systems.swift). EngineNet: the
capture in `NetServer.sendSnapshot` (Replication.swift). EnginePhysics: `PhysicsWorld2D`'s pair
search. MCP (editor): `profiler.systems`. Docs: Engine.docc "Entities, components, and systems"
("Run systems in parallel"). Tests: `JobSystemDeterminismTests.scheduler7A*` (levels, the same
state for 1, 2, 4 and 7 threads and with the scheduler off, two systems actually overlapping,
deferred structural changes), `ServerScaleTests.scheduler7ACaptureIsTheSameForAnyThreadCount`,
`ProfilerToolsTests.scheduler7ASystemsToolShowsLevelsAndAccess`; `ParallelIslandsTests`
covers the 2D pairs.

- **Levels:** a stage's systems are put in levels: a declared system goes in the first level after
  every earlier system it conflicts with (one writes what the other reads or writes); an
  undeclared system is a level of its own that nothing moves across. A level of several runs as one
  `parallelFor` on `World.jobs`, each system on one thread, so conflicting systems keep their
  order and the result is the same for any thread count. Levels are cached per stage until a
  system is added or removed.
- **Lanes:** each system of a parallel level runs in a `SystemLane` (found through a thread-local
  slot): its query depth, and its structural changes (`despawn`, `remove`, adding a new
  component, `afterQueries`), applied after the level in registration order. Stores of declared
  components are created before the level. `spawn`, `setParent`, a new `EntityID`
  (`ensureID` / `setEntityID`) and building the unit grid there stop the program: systems that do
  those stay undeclared. A level of one runs as before (changes at once). `world.isIterating` is
  true in a lane.
- **Declared:** `builtin.spin` (Spin → Transform), `builtin.lightFlicker` (LightFlicker, PointLight,
  SpotLight), `timeOfDay` (TimeOfDay), and `spriteAnimation` without an `onEvent` handler.
- **Capture:** gather on the main thread (ids given in entity order, each replicated component
  name's store looked up once per capture instead of a string search per component), compare
  and encode each entity on the job system (batches of 16) through a read-only id snapshot
  (`EntityIDTable`), merge in entity order. A value pointing at an entity without an id is encoded
  again on the main thread, which gives the id, so ids and bytes don't depend on the thread count.
- **Broadphase:** the 3D pair search was already on the job system; `PhysicsWorld2D` now does the
  same (tree queries in parallel, pairs sorted). Tree updates (`refreshProxy`) stay serial: they
  mutate the tree in body order, and cost little.

Measured: `GameRunner --zone-benchmark --seconds 10 --warmup 5` (150 players, 800 mobs; M-series
MacBook Air, load ~3.5, baseline and 7A builds run one after the other):

| Threads | Tick mean before → after | capture | simulation | encode |
|---|---|---|---|---|
| 1 | 11.62 → 11.26 ms | 2.04 → 1.82 ms | 4.28 → 4.15 ms | 3.81 → 3.82 ms |
| 2 | 9.97 → 9.79 ms | 2.02 → 1.77 ms | 4.13 → 4.15 ms | 2.42 → 2.43 ms |
| 4 | 9.07 → 8.47 ms | 1.98 → 1.40 ms | 4.29 → 4.27 ms | 1.45 → 1.45 ms |

The simulation doesn't change: no system the zone server runs is declared (see the gaps).

Gaps:
- **The zone server's big systems stay serial.** Behavior trees (with perception and brains) and
  the mobs system can't declare access as they are: the mobs system spawns (spawners), gives ids,
  builds the unit grid, and writes the targeting, abilities and mob state objects, Health, Threat
  and Transform; behavior tree leaves move entities, cast abilities, add threat and set
  `mobs.drivenAt`, and game code registers leaves of its own. They also conflict with each other
  (Transform, targeting), so declaring both wouldn't run them at once. Their gain needs data
  parallelism inside them (per-mob work on the job system with ordered writes), not the scheduler.
  The other gameplay systems (attributes, abilities, targeting, items, loot, quests, map,
  interaction, weapons, combat) write state objects shared through static attachment tables and
  event logs; each would need an audit and named resources.
- Game module systems (`GameModule.system`) can't declare access: `GameSystem` is part of the
  module ABI; adding `access` needs an ABI minor version.
- Declarations aren't checked beyond the preconditions above: a system that reads or writes a
  component it didn't list races silently. A debug mode that checks `get` / `modify` / queries
  against the lane's access would catch that.
- The capture's gather (reading `any Component` values from the stores) and merge (cache and
  relevance arrays) are serial and now dominate it (it drops only from 2.0 to 1.4 ms on 4 threads).
- ~~No fixed-step deterministic mode yet~~ Done in 10C: `World.enterDeterministicMode` / `advanceTick()` ("Rollback netcode" below).

### Dedicated server (`DedicatedServer`, `game.buildServer`, ACRO_NEEDS item 1)

Not a content builder (no asset or editor tab: a server is an export of the game). Code and tools:
`GraphicsBackend.null` (`NullRenderDevice`, `HeadlessWindow`), `ENGINE_HEADLESS=1` builds without
Vulkan / GLFW / X11, `DedicatedServer` + `DedicatedServerOptions` (fixed tick, default 20 Hz;
`GET /healthz`; JSON logs; graceful SIGTERM / SIGINT shutdown; save slot; avatars; the module's
typed messages through `GameModule.netMessages`, ABI 1.6), `GameServer.main` (the exported
server), `GameRunner --server` with the same flags and `--connect … --headless --bot` test
clients. MCP `game.buildServer` and `Editor --build-server` export it for Linux x86_64 / arm64
(Docker) or macOS with a Dockerfile, `--image` / `image` builds the image; warnings for scenes
with nothing `Replicated`, scenes without colliders and projects without game code. See
docs/Server.md. Tests: `DedicatedServerTests` (module-registered request handled by the server,
version mismatch, avatars moved by input and despawned, graceful shutdown, real-time tick rate and
health over TCP, option parsing and JSON lines, the server export's package and Dockerfile, a game
on the null backend). Measured: the arm64 image (318 MB) in Docker with no GPU, 2 bot clients from the Mac connecting, walking,
disconnecting and reconnecting (4 sessions), then a 10-minute idle soak: CPU 0.9% mean of one core,
memory flat (container 6-7 MiB, RSS 34.2 MB), 20.0 ticks/s, 0 overruns, healthy, graceful stop
exit 0.
Since the WebSocket follow-up: `--ws-port` (7778 by default, `--no-ws`), `--cert` / `--key` (wss://),
`--ws-ping`; `/healthz` `clientsByTransport`; the Dockerfile exposes 7778/tcp; WebSocket clients get
a close frame when dropped or on shutdown; web builds and exported players join with `--connect` /
`?server=` / `runtime.network.serverURL`.
Not done: the 24-hour run on a real $20 VPS (commands in docs/Server.md); Windows servers (the
transports are on Winsock, the server loop is POSIX-only); the Docker image's
WebSocket port wasn't run in Docker for this change (the Dockerfile's EXPOSE and the README are unit-checked); scene switching on a running server;
textures are still cooked into the server pack (as imported, never loaded); no Prometheus metrics,
no TLS or auth on the health endpoint; avatars are a stock cube character (GameRunner clients
don't predict them); editor network play doesn't use `DedicatedServer` (~~or the module's message
handlers~~ it does use them now, and the gameplay services); no Acro playtest covers the dedicated
server (playtest `tool` steps drive editor network play only); the amd64 image was
only checked under emulation on the Mac (built, ran the same client test, healthy), not natively.
### Lobbies, NAT punch-through and relays (`Lobby`, `GameRunner rendezvous`, Roadmap 8B)

Not a content builder: lobbies are runtime state. Code (docs/Networking.md "Lobbies, NAT
punch-through and relays"): `Lobby` over a `LobbyBackend` (`NetLobbyBackend` to the rendezvous
server's `LobbyServer`, `SteamLobbyBackend` over Steam's matchmaking with `FakeSteamMatchmaking`
for tests, `LoopbackLobbyService` in one process): join codes, members and ready states, member
data, host settings, chat, the match start, kick, public lists, host migration with the session
data handed over. `PunchTransport` (a `NetTransport`: UDP hole punching through the
`RendezvousServer`, the relay when punching fails) and `RendezvousHost` / `GameRunner rendezvous`
(the server as a process with `/healthz`, docs/Server.md "Rendezvous and relay server").

**Visual Script**: Create Lobby, Join Lobby, Leave Lobby, Set Ready, Send Lobby Chat, Set Member Data,
Set Lobby Setting, Set Session Data, Start Match, Lobby State, Lobby Value; events On Lobby Entered,
On Lobby Member Joined / Left, On Lobby Ready Changed, On Lobby Chat, On Lobby Host Changed, On
Match Started, On Lobby Left, On Lobby Failed (the game sets `world.lobby`).

**UI**: the `lobby` preset of the UI / HUD Builder (the game UI kit's look: a join-code field with
Join / Create, then the code, members with the host starred and ready marks, chat, Ready, Kick,
Start Match, Leave) and `LobbyScreen` (`GameUILayer.showLobby(lobby)`), which fills its values and
answers its events; `uiLayout.new {preset: "lobby"}` makes an editable copy.

**MCP** (editor): `lobby.start {players, names, name, maxMembers, mode, isPublic}` simulates a lobby
with local players on a loopback lobby service (player 1 creates, the others join by its code; in
play mode player 1's lobby is the game's `world.lobby`), `lobby.act {player, action, value, key,
target, seconds}` (ready, unready, chat, leave, join, create, start, kick, setting, sessionData,
memberData, list), `lobby.state`, `lobby.stop`.

Demo: `Demo --scene lobby8b` (samples): you and a bot in a lobby on the default lobby screen, ready up
and start; `LOBBY8B_MIGRATE=1` (the bot hosts, starts and leaves: you take over and restart from the
session data), `LOBBY8B_RENDEZVOUS=<host:port>` / `LOBBY8B_JOIN=<code>` (a real rendezvous server),
`LOBBY8B_AUTOSTART=1`. Tests: `Lobby8BTests`; editor `Lobby8BToolsTests`.

Not done:
- Punch-through was only run on 127.0.0.1 (no real NATs; no port prediction for symmetric NATs,
  whose pairs are relayed); one rendezvous process (no regions, no relay allocation), lobbies in its
  memory only; tokens aren't credentials (use connect tokens for the match itself).
- Steam: the lobby backend follows the SDK's flat API headers (ISteamMatchmaking v009, callback
  layouts packed 4 / 8) but hasn't run against the Steam client; Steam Networking Sockets and Steam
  Datagram Relay aren't a transport yet, and the overlay's invite dialog isn't opened (invites
  arrive, `SteamLobbyBackend.invite` sends one).
- No skill-based matchmaking or lobby browser screen for session games (`requestList` returns public
  lobbies; the lobby preset joins by code); no voice chat.
- `RendezvousHost` is macOS / Linux only (like `DedicatedServer`); the server export doesn't package it.

### Rollback netcode (`RollbackSession`, deterministic mode, Roadmap 10C)

Engine code, no builder (docs/Networking.md "Rollback netcode"). EngineScene
(Scene/World+Deterministic.swift, Scene/WorldStateHash.swift): `World.enterDeterministicMode(seed:excludeUnsafeSystems:)`,
`leaveDeterministicMode`, `advanceTick()`, `currentTick`, `world.random` (`DeterministicRandom`), `rollbackSnapshot()` /
`restore(rollback:)` (`RollbackSnapshot`), `addRollbackState(_:named:)` (`RollbackStateful`), `markRollbackSafe` /
`markRollbackUnsafe`, `rollbackReport()` (`RollbackSafety`, `RollbackSystemReport`), `emitEffect` / `onEffect` /
`onEffectCancelled` / `flushEffects` (`SimulationEffect`), `isResimulating`, `setPresentationAlpha`, `stateHash(includes:)`,
`stateHashItems` (`StateHashItem`, `StateHasher`), `Entity.handle(index:generation:)`. EnginePhysics: `PhysicsWorld` and
`PhysicsWorld2D` are `RollbackStateful` (Physics/PhysicsRollback.swift), registered by `addPhysics` / `addPhysics2D`.
EngineAssets: `VisualScriptRuntime` is too (variables, node states, timers), and the Random nodes use `world.random` in
deterministic mode. EngineNet (Rollback/): `RollbackSession<Input>`, `RollbackInput`, `PadInput`, `RollbackPlayer`,
`RollbackSettings`, `RollbackStats`, `RollbackDesyncReport`, `RollbackPhase`, `RollbackSessionInfo` / `world.rollbackSession`,
`RollbackLobby` (players and settings from an 8B lobby over `PunchTransport`). Visual Script (engine.rollback): Rollback Input,
Rollback State, Emit Effect. MCP (editor): `rollback.report`, `rollback.syncTest`. Demo: `Demo --scene rollback10c` (samples;
`ROLLBACK10C_DELAY`, `_LATENCY`, `_JITTER`, `_LOSS`, `_SYNCTEST`, `_DESYNC`, `_PORT` / `_PEER` / `_PLAYER` for UDP, `_BENCH`,
`_SECONDS`). Tests: `Rollback10CTests` (bit-identical replays with and without presentation frames between ticks, another
seed differs; snapshot / restore round trips with physics and spawned / despawned entities; the safety report and excluded
systems; effects firing once across rollbacks and cancelled when a resimulation drops them; two peers with 60 ± 30 ms,
10% loss and 5% duplicates converging, with the same final hashes on both and as an offline replay of the confirmed inputs;
a four-player mesh; an injected change on one peer reported at its tick with the entity and component; sync tests catching
a counter outside the world and a presentation system writing simulation state; two peers over UDP on 127.0.0.1; lobby
mapping), editor `Rollback10CToolsTests`.

Measured: `Demo --scene rollback10c` with `ROLLBACK10C_BENCH=1` (release build, M5 MacBook Air, load ~6-10 from
another agent's builds; the demo's world: 18 entities, 15 physics bodies; two runs):

| | release | debug |
|---|---|---|
| snapshot (components + physics) | 2.2-2.6 µs | 8 µs |
| rollback of 1 tick (restore, resimulate, snapshot, one state hash) | 0.14-0.15 ms | 2.6 ms |
| rollback of 2 ticks | 0.18-0.20 ms | 4.5 ms |
| rollback of 4 ticks | 0.26-0.29 ms | 8.3 ms |
| rollback of 8 ticks | 0.43-0.46 ms | 15.8 ms |
| state hash (`world.stateHash`, every serialized component through `Codable`) | 132-141 µs | 0.7 ms |

So a tick costs ~0.04 ms to resimulate in release and the hash (one per `hashInterval` ticks) dominates a short
rollback; even the longest rollback (`maxPrediction` 8) is under 3% of a 60 Hz frame. Playing the demo against the bot
for 14 s (50 ± 15 ms, 3% loss, delay 2): ~250 rollbacks of 1-5 ticks, 82 hashes matched, 0.06 ms for the last
rollback. In tests (`rollback10CConvergesUnderLatencyAndLoss`, debug): 60 ± 30 ms with 10% loss and 5% duplicates,
58 rollbacks over 579 ticks (max 5 ticks), no stalls, ~112 bytes per packet; 4 players with 40 ± 20 ms and 5% loss
stay in sync. Release numbers are with nothing else of the demo running (no rendering in the bench).

Gaps:
- **One platform only**: peers must run the same build on the same architecture. Simulation code that calls libm
  (`sinf`, `atan2f`, `Quat(angle:axis:)`) differs between Apple's libm, glibc and UCRT (docs/Networking.md
  "Determinism"); there is no engine-owned transcendental math or fixed-point mode, and no cross-platform CI job.
- **Not rollback state**: gameplay services that keep state outside components (abilities, weapons, inventory and
  crafting jobs, quests, targeting and threat, behavior trees and brains, perception, animation players' clocks, cloth,
  particles) aren't saved by snapshots and mostly run in `.update`; a rollback game drives its rules from components in
  `.fixedUpdate`. Per-frame movers (`builtin.spin`, path followers, field animators, camera paths) write `Transform` in
  `.update`: don't put them on simulated entities (the editor's sync test reports the new scene's spinning prop). `ragdoll` is excluded (it follows the `.lateUpdate` animated pose). Visual Script latent nodes in flight
  (Delay, Wait Until, Move To) aren't saved. Hit stop and `timeScale` only affect presentation.
- **Hashing**: the state hash encodes components through `Codable` (0.7 ms for the demo's world in a debug build);
  dictionaries with non-String keys encode in per-process order and would show false desyncs; presentation components a
  game writes per frame must be left out with `RollbackSettings.hashIncludes` (the demo leaves out `MeshRenderer`).
- **Snapshots** copy every component store and registered state: cheap for fighting-game worlds, but there is no
  per-component opt-out and no delta snapshots for big worlds.
- **Session**: no spectators, reconnection, late join or dropping a disconnected player (the session stops); input delay
  isn't negotiated or adapted to the round trip; prediction is "repeat the last input" only; corrections beyond physics
  interpolation aren't smoothed (a rolled-back fighter snaps to its corrected position).
- The lobby path (`RollbackLobby`) is unit-tested and documented but not exercised end to end through a rendezvous
  server in a test, and was only run over 127.0.0.1.

### Abilities, casting and auras (`.ability`, ACRO_NEEDS item 8)

`.ability` files (EngineScene/Gameplay/Abilities, every key optional): cost in any resource pool,
cooldown and charges, GCD categories, cast time, channels with ticks, range and min range,
targeting (self, unit, friendly unit, ground, cone, line; splash, max targets, affects),
requirements (pool or stat ranges on caster or target, behind target, has / lacks an aura,
stance, form, flags, target health), effects (damage by school through `Health` resistances,
heal, apply aura, resource, knockback, teleport, interrupt with school lockout, dispel, taunt,
summon, trigger ability; formulas over stats and pools; chance), ranks, projectiles. Auras in the
file or `.aura` files: duration, period ticks scaled by stacks, harmful / helpful, dispel type,
max stacks, refresh (duration, pandemic, add, none), per-caster or shared, stat modifiers through
`Attributes` with the aura as source (this is where item 7's modifier durations and stacking
live), crowd control (stun, root, silence, fear, slow) with diminishing returns 100/50/25/immune
per category in an 18 s window. Runtime: `World.cast` / `castFailure` / `cancelCast` /
`interruptCast`, cast bars (`castState`), pushback, movement cancelling, cooldowns, charges, GCD
categories, lockouts, projectiles, aura ticking, pets (`Pet`: follow, assist, stay; plain attacks
or an attack ability; behavior trees drive pets that have a runner), and a combat log line for
every effect (`CombatLogEntry`, `combatLogText`). Components `Caster` and `Pet`; the "abilities"
system in `addGameplay`. Networking: `CastRequest`, `CastCancelRequest`, `CastReply`,
`CastBarEvent`, `AuraEvent`, `CooldownEvent`, `CombatLogEvent`; `NetAbilityServer` (authoritative)
and `NetAbilityClient` (predicts the cast start and GCD, rolls back refusals, mirrors the rest).
Editor: the Ability tab (form + simulated preview), `ability.*` and `aura.*` tools, `ability.cast`
/ `.state` / `.log` in play mode, Visual Script nodes (Cast Ability, Cancel Cast, Interrupt Cast,
Apply / Remove Aura, Get Cast Bar, Get Cooldown, Has Aura, Get Crowd Control; On Cast Start / End,
On Aura Applied / Removed, On Combat Log). See docs/Gameplay.md. Tests: `AbilitiesTests` (format,
problems, Frost Bolt, instants / cooldowns / charges / GCD categories, pushback / movement /
interrupt lockouts, channels, aura stacking / refresh / ticks / dispel, diminishing returns,
requirements, area shapes and the other effects, pets, project files and hot reload),
`AbilityNetTests` (Frost Bolt over 150 ms latency each way: GCD and cast bar predicted at the
press, server start +183 ms, reply +366 ms, interrupt seen on the client +199 ms, a refused cast
rolled back +333 ms), `AbilityToolsTests` (examples warning-free and previewed, tools, undo, the
tab's form, play-mode tools, Visual Script node registration, an agent playtest saved and replayed).

Not done:
- ~~Targeting and threat are item 9~~ Done in item 9 (see "Targeting, threat and combat state"
  below): a pet assists against its owner's selected target (`Target.current`) while the owner is
  in combat (the last unit cast at stays the fallback); taunt raises the taunter to the top of the
  NPC's threat table and fixates it; casts check line of sight (physics raycast) at the start and
  the end; any hostile ability effect, damage or heal enters combat and sets `Attributes.inCombat`.
- No hit, crit, miss, dodge, parry or partial-resist rolls, no absorb shields, no haste (cast time
  and GCD don't scale with stats), no spell queue window (a press just before the GCD ends is
  refused, not queued), and no casting of off-GCD instants while casting (`alreadyCasting`).
- Movement isn't driven: crowd control and slows don't touch `CharacterController`; movement code
  multiplies by `World.movementMultiplier(of:)`. Knockbacks and teleports set the `Transform`
  directly (no physics impulse or arc, no collision or ground check, can pass through walls).
  Areas, cones and lines are flat (XZ; height ignored). Projectiles are homing points (no world
  collision, can't miss); a projectile's prefab is just moved along.
- Pets without a `BehaviorTreeRunner` walk straight to their goal (no pathfinding, no avoidance);
  there is no pet command UI or pet bar (set `Pet.settings.mode`), and a summon's prefab gets
  `Health` / team / `Pet` added if it lacks them.
- The format has no animation, VFX or sound hooks (cast animation, impact effect), no icons
  shown anywhere yet (the HUD kit is item 27), and no cast-time or GCD categories beyond names.
- Diminishing returns apply to players (`Caster.player`) unless `diminishingReturnsOnAll`; there
  are only the five categories, and slows are diminished too (WoW doesn't).
- Networking: ~~every event goes to every client (interest filtering is item 2)~~ done in item 2:
  cast bars and aura events go to the clients the unit is relevant to, combat log lines to those
  relevant to their source or target, and a client that gets a unit later is caught up on its
  auras and cast (a line logged in the ~0.3 s before that is lost to it); combat log lines
  carry their strings (ability keys, names) each time, about 40–70 bytes a line; other players'
  aura stat changes reach clients only through `VisibleStats` (`Attributes` is owner-only). The
  client predicts the cast start and GCD only: an instant's cooldown arrives with the server's
  `CooldownEvent` a round trip later, so a second press inside that window is predicted and then
  rolled back. The client's cast bar starts half a round trip before the server's and isn't
  re-timed; range is checked against the server's positions with no lag compensation. Clients
  need the same ability files (they read them to check and predict). ~~No game-module or
  `GameRunner --server` hook creates `NetAbilityServer`~~ Done: every host makes it in a
  `NetGameplayServer` / `NetGameplayClient` (GameplayNet.swift; the stock clients don't check casts
  locally, `checksCastsLocally`).
- The Ability tab's form doesn't edit ranks, pet settings or `breakOnDamage` (use `ability.edit`
  / the JSON), has no icon or prefab picker, and its preview is a simulated log, not a 3D view.
- The agent playtest is made by a test (`AbilityToolsTests.agentPlaytestCastsFrostBoltThroughAVisualScript`:
  a visual script casts Frost Bolt on an input action; the playtest presses it, asserts the
  damage and the slowed `moveSpeed`, saves and replays) rather than committed to SampleGame, which
  has no casters. Playtests record `ability.cast` only with `client` in network play (a `tool`
  step); otherwise a recorded playtest drives abilities through input actions and visual scripts.

### Targeting, threat and combat state (ACRO_NEEDS item 9)

EngineScene/Gameplay/Targeting: the `Target` component (current and focus target, replicated)
with `setTarget` validation (a unit within 100 m), target of target, tab-targeting (attackable,
living units in line of sight within 40 m and a 120° cone in front of the camera, scored distance ×
(1 + angle / half cone); presses walk the candidates without repeats until each had a turn), line
of sight (`targeting.lineOfSight`; Engine sets a physics raycast that only non-unit bodies block;
casts check it at start and finish, `lineOfSight: false` opts out). Threat tables for NPCs with a
`Threat` component: damage (all sources, through the hit log) × threat multiplier (the `threat`
stat or modifiers on it: tank stance) × the ability's `threat`; healing 0.5 per effective point
split across the healer's and the healed unit's enemies; taunt (top threat + fixate); fixate;
`threat` effects (percent, then amount; -100% drops); pull-over at 110% in melee range / 130%
beyond; the victim drives `Target`, pets of the NPC and its behavior tree's target (and the
`topThreatTarget` custom leaf). Combat state: own table, on a table, a pet in combat, or a 5 s
timer between units without threat tables; leaving at once when the last table drops you;
`enterCombat` / `leaveCombat` / `threat` combat log lines; drives `Attributes.inCombat`; ability
requirement `combat: in|out`. Factions from a data table (`reaction`, `friendly` / `hostile` /
`neutral` lists, `display`; the project's `factions.table`), symmetric (less friendly direction
wins), warnings for unknown reactions, unknown factions, duplicate listings and disagreeing
pairs; abilities' enemies are hostile or neutral, allies friendly. Networking (EngineNet
TargetNet.swift): `TargetRequest` / `TargetReply` (validated on the server, predicted and rolled
back on the client), `ThreatListEvent` (throttled per NPC), `CombatStateEvent`;
`NetTargetServer`, `NetTargetClient` (mirror). Engine: the "targeting" system in `addGameplay`,
`clickTarget(_:picker:for:)` (ScenePicker), `tabTarget(for:camera:)`, `useLineOfSight`,
`useFactions`. Tools `target.get`, `target.set`, `target.tab`, `target.click`, `threat.get`,
`combat.state`, `factions.get`, `factions.newTable`. See docs/Gameplay.md. Tests: `TargetingTests`
(a stanced tank holds threat over a DPS and the pull-over margins, taunt and fixate, healing split
and threat drops, combat entering / leaving / timers / regen, pets on the owner's target, tab
through a pack with a wall and a moving pack, line of sight on casts, target validation, faction
tables), `TargetNetTests` (100 ms each way: the client's selection, the ogre's target and threat
table on the client, a pull to the client's mage, a refused target rolled back, leaving combat),
`TargetingToolsTests` (an agent playtest through the tools: faction table, tab through a pack,
threat table, combat state).

Not done:
- No target frame, nameplate or threat meter UI (the HUD kit is item 27): the data is there
  (`target(of:)`, `targetOfTarget`, `threatList` on clients through the mirror).
- No hit-test for clicks beyond meshes: `clickTarget` picks rendered meshes with `ScenePicker`, so
  units without a mesh (or only a skinned mesh the picker can't see) can't be clicked; there's no
  click-forgiveness radius, no "target nearest enemy" / shift-tab reverse / "target last target"
  keys, and no Visual Script nodes for targets or threat yet.
- Tab-targeting has no LOS cache: each press raycasts every candidate (fine for a pack, not tuned
  for a city of 500 units); dead-but-lootable units are never tab candidates.
- Threat: no threat from resource gains or buffs on allies (only healing); ~~no aggro radius, social
  aggro, leashing / evade or resets~~ (done: item 13, `MobBehavior`); a `Threat` NPC without `MobBehavior` never leaves combat on its own while it has
  living hostile entries (no "out of reach" drop); healing threat splits evenly instead of WoW's
  per-mob proportions; Fade-style temporary threat reductions are permanent changes (no restore
  when the aura ends).
- Combat timer is 5 s for every action (WoW uses ~5–6 s and different rules per action); no
  "combat with" lists for players beyond the threat tables.
- Line of sight is one eye-to-eye ray (no partial visibility, no height of the target's head vs.
  feet); triggers never block; ground targets are tested 0.25 m above the point.
- Faction reactions are fixed by the table (no reputation, no per-player standing, no "at war"
  toggles); units whose team the table doesn't list fall back to the team rule.
- Networking: ~~`ThreatListEvent` and `CombatStateEvent` go to every client (interest filtering is
  item 2)~~ done in item 2: they go to the clients the unit is relevant to, with a catch-up when a
  unit enters a client's relevance; threat tables are sent whole (no deltas); the client's tab picks from its mirror, so a
  candidate the server's world disagrees about (a unit just out of sight there) is refused and
  rolled back. ~~No game-module or `GameRunner --server` hook creates `NetTargetServer`~~ Done
  (`NetGameplayServer`). Fixate time on clients is the remaining at the last table update, not counted down.
- No `Threat` / `Target` inspector affordances beyond the default fields; `target.*` mutating
  tools only work while playing (they change the live world, not undo steps).

### Items, inventory and equipment (`Inventory`, ACRO_NEEDS item 10)

Item tables (a `.table` with `stackSize` and `slot` columns: name, description, icon, quality,
stats as modifier text, use ability, consume on use, bind on pickup / equip / use, unique,
durability, sell price, level, classes, a `requires` stat condition, bag slots, a `.meshbuild`
visual and bone) with warnings for unknown slots / binds / qualities, stats that don't parse,
missing or wrong-kind abilities, icons and visuals, and inconsistent rows. `ItemInstance` (unique
id, count, durability, bound owner, free-form properties); the `Inventory` component (backpack,
bags in bag slots adding containers, equipment slots, owner, class, revision); `EquipmentVisuals`
(everyone) and `Loot` (dropped items, corpses, chests). World API (EngineScene/Gameplay/Items):
`grantItems` (the hook loot, rewards and vendors call: all or nothing), `moveItem` (move, merge,
swap, split, equip by destination), `splitItem`, `equipItem` (slot kinds, level, class and
`requires` checks, two-hand weapons empty the off hand), `unequipItem`, `destroyItem`, `useItem`
(casts the use ability, consumes one), `dropItem`, `lootItem` (dead, in range, allowed looter),
`addLoot`, `sortInventory`, `damageEquipment`, `repairItems`, `loadInventory`, `storeInventory`;
each runs as one edit on a copy, committed to an `InventoryStore` (`MemoryInventoryStore`,
`SaveGameInventoryStore`; revision-checked) before the world changes. Equipment gives its stats as
`item:<instance id>` modifiers on `Attributes`; the "items" system attaches visuals
(`items.attachVisual`, `attachEquipmentVisual`: the `.meshbuild` under the named bone).
Networking: `InventoryRequest` (move, split, equip, unequip, destroy, use, sort, drop, loot),
`InventoryReply`, `InventoryUpdate` (changed slots or the whole inventory, to the owner only),
`InventorySyncRequest`; `NetInventoryServer` (per-client increasing request numbers, so replays are
refused) and `NetInventoryClient` (a mirror, no prediction). Tools `item.newTable`,
`inventory.get`, `.give`, `.move`, `.equip`, `.remove`. See docs/Gameplay.md. Tests:
`InventoryTests` (grants, stacking, unique, binding, moves / splits / merges / swaps, stale
requests, requirements, two-hand weapons, bags, sort, durability, drop / loot / use, store
atomicity and conflicts, save-game round trip, the visual hook, item tables), `InventoryNetTests`
(loot, equip, swap and drop at 150 ms each way; 10,000 fuzzed requests at 150 ms with jitter, loss
and duplication, including ~300 replays and ~200 garbage requests: items conserved per item,
instance ids unique, mirror == server == store), `InventoryToolsTests`.

Not done:
- ~~Crafting (5B)~~ Done (5B: recipe tables, `CraftingStation`, timed jobs, `crafting.*` tools;
  docs/Gameplay.md "Crafting, weight and currencies"). Not modelled: crafting skill-ups (a game
  raises its own `smithing` stat on the `crafted` event), random results or quality rolls,
  recipes learned per character (a character crafts every recipe of its table and station),
  queues of different recipes (one job at a time), crafting from a bank or nearby containers.
  ~~mail between players~~ (done, item 18: mail moves items and money in one
  transaction with the letter) and a trade window (`world.tradeItems`, item 14, is the atomic
  exchange it will end in), ~~several currencies~~ (done, 5B: `Inventory.currencies`; no caps per
  currency, no currency items), a personal bank (item 18 added the guild bank).
- `SaveGameInventoryStore` rewrites the whole slot on each commit, fine for one player or a small
  server, not for many: online servers use the database store (item 14, `PostgresGameStore`). Items on the
  ground (`Loot`) are only in the world: they aren't stored, so a server restart loses drops.
  A use's ability effect happens before the consumption is committed: if the store fails right
  then, the effect happened and the item stays.
- Equipment visuals are a basic hook: a `.meshbuild` spawned under the bone entity with the
  item's bone name, at the bone's origin with no offset, rotation or scale per item, no hiding or
  covering of body regions, no sheathed weapons or color variants (item 31). Clients attach what
  `EquipmentVisuals` names, so they need the same item tables only for names and icons.
- Bags are WoW-style (bag items in bag slots add containers); bags don't nest inside bag items, and
  there are no special bags (profession, ammo), no bank or keyring, no volume limits. Weight (5B) is a single limit per character (no
  encumbrance tiers that slow movement: a game reads `inventoryWeight` and sets its own aura).
- `twoHand` empties the off hand, but titan grip, dual-wield rules and ranged / ammo slots beyond a
  `ranged` slot aren't modelled; `uniqueEquipped`, item sets, sockets and random-suffix generation
  are not built in (`properties` holds whatever a game puts there).
- Networking: clients predict nothing (a move shows after a round trip, ~300 ms at 150 ms
  latency); the mirror is sent by typed messages to the owner (since item 2 `Inventory` is owner-only
  in snapshots too, so replicating it is safe, but whole: no per-slot deltas); ~~ground loot entities
  replicate to everyone with their contents~~ with `NetServer.relevance` ground loot goes only to
  clients near it, still with its contents (a `Loot` component is public).
  No game-module or `GameRunner --server` hook creates `NetInventoryServer` (like abilities).

  latency); the mirror is sent by typed messages to the owner because per-client snapshot
  filtering (item 2) doesn't exist; ground loot entities replicate to everyone with their contents.
  ~~No game-module or `GameRunner --server` hook creates `NetInventoryServer`~~ Done
  (`NetGameplayServer`; a dedicated server's store is `<save-slot>.inventories`).
  Requests carry numbers that must increase, so a client that reconnects starts a new sequence on
  a new connection (the server forgets a client's last number when it disconnects).
- ~~The interaction system's `Pickup` and `Container` still add names to `Interactor.items`~~ Done
  (5B): they grant real items (and still add names to `Interactor.items` for interactors without
  an `Inventory`). ~~No Visual Script nodes~~ Done (5B: engine.items nodes). ~~No default inventory
  `.ui` layout~~ the MMO HUD kit's `mmoBags` and `mmoCrafting`. No inventory tab in the editor.
- Agent playtests drive inventories with the `inventory.*` tools while playing; no recorded
  playtest is committed (SampleGame has no inventories).

### MMO NPC behavior (ACRO_NEEDS item 13)

EngineScene/Gameplay/NPC: `MobBehavior` (aggro radius by level difference with min / max, line
of sight, hostile reactions only, players and their pets unless `aggroOnNPCs`; social packs by
`group` and `assistRadius`; leash at 60 m from home, after `leashTime` without progress, or when
the fight ends; evade home immune then reset: full health and pools, threat, auras, cooldowns,
charges and lockouts cleared, the tree restarted; flee once per fight below `fleeHealth` with
`fleeChance`, calling allies within `fleeHelpRadius`; patrols along `.path` splines or code
routes with pauses at control points). `Spawner` components and `.spawner` files (importer with
warnings; count, radius or points in turn, respawn time with corpses kept until the respawn,
level range, group, patrol path, behavior tree for prefabs without one, rares that replace a
normal (re)spawn at candidate points once their timer passed with a chance, dynamic respawn by
players nearby). `EncounterArea` (doors close and lock, everyone inside and latecomers enter
combat, adds pulled with `pullAdds`, phase events at boss health thresholds, a wipe resets the
boss, revives adds, respawns spawners inside and opens the doors; a kill wins it). The "mobs"
system in `addGameplay`; `world.mobs` event log and `onDeath` loot hook. Behavior tree leaves
`inAggroRange`, `hasThreatTarget`, `castAbility`, `leashCheck`, `returnHome`, `fleeLowHealth`,
`patrolPath`, `callForHelp`; the stock "MMO Mob" tree (registered in code, and
`behavior.new {preset: "mmoMob"}`). Visual Script "On Mob Event" (kinds pulled … encounterPhase …
encounterWon), "Evade", "Call For Help", "Reset Encounter", "Get Mob State". Tools `spawner.new`,
`spawner.get`, `spawner.set`, `spawner.preview`, `mob.get`, `encounter.get`; Scene view gizmos
(spawner radius and points, rare points in gold, encounter circles, a selected mob's aggro radius
and leash circle, evading mobs' line home). See docs/Gameplay.md. Tests: `MobTests` (the "done
when": a pack of three pulls together, chases, leashes about 60 m from home and resets at home
with full health and no threat; evade immunity without a tree; level-scaled aggro, neutral mobs,
line of sight; fleeing and calling help; patrols with pauses; spawner respawn and dynamic
respawn; a rare at its candidate point and its timer; a boss wipe resetting the encounter and a
win), `MobToolsTests` (an agent playtest through the tools: prefab, `spawner.new` / `set` /
`preview`, play, `mob.get` while the pack pulls, leashes and resets; a recorded playtest where
the hero's visual script hits a boss, the gate closes and the area's "On Mob Event" script keeps
the phase threshold, saved and replayed; `encounter.get` warnings).

Not done:
- No Spawner or encounter tab in the editor: spawners are edited in the inspector (the flattened
  `SpawnerDefinition` keys) and with `spawner.*`; there are no `spawner.examples` /
  `spawner.open` tools, no gizmo handles to drag points or the radius (the gizmos only draw), and
  `.spawner` files have no editor of their own (`spawner.set` on a spawner using one edits it).
- Aggro is a per-frame scan of every living unit for every idle mob (no spatial index, no
  staggering): fine for a zone's worth of mobs, not tuned for thousands. Hearing, stealth
  detection and "gray" (far lower level) players being ignored aren't there; the minimum radius
  applies instead. Perception proper is still Roadmap 7B.
- Social aggro doesn't chain (allies called by a pull don't call theirs) and packs aren't linked
  for leashing: each mob leashes from its own home. No "assist" on players being attacked by a
  friendly mob, no faction-wide call for help.
- Evade movement without a behavior tree (or a tree without `returnHome`) is a straight line that
  ignores the navmesh and colliders; `evadeTimeout` (10 s) snaps a stuck mob home. Fleeing without
  `fleeLowHealth` is the same. Fleeing runs straight away from the victim, not toward allies.
- Leash is measured from home in 3D; a mob that can't path to its victim but stays within the
  leash only evades through `leashTime` (no "unreachable" check against the navmesh).
- `MobBehavior` adds `Threat` and `Target` on its first update, so a hit in the very frame a
  hand-placed mob appears doesn't pull it (spawned mobs get them at once).
- The reset refills pools to max (or a decaying pool to its `toward`); it doesn't restore stats
  changed by game code or modifiers that aren't auras.
- Spawners spawn at the spawner's height (points and radius spots aren't snapped to the ground or
  navmesh), random spots may overlap colliders, and spawned roots get no random yaw. Rares replace
  one normal spawn; there's no separate rare slot or a world-wide rare timer across spawners.
- Dynamic respawn counts players (`isPlayerUnit`: units without `Threat` / `MobBehavior`) by a
  scan of all units each frame per spawner with a radius.
- Patrol routes from `.path` files use the path's own coordinates (place the path at the
  origin or give `world.mobs.routes` world points); a path placed under a moved entity isn't
  followed through its transform. Pauses are at every control point (no per-point wait).
- Encounters: players are units inside the cylinder (no raid/group membership); a wipe needs
  every engaged player dead or outside; adds that were removed from the world (corpse timers)
  can't be revived (only those inside spawners respawn); the boss is snapped home, not walked;
  enrage timers and raid lockouts are there (item 17: in raid instances only); an encounter in
  progress has no saved state across server restarts.
- Not networked as mob state: clients see the results through replication (transforms, `Health`,
  `Target`, threat tables through `NetTargetServer`), not the mob mode or events. `world.mobs`
  runs only on an authority. Loot is a hook (`onDeath`), not a loot table (item 11).
- The Visual Script "On Mob Event" node hears the event's entity (a mob, spawner or area) and
  `anyEntity`; there are no nodes to set spawner settings or start an encounter from a script.
- `.spawner` cooking ships the file as written and follows its paths, but a prefab named only
  inside a scene's `Spawner` component relies on the scene's own references being cooked.

### Loot tables, group loot and vendors (`.loot`, `.vendor`, ACRO_NEEDS item 11)

`.loot` tables (`LootImporter`; every key optional): entries that are an item, money, another
table (followed up to 8 deep) or a nested group, with a chance, a weight for one-of-N pick groups
(weighted "nothing" entries), count ranges (`3`, `"1-3"`, `{min, max}`), conditions on the looter
(level range, classes, a stat formula, a flag, a quest) and per-player entries; table money with a
chance. Warnings for impossible numbers, two-thing entries, chances in pick groups, unparsable
formulas, self-references, missing tables and items. `LootTable.roll` / `simulate` with a seedable
`LootRandom`; `world.rollLootTable`. `LootDropper` rolls a mob's table on death: through
`mobs.onDeath` and its tapper (ACRO_NEEDS 13 mobs), else on `Health` death with the first player hit
as tagger. Shared items and money for the tagger's group, per-player items (quest drops) only their
players see or take. `Loot` gained `looters`, `personal`, `locked`, `money`; `Inventory` gained
`money`. A minimal `LootGroup` (members, mode, threshold, master looter) with free for all, round
robin, master looter (`assignLoot`) and need before greed; need / greed / pass rolls with a timeout
(missing choices pass, ties reroll, full bags leave the item as personal loot, all-pass unlocks it),
`LootEvent`s, money split evenly (`lootMoney`). Vendors: `.vendor` files (`VendorImporter`) and the
`Vendor` component: offers for money and/or items, stacks per purchase, limited stock with restock
timers, selling at `sellPrice` × `sellRate`, per-player buyback of the last N sold items, repair by
missing durability; every trade one atomic stored edit. Networking: `NetLootServer` / `NetLootClient`
(per-player `LootWindow`s, roll messages to the group), `NetVendorServer` / `NetVendorClient`,
request numbers refusing replays, money in `InventoryUpdate`. Tools `loot.new`, `.get`, `.set`,
`.edit`, `.preview`, `.examples`, `.group`, `.state`, `vendor.new`, `.get`, `.set`, `.edit`,
`.examples`, `.trade`; an Inspector section with a 1000-roll preview. See docs/Gameplay.md. Tests:
`LootTests` (format, preview rates, conditions and passes, corpse tagging and quest drops, the mob
death hook, each group mode, need / greed / timeouts, vendor trades, a 5,000-trade conservation
fuzz), `LootNetTests` (five clients roll need / greed / pass at 150 ms with a refused need, passes
and a timeout: exactly one player gets the item; per-player windows; money split; 3,000 fuzzed
vendor requests over a lossy, duplicating link conserve items and money), `LootToolsTests`.

Not done:
- No editing form or tab: the Inspector shows a summary, entries, warnings and a preview; edits go
  through `loot.edit` / `vendor.edit` or the JSON. ~~No loot window, roll popup or vendor `.ui`~~
  the HUD kit's `mmoLoot`, its need / greed / pass popups (`mmoHud`) and `mmoVendor`. ~~No Visual
  Script nodes~~ Done (5B: Give Loot Table, Fill Loot, Buy From Vendor, Sell To Vendor).
- ~~Groups are the minimal `LootGroup` set by code or `loot.group`; invites, leaders, raids and
  cross-process groups are item 18~~ Done: the social group (item 18: invites, leader, loot mode
  and threshold, raids) drives each zone server's `LootGroup`; cross-process groups wait for item
  16's bus. Group members far away (another zone, dead, out of range) still
  get rolls and money shares: there is no "in range of the corpse" rule. Round robin and master
  looter are per group, not per raid subgroup; there is no "disenchant" choice or loot council.
- Tagging: mobs use the mobs system's tapper (reset on evade); other units are tagged by the first
  hit and keep the tag until they die (no reset). An NPC that tags a mob leaves it lootable by anyone.
  Loot rights don't expire (no "anyone may loot after N minutes"), and corpses aren't despawned by
  loot code (`Health.removeAfter` / spawners do that).
- Need is refused only by the item's `classes` (not level or armor type). Roll values come from the
  server's `world.loot.random`, not shown as verifiable rolls.
- Quest drops use the `world.loot.hasQuest` hook, which quests (item 12) fill when the game hasn't.
- `Inventory.money` (the smallest coin; display as gold / silver / copper is the game's) and, since
  5B, named `Inventory.currencies` that vendor offers can cost (no exchange between them). Vendor stock and buyback lists persist only with a records store (item 14: buyback in
  the sale's transaction on the database, vendor stock with the periodic save, so a crash can
  restock up to one save interval of purchases; vendors without an `EntityID` aren't saved). Money split among a group is
  one stored edit per member, not one multi-inventory commit, so a store failure midway leaves the
  rest of the money on the corpse.
- Corpse `Loot` should not be replicated (it carries every player's personal items); clients see it
  through `LootWindow`s. Per-client snapshot filtering (item 2) would allow a public part.
- Vendors from a data table (rather than a `.vendor` file) aren't supported; vendor reputation
  discounts, faction requirements and "sold out for you" per-player stock aren't modelled.
- ~~No game-module or `GameRunner --server` hook creates `NetLootServer` / `NetVendorServer`~~ Done:
  `NetGameplayServer` makes them, chained to its `NetInventoryServer`.

### Quests, objectives and per-player phasing (`.quest`, `Phase`, ACRO_NEEDS item 12)

`.quest` files (`QuestImporter`; every key optional): id (else the file name), texts, giver and
turn-in NPCs by name or tag, a dialogue link, objectives (kill, collect, gather, interact, deliver,
escort, reach, use item, custom event; optional ones, group credit), prerequisites (quests, level,
classes, factions, flags, a stat formula), chains (`next`, `autoAcceptNext`), repeatable and daily,
rewards (xp to a pool or base stat, money, items, a choice of items, reputation as
`reputation.<faction>` base stats, a `.loot` roll, flags). Warnings at import and in tools for
impossible counts, objectives missing what they need, unparsable formulas, unknown items, files and
quests, duplicate ids, a dialogue without quest event nodes. Per-player `PlayerQuests` records by
`Inventory.owner` through a `QuestStore` (`MemoryQuestStore`, `SaveGameQuestStore`), one commit per
change; log limit 25. World API `acceptQuest`, `abandonQuest`, `shareQuest`, `turnInQuest`
(dry-run inventory edit, record commit, then the edit; rolled back if it fails), `questStatus`,
`questEvent`, `setQuestFlag`, `creditKill`, `creditInteraction`, `deliverQuestItems`; the "quests"
system credits kills (`mobs.onDeath` tapper, else the killing `Health` hit, shared with `LootGroup`
members within 100 m), item uses, collected items, places and escorts, and fills loot's `hasQuest`
/ `hasFlag`. `Phase` components (quest state, flag, stat formula) and `world.isVisible(entity,
toPlayer:)`, used by interaction, targeting, tab-targeting, unit casts, mob aggro, looting and
quest NPCs. `QuestDialogueBridge` (dialogue events `quest.accept` / `turnIn` / `abandon` / `share` /
`event`, variables `quest.<id>`). Networking: `NetQuestServer` / `NetQuestClient` (`QuestRequest`,
`QuestReply`, owner-only `QuestLogUpdate`, `QuestOffer`). Tools `quest.new`, `.get`, `.set`,
`.edit`, `.open`, `.preview`, `.examples`, `.state`; an Inspector section with a preview. See
docs/Gameplay.md. Tests: `QuestTests` (format and warnings, requirements, log limit, kill credit
through both paths and to the group, collect / choice / reputation turn-in, full bags, stores and
outages, quest drops, every other objective type, dailies, phasing across interaction, targeting,
casting and aggro, dialogue actions), `QuestToolsTests` (the chain made over MCP and checked by the
tools; play-mode `quest.state`; the networked chain with phasing over a lossy link).

Not done:
- ~~**Relevance:** phased entities are still replicated to every client~~ done in item 2: `NetServer`
  asks `world.isVisible(entity, toPlayer:)` for each client's player (`NetServer.players`) and
  doesn't send phased entities (and their children) to out-of-phase clients, with or without
  distance relevance. A client without a player entity isn't phase-filtered.
- No quest tab or form: `quest.open` shows the Inspector section (summary, outline, warnings,
  preview); edits go through `quest.edit` or JSON. No quest log, tracker, quest markers ("!" / "?"
  over NPCs) or reward-choice `.ui` for players (HUD kit, item 27); no Visual Script nodes (code
  calls `world.questEvent`).
- ~~No agent playtest of the networked chain: playtest files can't call tools or drive editor network
  play~~ Done: playtest `tool` steps run `net.start` and `quest.state {client}` (a typed
  `QuestRequest` to the editor server's `NetQuestServer`) and check the results; editor only (not
  `GameRunner --playtest`), and no recorded chain is committed to a project yet (the chain itself
  still runs as `QuestToolsTests`).
- Interactions aren't networked on their own: clients credit interact / gather / deliver objectives
  with `QuestRequest` op `interact` (range and phase checked), and doors or containers used over the
  network don't credit anything.
- Escort moves nothing: the game (a behavior tree, a `PathFollower`) walks the NPC; the quest only
  watches it. No timed quests, no failure for other reasons, no "fail when you leave the area".
- ~~Group credit and sharing use the minimal `LootGroup` (item 18 owns groups)~~ Done: the
  `LootGroup` is derived from the social group (item 18). Kill credit goes to
  group members near the corpse even if dead; a raid's credit rules aren't modelled.
- XP is a number on a pool or base stat: no levels or level-up. Reputation is a placeholder base
  stat per faction: no standings, discounts or gating beyond `requires`.
- With one transactional store (the database, `MemoryGameStore`) a turn-in is one transaction
  (quest record, inventory, character xp and reputation; item 14). With separate stores (save game
  slots) it still commits the quest store and the inventory store separately (dry run, record, edit,
  rollback on failure), so a crash between the two can leave a quest turned in without its rewards,
  and xp waits for the next character save.
- Matching NPCs by name or tag is a scan of `Name` / `Tag` components (no index; fine for a zone,
  slow for a continent). Kill objectives match spawner prefabs only for mobs the "mobs" system runs.
- Quest NPC validation (item 33) checks the open scene and project prefabs in `quest.preview`, not
  every scene; quest hubs aren't validated as a set.
- Area effects (AoE abilities, chained effects) still hit out-of-phase units; only unit-targeted
  casts check phase. Vendors don't check phase.

### Database persistence (`EngineDB`, `PostgresGameStore`, ACRO_NEEDS item 14)

docs/Server.md "Database", docs/Gameplay.md "Characters and one transaction across stores".
PostgreSQL through PostgresNIO in a module only server executables link (GameRunner, exported
servers via `EngineDB.install()`; not Engine, not wasm, not Windows). `DedicatedServer` picks its
stores from `--database` / `ACRO_DATABASE_URL`, else save game slots beside `--save-slot`, else
memory (`GameplayStores`); migrations run at start under an advisory lock; `GameRunner db migrate |
status` and `<server> db …`; `/healthz` `database`. Every request is one SQL transaction with
revision checks; an instance-id index (primary key) refuses an item in two places; turn-ins, sales
and trades commit all their stores together (`GameplayTransactionStore`). Characters
(`CharacterRecord`) save periodically, on `saveCharacter(_:now:)`, on logout and at shutdown.
Tests: `GameplayPersistenceTests` (no database), `EngineDBTests` (skipped without
`ACRO_TEST_DATABASE_URL`). Chaos: `Scripts/db-chaos.sh` (200 SIGKILLs mid-request, 200/200 verifies passed: items conserved, ids unique, xp = turn-ins).

Not done:
- One connection per server, used synchronously on the tick: every commit blocks the tick for its
  round trips (~1 ms locally; a slow or distant database slows the zone). No pool, no async or
  batched commits, no retry of a request after a reconnect (it is refused and the client retries).
- The chaos test runs an in-process harness (`DBChaos`, the World API on the database stores), not a
  `DedicatedServer` with network clients doing trades: there is no trade request over the network
  yet (item 18).
- The default wiring loads `--avatars` characters on connect and saves them on disconnect, keyed by
  the connection's owner name (`player-<token client id>`, else `client-<n>`, which isn't stable
  across reconnects without tokens). Games with their own player entities call
  `world.loadCharacter` / `logoutCharacter` themselves; no account or character select yet (item 15).
- Character saves are a policy, not transactions per change: a crash loses up to
  `--character-save` seconds of position, pools and stat changes (but never turn-in xp/reputation,
  which ride in the turn-in's transaction). Auras, talents and pets aren't in the record; the game's
  `values` map is where to put such state for now.
- Items on the ground and corpse loot aren't stored. Group money splits are still one commit per
  member. ~~Mail, auction house and guild bank (item 18) don't exist yet~~ Mail and the guild bank
  are stored (`acro_social`, migration 2) in the same transactions; there is no auction house.
- Migrations go forward only; no down migrations or schema diffing. `sslmode=require` verifies with
  the system's trust roots only (no private CA, no client certificates). The audit table grows
  forever. No Editor UI for the database (the commands are GameRunner's and the exported server's).

### Accounts, login and character select (`AcroAuth`, `AcroLoginClient`, ACRO_NEEDS item 15)

docs/Accounts.md. `AcroLoginServer` (a separate process: AcroAuth + EngineDB + swift-crypto + NIO) serves
an HTTPS JSON API over `AccountService`: Argon2id passwords (vendored reference C, `CArgon2`), hashed
opaque session tokens with rotating refresh tokens (reuse revokes), optional verification
(`AccountMailer`, log-only default), address rate limits and account lockouts, bans (account, address,
network; expiry, reason), realms (polled `/healthz` or signed heartbeats), characters (per-realm unique
names), and connect tokens on select carrying `NetTokenIdentity`; DedicatedServer uses its owner key.
Clients: `AcroLoginClient` (URLSession / sockets + NetTLS / fetch), `AcroLoginGame` screens,
`--login` / `?login=`, the refresh token remembered per device. Tests: `AcroAuthTests` (needs
`ACRO_TEST_DATABASE_URL`), including the two-device end-to-end with a DedicatedServer restart between
the devices; checked by hand with processes (AcroLoginServer, GameRunner server, two headless
`--login` clients) and screenshots of the screens.

Not done:
- The web login screen wasn't run in a browser (Playwright): the wasm build compiles the screens and
  the fetch transport, but no exported web build was driven against a service.
- Rate limits are in memory per service process; lockouts and bans are shared through the database.
- No password reset, email change, session list / log out everywhere, account deletion, 2FA, CAPTCHA
  or breached-password check. Registration says when an email is taken (enumeration trade-off).
- Realms are one address list each (no gateway, item 16), no login queue when full; game servers don't
  send heartbeats themselves (the service polls `/healthz`, which must be reachable from it).
- Deleting a character leaves its game rows (inventory, quests, record) under the old owner key.
- No key rotation for the token key; `AcroLoginGame` has no character preview or realm screen of its
  own, and the GameRunner debug overlay shows over it.
- Native clients on Linux / Windows need the system's OpenSSL for https:// (NetTLS, as for wss://).

### Social services: chat, friends, groups, guilds, mail (ACRO_NEEDS item 18)

docs/Gameplay.md "Social services". A social hub (`SocialHub`: presence, chat routing and
moderation, friends and ignores, groups and raids, guild rosters and ranks, custom channels) and a
zone node per world (`world.social`: hosted characters, say/yell audiences, group frames, the
world's `LootGroup`s, mail and the guild bank) talk only through a `SocialBus` of Codable
envelopes; `InProcessSocialBus` now, a cross-process bus with item 16. Chat: say 30 m, yell 150 m,
emote, whisper by name on any zone server, party, raid, guild, officer, zone, trade, custom
channels with passwords and moderators; the other faction hears say and yell as deterministic
gibberish (from the faction table); server-side ignore, rate limit and repeat filter with an
auto-mute, length limits, game master mutes; `ChatMessage` with opaque links. Groups: invite to
ready check, leader, assistants, 8 × 5 raid subgroups, loot mode and threshold (the world's
`LootGroup` is derived from the group, so rolls, round robin and quest credit follow), member
frames, `relevantTo` fed. Guilds: unique names, 5 default ranks of 16 permissions, roster with
online state, notes and officer notes, message of the day, a bank with tabs, per-rank daily item
and money limits and a log. Mail: items, money, COD, postage, expiry and return. Persisted
(`SocialStore`: memory, save game slot, Postgres migration 2), mail and bank items in one
transaction with the inventory. Network: `NetSocialServer` / `NetSocialClient` in the default
gameplay wiring. Tools `chat.send`, `chat.log`, `chat.mute`, `chat.channel`, `chat.friends`,
`group.state`, `guild.state`, `guild.bank`, `mail.send`, `mail.state` (with `client` in network
play). Tests: `SocialTests`, `SocialNetTests` (two zone servers in one process: a whisper crosses
in 135 ms mean, 150 ms worst at 30 ms links, 20 Hz ticks; routing alone ~60-90 µs),
`SocialToolsTests`, `PostgresSocialStoreTests`.

Not done:
- **Cross-process (item 16).** Only the in-process bus exists; the hub runs inside a zone server
  (or beside several in one process). A Postgres LISTEN/NOTIFY or broker bus, a hub process (or
  hub election), reconnects and replay after a bus outage, and a handoff that keeps a character's
  group and channels while it moves are item 16's. The "done when" (a whisper to a player on
  another zone server in under 200 ms) is measured in process only.
- **Groups aren't persisted**: they live in the hub's memory (a hub restart disbands them).
  Offline members stay in a group until it disbands; there is no "offline for 5 minutes: removed".
  No role icons, no looking-for-group, no raid warnings, no cross-faction or cross-realm groups,
  no in-range rule for loot or credit (item 11's gap stands). Members on another zone server show on
  the HUD from their frames (health, power, level), without auras or target.
- **Chat**: no profanity filter, no chat input or links in the UI (item 28), no "say" bubbles; the
  zone and trade channels are per zone (trade isn't limited to cities); the spam filter is a token
  bucket and an exact-repeat check (no similarity, caps or link-spam heuristics); whispers to an
  offline character are refused (no offline messages); no AFK / DND; chat logs aren't stored (only
  `hub.onChat` for an audit hook). Faction languages are by faction pair, not by known languages.
- **Game masters** are a flag a game sets (`isGameMaster` hooks, `SocialPresence.gameMaster`); there
  are no account roles (item 15 has no GM flag yet) and no GM commands beyond mute.
- **Guilds**: no charter or creation cost, no guild levels, perks, tabard, events calendar,
  rank-gated bank tabs (every tab is visible to members; limits are per tab), buying tabs, or bank
  money log per day beyond the 200-line log; the roster is sent whole on every change (fine for
  hundreds, deltas needed for thousands of members). A member demoted on the hub can still withdraw
  on another zone server until the new rank arrives over the bus (milliseconds).
- **Mail**: arrives at once (no delivery delay between characters or accounts), text only (no
  stationery or item-linked letters from NPCs or the auction house, which doesn't exist), no
  per-account mail between one's own characters shortcut; the expiry sweep runs on the hub every
  60 s and returns at most 200 letters a sweep. The trade window (two-step accept) still doesn't
  exist; `world.tradeItems` is the exchange it would end in.
- **Persistence**: groups and presence aren't stored; the hub's caches assume it is the only writer
  of characters' social records, guilds and channels (two hubs on one database would conflict:
  refused, not merged). `SaveGameSocialStore` rewrites the slot on each commit (small servers only).
- **Tools** need play mode; `chat.mute` acts as the server (no GM character needed).

### MMO HUD and UI kit (`.ui` HUD widgets, `GameplayHUD`, ACRO_NEEDS item 27)

Eleven `.ui` widget types (action bar, cast bar, unit frame, unit grid, aura row, item grid,
virtualized list / table, combat text, nameplates, dialog, roll popups) that show structured values
by `bind` (dotted paths), draw in one pass each, show rich tooltips and drag between every layout
on screen. `GameplayHUD` fills the HUD keys from a world every frame (offline, or a network
client's mirrors acting through `NetGameplayClient`) and answers the events: casting, targeting,
inventory, loot, rolls, vendors, the quest and combat logs, windows, dialogs. The game UI layer
makes one by itself; GameRunner `--connect`, `NetPlayerGame` and editor network play register their
client (and the first two now show `.ui` layouts at all). Presets `mmoHud` + seven windows; UI tab
palette group with icons, forms and a key menu; binding warnings; `uiLayout.*` docs. See
docs/Builders.md "MMO HUD kit" and docs/Gameplay.md "HUD bindings". Tests `MMOHudTests`,
`MMOHudToolsTests`. Demo scene `mmohud` (screenshots and numbers below).

Measured (release `Demo --scene mmohud`, Metal, Apple M5, 1280x720 points at 2x = 2560x1440, 4x
MSAA, screenshot runs of 300 frames; another agent's Docker build was running, so numbers are
noisy). CPU per frame: the gameplay HUD's update (every key the layouts read, the nameplate pass
included) 0.47-0.89 ms with 50 mobs (54 plates) and 0.77-1.34 ms with 200 mobs (134 plates in
view of 205 units); the UI's layout 0.05-0.11 ms and paint 0.9-2.5 ms (50) / 1.4-2.5 ms (200) for
the whole HUD with the bags open. GPU: the UI is drawn in the window ("scene") pass, so its cost is that pass with and
without the UI (`MMOHUD_UI=0`): 6.68-6.94 vs 5.21-5.28 ms with 50 mobs (+1.4-1.7 ms), 7.03-7.29 vs
5.42 ms with 200 mobs (+1.6-1.9 ms). Debug test build (`MMOHudTests`): the HUD update with 60
plates 0.5-1.0 ms; a 1,000-row list draws 15 rows and as many draw items as a 20-row list.
Its debug times are slow and say little: scrolling to new rows ~27 ms per frame (laying out new
rows' text unoptimized), appending a row (setting and comparing the whole 1,000-row value) ~20 ms;
there is no release number for the list on its own. Setting big list values every frame compares
them whole (no diffing or append API yet).

Not done:
- **Screenshots come from the Demo app** (`Demo --scene mmohud`, Metal, 2x backing), not from the
  editor or GameRunner: the scripted fight (a cast at the screenshot frame, the bags open, a pinned
  tooltip) is code (`MMOHUDShowcase`); no SampleGame scene or project files (`.ability`, item table)
  ship with the HUD, so GameRunner has nothing to show it with yet. The networked path is covered by
  unit tests of the binder and the hosts compile with it, but no test runs the HUD against a live
  `NetGameplayClient` end to end.
- **What a network client sees is what is replicated:** avatars replicate `Health` and `Target`,
  so other units' power bars and levels need `VisibleStats` in their `Replicated` list; the
  player's own action bars fill from a replicated `Caster`, else the layout's sample slots that
  name loadable abilities, else `setActionBar`. Action bar contents are in memory (not saved per
  character).
- **Keybinds** come from the layer's keymap since item 29 (below): labels and presses follow the
  player's bindings; the layout's `keybinds` text is only the editor preview.
- **Icons:** without an `icon` image a slot shows a colored tile with initials (the showcase has no
  icon textures). No icon atlas or batching across textures.
- **Layering:** a tooltip and a drag's ghost are drawn by the layout that owns the widget, so a
  window shown above it can cover them. Windows can't be dragged or resized and their positions
  aren't saved. One dialog at a time (a new one cancels the old).
- **Nameplates** aren't occluded by walls (no line-of-sight test), don't push apart in dense packs
  and don't show auras; units are found by scanning every `Health` each frame (fine at 200, an index
  is needed for thousands).
- **Combat text** has no crits yet (abilities don't roll crits; the HUD marks lines whose reason
  is "crit"), no absorb / block / parry kinds, and only shows lines about the player.
- **Party and raid** ~~are the minimal `LootGroup` (item 18 owns groups): no leader, subgroups~~
  read the social group (item 18): leader, assistant, subgroup, online and zone fields, members on
  another zone server from their frames. No role icons or range fading; raid frames show the
  first 40 members.
- **Quest log** abandons and shares; accepting and turning in (with reward choices) stay in
  dialogues. No quest markers over NPCs. The tracker is a plain list.
- **Combat log** ~~lines are plain text~~ is a read-only `chatBox` since item 28: colored names,
  abilities as links with tooltips, auras and amounts highlighted. No timestamps in the window yet
  (the chat box's `timestamps` option works there too).
- **UI scale** is the `uiScale` value / `GameplayHUD.uiScale`, and the `settings` preset's slider
  since item 29. The default layout fits 1280x720 points at scale 1; at 1.25 on a 720p screen its
  pieces collide (the buffs reach the target-of-target frame, the bags and buttons the action bars),
  because anchored widgets don't reflow. The editor edits `tableColumns` as `key:Title:width>` text.
- The minimap (item 30) is a placeholder panel in the default layout; the chat slot is the real
  `chatBox` since item 28.

### Touch and gyro input (Roadmap 14C)

Touch, gestures, on-screen controls and gyro aiming in the input action system (docs/Gameplay.md
"Touch, gestures and gyro"). `Input.touches` / `touchEvents` / `deviceMotion` (the platform API) gained
`Input.gestures` (`TouchGestureRecognizer`: tap, double tap, long press, swipe with a direction,
one-finger drag, two-finger pinch / twist / pan, thresholds in `Input.gestureSettings`),
`Input.screenSize`, touch claiming (`claimTouch`; claimed touches make no gestures) and injected
touches (`InputEvent.touch` / `.deviceMotion`, `InputStep.touch` / `touchTo` / `finger`). Input
actions: `InputSource.touch(TouchInput, TouchRegion)` ("touch.tap@right", "touch.swipeLeft",
"touch.press@0.5,0,0.5,1") and `.virtualButton(name)` ("virtual.jump"), also in `.input` keymaps;
`VectorBinding.virtualStick(name:)`; a new `deltas` list of `DeltaBinding`s (mouse, touch drag,
look area, pinch, twist, two-finger pan, stick rate, device gyro, gamepad gyro) read with
`InputActions.delta(_:)`; gyro aiming with `GyroSettings` (sensitivity, vertical scale, invert,
deadzone, smoothing, orientation) and `GyroAim`; listening binds taps and swipes. On-screen controls
(EngineUI `VirtualJoystick` fixed / floating, `VirtualButton`, `TouchLookArea`; `.ui` types
`virtualStick`, `virtualButton`, `touchArea`) claim their touches and report by name, and can emulate
a gamepad stick or button so gamepad bindings work unchanged. `UIContext` hands touches to them and
turns the first other touch into the pointer (taps press buttons). Gamepad motion
(`GamepadSnapshot.motion`, `Gamepad.motion`) is read from GameController's `GCMotion` on Apple
platforms (DualSense, DualShock 4, Switch Pro, Joy-Con). Editor: the Touch toolbar toggle /
`play.touchSimulation` (left mouse = a finger, Option / Alt = a mirrored second finger), the UI
tab's Touch group, `input.inject` touch steps, `input.state` touches and gestures. Tests:
`TouchInputTests` (22), `PlayControlTests.touchStepsAndTouchSimulationReachTheGame`.

Not done:
- **No physical device has run it yet.** iOS and Android windows report touches and motion through
  `reportTouch` / `reportDeviceMotion`. On the Android emulator an exported SampleGame gets taps
  (`adb shell input tap`, logged with `debug.acro.log` = `input=debug`; docs/Android.md "Exporting"),
  but no phone, multi-touch hardware or sensor has been tried, and Android text input still lacks an
  IME (docs/Android.md "What's left"). The gyro axis mapping per
  `GyroOrientation` and the gamepad gyro's frame follow the documented conventions but haven't been
  checked against hardware. GLFW (Linux / Windows) and the web don't read pad gyros, and there is no
  touch on desktop windows or in the browser yet (the web canvas could report touch events).
- **Gesture timing is real time**, not game time: stepping a paused game can't make a long press.
- **No haptics**, no 3D Touch / pencil tilt, no multi-finger taps (a two-finger tap reads as a short pinch).
- **Virtual controls only show what they are**: no auto-hide on machines without a touch screen (use
  `visibleWhen` with a value the game sets), no images for knobs or buttons.
- Touch bindings in `.input` keymaps read the gesture at the region given; `Keybinds.listen` doesn't
  capture touches (`InputActions.listen` does, for taps and swipes).

### Input remapping and keybinds (`KeybindMap`, `Keybinds`, `.input`, ACRO_NEEDS item 29)

Bindable actions with a primary and secondary keyboard / mouse binding and two gamepad bindings,
in contexts (gameplay, menus exclusive, vehicle overriding gameplay) and categories. Bindings are
text: Shift / Ctrl / Alt / Cmd, keys, mouse buttons (new `MouseButton.back` / `forward`: AppKit,
GLFW and the web map the side buttons), the wheel, pad buttons and stick / trigger directions, and
order-independent chords (Left + Right Mouse, LB+X). Matching picks the most specific binding of
the highest active context and latches it until released. Conflicts (same input, same context) with
unbind-other / swap / keep-both; per-player overrides over the project's `.input` defaults saved per
device (`KeybindStore`), reset all or one; runtime rebinding (`listen`: the opening key ignored,
Esc / pad Menu / plain click cancel, timeout, conflict prompt, chord and lone-modifier capture);
short and long labels with localizable names and Xbox / PlayStation / Nintendo button names. The
`mmo` default map (67 actions, World of Doug style). The game UI layer owns a keymap
(`GameUILayer.keybinds`, persisted by `ScenePlayback`), the gameplay HUD labels and casts the action
bars from it (label parsing removed), `GameKeybindActions` answers targeting, HUD windows, toggle
UI and the game menu. Screens: the `keybinds` preset (`keybindList` widget, `KeybindSettings`) and
the `settings` preset (`GameSettings`, `GameSettingsScreen`). MCP `input.bindings.get/set/reset`,
`uiLayout.new {preset: keybinds | settings}`. Web: browser-reserved shortcuts rejected and warned;
bound Ctrl/Cmd shortcuts and F-keys get `preventDefault`; side buttons don't navigate. Docs:
docs/Gameplay.md "Keybinds", docs/Builders.md "Settings and keybind screens". Tests
`KeybindTests` (16), `KeybindToolsTests`, `WebInputMappingTests`; screenshots (Metal, `Demo --scene
mmohud MMOHUD_KEYBINDS=… / MMOHUD_SETTINGS=1`) in docs/images/keybinds-screen.png and
settings-screen.png.

Not done:
- **Movement, chat, camera, screenshot and the map are the game's:** the keymap reports them
  (`keybinds.isDown("moveForward")`, `GameKeybindActions.onAction`) but no engine system moves a
  character, opens chat (item 28), zooms a camera rig or takes a screenshot from them yet; the
  `CameraRigSystem`, `InteractionSystem`, visual scripts' `actions` and `UINavigationInput` still use
  their own `InputActions` maps. `clickToMove` is a stored flag (no click-to-move system exists);
  `targetNearestFriend` and `actionBarNextPage` / `PreviousPage` have no built-in handler (no bar
  paging in the HUD).
- Hold-or-toggle, one-handed layouts and timing are in (Roadmap 5C, below). Still no sequence
  chords (Ctrl+K then S) and no axis remapping (sticks bound as directions only; `InputActions`
  keeps the analog vectors).
- **Account sync:** overrides are per device (`keybinds.json`); nothing uploads them.
- **Settings screen:** since Roadmap 5C the layer applies quality, render scale, vsync, volumes,
  subtitles, the colorblind filter and high contrast (below); mouse sensitivity and invert Y are
  still the game's to read, and there is no resolution / window mode. The dims and panels are drawn with linear blending, so they look lighter than their
  alpha suggests (the presets use near-opaque colors).
- **Gamepad glyphs are text** ("A", "LB+X", "Cross"), not button images; PlayStation shapes aren't
  drawn as symbols.
- **Web:** which shortcuts a browser keeps varies (Chrome, Firefox, Safari); the reserved list is
  the common set and wasn't checked in each browser. Keyboard Lock (full screen) isn't used.
- **`KeybindPlatform.claimed`** is process-global (the last `Keybinds` whose map changed), fine for
  one game per page.
- The editor has no keymap tab (agents use `input.bindings.*`; people edit the `.input` JSON); the
  keybind screen isn't shown in the editor's Game view unless the game opens it.
- Screenshots come from the Demo app over the MMO HUD showcase, not GameRunner.

### Minimap and world map (`.mapzone`, `minimap` / `worldMap` widgets, ACRO_NEEDS item 30)

Zone maps baked in the editor (`map.bake`, **Bake Map** on a `.terrain`, **Rebake** on a `.mapzone`)
from the open scene (placed terrains, paths, building footprints, water, flight routes from paths
tagged route / flightPath / taxi, `MapIcon` labels) or one terrain: a stylized look (height tints,
hill shading, contours, water, roads, rivers, rails, walls, buildings; CPU, works headless) or a
realistic top-down orthographic render of the scene (editor window). `.mapzone` holds bounds, a
tile pyramid (base64 PNGs), name, continent, style, labels, routes, fog grid size; the importer makes
each tile a texture. World ↔ map ↔ tile math (`MapTransform`, `MapProjection`, `MapEdge`). Runtime:
`world.maps` zones, `world.mapMarkers` (party, quest givers "!" when available, turn-ins "?" ready /
active, quest areas, vendors, flight masters, innkeepers, trainers, gathering nodes, optional mobs,
`MapIcon`; phasing respected), fog of war (`MapDiscovery`, revealed by the "map" gameplay system,
saved in `CharacterRecord.values["map.discovered"]`, owner-only replication). Widgets: `minimap`
(round or square, north up or rotating, zoom buttons and wheel, arrow, markers, tracked markers on
the rim, tooltips, click to ping; tiles as GPU quads cut to the circle by the UI shader; a live
top-down render where no zone is baked) and `worldMap` (zone / continent views, pan, zoom, fog,
quest areas, routes, place names, party, player); the `mmoHud` minimap placeholder replaced; the
`mmoMap` window opened by the `toggleMap` keybind (M) and a Map button. MCP `map.bake / get / edit /
list / discovery / markers`. Docs: docs/Builders.md "Zone maps" and "Minimap and world map",
docs/Gameplay.md "Minimap and world map". Tests `MapTests` (8), `MapToolsTests`. Screenshots (Metal,
`Demo --scene worldmap`): docs/images/minimap-hud.png, worldmap.png, worldmap-continent.png.

Cost (release Demo, Apple M5, 2560x1440, 16 markers, 180 frames): the HUD's map values 0.11–0.15 ms
CPU per frame; UI paint 1.2 ms with the minimap vs 0.6 ms with it hidden (about 0.6 ms for the
minimap's paint, the whole layout included in the first number); GPU, the scene pass (UI drawn in
it) 4.45 vs 4.25 ms (about 0.2 ms, within run-to-run noise). The live fallback costs a 0.68 ms GPU
pass on the frames it refreshes (3 in 180). Frame time is presentation-bound and not used.

Not done:
- **Party members** beyond relevance or on other zone servers are drawn at their social group
  frames' last positions (sent each social update, not interpolated). Pings are local only
  (`GameplayHUDMap.onPing` is the hook to send them).
- **Fog of war** is a coarse grid (32 cells per side by default) drawn as hard-edged dark cells; no
  soft edges, and the minimap shows no fog. Cell size is per zone; changing `discoveryCells`
  resets that zone's discovery.
- **Baking:** a terrain's rotation and scale are ignored (its position is used); building footprints
  are world-space bounding boxes of meshes, so rotated buildings become boxes and odd props can
  slip through the height / area heuristics; labels and routes are baked into the file (no route
  is read live from `.path` taxi data: item 26 isn't on main). The realistic render uses the first
  chunk's shadow focus (zones over 2048 px per side may lose shadows in other chunks), and is only
  a shaded albedo without the editor window or from a terrain alone. Tiles are base64 PNGs inside
  the JSON (a 3-level 256 px zone is a few MB); no streaming or per-region packs (items 19/20).
- **Live fallback** re-gathers the world on its refresh frames (an extra render-prep pass) and was
  only checked on Metal in the Demo; WebGPU / Vulkan and the editor Game view path are untested.
- **Continent view** places zones by their world bounds only; there is no world view above
  continents, no zone-to-zone hover highlights beyond a tooltip, and no map of instances / indoor
  levels.
- **Editor:** no map tab; labels and routes are edited with `map.edit` or the JSON, not by
  clicking on the map. The UI tab previews the widgets with sample markers (no baked tiles unless
  the layout's sample value names a zone asset).
- Measured in the Demo over `MMOHUDShowcase`, not GameRunner or a networked session; the networked
  behavior (owner-only `MapDiscovery`, markers from replicated entities) is covered by design and
  unit tests, not an end-to-end client test.
### Chat input, links and text (`chatBox`, `ChatInput`, `ChatLink`, ACRO_NEEDS item 28)

The `chatBox` `.ui` widget (UI tab palette "Chat Box", `uiLayout` fields, warnings; the `mmoHud`
preset's chat slot and the `mmoCombatLog` window use it): tabs with channel filters (`tableColumns`:
General = all, Combat Log, Whispers, custom), virtualized scrollback (only lines in view are laid
out and drawn; wheel scrolls; laid-out lines cached), idle fade of the background, tabs and old
lines, optional timestamps, colored spans per channel, clickable names (click whispers, right click:
Whisper / Invite / Add Friend / Ignore through the social requests), item / quest / ability links
with tooltips on hover, click pins, shift-click into the edit box. The edit box (Enter / R / `/`
keybinds through `GameplayHUD`): an EngineUI `TextField` (IME composition, caret rect for the
candidate window), channel prompt, slash commands and sticky channels (`ChatInput`: /s /y /e /w /r
/p /raid /g /o /1-/9 /c /join /leave /invite /kick /ignore /unignore /friend /unfriend /roll /who
/help /clear; "/p " switches as typed), Up / Down history (`ChatHistory`), Tab name completion
cycling, shift-click links from bags, equipment, loot, vendor, spellbook, quest log and chat, 255
characters. While it has focus the game's keys don't fire (text input owns them). Links: the text
holds "[Great Axe of the Ogre]", ids travel in `ChatLink` (`ChatItemLink` JSON for items: definition
id, instance id, name, quality, durability, properties); the zone server re-resolves every link
from ids and its own tables / the speaker's inventory (`SocialNode.resolveLinks`, `linkResolvers`
for game kinds); spoofs are rewritten or dropped (`stats.linksDropped`). `/roll` is a new `SocialOp`
answered by the hub to the group or say range. Profanity: `ChatProfanityFilter` (word list, letter
swaps, repeated letters, prefixes; link text untouched) as `GameplayHUD.profanityFilter` (off by
default) and `SocialHub.chatFilter` (`serverHook()`, or any allow / replace / refuse closure).
Text: `Font.fallbacks` (lazy platform fallbacks: CJK, Hangul, Hebrew, Arabic, symbols, color emoji
from `sbix` drawn as image quads), `TextLayout(rightToLeft:)` visual order for RTL runs. Web: the
canvas window focuses a hidden textarea during text input, so browser IMEs run (composition events
to `Input.composition`). Docs: docs/Gameplay.md "Chat UI, links and text", docs/Builders.md "MMO HUD
kit". Tests `ChatTests` (9, incl. the HUD end to end with IME and a networked link + spoofs),
`Checks/WebInputSmoke` (Playwright Chromium composition). Screenshots (Metal, `Demo --scene mmohud`
with `MMOHUD_CHAT=1`, `MMOHUD_CHAT_LOG=1`): docs/images/chat-box.png, chat-box-crop.png,
combat-log-spans.png.

Not done:
- **Shaping:** no Arabic joining (letters show isolated forms), no combining-mark positioning, no
  ligatures, no bidi algorithm (RTL runs are reversed in place; mixed-direction paragraphs that
  wrap aren't reordered per line). Text fields keep logical order (an RTL caret moves "backwards").
- **Fonts:** macOS's CJK faces (Hiragino, PingFang, Apple SD Gothic) are CFF and stb_truetype's SDF
  draws them garbled, so they are skipped; CJK comes from Arial Unicode (glyf), which lacks CJK
  extension blocks and looks plainer. Color emoji only from `sbix` (Apple); Windows' COLR and Linux's
  CBDT emoji show outline glyphs when the font has them (Segoe UI Emoji's monochrome glyphs), else
  `.notdef`. ZWJ sequences and skin tones show as their parts. World-space `TextMesh` / `TextRenderer`
  draw color emoji as silhouettes (SDF only). The web build has no fallback fonts (CJK and emoji
  boxes) unless a game ships them and sets `Font.fallbacks`. Arial Unicode is ~23 MB in memory once
  a scalar needs it.
- **GLFW (Linux, Windows):** GLFW 3.4 has no preedit API, so input methods commit through the char
  callback (final text works, nothing shows while composing; the candidate window isn't placed at
  the caret). Untested here (macOS only).
- **Web IME** checked in Chromium through the DevTools protocol's `Input.imeSetComposition`, not a
  real OS input method; Firefox and Safari untested. The candidate window follows the caret rect.
- **Edit box:** links show as plain bracketed text while typing (not colored); deleting part of a
  link's text drops the link; no undo, no multi-line, no per-channel color remapping, no chat
  bubbles, no copy of a line. `/who` is a stub (no player directory), no `/afk` `/dnd`, no emote
  list (`/dance`), no `/invite` from a raid assistant check client-side. Numbered channels: 1 is zone
  chat ("General"), 2 trade, 3+ custom channels in the order the server lists them.
- **Window:** tabs aren't user-editable at run time (no new tab / rename / drag), no resizing or
  docking, one chat box gets the keybinds (the first in the layouts), the name menu has no "Report"
  or "Who". Scrollback is `GameplayHUD.chatLines` (500) plus 50 local lines; line fade timings are
  code properties (`fadeDelay` 10 s, `lineLifetime` 45 s), not layout fields.
- **Quest links** show the definition and the reader's own progress; item links on a client need
  the item table (else name and quality only); ability tooltips use the reader's stats.
- **Profanity default list** is a short English placeholder; no per-language lists, no server-side
  word-list hot reload.
- **Combat log** spans highlight by text search in the formatted line (a name equal to an ability
  name can color the wrong word).

### Multi-zone worlds: zone servers, handoff, world service (ACRO_NEEDS item 16)

docs/Server.md "Multi-zone worlds". Clients connect directly to the zone server owning their
character (no gateway); a world file (`ZoneWorldConfig`) splits the map into zones of rectangles
with a ~100 m border overlap; `--world` / `--zone` makes a dedicated server one zone
(`ZoneServer`): neighbor links mirror border entities read-only with their `EntityID`s
(`ZoneMirror`), presence rows in the store arbitrate ownership (`ZonePresence`, epoch
compare-and-set, migration 3), handoffs save + mark transferring in one transaction, the target
commits and promotes its mirror, the client switches on a pre-opened standby connection
(`NetZoneClient`, `NetClient.takeOver`, `NetClientMessages.rebind`) with its cast, auras and
cooldowns carried (`ZoneTransferState`). Social bus over Postgres LISTEN/NOTIFY
(`PostgresSocialBus`), hub in the world service (`WorldService`, `GameRunner world run`: zone
processes, restarts, fencing, crash release, locate / reconnect / dev tokens, realm heartbeats).
Login tokens name the zone owning the character (`realm add --world-service`). Bots
(`--zone-bot`) and `Scripts/zone-proof.sh` (walk, and `CHAOS=1`).

Measured: a walk across the border with a group member on the other side: 0 frames without the
partner on either client, no update gap over 100 ms near the switch, a 10 s channel 5 + 5 ticks
over both servers and completed, handoff 86-92 ms prepare → accepted, cross-process whispers
137-163 ms mean (worst 168). Chaos with 8 kills mid-handoff: no character on two zones in 739
samples, kits and instance ids intact.

Gaps (honest):
- Casts at a unit across the border are refused (`CastFailure.otherZone`), not forwarded to the
  owning server; mirrors carry no cast bars or auras (the partner's buffs aren't visible across).
- NPCs never hand off: a mob belongs to its spawn zone; threat on the old zone's mobs is dropped at a
  handoff (they reset like a leash).
- No client-side prediction through the switch in the stock clients (they show server positions;
  the switch is a 50-100 ms hold of the last snapshots). Prediction games must reset their input
  sequence on `onSwitch`.
- The world service is one process per realm, not replicated; it starts local processes only (no
  Docker / remote hosts) and polls health over plain HTTP.
- The social bus is at most once (NOTIFY while a listener reconnects is lost) and shares the game
  database's connections budget (two per zone server, two for the hub).
- After a zone crash, its players are out for ~5-6 s (client timeout 5 s + restart); a faster
  crash signal to clients (world service → client) isn't there.
- Zone regions are static in the world file (no splitting a crowded zone; instances: item 17, below);
  every zone server loads the whole scene (no per-region streaming: item 19).
- The standby connection streams the neighbor's view while the player lingers near the border
  (double download near borders).
- `ZoneRedirect` and the world service's `/v1/reconnect` are a short load (not seamless).
- Tested with 2 zones, 2 bots, one machine; not under load or across hosts; browsers (WebSocket)
  can use the same `NetZoneClient` but weren't run against zones.

### Instances, lockouts and matchmaking (`InstanceDirector`, `InstanceHost`, ACRO_NEEDS item 17)

docs/Server.md "Instances", docs/Gameplay.md "Instances, lockouts and PvP". Dungeons, raids,
battlegrounds and arenas as copies of a scene, each its own `World` + `DedicatedServer` with an
`InstanceServer` role. Placement per map (`InstancePlacement`): dungeons and arenas many per shared
instance host process (`--instance-host <id>`), raids and battlegrounds a process each that the
world service starts on demand (`--instance-dedicated`). Entry through `InstancePortal`s or a queue
pop, over the zone handoff's redirect path (presence `transferring` to `instance:<id>`, an
`instance.return` record, the commit at the instance); exits, logouts and match ends go back to the
return point. Reset rules (empty timeout, leader reset), raid lockouts (weekly reset, per-boss
kills, saved instance state made again with dead bosses dead, extension), enrage timers on
`EncounterArea`. The world service's `InstanceDirector` beside the hub: registry, tickets,
dungeon finder (roles, groups or solo, level ranges), battlegrounds (faction teams), rated 2v2 /
3v3 arenas (Elo, saved), pops through the hub's group ready check, deserter. `CapturePoint`, PvP
teams, honor rewards as data. MCP `instance.scene`, `instance.list`, `instance.lockouts`,
`instance.state`, `queue.join`, `queue.state`. Bots: `AcroBots instance-proof`,
`Scripts/instance-proof.sh`.

Measured (Scripts/instance-proof.sh, PostgreSQL, 38 bots): 4 groups through one dungeon portal at
once got 4 copies (ports 7900-7903 of one shared host), all 20 in within 4.3-5.4 s, each group
seeing none of the others and a kill in one copy not touching the others; a raid kill (dedicated
process) saved 5 players in one transaction, a saved player was kept out of a fresh group's copy,
and the saved copy made again after closing had its boss dead; a dungeon-finder pop with tank /
healer / 3 dps in 0.4 s (in the copy at 1.4 s); a 2v2 arena moved ratings 1500 → 1516 / 1484 and
saved them. The same proof runs in process in `InstanceProofTests`.

Gaps (honest):
- Instances in a shared host are ticked one after another on its main thread (`World` is
  main-actor bound), not one world per job-system thread; a slow instance slows its neighbors. The
  job system is used only inside each world.
- Every instance in a host has its own UDP port (no multiplexing of instances on one port); a host
  needs a port range opened in its firewall. No WebSocket / WebTransport ports for instances yet, so
  browsers can't enter them.
- Tickets and the director's messages ride the social bus (at most once): a ticket lost while a
  listener reconnects leaves the player outside (walking into the portal again retries). The
  director's registry is in memory: after a world service restart it learns instances back from the
  hosts' heartbeats, but groups' copies and pending pops are forgotten.
- A disconnect inside an instance logs the character back in outside (WoW keeps you inside while
  the copy lives). A host crash releases its players the same way; encounter progress isn't saved.
- Lockouts are per player and per map (no difficulty levels, no per-boss "loot lockouts" separate
  from saves); the lockout record is last-write-wins (an extension at the very moment of a kill
  can lose one of the two). Dungeons have no daily lockouts.
- Matchmaking: greedy in join order (not optimal fill), one premade per party / team, no role
  check for premades (the leader states roles), no cross-realm queues, no queue time estimate,
  rating is plain Elo per character (no Glicko-2 deviation, no team rating records, no matchmaking
  rating separate from the shown one). Battleground teams are balanced by count, not gear or rating.
- The deserter debuff is a queue lock with a timestamp, not an aura on the character; honor is a
  base stat (`honor`), not a currency item. Battleground scoring is capture points only (no flags
  or carts; `World.endMatch` is the hook).
- The editor's own play and net.start realms have no director: `queue.*` and `instance.state`
  report state and are refused as `unavailable` there; `instance.list` / `instance.lockouts` read a
  running world service.
- Live ops: `/metrics` counts instances, players inside and queues; `gm.find` reports a player in an
  instance, but no GM tool acts inside one (teleport, kick and the rest refuse until they're out).
- Proven on one Mac with one zone server, one shared host and dedicated raid hosts, 38 bots; not
  across machines or under load.

### Sky Builder, time of day and volumetric clouds (`.sky`, `TimeOfDay`, `SkyVolume`, ACRO_NEEDS item 23, Roadmap 4A)

`SkyMode.atmosphere` draws a physically based sky with volumetric clouds; `.sky` profiles (`SkyProfile`:
`atmosphere`, `clouds`, `tints` by hour, `nightExposure`; `SkyImporter`, presets earth / clear / overcast /
stormy / pale / red / golden) are named by `SceneEnvironment.skyProfile` and blended by `SkyVolume` zones;
`TimeOfDay` (EngineScene) moves the sun and moon and drives the first `DirectionalLight`; the server owns the
clock (`NetTimeOfDayServer` / `NetTimeOfDayClient`, `TimeOfDayMessage`, `NetGameplayServices.timeOfDay`).
Code: EngineAssets/Rendering/SkyProfile.swift (profiles, `SkyResolver`, the CPU `AtmosphereModel`),
EngineScene/Gameplay/TimeOfDay.swift, EngineRendering/Rendering/SkyAtmosphere.swift and
SceneRenderer+Atmosphere.swift, shaders atmosphere.glsl / atmosphere_scatter.glsl / clouds.glsl and
sky_transmittance, sky_multiscatter, sky_view, sky_aerial, sky_atmosphere.vert/.frag, env_base_atmosphere,
atmosphere_apply, cloud_noise, clouds, clouds_resolve, cloud_shadow; EngineNet/Net/TimeOfDayNet.swift;
EditorCore/EditorSkyCommands.swift and SkyWorkspace.swift. Docs: docs/Builders.md "Sky Builder". Demo scene
`atmosphere` (`DEMO_TIME`, `DEMO_TIME_SPEED`, `DEMO_SKY`, `DEMO_ZONE`, `DEMO_PITCH`, `DEMO_YAW`, `DEMO_HEIGHT`).
Tests: `SkyTests` (13: sun direction at the equator, 40° N, seasons and the compass; moon phase placement;
the clock's wrap, days and moon cycle; the system's start time; client easing, midnight wrap, snaps and
jump detection; a loopback server replicating its clock to two clients, a late joiner and a GM time jump;
profile decoding, warnings and presets; tint interpolation around midnight; profile blending including a
cloud layer fading in; `SkyVolume` blending by position; transmittance reddening; day, dusk and moonlit
night light).

Research (before writing any shader):
- Hillaire 2020, "A Scalable and Production Ready Sky and Atmosphere Rendering Technique" (EGSR) and his
  sample code (github.com/sebh/UnrealEngineSkyAtmosphere), what Unreal's SkyAtmosphere ships: transmittance
  LUT in Bruneton's (r, mu) parameterization, the isotropic multiple-scattering LUT Psi = L2 / (1 - f_ms),
  a sky-view LUT with latitude packed toward the horizon, aerial perspective froxels (32^3), Earth's
  coefficients, the energy-conserving segment integration, Cornette-Shanks Mie phase.
- Bruneton and Neyret 2008, "Precomputed Atmospheric Scattering" (the LUT parameterization and the ground
  bounce); Hillaire 2016, "Physically Based Sky, Atmosphere and Cloud Rendering in Frostbite" (cloud
  lighting: Beer, the Wrenninge 2013 multiple-scattering octaves, energy-conserving integration, a
  two-lobe phase).
- Schneider and Vos 2015, "The Real-time Volumetric Cloudscapes of Horizon Zero Dawn" (Advances in
  Real-time Rendering) and Schneider 2017 ("Nubis"): Perlin-Worley shape noise eroded by Worley octaves,
  a weather map of coverage and type, height gradients per cloud type, a short cone of light samples, the
  powder term, a quarter-resolution march amortized by temporal reprojection.
- Cooper 1969 (solar declination) and the standard equatorial-to-horizontal conversion for the sun; Jimenez
  2014 interleaved gradient noise for the jitter.

How it renders (all fragment passes into 2D targets, so every backend runs it; the device has no 3D
textures, so the 3D noises are 64^3 / 32^3 slices tiled in atlases with one-texel wrapped borders for
hardware bilinear filtering, and the aerial perspective froxels are 32 slices side by side): transmittance
(256 x 64) and multiple-scattering (32 x 32) LUTs when the air changes; the sky-view LUT (256 x 128, world
azimuth, sun and moon both) every frame; aerial perspective froxels for the camera (1024 x 32, quadratic
slices to 32 km, world distance times `aerialPerspectiveScale`); clouds marched at a quarter (medium, high)
or half (ultra) of the render size and resolved against the history by view direction with a 3 x 3
neighborhood clamp (10% new per frame); a 256 x 256 cloud shadow map over 12 km around the camera. The sky
pass (sky_atmosphere.frag) adds the limb-darkened sun disk and a sphere-lit moon (phase for free) through
the view transmittance, stars on a hashed cell grid turned about the celestial pole (at least a pixel wide,
energy kept, fading in with the night), and the clouds over it; a 1.5/255 relative dither keeps 8-bit
output from banding. Image-based lighting prefilters an equirectangular image of the sky-view LUT with the
clouds as an overcast veil (env_base_atmosphere.frag), amortized over three frames once the atlas has a
first result (base and two prefilter levels; three more; SH and the pack) and only when the sun moved about
a quarter degree or the light changed by 2% (the key is quantized). Aerial perspective is a post-processing
scene effect (before volumetric fog) over the camera's depth prepass (shared with contact shadows,
particles or volumetric fog when they made one). Cloud shadows ride on the contact-shadow mask:
contact_shadows.comp multiplies the cloud shadow map into each word (and runs with a zero-length march
when the light has no contact shadow), so the lit mesh shaders did not change at all (adding code to them
moves pixels of existing scenes under Metal's fast math, see "Light probes"). Units: the engine's lights
are "a white Lambert surface facing them reflects color x intensity", pi times a physical illuminance, so
the sky's radiance, the cloud light and the CPU ambient estimates are scaled by pi to match.

Regressions: the `sky`, `pbr` and `shadows` demo scenes render byte-identical to main's build on Metal
and on Vulkan (high quality, `Scripts/render-scenes.sh` against a release build of main), and Metal and
Vulkan are byte-identical to each other for those and `atmosphere`. Existing environments (map,
procedural) take the same passes as before (the amortization applies only to the atmosphere).

Diagnosis while tuning (Metal crops at 3x, 2560 x 1440, release): (1) the first sky was navy and the
clouds charcoal at noon: the units mismatch above (the sky was pi times too dark next to the lit ground).
(2) Clouds looked like extruded 2D blobs with flat tops: the weather coverage saturated to 1 inside each
blob, so the shape noise never showed; coverage now has a wider ramp and drives the cloud's height (domes),
and the base rounds off by coverage. (3) Horizon clouds showed stair-step streaks: one step budget for
2.5 km zenith rays and 40 km grazing ones; long rays now get up to twice the samples and the march range
is 40 km with a distance fade and haze toward the sky behind. (4) The overcast deck was dark navy
underneath: the only light under a thick deck was the blue zenith sky; the ambient is now desaturated and
gets a share of the cloud light scattered many times inside the layer (grey bases, as real overcast).
(5) Sky gradient crops show no banding after the dither; star crops show round 1-2 pixel stars without
shimmer in stills.

GPU time per pass, Apple M5, 2560 x 1440, release, `ENGINE_SCREENSHOT_FRAME=300 ENGINE_VSYNC=0`, the
`atmosphere` scene at 15:00 with the clock running (`DEMO_TIME_SPEED=1`), per-pass means (other agents
building, so +-0.2 ms):

| Tier | sky view | aerial froxels + apply | clouds march + resolve | cloud shadows | per frame (Metal) | Vulkan (MoltenVK) |
|---|---|---|---|---|---|---|
| low | 0.16 | off | off | off | 0.16 ms | 0.12 ms |
| medium | 0.21 | 0.06 + 0.22 | 0.88 + 0.06 | 0.10 | 1.5 ms | 1.0 ms |
| high | 0.16 | 0.06 + 0.20 | 1.91 + 0.04 | 0.12 | 2.5 ms | 2.1 ms |
| ultra | 0.20 | 0.07 + 0.20 | 5.30 + 0.14 | 0.12 | 6.0 ms | 5.3 ms |

Plus, when they run: the transmittance and multiple-scattering LUTs once per change of air (0.08 + about
3 ms on Metal; 2 + 2-3 ms on MoltenVK, the first frame's numbers including pipeline warm-up), the cloud
noises once (about 11 ms, the first frame only), and the image-based lighting cycle (environment passes
0.3 + 0.7 + 0.3 ms per frame for three frames on Metal, 0.3 + 0.3 + 0.1 on Vulkan) about once a second with
a 24-minute day. Medium and high share the depth prepass with contact shadows; on low (no prepass) nothing
extra is drawn. The sky pass itself is inside the scene pass (2.0-2.3 ms for the whole scene).

Gaps:
- Aerial perspective is applied only by the game camera's post-processing (`SceneRenderer.prepare`):
  `renderView` views (the editor's Scene and Game views, the Sky tab, previews, planar reflections and
  probe captures) show no haze. Transparent surfaces take the haze of what is behind them (the prepass is
  opaque only), and MSAA edges use the prepass's single sample.
- Clouds are drawn only behind everything (on sky pixels): terrain or buildings taller than the cloud base
  don't go into the clouds, and the camera flying through or above the layer is handled by the march but
  not tuned. No cloud aerial perspective beyond a haze toward the sky color.
- Quarter-resolution clouds upsampled bilinearly show stair steps on high-contrast edges (sunset silver
  linings against dark cloud bases, 3x crops); a depth-free bilateral or a checkerboard reconstruction would
  fix it. Clouds take ~20 frames to converge after a cut (temporal accumulation), so `sky.preview` tiles
  (three frames) are noisier than the game.
- Cloud shadows need sun shadows and compute (not WebGL 2), are multiplied into the contact-shadow mask
  (so they fade where the surface turns away from the sun, like contact shadows) and cover 12 km around the
  camera; volumetric fog's shafts don't see them.
- One cloud layer, no cirrus / high clouds, no lightning, no rain shafts (weather is ACRO_NEEDS 25). The
  weather map is procedural (a seed), not painted; no `.sky` key for a weather texture yet.
- The multiple-scattering LUT (about 3 ms) is remade whenever the air changes, so walking through a
  `SkyVolume`'s blend region recomputes it every frame; it should be amortized or its key quantized.
- Light intensities are game units, not photometric (no physical camera); night exposure is a profile
  setting, not eye adaptation. The moon has no texture beyond two noise octaves; no planets, no aurora.
- `TimeOfDay` drives the light from the renderer (the world's `DirectionalLight` component is unchanged), so
  game code reads `TimeOfDay.sunDirection` / `SceneRenderer.skyState` rather than the light.
- Clients ease toward the server's clock using half the measured round trip; there is no server timestamp
  in the message. The time service rides on the gameplay bundle, so a host without `NetGameplayServer` must
  make `NetTimeOfDayServer` itself.
- The Sky tab's form is the profile's raw keys (nested groups and the tints list); no curve editor for
  tints; the Assets panel thumbnail of a `.sky` is the generic material icon.
- WebGPU and WebGL 2 shader variants compile (Scripts/compile-shaders.sh: no new failures) but were not run
  in a browser.

### Runtime character creator and equipment visuals (`CharacterAppearance`, `.race`, ACRO_NEEDS item 31)

Characters built while a game runs from a `CharacterAppearance` (race, body type, body sliders
height / build / head / torso / arms / legs / neck, face sliders eyes / ears / earTips / jaw / nose,
skin / hair / eye / marking colors, hair, facial hair, part slots, markings; replicated to everyone;
160-byte compact form for connect tokens) by the "appearance" system (`addCharacterAppearances`; in
`addGameplay`, `NetPlayerGame`; `buildsCharacters = false` on dedicated servers). `CharacterAssembler`
(EngineMeshBuild) builds the realistic body once per process (1.7 s release, ~30 s debug) and
deforms it per appearance: soft face fields in head space, per-bone stretch from the template rig to
the target rig (linear blend skinning of the rest pose). Races are data (`.race`, `RaceImporter`,
shipped as written; 8 built-in races x 2 body types: human, elf, dwarf, orc, halfling, troll,
beastkin, draconid with 4 presets, palettes, scalp hair caps, beard shells, tusks, horns, cat ears,
tails, painted markings). Equipment: `ItemLook` (item columns `covers`, `shell`, `finish`,
`hidesHair`, `dye`, `visuals`, `sheath`, with warnings) — covered regions hidden, skinned shells
(trim band in the second dye), mostly-covered garments dropped whole, helmets hiding hair, per-race
visuals, held weapons in hand when `EquipmentVisuals.drawn` (server: combat or `setWeaponsDrawn`)
and on the back / hip when sheathed, instance dye; `attachPrefabEquipment` replaces
`attachEquipmentVisual` for prefab characters. `World.runtimeMeshes` + `SceneRenderer.syncRuntimeMeshes`.
`CharacterCreator` (preview with turn and zoom, pickers, sliders, palettes, parts, markings) on the
account create screen (`AcroLoginGame`, appearance saved as the character's JSON, carried in
`NetTokenIdentity` v2, applied by `DedicatedServer` through `applyTokenAppearance`).
`CharacterEquipmentSamples` (plate / leather / mage sets, sword, greatsword, shield, staff). MCP
`race.list / get / new`, `appearance.set / get`; `CharacterAppearance` icon and Add Component entry;
`.race` asset icon. Docs: docs/Builders.md "Runtime characters", docs/Gameplay.md "Equipment looks",
docs/Accounts.md. Tests `CharacterAppearanceTests` (8, one with a server and two clients). Demo
`characters` (`CHARACTERS_MODE=lineup|armor|weapons|closeup|faces|creator`, `CHARACTERS_TIMING=1`).

Timing (release Demo, Apple M5, 240 slider changes each, `CHARACTERS_TIMING=1`): an unarmored
character rebuilds (assembly + entity updates, 154k triangles) in a median 7–10 ms (p95 under 12; it varied with load from other builds on the machine);
in the full plate set (five shells with trim bands) 43–55 ms (p95 up to 57, max 60): at the 50 ms target, not safely under it; the creator's whole update
after a slider change 4.3 ms median. The GPU upload of the new meshes happens in the next frame's
render prep and isn't in those numbers. The base body takes 0.9–1.7 s once per process; debug builds
take about 0.2–0.7 s per change. Screenshots (Metal, 2560x1440): docs/images/characters-lineup.png,
characters-faces.png, characters-armor.png (+ characters-armor-crop.png: helmets hiding hair),
characters-weapons.png (sheathed vs drawn), characters-closeup.png, characters-creator-elf.png,
characters-creator-dwarf.png (the account create screen, `AcroLoginGame.previewCreateScreen`).

Not done:
- **No blend shapes**: face sliders are procedural scaling fields around fixed feature points of
  the template head (eyes, ears, jaw, nose); no brow, cheek, mouth or chin shape, no expressions.
  Big slider values can pinch where the fields fade (ear tips at 1.4).
- **One body for everyone**: every race is the same realistic distance-field body stretched; body
  types differ only by proportions (no sex-specific shape, muscle or fat), and huge stretches (dwarf
  width 1.38) stretch the shirt and its hems too. Clothes are the template's T-shirt, trousers and
  shoes recolored per race.
- **Shell edges are ragged**: a region is the set of triangles whose heaviest bones belong to it, so
  shell borders (and their trim bands) follow the simplified body mesh's triangles: the waist trim and
  the neck opening show saw-tooth edges up close, and thin hem slivers of the shirt show at the
  jerkin's elbows. A smooth cut (splitting triangles along a weight iso-line) isn't done.
- **Armor is procedural**: shells are pushed-out body regions (they follow the body's shape: a
  cuirass is a thick shirt with a trim band) and rigid visuals don't bend; there is no armor authored
  on the skeleton, no cloth (robes have no skirts, cloaks aren't done), and no per-item `.meshbuild`
  shells. A shell is clear of the body in the rest pose; under extreme poses linear blend skinning
  can still let joints (armpits, elbows) poke through.
- **Hair** is a scalp cap plus simple mesh build pieces (stylized placeholders); grooms on parts are
  supported by the data (`groom`) but weren't exercised. Long hair is rigid on the head bone.
- **Per-character meshes**: every character has its own ~150k-triangle body (no sharing between equal
  appearances, no LODs), so crowds of player characters cost memory and draw time; the base body is
  built at first use (1.7 s release) unless `CharacterAssembler.prepare()` runs earlier.
- **Network**: appearances are trusted from the account service and validated by the game server
  against its races; there is no barber / appearance-change request, and `drawn` comes only from
  the server's combat state (no client "draw weapon" request).
- **Editor**: no Race tab (races are edited as JSON with `race.new` / reimport warnings); the
  inspector edits `CharacterAppearance` but edit mode doesn't build the character (play mode does;
  `appearance.get` reports what it would build).
- The 8 built-in races live in code (`RaceLibrary.builtIn`); `race.new` writes any of them as a
  `.race` file to change; SampleGame has no `.race` files of its own.

### Weather (`.weather`, `WeatherVolume`, `world.weather`, ACRO_NEEDS item 25, Roadmap 9A)

`.weather` profiles (`WeatherProfile`: `types` of `WeatherType`, each from a built-in `base` with overrides;
`transitionTime`, `windDirection`, `seed`, wetting / drying / snowing / melting times; `WeatherImporter`;
presets temperate, greyhollow, frostquill, paleReaches, saltpanFlats, blackglassWaste and single-type clear,
rain, storm, snow, sandstorm, ashfall, fog) describe a zone's climate. `WeatherVolume` places zones (box or
sphere, blend distance, priority, `isGlobal`, `indoor` masks). `world.weather` (`WeatherNode`) resolves each
zone's state (`WeatherSchedule`, a GM `force`, or the server's `replicated` states), blends `WeatherConditions`
at any point, accumulates surface wetness and snow, finds `LightningFlash`es and exposes gameplay `modifier`s.
Code: EngineScene/Gameplay/Weather (WeatherProfile.swift, WeatherSchedule.swift, WeatherWorld.swift),
EngineAssets/Rendering/WeatherAsset.swift, EngineAssets/Audio/WeatherAudio.swift, EngineNet/Net/WeatherNet.swift
(and `NetGameplayServices.weather` in GameplayNet.swift, now a `UInt16` option set),
EngineRendering/Rendering/SceneRenderer+Weather.swift, the shaders weather_surface.glsl (included by
mesh_surface.glsl under `WEATHER_SURFACE`), mesh_weather / mesh_mask_weather / mesh_paint_weather /
mesh_paint_mask_weather / mesh_terrain_weather / mesh_skin_weather / mesh_fur_weather.frag (fur's body is
fur_shading.glsl, shared with mesh_fur.frag), weather_occlusion.comp, weather_precip.vert/.frag/.glsl and
weather_screen.frag; MobBehavior.swift (`aggroRadius(of:against:)` times the `aggroRadius` modifier);
VisualScriptWorldNodes.swift (`weather.get`, `weather.isRaining`, `weather.modifier`, `weather.force`);
EditorCore/EditorWeatherCommands.swift and WeatherWorkspace.swift. Docs: docs/Builders.md "Weather Builder".
Demo scene `weather` (`DEMO_WEATHER=<preset>|off`, `DEMO_FLASH=1`, `DEMO_TIME`, `DEMO_YAW`, `DEMO_PITCH`,
`DEMO_DISTANCE`). Demo scene `weather9a` (samples Weather9AScene.swift): props standing in puddles, a shelter, a
roofless courtyard marked by an indoor `WeatherVolume`, and a humanoid and a furred quadruped both in the open and
under the roof. `W9A_SSR=0`, `W9A_LENS=0`, `W9A_INDOOR=0`, `W9A_CHARACTERS=0`, `W9A_VIEW=shelter|characters`,
`DEMO_WEATHER`, `DEMO_TIME`; keys R (screen-space reflections), L (lens), W (next preset).

Tests:
- `WeatherTests` (10 tests):
  - Schedule: two "servers" asked in different orders get the same schedule; segments chain; only `next`
    successions occur; durations stay in range; every type comes up within a week; different zones get
    different weather; single-type presets never change.
  - The weekly restart keeps `previous`.
  - A forced storm blends in monotonically and then expires.
  - Neighbor zones blend at a border, and nothing applies far from any volume.
  - Indoor volumes mask the weather, and fog's `aggroRadius` modifier shortens a mob's aggro radius.
  - Surfaces settle, dry over minutes and gather snow.
  - Lightning: about 5 flashes a minute, the same on every machine, 2-4 strokes each, thunder delayed by
    distance / 343.
  - Profiles decode from the built-in types, warn about bad values and round-trip.
  - A loopback server replicates zone weather and its clock to two clients with skewed clocks, including a
    late joiner and a GM-forced storm.
  - The occlusion test, run on the CPU, shelters a floor under a roof but not the roof or the open yard.
  - (9A) `rainOnLens` defaults to off, decodes when missing, warns outside 0...1 and blends; the 9A shader
    files, defines and uniform layouts (`WeatherIndoorUniforms`, `WeatherScreenUniforms`).
- `Weather9AGPUTests` (Metal and Vulkan, 96 x 64, a soaked custom profile; `W9A_DUMP=<dir>` writes the frames):
  - a white block standing in a flat puddle shows in the puddle below it with screen-space reflections (more than
    10 levels brighter than without), and the ground beside it barely changes;
  - an indoor box volume with no roof mesh keeps its floor within 3 levels of dry, while the ground outside it
    darkens by more than 15 (`weatherIndoorVolumesMapped == 1`);
  - a skin sphere in the open changes by more than 3 levels when wet, a sphere under a roof by under 0.35x that;
  - the lens gets wet (over 0.9) under the open sky and stays dry (under 0.05, `weatherLensExposed == false`)
    under a roof; low quality and `rainOnLens = 0` turn it off.
- `WeatherToolsTests`: new, edit by type, warnings, undo, assign, state, force, schedule determinism, examples.

Research, done before writing any shader. Every source below was fetched and read unless noted:
- Lagarde 2013, "Water drop 3b – Physically based wet surfaces" (seblagarde.wordpress.com/2013/04/14/...):
  - wet darkening: `factor = lerp(1, 0.2, (1 - metalness) × porosity)`, then `diffuse *= lerp(1, factor, wet)`;
  - gloss rises toward 1 by `lerp(1, factor, 0.5 wet)`, with porosity estimated from roughness;
  - water has f0 0.02, and deep puddles flatten the surface to the vertex normal.
- Lagarde 2013, "Water drop 2b – Dynamic rain and its effects" (2013/01/03):
  - Remember Me's 256² rain occlusion depth map rendered from above (0.2-0.32 ms);
  - the procedural ripple formula `saturate(0.2 + 0.8 rain - frac(A + t)) × R × sin(clamp((frac - 1 + R) × 9, 0, 3) π)`;
  - puddles appear where a flood level passes a height.
- Tatarchuk 2006, "Artist-Directable Real-Time Rain Rendering in City Environments" (SIGGRAPH course,
  advances.realtimerendering.com/s2006): milky drops; each lightning flash brightens the scene.
- Garg and Nayar 2006, "Photorealistic Rendering of Rain Streaks" (ACM TOG 25(3)): a streak is the drop's
  motion during the exposure. Its length is about v × T_exp and its opacity is proportional to 2r / (v T_exp).
- Tariq 2007, NVIDIA "Rain" SDK whitepaper: rain as GPU particles drawn as streak billboards.
- Wronski 2014, "Assassin's Creed 4: Road to next-gen graphics" (GDC): rain clusters follow the camera, so
  drops don't pop in, and a 128² top-down "rain map" gives sky occlusion.
- Wronski 2014, "Volumetric Fog" (SIGGRAPH Advances): fog density from noise animated by the wind,
  accumulated with Beer-Lambert.
- Schneider 2015 (Horizon Zero Dawn clouds) and Schneider and Vos 2017 ("Nubis"): the weather map's
  precipitation channel makes clouds denser and darker and drops rain under them.
- Ohlsson and Seipel 2004, "Real-time Rendering of Accumulated Snow" (SIGRAD): snow lies where `cos θ + noise`
  passes a threshold, times an exposure term from a depth map that looks down from the sky.
- Barrero 2013 (Company of Heroes 2): a top-down snow height map. The slides were blocked, so this comes from a
  search snippet only.
- Richardson 1981, "Stochastic simulation of daily precipitation, temperature, and solar radiation" (Water
  Resources Research 17(1)): weather as a Markov chain (the WGEN generator). Only the DOI was checked, not the
  full text. No public MMO talk on seeded weather turned up, so the schedule hashes seed + zone + time on a
  clock every machine shares.
- NOAA JetStream, "distance to a thunderstorm": thunder takes about 3 s per km. NWS, "What is lightning":
  strokes are 20-50 ms apart, a flash lasts under half a second, and thunder is heard to about 16 km. The
  343 m/s (sound at 20 °C) comes from the standard formula, not from a fetched page.

How it renders. Nothing below runs unless the world has a `WeatherVolume`.

Each frame, `resolveWeather` (in `prepare` and `beginViews`) takes the conditions at the eye. Then:
- the weather's fog density adds to the scene's;
- the weather's wind (direction, strength, gusts) replaces the environment's for foliage (`weatherWind`, one
  frame late), cloud drift and particles;
- an atmosphere sky's clouds take the weather's coverage, type and density, and darken by `cloudDarkness`;
- the sun is dimmed by `sunlight`, and the ambient and image-based lighting are scaled by `ambient`;
- a lightning flash multiplies the ambient (up to 3x at its peak), the clouds' color and the sky (in the screen
  pass). When the flash has a bolt, it is drawn as a 20-point jagged additive ribbon at 60x HDR.

Occlusion map:
- an orthographic depth pass looking straight down over 80 m around the camera, snapped to texels: 128² on
  low, 256² on medium, 512² on high and ultra;
- it draws every opaque item, shadow caster or not, so splashes can find the ground;
- it is redrawn every 4 frames while the snapped center stays put;
- weather_occlusion.comp copies it into a storage buffer, because the lit shaders have no texture slot left.

Lit surfaces use the weather variants only while the frame has wetness, puddles or snow (the variants include
the light probes; `PipelineKey.weather`). Every other frame and scene keeps exactly the shaders it had.

Precipitation is drawn after the particles, as procedural instanced quads (six vertices, no vertex buffers):
- Each particle is a hashed spot in a box around the eye that moves with gravity plus wind and wraps inside
  the box. Box sizes: rain 30 x 16 x 30 m, snow and ash 24 x 14 x 24 m, sand 30 x 10 x 30 m.
- Particles fade near the box's sides and near the eye, and are culled below the occlusion map's surface.
- Rain and sand are streaks along their velocity, over a 22 ms (rain) or 16 ms (sand) exposure. They are kept
  at least about a pixel wide, with their opacity spread over the extra width.
- Snow and ash are tumbling discs; 3% of the ash flakes glow as embers.
- Rain splashes are squashed rings on the occlusion map's surface within 14 m, each cycle at a new random spot.
- Counts at full intensity on high: rain 16,000, snow 9,000, sand 14,000, ash 6,000, splashes 1,800. Low draws
  0.25x, medium 0.5x, ultra 1.6x.

The screen pass is a scene effect after volumetric fog and aerial perspective, over a shared depth prepass. It
draws:
- dust: three noise samples over the first 300 m, Beer-Lambert, plus fine grit streaks;
- the weather's fog on sky pixels, and on geometry beyond 1.2 km (see diagnosis 5);
- rain shafts: six samples from 600 m to 8 km under the cloud base;
- the flash in the sky.

Roadmap 9A follow-up (puddle reflections, wet characters, indoor volumes in the map, rain on the lens):
- Puddle reflections. The weather variants already include the light probes and the 8A screen-space record, so
  wet surfaces take the screen-space reflections when the look turns them on, falling back to the reflection
  probes and then the sky. In puddles the record is read at an offset set by the ripple normals
  (`weatherRippleReflection`), so the reflected image wobbles with the rain. Puddles now need flat ground: the
  normal's change per meter (`fwidth(n) / fwidth(p)`) must be under 0.08-0.15, which stops mirror caps on
  spheres, props and characters.
- Wet characters. Skin (`mesh_skin_weather.frag`; not the painted skin variant, and not the eyes) and fur
  (`mesh_fur_weather.frag`, `FUR_WEATHER`) get weather variants. Skin uses the usual wet PBR terms with 15%
  extra darkening and no puddles. Fur darkens to 0.45x, its roughness drops to 0.65x and its specular rises
  2.5x; snow settles on strand tips whose normals face up. Skinned meshes, skin and fur are left out of the
  occlusion map, so a character is sheltered by roofs but never by its own head. Clothing on skinned meshes
  already used the generic weather variants.
- Indoor volumes. weather_occlusion.comp takes up to 16 indoor volumes (boxes and spheres, not global ones) that
  overlap the map, and raises each texel's top to the volume's top where a vertical line through the texel hits
  it. Only the storage buffer gets this, not the depth texture, so splashes and precipitation are unaffected.
  Indoor volumes that aren't mapped (WebGL 2, more than 16, outside the map) still keep surfaces dry the old way,
  through `outdoors` at the camera.
- Rain on the lens. `PostProcessSettings.rainOnLens` (0...1, default 0) draws two layers of hashed drops in the
  weather screen pass: each drop lives 2.5-6 s, a third of them run down, and each refracts a flipped, blurred
  (three taps) piece of the scene with a darker rim and a highlight. The amount follows rain x outdoors x
  exposure, where exposure is the occlusion map's texel above the camera, read back without a stall; it rises
  with a 1.5 s time constant and dries with 5 s. Off on low quality.

Diagnosis while tuning (Metal, 2560 x 1440, high quality, the `weather` scene, crops at 1x and 3x):
1. The first storm flash washed the whole frame out to white. The flash was added as absolute light (image-based
   lighting x4, plus 1.6 of sky radiance). It now multiplies the light already there, so it reads at any hour
   without clipping.
2. Snowflakes, sand grains and ash were near-black dots against a bright scene. Their light was the hemisphere
   ambient, which an atmosphere sky keeps small because image-based lighting lights the scene. Particles now
   take the horizon's radiance (the fog color) plus a little sun.
3. Sand streaks then became saturated orange lines that looked like a jump to light speed. Fixed with a shorter
   exposure (16 ms), lower opacity and a 1.5 m fade near the eye.
4. Splash crowns read as "U" shapes. They are now thin squashed rings.
5. Storms showed a one-pixel bright line at the horizon. The depth prepass has one sample per pixel, so the
   ground's far rim (an MSAA edge) was geometry in the prepass but sky-colored in the scene, and got no sky fog.
   Far geometry now gets the sky fog too.
6. Storm skies were pale under a full cloud deck. The fog color (the clear-sky horizon) is now scaled by the
   weather's ambient.
7. Where the four-tap exposure is partial, the roof's dry patch has a slightly glossier rim, like a damp edge.
   Left as is.

GPU time per pass, Apple M5, 2560 x 1440, release build, `ENGINE_SCREENSHOT_FRAME=300 ENGINE_VSYNC=0`, the
`weather` scene. Other agents were building, so allow ±0.5 ms. Times are ms per frame, averaged over the frames
each pass ran:

| Tier | scene pass: no weather / rain / snow / sandstorm | occlusion depth + copy | screen pass: rain and sand / snow | frame GPU: no weather / rain |
|---|---|---|---|---|
| low | 1.9 / 3.2 / 2.7 / 1.8 | 0.01 + 0.01 | 1.0 / 0.2 | 2.7 / 5.2 |
| medium | 2.6 / 3.7 / 3.5 / 3.2 | 0.02 + 0.28 | 0.9-1.2 / 0.2 | 7.3 / 9.5 |
| high | 2.8 / 4.2 / 3.9 / 3.6 | 0.05 + 0.4-0.5 | 0.9-1.1 / 0.2 | 8.7 / 10.5 |
| ultra | 3.0 / 4.4 / 4.0 / 3.4 | 1.5 + 1.2-1.6 | 0.9 / 0.2 | 14.7 / 17.1 |

- On high, rain adds 1.1-1.4 ms to the scene pass: the precipitation draws plus the weather shader variants.
- The screen pass cost 1.4-1.8 ms before its loops were trimmed: rain-shaft samples from 8 to 6, dust samples
  from 4 to 3, one noise octave per sample.
- The ultra occlusion numbers look wrong: the same 512² depth pass and copy cost 0.05 + 0.4 ms on high. They
  rise with ultra's contact-shadow pass (0.7 → 2.8 ms), so they are probably GPU timestamps attributed wrongly
  under contention. They were not measured in isolation.

9A costs, Apple M5, 1280 x 720, high, release, `ENGINE_SCREENSHOT_FRAME=300 ENGINE_VSYNC=0`, the `weather9a`
scene, while another agent was building (allow ±0.3 ms):
- rain on the lens: weather screen pass 0.28 ms with it, 0.21 ms without (+0.07 ms Metal; Vulkan 0.06 ms both);
- indoor volumes in the map: weather occlusion 0.06 ms with, 0.05 ms without;
- puddle screen-space reflections: the 8A passes (prep, ssr, denoise, blur) cost 0.55 ms, and the scene pass rises
  from 5.65 to 6.05 ms; frame GPU 11.1 → 11.8 ms;
- the characters view (two humanoids, two furred quadrupeds close up): scene pass 9.15 ms in rain, 5.69 ms clear.
  That includes the precipitation and every weather variant, not only the skin and fur ones; it wasn't isolated.

Backends:
- 9A: the `weather9a` frame renders identical on Metal and Vulkan (MoltenVK). The new and changed shaders compile
  to WGSL and GLSL ES (`mesh_skin_weather` and `mesh_fur_weather` with `-DWEATHER_NO_MAP` for WebGL 2); the plain
  mesh and fur outputs did not change apart from fur's hash header. Not run in a browser.
- Vulkan (MoltenVK): rain, snow and the storm with a flash render byte-identical to Metal, except 2 sky pixels
  that differ by one level in rain.
- The `atmosphere`, `sky` and `pbr` scenes render byte-identical on Metal and Vulkan with this branch. They
  were not compared against a build of main (there is no current main build here). The weather code only runs
  when a `WeatherVolume` exists, and the plain mesh shader outputs did not change (recompiled, no diff).
- WebGPU and WebGL 2: every new shader compiles to WGSL and GLSL ES (compile-shaders: no failures). The WebGL 2
  variants are built with `-DWEATHER_NO_MAP`. Not run in a browser.

Gaps:
- WebGL 2's lit shaders don't read the occlusion map (it has no storage buffers), so surfaces under roofs get
  wet and snowy there too, and indoor volumes don't enter a map there. The lens has no exposure readback on
  WebGL 2 either, so it follows the conditions at the camera only. Precipitation should still be culled by the
  map (vertex-stage read; unverified in a browser).
- Puddle reflections are screen-space: what is off screen or hidden falls back to the probes and the sky, and
  they need the look's `screenSpaceReflections` (not on low). No planar reflections.
- Material-graph materials other than terrains, the painted skin variant and transparent surfaces don't get wet
  or snowy (a graph weather variant needs a new template and body swaps in every graph back end).
- Characters are not in the occlusion map, so they don't shelter each other or what is under them (a character
  standing in rain leaves no dry patch).
- Rain splashes and precipitation ignore mapped indoor volumes (they read the depth texture, which has no
  volumes), so rain can fall into a roofless courtyard seen from outside it.
- Missing effects: drips from roof edges, wet footprints, snow deformation, snow on vertical surfaces beyond the
  noise, and drops on in-world glass (the lens drops are a screen effect only).
- The occlusion map covers 80 m around the camera; beyond it, everything counts as open sky. Moving objects lag
  up to 4 frames in it.
- Rain shafts are a 2D screen-space approximation under the cloud base, not part of the volumetric cloud march,
  so they don't follow the actual clouds. There is still only one cloud layer.
- Lightning lights the scene uniformly (no direction and no shadows from the bolt). The bolt is a single
  ribbon, not branched.
- Dust, sky fog, rain shafts, the sky flash and the lens drops belong to the game camera's post-processing, so
  the editor's Scene view, the Weather tab and `weather.preview` don't show them.
- Settled ash reuses the snow cover with a grey color: there is one cover amount for both.
- The weather clock is the wall clock (UTC) by default, so zone servers agree only as well as their clocks do
  (clients take the server's clock).
- The schedule restarts every week, and a GM override isn't kept across server restarts.
- Neighbor zones blend only where the zone server's world has their volumes (border mirrors).
- The sounds are synthesized placeholders (filtered noise). Indoors they only drop to a third of their volume;
  there is no occlusion or reverb change.
- The GPU numbers were taken while other agents were building; the ultra occlusion figure and the skin and fur
  variant costs need a clean, isolated run.

### Water (`.water`, `WaterBody`, `Buoyancy`, `world.water`, Roadmap 5A)

`.water` profiles (`WaterProfile`; `WaterImporter`; presets ocean, lake, pond, river, tropical, storm, swamp)
describe a surface: `waves` (up to 8 Gerstner waves: direction, wavelength, amplitude, steepness, speed,
phase) or, when empty, waves made from `wind` / `windDirection` / `spread` / `choppiness` / `seed` (a
Pierson-Moskowitz sea: peak wavelength 2πg/(0.877 g/U)² … `WaterProfile.windWaves`), `waveScale`; the
look (`color` scattered by deep water, `shallowColor`, Beer-Lambert `absorption` per meter or `clarity` in
meters, `roughness`, `refraction`, `reflectivity`, `screenSpaceReflections`), `foam` (`shoreDepth`,
`crests`, `amount`, `color`, `scale`), `ripples` / `rippleScale`, `flowSpeed` (rivers), and for buoyancy
`density` and `drag`. Out-of-range values come back as warnings (`validationWarnings`).

`WaterBody` places a surface: `profile` (a path, `asset:<id>` or `preset:<name>`), `shape` `ocean`
(endless, a camera-following ring), `box` (`size` in XZ: a lake; the ground cuts the shore) or `river`
(`points` along the centerline in world space, `width`, the current along it at `flowSpeed`, -1 = the
profile's); the entity's Y is the rest height; `priority` picks between overlapping bodies. `world.water`
(`WaterNode`) resolves bodies (cached), and answers `sample(at:time:)` (body, surface height, normal, flow),
`height(at:)` and `depth(at:)`. The CPU height query inverts the horizontal Gerstner displacement with four
fixed-point steps (`WaterWaveSet.restPoint`), the same formula water_common.glsl uses, so floating bodies sit
on the drawn surface. `WaterNode.clock` sets the wave clock (tests and screenshots); wave time wraps hourly.

`Buoyancy` (EnginePhysics) floats a `RigidBody`: sample `points` (default the collider's eight bounds
corners pulled in a quarter, and its center), `volume` (0: mass / collider density), `depthRange` (0: half the bounds height),
`linearDrag` (default 2.5 per second, toward the water's velocity, so rivers carry things),
`angularDrag`, `buoyancyScale`. Each submerged point lifts by ρ g V / N times how deep it is in
`depthRange`. `PhysicsWorld.buoyancy(of:)` reports the submerged fraction and force. Runs in the physics
system before the step.

Rendering (SceneRenderer+Water.swift; shaders water_common.glsl, water.vert, water_info.frag,
water_shading.glsl, water_composite.frag, water_forward.frag). At most four bodies a frame (nearest first,
by priority). Grids: a box is up to 256² cells, the ocean a 2 m-snapped camera-centered ring that
coarsens outward, a river a strip about a meter per row with the flow in its vertices.
- Game camera (`prepare` with a post-processor): `renderShadows` draws the water's depth and an info
  target (body index and river flow) and finds the scene's depth (a shared prepass, or its own); a scene
  effect after aerial perspective composites the water: refraction (offset by the normal, less where the
  water is thin; refracted samples in front of the surface are rejected), Beer-Lambert absorption over the
  view ray's distance through the water, scattered body light, screen-space reflections (24 steps, 4
  bisections) falling back to the reflection probes and the sky, the sun's glint, crest foam (from the waves'
  Jacobian) and shore foam where the water over geometry is shallower than `foam.shoreDepth` (also around
  floating things; on steep geometry the band narrows by the slope of the bed, reconstructed from the depth),
  then the scene's fog.
- Editor views (`renderView`) and hosts without post-processing: `water_forward.frag` draws in the scene
  pass after transparent glass and before particles, premultiplied over what's behind: the body color for
  a nominal 3 m of water, reflections from probes and sky, glint and crest foam. No refraction, screen-space
  reflections or shore foam there.
Checked on Metal and Vulkan (the GPU tests and the demo). The shaders have WebGPU and WebGL 2 variants (WebGL 2
reads the probes from a data texture) that compile but have not been run in a browser.

Builder hooks:
- Terrain: `water.lake` floods a placed terrain from a point (default its lowest) over every grid sample
  below `level` and puts a `WaterBody` box over what it reached (`WaterHooks.lake`).
- Path: `water.river` puts a river `WaterBody` along a placed `.path`'s samples, at its water strip's
  height and width (`WaterHooks.river`).

Editor: EditorCore/EditorWaterCommands.swift (`water.new`, `.get`, `.set`, `.edit`, `.place`, `.lake`,
`.river`, `.sample`, `.preview`, `.examples`) and WaterWorkspace.swift (the Water tab, `water.open`);
`WaterBody` and `Buoyancy` in the component catalog. Docs: docs/Builders.md "Water Builder". Demo scene
`water` (samples; `DEMO_WATER=<preset>`, `DEMO_RIVER=0`, `DEMO_TIME`, `DEMO_YAW`, `DEMO_PITCH`,
`DEMO_DISTANCE`; W cycles presets).

Tests: `WaterTests` (profiles decode with defaults and warn; wind waves follow Pierson-Moskowitz; the height
query matches the displaced surface; normals match finite differences; bodies by shape and priority; light
bodies float at their density and heavy ones sink; floaters ride waves and drift with a river; meshes cover
their shapes; on Metal and Vulkan, views draw the water in the scene pass and the game camera renders the
depth and info passes). Editor `WaterToolsTests` (new / edit / set / undo / place / sample / examples; a lake
filling a terrain bowl and a river along a path).

Not done: FFT waves (Gerstner only), the camera under the water (no underwater fog or surface from below
beyond a flipped normal), transparent objects and particles over water are covered by the composite (it runs
after the scene pass), water pixels skip volumetric fog, and the GPU's wave heights aren't read back to
compare with the CPU's (they share the formula).

### Cloth (`.cloth`, `Cloth`, `ClothSystem`, Roadmap 6A)

`.cloth` files (`ClothProfile` in EnginePhysics/Cloth; `ClothImporter` in EngineMeshBuild, version 1; presets cape, flag,
skirt, banner) describe a cloth: `shape` (panel, cape, skirt, mesh), `size`, `segments`, `flare`, `pin` (top, left,
right, corners, paint, none) with `pinDepth` / `pinPaint` / `bone`, `mass`, `stretch`, `bend`, `tether`,
`maxDistance`, `damping`, `drag`, `lift`, `wind`, `gravity`, `thickness`, `friction`, `substeps`,
`selfCollision`, `collide`, `colliders`, `floor`, `color`, `roughness`, `texture`. Every key is optional;
out-of-range values come back as warnings (`validationWarnings`). The importer makes `mesh/cloth` (the
generated sheet; `ClothGarment.mesh`), `material/cloth` (double-sided) and a preview prefab (a flag on a pole, a
banner under a crossbar, a cape or skirt on a capsule mannequin with `Cloth` colliders).

Solver (`ClothSimulation`, EnginePhysics/Cloth/ClothSolver.swift): XPBD with small steps (one pass of each
constraint per substep, multipliers reset each substep; stretch solved forward and back). Compliance from the 0-1
stiffness on a log scale (stretch 1 is rigid, 10^(-2-5s) otherwise; bend 10^(-5b)). Constraints: every edge
(stretch), the opposite corners of each pair of triangles (bending), long-range attachments to the nearest pinned
particle along the cloth (Dijkstra; `tether` x the geodesic rest length), and `maxDistance` from the skinned target.
Air: per-triangle drag and lift from the wind relative to the triangle's velocity (air density 1.2), with gusts
rolling along the wind (the fur and foliage formula) and turbulence; scene wind strength 1 is 8 m/s
(`ClothWind.speedPerStrength`). Colliders (`ClothCollider`): spheres, capsules and planes with friction, moved
across the substeps from where they were. Optional self-collision through a hashed grid (counting sort, once per
step). Accelerations are clamped to 200 m/s² and speeds to 60 m/s, and a non-finite step resets the cloth to its
targets (`recoveries`). Everything runs in a fixed order, so the same inputs give the same bits.

Runtime (`ClothSystem`, EngineAssets/Physics/ClothSystem.swift; `World.addClothSimulation(assets:jobs:)`, added
by `ScenePlayback`): a `.renderPrep` system after the transforms that steps `world.time.fixedStepsThisFrame`
steps of `world.fixedTimestep`. For each entity with `Cloth` and `MeshRenderer` it welds the mesh's vertices into
particles (`ClothBinding`, seams joined within 0.1 mm), pins them by the rule, poses the targets (skinned through
the entity's `Skin`, `SkinPose.joints`, then the entity's matrix), gathers colliders (the profile's on named bones,
the component's on other entities, nearby `CharacterController` capsules and sphere / capsule `Collider`s outside
the cloth's own character, the floor) and the wind (`SceneEnvironment.wind` blended toward `world.weather` where a
`WeatherVolume` is), and resets on the first frame or a jump of more than 2 m. Job system: one cloth per job
(`JobSystem.parallelFor`, batch size 1), each cloth sequential inside, so results don't depend on the thread
count. Write-back: positions to the vertices in the entity's mesh space, area-weighted normals per particle and
tangents from the UVs (`ClothBinding.write`, `recomputeNormals`), published as an unskinned runtime mesh
(`World.runtimeMeshes`, key `cloth:<entity>#<system>`) that `RenderPrep.gather` draws instead of the entity's
mesh (`Cloth.simulatedMesh`, not saved). `RuntimeMeshes.updateVertices` replaces the vertices of a registered
mesh in place, and `SceneRenderer.syncRuntimeMeshes` uploads only changed vertex buffers
(`RenderDevice.updateBuffer`, `uploadRuntimeVertices(frame:)`, next to the hair upload): backend-neutral, checked on
Metal and Vulkan with the demo.

Character hook: `.character` `cloth` (`{"cape": "Cloth/Cape.cloth"}`). `CharacterRig.clothFit` places a cape at
the shoulders behind the back and a skirt at the hips, sized to the rig, with capsule and sphere colliders from the
body segments of the bones it touches; `CharacterImporter` (version 5) makes `mesh/cloth <name>` skinned to the fit
bone and an entity "Cloth <Name>" with `MeshRenderer`, `Skin` and `Cloth` (colliders on the bone entities).

Editor: EditorBuildersAnimation/EditorClothCommands.swift (`cloth.new`, `.get`, `.set`, `.edit`, `.preview`,
`.examples`, `.presets`, `.apply`: one undo step on an entity or a character) and ClothWorkspace.swift (the Cloth
tab, `cloth.open`); the Character Builder's Cloth section and its preview world simulate cloth; `Cloth` in the
component catalog. Docs: docs/Builders.md "Cloth Builder". Demo scene `cloth` (samples; a flag, a banner and a
caped character walking in place; `CLOTH_WIND`, `CLOTH_CLIP`; W cycles the wind).

Tests: `ClothTests` (profiles decode and warn; stable at the fixed step in a storm; deterministic with
colliders and self-collision; tethers hold a stretchy banner and it settles; spheres, capsules and the floor push
out; pins follow their targets and maxDistance holds; bindings weld seams, skin targets and write normals; runtime
meshes update in place; the system's result doesn't depend on the thread count; the world system steps exactly
the fixed steps; the importer's preview and a cape fitted to a character). Editor `ClothToolsTests` (new / edit /
set / undo / examples / presets; apply to an entity and a character in one undo step; the Cloth tab simulating
and the Character Builder's section).

Not done: cloth doesn't simulate in the edit-mode Scene view (play mode, the Cloth tab and the Character Builder
do); no GPU solver (a few dozen cloths of a few hundred particles each fit the CPU budget); self-collision is
particle against particle only (no continuous collision, so fast thin colliders can pass through); the `mesh`
shape's importer preview is a panel stand-in; no tearing; colliders other than spheres, capsules and planes (boxes,
meshes) are ignored; `cloth.preview` isn't covered by tests (it needs the editor window).

### Faces: blend shapes, expressions and lip sync (`BlendShapes`, `Face`, Roadmap 8C)

**Morph targets.** glTF primitives' `targets` import as `MeshGeometry.morphTargets` (`MorphTarget`:
name, default weight, and sparse POSITION / NORMAL / TANGENT offsets for the vertices it moves), named
by the mesh's `extras.targetNames` ("target 0"... otherwise), defaulting to `mesh.weights`. The import
cache and packs keep them (`morph-N.bin` beside the mesh). Animation channels on `weights` become
`AnimationClip.morphChannels` (`MorphWeightChannel`: one sampler with a value per target, linear, step or
cubic spline), sampled by name, retargeted and remapped to prefab nodes like the other channels (glTF
importer version 6). Instances of a model get a `BlendShapes` component on each renderer whose mesh has
targets.

**Applying them.** `BlendShapes` holds `weights` by target name (saved; missing names use the target's
default) plus `faceWeights` (written by the face system each frame, added on top, not saved).
`BlendShapeSystem` (`World.addBlendShapes(assets:)`, in `.renderPrep`, added by scene playback) gives
each entity its own runtime copy of its mesh (`BlendShapes.morphedMesh`, drawn instead of the asset by
`RenderList`, after a cloth substitution) and, when the weights change, rebuilds only the vertices the
changed targets touch (`MorphBlender`: from the base, sum of weighted offsets, normals renormalized,
tangents' handedness kept) and publishes that vertex span (`RuntimeMeshes.updateVertices(_:key:changed:)`,
`vertexChangeSpans`). The renderer uploads only the span (`RenderDevice.updateBuffer` at an offset), skinned
meshes included, so the GPU skins the morphed vertices: **shapes apply before skinning**. Blending is on the
CPU (the skinning path has no storage buffers to read offsets from on every backend); the same uploads work
on Metal, Vulkan, WebGPU and WebGL 2, with no shader changes. `World.applyMorphWeights` writes an animator's
weight channels into the `BlendShapes` of its targets and their children.

**Faces.** The `Face` component (on a character's root; drives every `BlendShapes` under it) has
`expression` (a preset or one of its own `expressions`), `intensity`, `blendTime`, a held `viseme`,
`speaker` (the dialogue speaker id it answers to), `autoBlink`, `lipSync`, `lipSyncStrength` and `shapeMap`
(standard name to the model's own). `FaceSystem` (`World.addFaces(assets:)`, `world.faces`, added by scene
playback) crossfades expressions (smoothstep; a change mid-fade starts from what shows), blinks every
2-5.5 s at times seeded by the entity, plays lip-sync tracks, and maps the result onto each mesh's names
(`FaceShapeMatcher`: exact, the `shapeMap`, case and punctuation-insensitive matches, a namespace prefix
such as `blendShape1.`, `_L` / `Left` aliases; a viseme with a shape of its own, such as `viseme_aa`, uses
it). Standard shapes (`FaceShape`, an ARKit subset): eyeBlink, eyeWide, browDown, browInnerUp, browOuterUp
(left and right), jawOpen, mouthClose, mouthSmile, mouthFrown, mouthStretch (left and right), mouthPucker,
mouthFunnel, mouthRollLower. Presets (`FaceExpressions.presets`): neutral, smile, happy, frown, sad, angry,
surprised, blink, wink, browsUp, browsDown, jawOpen, pout. An `.animgraph` state's `expression` (and
`AnimationState.expression`) sets the face while the state plays.

**Lip sync.** `Viseme` is the Oculus set of 15 (sil, PP, FF, TH, DD, kk, CH, SS, nn, RR, aa, E, I, O, U),
each composed from the standard shapes (`FaceExpressions.visemes`). `VisemeTrack` (keys, duration,
crossfade `blend`) samples to viseme weights. `LipSync.track(samples:channelCount:sampleRate:)` analyses a
recording in 30 windows a second (RMS against the 95th percentile, Goertzel energy in six bands from
250 Hz to 7 kHz picking open vowels, rounded vowels, front vowels, sibilants, fricatives and closures);
`LipSync.track(text:duration:start:)` spreads letters and digraphs (th, sh, ch, ee, oo...) over the line
at 13 sounds a second (or a given duration), with pauses at punctuation. Both are deterministic.
`DialogueNode.audio` (file key `audio`) names a line's recording; `DialogueLine.audio` carries it.
`DialoguePlayer.onLine` reports every line; the face system listens to every conversation: the line's
speaker is the `Face` whose `speaker` matches (else the conversation's own entity's face), the recording
plays from a "Voice" child `AudioEmitter` and drives the track, or the text does; subtitles last at least
as long as the voice (`DialoguePlayer.voiceDuration`). `FaceSystem.speak(_:text:)` / `speak(_:track:)` /
`stopSpeaking` for game code.

**Characters.** Character Builder bodies get a face rig (`CharacterFaceRig`, EngineMeshBuild): every
standard shape on the realistic head's skin and lips, from landmarks in the head bone's space (lids that
rotate over the eyeballs, a jaw that turns about its hinge, mouth corners, lips, brows); toy, quadruped,
bird and blob bodies get eye squash blinks, a jaw, smiles, frowns and brows from their head shape. The
importer (version 6) puts `BlendShapes` on body parts with targets and `Face(speaker:)` (the file's name)
on the root.

**Visual Script** (engine.face): Set Expression, Get Expression, Hold Viseme, Speak (Lip Sync), Stop
Speaking, Is Speaking, Set Blend Shape.

**Editor**: a Face section in the Character Builder (expression and viseme pickers, a line to say, on the
tab's preview), `BlendShapes` and `Face` in Add Component, and the tools `face.shapes`, `face.set` (one undo
step) and `face.visemes` (a line's track as a picture).

Tests: `GLTFTests.face8C*`, `SkinningTests.face8C*`, `AnimationGraphTests.face8C*`,
`CharacterTests.face8C*`, `DialogueTests.face8C*`. Demo scene `face8c`.

Not done: no GPU morph path (blending is on the CPU and uploads a span; heavy faces on many characters
cost CPU time); the realistic mouth is a closed crease, so jawOpen and the visemes part the lips without a
mouth cavity, teeth or tongue; no eye look-at or eye bones; audio analysis is per line (not streamed) and
reads only formats `SoundBuffer` decodes; text lip sync is English-letter based (no phoneme dictionary);
runtime `CharacterAppearance` characters get the morph targets in their meshes but no `Face`; blink and
expression times aren't networked.

### Streamed worlds (`.world`, `WorldStreamer`, region packs, ACRO_NEEDS item 19, Roadmap 10B)

A `.world` (`WorldAsset`: `cellSize` 256, `origin`, `regionSize` 4, `streaming`, `bounds`, `cells` of
`WorldCellEntry` {levels by name → scene paths, `terrain` prefab, `proxy` scene or boxes}, `generator`;
`WorldImporter`, warnings only) splits a world into cells. `WorldStreamer` (EngineScene/Streaming) streams cells
around sources: `PreparedScene` decodes scene files off the main actor (files with `$entity` / `$ref` handles load
whole); jobs run on `JobSystem` workers at background priority, or time-sliced on the main actor on WASI; entities are
added under `entitiesPerFrame` / `removalsPerFrame` / `timeBudget` (`World.instantiate(_:from:limit:under:spawned:)`,
32-entity steps); nearest first; unload past `loadRadius + hysteresis`; proxies (`proxyRadius`, default 2048 m) swap
with the main level without gaps; loads that leave range are dropped; `.pending` sources (region pack downloading)
wait. Events (`requested`, `prepared`, `added`, `unloading`, `removed`, `dropped`, `failed`) and `stats` for tools.
`WorldCellFiles` reads a project's cell files or a cooked game's region packs (refcounted, the last
`keepsIdleRegions` = 4 idle ones kept mounted). `WorldGenerator` / `WorldGeneratedCells`: a seeded test world of
built-in meshes (forest / meadow / village biomes, roads, houses, detail props, proxy boxes per 64 m block).
`WorldStreaming` + `WorldStreamingSource` components, `World.addWorldStreaming` (builtin.worldStreaming, `.lateUpdate`;
in ScenePlayback, the editor's play mode and `NetPlayerGame`, which streams around its avatar);
`GameServer` uses `.everything` (the whole zone's main level, no streaming).
Pack format: `AssetPackManifest.regions` (name `<world>@x_z`, file, world, region, scenes, size, hash) and `.region`;
`AssetDatabase+Regions.swift` (`requestRegion`, `mountRegion`, `unmountRegion`, `regionPackFetcher`,
`unmountedAssets`, which SceneRenderer's vanished-asset message skips). The cooker (`CookPlan.run`, refactored into
`cookAll` / `writePack`) writes a pack per region (`<pack>.region-<world>-<x>_<z>.pack`, `AssetCooker.regionPackMarker`);
assets two regions share and proxy scenes go to the base pack; `CookReport.regionPacks`. GameExporter copies them
next to the pack; Web exports copy them into the site and `GamePlayerWeb` fetches them through `acro.fetchRegionPack`
(Web/loader.js, Cache API keyed by hash). Editor: EditorCore/EditorWorldCommands.swift (`world.new`, `.get`, `.set`,
`.edit`, `.generate`, `.open`, `.save`, `.preview`, `.examples`, `.state`), `EditorDocument.region` (a region open in
the Scene view; Save writes cells back, assigning top-level entities by position), WorldGizmos.swift (cell borders).
Docs: docs/Builders.md "Streamed worlds", docs/Networking.md "Streamed worlds and zones". Demo scene `world`
(`WORLD_SPEED`, `WORLD_RIDE`, `WORLD_FILES=0`, `WORLD_DENSITY`, `WORLD_QUIT=1`, `WORLD_AT`; B shows cell borders).

Tests:
- `WorldStreamingTests` (10): grid math; nearest cells first under the entity budget; hysteresis (walking back and
  forth across the load radius loads once, leaving past the unload radius unloads once, in order); after a teleport,
  farthest-first removal under the removal budget; proxies swap with the main level without a gap frame either way;
  out-of-range loads dropped, pending cells wait and load later; background loads on a 3-thread JobSystem; detail levels
  on their own radii; prepared scenes instantiated in slices equal `World.load`; scenes with entity handles load whole.
- `WorldRegionPackTests` (2): a pack per region with region-only assets in it and shared ones in the base pack
  (hash and size in the index); cells stream from region packs that mount and unmount as the source moves.
- `WorldToolsTests` (1): `world.new` with a generated world, edit + undo, open a region, move an entity across a cell
  border and add one, save, reopen, preview, state, examples.

Measured (Apple M5, not an M1 Air; release; `ENGINE_VSYNC=0 ENGINE_OVERLAY=0`; 1280x720; ride 4066 m at 14 m/s across
the generated 4 x 4 km world, 496 cell loads, about 16,900 entities added and 14,000 removed; other agents were
building at the same time):
- Metal: mean 6.6 ms, p99 17.0 ms, worst 41.4 ms (one frame; update 0.2 + render 0.5 ms, GPU 4.4 ms: the time was
  outside the engine, in presentation or the machine's load). Streamer worst update 0.66 ms.
- Vulkan (MoltenVK): mean 8.0 ms, p99 9.5 ms, worst 29.9 ms, none over 33 ms. Streamer worst update 0.52 ms.
- Chromium (headless, WebGPU on Metal, wasm release, rAF at 60 Hz): mean 16.7 ms, p99 17.8 ms, worst 28.8 ms, none over
  33 ms. Loads run time-sliced on the main thread; worst CPU (update + render) 11.9 ms.
- Region packs of that world: 16 packs of 70-132 KB (1.72 MB in all, 32 cell scenes each); base pack 97 KB (the
  `.world` with inline proxy boxes).

Gaps:
- Distant cells show proxy boxes or a proxy scene, not GPU impostors: 1A's impostors / HLOD aren't merged yet.
  `WorldCellFiles.proxyBuilder` is the hook for them.
- No World Builder tab with a map view. Regions open in the Scene view (`world.open`), and `world.preview` returns a
  CPU-drawn map. There is no in-editor UI to pick a region by clicking.
- The Demo's ride streams the generator in memory (written to and decoded from scene bytes in each job). Region packs
  are tested natively (WorldRegionPackTests). A web export of a streamed world fetching region packs in a browser
  wasn't run end to end, and neither was a multi-zone handoff with streaming on.
- `showsCellBounds` draws only in the editor (Scene view, and play mode there); games have no runtime debug draw for it.
- Terrain tiles plug in as a cell's `terrain` prefab (instantiated under the cell root). Wave 2's large terrain will
  need a terrain-tile-per-cell importer.
- The streamer's main-actor cost in the browser includes whole cell decodes (one per frame at least, past the
  budget when a cell is big). Fine for this world (the worst frame was 28.8 ms), but denser cells need decoding
  split across frames.
- Region pack fetches have no retry: a failed download marks the region failed until the page reloads.

### Bot clients and load testing (`AcroBots`, ACRO_NEEDS item 34)

docs/Server.md "Load testing". `AcroBots load --bots 300 --world-service …` starts swarm processes
(`AcroBots swarm`, one per 40 bots) of headless network bots (`Bot`: empty client world,
`NetZoneClient`, the gameplay clients) playing JSON profiles (`BotProfile`: wander, patrol, fight,
loot and equip, quests, cross zone, chat, groups, guilds) or a playtest over the network
(`BotScript`), ramps them, polls every server's `/healthz` and `/profile`, and writes
report.json / .md / .html (tick mean / p95 / max over time, bandwidth, request latency per message
type, chat delivery, errors, disconnects, what limited it). The server side is
`GameRunner none --server --avatars --load-world` (content made in code). `Scripts/load-test.sh`
runs it all on one machine with PostgreSQL in Docker. Tests: `AcroBotTests`.

Measured (M5 MacBook Air, release, servers and bots on the one machine): 300 bots on a two-zone
world: 0 errors, 1 disconnect, 687 zone switches; zones held ~19.5 ticks/s, tick p95 34-44 ms
mean, 52-69 ms worst (at the end of the ramp, 4-6 overruns), 95-117% of a core each; 77 kbit/s
down and 11.5 up per bot; request p50 125 ms / p95 190 ms (20 Hz server and bots). One server with
300: tick p95 38 ms (worst 81), 132% of a core. Bots: 0.3-0.44% of a core and 1.5-1.9 MB each.
The limit was the zone servers' tick, not the load machine. Reports in docs/reports/load-test-2026-12-02/.

Gaps (honest):
- No VPS here: the "done when" (300 bots against the VPS) was run against servers on the same Mac;
  the exact VPS command is in docs/Server.md.
- A swarm process runs its bots on one thread (NetClient and the gameplay clients are main-actor);
  cores are used through processes, not the job system. Snapshot decoding isn't shared between bots
  (every connection's deltas differ); what is shared is the process (code, registries, one metrics
  object) and components bots don't read are skipped before decoding.
- Latency is quantized by 20 Hz ticks on both sides (a reply takes the server's next tick plus a bot
  frame: ~110-125 ms p50 on loopback); `--tick-rate` raises the bots' rate.
- Bots walk straight lines (no navmesh), don't predict, run no physics; deaths are revived by the
  load-test world, not by a release request.
- The standby connection's traffic near borders isn't in the per-bot bandwidth; the quest and social
  clients keep every reply by request number (memory grows over hours-long runs).
- `--login` (the account service) is implemented but wasn't run at scale (needs accounts without
  e-mail verification; Argon2 per login); only UDP bots (no WebSocket or WebTransport).
- Guild founding mostly works but few members joined in the runs (5); guild chat is rare.

### Live operations: metrics, GM tools, crash reports, telemetry (ACRO_NEEDS item 35)

docs/LiveOps.md. Prometheus `/metrics` on zone servers, the world service and the login service
(players, tick histogram, phases, systems, bandwidth, RTT, errors by event, security drops, the
database, handoffs, chat, items, GM actions; login routes, latency, DB histogram) and a Docker
Compose stack (PostgreSQL, Prometheus, Grafana with the "Acro realm" dashboard). Account roles
(player, moderator, gm, admin) sealed into connect tokens; GM API keys. 22 GM tools (`GMTools`, run by
`GMService` on a zone server, routed by the world service) as a remote MCP endpoint (`--gm-port`,
TLS off loopback, keys checked by the account service, rate limits) and as staff chat commands
(".tele", ".kick"…), each change written to an append-only audit log (`acro_gm_audit`) with before
and after; item history and restores. Crash reports (the engine's handler, uploaded at the next start;
`window.onerror` on the web) and opt-in telemetry (`TelemetryClient`, consent, caps, retention) to
the login service. Tests: `LiveOpsTests`, `MCPRemoteAccessTests`, `LiveOpsAuthTests`,
`PostgresLiveOpsTests`. Proof: `Scripts/liveops-proof.sh` (50 bots, a GM session over MCP, a crash,
Grafana screenshots in docs/reports/liveops-2026-12-02/).

Gaps (honest):
- GM tools change online characters only (offline: inspect from the stores); chat commands reach
  only the GM's own zone server; a ban is enforced by the account service and the zone hosting the
  player, not pushed to other zones.
- Restores keep item, count and properties, not durability.
- The proof ran a debug build on a busy Mac (zone ticks 60-95 ms mean); no release or VPS run of it.
- No alerting rules; `acro_network_bytes_total` is integrated at scrape time; the login service's
  `/metrics` shares the API port (private addresses or `ACRO_METRICS_TOKEN`).
- Crash uploads happen at the next start (never from the signal handler); Windows clients write
  reports but the uploader wasn't run on Windows; no symbolication or de-duplication.
- Telemetry: no Scene view heatmaps, no `telemetry.*` MCP tools, no positions (the rest of 14B);
  web pages send session and frame-rate events only; the windowed GameRunner `--connect` client
  doesn't record frame rates.
- No admin web page: Grafana tables and the `gm.audit` / `gm.crashes` tools are the views; roles change
  only from the `AcroLoginServer` command line.
- The WebAssembly build wasn't rebuilt to check the new guarded files (they are `#if !os(WASI)`).

### GPU culling, HLOD and impostors (`HLODCluster`, `DrawDistance`, octahedral impostors, ACRO_NEEDS item 21, Roadmap 10A)

Runtime, not a builder: three components and renderer features, used by `.meshbuild` (impostors) and `.gridmap`
(clusters). **GPU culling** (EngineRendering/Rendering/SceneRenderer+GPUCulling.swift, gpu_cull.comp,
gpu_cull_hiz.comp): after the CPU's frustum cull and batching, the main view's opaque unskinned batches (static
meshes, GridMap pieces, terrain scatter, foliage; swaying plants get a 15% margin) are tested on the GPU, one
workgroup per batch, against the frustum and a Hi-Z pyramid (farthest depth per 2x2, a storage buffer of every level)
of this frame's occluders: the depth prepass when one ran with the same projection (contact shadows on medium and up),
else a depth pass of the 384 largest nearby opaque items (`GPUCullingSettings.occluders`). Survivors are compacted in
their original order (prefix sum, deterministic) and drawn with `drawIndexedIndirect`. Because the occluders come
from this frame and view, nothing visible can be culled and nothing pops in on camera turns (the reason the
two-phase "last frame's depth, then re-test" scheme of Wihlidal / Haar-Aaltonen wasn't needed; its cost is the occluder
pass when no prepass ran). `GPUCullingSettings` (`enabled`, off with `ENGINE_GPU_CULLING=0`; `occlusion`;
`occluders`; `occluderMinimumSize`), `SceneRenderer.gpuCullingStats` (read back a few frames late),
`supportsGPUCulling` (compute + storage buffers: Metal, Vulkan, WebGPU; WebGL 2 draws the CPU's batches).
Shadows, transparent, skinned and fur batches keep the CPU lists. **Draw distances** (EngineAssets/Rendering/
DrawDistance.swift): `DrawDistance {category, distance}` on an entity (building 1500, prop 250, foliage 700, scatter
120, character 300, detail 60 m by default in `DrawDistanceSettings`, the world's first one, with a `scale` for a view
distance slider) times `RenderQuality.drawDistanceScale` (low 0.5, medium 0.75, high 1, ultra 1.5); over the last
tenth the entity shrinks to nothing (no pop). **HLOD**: `HLODCluster {distance, hysteresis, version}` on a parent;
SceneRenderer+HLOD.swift merges its static descendants (not blending, swaying, fur, skinned or `MeshArray`) at their
coarsest `MeshLOD` level into one mesh per material / tint / shadow flags in the cluster's space (`HLODProxy`,
rebuilt when `version` changes); RenderPrep+HLOD.swift draws it instead of the members past the distance. Distance 0
(automatic) waits until every member reached its coarsest level (its last `MeshLOD` distance plus hysteresis plus
its radius), so the merged mesh looks exactly like the members did. GridMap chunks are clusters with a building draw
distance (`GridMap.hlod`, default on; GridMapImporter version 2). `RenderQuality.detailDistanceScale` (0.6 on low)
and `SceneRenderer.detailDistanceScale` bring `MeshLOD` and HLOD switches nearer. `RenderPrep.worldStats`
(`RenderPrepStats`) counts clusters, hidden members and entities past their draw distance. **Octahedral
impostors** (EngineMeshBuild/MeshBuildImpostor.swift `bakeOctahedral`, impostor.glsl, mesh_impostor.vert/.frag,
mesh_shadow_impostor.vert/.frag): a `.meshbuild` with detail levels (plants by default, anything with `"lod": true`)
gets as its last level 16 x 16 orthographic CPU-rasterized pictures of 64 texels over the upper hemisphere
(hemi-octahedral map, after Ryan Brucks' octahedral impostors), albedo + coverage and object-space normals + height in
alpha; drawn as one camera-facing card (2 triangles) that blends the three frames around the view direction with one
parallax step per frame, lit like any mask material, and turned toward the light in shadow passes. `"impostor":
"crossed"` keeps the old three crossed quads (plants only look right that way), `"none"` drops the level.
`MaterialAsset.impostor` / `Material.impostor`, `MeshGeometry.octahedralImpostor` / `isOctahedralImpostor`.
MeshBuildImporter version 20. Merged HLOD meshes keep each card's turn and scale. Editor: `HLODCluster`,
`DrawDistance`, `DrawDistanceSettings` in the component catalog (icons boxes, view, sliders-horizontal).
Demo scene `town`: a 729-house GridMap town (three mesh build houses, chunks of 6 x 6 cells) in an 890-tree forest
(the Gnarled Tree in 5 x 5 patches, each an `HLODCluster` with a foliage `DrawDistance`). `TOWN_VIEW=street|air|edge|house`,
`TOWN_DISTANCE`, `TOWN_BASELINE=1` (everything off, crossed impostors), `TOWN_GPU_CULLING=0`, `TOWN_OCCLUSION=0`,
`TOWN_HLOD=0`, `TOWN_DRAW_DISTANCE=0`, `TOWN_IMPOSTOR`, `TOWN_LOD_SCALE`, `TOWN_TREES`; the status line and log
give objects drawn (the screen pass's instances after every cull), HLOD clusters and draws.

Tests: `GPUCullingHLODTests` (7: Hi-Z layout, cull parameters, draw distance fade, component JSON, the impostor
mesh, the `impostor` key, an octahedral bake sees a box from every frame and its top from above);
`GPUCullingHLODGPUTests` (3, Metal and Vulkan: cubes behind a wall are occluded on the GPU and a cluster merges and a
cube past its draw distance goes; GPU culling leaves the picture pixel-identical; nine turned and scaled impostors
look the same merged as drawn one by one). `MeshBuildPlantTests`, `MeshBuildSpatialTests` expect the 2-triangle card.

Measured (Apple M5 MacBook Air, release, `ENGINE_VSYNC=0 ENGINE_OVERLAY=0`, 1280x720 window rendering at 2560x1440,
high quality, 4x MSAA, frame 200, median of 200 frames; "before" is `TOWN_BASELINE=1`). Objects drawn = instances the
screen pass draws:

| View | Backend | Objects before → after | Scene pass ms before → after | GPU cull ms | GPU total ms before → after |
|---|---|---|---|---|---|
| street | Metal | 2139 → 246 (8.7x) | 3.99 → 3.35 | 0.41 | 6.17 → 5.80 |
| street | Vulkan | 2139 → 246 (8.7x) | 3.25 → 3.31 | 0.17 | 4.75 → 5.05 |
| air (330 m) | Metal | 1357 → 493 (2.8x) | 4.21 → 4.46 | 1.48 | 6.34 → 7.50 |
| air | Vulkan | 1357 → 493 (2.8x) | 2.01 → 3.09 | 0.17 | 2.79 → 4.32 |
| edge | Metal | 2020 → 1293 (1.6x) | 4.26 → 4.41 | 1.20 | 6.52 → 7.85 |
| edge | Vulkan | 2020 → 1293 (1.6x) | 2.71 → 3.31 | 0.15 | 3.75 → 4.68 |

Chromium (Playwright's Chrome for Testing 1223, headless, `--enable-unsafe-webgpu`, wasm release, 1280x720, `low`,
rAF intervals over the last 600 frames of a 900-frame run): street 1330 → 258 objects (5.2x), air 1334 → 121 (11x);
WebGPU 60 fps in every view (mean 16.67 ms, p99 17.7 ms; GPU 2.5 ms street, 2.5 air, 4.2 edge), WebGL 2 60 fps
(no GPU culling there: 1038 objects in the street; GPU 4.9 / 2.3 / 4.1 ms). Popping: the HLOD switch is
pixel-identical (air view with and without clusters: 14 of 3.7 M pixels differ by more than 8/255, max 21); switching
the houses between level 2 and the impostor (`TOWN_VIEW=house TOWN_DISTANCE=130`, `TOWN_LOD_SCALE` 0.9 vs 1.1) changes
3.5% of the town's pixels with octahedral impostors against 11.5% with the old crossed quads; GPU culling on vs off
is pixel-identical.

Gaps (honest):
- On the M5 the per-pass GPU time doesn't drop: at 1440p with 4x MSAA this town is fill-bound, the octahedral
  impostor's fragment shader (nine texture reads, alpha-tested cards the size of the bounding sphere) costs more
  than the crossed quads it replaces (air view Vulkan scene pass 2.0 → 3.1 ms), and Metal's Hi-Z build measures
  0.2-1.5 ms run to run against 0.15-0.2 ms on Vulkan for the same work (the cull dispatch itself is 0.02 ms; the
  16 serial pyramid dispatches look like the cost). Objects and triangles drop; GPU time would on a geometry-bound
  scene or a weaker GPU. Not measured on an M1 Air or another integrated GPU than the M5.
- The 3x object target holds in the street (8.7x) and in the browser on low (5-11x) but not in the native air
  (2.8x) and edge (1.6x) views, where little is hidden and most of the town is near enough for full detail.
- Shadow passes, reflections and other views still use the CPU's lists (no GPU culling there); transparent,
  skinned and fur batches too. No two-phase (last frame's depth) occlusion; no GPU LOD selection; no meshlets.
- HLOD merges per material on the CPU the first frame a cluster is seen (a hitch for big clusters); merged meshes
  aren't instanced, so a far forest of identical trees is more draws (one per patch) than instancing them was.
  There are no merged-texture (atlas) proxies: a cluster of many materials stays many parts.
- Impostor cards use the cluster's up axis (members tilted off vertical look upright), only the upper hemisphere is
  pictured (views from below see the horizon frames), the bake is CPU-only (16 x 16 frames of 64 texels for each
  mesh build with detail levels: import time grows), and impostors don't sway in the wind.
- Draw distance categories are set by code or the inspector; terrain scatter and imported models don't get one
  by default, and GridMap chunks are always `building`.
- `WorldCellFiles.proxyBuilder` isn't connected: distant `.world` cells still show proxy boxes (2A).

### GPU profiler and memory budgets (`profiler.*`, `memory.*`, Roadmap 6C)

docs/Profiling.md. Every frame's per-pass GPU times (the backends' timestamps), draws, triangles and
GPU memory go into `Engine.gpuProfiler` (a 600-frame ring). The editor's Profiler panel shows a
timeline of stacked pass bars, draw, triangle and memory lanes, and a pass table. The Memory panel
lists memory by entry, with budget bars for a chosen platform. Tools in both the editor and the
game's MCP server: `profiler.capture`, `profiler.top`, `profiler.compare` and `profiler.list`
(editor only); `memory.get`, `memory.check` and `memory.setBudget` (editor; the game has
`memory.get`). `profiler.compare {"before": "x"}` captures the new frames itself, so one call names
the pass that got slower. GPU memory is counted by the backends per kind (`GPUMemory`: buffer,
texture, renderTarget, transient). Assets are estimated by type (`AssetMemoryEstimate`), and
`MemoryTracker.register` adds per-system entries. Budgets live in `Project.json` `memory.budgets`,
per platform over `default`. Imports warn when an asset goes over budget. `Editor --memory-check`
(estimated) and `GameRunner … --memory-check` (measured) exit with code 3 when a budget is over.
Tests: `GPUProfilerTests`, `MemoryBudgetTests`, `ProfilerToolsTests`.

Gaps (honest):
- Per-pass times on all four GPU backends. WebGL 2 times passes only with
  `EXT_disjoint_timer_query_webgl2`, and WebGPU only with `timestamp-query`. The null backend has no
  times, so a capture there is marked `timed: false`.
- The WebGPU and WebGL 2 memory counting compiles only for WASI. It wasn't built or run in a browser
  in this change.
- `cpu.process` is nil on Windows (no `K32GetProcessMemoryInfo` call yet) and in the browser.
- Swapchain images and memoryless (lazily allocated) attachments aren't counted. Vulkan counts the
  memory requirements of images but the requested sizes of buffers. Asset sizes are estimates, and
  audio counts its file size, not the decoded samples.
- In the editor, the editor's own UI passes and memory are part of the numbers. There is no
  per-system CPU attribution beyond what registers with `MemoryTracker` (nothing does yet).
- A capture in a paused or hidden editor waits for frames (the game's MCP capture times out after
  frames/5 + 20 s; the editor's doesn't).
- No GPU-side breakdown inside a pass (no per-draw timing), and no CPU timeline merged into the
  panel (the debug overlay's `ProfilerTimeline` stays separate).

### Localization and the Strings Builder (`.strings`, `Localization.current`, Roadmap 4C)

A `.strings` file is a string table: `baseLanguage` (default "en"), `languages`, `fonts` (a fallback
font per language, a path under `Assets/`) and `strings`, each `{key, comment, values}` where a
value is text or plural forms (`{"one": "{count} item", "other": "{count} items"}`). Text uses
`{name}` placeholders. `StringTable` (EngineAssets) decodes, edits (`StringTableEdit`), checks
(`validate`: bad language codes, duplicate keys, plural forms a language lacks or doesn't use,
placeholders a translation drops or adds, untranslated strings per language, missing fonts) and
converts to CSV (`StringTableCSV`, RFC 4180 quoting: commas, quotes and newlines in cells; plurals
as `key#one` rows; merge or replace on import, new language columns are added).

At runtime `Localization.current` (EngineCore) holds every table merged. `text(key, count:,
arguments:)` looks a key up in the language's fallback chain (`pt-BR` → `pt` → the base language),
picks the plural form with the CLDR rules (`PluralRules`: 19 rule families; unlisted languages use one/other,
operands n/i/v/f/t so "1.0" is plural in English), and fills placeholders. `setLanguage` switches at
runtime and notifies listeners (`onChange`); with no language set, the system's preferred language
is matched (`ACRO_LANGUAGE` overrides; the web uses "en"). Strings `add`ed from code sit in their own
source and win over files, which reload on import. `World.addLocalizationSystem` (added by scene
playback and the editor's play mode) loads the tables and follows reimports; `KeybindNames` looks
its key names up there too.

Builder hooks: Dialogue lines' and options' `key` show the key's text (DialogueRunner uses
`Localization.current` when no `localize` closure is set); UI Builder widgets take a `textKey`
(labels, buttons, bars, toggles; `{value}` placeholders in the translation still bind, and the view
redraws when the language changes); Timeline has a `subtitle` track kind (`text`, `key`, `speaker`,
`duration`; `TimelinePlayer.subtitle`, shown by `GameUILayer` at the bottom of the screen unless
the player turned subtitles off). The Dialogue, UI and Timeline checkers warn "localization: …" for
keys no table has and keys untranslated into a table's languages, only when the project has a
string table.

Fonts: `Font.localization` (default `.current`) puts the current language's fallback fonts (from
the tables' `fonts`, its whole fallback chain) ahead of the bundled fallbacks, so a Japanese font
draws kanji the main font lacks in Japanese while Chinese keeps its own. Fonts are appended, never
removed, so glyph atlas pages stay valid across switches. `TextImage` (EngineText) draws text into
an `Image` on the CPU from the SDF atlas, for previews without a GPU.

Editor: the Strings tab (a row per key with a cell per language, untranslated cells marked, plural
forms, filter and Untranslated toggle, languages and fonts, the preview language, CSV import and
export, problems) and tools `strings.new`, `get`, `set`, `edit`, `open`, `preview` (a PNG of the
table as each language draws), `export`, `import`, `language` (what play mode and previews show),
`check` (keys used by every `.dialogue`, `.ui` and `.timeline` against the tables: missing,
untranslated, unused) and `examples`. Tests: `LocalizationPluralTests`, `LocalizationLookupTests`,
`StringTableTests`, `StringTableAssetTests`, `LocalizationFontTests`, plus cases in `DialogueTests`,
`TimelineTests`, `UIBuildTests`; editor `StringsToolsTests`.

Gaps (honest):
- No complex text shaping or bidi: Arabic and Indic scripts draw as unjoined glyphs, and right to
  left text draws left to right.
- Language fonts aren't cooked into asset packs (`fontFileURL` is nil in a pack), so cooked games
  use the bundled fallbacks only.
- A dialogue line already on screen keeps its text when the language changes (the next line is
  translated); UI layouts and subtitles update at once.
- No number, date or list formatting per language; `{count}` is written as the number.

### Game UI and accessibility kit (menus, save slots, subtitles, color vision, Roadmap 5C)

**Menus and save slots.** New UI Builder presets `mainMenu` (title, Continue, New Game, Load Game,
Settings, Quit; the version in the corner), `pauseMenu` (Resume, Save Game, Load Game, Settings,
Main Menu, Quit) and `saveSlots` (the slot list with scene, date and play time; Save / Load,
Delete, a new-save name prompt and overwrite / delete confirmations), plus settings pages
`graphicsSettings`, `audioSettings` and `accessibility` that the `settings` screen opens from its
buttons (Back returns to it). `GameMenus` (EngineGameUI, `world.gameUI!.menuController`) answers
their `menu.*` and `saves.*` events from any layout on the layer, so a title scene needs only a
`UILayoutPlayer` with its main menu, and keeps their values current (`menu.canContinue`,
`saves.rows`, …; UIBuildMenus.swift lists them). `GameUILayer.showMainMenu`, `showPauseMenu`,
`showSaveSlots(saving:)`, `resume`; `menus` (`GameMenuSettings`: title, version, New Game and Main
Menu scenes, whether the pause menu stops game time, whether Esc opens it, project layouts to use
instead of the presets). Saving writes `SaveGames` slots with the scene, the play time and
`saveState` (the game's own data) besides the Saveable entities; Continue loads the newest slot.
`ScenePlayback` (GameRunner, exported games) wires `loadScene`, `loadSave`, `quit` (not on the
web) and `saveGames`, and carries the menu settings and play time across scene loads; a save is
applied after its scene loads.

**Project UI style.** `ProjectRuntimeSettings.ui` (`UIBuildStyle`: `theme`, `colors`,
`fontSize`; validated) styles every menu and settings screen at runtime and the presets the editor
makes (`UIBuild.styled`). The high-contrast theme (`UITheme.withHighContrastColors`: black panels,
white text and borders, yellow accent) replaces any layout's colors when the value
`uiHighContrast` is true; the settings' High-contrast switch sets it on every layout.

**Settings applied.** `GameSettings` gained render scale, vsync, brightness, captions, subtitle
size, background, speaker colors and duration, colorblind mode and strength, and high contrast.
The layer applies them as they change (`applySettings`): UI scale and theme, audio volumes,
subtitles, `PlayerDisplaySettings.current` (the colorblind filter and brightness) and, through the
host's `applyGraphics`, quality, render scale and vsync (`GameSettings.apply(to: engine)`).

**Subtitles and captions.** `GameSubtitles` (`world.gameUI!.subtitles`) draws the lines at the
bottom of the screen in the player's style (`SubtitleStyle`: size, background opacity, speaker
colors; a caption's side arrow shows where it came from). Sources: Timeline `subtitle` tracks,
dialogue conversations with `DialoguePlayer.subtitles` on (lines advance after a reading time,
about 3.3 words a second times the player's duration; choices still open the box) and sound
effects: a `.sfx` file's `caption`, `captionKey` (localized) and `tags` ("[Explosion]" from the
first tag when there is no caption) show while an emitter plays it within `captionRange`, if the
player turned captions on. `captionTags` limits captions to some tags; `caption(_:)` shows one from
code.

**Color vision.** `ColorblindMode` (protanopia, deuteranopia, tritanopia) and `ColorVisionFilter`
(EngineCore): Machado 2009 simulation and daltonization correction as one 3x3 matrix applied at
the end of the tonemap pass (no extra pass), mixed by strength. Post-process settings gained
`colorblind`, `colorblindStrength` and `colorblindSimulate`; the player's choice
(`PlayerDisplaySettings.current`) wins over the scene's. The CPU mirror (`apply`) is tested
against Metal and Vulkan output. Editor: View > Simulate Colorblindness shows the Scene view as
each deficiency sees it (also `view.scenePostFX {colorblind}`).

**Input.** Hold or toggle per action, `KeybindTiming` (long press, double tap, repeat, reaction
scale) and one-handed layouts, saved per player with the keybind overrides: see docs/Gameplay.md
"Keybinds". The `accessibility` page sets them.

**MCP and UI Builder.** New tools `gameSettings.get`, `gameSettings.set` (the player's settings,
clamped, applied to the running game) and `gameMenu.show` (open any menu or settings page in play
mode); `input.bindings.get/set` report and set `pressModes`, `timing` and `layout`; `uiLayout.new`
takes the new presets and applies the project's UI style; the UI Builder's preview has a High
Contrast switch. Play mode uses the project's UI style. Docs: docs/Gameplay.md "Keybinds", editor
docs/Builders.md "Menus, save slots and accessibility".

Demo: `Demo --scene menus5c` (samples), with `MENUS5C_SCREEN=main | pause | saves | graphics |
audio | accessibility | none`, `MENUS5C_CONTRAST=1`, `MENUS5C_COLORBLIND=<mode>`,
`MENUS5C_SIMULATE=1`, `MENUS5C_SUBTITLES=<size>`; screenshots (Metal) in
docs/images/menus5c-main-menu.png, menus5c-accessibility-high-contrast.png and
menus5c-deuteranopia-simulated.png.
Tests: `ColorVision5CTests`, `SoundBuildCaption5CTests`, `ui5c…` cases in `KeybindTests`,
`PostFXGPUTests`, `DialogueTests`, `GameUILayerTests` and `UIBuildTests`; editor
`GameUI5CToolsTests` and `ui5cSceneViewSimulatesColorblindness`.

Not done:
- The editor's Game view doesn't run the post pass, so the player's colorblind filter shows only
  in GameRunner and exported games (the Scene view's simulation works). Editor play mode wires the
  menus but not `loadScene` / `saveGames`: there New Game only closes the menu and the save
  screen lists no slots.
- Save slot thumbnails and autosave timers (cloud saves came with Roadmap 7C); resolution and window mode settings;
  remapping gamepad axes.
- Captions follow emitters the layer can see (`AudioEmitter` with a `.sfx` clip); sounds played
  straight through `AudioEngine` need `caption(_:)`.
- GameRunner takes only `runtime.ui` (and, since 7C, `runtime.achievements` and `runtime.steam`) from the project's runtime settings.
- Subtitles don't wrap per speaker color (the speaker's name is colored, the rest is white) and
  have no positional placement beyond the left / right arrow.

### Weapons and projectiles (`.weapon`, `Weapon`, Roadmap 6B)

`.weapon` files (EngineGameplay/Weapons, every key optional; `WeaponDefinition`, `WeaponImporter`):
a fire mode (`semi`, `burst` with `burst.count` / `interval`, `auto`, `charge` with `charge.time`,
`minimum`, `damage` and `minSpeed` multipliers), `fireRate` (rounds per minute), `pellets`,
`delivery` (`hitscan` rays `range` long, or `projectile`: a dynamic sphere body with `speed`,
`gravity`, `radius`, `mass`, `lifetime`, `explosionRadius` and continuous collision), `damage`
(amount, damage type, knockback, distance falloff), a `recoil` pattern (per-shot [up, right] kicks,
a looping tail, vertical and seeded random horizontal kick, recovery after a delay, a string reset
time) and `spread` (a cone that blooms per shot and recovers, times `aiming` and `moving`, fixed
pellet offsets for shotguns), `ammo` (magazine, rounds per shot, an inventory `item` as the reserve
or the component's count, reload time, whole-magazine or one-at-a-time reloads, auto reload), and
hooks: `effects` (muzzle, tracer and impact VFX, fire / reload / empty / charge sounds, the muzzle
entity's name) and `aim` (an IK node on the wielder's Animator, made from `bones` when missing).
Problems are warnings at import (impossible numbers, settings for another mode, sounds used as
VFX, missing assets). `WeaponExamples`: pistol, assault rifle, burst rifle, pump shotgun, sniper
rifle, longbow, rocket launcher, railgun.

Runtime: `WeaponRuntime` is a value stepped by time with no world access, so a server, a predicting
client and tests run the same code; every random part of a shot comes from a hash of the seed, the
shot number and the pellet, so the same seed and presses give the same shots. In a world:
the `Weapon` component (a `.weapon` path, else the weapon of the item equipped in `slot` or
mainHand / ranged / offHand; `reserve`, `aimHeight`, `playerInput`, `useCamera`, `seed`),
`World.setTrigger`, `aimWeapon`, `setWeaponStance`, `reloadWeapon`, `fireWeapon` (one shot now,
with optional rewound hurtboxes), `weaponStatus`, `equippedWeapon`, `updateWeapons` and
`world.weapons` (`WeaponState`: definitions, runtimes, projectiles in flight, the `WeaponEvent`
log). Hits go through `World.applyDamage` with the hurtbox's region multiplier (head shots), so
resistances, teams, hit effects, ragdolls and the combat log all apply. **Weapons are items**: an
item table's `weapon` column (`ItemDefinition.weapon`) names a `.weapon`; equipping the item in a
hand or ranged slot arms the wielder (its visual hangs on the bone as any equipment), each item
instance keeps its own magazine across swaps, and reloads take the `ammo.item` from the bags.

Play mode: the "weapons" system (`WeaponSystem`, `world.gameplay?.weapons`, in `addGameplay`)
reads `fire` / `aimDownSights` / `reload` (left / right mouse and R; the triggers and east button
on a gamepad) for `playerInput` wielders aiming through the camera's crosshair, installs a physics
raycast for hitscan and spawns projectile bodies with `RigidBody.continuous` (a 600 m/s round stops
at a 5 cm wall: `Weapons6BTests`), plays the muzzle, tracer, impact and sound hooks (a client's own
shots at once), and drives the aim IK node.

Networking (`NetGameplayServices.weapons`, EngineNet/Net/WeaponNet.swift): server-authoritative.
The client mirror predicts its own shots (ammo, recoil, spread and muzzle effects at any latency)
and sends `WeaponFireRequest` with its aim and its view time (`NetClient.renderTime`, in the clock
of the new `NetServer.time`); `NetWeaponServer` checks the shot (cooldown within a jitter
tolerance, ammo, an origin near the shooter) and tests hitscan against hurtboxes rewound to that
view time (**lag compensation**: up to `maxRewind` 0.5 s, blended between recorded ticks), replies
`WeaponFireReply` (a refusal resets the client's magazine and shot count) and sends
`WeaponEventsMessage` to the clients the shooter is relevant to. With 100 ms latency each way a
shot at a target strafing at 8 m/s hits with the rewind and misses without it (`Weapons6BTests`).

Tools, tab and scripts: `weapon.new`, `.get`, `.set`, `.edit`, `.open`, `.preview`, `.examples`
and the Weapon tab (the editor's docs/Builders.md); Visual Script nodes Set Trigger, Fire Weapon,
Aim Weapon, Reload Weapon, Set Weapon, Get Weapon and the events On Weapon Fired, On Weapon Hit,
On Weapon Reloaded. Demo: the samples' firing range (`Weapons6B`).

Gaps (honest):
- Projectiles aren't lag compensated (they fly in the server's present), and a client mirror
  doesn't predict projectiles in flight, only the shot.
- No per-weapon animation (fire / reload clips are left to the Animator's own triggers) and no
  attachments, scopes or weapon wear.
- The aim IK node is added with default settings when missing; tune it in the Animation Graph.

### Achievements, stats and Steam (`Achievements`, `EngineSteam`, Roadmap 7C)

**Achievements and stats** (EngineGameplay, docs/Gameplay.md "Achievements, stats and Steam"),
independent of any store: defined in a Data Table (`Data/achievements.table`,
`runtime.achievements.table`; `AchievementTable`: id, name, description, `nameKey` /
`descriptionKey` for `Localization`, icon, locked icon, hidden, a stat and threshold or a manual
unlock, Steam name, order; `AchievementTable.validate` for what a plain table can't check).
`Achievements` keeps unlocks and stat values (`AchievementRecord`), raises unlocked, synced,
progress and reset events, saves at once on unlock and every `saveInterval` for stats, through
`SaveGameAchievementStore` (the `_achievements` save slot; slots starting with `_` are system
slots that `SaveGames.list()` leaves out). `world.achievements` holds it; `ScenePlayback` makes it
from the project's table and keeps it across scenes; editor play mode keeps it in memory. Visual
Script: Unlock Achievement, Add to Stat, Set Stat, Get Stat, Achievement Progress, On Achievement
Unlocked, On Achievement Progress. **Unlock toast**: the `achievementToast` UI Builder preset (or
`runtime.achievements.toastLayout`), shown one at a time by `GameUILayer.achievementToasts`.

**Cloud saves.** `SaveGames.cloud` (`SaveGameCloud`) mirrors saves and deletes, and `syncCloud()`
merges both sides at startup (later `savedAt` wins; damaged cloud copies are reported, never
downloaded; a refused write keeps the local save).

**Steam** (`EngineSteam`, re-exported by `Engine`): `SteamworksBackend` loads the Steamworks
flat API at run time (dlopen / LoadLibrary; no SDK file in the repository or the build), and
`Steam` runs it for a game: achievements and stats sync (`SteamAchievements` as an
`AchievementPlatform`), Steam Cloud behind `SaveGames` (`SteamCloudSaves`), rich presence per scene,
the overlay's callbacks (the pause menu opens), Steam's shutdown, Steam Input, the Deck's UI scale
and floating keyboard, and Steam's language as the preferred one. On with `runtime.steam`
(`enabled`, `appID`, `cloudSaves`, `richPresence`, `pauseOnOverlay`, `restartThroughSteam`,
`steamInput`); `ScenePlayback.startSteam()` in GamePlayer and GameRunner; `ACRO_FAKE_STEAM=1` uses
`FakeSteamBackend`, the in-memory backend the tests use.

**Export.** `steam_appid.txt` beside exported executables when Steam is on (development runs);
`steam.depots` / `game.build {steam: true}` lay out `Build/steam` for `steamcmd` from
`build.steam` (app and depot IDs, description, branch): `scripts/app_build_<app>.vdf`, a
`depot_build_<depot>.vdf` per platform, `content/<platform>/` and a README with the command
(`SteamDepots`, `GameExporter.steamDepotPlan`). The redistributable comes from `STEAMWORKS_SDK`.
Nothing runs steamcmd or uploads.

**MCP.** `achievements.new`, `achievements.get`, `achievements.unlock`, `achievements.setStat`,
`achievements.reset`, `steam.depots`; `settings.setProject` takes `runtime.achievements`,
`runtime.steam` and `build.steam`; `game.build` takes `steam`.

Demo: `Demo --scene steam7c` (samples): coins counted as a stat, unlock toasts, a fake Steam with
its stored stats, rich presence and cloud files in the status line (`STEAM7C_RATE`,
`STEAM7C_UNLOCK=<id>`, `STEAM7C_DECK=1`). Tests: `Achievements7CTests`, `SteamExport7CTests`; editor
`Achievements7CToolsTests`.

Not done:
- No real Steamworks SDK was available while building it: the flat API calls follow the SDK's
  headers (1.58+, with fallbacks to older interface versions) but haven't run against the client.
- Steam Input runs with gamepad emulation; the export doesn't write an action manifest from the
  keymap, and the game doesn't read Steam Input actions or glyphs.
- No achievements tab or list screen (players see the Steam overlay's); hidden achievements only
  matter to tools. Leaderboards, workshop, DLC checks and microtransactions are out (lobbies: see
  "Lobbies, NAT punch-through and relays").
- macOS depots take the build for this Mac's architecture (no universal binary). On Windows a game
  module can't call EngineSteam directly (it lives in Engine.dll without exported symbols);
  `ScenePlayback` drives it.

### Screen-space GI, AO and reflections (`ambientOcclusion`, `screenSpaceGI`, `screenSpaceReflections`, Roadmap 8A)

Three post-process settings (`PostProcessSettings`, so `.postfx` files, a scene's post-process
component, `PostFXVolume` blending, the Post-FX tab, the Inspector and the `postfx.*` tools all
have them), each off by default with an intensity and a reach:

- `ambientOcclusion`: GTAO (XeGTAO's horizon integration) with a bent normal.
  `ambientOcclusionIntensity` (0..4, a power on the visibility) and `ambientOcclusionRadius` (m).
  It darkens the ambient diffuse light (Jimenez's multi-bounce fit, so bright surfaces lose less)
  and the ambient specular through a cone around the bent normal.
- `screenSpaceGI`: one bounce of last frame's lit image, traced in screen space (cosine-weighted
  rays), denoised and accumulated over frames. Rays that leave the screen, miss or hit a back face
  fall back to the probes (the irradiance volume, or the sky's ambient), weighted by the fraction
  that missed. `screenSpaceGIIntensity` (0..2), `screenSpaceGIDistance` (m).
- `screenSpaceReflections`: a mirror ray with binary refinement, a sharp and a blurred level the
  lit shader mixes by roughness, faded out toward `screenSpaceReflectionsMaxRoughness`; where the
  trace misses (or leaves the screen) the reflection probes (3A) take over.
  `screenSpaceReflectionsIntensity` (0..1), `screenSpaceReflectionsDistance` (m).

Quality: `RenderQuality` gives the slices and steps of the occlusion, the rays and steps of the
indirect light and the reflection's steps; all are 0 on **low**, which turns the effects off.
Below ultra the passes run at half resolution (`screenSpaceHalfResolution`). `ENGINE_SCREEN_SPACE=0`
turns them off on any preset.

How it runs (SceneRenderer+ScreenSpace.swift): before the scene pass, compute passes at the grid
resolution rebuild normals from the shared depth prepass ("screen space prep"), trace "ssao",
"ssgi" and "ssr" (both read last frame's lit HDR image, which "ss history" downsamples after the
scene pass), then "screen space denoise" (a depth-, plane- and normal-aware Gaussian, 3x3 for the
occlusion and 5x5 over every second texel for the indirect light, plus temporal accumulation
validated by the distance from last frame's eye) and "ssr blur" (the sharp and blurred levels).
They write a record of seven words per texel to a storage buffer the lit mesh shaders read
(storage slot 4, binding 28; screen_space.glsl): four bilinear taps around the pixel, counting only
those at the fragment's distance, folded into the ambient term after the probes. Planar
reflections and the WebGL 2 shaders (`NO_CONTACT_SHADOWS` implies `NO_SCREEN_SPACE`) leave it out.
`SceneRenderer.screenSpaceStatus` says what ran and at what size. Metal and Vulkan render the same
image (the post shaders filter by hand with texelFetch).

GPU cost (2026-12-12, Apple M5 MacBook Air, demo `screenspace8a` at 2560x1440 with 4x MSAA, grid
1280x720, `ENGINE_VSYNC=0`, mean of 300 frames from `ENGINE_GPU_PROFILE`; another Swift build was
running on the machine, so Metal's times in particular are noisy; ms):

| Pass | Vulkan high | Vulkan medium | Metal high | Metal medium |
|---|---|---|---|---|
| screen space prep | 0.12 | 0.13 | 0.36 | 0.36 |
| ssao | 2.05 | 1.13 | 4.17 | 2.09 |
| ssgi | 4.10 | 1.69 | 5.70 | 2.29 |
| ssr | 1.53 | 1.35 | 2.11 | 1.76 |
| screen space denoise | 2.49 | 2.53 | 3.48 | (about the same as high) |
| ssr blur | 1.86 | 1.90 | 2.59 | 2.44 |
| ss history | 0.02 | 0.01 | 0.39 | 0.44 |
| total of the passes | 12.2 | 8.7 | 18.8 | about 13 |

The record read in the lit shader added 2.2 ms to the scene pass on Vulkan (10.0 to 12.2 ms with
all three on, high). The whole frame's GPU time on Vulkan high went from 12.4 ms (effects off) to
26.5 ms. Halving the denoiser's occlusion taps (5x5 to 3x3) and the reflection blur's taps (offsets
0, ±1, ±3, ±5) took about 2.3 ms (Metal) off before these numbers. Ultra runs at full resolution:
about four times these.

Demo: samples `screenspace8a` (a room with a sunlit red wall, a glossy floor, an irradiance volume
and a reflection probe); `SS8A_AO=0`, `SS8A_GI=0`, `SS8A_SSR=0`, `SS8A_PROBES=0` (`SS8A_ALL=0`),
keys O, G, R, P. Tests: `ScreenSpace8ASettingsTests` (quality levels, settings round trip and
warnings, volume blending, shader sources) and `ScreenSpace8AGPUTests` (status, the crease
darkening, red bounce light on a white floor, a block mirrored in a glossy floor; Metal and Vulkan).

Gaps (honest):
- Too slow for low-end GPUs at 1440p (above). Depth lives in a storage buffer, not a texture with
  mips, so the traces don't use a hierarchical-Z march; that, fewer GI rays with more temporal
  reuse, and quarter-resolution GI are the next steps.
- Normals come from depth, so normal maps don't change the traces or the bent normal (they do
  change the shading that reads the record).
- A faint fine dither from the half-resolution noise is visible on flat, evenly lit surfaces.
- The reflections have no temporal filter; the GI's second and later bounces come only through
  feedback (last frame's image already holds this frame's indirect light).
- The occlusion also darkens the indirect light's probe fallback; skin (`mesh_skin*`) doesn't
  read the record; editor `renderView` views (Scene view, Post-FX tab preview) don't run the
  passes, only game cameras do.
- Off on WebGPU and WebGL 2 (WebGPU's WGSL compiles; it wasn't run in a browser).

### Project style (`Project.style`, `style.*`, Roadmap 9C)

One file gives a project one look: `Assets/Project.style` (`ProjectStyle`, every key optional;
docs/Builders.md › Project style). Named palettes and per-category palettes (a mesh build part's
look name or "metal", a character's regions, "hair", "cloth", "terrain", "water", "sky"), colors
`free`, `range` (HSV saturation and value clamped) or `palette` (OKLab nearest), a roughness range,
a metalness policy (any, binary, none), edge wear for mesh build look parts without one, a texel
density, pixel art settings (pixels per unit, `paletteLock`, pivots on whole pixels),
`applyOnImport` and `exclude` (the per-asset opt-out). Presets: realistic, stylized
(hand-painted), lowPoly (flat), pixelArt. Its importer warns about unknown keys and presets, bad
ranges and palette colors outside the ranges.
Hooks: each builder file type lists its styled fields once (`ProjectStyled.visitStyle`,
EngineAssets/Assets/ProjectStyle+Builders.swift; `ProceduralTexture`'s in
EngineMeshBuild/ProjectStyleCheck.swift), and its importer calls
`ImportContext.applyProjectStyle(to:)` after decoding: the Mesh Builder (and character
attachments), plain `.material`s, `.proctex`, `.character`, `.groom`, `.cloth`, `.terrain` (layer
colors; an automatic `albedoSize` bakes at the texel density), `.path`, `.sprite` and `.tilemap`
(also `AssetDatabase.spriteSheet` and `tilemap(_:)`, which games read). Mesh build look textures
are generated at the power of two closest to the texel density over their `lookScale`. The style
is read as an import dependency, so editing it reimports what it styles; the importers' versions
were bumped so existing caches record it. Cooked games ship the style (`shippedAsWritten`).
The check: `AssetDatabase.styleCheck` reports each value the style changes (`StyleIssue`: asset,
field path, rule, severity, message, file value, fix), `styleFixes` writes the fixes into the
files' JSON at those paths; the editor's `style.get`, `style.set`, `style.check`, `style.apply`
(one undo step for any number of files) and `style.presets`, and Settings › Project › Style
(preset, summary, Check Style, Apply to All Assets). Both templates have a style and match it
(samples `TemplateStyle9CTests`).
Not done: the engine has no toon or outline shading, so the style has no settings for them;
water and weather profiles are only checked (nothing is generated from them at import, and the
runtime reads their files); VFX, skies, UI layouts, decals, imported glTF / OBJ models and image
textures aren't styled (no palette quantization of images, no texel density of imported meshes);
texel density of `worldUV` textures is checked and fixed by `style.apply` but not applied on
import, and textures on non-`worldUV` UVs aren't measured; mesh build `glow`, `paint` colors and
look parts left at the default color (the look's own) aren't snapped; scene values (lights,
`Sprite` tints, material overrides, sprites placed off the pixel grid) aren't checked; palette
snapping is nearest-color only (no ramps that keep a part's shading); the Style section has no
palette editor (palettes are edited with `style.set` or in the file); `style.apply` rewrites the
fixed files with the builders' formatting (pretty, sorted keys).

## Follow-ups

Connections between builders: all of the 0.15.0 list is done in 0.16.0 (`.sprite` tile sets,
`.ui` dialogue boxes, a Timeline dialogue track, Visual Script nodes for the builders, graph
materials on terrain layers and decals, retargeted glTF character clips and one clip loader).
The Visual Script nodes still open after 0.16.0 (`PathFollower`, `world.gameUI`, `world.findPath`,
timeline `holdFade` and dialogue keys, `DialoguePlayer.uiLayout`) were added in 0.19.

Agent playtesting (docs/Playtesting.md) checks builders' demo scenes and templates: record a
session with `playtest.start` … `playtest.save`, commit the `.playtest.json` next to the project
and run `GameRunner <module | none> --playtest <folder>` in CI. `input.action` presses the input
actions visual script graphs declare (`actions`), so graphs that read input should declare them
rather than read keys directly. Not done yet: screenshots in headless runs (nothing renders), image
assertions, and recording edits made to the live world (`component.setField`).

Engine gaps the builders ran into:

- 2D physics reads each collider's own `Transform` and ignores parents, so a placed tilemap
  keeps its colliders at the origin (`world.spawnTilemapColliders(map, at:)` works around it). Fixed in 0.16.0.
- No runtime game UI layer: GameRunner and built games show layouts and the dialogue box only
  when game code adds them. Added in 0.16.0 (`world.gameUI`).
- The cooker misses files referenced by path: layout images, timeline sounds and effects by
  path, and tilemap JSON. Fixed in 0.16.0 (`CookPlan.pathReferences`, `keepsSource`), except
  `.dialogue` references and components naming a layout or path by plain path, fixed in 0.19
  (`.dialogue` ships as written and follows references; scenes and prefabs follow plain paths).
- No navigation mesh (0.16.0 adds a grid navigator, `world.findPath`); the Tag component is
  added in 0.16.0.
- `asset.import` over MCP stdio hung on its reply when the source file was inside the project
  folder. Rechecked in 0.19 (stdio, headless and windowed): replies in under half a second; the
  0.16.0 per-frame load pump fixed it.
- Builder color fields showed sRGB file colors as linear. Fixed in 0.19 with `FieldHints.srgb`
  (Mesh Builder part color and glow, Path profiles and pieces, terrain layers, procedural textures,
  Timeline fade keys, Tilemap and VFX backgrounds, character recolors); Character's proxy
  conversion stays.
- Failing on main: `ParityTests.everyUIElementRunsACommandThatIsATool` (fixed in 0.17: the
  console's Copy button runs `log.read`); `MCPToolSchemaTests.subscribedResourcesReportUpdates`
  depended on the wall-clock resource-check throttle and is deterministic since 0.19
  (`EditorMCP.resourceCheckInterval`).
- Every builder tab was checked in the running editor in 0.16.0; panels behind a selection were
  checked by tests only. `builder.select` (0.19) selects inside the Mesh Builder, Animation Graph,
  Behavior Tree, Dialogue and Visual Script tabs; the other tabs don't take part yet.
