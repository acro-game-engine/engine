// Reading the geometry planes and marching rays through them, for the screen-space lighting
// passes (included after screen_space_common.glsl by a shader that declares the `geometry`
// buffer). Not compiled on its own; rerun Scripts/compile-shaders.sh after editing it.

float geometryDepth(int i) {
    return uintBitsToFloat(geometry.words[i]);
}

vec3 geometryNormal(int i) {
    return octDecode(unpackSnorm2x16(geometry.words[texelCount() + i]));
}

int texelIndex(ivec2 m) {
    return m.y * int(pc.grid.x) + m.x;
}

// A ray from view position `p` along unit `dir`, up to `maxDistance` meters (cut where it would
// cross the near plane or leave the screen), sampled `steps` times in screen space (texel units),
// spaced by `spread` (1 even, above 1 denser near the start) and shifted by `jitter`, with
// perspective-correct depth. A sample hits where the depth buffer is in front of the ray by less
// than `thickness` (meters at 1 m of depth: every surface is assumed that thick). With `refine`,
// a binary search between the last sample in front and the hit finds the crossing. Returns the
// hit texel (x < 0: none) and in `travel` the fraction of the (cut) ray at the hit.
ivec2 traceRay(vec3 p, vec3 dir, float maxDistance, int steps, float spread, float jitter, float thickness, bool refine,
               out float travel) {
    travel = 1.0;
    float len = maxDistance;
    // Stay 5 cm in front of the eye.
    if (dir.z > 1e-5) len = min(len, max((-0.05 - p.z) / dir.z, 0.0));
    if (len <= 1e-4) return ivec2(-1);
    vec3 e = p + dir * len;
    vec3 s0 = toPixel(p), s1 = toPixel(e);
    float scale = 1.0 / float(1 << int(pc.grid.z));
    vec2 a = s0.xy * scale, b = s1.xy * scale;
    // Cut the segment at the grid's edges.
    vec2 gridSize = pc.grid.xy;
    vec2 delta = b - a;
    float tEnd = 1.0;
    if (delta.x > 1e-6) tEnd = min(tEnd, (gridSize.x - 0.5 - a.x) / delta.x);
    if (delta.x < -1e-6) tEnd = min(tEnd, (0.5 - a.x) / delta.x);
    if (delta.y > 1e-6) tEnd = min(tEnd, (gridSize.y - 0.5 - a.y) / delta.y);
    if (delta.y < -1e-6) tEnd = min(tEnd, (0.5 - a.y) / delta.y);
    tEnd = max(tEnd, 0.0);
    float pixels = length(delta) * tEnd;
    if (pixels < 1.0) return ivec2(-1);
    vec2 inverseW = vec2(1.0 / s0.z, 1.0 / s1.z);
    float previous = 0.0;
    for (int i = 0; i < steps; i++) {
        float f = pow((float(i) + jitter) / float(steps), spread) * tEnd;
        // Skip the start's own texel.
        if (f * length(delta) < 1.5) {
            previous = f;
            continue;
        }
        vec2 at = a + delta * f;
        ivec2 q = ivec2(floor(at));
        float scene = geometryDepth(texelIndex(q));
        if (scene <= 0.0) {
            previous = f;
            continue;  // the sky: nothing to hit
        }
        float ray = 1.0 / mix(inverseW.x, inverseW.y, f);
        float behind = ray - scene;
        if (behind > 0.0 && behind < thickness * ray) {
            if (refine) {
                // The crossing lies between the last sample and this one.
                float lo = previous, hi = f;
                for (int k = 0; k < 5; k++) {
                    float mid = 0.5 * (lo + hi);
                    ivec2 mq = ivec2(floor(a + delta * mid));
                    float ms = geometryDepth(texelIndex(mq));
                    float mr = 1.0 / mix(inverseW.x, inverseW.y, mid);
                    if (ms > 0.0 && mr > ms) hi = mid; else lo = mid;
                }
                f = hi;
                q = ivec2(floor(a + delta * f));
                if (geometryDepth(texelIndex(q)) <= 0.0) return ivec2(-1);
            }
            travel = f;
            return q;
        }
        previous = f;
    }
    return ivec2(-1);
}
