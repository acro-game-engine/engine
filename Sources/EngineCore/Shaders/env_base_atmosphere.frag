#version 450
#extension GL_GOOGLE_include_directive : require

// Environment precomputation, step 1 for the atmosphere sky (see EnvironmentLighting.swift): the
// sky-view LUT as the 512 x 256 equirectangular base image that image-based lighting prefilters,
// without the sun's and moon's disks (the directional light already brings their light) and with
// the cloud layer as an overcast veil (its coverage of grey, lit by the cloud light and the sky),
// so a cloudy sky lights the scene softer and greyer.

#include "atmosphere.glsl"

layout(set = 2, binding = 9) uniform texture2D skyViewLUT;
layout(set = 2, binding = 17) uniform sampler wrapSampler;

layout(location = 0) out vec4 outColor;

void main() {
    vec2 uv = gl_FragCoord.xy / vec2(512.0, 256.0);
    // As environment.glsl's equirectDirection.
    float phi = (uv.x - 0.5) * 2.0 * ATMO_PI, theta = uv.y * ATMO_PI;
    vec3 d = vec3(sin(theta) * sin(phi), cos(theta), -sin(theta) * cos(phi));
    vec3 color = textureLod(sampler2D(skyViewLUT, wrapSampler), skyViewUV(d), 0.0).rgb * atmo.skyTint.rgb + atmo.nightSky.rgb;
    if (atmo.cloudColor.w > 0.5) {
        float above = smoothstep(-0.02, 0.2, d.y);
        vec3 grey = (atmo.cloudLightColor.rgb * (0.08 + 0.25 * max(atmo.cloudLight.y, 0.0)) + atmo.cloudAmbient.rgb * 0.8) * atmo.cloudColor.rgb;
        color = mix(color, grey, clamp(atmo.cloudLayer.z, 0.0, 1.0) * 0.85 * above);
    }
    outColor = vec4(min(max(color, vec3(0.0)), vec3(60000.0)), 1.0);
}
