// In-scattering along a ray through the air (Hillaire 2020): single scattering of the sun and
// the moon (each shadowed by the planet, attenuated by the transmittance LUT) plus the
// multiple-scattering LUT's isotropic term, integrated with the energy-conserving segment
// formula. Include after atmosphere.glsl, with `transmittanceLUT`, `multiScatterLUT` and
// `lutSampler` declared. Not compiled on its own.

vec3 lutTransmittance(float r, float mu) {
    return textureLod(sampler2D(transmittanceLUT, lutSampler), transmittanceUV(r, mu), 0.0).rgb;
}

// Transmittance from `p` (km from the planet's center) toward unit `l`: 0 behind the planet.
vec3 lightTransmittance(vec3 p, vec3 l) {
    if (hitsGround(p, l)) return vec3(0.0);
    float r = length(p);
    return lutTransmittance(r, dot(p, l) / r);
}

vec3 multiScatter(float r, float muSun) {
    return textureLod(sampler2D(multiScatterLUT, lutSampler), multiScatterUV(r, muSun), 0.0).rgb;
}

// Radiance scattered toward `o` along `d` over [0, tMax] (km) with `steps` samples (spaced
// quadratically when `curved`, for long rays whose start matters most), and the
// transmittance over that span.
void integrateScattering(vec3 o, vec3 d, float tMax, int steps, bool curved, out vec3 radiance, out vec3 transmittance) {
    vec3 sunL = atmo.sunDirection.xyz, moonL = atmo.moonDirection.xyz;
    float cSun = dot(d, sunL), cMoon = dot(d, moonL);
    float g = atmo.mieExtra.y;
    float prSun = rayleighPhase(cSun), pmSun = miePhase(cSun, g);
    float prMoon = rayleighPhase(cMoon), pmMoon = miePhase(cMoon, g);
    bool moonUp = atmo.moonIlluminance.r + atmo.moonIlluminance.g + atmo.moonIlluminance.b > 0.0;
    radiance = vec3(0.0);
    transmittance = vec3(1.0);
    float tPrev = 0.0;
    for (int i = 0; i < steps; i++) {
        float f0 = (float(i) + 0.5) / float(steps);
        float f1 = (float(i) + 1.0) / float(steps);
        float tMid = curved ? tMax * f0 * f0 : tMax * f0;
        float tEnd = curved ? tMax * f1 * f1 : tMax * f1;
        float dt = tEnd - tPrev;
        tPrev = tEnd;
        vec3 p = o + d * tMid;
        float r = length(p);
        vec3 up = p / r;
        Medium m = medium(r - atmoBottom());
        vec3 scattering = m.rayleigh + m.mie;
        float muSun = dot(up, sunL);
        vec3 S = ((m.rayleigh * prSun + m.mie * pmSun) * lightTransmittance(p, sunL)
                  + scattering * multiScatter(r, muSun) * atmo.planet.w) * atmo.sunIlluminance.rgb;
        if (moonUp) {
            float muMoon = dot(up, moonL);
            S += ((m.rayleigh * prMoon + m.mie * pmMoon) * lightTransmittance(p, moonL)
                  + scattering * multiScatter(r, muMoon) * atmo.planet.w) * atmo.moonIlluminance.rgb;
        }
        vec3 stepT = exp(-m.extinction * dt);
        vec3 Sint = (S - S * stepT) / max(m.extinction, vec3(1e-7));
        radiance += transmittance * Sint;
        transmittance *= stepT;
    }
}
