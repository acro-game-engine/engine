#version 450
#extension GL_GOOGLE_include_directive : require

// Screen-space lighting's history image (SceneRenderer+ScreenSpace.swift): the frame's lit HDR
// scene, as the scene pass left it (before fog, depth of field and tonemapping), at the effects'
// grid resolution: each output pixel averages the 2x2 scene pixels of its texel (or copies one
// on ultra). Next frame's indirect light and reflections read it where their rays hit. Values
// are kept finite and below half-float range, and skin's alpha mark is dropped.

#include "post_common.glsl"

layout(set = 2, binding = 9) uniform texture2D sceneImage;

layout(push_constant) uniform PushConstants {
    ivec4 info;  // x: log2 of scene pixels per output pixel along each axis, yz: the scene's size - 1
} pc;

layout(location = 0) out vec4 outColor;

void main() {
    ivec2 base = ivec2(gl_FragCoord.xy) << pc.info.x;
    ivec2 maxTexel = pc.info.yz;
    int n = 1 << pc.info.x;
    vec3 sum = vec3(0.0);
    for (int y = 0; y < n; y++) {
        for (int x = 0; x < n; x++) sum += loadClamped(sceneImage, base + ivec2(x, y), maxTexel);
    }
    vec3 c = sum / float(n * n);
    // NaN or infinity (a broken material) would spread through every effect: drop it.
    if (!(abs(c.r) + abs(c.g) + abs(c.b) < 1e30)) c = vec3(0.0);  // NaN compares false
    outColor = vec4(clamp(c, vec3(0.0), vec3(60000.0)), 1.0);
}
