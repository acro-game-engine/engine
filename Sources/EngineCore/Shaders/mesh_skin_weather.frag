#version 450
#extension GL_GOOGLE_include_directive : require
// compile-shaders: gles -DPROBE_DATA_TEXTURE -DNO_CONTACT_SHADOWS -DWEATHER_NO_MAP

// mesh_skin.frag with weather (WEATHER_SURFACE, weather_surface.glsl) and the light probes
// (LIGHT_PROBES): skin while the frame's weather wets or snows on surfaces (Roadmap 9A).
#define WEATHER_SURFACE
#define LIGHT_PROBES
#define SKIN_SHADING
#include "mesh_surface.glsl"
