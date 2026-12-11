// Weather on lit surfaces (WEATHER_SURFACE, defined by the mesh*_weather.frag and
// mesh_terrain_weather.frag variants SceneRenderer draws with while the frame's weather wets or
// snows on surfaces; SceneRenderer+Weather.swift). Included by mesh_surface.glsl, which calls
// weatherSurface() after the normal is known and weatherPBR() once roughness and metallic are.
// Every other variant compiles exactly as before (Metal's fast math reorders a shader when any
// code is added, so the plain variants stay untouched; see mesh_surface.glsl's probes note).
//
// - Exposure: storage buffer 3 holds the precipitation occlusion map, a depth map of the scene
//   rendered from straight above around the camera (Lagarde 2013, "Water drop 2b": Remember Me's
//   rain occlusion; Wronski 2014's 128² AC4 "rain map"). A surface lower than the topmost one
//   at its spot (a floor under a roof) is sheltered: no rain, puddles or snow there. Four taps,
//   bilinear, so the dry patch's edge is soft. Outside the map, everything counts as open sky.
//   The WebGL 2 variant (WEATHER_NO_MAP, no storage buffers there) treats everything as open.
// - Wet surfaces (Lagarde 2013, "Water drop 3b – Physically based wet surfaces"): porous rough
//   materials darken the most (factor = lerp(1, 0.2, (1 - metallic) × porosity), porosity from
//   roughness), and get glossier (roughness × lerp(1, factor, 0.5 wet)). Vertical surfaces get
//   less wet than flat ones.
// - Puddles: flat (upward-facing) open spots where a world-space noise is below the puddle level
//   fill with water: a flat, near-mirror (roughness 0.03), dark, non-metallic layer with rain
//   ripples (Lagarde's procedural ripple: rings expanding from random drops in a grid of cells,
//   two layers).
// - Snow (Ohlsson and Seipel 2004, "Real-time Rendering of Accumulated Snow"; Company of Heroes 2's
//   top-down snow map): upward-facing open surfaces, the threshold lowered by the cover amount
//   and broken up by noise, turn white, rough and non-metallic, their normals bent upward. Falling
//   ash settles the same way, dark grey.

#ifndef WEATHER_NO_MAP
layout(set = 2, binding = 27, std430) readonly buffer WeatherOcclusion {
    float depth[];
} weatherOcclusion;
#endif

float wWet = 0.0;
float wPuddle = 0.0;
float wSnow = 0.0;

float weatherHash(vec2 p) {
    uvec2 q = uvec2(ivec2(floor(p)) + ivec2(32768));
    uint h = (q.x * 1597334677u) ^ (q.y * 3812015801u);
    h *= 1597334677u;
    h ^= h >> 16;
    return float(h & 0xFFFFu) / 65535.0;
}

float weatherNoise(vec2 p) {
    vec2 i = floor(p);
    vec2 f = p - i;
    vec2 u = f * f * (3.0 - 2.0 * f);
    return mix(mix(weatherHash(i), weatherHash(i + vec2(1.0, 0.0)), u.x),
               mix(weatherHash(i + vec2(0.0, 1.0)), weatherHash(i + vec2(1.0, 1.0)), u.x), u.y);
}

// 1 under the open sky ... 0 sheltered.
float weatherExposure(vec3 p, vec3 ng) {
#ifdef WEATHER_NO_MAP
    return 1.0;
#else
    float size = frame.weatherInfo.x;
    if (size < 0.5) return 1.0;
    vec4 m = frame.weatherMap * vec4(p + ng * 0.04, 1.0);
    if (m.x <= 0.0 || m.y <= 0.0 || m.x >= 1.0 || m.y >= 1.0) return 1.0;
    vec2 t = m.xy * size - 0.5;
    vec2 cell = floor(t);
    vec2 f = t - cell;
    int n = int(size);
    float open[4];
    for (int k = 0; k < 4; k++) {
        ivec2 c = clamp(ivec2(cell) + ivec2(k & 1, k >> 1), ivec2(0), ivec2(n - 1));
        float top = weatherOcclusion.depth[c.y * n + c.x];
        open[k] = m.z <= top + frame.weatherInfo.w ? 1.0 : 0.0;
    }
    return mix(mix(open[0], open[1], f.x), mix(open[2], open[3], f.x), f.y);
#endif
}

