// Sun contact shadows in the lit mesh shaders (included by mesh_surface.glsl after shadows.glsl).
// Not compiled on its own; rerun Scripts/compile-shaders.sh after editing it.
//
// contact_shadows.comp writes one word per pixel (or per 2x2 pixels) of the main view into storage
// buffer 2: the view depth it marched from (the float's high 24 bits) and the visibility (low 8
// bits). The frame has one when frame.shadowInfo.y (the buffer's words per row; 0: off) is set;
// frame.shadowFaces.w is log2 of the pixels per word along each axis (0 or 1). A fragment averages
// the words of its pixel and the four next to it whose view depth is within about 1% of its own
// (frame.shadowDepthRow): that smooths the march's dither and upsamples a half-resolution mask
// without bleeding across depth edges, and a fragment of a surface behind a silhouette (an MSAA
// edge pixel) finds its own surface beside it. The GLSL ES (WebGL 2) variants are compiled with
// NO_CONTACT_SHADOWS (no storage buffers or compute there).

#ifndef NO_CONTACT_SHADOWS
layout(set = 2, binding = 26, std430) readonly buffer ContactShadowMask {
    uint words[];
} contactMask;
#endif

// The contact shadow's visibility (0 shadowed .. 1 lit) at this fragment, at world position p with
// shading normal n and unit direction l toward the light. Faded out where the shading turns away
// from the light (N.L below 0.1): there a depth buffer's facets would shadow a smooth surface's own
// terminator, and the sun's light is nearly gone anyway.
float contactShadow(vec3 p, vec3 n, vec3 l) {
#ifdef NO_CONTACT_SHADOWS
    return 1.0;
#else
    // Off, or the surface faces away from the light (the fade below would give 1 anyway).
    float facing = smoothstep(0.0, 0.05, dot(n, l));
    if (frame.shadowInfo.y < 0.5 || facing <= 0.0) return 1.0;
    // Word m was marched from pixel m * scale; this pixel sits at `at` in word units.
    int shift = int(frame.shadowFaces.w);
    ivec2 pixel = ivec2(gl_FragCoord.xy);
    vec2 at = vec2(pixel) / float(1 << shift);
    ivec2 base = pixel >> shift;
    int width = int(frame.shadowInfo.y);
    float depth = dot(frame.shadowDepthRow.xyz, p) + frame.shadowDepthRow.w;
    float tolerance = 0.005 * depth + 0.001;
    // A tent 1.5 words wide over the 3x3 words around, counting only those marched from this
    // surface (depth within the tolerance): it smooths the march's dither, upsamples a
    // half-resolution mask without blocks or bleeding across depth edges, and lets an edge
    // fragment whose own word holds another surface use its surface's words beside it.
    // A sliver of surface too thin to have a word of its own (the nose's underside where it meets
    // the lip) takes the nearest word in depth instead, if that is within 10%: a far background
    // behind a silhouette doesn't.
    float sum = 0.0, total = 0.0, nearest = 0.1 * depth, nearestValue = 255.0;
    for (int y = -1; y <= 1; y++) {
        for (int x = -1; x <= 1; x++) {
            ivec2 q = base + ivec2(x, y);
            // (Row y + 1 is always there: the buffer has a spare row of zeros, which never match.)
            if (q.x < 0 || q.y < 0 || q.x >= width) continue;
            vec2 d = max(vec2(1.5) - abs(at - vec2(q)), vec2(0.0));
            float weight = d.x * d.y;
            uint word = contactMask.words[q.y * width + q.x];
            float difference = abs(uintBitsToFloat(word & 0xffffff00u) - depth);
            if (difference < nearest) {
                nearest = difference;
                nearestValue = float(word & 255u);
            }
            if (weight <= 0.0 || difference > tolerance) continue;
            sum += weight * float(word & 255u);
            total += weight;
        }
    }
    float visibility = total > 0.0 ? sum / (255.0 * total) : nearestValue / 255.0;
    return mix(1.0, visibility, facing);
#endif
}
