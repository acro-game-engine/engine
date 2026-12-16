// SceneRenderer's shadow lookups, included by mesh_surface.glsl after the `Frame` block and
// the shadow atlas (`shadowMap`). Not compiled on its own; rerun Scripts/compile-shaders.sh
// after editing it. The CPU side is ShadowMaps.swift.
//
// Every shadow lives in one depth texture, the atlas (`ShadowAtlasLayout`): directional-light
// cascades in a 2-column grid at the top, then spot-light maps and point-light face blocks
// (3 x 2 faces). Each lookup maps the world position into its tile's 0-1 coordinates, offsets
// that into the atlas and filters it (`shadowFilter`), its taps clamped to the tile.
//
// - Cascades: picked by view depth (`cascadeSplits`); inside the last `cascadeBlend` of a
//   cascade's range the next one is sampled too and blended in (the last fades to lit).
//   Receivers move along their normal by a per-cascade offset (texel-sized) first.
// - Spot lights: a perspective map; point lights: six 90-degree faces (picked by the major
//   axis of the light-to-receiver vector), both widened a little so the filter stays inside
//   the tile. Receivers move along their normal and toward the light by a few texels at their
//   distance. Light index i (in the clustered light list) has spot shadow i if
//   i < shadowInfo.z, else point shadow i - shadowInfo.z if that is < shadowInfo.w.

// Tent-filtered PCF over (2r+1)² texels from 4 (r = 1) or 9 (r = 2) hardware comparison
// taps, each placed and weighted by where the sample falls inside its texel (Castaño,
// "Shadow Mapping Summary", 2013). `uv` is in atlas coordinates; taps are clamped to
// `bounds` (min xy, max zw) so they never read a neighboring tile.
float shadowPCF(vec2 uv, float ref, vec4 bounds) {
    vec2 texel = frame.shadowAtlas.xy;
    int radius = int(frame.shadowAtlas.z);
    if (radius <= 0) return texture(shadowMap, vec3(clamp(uv, bounds.xy, bounds.zw), ref));

    vec2 p = uv / texel;  // in texels
    vec2 base = floor(p + 0.5);
    vec2 st = p + 0.5 - base;
    base = (base - 0.5) * texel;
    vec2 w[3], o[3];
    int n;
    float norm;
    if (radius == 1) {
        w[0] = 3.0 - 2.0 * st; w[1] = 1.0 + 2.0 * st;
        o[0] = (2.0 - st) / w[0] - 1.0; o[1] = st / w[1] + 1.0;
        n = 2;
        norm = 1.0 / 16.0;
    } else {
        w[0] = 4.0 - 3.0 * st; w[1] = vec2(7.0); w[2] = 1.0 + 3.0 * st;
        o[0] = (3.0 - 2.0 * st) / w[0] - 2.0; o[1] = (3.0 + st) / w[1]; o[2] = st / w[2] + 2.0;
        n = 3;
        norm = 1.0 / 144.0;
    }
    float sum = 0.0;
    for (int j = 0; j < n; j++) {
        for (int i = 0; i < n; i++) {
            vec2 tap = clamp(base + vec2(o[i].x, o[j].y) * texel, bounds.xy, bounds.zw);
            sum += w[i].x * w[j].y * texture(shadowMap, vec3(tap, ref));
        }
    }
    return sum * norm;
}

// Interleaved gradient noise (Jimenez, "Next Generation Post Processing in Call of Duty:
// Advanced Warfare", 2014): a per-pixel value in [0, 1) whose 3x3 neighborhoods cover the range
// evenly, so a kernel rotated by it dithers instead of banding.
// frame.shadowParams.w shifts it per frame while a temporal filter (TAAU, FSR 3) runs (the frame
// number mod 64, `SceneRenderer`), by Jimenez's 5.588238 pixels per frame, so the filter averages
// the dither into a smooth penumbra; it is 0 otherwise, which keeps still frames stable.
float shadowNoise() {
    vec2 p = gl_FragCoord.xy + 5.588238 * frame.shadowParams.w;
    return fract(52.9829189 * fract(dot(p, vec2(0.06711056, 0.00583715))));
}

