// Water (Roadmap 5A; SceneRenderer+Water.swift): the shared uniform block, the Gerstner waves
// and the procedural ripples and foam. Included by water.vert, water_info.frag,
// water_forward.frag and water_composite.frag. Not compiled on its own; rerun
// Scripts/compile-shaders.sh after editing it.
//
// Waves (`WaterWaveSet` in EngineScene/Water/WaterProfile.swift computes the same numbers on the
// CPU, for buoyancy): a rest point x0 moves to x0 + Σ pinchᵢ Dᵢ cos θᵢ horizontally and Σ Aᵢ sin θᵢ
// up, θᵢ = kᵢ (Dᵢ · x0) − ωᵢ t + φᵢ.

const float WATER_PI = 3.14159265;

struct WaterBodyGPU {
    vec4 surface;     // x: rest height, y: first wave, z: wave count, w: roughness
    vec4 color;       // rgb: scattered color (deep water), w: refraction strength
    vec4 shallow;     // rgb: shallow tint, w: reflectivity
    vec4 absorption;  // rgb: absorption per meter, w: 1 screen-space reflections
    vec4 foam;        // x: shore depth (m), y: crest foam, z: amount, w: pattern size (m)
    vec4 foamColor;   // rgb: foam color, w: ripple strength
    vec4 flow;        // x: ripple size (m), y: flow speed (m/s), z: shape (0 ocean, 1 box, 2 river), w: Σ amplitudes
    vec4 extra;       // unused
};

// Must match `WaterUniforms` in SceneRenderer+Water.swift (std140).
layout(set = 2, binding = 2, std140) uniform WaterData {
    mat4 viewProj;
    mat4 inverseViewProj;
    vec4 eye;    // xyz: eye, w: 1 reversed-Z
    vec4 info;   // x: wave time (s), y: bodies, zw: 1 / target size
    WaterBodyGPU bodies[4];
    vec4 waves[64];  // per wave: (dir.x, dir.z, k, ω), (amplitude, pinch, phase, 0)
} water;

vec3 waterDisplacement(int b, vec2 x0, float t) {
    vec3 d = vec3(0.0);
    int first = int(water.bodies[b].surface.y);
    int count = int(water.bodies[b].surface.z);
    for (int i = 0; i < count; i++) {
        vec4 w0 = water.waves[(first + i) * 2];
        vec4 w1 = water.waves[(first + i) * 2 + 1];
        float theta = w0.z * dot(w0.xy, x0) - w0.w * t + w1.z;
        float c = cos(theta), s = sin(theta);
        d.xz += w1.y * w0.xy * c;
        d.y += w1.x * s;
    }
    return d;
}

// The rest point under world XZ x (fixed-point iteration, as `WaterWaveSet.restPoint`).
vec2 waterRestPoint(int b, vec2 x, float t) {
    vec2 x0 = x;
    for (int i = 0; i < 4; i++) x0 = x - waterDisplacement(b, x0, t).xz;
    return x0;
}

// The surface normal at rest point x0, and the horizontal map's Jacobian in w (crests below ~0.5).
vec4 waterNormal(int b, vec2 x0, float t) {
    vec3 dx = vec3(1.0, 0.0, 0.0), dz = vec3(0.0, 0.0, 1.0);
    int first = int(water.bodies[b].surface.y);
    int count = int(water.bodies[b].surface.z);
    for (int i = 0; i < count; i++) {
        vec4 w0 = water.waves[(first + i) * 2];
        vec4 w1 = water.waves[(first + i) * 2 + 1];
        float theta = w0.z * dot(w0.xy, x0) - w0.w * t + w1.z;
        float c = cos(theta), s = sin(theta);
        float qk = w1.y * w0.z * s;
        float ak = w1.x * w0.z * c;
        dx += vec3(-qk * w0.x * w0.x, ak * w0.x, -qk * w0.x * w0.y);
        dz += vec3(-qk * w0.x * w0.y, ak * w0.y, -qk * w0.y * w0.y);
    }
    return vec4(normalize(cross(dz, dx)), dx.x * dz.z - dx.z * dz.x);
}

float waterHash(vec2 p) {
    uvec2 q = uvec2(ivec2(floor(p)) + ivec2(1 << 20));
    uint h = (q.x * 1597334677u) ^ (q.y * 3812015801u);
    h *= 1597334677u;
    h ^= h >> 16;
    return float(h & 0xFFFFu) / 65535.0;
}

// Value noise with its gradient (xy) and value (z).
vec3 waterNoise(vec2 p) {
    vec2 i = floor(p);
    vec2 f = p - i;
    vec2 u = f * f * (3.0 - 2.0 * f);
    vec2 du = 6.0 * f * (1.0 - f);
    float a = waterHash(i), b = waterHash(i + vec2(1.0, 0.0));
    float c = waterHash(i + vec2(0.0, 1.0)), d = waterHash(i + vec2(1.0, 1.0));
    float v = a + (b - a) * u.x + (c - a) * u.y + (a - b - c + d) * u.x * u.y;
    vec2 g = du * vec2(b - a + (a - b - c + d) * u.y, c - a + (a - b - c + d) * u.x);
    return vec3(g, v);
}

// Height-field slope of the ripples at p (two octaves drifting across each other, carried by `flow`).
vec2 waterRippleSlope(vec2 p, float size, vec2 flow, float t) {
    float s = 1.0 / max(size, 0.05);
    vec2 g = waterNoise((p - flow * t) * s + vec2(t * 0.11, t * 0.07)).xy * s;
    g += 0.5 * waterNoise((p - flow * t) * s * 2.3 + vec2(-t * 0.13, t * 0.17) + 17.0).xy * s * 2.3;
    return g * 0.12 * size;
}

// Ripples on moving water: two phases of the flow half a cycle apart, crossfaded so the pattern
// never stretches (Vlachos 2010, "Water Flow in Portal 2").
vec2 waterFlowRipples(vec2 p, float size, vec2 flow, float t) {
    if (dot(flow, flow) < 1e-6) return waterRippleSlope(p, size, vec2(0.0), t);
    float period = 2.0;
    float p0 = fract(t / period), p1 = fract(t / period + 0.5);
    float w = abs(p0 * 2.0 - 1.0);
    vec2 a = waterRippleSlope(p - flow * p0 * period + vec2(3.1, 1.7), size, vec2(0.0), t);
    vec2 b = waterRippleSlope(p - flow * p1 * period, size, vec2(0.0), t);
    return mix(a, b, w);
}

// Foam pattern 0-1 at p (two octaves).
float waterFoamPattern(vec2 p, float size, vec2 flow, float t) {
    float s = 1.0 / max(size, 0.05);
    vec2 q = (p - flow * t) * s;
    float n = waterNoise(q + vec2(t * 0.05, 0.0)).z * 0.65 + waterNoise(q * 2.7 - vec2(0.0, t * 0.08)).z * 0.35;
    return n;
}
