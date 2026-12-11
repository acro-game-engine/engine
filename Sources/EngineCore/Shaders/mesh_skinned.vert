#version 450
#extension GL_GOOGLE_include_directive : require

// mesh.vert for skinned meshes: the vertex is first moved by its blended joint matrices
// (skinning.glsl), this frame's for the position and last frame's for the motion vector.
// Same frame uniforms, instance layout and outputs as mesh.vert, so it pairs with mesh.frag
// and mesh_mask.frag.
layout(set = 0, binding = 0, std140) uniform Frame {
    mat4 viewProj;          // jittered with a temporal upscaler
    mat4 lightViewProj;     // unused here (the shadow passes' projection)
    mat4 currentViewProj;   // unjittered, for motion vectors
    mat4 previousViewProj;  // last frame's, unjittered
} frame;

#include "skinning.glsl"

layout(location = 0) in vec3 inPosition;
layout(location = 1) in vec3 inNormal;
layout(location = 2) in vec2 inUV;
layout(location = 3) in vec4 model0;
layout(location = 4) in vec4 model1;
layout(location = 5) in vec4 model2;
layout(location = 6) in vec4 model3;
layout(location = 7) in vec4 previous0;  // last frame's model matrix, for motion vectors
layout(location = 8) in vec4 previous1;
layout(location = 9) in vec4 previous2;
layout(location = 10) in vec4 previous3;
layout(location = 11) in vec4 inColor;   // linear rgb, a: opacity
layout(location = 12) in vec4 inParams;  // x: receives shadows, yzw: emissive multiplier - 1
layout(location = 13) in vec4 inTangent; // xyz: tangent (increasing U), w: bitangent sign (MeshVertex.tangent)

layout(location = 0) out vec3 vWorldPos;
layout(location = 1) out vec3 vNormal;
layout(location = 2) out vec2 vUV;
layout(location = 3) out vec4 vColor;
layout(location = 5) out vec4 vParams;
layout(location = 6) out vec4 vCurrentClip;   // unjittered, for motion vectors
layout(location = 7) out vec4 vPreviousClip;
layout(location = 8) out vec4 vTangent;       // world-space tangent, w: bitangent sign (mirroring included)
layout(location = 4) out vec3 vObjectPos;     // the position before the model transform (the bind pose), for edge wear
layout(location = 11) out vec3 vModel0;       // the skinned model matrix's columns, for triplanar looks (mesh_surface.glsl)
layout(location = 12) out vec3 vModel1;
layout(location = 13) out vec3 vModel2;

void main() {
    // precise: see skinning.glsl (positions and motion vectors must match between backends).
    precise mat4 model = mat4(model0, model1, model2, model3) * skinMatrix();
    precise mat4 previousModel = mat4(previous0, previous1, previous2, previous3) * previousSkinMatrix();
    precise vec4 world = model * vec4(inPosition, 1.0);
    precise vec4 previousWorld = previousModel * vec4(inPosition, 1.0);

    // Normals by the cofactor matrix, as in mesh.vert (blended joints can scale and shear).
    vec3 a = model[0].xyz, b = model[1].xyz, c = model[2].xyz;
    mat3 cofactor = mat3(cross(b, c), cross(c, a), cross(a, b));
    float handedness = dot(cross(a, b), c) < 0.0 ? -1.0 : 1.0;

    precise vec4 clip = frame.viewProj * world;
    gl_Position = clip;
    gl_Position.y = -gl_Position.y;  // clip space is y-up; see beginPass in VulkanRenderDevice
    vWorldPos = world.xyz;
    vNormal = cofactor * inNormal * handedness;
    vUV = inUV;
    vColor = inColor;
    vParams = inParams;
    precise vec4 currentClip = frame.currentViewProj * world;
    precise vec4 previousClip = frame.previousViewProj * previousWorld;
    vCurrentClip = currentClip;
    vPreviousClip = previousClip;
    vTangent = vec4(mat3(a, b, c) * inTangent.xyz, inTangent.w * handedness);
    vObjectPos = inPosition;
    vModel0 = a;
    vModel1 = b;
    vModel2 = c;
}
