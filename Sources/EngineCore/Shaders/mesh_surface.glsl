// SceneRenderer's lit forward fragment shader, included by mesh.frag and by mesh_mask.frag
// (which defines ALPHA_MASK: fragments below the material's alpha cutoff are discarded) and by
// mesh_impostor.frag (ALPHA_MASK and IMPOSTOR: octahedral impostors, impostor.glsl; the base color
// and normal come from three frames of the atlas blended, the normal in the object's space).
// Not compiled on its own (Scripts/compile-shaders.sh only compiles .vert / .frag); rerun the
// script after editing it. See mesh.vert for the vertex stage.
//
// Shading models (material.emissive.w):
// - Blinn-Phong (0): the engine's original model, kept bit for bit so older scenes look the same.
// - PBR (1): glTF metallic-roughness. Direct light: Lambert diffuse plus Cook-Torrance GGX
//   specular with height-correlated Smith visibility and Schlick Fresnel, both scaled by pi so
//   a white Lambert surface facing the light reflects exactly the light's color x intensity
//   (the same light units as Blinn-Phong). Diffuse is weighted by 1 - F. Ambient: the
//   hemisphere light as irradiance for diffuse, and for specular the hemisphere seen along the
//   reflection vector (blurred toward the irradiance with roughness) times Karis' analytic
//   split-sum DFG approximation, so metals aren't black away from the sun.
//
// Light probes (frame.probes, probes.glsl; LIGHT_PROBES, defined by the *_probes.frag variants
// SceneRenderer draws with while a frame has probes): irradiance volumes replace the ambient
// diffuse light inside their boxes, reflection probes the environment's reflection (PBR) inside
// theirs, both added as the difference they make. The variants keep scenes without probes on
// exactly the shaders they had (Metal's fast math reorders a shader when any code is added).
// PROBE_DEBUG (probe_debug.frag) draws the probes' debug spheres instead.
//
// Image-based lighting (frame.environment.x = 1, see EnvironmentLighting.swift): the ambient
// light comes from the environment instead of the hemisphere. Diffuse: SH9 irradiance (both
// models). PBR specular: the prefiltered radiance along the reflection vector, between the two
// atlas levels around the roughness, times the split-sum BRDF table (f0 x A + B). The
// occlusion texture darkens both.
//
// Point and spot lights (clustered forward, see `LightClusters`): the fragment finds its
// cluster from gl_FragCoord (screen tile) and its view depth (logarithmic slice), then loops
// over that cluster's lights. Each adds the same direct BRDF as the sun (per shading model),
// with radiance color x intensity / d² windowed smoothly to zero at the light's range
// (Karis 2013: saturate(1 - (d/range)^4)²) and, for spots, saturate(cos x scale + offset)²
// between the outer and inner cone, times its shadow if it has one (shadows.glsl). Without
// lights the loop is skipped entirely.
//
// Screen-space lighting (screen_space.glsl; SceneRenderer+ScreenSpace.swift, `PostProcessSettings`
// ambientOcclusion, screenSpaceGI, screenSpaceReflections): the main view's ambient light, after
// the probes, takes the screen-space ambient occlusion, indirect light and reflections when the
// frame has them (frame.screenSpace.x set).
//
// Shadows (shadows.glsl): the directional light's cascades and a few point / spot lights'
// maps, all in one shadow atlas. The sun's shadow also multiplies in the main view's screen-space
// contact shadow (contact_shadows.glsl) when the frame has one.
//
// Skin and eyes (SKIN_SHADING, defined by mesh_skin(_probes).frag; see skin.glsl): the PBR branch
// calls skinShade / eyeShade instead, and a pixel the screen-space subsurface pass scatters
// writes -(1 + its specular luminance) to alpha. Every other variant compiles exactly as before.
//
// Weather (WEATHER_SURFACE, defined by mesh*_weather.frag, mesh_skin_weather.frag and
// mesh_terrain_weather.frag; see weather_surface.glsl): wet, puddled and snowed surfaces under the
// open sky, puddles mirroring the scene through the screen-space reflections when the frame has
// them. Every other variant compiles exactly as before.
//
// Material graphs (MATERIAL_GRAPH, defined by mesh_graph.frag; see MaterialGraphCompiler.swift):
// graphSurface() computes the PBR inputs from the g* globals instead of the material's fixed
// textures. The body here is a placeholder: the engine replaces it, in this shader's SPIR-V and
// in its MSL, with the code compiled from a `.material` file's node graph. Terrains
// (TERRAIN_SPLAT too, mesh_terrain.frag) use the same path with terrain_splat.glsl's graphSurface().

// Must match `SceneRenderer.FrameUniforms`.
layout(set = 0, binding = 0, std140) uniform Frame {
    mat4 viewProj;
    mat4 lightViewProj;
    mat4 currentViewProj;
    mat4 previousViewProj;
    vec4 lightDir;
    vec4 lightColor;
    vec4 cameraPos;      // xyz: eye, w: height fog base height
    vec4 fogColor;       // rgb: fog color, w: density (at the base height with height fog)
    vec4 skyColor;
    vec4 groundColor;    // rgb: hemisphere ground color, w: height fog falloff (0 = off)
    vec4 shadowParams;
    vec4 viewDepth;      // view depth of a world position: dot(viewDepth.xyz, p) + viewDepth.w
    vec4 clusterScale;   // xy: tiles per pixel, z: slice scale, w: slice bias (slice = log2(depth) * z + w)
    vec4 clusterGrid;    // xyz: tiles x, tiles y, slices; w: 1 when there are point/spot lights
    // Shadows, must match `ShadowUniforms` (see shadows.glsl).
    mat4 cascadeMatrices[4];      // world -> cascade tile coordinates (xy 0-1, z depth)
    mat4 spotShadowMatrices[8];   // world -> spot tile coordinates before the divide
    vec4 cascadeSplits;           // far view depth of each cascade
    vec4 cascadeBlendStarts;      // view depth where each cascade starts blending into the next
    vec4 cascadeNormalOffsets;    // world units
    vec4 cascadeBiases;           // depth units
    vec4 shadowDepthRow;          // view depth of p: dot(xyz, p) + w
    vec4 shadowInfo;              // x: cascades, z: shadowed spots, w: shadowed points
    vec4 shadowAtlas;             // xy: 1 / atlas size, z: tent PCF radius, w: tint cascades
    vec4 shadowTiles;             // xy: cascade tile size, zw: spot tile size (atlas coordinates)
    vec4 shadowFaces;             // xy: point face size (atlas coordinates), z: face tangent scale
    vec4 shadowLocal;             // x: normal offset, y: depth bias (texels at the receiver), z: disk PCF taps, w: disk radius
    vec4 spotShadowParams[8];     // xy: tile origin, z: texel size per unit distance
    vec4 pointShadowPositions[4]; // xyz: position, w: texel size per unit distance
    vec4 pointShadowParams[4];    // xy: face block origin, depth = z + w / axis distance
    vec4 environment;             // x: 1 image-based lighting, y: intensity, z, w: cos, sin of the rotation
    // Planar reflection (PlanarReflections.swift), must match `SceneRenderer.FrameUniforms`.
    mat4 reflectionViewProj;      // world -> the reflection image's clip space (x mirrored)
    vec4 reflectionPlane;         // xyz: plane normal, w: offset (dot(normal, p) = offset on the plane)
    vec4 reflectionParams;        // x: strength, y: roughness where it has faded out, z: blur, w: normal distortion
    vec4 reflectionExtra;         // x: receiver tolerance, y: image height / width, z: 1 when receivers sample it, w: 1 in the reflection pass
    // Light probes (probes.glsl): x reflection probes, y irradiance volumes, z 1 for the
    // irradiance-only debug view. Zeros without probes.
    vec4 probes;
    // Screen-space lighting (screen_space.glsl): x texels per row (0: off), y rows, z log2 of pixels
    // per texel, w the effects; params: y indirect light intensity, z reflection intensity, w max roughness.
    vec4 screenSpace;
    vec4 screenSpaceParams;
#ifdef WEATHER_SURFACE
    // Weather (weather_surface.glsl), must match `SceneRenderer.FrameUniforms`.
    mat4 weatherMap;              // world -> the precipitation occlusion map (xy 0-1, z depth)
    vec4 weather;                 // x: wetness, y: puddles, z: snow cover, w: time (s)
    vec4 weatherInfo;             // x: occlusion map size (texels; 0 none), y: rain (ripples), z: ash cover brightness (0: snow), w: depth bias
#endif
} frame;

