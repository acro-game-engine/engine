// Water shading shared by water_composite.frag (the post-processing pass with refraction,
// screen-space reflections and shore foam) and water_forward.frag (the in-pass fallback). Not
// compiled on its own; rerun Scripts/compile-shaders.sh after editing it.
//
// Light: the scene's sun (with its cascaded shadow), the image-based lighting (or the hemisphere
// ambient when it is off) and the reflection probes, read exactly as the lit mesh shaders read
// them, so the water picks up the sky (procedural, map or atmosphere) and the probes. Fog: the
// same analytic (height) fog as mesh_surface.glsl.

#include "water_common.glsl"

// Must match the prefix of `SceneRenderer.FrameUniforms` (mesh_surface.glsl's `Frame` up to `probes`).
layout(set = 0, binding = 0, std140) uniform Frame {
    mat4 viewProj;
    mat4 lightViewProj;
    mat4 currentViewProj;
    mat4 previousViewProj;
    vec4 lightDir;
    vec4 lightColor;
    vec4 cameraPos;
    vec4 fogColor;
    vec4 skyColor;
    vec4 groundColor;
    vec4 shadowParams;
    vec4 viewDepth;
    vec4 clusterScale;
    vec4 clusterGrid;
    mat4 cascadeMatrices[4];
    mat4 spotShadowMatrices[8];
    vec4 cascadeSplits;
    vec4 cascadeBlendStarts;
    vec4 cascadeNormalOffsets;
    vec4 cascadeBiases;
    vec4 shadowDepthRow;
    vec4 shadowInfo;
    vec4 shadowAtlas;
    vec4 shadowTiles;
    vec4 shadowFaces;
    vec4 shadowLocal;
    vec4 spotShadowParams[8];
    vec4 pointShadowPositions[4];
    vec4 pointShadowParams[4];
    vec4 environment;
    mat4 reflectionViewProj;
    vec4 reflectionPlane;
    vec4 reflectionParams;
    vec4 reflectionExtra;
    vec4 probes;
} frame;

layout(set = 1, binding = 0) uniform sampler2DShadow shadowMap;
layout(set = 2, binding = 14) uniform texture2D environmentAtlas;
layout(set = 2, binding = 17) uniform sampler materialSampler;  // nearest, clamped

#include "shadows.glsl"
#include "environment.glsl"
#include "probes.glsl"

// The sky's radiance along d prefiltered for `roughness` (image-based lighting, else the hemisphere).
vec3 waterEnvironment(vec3 d, float roughness) {
    if (frame.environment.x > 0.5) {
        vec2 uv = equirectUV(environmentDirection(d, frame.environment.zw));
        float level = roughness * 5.0;
        int i = min(int(level), 4);
        vec3 a = sampleEquirect(environmentAtlas, materialSampler, ENV_LEVELS[i], uv);
        vec3 c = sampleEquirect(environmentAtlas, materialSampler, ENV_LEVELS[i + 1], uv);
        return mix(a, c, level - float(i)) * frame.environment.y;
    }
    return mix(frame.groundColor.rgb, frame.skyColor.rgb, d.y * 0.5 + 0.5) * frame.skyColor.w;
}

// Diffuse light arriving at an upward-facing surface (what the water's body scatters).
vec3 waterAmbient() {
    if (frame.environment.x > 0.5) {
        float y[9];
        shBasis(environmentDirection(vec3(0.0, 1.0, 0.0), frame.environment.zw), y);
        vec3 sum = vec3(0.0);
        for (int i = 0; i < 9; i++) {
            sum += texelFetch(sampler2D(environmentAtlas, materialSampler), ENV_SH + ivec2(i, 0), 0).rgb * y[i];
        }
        return max(sum, vec3(0.0)) * frame.environment.y;
    }
    return frame.skyColor.rgb * frame.skyColor.w;
}

float waterSunShadow(vec3 p) {
    if (frame.lightColor.w < 0.5 || frame.shadowInfo.x < 0.5) return 1.0;
    vec3 tint;
    return directionalShadow(p, vec3(0.0, 1.0, 0.0), tint);
}

