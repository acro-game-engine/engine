#version 450
#extension GL_GOOGLE_include_directive : require

// Volumetric clouds, temporal reprojection (SkyAtmosphere.swift): blends this frame's jittered
// march (clouds.frag) into the history. Clouds are kilometers away, so a texel's history is found
// by its view direction alone (last frame's rotation-only view-projection, like the sky's motion
// vectors); it is clamped to the 3 x 3 neighborhood of this frame's march (no ghosting where
// clouds or the view changed) and mixed 10% new. Without valid history (the first frame, a cut,
// a texel just turned into view) the march is used as it is.

#include "atmosphere.glsl"

layout(set = 2, binding = 9) uniform texture2D current;
layout(set = 2, binding = 10) uniform texture2D history;
layout(set = 2, binding = 17) uniform sampler pointSampler;
layout(set = 2, binding = 18) uniform sampler linearSampler;

layout(push_constant) uniform PushConstants {
    vec4 params;  // x: 1 when the history is valid, y: weight of the new frame
} pc;

layout(location = 0) out vec4 outColor;

void main() {
    ivec2 p = ivec2(gl_FragCoord.xy);
    ivec2 size = ivec2(atmo.screen.zw);
    vec4 now = texelFetch(sampler2D(current, pointSampler), p, 0);
    if (pc.params.x < 0.5) {
        outColor = now;
        return;
    }
    vec2 uv = (vec2(p) + 0.5) / atmo.screen.zw;
    vec4 h = atmo.inverseViewProj * vec4(uv.x * 2.0 - 1.0, 1.0 - uv.y * 2.0, 1.0, 1.0);
    vec3 d = normalize(h.xyz / h.w);
    vec4 previous = atmo.previousViewProj * vec4(d, 0.0);
    if (previous.w <= 0.0) {
        outColor = now;
        return;
    }
    vec2 prevUV = vec2(previous.x / previous.w * 0.5 + 0.5, 0.5 - previous.y / previous.w * 0.5);
    if (prevUV.x < 0.0 || prevUV.y < 0.0 || prevUV.x > 1.0 || prevUV.y > 1.0) {
        outColor = now;
        return;
    }
    vec4 lo = now, hi = now;
    for (int y = -1; y <= 1; y++) {
        for (int x = -1; x <= 1; x++) {
            vec4 c = texelFetch(sampler2D(current, pointSampler), clamp(p + ivec2(x, y), ivec2(0), size - 1), 0);
            lo = min(lo, c);
            hi = max(hi, c);
        }
    }
    vec4 past = textureLod(sampler2D(history, linearSampler), prevUV, 0.0);
    past = clamp(past, lo, hi);
    outColor = mix(past, now, pc.params.y);
}
