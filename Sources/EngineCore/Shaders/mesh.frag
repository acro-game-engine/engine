#version 450
// compile-shaders: gles -DNO_CONTACT_SHADOWS
#extension GL_GOOGLE_include_directive : require

// SceneRenderer's lit forward shader for opaque and blended materials (see mesh_surface.glsl).
#include "mesh_surface.glsl"
