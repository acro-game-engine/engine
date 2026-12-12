#version 450
#extension GL_GOOGLE_include_directive : require

// The water info pass (SceneRenderer+Water.swift): which body covers each pixel and its flow, for
// water_composite.frag. Drawn with the same vertices and depth test as the water depth pass. The
// target is sRGB, so RGB are stored encoded and read back as written; alpha is linear.

#include "water_common.glsl"

layout(location = 0) in vec3 vWorld;
layout(location = 1) in vec4 vRest;
layout(location = 2) flat in int vBody;

layout(location = 0) out vec4 outInfo;

void main() {
    // Flow in m/s mapped from -16...16 to 0...1; alpha: (body + 1) / 4.
    outInfo = vec4(clamp(vRest.zw / 32.0 + 0.5, 0.0, 1.0), 0.0, float(vBody + 1) * 0.25);
}