// Disk PCF: `taps` hardware comparison taps (each a bilinear 2x2 PCF) on a Vogel spiral of radius
// `radius` texels, turned per pixel by `shadowNoise` (as Godot's soft directional shadows and
// "Contact-hardening Soft Shadows Made Fast", gamedev.net 2018). Rotating the spiral turns the
// shadow map's stair steps, which a fixed kernel only blurs (a magnified texel grid still shows
// through any fixed kernel's iso-lines), into a fine dither (see shadowNoise). Weights fall off
// toward the rim (1 - r²/2) for a smoother penumbra.
float shadowDisk(vec2 uv, float ref, vec4 bounds, float radius, int taps) {
    vec2 scale = frame.shadowAtlas.xy * radius;
    float angle = shadowNoise() * 6.2831853;
    vec2 rot = vec2(cos(angle), sin(angle));
    // Golden angle step 2.3999632 rad, applied incrementally.
    const vec2 golden = vec2(-0.7373688, 0.6754903);
    float inv = 1.0 / float(taps);
    float sum = 0.0, total = 0.0;
    for (int i = 0; i < taps; i++) {
        float r2 = (float(i) + 0.5) * inv;
        vec2 o = rot * sqrt(r2);
        float w = 1.0 - 0.5 * r2;
        vec2 tap = clamp(uv + o * scale, bounds.xy, bounds.zw);
        sum += w * texture(shadowMap, vec3(tap, ref));
        total += w;
        rot = vec2(rot.x * golden.x - rot.y * golden.y, rot.x * golden.y + rot.y * golden.x);
    }
    return sum / total;
}

// The frame's filter: disk PCF of shadowLocal.z taps over `radius` texels, or the tent
// (`shadowPCF`, radius shadowAtlas.z) when shadowLocal.z is 0.
float shadowFilter(vec2 uv, float ref, vec4 bounds, float radius) {
#ifdef MESH_LITE
    // mesh_lite.frag runs only in frames with neither (one hardware 2x2 tap).
    return texture(shadowMap, vec3(clamp(uv, bounds.xy, bounds.zw), ref));
#endif
    int taps = int(frame.shadowLocal.z);
    if (taps > 0) return shadowDisk(uv, ref, bounds, radius, taps);
    return shadowPCF(uv, ref, bounds);
}

// The filter's reach in texels in cascade c. The disk's full radius (shadowLocal.w) is for the
// first, finest cascade, where texels are magnified on close-ups; coarser cascades keep about
// the same width in the world, down to one texel, so thin casters far away (poles, branches a
// texel or two wide) aren't washed out. The ratio of texel sizes is read off the cascade
// matrices (texture coordinates per world unit).
float cascadeFilterRadius(int c) {
#ifdef MESH_LITE
    return 0.0;
#endif
    if (frame.shadowLocal.z <= 0.0) return frame.shadowAtlas.z;
    mat4 m0 = frame.cascadeMatrices[0], m = frame.cascadeMatrices[c];
    float ratio = length(vec3(m[0][0], m[1][0], m[2][0])) / length(vec3(m0[0][0], m0[1][0], m0[2][0]));
    return max(frame.shadowLocal.w * ratio, min(frame.shadowLocal.w, 1.0));
}

// The atlas rectangle (min xy, max zw) taps of a tile at `origin` of `size` may read.
vec4 tileBounds(vec2 origin, vec2 size) {
    vec2 halfTexel = frame.shadowAtlas.xy * 0.5;
    return vec4(origin + halfTexel, origin + size - halfTexel);
}

