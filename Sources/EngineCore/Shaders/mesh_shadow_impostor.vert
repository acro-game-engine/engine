#version 450
#extension GL_GOOGLE_include_directive : require

// SceneRenderer's shadow and depth prepass vertex shader for octahedral impostors (impostor.glsl):
// the quad turned toward the light (or the prepass's camera) given in the push constants.
layout(set = 0, binding = 0, std140) uniform Frame {
    mat4 viewProj;
    mat4 lightViewProj;
} frame;

layout(push_constant) uniform Push {
    vec4 facing;  // xyz: the viewer's position (w 1) or the direction toward the light (w 0)
} push;

#include "impostor.glsl"

layout(location = 0) in vec3 inPosition;
layout(location = 1) in vec3 inNormal;
layout(location = 2) in vec2 inUV;
layout(location = 3) in vec4 model0;
layout(location = 4) in vec4 model1;
layout(location = 5) in vec4 model2;
layout(location = 6) in vec4 model3;
layout(location = 13) in vec4 inTangent;

layout(location = 0) out vec2 vLocal0;
layout(location = 1) out vec4 vImpostorLocal;
layout(location = 2) out vec4 vImpostorBlend;
layout(location = 3) out vec4 vImpostorCells;

void main() {
    mat4 model = mat4(model0, model1, model2, model3);
    ImpostorCard card = impostorCard(model, inPosition, inNormal, inUV, inTangent.xyz, push.facing);
    gl_Position = frame.lightViewProj * vec4(card.world, 1.0);
    gl_Position.y = -gl_Position.y;  // clip space is y-up; see beginPass in VulkanRenderDevice
    vLocal0 = card.local0;
    vImpostorLocal = vec4(card.local1, card.local2);
    vImpostorBlend = vec4(card.weights, card.grid);
    vImpostorCells = vec4(card.cells, 0.0);
}
