// Shared by the screen-space lighting compute passes (SceneRenderer+ScreenSpace.swift):
// screen_space_prep.comp, screen_space_ao.comp, screen_space_gi.comp, screen_space_reflect.comp,
// screen_space_denoise.comp and screen_space_reflect_blur.comp. Not compiled on its own; rerun
// Scripts/compile-shaders.sh after editing it.
//
// The passes work on a grid of texels: one per pixel on ultra, one per 2x2 pixels below (`grid.z`
// is log2 of the pixels per texel along each axis; texel m stands for pixel m << shift, the top-left
// one, as contact shadows do). Everything lives in storage buffers of 32-bit words, in planes of
// grid.x * grid.y words (plane k of texel i is word k * count + i):
// - geometry (screen_space_prep.comp): 0 view depth (positive meters, a float; 0 for the sky),
//   1 the view-space normal (octahedral, snorm 16 x 2).
// - raw (the three effects, before denoising): 0 ambient occlusion (8 bits) | the view-space bent
//   normal (octahedral, 12 bits each), 1 indirect light (RGB9E5), 2 the fraction of indirect rays
//   that missed (a float), 3 reflection (RGB9E5), 4 its confidence (a float).
// - records (screen_space_denoise.comp and screen_space_reflect_blur.comp; two, used in turn so
//   the temporal filter can read last frame's): what the lit shaders read (screen_space.glsl):
//   0 distance from the eye (a float, low 8 bits cleared) | ambient occlusion (8 bits), 1 the
//   world-space bent normal (octahedral, snorm 16 x 2), 2 indirect light (RGB9E5), 3 the weight
//   left to the probes' ambient light (a float), 4 the sharp reflection (RGB9E5), 5 its confidence
//   and the blurred one's (half floats), 6 the blurred reflection (RGB9E5).

// Must match `ScreenSpaceParams` in SceneRenderer+ScreenSpace.swift (std140).
layout(set = 2, binding = 2, std140) uniform Params {
    mat4 projection;        // the depth prepass's (jittered) projection
    mat4 inverseView;       // view -> world
    mat4 previousViewProj;  // world -> last frame's (jittered) clip space: the history image and records
    vec4 size;              // xy: depth texture size, zw: 1 / size
    vec4 grid;              // xy: texels per row and rows, z: log2 of pixels per texel, w: frame (noise)
    vec4 eye;               // xyz: the eye (world), w: 1 reversed-Z
    vec4 previousEye;       // xyz: last frame's eye, w: 1 when last frame's records are valid
    vec4 unproject;         // view position at view depth d: (d (ndc.x + z) x, d (ndc.y + w) y, -d)
    vec4 linearize;         // view depth of a depth-buffer value z: |(x z + y) / (z' z + w)|
    vec4 ao;                // x: radius (m), y: intensity (exponent), z: slices, w: steps
    vec4 gi;                // x: rays, y: steps, z: max distance (m), w: 1 when the history image is valid
    vec4 trace;             // x: steps, y: max distance (m), z: thickness (m at 1 m), w: unused
    vec4 history;           // xy: history image size, zw: 1 / size
    vec4 flags;             // x: ambient occlusion, y: indirect light, z: reflections (1 on)
} pc;

const float PI = 3.14159265358979;

int texelCount() {
    return int(pc.grid.x) * int(pc.grid.y);
}

// Interleaved gradient noise (Jimenez 2014), shifted per frame (the passes accumulate over frames).
float noise(vec2 p, float salt) {
    p += 5.588238 * (pc.grid.w + salt * 17.0);
    return fract(52.9829189 * fract(dot(p, vec2(0.06711056, 0.00583715))));
}

float viewDepth(float z) {
    float w = pc.linearize.z * z + pc.linearize.w;
    return abs((pc.linearize.x * z + pc.linearize.y) / (abs(w) < 1e-12 ? 1e-12 : w));
}

bool isSky(float z) {
    return pc.eye.w > 0.5 ? z <= 0.0 : z >= 1.0;
}

// A pixel position (not necessarily a center) in normalized device coordinates.
vec2 pixelNDC(vec2 pixel) {
    return vec2(pixel.x * pc.size.z * 2.0 - 1.0, 1.0 - pixel.y * pc.size.w * 2.0);
}

