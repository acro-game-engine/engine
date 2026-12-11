#version 450
// compile-shaders: gles -DNO_CONTACT_SHADOWS
#extension GL_GOOGLE_include_directive : require

// SceneRenderer's lit forward shader for octahedral impostors (`Material.impostor`): alpha-tested
// like mesh_mask.frag, with the base color and normal blended from three frames of the atlas
// (mesh_impostor.vert, impostor.glsl).
#define ALPHA_MASK
#define IMPOSTOR
#include "mesh_surface.glsl"