// Filters tile coordinates `local` (0-1 across a tile at `origin` of `size`, atlas coordinates)
// with the tent; `tileShadowSoft` with the frame's filter.
float tileShadow(vec2 local, float ref, vec2 origin, vec2 size) {
    return shadowPCF(origin + local * size, ref, tileBounds(origin, size));
}

float tileShadowSoft(vec2 local, float ref, vec2 origin, vec2 size, float radius) {
    return shadowFilter(origin + local * size, ref, tileBounds(origin, size), radius);
}

// Cascade c's shadow at p with the tent filter (cheap; skin.glsl's transmittance ladder), and
// with the frame's filter (`cascadeShadowSoft`, the sun's shadow on surfaces) over `radius` texels.
float cascadeShadow(int c, vec3 p) {
    vec3 local = (frame.cascadeMatrices[c] * vec4(p, 1.0)).xyz;
    if (local.x < 0.0 || local.x > 1.0 || local.y < 0.0 || local.y > 1.0) return 1.0;
    vec2 origin = vec2(float(c & 1), float(c >> 1)) * frame.shadowTiles.xy;
    return tileShadow(local.xy, min(local.z, 1.0) - frame.cascadeBiases[c], origin, frame.shadowTiles.xy);
}

float cascadeShadowSoft(int c, vec3 p, float radius) {
    vec3 local = (frame.cascadeMatrices[c] * vec4(p, 1.0)).xyz;
    if (local.x < 0.0 || local.x > 1.0 || local.y < 0.0 || local.y > 1.0) return 1.0;
    vec2 origin = vec2(float(c & 1), float(c >> 1)) * frame.shadowTiles.xy;
    return tileShadowSoft(local.xy, min(local.z, 1.0) - frame.cascadeBiases[c], origin, frame.shadowTiles.xy, radius);
}

// Cascade c's shadow at a point deliberately inside a surface (skin.glsl's transmission ladder):
// the frame's filter, without the cascade's depth bias. That bias (shadowBias, in depth units,
// often centimeters in the world) would count every point less than that far under the lit
// side as lit, so thin-part tests would see light through a whole head.
float cascadeShadowUnbiased(int c, vec3 p) {
    vec3 local = (frame.cascadeMatrices[c] * vec4(p, 1.0)).xyz;
    if (local.x < 0.0 || local.x > 1.0 || local.y < 0.0 || local.y > 1.0) return 1.0;
    vec2 origin = vec2(float(c & 1), float(c >> 1)) * frame.shadowTiles.xy;
    return tileShadowSoft(local.xy, min(local.z, 1.0), origin, frame.shadowTiles.xy, cascadeFilterRadius(c));
}

const vec3 cascadeTints[4] = vec3[4](vec3(1.0, 0.45, 0.45), vec3(0.45, 1.0, 0.45), vec3(0.5, 0.6, 1.0), vec3(1.0, 1.0, 0.4));

// The directional light's shadow at world position p with geometric normal ng (unit, facing
// the viewer's side). `tint` is the cascade's debug color (white unless shadowAtlas.w is set).
float directionalShadow(vec3 p, vec3 ng, out vec3 tint) {
    tint = vec3(1.0);
    int count = int(frame.shadowInfo.x);
    float depth = dot(frame.shadowDepthRow.xyz, p) + frame.shadowDepthRow.w;
    int c = 0;
    while (c < count - 1 && depth > frame.cascadeSplits[c]) c++;
    if (depth > frame.cascadeSplits[c]) return 1.0;
    // The normal offset grows with the filter's reach at grazing angles (sin of the angle to the
    // light, as Holbert's normal offset shadows), so taps a few texels out on a steep receiver
    // don't fall behind its own depth (dark smudges in shallow concavities near the terminator).
    float nl = dot(ng, normalize(frame.lightDir.xyz));
    float grazing = sqrt(max(1.0 - nl * nl, 0.0));
    float r = cascadeFilterRadius(c);
    float s = cascadeShadowSoft(c, p + ng * (frame.cascadeNormalOffsets[c] * (1.0 + r * grazing)), r);
    vec3 t = cascadeTints[c];
    float start = frame.cascadeBlendStarts[c];
    if (depth > start) {
        float f = (depth - start) / (frame.cascadeSplits[c] - start);
        if (c + 1 < count) {
            float r1 = cascadeFilterRadius(c + 1);
            s = mix(s, cascadeShadowSoft(c + 1, p + ng * (frame.cascadeNormalOffsets[c + 1] * (1.0 + r1 * grazing)), r1), f);
            t = mix(t, cascadeTints[c + 1], f);
        } else {
            s = mix(s, 1.0, f);
        }
    }
    if (frame.shadowAtlas.w > 0.5) tint = t;
    return s;
}

