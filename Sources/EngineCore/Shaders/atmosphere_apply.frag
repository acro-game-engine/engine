#version 450
#extension GL_GOOGLE_include_directive : require

// Aerial perspective over the scene (SkyMode.atmosphere; SceneRenderer+Atmosphere.swift): a
// post-processing pass on the HDR scene image before bloom and tonemapping. Each pixel with a
// surface (the camera's depth prepass) is dimmed by the air's transmittance up to its distance
// and gets the light the air scattered toward the eye, both read from the aerial perspective
// froxels (sky_aerial.frag): bilinear within the two slices around the distance, linear
// between them (from zero scattering at the eye). Sky pixels are left alone: the sky pass
// already drew the whole ray.

#include "post_common.glsl"

layout(set = 2, binding = 9) uniform texture2D sceneImage;
layout(set = 2, binding = 10) uniform texture2D sceneDepth;
layout(set = 2, binding = 11) uniform texture2D aerialVolume;
layout(set = 2, binding = 18) uniform sampler linearSampler;

layout(push_constant) uniform PushConstants {
    mat4 inverseViewProj;  // the scene's (jittered) view-projection, inverted
    vec4 eye;              // xyz: eye (world), w: 1 with reversed-Z
    vec4 params;           // x: km per world meter, y: aerial perspective range km, z: 1 / render width, w: 1 / render height
} pc;

layout(location = 0) out vec4 outColor;

vec4 slice(vec2 uv, float k) {
    // Stay half a texel inside the slice, so filtering never reads the next one.
    vec2 local = clamp(uv * 32.0, vec2(0.5), vec2(31.5));
    vec2 at = vec2(k * 32.0 + local.x, local.y) / vec2(1024.0, 32.0);
    return textureLod(sampler2D(aerialVolume, linearSampler), at, 0.0);
}

void main() {
    ivec2 p = ivec2(gl_FragCoord.xy);
    vec4 scene = texelFetch(sampler2D(sceneImage, pointSampler), p, 0);
    float z = texelFetch(sampler2D(sceneDepth, pointSampler), p, 0).r;
    bool reversed = pc.eye.w > 0.5;
    if (reversed ? z <= 0.0 : z >= 1.0) {
        outColor = scene;
        return;
    }
    vec2 uv = (vec2(p) + 0.5) * pc.params.zw;
    vec4 h = pc.inverseViewProj * vec4(uv.x * 2.0 - 1.0, 1.0 - uv.y * 2.0, z, 1.0);
    vec3 world = h.xyz / h.w;
    float km = length(world - pc.eye.xyz) * pc.params.x;
    // Slice k ends at range ((k + 1) / 32)^2; s is the fractional slice of this distance.
    float s = sqrt(clamp(km / max(pc.params.y, 1e-4), 0.0, 1.0)) * 32.0 - 1.0;
    vec4 ap;
    if (s < 0.0) {
        ap = mix(vec4(0.0, 0.0, 0.0, 1.0), slice(uv, 0.0), s + 1.0);
    } else {
        float k = floor(s);
        ap = mix(slice(uv, k), slice(uv, min(k + 1.0, 31.0)), s - k);
    }
    outColor = vec4(scene.rgb * ap.a + ap.rgb, scene.a);
}
