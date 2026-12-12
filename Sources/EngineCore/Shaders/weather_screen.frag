#version 450
#extension GL_GOOGLE_include_directive : require

// The weather's screen-space effects (SceneRenderer+Weather.swift): a post-processing pass on the
// HDR scene before bloom and tonemapping, over the camera's depth prepass.
// - Blowing dust, sand or ash: the view ray's optical depth through a density that is 3D value
//   noise scrolled by the wind (Wronski 2014's animated fog density), three samples along the first
//   300 m, Beer-Lambert toward the lit dust color; plus fine grit streaks along the wind.
// - The weather's fog on sky pixels (the lit shaders fog the geometry; the sky pass doesn't).
// - Rain shafts: grey curtains under the cloud base where a slow 2D noise (moving with the wind)
//   says it pours, marched (six steps) from 600 m to 8 km along rays that pass under the clouds (Schneider
//   2015: precipitation in the weather map darkens and drops rain under the clouds).
// - Lightning: a flash brightens the sky (the clouds lit from inside).
// - Raindrops on the lens (Roadmap 9A; `PostProcessSettings.rainOnLens`): while the camera is under
//   the open sky in rain, drops land on the lens and evaporate (or run down) over a few seconds;
//   under cover they dry off. Two layers of hashed cells (big drops, small droplets), at most one
//   drop per cell, so each pixel tests two cells. A drop is a thin lens: it shows the scene behind
//   it flipped and magnified (read from the opposite side of the drop, blurred with three taps),
//   with a darker rim and a small highlight.

#include "post_common.glsl"

layout(set = 2, binding = 9) uniform texture2D sceneImage;
layout(set = 2, binding = 10) uniform texture2D sceneDepth;

// Must match `WeatherScreenUniforms` in WeatherRenderer.swift.
layout(set = 2, binding = 2, std140) uniform Screen {
    mat4 inverseViewProj;
    vec4 eye;        // xyz: eye, w: 1 reversed-Z
    vec4 params;     // x: dust (0-1), y: time (s), zw: wind direction (x, z)
    vec4 dustColor;  // rgb: lit dust color, w: wind speed (m/s)
    vec4 fog;        // rgb: lit fog color, w: fog amount on sky pixels (0-1)
    vec4 flash;      // rgb: how much a flash multiplies the sky's light, w: unused
    vec4 shafts;     // x: rain shaft amount, y: cloud base height (world y), z: ground height, w: unused
    vec4 size;       // xy: 1 / render size, z: sky distance (m), w: unused
    vec4 lens;       // x: drops on the lens (0-1), y: width / height, z: time (s), w: unused
} u;

layout(location = 0) out vec4 outColor;

float hash3(vec3 p) {
    uvec3 q = uvec3(ivec3(floor(p)) + ivec3(1 << 20));
    uint h = (q.x * 1597334677u) ^ (q.y * 3812015801u) ^ (q.z * 2798796415u);
    h *= 1597334677u;
    h ^= h >> 16;
    return float(h & 0xFFFFu) / 65535.0;
}

float noise3(vec3 p) {
    vec3 i = floor(p);
    vec3 f = p - i;
    vec3 w = f * f * (3.0 - 2.0 * f);
    vec2 o = vec2(1.0, 0.0);
    float a = mix(mix(hash3(i), hash3(i + o.xyy), w.x), mix(hash3(i + o.yxy), hash3(i + o.xxy), w.x), w.y);
    float b = mix(mix(hash3(i + o.yyx), hash3(i + o.xyx), w.x), mix(hash3(i + o.yxx), hash3(i + o.xxx), w.x), w.y);
    return mix(a, b, w.z);
}

float noise2(vec2 p) { return noise3(vec3(p, 0.5)); }

