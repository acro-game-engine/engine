#version 450
#extension GL_GOOGLE_include_directive : require
// compile-shaders: gles -DPROBE_DATA_TEXTURE

// The water's post-processing pass (SceneRenderer+Water.swift), on the HDR scene before bloom
// and tonemapping, with post.vert's fullscreen triangle. Where the water depth pass is nearer
// than the scene's depth prepass, the pixel shows water:
// - the surface: Gerstner normal at the rest point under the pixel (water_common.glsl) plus
//   procedural ripples carried by a river's flow;
// - refraction: the scene behind, offset along the normal (by less where the water is thin) and
//   only where the offset pixel is still under the water;
// - depth color: Beer-Lambert absorption over the view ray's path through the water, toward the
//   light the water scatters (its color);
// - reflection: a screen-space march of the scene (depth prepass and color) along the reflected
//   ray, falling back to the reflection probes and the sky (probes.glsl over the image-based
//   lighting), mixed by Schlick's Fresnel;
// - the sun's glint (GGX) under its cascaded shadow;
// - foam where the water is shallow over the scene's geometry (from the depth prepass) and on
//   crests, broken up by a drifting pattern;
// - the scene's analytic fog.

#include "water_shading.glsl"

layout(set = 2, binding = 9) uniform texture2D sceneImage;
layout(set = 2, binding = 10) uniform texture2D sceneDepth;
layout(set = 2, binding = 11) uniform texture2D waterDepth;
layout(set = 2, binding = 12) uniform texture2D waterInfo;

layout(location = 0) out vec4 outColor;

bool reversedZ() { return water.eye.w > 0.5; }

bool isFar(float z) { return reversedZ() ? z <= 0.0 : z >= 1.0; }

// Nearer in depth-buffer terms.
bool nearer(float a, float b) { return reversedZ() ? a > b : a < b; }

vec3 worldAt(vec2 uv, float z) {
    vec2 ndc = vec2(uv.x * 2.0 - 1.0, 1.0 - uv.y * 2.0);
    vec4 h = water.inverseViewProj * vec4(ndc, z, 1.0);
    return h.xyz / h.w;
}

ivec2 sizeInt() { return ivec2(textureSize(sampler2D(sceneImage, materialSampler), 0)); }

float depthAt(ivec2 p) {
    return texelFetch(sampler2D(sceneDepth, materialSampler), clamp(p, ivec2(0), sizeInt() - 1), 0).r;
}

vec3 colorAt(ivec2 p) {
    return texelFetch(sampler2D(sceneImage, materialSampler), clamp(p, ivec2(0), sizeInt() - 1), 0).rgb;
}

// Screen-space reflection: marches the reflected ray in world space, projects each step and
// compares with the depth prepass; refines the hit by bisection. Returns the color and a
// confidence in w (0: no hit, fall back to probes and sky).
vec4 screenSpaceReflection(vec3 p, vec3 r) {
    ivec2 size = sizeInt();
    const int steps = 24;
    float maxDistance = 80.0;
    float tPrev = 0.0;
    for (int i = 1; i <= steps; i++) {
        float f = float(i) / float(steps);
        float t = maxDistance * f * f;
        vec3 q = p + r * t;
        vec4 c = water.viewProj * vec4(q, 1.0);
        if (c.w <= 0.0) break;
        vec3 ndc = c.xyz / c.w;
        vec2 uv = vec2(ndc.x * 0.5 + 0.5, 0.5 - ndc.y * 0.5);
        if (uv.x < 0.0 || uv.x > 1.0 || uv.y < 0.0 || uv.y > 1.0) break;
        float z = depthAt(ivec2(uv * vec2(size)));
        if (!isFar(z) && nearer(z, ndc.z)) {
            // Behind the scene here: a hit if the scene surface is within a thickness of the ray.
            vec3 s = worldAt(uv, z);
            float behind = length(q - water.eye.xyz) - length(s - water.eye.xyz);
            float thickness = 0.5 + t * 0.08;
            if (behind > thickness) { tPrev = t; continue; }
            float lo = tPrev, hi = t;
            for (int k = 0; k < 4; k++) {
                float mid = 0.5 * (lo + hi);
                vec4 cm = water.viewProj * vec4(p + r * mid, 1.0);
                vec3 nm = cm.xyz / cm.w;
                vec2 um = vec2(nm.x * 0.5 + 0.5, 0.5 - nm.y * 0.5);
                float zm = depthAt(ivec2(um * vec2(size)));
                if (!isFar(zm) && nearer(zm, nm.z)) hi = mid; else lo = mid;
            }
            vec4 ch = water.viewProj * vec4(p + r * hi, 1.0);
            vec2 uh = vec2(ch.x / ch.w * 0.5 + 0.5, 0.5 - ch.y / ch.w * 0.5);
            vec2 edge = min(uh, 1.0 - uh);
            float conf = clamp(min(edge.x, edge.y) * 10.0, 0.0, 1.0) * (1.0 - f * f);
            return vec4(colorAt(ivec2(uh * vec2(size))), conf);
        }
        tPrev = t;
    }
    return vec4(0.0);
}