// Must match `SceneRenderer.MaterialUniforms` (uniform buffer 2).
layout(set = 2, binding = 2, std140) uniform MaterialData {
    vec4 baseColor;  // linear rgb, a: opacity
    vec4 params;     // x: world-space checkerboard, y: unlit (0 lit .. 1 unlit), z: specular, w: shininess (Blinn-Phong)
    vec4 uvRow0;     // UV transform, rows of a 2x3 matrix: uv' = (dot(row0.xy, uv) + row0.z, dot(row1.xy, uv) + row1.z);
    vec4 uvRow1;     // w of both: worn edges (`EdgeWear.packed`, see edgeWearMask), 0 for none
    vec4 surface;    // x: metallic, y: perceptual roughness, z: normal scale, w: occlusion strength
    vec4 emissive;   // rgb: emissive color x strength (linear), w: 1 PBR, 0 Blinn-Phong
    vec4 flags;      // x: alpha cutoff (mask), y: 1 when there is a normal map, z: its layout (below), w: 1 when the occlusion slot holds the planar reflection
    vec4 triplanar;  // x: tiles per meter (0: the mesh's UVs), y: grain axis, zw: offset in tiles (see triplanarSetup)
} material;

// Point and spot lights, must match `LightClusters.GPUData` (uniform buffers 3-7).
layout(set = 2, binding = 3, std140) uniform LightPositions {
    vec4 data[1024];  // xyz: world position, w: 1 / range²
} lightPositions;
layout(set = 2, binding = 4, std140) uniform LightColors {
    vec4 data[1024];  // rgb: color x intensity, w: spot scale (0: point light)
} lightColors;
layout(set = 2, binding = 5, std140) uniform LightDirections {
    vec4 data[1024];  // xyz: spot direction (travel), w: spot offset (1: point light)
} lightDirections;
layout(set = 2, binding = 6, std140) uniform LightCells {
    uvec4 data[1024];  // a word per cluster, 4 per uvec4: first index | count << 16
} lightCells;
layout(set = 2, binding = 7, std140) uniform LightIndices {
    uvec4 data[1024];  // 10-bit light indices, 3 per word (bits 0, 10, 20), 4 words per uvec4
} lightIndices;

layout(set = 1, binding = 0) uniform sampler2DShadow shadowMap;  // the shadow atlas
// Textures 1-5 share sampler 1. Missing ones are a 1x1 white texture.
layout(set = 2, binding = 9) uniform texture2D baseColorMap;          // sRGB color, alpha
layout(set = 2, binding = 10) uniform texture2D metallicRoughnessMap; // linear: G roughness, B metallic
layout(set = 2, binding = 11) uniform texture2D normalMap;            // linear tangent-space normal (see main)
layout(set = 2, binding = 12) uniform texture2D occlusionMap;         // linear: R occlusion (the planar reflection when flags.w = 1)
layout(set = 2, binding = 13) uniform texture2D emissiveMap;          // sRGB color
layout(set = 2, binding = 17) uniform sampler materialSampler;
// Image-based lighting: the environment atlas (read with texel loads) and the BRDF table.
layout(set = 2, binding = 14) uniform texture2D environmentAtlas;
layout(set = 2, binding = 15) uniform texture2D brdfTable;
layout(set = 2, binding = 23) uniform sampler brdfSampler;  // linear, clamped

layout(location = 0) in vec3 vWorldPos;
layout(location = 1) in vec3 vNormal;
layout(location = 2) in vec2 vUV;
layout(location = 3) in vec4 vColor;
layout(location = 5) in vec4 vParams;
layout(location = 6) in vec4 vCurrentClip;
layout(location = 7) in vec4 vPreviousClip;
layout(location = 8) in vec4 vTangent;
#ifndef MATERIAL_GRAPH
layout(location = 4) in vec3 vObjectPos;  // the vertex position before the model transform (edge wear's noise, triplanar looks)
// The model matrix's columns (mesh_vertex.glsl), for triplanar looks' object-space normals.
layout(location = 11) in vec3 vModel0;
layout(location = 12) in vec3 vModel1;
layout(location = 13) in vec3 vModel2;
#endif
#ifdef VERTEX_PAINT
// Vertex paint (mesh_paint(_mask).frag, `VertexPaint`): factors on the material's values.
layout(location = 9) in vec4 vPaintColor;    // rgb: albedo, a: opacity
layout(location = 10) in vec4 vPaintSurface; // x: roughness, y: metallic, z: emission
#endif
#ifdef IMPOSTOR
#include "impostor.glsl"
// mesh_impostor.vert: vUV is frame 0's local coordinates; these are frames 1 and 2's, the
// weights (w: the grid size) and the cell numbers.
layout(location = 9) in vec4 vImpostorLocal;
layout(location = 10) in vec4 vImpostorBlend;
layout(location = 14) in vec4 vImpostorCells;
#endif

layout(location = 0) out vec4 outColor;
layout(location = 1) out vec2 outMotion;  // see `PipelineDescriptor.writesMotionVectors`

#ifdef MATERIAL_GRAPH
// The graph's editable values (`MaterialGraphProgram.values`), storage buffer 0. The GLSL ES
// (WebGL 2) variant compile-shaders.sh builds with GRAPH_VALUES_UNIFORM=<count> reads them from a
// std140 uniform block at the same binding instead (WebGL 2 has no storage buffers); the engine
// sets the array to the program's value count (`MaterialGraphCompiler.glesSettingValueCount`).
#ifdef GRAPH_VALUES_UNIFORM
layout(set = 2, binding = 24, std140) uniform MaterialGraphValues {
    vec4 values[GRAPH_VALUES_UNIFORM];
} graphValues;
#else
layout(set = 2, binding = 24, std430) readonly buffer MaterialGraphValues {
    vec4 values[];
} graphValues;
#endif
// x: time in seconds, y: 1 to discard below the alpha cutoff (AlphaMode.mask), z: the cutoff.
layout(push_constant) uniform MaterialGraphPush {
    vec4 params;
} graphPush;

// Inputs (set by main before graphSurface runs).
vec2 gUV;
vec3 gPosition;
vec3 gNormal;
vec3 gView;
vec4 gVertexColor;
float gTime;
// Outputs. gNormalTS is a tangent-space normal (+Z: the mesh normal).
vec3 gBaseColor;
float gOpacity;
vec3 gNormalTS;
float gMetallic;
float gRoughness;
vec3 gEmissive;
float gOcclusion;

