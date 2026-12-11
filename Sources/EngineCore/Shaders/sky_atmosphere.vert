#version 450
#extension GL_GOOGLE_include_directive : require

// The atmosphere sky behind the scene (SkyMode.atmosphere): sky.vert with the atmosphere's
// uniform block (the same prefix: inverseViewProj and extra), so both stages declare the same
// block (GLSL ES links them by name).

#include "atmosphere.glsl"

layout(location = 0) out vec4 vRay;

void main() {
    vec2 p = vec2((gl_VertexIndex << 1) & 2, gl_VertexIndex & 2) * 2.0 - 1.0;
    vRay = atmo.inverseViewProj * vec4(p, atmo.extra.x, 1.0);
    if (atmo.extra.z > 0.5) {
        vec4 nearPoint = atmo.inverseViewProj * vec4(p, 1.0 - atmo.extra.x, 1.0);
        vRay = vec4(vRay.xyz / vRay.w - nearPoint.xyz / nearPoint.w, 1.0);
    }
    gl_Position = vec4(p, atmo.extra.x, 1.0);
    gl_Position.y = -gl_Position.y;  // clip space is y-up; see beginPass in VulkanRenderDevice
}