void main() {
    ivec2 pixel = ivec2(gl_FragCoord.xy);
    vec4 scene = texelFetch(sampler2D(sceneImage, materialSampler), pixel, 0);
    float wz = texelFetch(sampler2D(waterDepth, materialSampler), pixel, 0).r;
    float sz = texelFetch(sampler2D(sceneDepth, materialSampler), pixel, 0).r;
    vec4 info = texelFetch(sampler2D(waterInfo, materialSampler), pixel, 0);
    int b = int(info.a * 4.0 + 0.5) - 1;
    if (isFar(wz) || b < 0 || b > 3 || nearer(sz, wz)) {
        outColor = scene;
        return;
    }
    WaterBodyGPU body = water.bodies[b];
    vec2 uv = (vec2(pixel) + 0.5) * water.info.zw;
    vec3 p = worldAt(uv, wz);
    vec2 flow = (info.rg - 0.5) * 32.0;
    if (body.flow.z < 1.5) flow = vec2(0.0);
    float t = water.info.x;
    WaterSurface s = waterSurface(b, p, flow, t);
    vec3 v = normalize(water.eye.xyz - p);
    // Seen from below (the camera under the surface) the normal faces away; light it from its side.
    if (dot(s.n, v) < 0.0) s.n = normalize(s.n - 2.0 * dot(s.n, v) * v);
    float NoV = max(dot(s.n, v), 1e-3);
    float shadow = waterSunShadow(p);

    // What is behind the surface, and how much water the view ray crosses to get there.
    bool open = isFar(sz);
    vec3 bed = open ? p - v * 1000.0 : worldAt(uv, sz);
    float thickness = open ? 1000.0 : length(bed - p);
    float depthBelow = open ? 1000.0 : max(p.y - bed.y, 0.0);
    // Refraction: offset along the normal's tilt, by less where the water is thin.
    vec2 offset = s.n.xz * body.color.w * 0.06 * clamp(thickness * 0.5, 0.0, 1.0);
    ivec2 refracted = pixel + ivec2(offset * vec2(sizeInt()));
    float rz = depthAt(refracted);
    vec3 behind = scene.rgb;
    if (nearer(wz, rz) || isFar(rz)) {
        behind = colorAt(refracted);
        if (!isFar(rz)) thickness = max(length(worldAt((vec2(refracted) + 0.5) * water.info.zw, rz) - p), 0.0);
        else thickness = 1000.0;
    }
    vec3 transmittance = exp(-body.absorption.rgb * thickness);
    vec3 scatter = body.color.rgb * waterScatterLight(shadow);
    vec3 under = behind * body.shallow.rgb * transmittance + scatter * (vec3(1.0) - transmittance);

    // Reflection: screen space, then probes and the sky.
    vec3 r = reflect(-v, s.n);
    r.y = max(r.y, 0.02);
    r = normalize(r);
    vec3 reflected = probeReflection(waterEnvironment(r, s.roughness), p, r, s.roughness);
    if (body.absorption.w > 0.5) {
        vec4 ssr = screenSpaceReflection(p + s.n * 0.05, r);
        reflected = mix(reflected, ssr.rgb, ssr.a);
    }
    float F = waterFresnel(NoV) * body.shallow.w;
    vec3 color = mix(under, reflected, F) + waterSunSpecular(s.n, v, s.roughness, shadow) * body.shallow.w;

    // Foam: shallow water over geometry, and crests.
    float pattern = waterFoamPattern(p.xz, body.foam.w, s.flow, t);
    // Solid at the waterline, broken up by the pattern further out.
    // On steep geometry (a wall, a floating crate's side) the band is narrower: the depth counts
    // as if along the slope, from the bed's normal reconstructed from the neighboring depths.
    float shore = 0.0;
    if (body.foam.x > 0.0 && !open) {
        vec3 bx = worldAt((vec2(pixel + ivec2(1, 0)) + 0.5) * water.info.zw, depthAt(pixel + ivec2(1, 0)));
        vec3 by = worldAt((vec2(pixel + ivec2(0, 1)) + 0.5) * water.info.zw, depthAt(pixel + ivec2(0, 1)));
        vec3 bn = cross(bx - bed, by - bed);
        float up = dot(bn, bn) > 1e-12 ? abs(normalize(bn).y) : 1.0;
        shore = 1.0 - smoothstep(0.0, body.foam.x, depthBelow / max(up, 0.15));
        shore *= shore;
    }
    float foam = max(shore * smoothstep(0.35, 0.85, pattern + shore * 0.5), s.crest * body.foam.y * smoothstep(0.35, 0.8, pattern));
    foam = clamp(foam * body.foam.z, 0.0, 1.0);
    color = mix(color, body.foamColor.rgb * (waterScatterLight(shadow) + frame.lightColor.rgb * frame.lightDir.w * 0.2), foam);

    color = mix(color, frame.fogColor.rgb, waterFog(p));
    outColor = vec4(color, scene.a);
}