#ifdef TERRAIN_SPLAT
// Terrains (mesh_terrain.frag): graphSurface() blends the splat-mapped layers per pixel.
#include "terrain_splat.glsl"
#else
// Replaced with the compiled graph. This placeholder reads every input and resource so each
// stays a parameter of the function after SPIRV-Cross (the MSL body is swapped by name).
void graphSurface() {
    vec4 a = texture(sampler2D(baseColorMap, materialSampler), gUV);
    vec4 b = texture(sampler2D(metallicRoughnessMap, materialSampler), gUV);
    vec4 c = texture(sampler2D(normalMap, materialSampler), gUV);
    vec4 d = texture(sampler2D(occlusionMap, materialSampler), gUV);
    vec4 e = texture(sampler2D(emissiveMap, materialSampler), gUV);
    vec4 v = graphValues.values[0];
    gBaseColor = a.rgb * gVertexColor.rgb * v.rgb + (gPosition + gNormal + gView) * gTime;
    gOpacity = a.a * v.a;
    gNormalTS = c.xyz * 2.0 - 1.0;
    gMetallic = b.b;
    gRoughness = b.g;
    gEmissive = e.rgb;
    gOcclusion = d.r;
}
#endif
#endif

const float PI = 3.14159265;

// Texture-space offset from this pixel to where its surface was last frame (0 if it was behind the camera).
vec2 motionVector(vec4 current, vec4 previous) {
    if (previous.w <= 0.0) return vec2(0.0);
    return (previous.xy / previous.w - current.xy / current.w) * vec2(0.5, -0.5);
}

// mesh_lite.frag (MESH_LITE) is for materials without triplanar mapping, worn edges, a baked
// surface or a planar reflection, in frames whose shadows take one tap and have no shadowed
// spot or point lights (SceneRenderer picks it; shadows.glsl): that code is left out, not just
// skipped. Skipped code still holds registers: on an Adreno 710 it made the lit pass take 70%
// longer for materials that don't use any of it.
#ifdef MESH_LITE
#define MATERIAL_TRIPLANAR false
#define MATERIAL_EDGE_WEAR false
#define MATERIAL_BAKED false
#define MATERIAL_PLANAR_REFLECTION false
#else
#define MATERIAL_TRIPLANAR (material.triplanar.x > 0.0)
#define MATERIAL_EDGE_WEAR (material.uvRow1.w > 0.5)
#define MATERIAL_BAKED (material.flags.w < -0.5)
#define MATERIAL_PLANAR_REFLECTION (material.flags.w > 0.5 && frame.reflectionExtra.z > 0.5)
#endif
#include "shadows.glsl"
#include "contact_shadows.glsl"
#include "screen_space.glsl"
#include "environment.glsl"
#include "probes.glsl"
#ifdef WEATHER_SURFACE
#include "weather_surface.glsl"
#endif

// The hemisphere ambient light arriving from direction d (sky above, ground below).
vec3 hemisphere(vec3 d) {
    return mix(frame.groundColor.rgb, frame.skyColor.rgb, d.y * 0.5 + 0.5) * frame.skyColor.w;
}

// The environment's diffuse irradiance / pi arriving at normal n (SH9).
vec3 environmentIrradiance(vec3 n) {
    float y[9];
    shBasis(environmentDirection(n, frame.environment.zw), y);
    vec3 sum = vec3(0.0);
    for (int i = 0; i < 9; i++) {
        sum += texelFetch(sampler2D(environmentAtlas, materialSampler), ENV_SH + ivec2(i, 0), 0).rgb * y[i];
    }
    return max(sum, vec3(0.0)) * frame.environment.y;
}

// The environment's radiance from direction d prefiltered for `roughness`: between the two
// levels around it (level i holds roughness i / 5).
vec3 environmentRadiance(vec3 d, float roughness) {
    vec2 uv = equirectUV(environmentDirection(d, frame.environment.zw));
    float level = roughness * 5.0;
    int i = min(int(level), 4);
    vec3 a = sampleEquirect(environmentAtlas, materialSampler, ENV_LEVELS[i], uv);
    vec3 b = sampleEquirect(environmentAtlas, materialSampler, ENV_LEVELS[i + 1], uv);
    return mix(a, b, level - float(i)) * frame.environment.y;
}

// The split-sum environment BRDF (`EnvironmentMath.environmentBRDF`): scale and bias of F0.
vec2 environmentBRDFTable(float NoV, float roughness) {
    vec2 uv = (vec2(NoV, roughness) * (ENV_LUT_SIZE - 1.0) + 0.5) / ENV_LUT_SIZE;
    return texture(sampler2D(brdfTable, brdfSampler), uv).rg;
}

// GGX / Trowbridge-Reitz normal distribution, a = roughness².
float distributionGGX(float NoH, float a) {
    float a2 = a * a;
    float d = NoH * NoH * (a2 - 1.0) + 1.0;
    return a2 / (PI * d * d);
}

// Height-correlated Smith visibility, V = G / (4 NoL NoV) (Heitz 2014).
float visibilitySmithGGXCorrelated(float NoV, float NoL, float a) {
    float a2 = a * a;
    float ggxV = NoL * sqrt(NoV * NoV * (1.0 - a2) + a2);
    float ggxL = NoV * sqrt(NoL * NoL * (1.0 - a2) + a2);
    return 0.5 / max(ggxV + ggxL, 1e-5);
}

vec3 fresnelSchlick(vec3 f0, float VoH) {
    float f = pow(1.0 - VoH, 5.0);
    return f0 + (vec3(1.0) - f0) * f;
}

// Karis' analytic fit of the split-sum environment BRDF ("Physically Based Shading on
// Mobile", 2014): scale and bias applied to F0.
vec2 environmentBRDF(float NoV, float roughness) {
    const vec4 c0 = vec4(-1.0, -0.0275, -0.572, 0.022);
    const vec4 c1 = vec4(1.0, 0.0425, 1.04, -0.04);
    vec4 r = roughness * c0 + c1;
    float a004 = min(r.x * r.x, exp2(-9.28 * NoV)) * r.x + r.y;
    return vec2(-1.04, 1.04) * a004 + r.zw;
}

// Worn convex edges (`EdgeWear` in Material.swift; mesh builds set it). The mesh's edge
// coordinate e (1 on a sharp convex edge, 0 one band width away, negative further in) rides in
// the vertex tangent's component along the normal, as a fraction of EDGE_MIN...EDGE_MAX. The
// tangent frame code below projects that component away, so it changes nothing else.
#ifndef MATERIAL_GRAPH
const float EDGE_MIN = -24.0;
const float EDGE_MAX = 1.5;

// Value noise in the object's own space (vObjectPos), so chips wrap around an edge as one and
// stay on the model as it moves. Must match `EdgeWear.noise` (Material.swift).
float edgeHash(vec3 cell) {
    uvec3 q = uvec3(ivec3(cell));
    uint h = (q.x * 1597334677u) ^ (q.y * 3812015801u) ^ (q.z * 2798796415u);
    h *= 1597334677u;
    h ^= h >> 16;
    return float(h & 0xFFFFu) / 65535.0;
}

// Smooth value noise in 0...1.
float edgeNoise(vec3 p) {
    vec3 i = floor(p);
    vec3 f = p - i;
    vec3 u = f * f * (3.0 - 2.0 * f);
    vec2 o = vec2(1.0, 0.0);
    float z0 = mix(mix(edgeHash(i), edgeHash(i + o.xyy), u.x), mix(edgeHash(i + o.yxy), edgeHash(i + o.xxy), u.x), u.y);
    float z1 = mix(mix(edgeHash(i + o.yyx), edgeHash(i + o.xyx), u.x), mix(edgeHash(i + o.yxx), edgeHash(i + o.xxx), u.x), u.y);
    return mix(z0, z1, u.z);
}

