#version 450
#extension GL_GOOGLE_include_directive : require

// SceneRenderer's lit forward vertex shader for octahedral impostors (`Material.impostor`,
// impostor.glsl): the quad turned toward the camera, with the three frames to blend for
// mesh_impostor.frag. Same inputs and outputs as mesh_vertex.glsl, plus the frames.

// Must match `SceneRenderer.FrameUniforms` (the prefix this shader reads).
layout(set = 0, binding = 0, std140) uniform Frame {
    mat4 viewProj;
    mat4 lightViewProj;
    mat4 currentViewProj;
    mat4 previousViewProj;
    vec4 lightDir;
    vec4 lightColor;
    vec4 cameraPos;
} frame;

#include "impostor.glsl"

layout(location = 0) in vec3 inPosition;
layout(location = 1) in vec3 inNormal;
layout(location = 2) in vec2 inUV;
layout(location = 3) in vec4 model0;
layout(location = 4) in vec4 model1;
layout(location = 5) in vec4 model2;
layout(location = 6) in vec4 model3;
layout(location = 7) in vec4 previous0;
layout(location = 8) in vec4 previous1;
layout(location = 9) in vec4 previous2;
layout(location = 10) in vec4 previous3;
layout(location = 11) in vec4 inColor;
layout(location = 12) in vec4 inParams;
layout(location = 13) in vec4 inTangent;

layout(location = 0) out vec3 vWorldPos;
layout(location = 1) out vec3 vNormal;
layout(location = 2) out vec2 vUV;            // frame 0's local coordinates
layout(location = 3) out vec4 vColor;
layout(location = 5) out vec4 vParams;
layout(location = 6) out vec4 vCurrentClip;
layout(location = 7) out vec4 vPreviousClip;
layout(location = 8) out vec4 vTangent;
layout(location = 4) out vec3 vObjectPos;
layout(location = 11) out vec3 vModel0;       // the object's axes in world space (its normals' frame)
layout(location = 12) out vec3 vModel1;
layout(location = 13) out vec3 vModel2;
layout(location = 9) out vec4 vImpostorLocal; // frames 1 and 2's local coordinates
layout(location = 10) out vec4 vImpostorBlend; // xyz: the frames' weights, w: the grid size
layout(location = 14) out vec4 vImpostorCells; // xyz: the frames' cell numbers

void main() {
    mat4 model = mat4(model0, model1, model2, model3);
    mat4 previousModel = mat4(previous0, previous1, previous2, previous3);
    vec4 eye = vec4(frame.cameraPos.xyz, 1.0);
    ImpostorCard card = impostorCard(model, inPosition, inNormal, inUV, inTangent.xyz, eye);
    // Last frame's corner, from the same frames (only the model moved), for motion vectors.
    ImpostorCard previous = impostorCard(previousModel, inPosition, inNormal, inUV, inTangent.xyz, eye);

    gl_Position = frame.viewProj * vec4(card.world, 1.0);
    gl_Position.y = -gl_Position.y;  // clip space is y-up; see beginPass in VulkanRenderDevice
    vWorldPos = card.world;
    vNormal = card.facing;
    vUV = card.local0;
    vColor = inColor;
    vParams = inParams;
    vCurrentClip = frame.currentViewProj * vec4(card.world, 1.0);
    vPreviousClip = frame.previousViewProj * vec4(previous.world, 1.0);
    vTangent = vec4(card.right, 1.0);
    vObjectPos = card.point;  // the parallax step's ray (mesh_surface.glsl, IMPOSTOR)
    vModel0 = card.axisX;
    vModel1 = card.axisY;
    vModel2 = card.axisZ;
    vImpostorLocal = vec4(card.local1, card.local2);
    vImpostorBlend = vec4(card.weights, card.grid);
    vImpostorCells = vec4(card.cells, 0.0);
}
