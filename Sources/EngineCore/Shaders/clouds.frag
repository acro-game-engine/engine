#version 450
#extension GL_GOOGLE_include_directive : require

// Volumetric clouds, the march (SkyAtmosphere.swift, clouds.glsl): one ray per texel of a
// reduced-resolution target (quarter or half of the render size), from where the view ray
// enters the cloud layer to where it leaves it (or the march range), `cloudSteps.x` samples
// jittered by interleaved gradient noise turned every frame; clouds_resolve.frag averages the
// frames (temporal reprojection), so few samples per frame converge. Each sample with density:
// - light: a short march toward the light (`cloudSteps.y` samples of growing length, shape noise
//   only) gives the optical depth; Beer's law over three octaves of decreasing extinction,
//   anisotropy and energy (Wrenninge 2013's multiple-scattering approximation, as Hillaire 2016),
//   a two-lobe Henyey-Greenstein phase plus a silver-lining lobe, and Schneider's powder term
//   (darker edges facing away from the light);
// - ambient: the sky's light on the cloud (desaturated) plus a share of the light scattered many
//   times inside the layer, brighter toward the top;
// - integrated with the energy-conserving segment formula (Hillaire 2015).
// Distant clouds are hazed toward the sky behind them (sky-view LUT) and faded out at the range.
// Output: premultiplied radiance, alpha = transmittance.

#include "atmosphere.glsl"

layout(set = 2, binding = 9) uniform texture2D shapeNoise;
layout(set = 2, binding = 10) uniform texture2D detailNoise;
layout(set = 2, binding = 11) uniform texture2D weatherMap;
layout(set = 2, binding = 12) uniform texture2D skyViewLUT;
layout(set = 2, binding = 17) uniform sampler wrapSampler;

#include "clouds.glsl"

layout(location = 0) out vec4 outColor;

float hg(float c, float g) {
    float g2 = g * g;
    return (1.0 - g2) / (4.0 * ATMO_PI * pow(max(1.0 + g2 - 2.0 * g * c, 1e-4), 1.5));
}

// Both hits of a sphere (t0 <= t1); false when missed.
bool sphereHits(vec3 o, vec3 d, float radius, out float t0, out float t1) {
    float b = dot(o, d);
    float c = dot(o, o) - radius * radius;
    float disc = b * b - c;
    if (disc < 0.0) return false;
    float s = sqrt(disc);
    t0 = -b - s;
    t1 = -b + s;
    return true;
}

