#version 450
#extension GL_GOOGLE_include_directive : require

// Atmosphere step 4, every frame: aerial perspective (Hillaire 2020, section 5.4), the light the
// air scatters toward the eye and its transmittance up to each of 32 depth slices of the view
// frustum, 32 x 32 froxels per slice, stored side by side as a 1024 x 32 image (slice k at
// x = 32 k). Slice k ends at aerialSliceDistance(k) km (quadratic, finer near the eye); world
// distances are scaled by `mieExtra.z` km per meter, so a game-sized world can show more haze.
// atmosphere_apply.frag reads it for every opaque pixel.

#include "atmosphere.glsl"

layout(set = 2, binding = 9) uniform texture2D transmittanceLUT;
layout(set = 2, binding = 10) uniform texture2D multiScatterLUT;
layout(set = 2, binding = 17) uniform sampler lutSampler;

#include "atmosphere_scatter.glsl"

layout(location = 0) out vec4 outColor;

void main() {
    ivec2 texel = ivec2(gl_FragCoord.xy);
    int slice = texel.x / 32;
    vec2 uv = (vec2(texel.x - slice * 32, texel.y) + 0.5) / 32.0;
    // The froxel's view direction (y down in texture space, up in clip space).
    vec4 h = atmo.inverseViewProj * vec4(uv.x * 2.0 - 1.0, 1.0 - uv.y * 2.0, 1.0, 1.0);
    vec3 d = normalize(h.xyz / h.w);
    vec3 o = vec3(0.0, atmoBottom() + max(atmo.planet.z, 0.001), 0.0);
    float tMax = aerialSliceDistance(float(slice));
    // Stop at the ground (a view below the horizon in an elevated world).
    if (hitsGround(o, d)) tMax = min(tMax, raySphere(o, d, atmoBottom()));
    vec3 radiance, transmittance;
    integrateScattering(o, d, tMax, 4 + slice / 3, false, radiance, transmittance);
    outColor = vec4(radiance * atmo.skyTint.rgb, dot(transmittance, vec3(1.0 / 3.0)));
}