// The analytic fog of mesh_surface.glsl between the eye and p: returns the fog amount.
float waterFog(vec3 p) {
    float dist = length(frame.cameraPos.xyz - p);
    float fog = 1.0 - exp(-dist * frame.fogColor.w);
    if (frame.groundColor.w != 0.0) {
        float k = frame.groundColor.w;
        vec3 toEye = p - frame.cameraPos.xyz;
        float x = k * toEye.y;
        float span = abs(x) < 1e-4 ? 1.0 - 0.5 * x : (1.0 - exp(min(-x, 60.0))) / x;
        float atEye = frame.fogColor.w * exp(min(-k * (frame.cameraPos.y - frame.cameraPos.w), 30.0));
        fog = 1.0 - exp(-dist * atEye * span);
    }
    return fog;
}

// The water's surface at a pixel: normal (waves and ripples), the crest measure and roughness.
struct WaterSurface {
    vec3 n;
    float crest;      // 0...1: how bunched up the waves are (crest foam)
    float roughness;
    vec2 flow;
};

WaterSurface waterSurface(int b, vec3 p, vec2 flow, float t) {
    WaterBodyGPU body = water.bodies[b];
    vec2 x0 = waterRestPoint(b, p.xz, t);
    vec4 nj = waterNormal(b, x0, t);
    float dist = length(frame.cameraPos.xyz - p);
    // Ripples fade with distance (they would alias), and the roughness grows instead.
    float fade = exp(-dist / 60.0);
    vec2 slope = waterFlowRipples(p.xz, body.flow.x, flow, t) * body.foamColor.w * fade;
    WaterSurface s;
    s.n = normalize(nj.xyz + vec3(-slope.x, 0.0, -slope.y));
    // Crests: the Jacobian falls below ~0.6 and the point rides high.
    float height = p.y - body.surface.x;
    float amp = max(body.flow.w, 1e-3);
    s.crest = clamp((0.75 - nj.w) * 2.5, 0.0, 1.0) * smoothstep(0.1, 0.7, height / amp);
    s.roughness = clamp(mix(body.surface.w, 0.22, clamp(dist / 600.0, 0.0, 1.0)), 0.01, 0.5);
    s.flow = flow;
    return s;
}

// Schlick Fresnel for water (f0 0.02).
float waterFresnel(float NoV) {
    float f = pow(1.0 - clamp(NoV, 0.0, 1.0), 5.0);
    return 0.02 + 0.98 * f;
}

// The sun's glint: GGX times visibility (the engine's light units: scaled by pi).
vec3 waterSunSpecular(vec3 n, vec3 v, float roughness, float shadow) {
    vec3 l = normalize(frame.lightDir.xyz);
    vec3 h = normalize(l + v);
    float NoL = max(dot(n, l), 0.0), NoV = max(dot(n, v), 1e-4), NoH = max(dot(n, h), 0.0);
    float a = roughness * roughness;
    float a2 = a * a;
    float d = NoH * NoH * (a2 - 1.0) + 1.0;
    float D = a2 / (WATER_PI * d * d);
    float gv = NoL * sqrt(NoV * NoV * (1.0 - a2) + a2);
    float gl = NoV * sqrt(NoL * NoL * (1.0 - a2) + a2);
    float V = 0.5 / max(gv + gl, 1e-5);
    float F = waterFresnel(max(dot(v, h), 0.0));
    return frame.lightColor.rgb * frame.lightDir.w * (D * V * F * NoL * WATER_PI) * shadow;
}

// Light the water's body scatters back toward the viewer (sun from above plus the sky's ambient).
vec3 waterScatterLight(float shadow) {
    vec3 l = normalize(frame.lightDir.xyz);
    return waterAmbient() + frame.lightColor.rgb * frame.lightDir.w * max(l.y, 0.0) * (0.35 + 0.65 * shadow) * 0.5;
}
