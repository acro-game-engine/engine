#version 450
#extension GL_GOOGLE_include_directive : require
// compile-shaders: gles -DPROBE_DATA_TEXTURE -DNO_CONTACT_SHADOWS

// mesh_skin_paint.frag with the light probes (LIGHT_PROBES, see mesh_surface.glsl): painted skin
// while a frame has ReflectionProbes or IrradianceVolumes.
#define LIGHT_PROBES
#define VERTEX_PAINT
#define SKIN_SHADING
#include "mesh_surface.glsl"