// Rain ripples on puddles (Lagarde 2013, "Water drop 2b"): the normal's xz tilt.
vec2 weatherRipples(vec2 p, float t, float rain) {
    vec2 sum = vec2(0.0);
    for (int layer = 0; layer < 2; layer++) {
        float l = float(layer);
        vec2 q = p * 2.5 + l * vec2(0.37, 0.71);
        vec2 cell = floor(q);
        vec2 c = vec2(weatherHash(cell + 3.1 + l * 11.0), weatherHash(cell + 5.7 + l * 13.0)) * 0.5 + 0.25;
        vec2 d = fract(q) - c;
        float r = length(d) * 2.6;
        float R = clamp(1.0 - r, 0.0, 1.0);
        float drop = fract(weatherHash(cell + l * 17.0) + t * (1.0 + 0.13 * l));
        float wave = clamp(0.2 + rain * 0.8 - drop, 0.0, 1.0) * R * sin(clamp((drop - 1.0 + R) * 9.0, 0.0, 3.0) * PI);
        sum += d / max(length(d), 1e-4) * wave * 0.35;
    }
    return sum;
}

// Sets wWet, wPuddle and wSnow for this fragment and bends `n` (puddles flatten it and ripple,
// snow turns it up); `albedo` gets the snow's color.
void weatherSurface(inout vec3 n, inout vec3 albedo) {
    float wetness = frame.weather.x, puddles = frame.weather.y, snowCover = frame.weather.z;
    if (wetness + puddles + snowCover <= 0.0) return;
    vec3 ng = normalize(vNormal) * (gl_FrontFacing ? 1.0 : -1.0);
    float exposure = weatherExposure(vWorldPos, ng);
    if (exposure <= 0.0) return;
    float up = ng.y;
    vec2 xz = vWorldPos.xz;
    // Snow on surfaces facing up, the threshold falling as the cover grows, broken up by noise.
    float grain = weatherNoise(xz * 1.3) * 0.65 + weatherNoise(xz * 6.1) * 0.35;
    float facing = mix(up, n.y, 0.35) + (grain - 0.5) * 0.4;
    wSnow = snowCover * exposure * smoothstep(0.0, 0.18, facing - mix(1.05, 0.05, snowCover));
    // Wet everywhere in the open (less on walls), puddles in flat spots.
    wWet = wetness * exposure * mix(0.55, 1.0, clamp(up, 0.0, 1.0)) * (1.0 - wSnow);
    float level = weatherNoise(xz * 0.35) * 0.7 + weatherNoise(xz * 1.4) * 0.3;
    wPuddle = clamp((puddles * 0.85 - level) / 0.12, 0.0, 1.0) * smoothstep(0.94, 0.99, up) * exposure * (1.0 - wSnow);
    wWet = max(wWet, wPuddle);
    if (wPuddle > 0.0) {
        vec2 ripple = frame.weatherInfo.y > 0.0 ? weatherRipples(xz, frame.weather.w, frame.weatherInfo.y) * frame.weatherInfo.y : vec2(0.0);
        n = normalize(mix(n, normalize(ng + vec3(ripple.x, 0.0, ripple.y)), wPuddle));
    }
    if (wSnow > 0.0) {
        vec3 bumpy = normalize(vec3(0.0, 1.0, 0.0) + vec3(grain - 0.5, 0.0, weatherNoise(xz * 6.1 + 7.0) - 0.5) * 0.25);
        n = normalize(mix(n, bumpy, wSnow * 0.85));
        // Snow, or settled ash (weatherInfo.z: the ash's brightness, 0 for snow).
        vec3 cover = frame.weatherInfo.z > 0.0 ? vec3(frame.weatherInfo.z) * vec3(1.0, 0.95, 0.9) : vec3(0.86, 0.88, 0.92);
        albedo = mix(albedo, cover, wSnow);
    }
}

// The wet, puddled or snowed material (Lagarde 2013's porosity model).
void weatherPBR(inout vec3 albedo, inout float metallic, inout float roughness) {
    if (wWet + wSnow <= 0.0) return;
    float porosity = clamp((roughness - 0.5) / 0.4, 0.0, 1.0);
    float factor = mix(1.0, 0.2, (1.0 - metallic) * porosity);
    albedo *= mix(1.0, factor, wWet);
    roughness *= mix(1.0, factor, 0.5 * wWet);
    roughness = mix(roughness, min(roughness, 0.3), wWet * 0.6);
    // Standing water: a dark, mirror-like layer.
    roughness = mix(roughness, 0.03, wPuddle);
    metallic = mix(metallic, 0.0, wPuddle);
    albedo *= mix(1.0, 0.7, wPuddle);
    roughness = mix(roughness, 0.75, wSnow);
    metallic = mix(metallic, 0.0, wSnow);
    roughness = clamp(roughness, 0.045, 1.0);
}

// Blinn-Phong materials: darker when wet.
void weatherBlinnPhong(inout vec3 albedo) {
    albedo *= mix(1.0, 0.55, wWet);
}
