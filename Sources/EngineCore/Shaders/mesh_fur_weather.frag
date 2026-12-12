#version 450
// compile-shaders: gles -DFUR_NO_SAMPLE_MASK -DWEATHER_NO_MAP
// compile-shaders: wgsl -DFUR_NO_SAMPLE_MASK
#extension GL_GOOGLE_include_directive : require

// mesh_fur.frag with weather (FUR_WEATHER, weather_surface.glsl's weatherFur): fur while the
// frame's weather wets or snows on surfaces (Roadmap 9A).
#define FUR_WEATHER
#include "fur_shading.glsl"
