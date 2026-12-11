#version 450
#extension GL_GOOGLE_include_directive : require

// Atmosphere step 1 (SkyAtmosphere.swift, atmosphere.glsl): the transmittance LUT, 256 x 64.
// Each texel is exp(-optical depth) from radius r along zenith cosine mu to the top of the
// atmosphere (40 midpoint samples). Recomputed only when the air changes.

#include "atmosphere.glsl"

layout(location = 0) out vec4 outColor;

void main() {
    vec2 uv = gl_FragCoord.xy / vec2(256.0, 64.0);
    float r, mu;
    transmittanceParams(uv, r, mu);
    vec3 o = vec3(0.0, r, 0.0);
    vec3 d = vec3(sqrt(max(1.0 - mu * mu, 0.0)), mu, 0.0);
    float span = raySphere(o, d, atmoTop());
    const int STEPS = 40;
    float dt = max(span, 0.0) / float(STEPS);
    vec3 optical = vec3(0.0);
    for (int i = 0; i < STEPS; i++) {
        vec3 p = o + d * ((float(i) + 0.5) * dt);
        optical += medium(length(p) - atmoBottom()).extinction * dt;
    }
    outColor = vec4(exp(-optical), 1.0);
}
