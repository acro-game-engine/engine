#version 450
#extension GL_GOOGLE_include_directive : require

// The water surface's vertex stage (SceneRenderer+Water.swift): a grid (or a river strip) moved
// by the body's Gerstner waves at its world position. Shared by the depth pass, the info pass
// (water_info.frag) and the forward fallback (water_forward.frag).

#include "water_common.glsl"

layout(location = 0) in vec3 inPosition;  // body space (rivers: world)
layout(location = 1) in vec4 inExtra;     // xy: flow (m/s, world XZ), z: 1 near a river bank, w: unused

layout(push_constant) uniform Draw {
    mat4 model;    // body space -> world (rest plane)
    vec4 params;   // x: body index
} draw;

layout(location = 0) out vec3 vWorld;
layout(location = 1) out vec4 vRest;      // xy: rest XZ, zw: flow
layout(location = 2) flat out int vBody;

void main() {
    int b = int(draw.params.x);
    vec4 w = draw.model * vec4(inPosition, 1.0);
    vec3 d = waterDisplacement(b, w.xz, water.info.x);
    vec3 p = w.xyz + d;
    vWorld = p;
    vRest = vec4(w.xz, inExtra.xy);
    vBody = b;
    gl_Position = water.viewProj * vec4(p, 1.0);
    gl_Position.y = -gl_Position.y;  // clip space is y-up; see beginPass in VulkanRenderDevice
}
