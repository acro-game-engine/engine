#version 450
#extension GL_GOOGLE_include_directive : require

// Atmosphere step 2: the multiple-scattering LUT, 32 x 32 (Hillaire 2020, section 5.5). For a
// point at altitude (v) under a sun at zenith cosine (u, -1..1), 64 directions on the sphere
// each integrate single scattering of a unit sun (isotropic phase) and the fraction f of light
// scattered back toward the point; the ground (its albedo, lit by the sun) closes rays that
// hit it. All orders of isotropic scattering then sum to Psi = L2 / (1 - f_ms).

#include "atmosphere.glsl"

layout(set = 2, binding = 9) uniform texture2D transmittanceLUT;
layout(set = 2, binding = 17) uniform sampler lutSampler;

layout(location = 0) out vec4 outColor;

vec3 lutT(float r, float mu) {
    return textureLod(sampler2D(transmittanceLUT, lutSampler), transmittanceUV(r, mu), 0.0).rgb;
}

void main() {
    vec2 uv = gl_FragCoord.xy / 32.0;
    float muSun = uv.x * 2.0 - 1.0;
    float r = atmoBottom() + clamp(uv.y, 0.002, 0.998) * (atmoTop() - atmoBottom());
    vec3 o = vec3(0.0, r, 0.0);
    vec3 sun = vec3(sqrt(max(1.0 - muSun * muSun, 0.0)), muSun, 0.0);
    const int DIRS = 64;
    const int STEPS = 20;
    const float isotropic = 1.0 / (4.0 * ATMO_PI);
    vec3 L2 = vec3(0.0), fms = vec3(0.0);
    for (int k = 0; k < DIRS; k++) {
        // A uniform (Fibonacci) spiral of directions over the sphere.
        float z = 1.0 - (float(k) + 0.5) * (2.0 / float(DIRS));
        float phi = float(k) * 2.39996323;
        float s = sqrt(max(1.0 - z * z, 0.0));
        vec3 d = vec3(s * cos(phi), z, s * sin(phi));
        bool ground = hitsGround(o, d);
        float tMax = ground ? raySphere(o, d, atmoBottom()) : raySphere(o, d, atmoTop());
        float dt = max(tMax, 0.0) / float(STEPS);
        vec3 T = vec3(1.0), L = vec3(0.0), f = vec3(0.0);
        for (int i = 0; i < STEPS; i++) {
            vec3 p = o + d * ((float(i) + 0.5) * dt);
            float pr = length(p);
            Medium m = medium(pr - atmoBottom());
            vec3 scattering = m.rayleigh + m.mie;
            vec3 sunT = hitsGround(p, sun) ? vec3(0.0) : lutT(pr, dot(p / pr, sun));
            vec3 stepT = exp(-m.extinction * dt);
            vec3 inv = 1.0 / max(m.extinction, vec3(1e-7));
            L += T * (scattering * isotropic * sunT) * (vec3(1.0) - stepT) * inv;
            f += T * scattering * (vec3(1.0) - stepT) * inv;
            T *= stepT;
        }
        if (ground) {
            vec3 p = o + d * tMax;
            float pr = length(p);
            float mu = dot(p / pr, sun);
            L += T * lutT(pr, mu) * max(mu, 0.0) * atmo.groundAlbedo.rgb / ATMO_PI;
        }
        L2 += L;
        fms += f;
    }
    L2 /= float(DIRS);
    fms /= float(DIRS);
    outColor = vec4(L2 / max(vec3(1.0) - fms, vec3(1e-3)), 1.0);
}
