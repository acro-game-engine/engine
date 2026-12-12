#version 450
#extension GL_GOOGLE_include_directive : require
// compile-shaders: gles -DPROBE_DATA_TEXTURE

// The water drawn inside the scene pass (SceneRenderer+Water.swift), where the post-processing
// pass isn't available: the editor's views and previews (`renderView`), and devices without
// post-processing. Blended (premultiplied alpha) over what is behind it: the Gerstner and ripple
// normal, Fresnel reflection of the probes and the sky, the sun's glint, crest foam, and a body
// color as opaque as a few meters of the water would be. No refraction, screen-space
// reflections or shore foam (they need the scene's color and depth).

#include "water_shading.glsl"

layout(location = 0) in vec3 vWorld;
layout(location = 1) in vec4 vRest;
layout(location = 2) flat in int vBody;

layout(location = 0) out vec4 outColor;

void main() {
    int b = vBody;
    WaterBodyGPU body = water.bodies[b];
    float t = water.info.x;
    vec2 flow = body.flow.z > 1.5 ? vRest.zw : vec2(0.0);
    WaterSurface s = waterSurface(b, vWorld, flow, t);
    vec3 v = normalize(frame.cameraPos.xyz - vWorld);
    if (dot(s.n, v) < 0.0) s.n = normalize(s.n - 2.0 * dot(s.n, v) * v);
    float NoV = max(dot(s.n, v), 1e-3);
    float shadow = waterSunShadow(vWorld);
    // A nominal 3 m of water seen along the view ray.
    vec3 transmittance = exp(-body.absorption.rgb * (3.0 / max(NoV, 0.2)));
    float opacity = clamp(1.0 - dot(transmittance, vec3(0.3333)), 0.35, 1.0);
    vec3 scatter = body.color.rgb * waterScatterLight(shadow);
    vec3 r = reflect(-v, s.n);
    r.y = max(r.y, 0.02);
    r = normalize(r);
    vec3 reflected = probeReflection(waterEnvironment(r, s.roughness), vWorld, r, s.roughness);
    float F = waterFresnel(NoV) * body.shallow.w;
    // Premultiplied: the body's scattered light covers `opacity`, the reflection adds on top.
    vec3 color = scatter * opacity * (1.0 - F) + reflected * F + waterSunSpecular(s.n, v, s.roughness, shadow) * body.shallow.w;
    float alpha = opacity + (1.0 - opacity) * F;
    float pattern = waterFoamPattern(vWorld.xz, body.foam.w, flow, t);
    float foam = clamp(s.crest * body.foam.y * smoothstep(0.35, 0.8, pattern) * body.foam.z, 0.0, 1.0);
    vec3 foamColor = body.foamColor.rgb * (waterScatterLight(shadow) + frame.lightColor.rgb * frame.lightDir.w * 0.2);
    color = mix(color, foamColor, foam);
    alpha = mix(alpha, 1.0, foam);
    float fog = waterFog(vWorld);
    color = mix(color, frame.fogColor.rgb * alpha, fog);
    outColor = vec4(color, alpha);
}