// One layer of lens drops: cells `cells` tall; returns the offset (in uv) to read the scene from
// and, in w, the drop's coverage (z: its rim shading, 1 inside ... darker at the edge).
vec4 lensDrop(vec2 uv, float cells, float amount, float time, float layer) {
    vec2 q = vec2(uv.x * u.lens.y, uv.y) * cells;
    vec2 cell = floor(q);
    float seed = hash3(vec3(cell, layer));
    // Each drop lives `life` seconds from a random start, then a new one lands somewhere in the cell.
    float life = mix(2.5, 6.0, hash3(vec3(cell, layer + 7.0)));
    float age = (time + seed * 97.0) / life;
    float generation = floor(age);
    float phase = age - generation;
    vec3 g = vec3(cell + generation * 13.0, layer + 3.0);
    // Fewer drops in light rain; most cells hold none.
    if (hash3(g) > amount * (layer < 0.5 ? 0.22 : 0.3)) return vec4(0.0);
    float radius = mix(0.16, 0.34, hash3(g + 1.0));
    vec2 center = vec2(hash3(g + 2.0), hash3(g + 4.0)) * (1.0 - 2.0 * radius - 0.06) + radius + 0.03;
    // A third of the big drops run down the lens as they age.
    if (layer < 0.5 && hash3(g + 5.0) < 0.33) center.y += phase * phase * 0.35;
    vec2 d = (fract(q) - center) / radius;
    float r2 = dot(d, d);
    // Shrinks as it evaporates.
    float size = 1.0 - smoothstep(0.55, 1.0, phase);
    if (r2 >= size * size) return vec4(0.0);
    float r = sqrt(r2) / max(size, 1e-3);
    float coverage = 1.0 - smoothstep(0.8, 1.0, r);
    // Flipped and magnified: the drop shows the scene from its far side.
    vec2 offset = -d * radius / cells * vec2(1.0 / u.lens.y, 1.0) * 0.7;
    return vec4(offset, 1.0 - 0.3 * smoothstep(0.6, 1.0, r), coverage);
}

