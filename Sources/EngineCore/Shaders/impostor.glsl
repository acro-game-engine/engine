// Octahedral impostors (`Material.impostor`, MeshGeometry.octahedralImpostor, baked by
// EngineMeshBuild/MeshBuildImpostor.swift), shared by mesh_impostor.vert and mesh_shadow_impostor.vert.
// Not compiled on its own; rerun Scripts/compile-shaders.sh after editing it.
//
// After Ryan Brucks' octahedral impostors (shaderbits.com, "Octahedral Impostors", 2018): the
// object is pictured from G x G directions spread over the upper hemisphere with a hemi-octahedral
// map (each grid point a direction, the atlas cell at that point its picture). At draw time a card
// faces the viewer; the view direction picks the grid cell it falls in, and the triangle of that
// cell's corners it falls in gives three frames and their barycentric weights. Each frame is read
// where the card's point projects onto that frame's picture plane (an orthographic projection
// along the frame's direction), and the three are blended, so turning around the object cross-fades
// between pictures instead of snapping from one to the next. The normal atlas's alpha holds each
// texel's height toward its frame's viewer above the picture plane (in radii, * 0.5 + 0.5): the
// fragment stage moves each frame's lookup along the view ray to that height (one parallax step,
// `impostorParallax`), so features off the center plane (a house's front, a tree's near branches)
// line up between the three frames instead of showing three times.
//
// The impostor mesh is one quad whose vertices all sit at the object's center:
//   position: the center (model space), normal: x the bounding radius, y the grid size G, z 1;
//   uv: the corner (-1 or 1 along the card's right and up); tangent: xyz the object's x axis
//   (merged HLOD meshes keep each member's turn there; the object's up is the model's y axis).

// The direction (y up, y >= 0) of a point g in [-1, 1]^2 of the hemi-octahedral square.
vec3 impostorDirection(vec2 g) {
    float a = (g.x + g.y) * 0.5, b = (g.x - g.y) * 0.5;
    return normalize(vec3(a, 1.0 - abs(a) - abs(b), b));
}

// The point of the hemi-octahedral square for direction d (below the horizon: on it).
vec2 impostorSquare(vec3 d) {
    d.y = max(d.y, 0.0);
    d /= max(abs(d.x) + abs(d.y) + abs(d.z), 1e-6);
    return vec2(d.x + d.z, d.x - d.z);
}

// Where the point p (model space around the center, in radii) lies in the picture of grid cell
// `cell` (0...1 inside it, y up; unclamped, so it interpolates linearly across the card).
vec2 impostorFrameLocal(vec2 cell, vec3 p, float G) {
    vec3 d = impostorDirection(cell / (G - 1.0) * 2.0 - 1.0);
    vec3 r = d.y > 0.999 ? vec3(1.0, 0.0, 0.0) : normalize(cross(vec3(0.0, 1.0, 0.0), d));
    vec3 u = cross(d, r);
    return vec2(dot(p, r), dot(p, u)) * 0.5 + 0.5;
}

// The frame of cell number `index`: its direction (toward its viewer), right and up.
void impostorFrameAxes(float index, float G, out vec3 d, out vec3 r, out vec3 u) {
    float k = floor(index + 0.5);
    vec2 cell = vec2(k - G * floor(k / G), floor(k / G));
    d = impostorDirection(cell / (G - 1.0) * 2.0 - 1.0);
    r = d.y > 0.999 ? vec3(1.0, 0.0, 0.0) : normalize(cross(vec3(0.0, 1.0, 0.0), d));
    u = cross(d, r);
}

// `local` (the card point p's place in frame `index`) moved along the view ray (v, object space,
// toward the viewer) to the surface at `height` (the atlas's, -1...1 radii) in that frame.
vec2 impostorParallax(float index, vec2 local, vec3 p, vec3 v, float height, float G) {
    vec3 d, r, u;
    impostorFrameAxes(index, G, d, r, u);
    float t = (height - dot(p, d)) / max(dot(v, d), 0.25);
    return local + t * vec2(dot(v, r), dot(v, u)) * 0.5;
}

// The atlas coordinates (v down) of `local` in the cell numbered `index` (row * G + column).
vec2 impostorAtlasUV(float index, vec2 local, float G) {
    float k = floor(index + 0.5);
    vec2 cell = vec2(k - G * floor(k / G), floor(k / G));
    local = clamp(local, vec2(0.004), vec2(0.996));
    return (cell + vec2(local.x, 1.0 - local.y)) / G;
}

struct ImpostorCard {
    vec3 world;      // the corner's world position
    vec3 facing;     // unit, from the center toward the viewer
    vec3 right;      // the card's right (world)
    vec3 axisX, axisY, axisZ;  // the object's axes in world space (unit)
    vec2 local0, local1, local2;  // the point in each frame's picture (impostorFrameLocal)
    vec3 point;                   // the card point in the object's space, in radii
    vec3 cells;                   // the frames' cell numbers (row * G + column)
    vec3 weights;
    float grid;
};

// `toViewer` is the viewer's world position (w 1) or the direction toward it (w 0, a light).
ImpostorCard impostorCard(mat4 model, vec3 center, vec3 params, vec2 corner, vec3 objectX, vec4 toViewer) {
    ImpostorCard card;
    vec3 worldCenter = (model * vec4(center, 1.0)).xyz;
    mat3 m = mat3(model);
    vec3 ax = m * objectX;
    float scale = max(length(ax), 1e-6);
    ax /= scale;
    vec3 ay = normalize(m[1]);
    ax = normalize(ax - ay * dot(ax, ay));
    vec3 az = cross(ax, ay);
    float radius = params.x * scale;
    float G = max(params.y, 2.0);
    vec3 toEye = toViewer.w > 0.5 ? toViewer.xyz - worldCenter : toViewer.xyz;
    toEye = dot(toEye, toEye) > 1e-12 ? normalize(toEye) : ay;
    // The direction in the object's space, and the cell triangle it falls in.
    vec3 v = vec3(dot(toEye, ax), dot(toEye, ay), dot(toEye, az));
    vec2 f = (impostorSquare(v) * 0.5 + 0.5) * (G - 1.0);
    vec2 base = clamp(floor(f), vec2(0.0), vec2(G - 2.0));
    vec2 t = clamp(f - base, vec2(0.0), vec2(1.0));
    vec2 c1;
    if (t.x >= t.y) {
        c1 = base + vec2(1.0, 0.0);
        card.weights = vec3(1.0 - t.x, t.x - t.y, t.y);
    } else {
        c1 = base + vec2(0.0, 1.0);
        card.weights = vec3(1.0 - t.y, t.y - t.x, t.x);
    }
    vec2 c2 = base + vec2(1.0);
    // The card, turned toward the viewer about the object's center.
    vec3 right = cross(ay, toEye);
    right = dot(right, right) > 1e-8 ? normalize(right) : ax;
    vec3 up = cross(toEye, right);
    vec3 offset = (right * corner.x + up * corner.y) * radius;
    card.world = worldCenter + offset;
    card.facing = toEye;
    card.right = right;
    card.axisX = ax;
    card.axisY = ay;
    card.axisZ = az;
    vec3 p = vec3(dot(offset, ax), dot(offset, ay), dot(offset, az)) / radius;
    card.point = p;
    card.local0 = impostorFrameLocal(base, p, G);
    card.local1 = impostorFrameLocal(c1, p, G);
    card.local2 = impostorFrameLocal(c2, p, G);
    card.cells = vec3(base.y * G + base.x, c1.y * G + c1.x, c2.y * G + c2.x);
    card.grid = G;
    return card;
}
