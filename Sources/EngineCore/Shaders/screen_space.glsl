// Screen-space lighting in the lit mesh shaders (included by mesh_surface.glsl after
// contact_shadows.glsl; see SceneRenderer+ScreenSpace.swift). Not compiled on its own; rerun
// Scripts/compile-shaders.sh after editing it.
//
// The compute passes leave this frame's record in storage buffer 4: planes of one word per
// texel (one texel per pixel on ultra, per 2x2 pixels below; screen_space_common.glsl lists the
// planes). frame.screenSpace: x texels per row (0: off), y rows, z log2 of pixels per texel,
// w the effects on (1 ambient occlusion + 2 indirect light + 4 reflections); frame.screenSpaceParams:
// y the indirect light's intensity, z the reflections' intensity, w their largest roughness.
// A fragment takes the four texels around its pixel, bilinearly weighted, counting only those
// whose distance from the eye matches its own within 1% plus what the distance changes over a
// texel at this fragment (its screen-space derivative) (so nothing bleeds across silhouettes, and
// transparent surfaces, which the depth prepass doesn't have, get none).
//
// What it changes, in the ambient light only (direct light keeps its shadows):
// - Ambient occlusion darkens the diffuse ambient light, with Jimenez's multi-bounce fit (bright
//   surfaces light their own creases), and the ambient reflection by how much of the visibility
//   cone around the bent normal the reflection direction leaves.
// - Indirect light: the traced bounce plus the probes' (or sky's) ambient light times the share of
//   rays that found nothing on screen, mixed in by the intensity.
// - Reflections: the traced reflection over the probes' (or sky's) reflection by its confidence,
//   the sharp level on smooth surfaces turning into the blurred one with roughness, faded out
//   toward the largest roughness.
// The GLSL ES (WebGL 2) variants, compiled with NO_CONTACT_SHADOWS, have none of it.

#ifdef NO_CONTACT_SHADOWS
#define NO_SCREEN_SPACE
#endif

#ifndef NO_SCREEN_SPACE
layout(set = 2, binding = 28, std430) readonly buffer ScreenSpaceRecord {
    uint words[];
} screenSpaceRecord;
#endif

struct ScreenSpaceLight {
    float ao;
    vec3 bent;
    vec3 indirect;
    float fallback;
    vec3 sharp;
    vec3 blurred;
    vec2 confidence;
};

vec3 screenSpaceOctDecode(vec2 p) {
    vec3 n = vec3(p, 1.0 - abs(p.x) - abs(p.y));
    if (n.z < 0.0) n.xy = (1.0 - abs(n.yx)) * vec2(n.x >= 0.0 ? 1.0 : -1.0, n.y >= 0.0 ? 1.0 : -1.0);
    return normalize(n);
}

vec3 screenSpaceRGB9E5(uint v) {
    float scale = exp2(float(int(v >> 27) - 15 - 9));
    return vec3(float(v & 511u), float((v >> 9) & 511u), float((v >> 18) & 511u)) * scale;
}

int screenSpaceEffects() {
    return int(frame.screenSpace.w + 0.5);
}

