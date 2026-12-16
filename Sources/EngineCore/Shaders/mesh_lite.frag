#version 450
// compile-shaders: gles -DNO_CONTACT_SHADOWS -DNO_SCREEN_SPACE -DMESH_LITE
#extension GL_GOOGLE_include_directive : require

// mesh.frag for the common case, with less compiled in: SceneRenderer draws plain meshes
// (`PipelineKey.lite`) with it in frames without screen-space lighting or contact shadows,
// for materials without triplanar mapping, worn edges, a baked surface or a planar reflection
// (MESH_LITE in mesh_surface.glsl). Those branches are skipped at runtime in mesh.frag anyway,
// but their code still costs registers: on an Adreno 710 this shader takes SampleGame's lit pass
// from 18 ms to 10 at 3600x1620.
#define NO_CONTACT_SHADOWS
#define NO_SCREEN_SPACE
#define MESH_LITE
#include "mesh_surface.glsl"