// How worn this fragment is (0...1), from the edge coordinate, noise at the object-space position
// x the material's frequency (cycles per meter) and its crispness; `edgeColor` / `edgeSurface` get
// the worn surface (albedo factor; roughness, metallic).
float edgeWearMask(out vec3 edgeColor, out vec2 edgeSurface) {
    vec4 c = vec4(material.uvRow0.w, material.uvRow1.w, 0.0, 0.0);
    // Three bytes per float, low first (all exact integers).
    vec3 hi = floor(c.xyy / 65536.0);
    vec3 mid = floor((c.xyy - hi * 65536.0) / 256.0);
    vec3 lo = c.xyy - hi * 65536.0 - mid * 256.0;
    edgeColor = vec3(lo.x, mid.x, hi.x) / 255.0 * 2.0;
    edgeSurface = vec2(lo.y, mid.y) / 255.0;
    float flags = hi.y - 128.0;
    float code = mod(flags, 32.0);
    float crisp = floor(flags / 32.0) / 3.0;
    float frequency = 4.0 * exp2(code / 3.0);

    vec3 gn = normalize(vNormal);
    float along = dot(gn, vTangent.xyz);
    float across = length(vTangent.xyz - gn * along);
    float e = EDGE_MIN + along / max(across, 1e-6) * (EDGE_MAX - EDGE_MIN);
    if (e < -2.0) return 0.0;
    vec3 p = vObjectPos * frequency;
    float n = edgeNoise(p) * 0.65 + edgeNoise(p * 2.7 + vec3(17.3, 5.1, 9.7)) * 0.35;
    float width = mix(0.45, 0.05, crisp);
    float t = e - 0.45 + (n - 0.5) * mix(0.8, 2.2, crisp);
    return smoothstep(-width, width, t);
}

// Triplanar looks (`TriplanarMapping` in Material.swift; mesh builds set it on box-projected
// looks: bevels, extrusions, sculpts, sweeps, lofts). Instead of the mesh's UVs, every texture is
// projected along the object's three axes from the object-space position (meters x
// material.triplanar.x tiles per meter, plus the offset in zw) and the three are blended by the
// object-space normal, so curved surfaces have no seam where one projection meets the next.
// Each projection's axes match `MeshGeometry.lookProjected`'s box projection (U along the grain
// axis y, V down the Y axis on walls), so flat faces look exactly as they did with the mesh's UVs.
// Weights: |n| minus a threshold, squared (only directions within ~15° of halfway between two
// axes blend; elsewhere one projection, one texture fetch). Fetches use
// textureGrad with the position's screen derivatives, taken before any per-pixel branch, so
// skipped projections don't break mip selection. Normal maps: each projection's tangent-space
// normal is combined with the surface normal seen in that projection's frame by Reoriented Normal
// Mapping (Ben Golus, "Normal Mapping for a Triplanar Shader"), then blended and transformed by
// the model's cofactor matrix.
const float TRIPLANAR_THRESHOLD = 0.5;
vec3 triW;           // projection weights along object X, Y, Z (sum 1)
vec3 triN;           // the object-space surface normal (unit)
vec2 triUV0, triUV1, triUV2;
vec4 triGrad0, triGrad1, triGrad2;  // xy: d/dx, zw: d/dy

// Projection along axis 0, 1, 2 of object-space point p (see MeshGeometry.lookProjected's boxUV).
vec2 triplanarUV0(vec3 p, float grain) { return grain > 0.5 && grain < 1.5 ? p.yz : vec2(p.z, -p.y); }
vec2 triplanarUV1(vec3 p, float grain) { return grain > 1.5 ? p.zx : p.xz; }
vec2 triplanarUV2(vec3 p, float grain) { return grain > 0.5 && grain < 1.5 ? p.yx : vec2(p.x, -p.y); }

void triplanarSetup() {
    float scale = material.triplanar.x;
    float grain = material.triplanar.y;
    // vNormal is cofactor(M) x n (mesh_vertex.glsl); M^T cofactor(M) = det(M), so M^T vNormal points along n.
    mat3 model = mat3(vModel0, vModel1, vModel2);
    triN = normalize(transpose(model) * normalize(vNormal));
    vec3 a = max(abs(triN) - TRIPLANAR_THRESHOLD, 0.0);
    a *= a;
    triW = a / max(a.x + a.y + a.z, 1e-8);
    vec3 p = vObjectPos * scale;
    vec3 dx = dFdx(vObjectPos) * scale;
    vec3 dy = dFdy(vObjectPos) * scale;
    vec2 offset = material.triplanar.zw;
    triUV0 = triplanarUV0(p, grain) + offset;
    triUV1 = triplanarUV1(p, grain) + offset;
    triUV2 = triplanarUV2(p, grain) + offset;
    triGrad0 = vec4(triplanarUV0(dx, grain), triplanarUV0(dy, grain));
    triGrad1 = vec4(triplanarUV1(dx, grain), triplanarUV1(dy, grain));
    triGrad2 = vec4(triplanarUV2(dx, grain), triplanarUV2(dy, grain));
}

vec4 triplanarTexture(texture2D map) {
    vec4 c = vec4(0.0);
    if (triW.x > 0.0) c += triW.x * textureGrad(sampler2D(map, materialSampler), triUV0, triGrad0.xy, triGrad0.zw);
    if (triW.y > 0.0) c += triW.y * textureGrad(sampler2D(map, materialSampler), triUV1, triGrad1.xy, triGrad1.zw);
    if (triW.z > 0.0) c += triW.z * textureGrad(sampler2D(map, materialSampler), triUV2, triGrad2.xy, triGrad2.zw);
    return c;
}

// A normal map texel in tangent space (flags.z layouts, see main), X and Y scaled by surface.z.
vec3 decodeNormalTexel(vec4 s) {
    vec3 m;
    if (material.flags.z > 0.5) {
        vec2 xy = (material.flags.z > 1.5 ? s.ra : s.rg) * 2.0 - 1.0;
        m = vec3(xy, sqrt(clamp(1.0 - dot(xy, xy), 0.0, 1.0)));
    } else {
        m = s.xyz * 2.0 - 1.0;
    }
    m.xy *= material.surface.z;
    return m;
}

// One projection's normal in object space: `t` and `b` the object axes of increasing U and
// decreasing V (the engine's bitangent convention), `z` the projection axis toward the surface.
// Reoriented Normal Mapping of the map's normal onto the surface normal seen in that frame.
vec3 triplanarNormal(vec2 uv, vec4 grad, vec3 t, vec3 b, vec3 z) {
    vec3 m = decodeNormalTexel(textureGrad(sampler2D(normalMap, materialSampler), uv, grad.xy, grad.zw));
    vec3 base = vec3(dot(triN, t), dot(triN, b), dot(triN, z)) + vec3(0.0, 0.0, 1.0);
    vec3 detail = m * vec3(-1.0, -1.0, 1.0);
    vec3 r = base * dot(base, detail) / base.z - detail;
    return t * r.x + b * r.y + z * r.z;
}

