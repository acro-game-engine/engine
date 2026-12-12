#version 450
// compile-shaders: gles -DFUR_NO_SAMPLE_MASK
// compile-shaders: wgsl -DFUR_NO_SAMPLE_MASK
#extension GL_GOOGLE_include_directive : require

// SceneRenderer's fragment shader for fur: fur_shading.glsl.
#include "fur_shading.glsl"
