// The volumetric cloud layer's density (clouds.frag, cloud_shadow.frag; SkyAtmosphere.swift).
// Include after atmosphere.glsl with `shapeNoise`, `detailNoise`, `weatherMap` and `wrapSampler`
// declared. Not compiled on its own.
//
// After Schneider 2015 ("The Real-time Volumetric Cloudscapes of Horizon Zero Dawn", Advances in
// Real-time Rendering) and Hillaire 2016 (Frostbite): a shell between the layer's bottom and top
// around the planet; the weather map's coverage (thresholded by the profile's coverage) and
// cloud type (a height profile from flat stratus to tall cumulus) decide where clouds are; the
// Perlin-Worley shape noise, eroded by its Worley octaves, gives them form, and the detail noise
// erodes their edges (billowy at the bottom, wispy at the top). Positions in km from the planet's
// center with the eye above (0, 0); world x, z (and the wind's drift) are added for the lookups.

// One tiling 3D noise texel blend from an atlas of `size`^3 (see cloud_noise.frag): `p` in
// noise periods.
vec4 noise3D(texture2D atlas, vec3 p, float size, float atlasWidth, float atlasHeight) {
    p = fract(p) * size;
    float z = p.z - 0.5;
    float z0 = floor(z);
    float fz = z - z0;
    float s0 = mod(z0 + size, size), s1 = mod(z0 + 1.0, size);
    float tile = size + 2.0;
    vec2 at0 = vec2(mod(s0, 8.0), floor(s0 / 8.0)) * tile + 1.0 + p.xy;
    vec2 at1 = vec2(mod(s1, 8.0), floor(s1 / 8.0)) * tile + 1.0 + p.xy;
    vec2 scale = 1.0 / vec2(atlasWidth, atlasHeight);
    return mix(textureLod(sampler2D(atlas, wrapSampler), at0 * scale, 0.0),
               textureLod(sampler2D(atlas, wrapSampler), at1 * scale, 0.0), fz);
}

float cloudRemap(float x, float a, float b, float c, float d) {
    return c + (x - a) / max(b - a, 1e-4) * (d - c);
}

// Kilometers per shape and detail noise period.
const float SHAPE_PERIOD = 5.0;
const float DETAIL_PERIOD = 0.9;

// Radii of the layer's bottom and top.
float cloudBottomRadius() { return atmoBottom() + atmo.cloudLayer.x; }
float cloudTopRadius() { return atmoBottom() + atmo.cloudLayer.y; }

// Density (0..) at `p`, its height fraction in the layer, with or without the detail erosion.
float cloudDensity(vec3 p, bool detail, out float heightFraction) {
    float r = length(p);
    float hf = (r - cloudBottomRadius()) / max(cloudTopRadius() - cloudBottomRadius(), 1e-3);
    heightFraction = hf;
    if (hf <= 0.0 || hf >= 1.0) return 0.0;
    vec2 xz = p.xz + atmo.eye.xz * 0.001 + atmo.cloudWind.xy;
    vec4 weather = textureLod(sampler2D(weatherMap, wrapSampler), xz / atmo.cloudParams.w + atmo.cloudWind.z, 0.0);
    float coverage = atmo.cloudLayer.z;
    float local = smoothstep(1.0 - coverage - 0.3, 1.0 - coverage + 0.3, weather.r);
    if (local <= 0.0) return 0.0;
    float type = clamp(atmo.cloudLayer.w + (weather.g - 0.5) * 0.5, 0.0, 1.0);
    // Height profile: a rounded base, a top from 25% (stratus) to the whole layer (cumulus),
    // taller where the weather map's coverage is denser, so clouds are domes, not extrusions.
    float tall = mix(0.35, 1.0, local);
    float topStart = mix(0.08, 0.45, type) * tall, topEnd = mix(0.3, 1.0, type) * tall;
    float profile = smoothstep(0.0, 0.06 + 0.1 * (1.0 - local), hf) * (1.0 - smoothstep(topStart, topEnd, hf));
    if (profile <= 0.0) return 0.0;
    // A little drift with height (the wind shears the tops ahead).
    vec3 q = vec3(xz.x, r - atmoBottom(), xz.y) + vec3(atmo.cloudWind.x, 0.0, atmo.cloudWind.y) * hf * 0.1;
    vec4 shape = noise3D(shapeNoise, q / SHAPE_PERIOD, 64.0, 528.0, 528.0);
    float lowFbm = shape.g * 0.625 + shape.b * 0.25 + shape.a * 0.125;
    float base = cloudRemap(shape.r, lowFbm - 1.0, 1.0, 0.0, 1.0);
    // Anvil-free coverage: the more covered, the more of the noise survives.
    float density = clamp(cloudRemap(base * profile, 1.0 - local, 1.0, 0.0, 1.0), 0.0, 1.0) * local;
    if (detail && density > 0.0 && atmo.cloudSteps.z > 0.5) {
        vec4 fine = noise3D(detailNoise, q / DETAIL_PERIOD, 32.0, 272.0, 136.0);
        float fbm = fine.r * 0.625 + fine.g * 0.25 + fine.b * 0.125;
        float erosion = mix(fbm, 1.0 - fbm, clamp(hf * 4.0, 0.0, 1.0));
        density = clamp(cloudRemap(density, erosion * 0.4 * atmo.cloudParams.y, 1.0, 0.0, 1.0), 0.0, 1.0);
    }
    return density * atmo.cloudParams.x;
}

// Extinction per km of density 1.
const float CLOUD_EXTINCTION = 40.0;