// The surface normal in world space with the look's normal map projected three ways.
vec3 triplanarSurfaceNormal() {
    float grain = material.triplanar.y;
    bool grainY = grain > 0.5 && grain < 1.5;
    vec3 s = sign(triN + vec3(1e-6));
    vec3 n = vec3(0.0);
    if (triW.x > 0.0) {
        // U along Y (grain y) or Z; V along Z or down Y.
        vec3 t = grainY ? vec3(0.0, 1.0, 0.0) : vec3(0.0, 0.0, 1.0);
        vec3 b = grainY ? vec3(0.0, 0.0, -1.0) : vec3(0.0, 1.0, 0.0);
        n += triW.x * triplanarNormal(triUV0, triGrad0, t, b, vec3(s.x, 0.0, 0.0));
    }
    if (triW.y > 0.0) {
        vec3 t = grain > 1.5 ? vec3(0.0, 0.0, 1.0) : vec3(1.0, 0.0, 0.0);
        vec3 b = grain > 1.5 ? vec3(-1.0, 0.0, 0.0) : vec3(0.0, 0.0, -1.0);
        n += triW.y * triplanarNormal(triUV1, triGrad1, t, b, vec3(0.0, s.y, 0.0));
    }
    if (triW.z > 0.0) {
        vec3 t = grainY ? vec3(0.0, 1.0, 0.0) : vec3(1.0, 0.0, 0.0);
        vec3 b = grainY ? vec3(-1.0, 0.0, 0.0) : vec3(0.0, 1.0, 0.0);
        n += triW.z * triplanarNormal(triUV2, triGrad2, t, b, vec3(0.0, 0.0, s.z));
    }
    // Object space to world: the cofactor matrix, as for vNormal (mesh_vertex.glsl).
    vec3 a = vModel0, b = vModel1, c = vModel2;
    mat3 cofactor = mat3(cross(b, c), cross(c, a), cross(a, b));
    float handedness = dot(cross(a, b), c) < 0.0 ? -1.0 : 1.0;
    return normalize(cofactor * n * handedness);
}
#endif

// The radiance arriving from point / spot light `i`, and the unit direction toward it in `l`.
vec3 punctualRadiance(uint i, out vec3 l) {
    vec4 position = lightPositions.data[i];
    vec3 toLight = position.xyz - vWorldPos;
    float d2 = dot(toLight, toLight);
    float x = d2 * position.w;  // (d / range)²
    float window = clamp(1.0 - x * x, 0.0, 1.0);
    l = toLight * inversesqrt(max(d2, 1e-8));
    vec4 color = lightColors.data[i];
    vec4 direction = lightDirections.data[i];
    float cone = clamp(dot(-l, direction.xyz) * color.w + direction.w, 0.0, 1.0);
    return color.rgb * (window * window * cone * cone / max(d2, 1e-4));
}

// This fragment's cluster: first light index (x) and count (y).
uvec2 clusterLights() {
    float depth = dot(frame.viewDepth.xyz, vWorldPos) + frame.viewDepth.w;
    vec2 tile = clamp(floor(gl_FragCoord.xy * frame.clusterScale.xy), vec2(0.0), frame.clusterGrid.xy - 1.0);
    float slice = clamp(floor(log2(max(depth, 1e-6)) * frame.clusterScale.z + frame.clusterScale.w), 0.0, frame.clusterGrid.z - 1.0);
    uint cluster = uint((slice * frame.clusterGrid.y + tile.y) * frame.clusterGrid.x + tile.x);
    uint cell = lightCells.data[cluster >> 2][cluster & 3u];
    return uvec2(cell & 0xFFFFu, cell >> 16);
}

uint lightIndex(uint i) {
    uint word = i / 3u;
    return (lightIndices.data[word >> 2][word & 3u] >> ((i - word * 3u) * 10u)) & 0x3FFu;
}

// The planar reflection (frame.reflection*) seen from this fragment, blended over `fallback`
// (the environment's reflection): zero weight away from the plane, at grazing normals and for
// rough surfaces. The image holds c / (1 + c) (the reflection pass is LDR) with coverage in alpha.
vec3 planarReflected(vec3 fallback, vec3 n, vec3 ng, float roughness) {
    vec3 pn = frame.reflectionPlane.xyz;
    float tolerance = frame.reflectionExtra.x;
    float onPlane = 1.0 - smoothstep(tolerance * 0.5, tolerance, abs(dot(pn, vWorldPos) - frame.reflectionPlane.w));
    float facing = smoothstep(0.5, 0.9, dot(ng, pn));
    float glossy = 1.0 - smoothstep(frame.reflectionParams.y * 0.5, frame.reflectionParams.y, roughness);
    float weight = frame.reflectionParams.x * onPlane * facing * glossy;
    if (weight <= 0.0) return fallback;
    // The normal map's tilt shifts where the reflected ray lands.
    vec3 p = vWorldPos + (n - pn * dot(n, pn)) * frame.reflectionParams.w;
    vec4 clip = frame.reflectionViewProj * vec4(p, 1.0);
    vec2 uv = vec2(clip.x, -clip.y) / clip.w * 0.5 + 0.5;
    float radius = frame.reflectionParams.z * roughness;
    vec3 sum = vec3(0.0);
    float coverage = 0.0;
    const int taps = 12;
    for (int i = 0; i < taps; i++) {
        float r = sqrt((float(i) + 0.5) / float(taps)) * radius;
        float a = float(i) * 2.39996323;
        vec2 tap = uv + vec2(cos(a) * frame.reflectionExtra.y, sin(a)) * r;
        vec2 inside = min(tap, 1.0 - tap);
        float edge = smoothstep(0.0, 0.04, min(inside.x, inside.y));
        vec4 t = textureLod(sampler2D(occlusionMap, materialSampler), clamp(tap, 0.0, 1.0), 0.0);
        sum += (t.rgb / (1.0 - min(t.rgb, vec3(0.995)))) * edge;
        coverage += t.a * edge;
    }
    vec3 planar = sum / float(taps) + fallback * (1.0 - coverage / float(taps));
    return mix(fallback, planar, weight);
}

#ifdef SKIN_SHADING
#include "skin.glsl"
#endif