// The pixel center a texel stands for, in normalized device coordinates.
vec2 texelNDC(ivec2 m) {
    return pixelNDC(vec2(m << int(pc.grid.z)) + 0.5);
}

vec3 viewPosition(vec2 ndc, float depth) {
    return vec3(depth * (ndc.x + pc.unproject.z) * pc.unproject.x, depth * (ndc.y + pc.unproject.w) * pc.unproject.y, -depth);
}

// A view-space position's place on the screen in pixels (z: its clip w).
vec3 toPixel(vec3 p) {
    vec4 c = pc.projection * vec4(p, 1.0);
    return vec3((c.x / c.w * 0.5 + 0.5) * pc.size.x, (0.5 - c.y / c.w * 0.5) * pc.size.y, c.w);
}

// Octahedral unit vectors.
vec2 octEncode(vec3 n) {
    n /= abs(n.x) + abs(n.y) + abs(n.z);
    vec2 p = n.xy;
    if (n.z < 0.0) p = (1.0 - abs(p.yx)) * vec2(p.x >= 0.0 ? 1.0 : -1.0, p.y >= 0.0 ? 1.0 : -1.0);
    return p;
}

vec3 octDecode(vec2 p) {
    vec3 n = vec3(p, 1.0 - abs(p.x) - abs(p.y));
    if (n.z < 0.0) n.xy = (1.0 - abs(n.yx)) * vec2(n.x >= 0.0 ? 1.0 : -1.0, n.y >= 0.0 ? 1.0 : -1.0);
    return normalize(n);
}

// RGB9E5 (shared exponent; non-negative HDR color in one word).
uint packRGB9E5(vec3 c) {
    c = clamp(c, vec3(0.0), vec3(65408.0));
    float m = max(c.r, max(c.g, c.b));
    int e = max(-16, int(floor(log2(max(m, 1e-30))))) + 1;
    float scale = exp2(float(e - 9));
    if (int(floor(m / scale + 0.5)) == 512) {
        e += 1;
        scale *= 2.0;
    }
    uvec3 q = uvec3(clamp(floor(c / scale + 0.5), vec3(0.0), vec3(511.0)));
    return q.r | (q.g << 9) | (q.b << 18) | (uint(e + 15) << 27);
}

vec3 unpackRGB9E5(uint v) {
    float scale = exp2(float(int(v >> 27) - 15 - 9));
    return vec3(float(v & 511u), float((v >> 9) & 511u), float((v >> 18) & 511u)) * scale;
}

// The history image (last frame's lit scene at the grid's resolution) at a pixel position of it,
// bilinear with exact loads (identical on every backend).
vec3 historyColor(texture2D image, sampler s, vec2 pixel) {
    vec2 p = pixel - 0.5;
    ivec2 base = ivec2(floor(p));
    vec2 f = p - vec2(base);
    ivec2 maxTexel = ivec2(pc.history.xy) - 1;
    vec3 a = texelFetch(sampler2D(image, s), clamp(base, ivec2(0), maxTexel), 0).rgb;
    vec3 b = texelFetch(sampler2D(image, s), clamp(base + ivec2(1, 0), ivec2(0), maxTexel), 0).rgb;
    vec3 c = texelFetch(sampler2D(image, s), clamp(base + ivec2(0, 1), ivec2(0), maxTexel), 0).rgb;
    vec3 d = texelFetch(sampler2D(image, s), clamp(base + ivec2(1, 1), ivec2(0), maxTexel), 0).rgb;
    return max(mix(mix(a, b, f.x), mix(c, d, f.x), f.y), vec3(0.0));
}

// Where world position `w` was on last frame's image: xy in 0...1 (y down), z: 1 when in front of
// last frame's camera.
vec3 previousUV(vec3 w) {
    vec4 c = pc.previousViewProj * vec4(w, 1.0);
    if (c.w <= 1e-4) return vec3(0.0);
    return vec3(c.x / c.w * 0.5 + 0.5, 0.5 - c.y / c.w * 0.5, 1.0);
}