void main() {
    vec2 uv = gl_FragCoord.xy / atmo.screen.zw;
    vec4 h = atmo.inverseViewProj * vec4(uv.x * 2.0 - 1.0, 1.0 - uv.y * 2.0, 1.0, 1.0);
    vec3 d = normalize(h.xyz / h.w);
    vec3 o = vec3(0.0, atmoBottom() + max(atmo.planet.z, 0.001), 0.0);
    float rEye = length(o);
    float rb = cloudBottomRadius(), rt = cloudTopRadius();
    float b0, b1, t0, t1;
    bool hitBottom = sphereHits(o, d, rb, b0, b1);
    bool hitTop = sphereHits(o, d, rt, t0, t1);
    float tStart = 0.0, tEnd = 0.0;
    if (rEye < rb) {
        // Below the layer: from the bottom shell up to the top shell, unless the ground is in the way.
        if (hitsGround(o, d) || !hitBottom) {
            outColor = vec4(0.0, 0.0, 0.0, 1.0);
            return;
        }
        tStart = b1;
        tEnd = t1;
    } else if (rEye < rt) {
        // Inside: to the bottom shell going down, else to the top.
        tStart = 0.0;
        tEnd = hitBottom && b0 > 0.0 ? b0 : t1;
    } else {
        // Above: from the top shell down to the bottom one (or out again).
        if (!hitTop || t0 < 0.0) {
            outColor = vec4(0.0, 0.0, 0.0, 1.0);
            return;
        }
        tStart = t0;
        tEnd = hitBottom && b0 > 0.0 ? b0 : t1;
    }
    float range = atmo.eye.w;
    if (tStart >= range) {
        outColor = vec4(0.0, 0.0, 0.0, 1.0);
        return;
    }
    tEnd = min(tEnd, range);

    // More samples for long, grazing rays (up to twice the budget).
    float layerKm = cloudTopRadius() - cloudBottomRadius();
    int steps = int(atmo.cloudSteps.x * clamp((tEnd - tStart) / (layerKm * 2.0), 0.5, 2.0));
    int lightSteps = int(atmo.cloudSteps.y);
    float dt = (tEnd - tStart) / float(steps);
    float jitter = atmoIGN(gl_FragCoord.xy, atmo.cloudSteps.w);
    vec3 l = atmo.cloudLight.xyz;
    float cosTheta = dot(d, l);
    float silver = atmo.cloudParams.z;
    float phase = mix(hg(cosTheta, 0.8), hg(cosTheta, -0.3), 0.5) + silver * 0.15 * hg(cosTheta, 0.97);
    float layer = cloudTopRadius() - cloudBottomRadius();
    float sigmaScale = CLOUD_EXTINCTION;

    vec3 radiance = vec3(0.0);
    float T = 1.0;
    float weightedT = 0.0;
    for (int i = 0; i < steps; i++) {
        float t = tStart + (float(i) + jitter) * dt;
        vec3 p = o + d * t;
        float hf;
        float density = cloudDensity(p, true, hf);
        if (density <= 0.0) continue;
        float sigma = density * sigmaScale;
        // Toward the light.
        float od = 0.0;
        float stepLength = layer * 0.04;
        float lt = 0.0;
        for (int k = 0; k < lightSteps; k++) {
            float seg = stepLength * (1.0 + float(k) * 0.8);
            lt += seg * 0.5;
            float lhf;
            od += cloudDensity(p + l * lt, false, lhf) * seg;
            lt += seg * 0.5;
        }
        od *= sigmaScale;
        float energy = 0.0;
        float a = 1.0, b = 1.0, c = 1.0;
        for (int o2 = 0; o2 < 3; o2++) {
            energy += a * exp(-od * b) * mix(hg(cosTheta, 0.8 * c), hg(cosTheta, -0.3 * c), 0.5);
            a *= 0.5;
            b *= 0.4;
            c *= 0.5;
        }
        energy += silver * 0.15 * hg(cosTheta, 0.97) * exp(-od);
        float powder = 1.0 - exp(-sigma * 0.15);
        energy *= mix(powder, 1.0, 0.5 + 0.5 * cosTheta);
        // Sky light on the cloud (desaturated: inside a cloud the sky's blue mixes with the cloud's
        // own scattered light), plus light scattered many times inside the layer (Frostbite's
        // ambient term would be black at the base of a thick deck; overcast bases are grey).
        vec3 skyLight = mix(vec3(dot(atmo.cloudAmbient.rgb, vec3(0.2126, 0.7152, 0.0722))), atmo.cloudAmbient.rgb, 0.6);
        vec3 ambient = (skyLight + atmo.cloudLightColor.rgb * 0.05 * max(atmo.cloudLight.y + 0.2, 0.0)) * mix(0.4, 1.0, hf);
        vec3 S = (atmo.cloudLightColor.rgb * energy * 3.0 + ambient) * atmo.cloudColor.rgb * sigma;
        float stepT = exp(-sigma * dt);
        radiance += T * (S - S * stepT) / max(sigma, 1e-6);
        weightedT += t * T * (1.0 - stepT);
        T *= stepT;
        if (T < 0.01) {
            T = 0.0;
            break;
        }
    }
    float opacity = 1.0 - T;
    if (opacity <= 0.0) {
        outColor = vec4(0.0, 0.0, 0.0, 1.0);
        return;
    }
    // Haze toward the sky behind the cloud, and a fade at the end of the range.
    float distance = weightedT / max(opacity, 1e-4);
    vec3 sky = textureLod(sampler2D(skyViewLUT, wrapSampler), skyViewUV(d), 0.0).rgb * atmo.skyTint.rgb;
    float haze = 1.0 - exp(-distance / max(range * 0.45, 1.0));
    radiance = mix(radiance, sky * opacity, haze * 0.85);
    float fade = 1.0 - smoothstep(range * 0.7, range, distance);
    outColor = vec4(radiance * fade, 1.0 - opacity * fade);
}
