#version 450
#extension GL_GOOGLE_include_directive : require

// Cloud shadows (SkyAtmosphere.swift): a 256 x 256 map of the clouds' transmittance toward the
// light over a square of `cloudShadow.z` meters around the camera (texel-snapped, so it doesn't
// crawl as the camera moves), for ground points at `cloudShadow.w` meters. Each texel marches 16
// samples (shape noise only) through the layer along the light; R stores the visibility
// mix(1, transmittance, shadow strength). contact_shadows.comp multiplies it into the sun's
// screen-space shadow mask, so the lit mesh shaders need no change.

#include "atmosphere.glsl"

layout(set = 2, binding = 9) uniform texture2D shapeNoise;
layout(set = 2, binding = 10) uniform texture2D detailNoise;
layout(set = 2, binding = 11) uniform texture2D weatherMap;
layout(set = 2, binding = 17) uniform sampler wrapSampler;

#include "clouds.glsl"

layout(location = 0) out vec4 outColor;

void main() {
    vec2 uv = gl_FragCoord.xy / 256.0;
    vec3 l = atmo.cloudLight.xyz;
    if (l.y < 0.03 || atmo.cloudColor.w < 0.5) {
        outColor = vec4(1.0);
        return;
    }
    vec2 world = atmo.cloudShadow.xy + (uv - 0.5) * atmo.cloudShadow.z;
    float y = atmo.cloudShadow.w * 0.001;
    // The ground point in the atmosphere's frame (km, eye above the origin).
    vec3 g = vec3((world.x - atmo.eye.x) * 0.001, atmoBottom() + y, (world.y - atmo.eye.z) * 0.001);
    float t0 = max(atmo.cloudLayer.x - y, 0.0) / l.y;
    float t1 = max(atmo.cloudLayer.y - y, 0.0) / l.y;
    t1 = min(t1, t0 + 30.0);
    const int STEPS = 16;
    float dt = (t1 - t0) / float(STEPS);
    float od = 0.0;
    for (int i = 0; i < STEPS; i++) {
        float hf;
        od += cloudDensity(g + l * (t0 + (float(i) + 0.5) * dt), false, hf) * dt;
    }
    float T = exp(-od * CLOUD_EXTINCTION);
    outColor = vec4(vec3(mix(1.0, T, atmo.cloudWind.w)), 1.0);
}
