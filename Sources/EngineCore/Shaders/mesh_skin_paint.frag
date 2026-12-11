#version 450
#extension GL_GOOGLE_include_directive : require
// compile-shaders: gles -DNO_CONTACT_SHADOWS

// mesh_skin.frag with vertex paint (VERTEX_PAINT, `VertexPaint`, after mesh_paint.vert): skin
// whose colour varies over the surface (a mesh build part's `paint`: redder cheeks, darker nostrils).
#define VERTEX_PAINT
#define SKIN_SHADING
#include "mesh_surface.glsl"