void main() {
    ivec2 pixel = ivec2(gl_FragCoord.xy);
    vec3 color = texelFetch(sampler2D(sceneImage, pointSampler), pixel, 0).rgb;
    float alpha = texelFetch(sampler2D(sceneImage, pointSampler), pixel, 0).a;
    float z = texelFetch(sampler2D(sceneDepth, pointSampler), pixel, 0).r;
    bool reversed = u.eye.w > 0.5;
    bool sky = reversed ? z <= 0.0 : z >= 1.0;
    vec2 uv = (vec2(pixel) + 0.5) * u.size.xy;
    vec2 ndc = vec2(uv.x * 2.0 - 1.0, 1.0 - uv.y * 2.0);
    vec4 h = u.inverseViewProj * vec4(ndc, sky ? (reversed ? 1e-6 : 0.999999) : z, 1.0);
    vec3 world = h.xyz / h.w;
    vec3 ray = world - u.eye.xyz;
    float dist = sky ? u.size.z : length(ray);
    vec3 dir = ray / max(length(ray), 1e-5);
    float t = u.params.y;
    vec2 wind = u.params.zw;

    // Rain shafts under the cloud base, beyond 600 m.
    if (u.shafts.x > 0.0 && dist > 600.0) {
        float acc = 0.0;
        float far = min(dist, 8000.0);
        // Rays that stay above the cloud base (looking up) never pass under it.
        bool under = dir.y < 0.0 || u.eye.y + dir.y * far < u.shafts.y;
        for (int i = 0; i < 6 && under; i++) {
            float s = mix(600.0, far, (float(i) + 0.5) / 6.0);
            vec3 p = u.eye.xyz + dir * s;
            if (p.y > u.shafts.y || p.y < u.shafts.z - 50.0) continue;
            vec2 q = (p.xz - wind * t * 8.0) / 2200.0;
            float rain = smoothstep(0.42, 0.72, noise2(q));
            // Streaky curtains: finer noise across the view.
            float streak = 0.6 + 0.4 * noise2(p.xz / 180.0);
            acc += rain * streak * (far - 600.0) / 6.0;
        }
        float shaft = 1.0 - exp(-acc * u.shafts.x * 0.00035);
        color = mix(color, u.fog.rgb * 0.8, shaft);
    }

    // The weather's fog on the sky.
    // Far geometry too: the depth prepass has one sample per pixel, so an MSAA edge against the
    // sky (the ground's far rim) can be sky-colored in the scene but geometry in the prepass.
    if (sky || dist > 1200.0) color = mix(color, u.fog.rgb, u.fog.w);

    // Lightning lights the sky (strongest overhead and toward the clouds).
    if (sky) color *= vec3(1.0) + u.flash.rgb * (0.45 + 0.55 * clamp(dir.y * 2.0 + 0.3, 0.0, 1.0));

    // Blowing dust: optical depth through wind-scrolled noise along the first 300 m.
    float dust = u.params.x;
    if (dust > 0.0) {
        float span = min(dist, 300.0);
        float depth = 0.0;
        vec3 drift = vec3(wind.x, 0.0, wind.y) * u.dustColor.w * t;
        for (int i = 0; i < 3; i++) {
            float s = span * (float(i) + 0.5) / 3.0;
            vec3 p = u.eye.xyz + dir * s - drift;
            // Big billows near the eye, finer detail farther (each sample one octave).
            float n = noise3(p * (i == 0 ? vec3(0.16, 0.3, 0.16) : vec3(0.045, 0.09, 0.045)));
            // Thicker near the ground.
            float ground = exp(-max(p.y - u.shafts.z, 0.0) / 25.0) * 0.6 + 0.4;
            depth += (0.35 + 1.3 * n) * ground * span / 3.0;
        }
        float transmittance = exp(-depth * dust * 0.03);
        color = color * transmittance + u.dustColor.rgb * (1.0 - transmittance);
        // Grit: fine streaks along the wind, moving fast, near the camera.
        vec2 along = normalize(vec2(wind.x, -wind.y) + vec2(1e-4, 0.0));
        vec2 sp = vec2(dot(uv, along), dot(uv, vec2(-along.y, along.x)));
        float grit = noise2(vec2(sp.x * 60.0 - t * u.dustColor.w * 0.6, sp.y * 900.0));
        color += u.dustColor.rgb * smoothstep(0.8, 1.0, grit) * dust * 0.25;
    }

    // Raindrops on the lens.
    if (u.lens.x > 0.0) {
        vec4 big = lensDrop(uv, 7.0, u.lens.x, u.lens.z, 0.0);
        vec4 small = lensDrop(uv, 24.0, u.lens.x, u.lens.z * 1.3, 1.0);
        vec4 drop = big.w > 0.0 ? big : small;
        if (drop.w > 0.0) {
            ivec2 maxTexel = ivec2(1.0 / u.size.xy) - 1;
            vec2 at = (uv + drop.xy) / u.size.xy;
            // Out of focus: three taps around the refracted spot.
            vec3 seen = (loadClamped(sceneImage, ivec2(at), maxTexel) + loadClamped(sceneImage, ivec2(at + vec2(4.0, 1.0)), maxTexel)
                         + loadClamped(sceneImage, ivec2(at + vec2(-1.0, 4.0)), maxTexel)) / 3.0;
            vec3 lit = mix(color, seen, 0.85) * drop.z;
            // A small highlight toward the top left of the drop.
            vec2 toLight = -drop.xy / max(length(drop.xy), 1e-5);
            lit += vec3(luminance(seen) * 0.6 + 0.05) * smoothstep(0.7, 0.95, dot(toLight, normalize(vec2(-0.6, -0.8)))) * (1.0 - drop.z) * 2.0;
            color = mix(color, lit, drop.w * min(u.lens.x * 1.5, 1.0) * 0.85);
        }
    }
    outColor = vec4(color, alpha);
}