void main() {
#ifdef PROBE_DEBUG
    // vColor: x 0 a reflection probe (y: its record), 1 an irradiance probe (y: its first SH
    // vec4, z: its volume's record).
    vec3 dn = normalize(vNormal);
    vec3 dv = normalize(frame.cameraPos.xyz - vWorldPos);
    vec3 shown;
    if (vColor.x < 0.5) {
        int record = int(vColor.y + 0.5);
        shown = probeImageRadiance(probeInt(record + 6), probeLocalDirection(record, reflect(-dv, dn)), 0.0);
    } else {
        int sh = int(vColor.y + 0.5);
        shown = probeValid(sh) ? max(probeSHDot(sh, probeBasis(probeLocalDirection(int(vColor.z + 0.5), dn))), vec3(0.0)) : vec3(0.6, 0.0, 0.0);
    }
    outColor = vec4(shown, 1.0);
    outMotion = motionVector(vCurrentClip, vPreviousClip);
    return;
#endif
#ifdef MATERIAL_GRAPH
    gUV = vUV;
    gPosition = vWorldPos;
    gNormal = normalize(vNormal);
    gView = normalize(frame.cameraPos.xyz - vWorldPos);
    gVertexColor = vColor;
    gTime = graphPush.params.x;
    graphSurface();
    vec3 albedo = vColor.rgb * max(gBaseColor, vec3(0.0));
    float opacity = vColor.a * clamp(gOpacity, 0.0, 1.0);
    if (graphPush.params.y > 0.5) {
        if (gOpacity < graphPush.params.z) discard;
        opacity = vColor.a;
    }
#else
#ifdef IMPOSTOR
    // Each frame read where the view ray meets its surface (impostorParallax): the height comes
    // from the normal atlas's alpha at the unmoved spot. vObjectPos: the card point (object space,
    // radii); vNormal: toward the viewer (world).
    float impostorG = vImpostorBlend.w;
    vec3 impostorView = normalize(vec3(dot(vNormal, vModel0), dot(vNormal, vModel1), dot(vNormal, vModel2)));
    vec2 impostorLocal0 = vUV, impostorLocal1 = vImpostorLocal.xy, impostorLocal2 = vImpostorLocal.zw;
    float impostorHeight0 = texture(sampler2D(normalMap, materialSampler), impostorAtlasUV(vImpostorCells.x, impostorLocal0, impostorG)).w * 2.0 - 1.0;
    float impostorHeight1 = texture(sampler2D(normalMap, materialSampler), impostorAtlasUV(vImpostorCells.y, impostorLocal1, impostorG)).w * 2.0 - 1.0;
    float impostorHeight2 = texture(sampler2D(normalMap, materialSampler), impostorAtlasUV(vImpostorCells.z, impostorLocal2, impostorG)).w * 2.0 - 1.0;
    impostorLocal0 = impostorParallax(vImpostorCells.x, impostorLocal0, vObjectPos, impostorView, impostorHeight0, impostorG);
    impostorLocal1 = impostorParallax(vImpostorCells.y, impostorLocal1, vObjectPos, impostorView, impostorHeight1, impostorG);
    impostorLocal2 = impostorParallax(vImpostorCells.z, impostorLocal2, vObjectPos, impostorView, impostorHeight2, impostorG);
    vec2 impostorUV0 = impostorAtlasUV(vImpostorCells.x, impostorLocal0, impostorG);
    vec2 impostorUV1 = impostorAtlasUV(vImpostorCells.y, impostorLocal1, impostorG);
    vec2 impostorUV2 = impostorAtlasUV(vImpostorCells.z, impostorLocal2, impostorG);
    vec2 uv = impostorUV0;
    bool triplanar = false;
    vec4 texel = texture(sampler2D(baseColorMap, materialSampler), impostorUV0) * vImpostorBlend.x
        + texture(sampler2D(baseColorMap, materialSampler), impostorUV1) * vImpostorBlend.y
        + texture(sampler2D(baseColorMap, materialSampler), impostorUV2) * vImpostorBlend.z;
#else
    vec2 uv = vec2(dot(material.uvRow0.xy, vUV) + material.uvRow0.z, dot(material.uvRow1.xy, vUV) + material.uvRow1.z);
    // Triplanar looks project every texture from the object-space position instead (triplanarSetup).
    bool triplanar = MATERIAL_TRIPLANAR;
    vec4 texel;
    if (triplanar) {
        triplanarSetup();
        texel = triplanarTexture(baseColorMap);
    } else {
        texel = texture(sampler2D(baseColorMap, materialSampler), uv);
    }
#endif
    vec3 albedo = vColor.rgb * material.baseColor.rgb * texel.rgb;
    float opacity = vColor.a * material.baseColor.a * texel.a;
#ifdef ALPHA_MASK
    // glTF MASK: the material's alpha decides coverage; what's kept is opaque (the instance's
    // opacity still fades it in the transparent pass).
    if (material.baseColor.a * texel.a < material.flags.x) discard;
    opacity = vColor.a;
#endif
#ifdef VERTEX_PAINT
    albedo *= vPaintColor.rgb;
    opacity *= vPaintColor.a;
#endif
    if (material.params.x > 0.5) {
        vec2 cell = floor(vWorldPos.xz / 2.0);
        albedo *= (mod(abs(cell.x + cell.y), 2.0) < 0.5) ? 1.0 : 0.75;
    }
    float edgeWear = 0.0;
    vec2 edgeSurface = vec2(0.0);
    if (MATERIAL_EDGE_WEAR) {
        vec3 edgeColor;
        edgeWear = edgeWearMask(edgeColor, edgeSurface);
        // The worn surface keeps half the texture's detail (fresh material is more even).
        albedo = mix(albedo, vColor.rgb * edgeColor * mix(vec3(1.0), texel.rgb * 2.0, 0.5), edgeWear);
    }
#endif

    vec3 n = normalize(vNormal);
#ifdef MATERIAL_GRAPH
    vec3 gt = vTangent.xyz - n * dot(n, vTangent.xyz);
    if (dot(gt, gt) > 1e-12 && dot(gNormalTS, gNormalTS) > 1e-12) {
        gt = normalize(gt);
        vec3 gb = cross(n, gt) * (vTangent.w < 0.0 ? -1.0 : 1.0);
        vec3 m = normalize(gNormalTS);
        n = normalize(gt * m.x + gb * m.y + n * m.z);
    }
#else
    // Baked sculpts (`Material.bakedSurface`, flags.w < 0; EngineMeshBuild/MeshBuildBake.swift): the
    // occlusion slot holds the full mesh's normal in this mesh's tangent space (RGB, the same frame
    // as below) and its occlusion (A), read with the mesh's own UVs. That normal is the surface the
    // look's normal map (triplanar or not) is then applied over.
    bool baked = MATERIAL_BAKED;
    vec4 bakedTexel = vec4(0.5, 0.5, 1.0, 1.0);
    if (baked) {
        bakedTexel = texture(sampler2D(occlusionMap, materialSampler), vUV);
        vec3 t = vTangent.xyz - n * dot(n, vTangent.xyz);
        if (dot(t, t) > 1e-12) {
            t = normalize(t);
            vec3 b = cross(n, t) * (vTangent.w < 0.0 ? -1.0 : 1.0);
            n = normalize(t * (bakedTexel.x * 2.0 - 1.0) + b * (bakedTexel.y * 2.0 - 1.0) + n * (bakedTexel.z * 2.0 - 1.0));
        }
        if (triplanar) triN = normalize(transpose(mat3(vModel0, vModel1, vModel2)) * n);
    }
    if (material.flags.y > 0.5 && triplanar) {
        n = triplanarSurfaceNormal();
    } else if (material.flags.y > 0.5) {
        // Tangent frame from the interpolated vertex tangent, re-orthogonalized.
        vec3 t = vTangent.xyz - n * dot(n, vTangent.xyz);
        if (dot(t, t) > 1e-12) {
            t = normalize(t);
            vec3 b = cross(n, t) * (vTangent.w < 0.0 ? -1.0 : 1.0);
            // flags.z: 0 XYZ in RGB; two-channel maps (Z = sqrt(1 - x² - y²)): 1 XY in RG
            // (BC5), 2 XY in RA (two-channel ASTC, which samples as x, x, x, y).
            vec4 s = texture(sampler2D(normalMap, materialSampler), uv);
            vec3 m;
            if (material.flags.z > 0.5) {
                vec2 xy = (material.flags.z > 1.5 ? s.ra : s.rg) * 2.0 - 1.0;
                m = vec3(xy, sqrt(clamp(1.0 - dot(xy, xy), 0.0, 1.0)));
            } else {
                m = s.xyz * 2.0 - 1.0;
            }
            m.xy *= material.surface.z;
            n = normalize(t * m.x + b * m.y + n * m.z);
        }
    }
#endif
#ifdef IMPOSTOR
    // The frames' object-space normals, blended, turned into the world by the object's axes.
    vec3 impostorNormal = texture(sampler2D(normalMap, materialSampler), impostorUV0).xyz * vImpostorBlend.x
        + texture(sampler2D(normalMap, materialSampler), impostorUV1).xyz * vImpostorBlend.y
        + texture(sampler2D(normalMap, materialSampler), impostorUV2).xyz * vImpostorBlend.z;
    impostorNormal = impostorNormal * 2.0 - 1.0;
    if (dot(impostorNormal, impostorNormal) > 1e-6) {
        n = normalize(vModel0 * impostorNormal.x + vModel1 * impostorNormal.y + vModel2 * impostorNormal.z);
    }
#endif
#ifdef WEATHER_SURFACE
#ifdef SKIN_SHADING
    // Eyes stay as they are.
    if (skinPush.scatter.z < 0.5) weatherSurface(n, albedo);
#else
    weatherSurface(n, albedo);
#endif
#endif
    bool pbr = material.emissive.w > 0.5;
    // params.z: a PBR material's translucency (leaves): light through it, and back faces keep their normals.
    float translucency = pbr ? clamp(material.params.z, 0.0, 1.0) : 0.0;
    // Double-sided PBR materials light their back faces from behind, but translucent ones (foliage
    // cards, whose normals are bent out of the whole canopy) keep their normals.
    if (pbr && !gl_FrontFacing && translucency <= 0.0) n = -n;

    vec3 l = normalize(frame.lightDir.xyz);
    vec3 v = normalize(frame.cameraPos.xyz - vWorldPos);
    vec3 h = normalize(l + v);
    // The geometric normal on the side being seen, for the shadow lookups' normal offset.
    vec3 ng = normalize(vNormal) * (gl_FrontFacing ? 1.0 : -1.0);
    bool receivesShadows = vParams.x > 0.5;
    float shadow = 1.0;
    if (frame.lightColor.w > 0.5 && receivesShadows) {
        vec3 cascadeTint;
        shadow = directionalShadow(vWorldPos, ng, cascadeTint);
        // The contact shadow only where the shadow map leaves some light.
        if (shadow > 0.0) shadow *= contactShadow(vWorldPos, n, l);
        albedo *= cascadeTint;
    }
    vec3 light = frame.lightColor.rgb * frame.lightDir.w;
#ifdef MATERIAL_GRAPH
    float ao = clamp(gOcclusion, 0.0, 1.0);
#else
    float ao = material.flags.w > 0.5 ? 1.0
        : 1.0 + material.surface.w * ((triplanar ? triplanarTexture(occlusionMap) : texture(sampler2D(occlusionMap, materialSampler), uv)).r - 1.0);
    // Baked: the look's occlusion from its ORM (R of the metallic-roughness texture), times the baked one.
    if (baked) {
        ao = (1.0 + material.surface.w * ((triplanar ? triplanarTexture(metallicRoughnessMap)
                                                     : texture(sampler2D(metallicRoughnessMap, materialSampler), uv)).r - 1.0)) * bakedTexel.a;
    }
#endif
    // Baked vertex occlusion (mesh builds, MeshBuildAO.swift): |tangent.w| below 1. Other meshes
    // have |w| = 1 (or 0 without tangents), which leaves ao as it is.
    float vertexAO = abs(vTangent.w);
    if (vertexAO > 0.0) ao *= min(vertexAO, 1.0);

    vec3 color;
#ifdef SKIN_SHADING
    vec3 skinSpecularLight = vec3(0.0);
#endif
    if (!pbr) {
#ifdef WEATHER_SURFACE
        weatherBlinnPhong(albedo);
#endif
        float ndotl = dot(n, l);
        vec3 diffuse = max(ndotl, 0.0) * light;
        vec3 specular = pow(max(dot(n, h), 0.0), material.params.w) * material.params.z * step(0.0, ndotl) * light;
        vec3 skyIrradiance = frame.environment.x > 0.5 ? environmentIrradiance(n) : hemisphere(n);
        color = albedo * (skyIrradiance * ao + diffuse * shadow) + specular * shadow;
        vec3 ambientIrradiance = skyIrradiance;
        // Probes: the volumes' light instead of the sky's (added as a difference, so scenes
        // without probes compile and shade exactly as before).
#ifdef LIGHT_PROBES
        if (frame.probes.y > 0.5) {
            ambientIrradiance = probeIrradiance(skyIrradiance, vWorldPos, n, v);
            color += albedo * (ambientIrradiance - skyIrradiance) * ao;
        }
#endif
        // Screen-space occlusion and indirect light, added as the difference they make.
        ScreenSpaceLight screenSpace;
        if (screenSpaceLight(vWorldPos, screenSpace)) {
            color += albedo * (screenSpaceIrradiance(screenSpace, ambientIrradiance, albedo) - ambientIrradiance) * ao;
        }
        if (frame.clusterGrid.w > 0.5) {
            uvec2 cell = clusterLights();
            for (uint i = cell.x; i < cell.x + cell.y; i++) {
                vec3 pl;
                uint li = lightIndex(i);
                vec3 radiance = punctualRadiance(li, pl);
                if (receivesShadows) radiance *= localShadow(li, vWorldPos, ng, pl);
                float pndotl = dot(n, pl);
                vec3 ph = normalize(pl + v);
                color += albedo * max(pndotl, 0.0) * radiance
                    + pow(max(dot(n, ph), 0.0), material.params.w) * material.params.z * step(0.0, pndotl) * radiance;
            }
        }
    } else {
#ifdef MATERIAL_GRAPH
        float metallic = clamp(gMetallic, 0.0, 1.0);
        float roughness = clamp(gRoughness, 0.045, 1.0);
#else
        vec4 mr = triplanar ? triplanarTexture(metallicRoughnessMap) : texture(sampler2D(metallicRoughnessMap, materialSampler), uv);
#ifdef VERTEX_PAINT
        float metallic = clamp(material.surface.x * mr.b * vPaintSurface.y, 0.0, 1.0);
        float roughness = clamp(material.surface.y * mr.g * vPaintSurface.x, 0.045, 1.0);
#else
        float metallic = clamp(material.surface.x * mr.b, 0.0, 1.0);
        float roughness = clamp(material.surface.y * mr.g, 0.045, 1.0);
#endif
        if (edgeWear > 0.0) {
            metallic = mix(metallic, edgeSurface.y, edgeWear);
            roughness = mix(roughness, max(edgeSurface.x, 0.045), edgeWear);
        }
#endif
#ifdef WEATHER_SURFACE
        weatherPBR(albedo, metallic, roughness);
#endif
#ifdef SKIN_SHADING
        if (skinPush.scatter.z > 0.5) {
            color = eyeShade(albedo, v, l, light, shadow, ao, skinSpecularLight);
        } else {
            color = skinShade(albedo, n, v, l, ng, light, shadow, ao, roughness, metallic, receivesShadows, skinSpecularLight);
        }
#else
        float a = roughness * roughness;
        vec3 diffuseColor = albedo * (1.0 - metallic);
        vec3 f0 = mix(vec3(0.04), albedo, metallic);

        // Translucent materials (foliage): diffuse light follows the bent normal n (the canopy's
        // volume), but reflections come off each leaf card's own face (seen side), so highlights
        // scatter like a real canopy's instead of making one shiny blob.
        vec3 sn = n;
        if (translucency > 0.0) {
            vec3 face = cross(dFdx(vWorldPos), dFdy(vWorldPos));
            // The normal map's bumps (n's lean away from the vertex normal) carried over to the face.
            if (dot(face, face) > 1e-20) sn = normalize(normalize(face) * (dot(face, v) < 0.0 ? -1.0 : 1.0) + (n - normalize(vNormal)));
        }
        float NoV = max(dot(sn, v), 1e-4);
        float NoL = clamp(dot(n, l), 0.0, 1.0);
        float sNoL = clamp(dot(sn, l), 0.0, 1.0);
        float NoH = clamp(dot(sn, h), 0.0, 1.0);
        float VoH = clamp(dot(v, h), 0.0, 1.0);
        // Leaves are rough and thin, with no mirror-like sheen at grazing angles (looking toward
        // the sun): translucent materials reflect as if seen at least half face-on.
        if (translucency > 0.0) {
            NoV = max(NoV, 0.5);
            VoH = max(VoH, 0.5);
        }
        vec3 F = fresnelSchlick(f0, VoH);
        vec3 specular = distributionGGX(NoH, a) * visibilitySmithGGXCorrelated(NoV, sNoL, a) * F * PI;
        vec3 direct = ((vec3(1.0) - F) * diffuseColor * NoL + specular * sNoL) * light * shadow;
        if (translucency > 0.0) {
            // Light passing through a thin leaf: the side seen glows where the sun is behind it,
            // most when looking toward the sun.
            float through = clamp(-dot(sn, l), 0.0, 1.0);
            float toward = pow(clamp(dot(-v, l), 0.0, 1.0), 3.0);
            direct += diffuseColor * light * shadow * translucency * through * (0.35 + 0.65 * toward);
        }

        vec2 dfg;
        vec3 irradiance, reflected;
        if (frame.environment.x > 0.5) {
            dfg = environmentBRDFTable(NoV, roughness);
            irradiance = environmentIrradiance(n);
            reflected = environmentRadiance(reflect(-v, sn), roughness);
        } else {
            dfg = environmentBRDF(NoV, roughness);
            irradiance = hemisphere(n);
            reflected = mix(hemisphere(reflect(-v, sn)), irradiance, roughness);
        }
        if (MATERIAL_PLANAR_REFLECTION) reflected = planarReflected(reflected, n, ng, roughness);
        vec3 specularAmbient = f0 * dfg.x + dfg.y;
        vec3 ambient = ((vec3(1.0) - specularAmbient) * diffuseColor * irradiance + specularAmbient * reflected) * ao;
        color = direct + ambient;
        vec3 ambientIrradiance = irradiance, ambientReflected = reflected;
        // Probes: the volumes' light and the reflection probes' reflection instead of the sky's,
        // added as the difference they make (so scenes without probes shade exactly as before).
#ifdef LIGHT_PROBES
        if (frame.probes.x + frame.probes.y > 0.5) {
            vec3 probeIrr = frame.probes.y > 0.5 ? probeIrradiance(irradiance, vWorldPos, n, v) : irradiance;
            vec3 probeRefl = reflected;
            if (frame.probes.x > 0.5) {
                vec3 sky = frame.environment.x > 0.5 ? environmentRadiance(reflect(-v, sn), roughness)
                    : mix(hemisphere(reflect(-v, sn)), irradiance, roughness);
                probeRefl = probeReflection(sky, vWorldPos, reflect(-v, sn), roughness);
                if (MATERIAL_PLANAR_REFLECTION) probeRefl = planarReflected(probeRefl, n, ng, roughness);
            }
            color += ((vec3(1.0) - specularAmbient) * diffuseColor * (probeIrr - irradiance) + specularAmbient * (probeRefl - reflected)) * ao;
            ambientIrradiance = probeIrr;
            ambientReflected = probeRefl;
        }
#endif
        // Screen-space occlusion, indirect light and reflections, added as the difference they make.
        ScreenSpaceLight screenSpace;
        if (screenSpaceLight(vWorldPos, screenSpace)) {
#if defined(WEATHER_SURFACE) && !defined(NO_SCREEN_SPACE)
            weatherRippleReflection(screenSpace, vWorldPos);
#endif
            vec3 ssIrradiance = screenSpaceIrradiance(screenSpace, ambientIrradiance, diffuseColor);
            vec3 ssReflected = screenSpaceReflection(screenSpace, ambientReflected, reflect(-v, sn), roughness);
            color += ((vec3(1.0) - specularAmbient) * diffuseColor * (ssIrradiance - ambientIrradiance)
                      + specularAmbient * (ssReflected - ambientReflected)) * ao;
        }
        if (frame.clusterGrid.w > 0.5) {
            uvec2 cell = clusterLights();
            for (uint i = cell.x; i < cell.x + cell.y; i++) {
                vec3 pl;
                uint li = lightIndex(i);
                vec3 radiance = punctualRadiance(li, pl);
                if (receivesShadows) radiance *= localShadow(li, vWorldPos, ng, pl);
                vec3 ph = normalize(pl + v);
                float pNoL = clamp(dot(n, pl), 0.0, 1.0);
                float pNoH = clamp(dot(n, ph), 0.0, 1.0);
                vec3 pF = fresnelSchlick(f0, clamp(dot(v, ph), 0.0, 1.0));
                vec3 pSpecular = distributionGGX(pNoH, a) * visibilitySmithGGXCorrelated(NoV, pNoL, a) * pF * PI;
                color += ((vec3(1.0) - pF) * diffuseColor + pSpecular) * pNoL * radiance;
            }
        }
#endif
    }
    color = mix(color, albedo, material.params.y);
    // vParams.yzw: the MeshRenderer's emissive tint x strength, minus one (so zero, a default
    // instance, multiplies by exactly one). `vColor` (the tint) does not touch emission.
#ifdef MATERIAL_GRAPH
    color += max(gEmissive, vec3(0.0)) * (vec3(1.0) + vParams.yzw);
#else
#ifdef VERTEX_PAINT
    color += material.emissive.rgb * texture(sampler2D(emissiveMap, materialSampler), uv).rgb * (vec3(1.0) + vParams.yzw) * vPaintSurface.z;
#else
    color += material.emissive.rgb * texture(sampler2D(emissiveMap, materialSampler), uv).rgb * (vec3(1.0) + vParams.yzw);
#endif
#endif

    float dist = length(frame.cameraPos.xyz - vWorldPos);
    float fog = 1.0 - exp(-dist * frame.fogColor.w);
    // Height fog (groundColor.w: falloff per world unit of height, 0 = uniform; cameraPos.w: the
    // height where the density is fogColor.w): the optical depth of the exponential density
    // d(y) = d0 exp(-k (y - base)) along the ray from the eye to this fragment, in closed form.
    if (frame.groundColor.w != 0.0) {
        float k = frame.groundColor.w;
        vec3 toEye = vWorldPos - frame.cameraPos.xyz;
        float x = k * toEye.y;  // k x height difference
        float span = abs(x) < 1e-4 ? 1.0 - 0.5 * x : (1.0 - exp(min(-x, 60.0))) / x;
        float atEye = frame.fogColor.w * exp(min(-k * (frame.cameraPos.y - frame.cameraPos.w), 30.0));
        fog = 1.0 - exp(-dist * atEye * span);
    }
    vec3 rgb = mix(color, frame.fogColor.rgb, fog);
#ifdef LIGHT_PROBES
    if (frame.probes.z > 0.5) {
        // The irradiance-only view: the ambient diffuse light of a white surface.
        vec3 indirect = frame.environment.x > 0.5 ? environmentIrradiance(n) : hemisphere(n);
        if (frame.probes.y > 0.5) indirect = probeIrradiance(indirect, vWorldPos, n, v);
        rgb = indirect * ao;
    }
#endif
    // The reflection pass stores c / (1 + c): its 8-bit target can't hold HDR values.
    if (frame.reflectionExtra.w > 0.5) rgb /= 1.0 + rgb;
#ifdef SKIN_SHADING
    // The screen-space subsurface pass (subsurface_blur.frag) scatters this pixel: alpha carries
    // the (fogged) specular luminance, so it can take the diffuse light apart. Opaque only.
    if (skinPush.scatter.w > 0.5 && frame.reflectionExtra.w < 0.5) {
        float specularLuminance = dot(skinSpecularLight * (1.0 - fog), vec3(0.2126, 0.7152, 0.0722));
        opacity = -1.0 - max(specularLuminance, 0.0);
    }
#endif
    outColor = vec4(rgb, opacity);
    outMotion = motionVector(vCurrentClip, vPreviousClip);
}
