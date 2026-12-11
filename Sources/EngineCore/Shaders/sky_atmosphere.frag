#version 450
#extension GL_GOOGLE_include_directive : require

// The atmosphere sky (SkyMode.atmosphere, SkyAtmosphere.swift), drawn like sky.frag where the
// depth test finds nothing nearer: the sky-view LUT (both lights' scattering), the night sky's
// own glow, the sun's disk (limb-darkened, reddened by the transmittance LUT along the view), the
// moon's disk (a sphere lit by the sun, so its phase shows by itself), stars turning about the
// celestial pole (fading in with the night, the same transmittance), then the clouds of the
// main view (clouds_resolve.frag's image: premultiplied light, alpha = transmittance). A tiny
// per-pixel relative dither keeps 8-bit output from banding in the smooth gradients.

#include "atmosphere.glsl"

layout(set = 2, binding = 9) uniform texture2D skyViewLUT;
layout(set = 2, binding = 10) uniform texture2D transmittanceLUT;
layout(set = 2, binding = 11) uniform texture2D cloudImage;
layout(set = 2, binding = 17) uniform sampler wrapSampler;   // linear, repeat
layout(set = 2, binding = 18) uniform sampler clampSampler;  // linear, clamped

layout(location = 0) in vec4 vRay;

layout(location = 0) out vec4 outColor;
layout(location = 1) out vec2 outMotion;  // see `PipelineDescriptor.writesMotionVectors`

vec3 viewTransmittance(vec3 o, vec3 d) {
    if (hitsGround(o, d)) return vec3(0.0);
    float r = length(o);
    return textureLod(sampler2D(transmittanceLUT, clampSampler), transmittanceUV(r, dot(o, d) / r), 0.0).rgb;
}

// Smooth value noise on the moon's face (its seas).
float moonNoise(vec2 q) {
    vec2 i = floor(q), f = fract(q);
    f = f * f * (3.0 - 2.0 * f);
    float a = atmoHash(vec3(i, 7.0)), b = atmoHash(vec3(i + vec2(1.0, 0.0), 7.0));
    float c = atmoHash(vec3(i + vec2(0.0, 1.0), 7.0)), e = atmoHash(vec3(i + vec2(1.0, 1.0), 7.0));
    return mix(mix(a, b, f.x), mix(c, e, f.x), f.y);
}

vec3 stars(vec3 d, float pixel) {
    vec3 s = mat3(atmo.starRotation) * d;
    const float density = 140.0;
    vec3 p = s * density;
    vec3 cell = floor(p);
    float h = atmoHash(cell);
    if (h < 0.93) return vec3(0.0);
    vec3 star = cell + 0.5 + (vec3(atmoHash(cell + 11.0), atmoHash(cell + 23.0), atmoHash(cell + 37.0)) - 0.5) * 0.5;
    // Angular distance (radians) from the star's direction.
    float dist = length(normalize(star) - s);
    float magnitude = pow((h - 0.93) / 0.07, 6.0);
    // At least a pixel wide (no shimmering sub-pixel points), energy kept as the width grows.
    float core = 0.0006;
    float radius = max(core, pixel * 0.7);
    float energy = (core * core) / (radius * radius);
    float t = atmoHash(cell + 5.0);
    vec3 tint = mix(vec3(1.0, 0.78, 0.6), vec3(0.7, 0.82, 1.0), t);
    return tint * (0.02 + 0.6 * magnitude) * energy * exp(-dist * dist / (radius * radius));
}

void main() {
    vec3 d = normalize(vRay.xyz / vRay.w);
    vec3 o = vec3(0.0, atmoBottom() + max(atmo.planet.z, 0.001), 0.0);
    vec3 color = textureLod(sampler2D(skyViewLUT, wrapSampler), skyViewUV(d), 0.0).rgb * atmo.skyTint.rgb + atmo.nightSky.rgb;
    vec3 T = viewTransmittance(o, d);
    float pixel = length(fwidth(d));

    // The sun's disk, anti-aliased over a pixel, limb-darkened.
    float cSun = dot(d, atmo.sunDirection.xyz);
    float cosR = atmo.sunDirection.w;
    float sinR = sqrt(max(1.0 - cosR * cosR, 1e-8));
    float edge = clamp((cSun - cosR) / max(pixel * sinR, 1e-6) + 0.5, 0.0, 1.0);
    if (edge > 0.0) {
        float u = clamp(1.0 - (1.0 - cSun) / max(1.0 - cosR, 1e-7), 0.0, 1.0);
        float limb = 1.0 - 0.6 * (1.0 - sqrt(u));
        color += atmo.sunIlluminance.rgb * atmo.sunIlluminance.w * limb * edge * T;
    }

    // The moon: a sphere lit by the sun, with soft seas and a little earthshine.
    vec3 m = atmo.moonDirection.xyz;
    float cMoon = dot(d, m);
    float cosM = atmo.moonDirection.w;
    float sinM = sqrt(max(1.0 - cosM * cosM, 1e-8));
    if (cMoon > cosM - pixel * sinM) {
        vec3 t = normalize(cross(abs(m.y) < 0.99 ? vec3(0.0, 1.0, 0.0) : vec3(1.0, 0.0, 0.0), m));
        vec3 b = cross(m, t);
        vec2 q = vec2(dot(d, t), dot(d, b)) / sinM;
        float r2 = dot(q, q);
        float inside = clamp((1.0 - sqrt(r2)) * sinM / max(pixel, 1e-6) + 0.5, 0.0, 1.0);
        vec3 n = t * q.x + b * q.y - m * sqrt(max(1.0 - r2, 0.0));
        float lit = max(dot(n, atmo.sunDirection.xyz), 0.0);
        float seas = 0.72 + 0.28 * moonNoise(q * 3.0 + 4.0) * (0.6 + 0.4 * moonNoise(q * 9.0 + 1.0));
        vec3 base = atmo.moonIlluminance.rgb / max(atmo.moonIlluminance.w, 0.05);
        color += base * (lit * 14.0 * seas + 0.06) * inside * T;
    }

    // Stars, where it is dark enough.
    if (atmo.nightSky.w > 0.0 && atmo.groundAlbedo.w > 0.0) {
        color += stars(d, pixel) * atmo.groundAlbedo.w * atmo.nightSky.w * T;
    }

    // The main view's clouds over everything behind them.
    if (atmo.extra.w > 0.5) {
        vec4 cloud = textureLod(sampler2D(cloudImage, clampSampler), gl_FragCoord.xy / atmo.screen.xy, 0.0);
        color = color * cloud.a + cloud.rgb;
    }

    color *= atmo.params.y;
    color *= 1.0 + (atmoIGN(gl_FragCoord.xy, 0.0) - 0.5) * (1.5 / 255.0);
    if (atmo.extra.y > 0.5) color /= 1.0 + color;  // the planar reflection pass stores c / (1 + c)
    outColor = vec4(max(color, vec3(0.0)), 1.0);

    vec4 current = atmo.viewProj * vec4(d, 0.0);
    vec4 previous = atmo.previousViewProj * vec4(d, 0.0);
    outMotion = (previous.w <= 0.0 || current.w <= 0.0)
        ? vec2(0.0) : (previous.xy / previous.w - current.xy / current.w) * vec2(0.5, -0.5);
}
