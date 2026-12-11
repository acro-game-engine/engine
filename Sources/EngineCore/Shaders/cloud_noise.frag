#version 450

// The volumetric clouds' tiling 3D noises (SkyAtmosphere.swift), made once on the GPU. The device
// has 2D textures only, so a 3D noise of N^3 texels is stored as N slices of N x N tiles in an
// atlas, each tile with a one-texel border copied from the opposite edge, so hardware bilinear
// filtering inside a tile wraps (clouds.glsl's noise3D blends two slices).
// - mode 0, shape: 64^3 in 8 x 8 tiles (528 x 528): R Perlin-Worley (Perlin fBm remapped by
//   Worley fBm, Schneider 2015), G, B, A Worley fBm at 4, 8 and 16 cells.
// - mode 1, detail: 32^3 in 8 x 4 tiles (272 x 136): R, G, B Worley fBm at 4, 8 and 16 cells.
// - mode 2, weather map: 256 x 256, R coverage (Perlin fBm), G cloud type variation, both tiling.
// Every noise tiles with the texture: lattice coordinates wrap at the period.

layout(push_constant) uniform PushConstants {
    vec4 params;  // x: mode, y: seed
} pc;

layout(location = 0) out vec4 outColor;

vec3 hash3(vec3 p) {
    p = vec3(dot(p, vec3(127.1, 311.7, 74.7)), dot(p, vec3(269.5, 183.3, 246.1)), dot(p, vec3(113.5, 271.9, 124.6)));
    return fract(sin(p + pc.params.y * 0.618) * 43758.5453123);
}

// Worley (cellular) noise of `p` in [0, 1)^3 with `cells` cells per axis, tiling: 1 at a
// feature point, 0 far from all.
float worley(vec3 p, float cells) {
    vec3 q = p * cells;
    vec3 id = floor(q);
    vec3 f = q - id;
    float best = 1e9;
    for (int z = -1; z <= 1; z++) {
        for (int y = -1; y <= 1; y++) {
            for (int x = -1; x <= 1; x++) {
                vec3 o = vec3(x, y, z);
                vec3 cell = mod(id + o, vec3(cells));
                vec3 point = o + hash3(cell);
                vec3 d = point - f;
                best = min(best, dot(d, d));
            }
        }
    }
    return 1.0 - clamp(sqrt(best), 0.0, 1.0);
}

float worleyFbm(vec3 p, float cells) {
    return worley(p, cells) * 0.625 + worley(p, cells * 2.0) * 0.25 + worley(p, cells * 4.0) * 0.125;
}

// Gradient (Perlin) noise, tiling with `period` lattice cells per axis, about -1..1.
float gradient(vec3 p, float period) {
    vec3 q = p * period;
    vec3 i = floor(q);
    vec3 f = q - i;
    vec3 u = f * f * f * (f * (f * 6.0 - 15.0) + 10.0);
    float n[8];
    for (int k = 0; k < 8; k++) {
        vec3 o = vec3(float(k & 1), float((k >> 1) & 1), float((k >> 2) & 1));
        vec3 g = normalize(hash3(mod(i + o, vec3(period))) * 2.0 - 1.0 + 1e-4);
        n[k] = dot(g, f - o);
    }
    float x00 = mix(n[0], n[1], u.x), x10 = mix(n[2], n[3], u.x);
    float x01 = mix(n[4], n[5], u.x), x11 = mix(n[6], n[7], u.x);
    return mix(mix(x00, x10, u.y), mix(x01, x11, u.y), u.z) * 1.6;
}

float perlinFbm(vec3 p, float period, int octaves) {
    float sum = 0.0, amplitude = 0.5, total = 0.0;
    for (int o = 0; o < octaves; o++) {
        sum += gradient(p, period) * amplitude;
        total += amplitude;
        period *= 2.0;
        amplitude *= 0.5;
    }
    return sum / total;
}

float remap(float x, float a, float b, float c, float d) {
    return c + (x - a) / max(b - a, 1e-5) * (d - c);
}

void main() {
    ivec2 texel = ivec2(gl_FragCoord.xy);
    int mode = int(pc.params.x + 0.5);
    if (mode == 2) {
        vec3 p = vec3((vec2(texel) + 0.5) / 256.0, 0.37);
        float coverage = perlinFbm(p, 4.0, 5) * 0.5 + 0.5;
        coverage = clamp(remap(coverage, 0.3, 0.75, 0.0, 1.0), 0.0, 1.0);
        float type = perlinFbm(p + vec3(0.0, 0.0, 0.41), 2.0, 3) * 0.5 + 0.5;
        outColor = vec4(coverage, type, 0.0, 1.0);
        return;
    }
    int size = mode == 0 ? 64 : 32;
    int tilesX = 8;
    int tile = size + 2;
    int tx = texel.x / tile, ty = texel.y / tile;
    // The border repeats the opposite edge.
    int lx = (texel.x - tx * tile - 1 + size) % size;
    int ly = (texel.y - ty * tile - 1 + size) % size;
    ivec2 local = ivec2(lx, ly);
    int slice = ty * tilesX + tx;
    vec3 p = (vec3(vec2(local), float(slice)) + 0.5) / float(size);
    if (mode == 0) {
        float worleyLow = worleyFbm(p, 4.0);
        float perlin = clamp(perlinFbm(p, 4.0, 4) * 0.5 + 0.5, 0.0, 1.0);
        float perlinWorley = clamp(remap(perlin, 0.0, 1.0, worleyLow, 1.0), 0.0, 1.0);
        outColor = vec4(perlinWorley, worleyLow, worleyFbm(p, 8.0), worleyFbm(p, 16.0));
    } else {
        outColor = vec4(worleyFbm(p, 4.0), worleyFbm(p, 8.0), worleyFbm(p, 16.0), 1.0);
    }
}