// This fragment's screen-space record, at world position p; false when the frame has none or no
// texel around the pixel holds this surface.
bool screenSpaceLight(vec3 p, out ScreenSpaceLight s) {
    s.ao = 1.0;
    s.bent = vec3(0.0, 1.0, 0.0);
    s.indirect = vec3(0.0);
    s.fallback = 1.0;
    s.sharp = vec3(0.0);
    s.blurred = vec3(0.0);
    s.confidence = vec2(0.0);
#ifdef NO_SCREEN_SPACE
    return false;
#else
    if (frame.screenSpace.x < 0.5) return false;
    int width = int(frame.screenSpace.x), height = int(frame.screenSpace.y);
    int count = width * height;
    int effects = screenSpaceEffects();
    vec2 at = vec2(ivec2(gl_FragCoord.xy)) / float(1 << int(frame.screenSpace.z));
    ivec2 base = ivec2(floor(at));
    vec2 f = at - vec2(base);
    float distance = length(frame.cameraPos.xyz - p);
    // How much the distance changes over a texel here (surfaces seen at a glancing angle change a lot).
    float tolerance = 0.01 * distance + 0.01 + 1.5 * fwidth(distance) * float(1 << int(frame.screenSpace.z));
    float total = 0.0, ao = 0.0, fallback = 0.0;
    vec3 bent = vec3(0.0), indirect = vec3(0.0), sharp = vec3(0.0), blurred = vec3(0.0);
    vec2 confidence = vec2(0.0);
    for (int i = 0; i < 4; i++) {
        ivec2 corner = ivec2(i & 1, i >> 1);
        ivec2 q = min(base + corner, ivec2(width - 1, height - 1));
        int qi = q.y * width + q.x;
        uint word = screenSpaceRecord.words[qi];
        if (abs(uintBitsToFloat(word & 0xffffff00u) - distance) > tolerance) continue;
        // Bilinear, but a matching texel always counts a little (an edge fragment's own surface may be beside it).
        vec2 axis = mix(vec2(1.0) - f, f, vec2(corner));
        float w = max(axis.x * axis.y, 0.01);
        total += w;
        ao += w * float(word & 255u);
        if ((effects & 1) != 0) bent += w * screenSpaceOctDecode(unpackSnorm2x16(screenSpaceRecord.words[count + qi]));
        if ((effects & 2) != 0) {
            indirect += w * screenSpaceRGB9E5(screenSpaceRecord.words[2 * count + qi]);
            fallback += w * uintBitsToFloat(screenSpaceRecord.words[3 * count + qi]);
        }
        if ((effects & 4) != 0) {
            vec2 c = unpackHalf2x16(screenSpaceRecord.words[5 * count + qi]);
            sharp += w * c.x * screenSpaceRGB9E5(screenSpaceRecord.words[4 * count + qi]);
            blurred += w * c.y * screenSpaceRGB9E5(screenSpaceRecord.words[6 * count + qi]);
            confidence += w * c;
        }
    }
    if (total < 1e-4) return false;
    s.ao = ao / (255.0 * total);
    if (dot(bent, bent) > 1e-8) s.bent = normalize(bent);
    s.indirect = indirect / total;
    s.fallback = fallback / total;
    s.sharp = confidence.x > 1e-5 ? sharp / confidence.x : vec3(0.0);
    s.blurred = confidence.y > 1e-5 ? blurred / confidence.y : vec3(0.0);
    s.confidence = confidence / total;
    return true;
#endif
}

// Ambient occlusion seen with interreflections between surfaces of `albedo` (Jimenez et al. 2016).
vec3 screenSpaceMultiBounce(float ao, vec3 albedo) {
    vec3 a = 2.0404 * albedo - 0.3324;
    vec3 b = -4.7951 * albedo + 0.6417;
    vec3 c = 2.7552 * albedo + 0.6903;
    return max(vec3(ao), ((ao * a + b) * ao + c) * ao);
}

// The ambient diffuse light (irradiance / pi) with the screen-space effects, given the probes' (or
// the sky's) `ambient` and the surface's diffuse `albedo`.
vec3 screenSpaceIrradiance(ScreenSpaceLight s, vec3 ambient, vec3 albedo) {
    int effects = screenSpaceEffects();
    vec3 occlusion = (effects & 1) != 0 ? screenSpaceMultiBounce(s.ao, albedo) : vec3(1.0);
    vec3 occluded = ambient * occlusion;
    if ((effects & 2) == 0) return occluded;
    // The probes (which know nothing of small-scale occlusion) light the share of rays that missed.
    return mix(occluded, s.indirect + s.fallback * occluded, frame.screenSpaceParams.y);
}

// The ambient reflection with the screen-space effects, given the probes' (or the sky's)
// `ambient` reflection along `r` at `roughness`.
vec3 screenSpaceReflection(ScreenSpaceLight s, vec3 ambient, vec3 r, float roughness) {
    int effects = screenSpaceEffects();
    vec3 fallback = ambient;
    if ((effects & 1) != 0) {
        // The visibility cone around the bent normal (its half angle's cosine is sqrt(1 - ao)).
        float coneCos = sqrt(clamp(1.0 - s.ao, 0.0, 1.0));
        fallback *= smoothstep(coneCos - 0.2 - roughness, coneCos, dot(s.bent, r));
    }
    if ((effects & 4) == 0) return fallback;
    float maxRoughness = max(frame.screenSpaceParams.w, 0.01);
    float level = clamp(roughness / (0.5 * maxRoughness), 0.0, 1.0);
    vec3 traced = mix(s.sharp, s.blurred, level);
    float weight = mix(s.confidence.x, s.confidence.y, level) * (1.0 - smoothstep(0.6 * maxRoughness, maxRoughness, roughness));
    return mix(fallback, traced, clamp(weight * frame.screenSpaceParams.z, 0.0, 1.0));
}
