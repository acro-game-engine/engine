#version 450
#extension GL_GOOGLE_include_directive : require

// Octahedral impostors' shadows and depth prepasses: the three frames' coverage blended as in
// mesh_impostor.frag, cut at the material's alpha cutoff. Writes no color (depth-only pass).

// Must match `SceneRenderer.MaterialUniforms` (see mesh_surface.glsl).
layout(set = 2, binding = 2, std140) uniform MaterialData {
    vec4 baseColor;
    vec4 params;
    vec4 uvRow0;
    vec4 uvRow1;
    vec4 surface;
    vec4 emissive;
    vec4 flags;  // x: alpha cutoff
} material;

layout(set = 2, binding = 9) uniform texture2D baseColorMap;
layout(set = 2, binding = 17) uniform sampler materialSampler;

#include "impostor.glsl"

layout(location = 0) in vec2 vLocal0;
layout(location = 1) in vec4 vImpostorLocal;
layout(location = 2) in vec4 vImpostorBlend;
layout(location = 3) in vec4 vImpostorCells;

void main() {
    float G = vImpostorBlend.w;
    float a = texture(sampler2D(baseColorMap, materialSampler), impostorAtlasUV(vImpostorCells.x, vLocal0, G)).a * vImpostorBlend.x
        + texture(sampler2D(baseColorMap, materialSampler), impostorAtlasUV(vImpostorCells.y, vImpostorLocal.xy, G)).a * vImpostorBlend.y
        + texture(sampler2D(baseColorMap, materialSampler), impostorAtlasUV(vImpostorCells.z, vImpostorLocal.zw, G)).a * vImpostorBlend.z;
    if (material.baseColor.a * a < material.flags.x) discard;
}
