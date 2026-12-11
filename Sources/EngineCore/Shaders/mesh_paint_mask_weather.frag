#version 450
#extension GL_GOOGLE_include_directive : require
// compile-shaders: gles -DPROBE_DATA_TEXTURE -DNO_CONTACT_SHADOWS -DWEATHER_NO_MAP

// mesh_paint_mask.frag with weather (WEATHER_SURFACE, weather_surface.glsl) and the light probes
// (LIGHT_PROBES): what SceneRenderer draws with while the frame's weather wets or snows on surfaces.
#define WEATHER_SURFACE
#define LIGHT_PROBES
#define VERTEX_PAINT
#define ALPHA_MASK
#include "mesh_surface.glsl"
