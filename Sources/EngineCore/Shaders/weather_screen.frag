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
    outColor = vec4(color, alpha);
}
