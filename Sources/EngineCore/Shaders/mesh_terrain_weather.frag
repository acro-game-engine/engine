#version 450
#extension GL_GOOGLE_include_directive : require
// compile-shaders: gles -DGRAPH_VALUES_UNIFORM=1024 -DNO_CONTACT_SHADOWS -DWEATHER_NO_MAP

// mesh_terrain.frag with weather (WEATHER_SURFACE, weather_surface.glsl): what SceneRenderer draws
// terrains with while the frame's weather wets or snows on surfaces.
#define MATERIAL_GRAPH
#define TERRAIN_SPLAT
#define WEATHER_SURFACE
#include "mesh_surface.glsl"