// Point-light faces, as `LocalLightShadows.faces`: right = forward x up.
const vec3 faceRight[6] = vec3[6](vec3(0, 0, 1), vec3(0, 0, -1), vec3(-1, 0, 0), vec3(-1, 0, 0), vec3(-1, 0, 0), vec3(1, 0, 0));
const vec3 faceUp[6] = vec3[6](vec3(0, 1, 0), vec3(0, 1, 0), vec3(0, 0, -1), vec3(0, 0, 1), vec3(0, 1, 0), vec3(0, 1, 0));

// Shadow of clustered light `index` (unit direction toward it `l`) at p with geometric normal
// ng; 1 for lights without a shadow map.
float localShadow(uint index, vec3 p, vec3 ng, vec3 l) {
#ifdef MESH_LITE
    // mesh_lite.frag runs only in frames without shadowed spot or point lights.
    return 1.0;
#endif
    uint spots = uint(frame.shadowInfo.z);
    if (index < spots) {
        vec4 params = frame.spotShadowParams[index];
        vec4 clip0 = frame.spotShadowMatrices[index] * vec4(p, 1.0);
        float texel = params.z * max(clip0.w, 0.0);  // w: depth along the spot's axis
        vec3 q = p + ng * (texel * frame.shadowLocal.x) + l * (texel * frame.shadowLocal.y);
        vec4 clip = frame.spotShadowMatrices[index] * vec4(q, 1.0);
        if (clip.w <= 0.0) return 1.0;
        vec3 local = clip.xyz / clip.w;
        if (local.x < 0.0 || local.x > 1.0 || local.y < 0.0 || local.y > 1.0 || local.z > 1.0) return 1.0;
        return tileShadowSoft(local.xy, local.z, params.xy, frame.shadowTiles.zw, frame.shadowLocal.w);
    }
    uint point = index - spots;
    if (point >= uint(frame.shadowInfo.w)) return 1.0;
    vec4 position = frame.pointShadowPositions[point];
    vec4 params = frame.pointShadowParams[point];
    float texel = position.w * length(p - position.xyz);
    vec3 d = p + ng * (texel * frame.shadowLocal.x) + l * (texel * frame.shadowLocal.y) - position.xyz;
    vec3 a = abs(d);
    int face;
    float m;
    if (a.x >= a.y && a.x >= a.z) {
        face = d.x > 0.0 ? 0 : 1;
        m = a.x;
    } else if (a.y >= a.z) {
        face = d.y > 0.0 ? 2 : 3;
        m = a.y;
    } else {
        face = d.z > 0.0 ? 4 : 5;
        m = a.z;
    }
    if (m <= 0.0) return 1.0;
    vec2 st = vec2(dot(d, faceRight[face]), dot(d, faceUp[face])) / (m * frame.shadowFaces.z);
    float ref = params.z + params.w / m;
    if (ref > 1.0) return 1.0;
    vec2 origin = params.xy + vec2(float(face % 3), float(face / 3)) * frame.shadowFaces.xy;
    return tileShadowSoft(vec2(0.5 + 0.5 * st.x, 0.5 - 0.5 * st.y), ref, origin, frame.shadowFaces.xy, frame.shadowLocal.w);
}
