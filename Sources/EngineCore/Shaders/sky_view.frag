#version 450
#extension GL_GOOGLE_include_directive : require

// Atmosphere step 3, every frame: the sky-view LUT, 256 x 128 (Hillaire 2020, section 5.3): the
// sky's radiance seen from the eye's altitude in every world direction (see skyViewUV), lit by
// the sun and the moon, 32 samples per ray spaced quadratically; rays that hit the planet end on
// its lit ground. The sky pass and the environment (image-based lighting) read it, adding the
// sun's and moon's disks and the stars themselves.

#include "atmosphere.glsl"

layout(set = 2, binding = 9) uniform texture2D transmittanceLUT;
layout(set = 2, binding = 10) uniform texture2D multiScatterLUT;
layout(set = 2, binding = 17) uniform sampler lutSampler;

#include "atmosphere_scatter.glsl"

layout(location = 0) out vec4 outColor;

void main() {
    vec2 uv = gl_FragCoord.xy / vec2(256.0, 128.0);
    vec3 d = skyViewDirection(uv);
    vec3 o = vec3(0.0, atmoBottom() + max(atmo.planet.z, 0.001), 0.0);
    bool ground = hitsGround(o, d);
    float tMax = ground ? raySphere(o, d, atmoBottom()) : raySphere(o, d, atmoTop());
    vec3 radiance, transmittance;
    integrateScattering(o, d, max(tMax, 0.0), 32, true, radiance, transmittance);
    if (ground) {
        vec3 p = o + d * tMax;
        vec3 n = normalize(p);
        vec3 lit = lightTransmittance(p, atmo.sunDirection.xyz) * max(dot(n, atmo.sunDirection.xyz), 0.0) * atmo.sunIlluminance.rgb
            + lightTransmittance(p, atmo.moonDirection.xyz) * max(dot(n, atmo.moonDirection.xyz), 0.0) * atmo.moonIlluminance.rgb;
        radiance += transmittance * lit * atmo.groundAlbedo.rgb / ATMO_PI;
    }
    outColor = vec4(radiance, 1.0);
}
