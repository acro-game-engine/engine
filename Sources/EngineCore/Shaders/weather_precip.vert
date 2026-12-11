#version 450
#extension GL_GOOGLE_include_directive : require

// Precipitation particles, lightning bolts and rain splashes (see weather_precip.glsl). Six
// vertices per instance, no vertex buffers.

#include "weather_precip.glsl"

layout(set = 2, binding = 9) uniform texture2D occlusionMap;  // depth32Float, read with texelFetch
layout(set = 2, binding = 17) uniform sampler pointSampler;

layout(location = 0) out vec2 vCorner;  // -1..1 across, 0..1 along (streaks) or -1..1 (flakes)
layout(location = 1) out vec4 vColor;   // premultiplied by nothing: rgb color, a opacity
layout(location = 2) out float vKind;

const vec2 CORNERS[6] = vec2[](vec2(-1.0, 0.0), vec2(1.0, 0.0), vec2(1.0, 1.0), vec2(-1.0, 0.0), vec2(1.0, 1.0), vec2(-1.0, 1.0));

vec4 hash4(uint n) {
    uvec4 v = uvec4(n) * uvec4(1597334677u, 3812015801u, 2798796415u, 1979697957u) + uvec4(0u, 7u, 13u, 23u);
    v = (v ^ (v >> 16)) * 2246822519u;
    v = (v ^ (v >> 13)) * 3266489917u;
    v ^= v >> 16;
    return vec4(v & 0xFFFFu) / 65535.0;
}

// The topmost surface's depth in the occlusion map at world xz (1 = nothing; -1 outside it).
float occluderDepth(vec3 p, out vec3 m) {
    m = (u.occlusion * vec4(p, 1.0)).xyz;
    if (u.light.a < 0.5 || m.x <= 0.0 || m.y <= 0.0 || m.x >= 1.0 || m.y >= 1.0) return -1.0;
    int n = int(u.map.x);
    ivec2 t = clamp(ivec2(m.xy * u.map.x), ivec2(0), ivec2(n - 1));
    return texelFetch(sampler2D(occlusionMap, pointSampler), t, 0).r;
}

void hide() {
    gl_Position = vec4(0.0, 0.0, -2.0, 1.0);
    vColor = vec4(0.0);
    vCorner = vec2(0.0);
}

void main() {
    int kind = int(u.box.w + 0.5);
    vKind = float(kind);
    vec2 corner = CORNERS[gl_VertexIndex % 6];
    uint id = uint(gl_InstanceIndex);
    vec3 eye = u.eye.xyz;
    float t = u.eye.w;
    vec3 toEye;
    vec3 world;

    if (kind == 5) {
        // A lightning bolt: segment i of the polyline, a camera-facing ribbon.
        if (gl_InstanceIndex + 1 >= int(u.extra.w)) { hide(); return; }
        vec4 a = u.bolt[gl_InstanceIndex], b = u.bolt[gl_InstanceIndex + 1];
        vec3 axis = b.xyz - a.xyz;
        vec3 at = mix(a.xyz, b.xyz, corner.y);
        vec3 side = normalize(cross(axis, at - eye));
        world = at + side * corner.x * mix(a.w, b.w, corner.y);
        vCorner = corner;
        vColor = vec4(u.light.rgb, 1.0);
        gl_Position = u.viewProj * vec4(world, 1.0);
        gl_Position.y = -gl_Position.y;
        return;
    }

    vec4 h = hash4(id);
    vec4 h2 = hash4(id ^ 0x9E3779B9u);
    if (kind == 4) {
        // A splash: on a cell near the eye, a new spot every cycle, on the occlusion map's surface.
        float rate = 2.2 + h.w * 1.4;
        float phase = t * rate + h.z;
        float cycle = floor(phase);
        float life = phase - cycle;
        vec4 s = hash4(id * 7919u + uint(int(cycle) & 0xFFFFFF));
        vec2 xz = eye.xz + (s.xy * 2.0 - 1.0) * u.extra.z;
        vec3 m;
        float d = occluderDepth(vec3(xz.x, eye.y, xz.y), m);
        if (d < 0.0 || d >= 1.0) { hide(); return; }
        float y = (d - u.map.w) / u.map.z;
        vec3 p = vec3(xz.x, y + 0.01, xz.y);
        toEye = eye - p;
        float size = u.shape.y * (0.4 + life * 1.4) * (0.7 + s.z * 0.6);
        vec3 side = normalize(cross(vec3(0.0, 1.0, 0.0), toEye));
        world = p + side * corner.x * size + vec3(0.0, 1.0, 0.0) * (corner.y - 0.15) * size * 0.45;
        float dist = length(toEye);
        float fade = (1.0 - life) * (1.0 - smoothstep(u.extra.z * 0.6, u.extra.z, dist));
        vCorner = vec2(corner.x, corner.y * 2.0 - 1.0);
        vColor = vec4(u.light.rgb * u.tint.rgb, u.shape.w * fade);
        gl_Position = u.viewProj * vec4(world, 1.0);
        gl_Position.y = -gl_Position.y;
        return;
    }

    // A falling particle: its spot in the box, moved by its velocity, wrapped around the eye.
    float speed = 1.0 + (h.w - 0.5) * u.extra.x;
    vec3 v = u.velocity.xyz * speed;
    vec3 flutter = vec3(sin(t * (1.1 + h2.x) + h2.y * 6.283), 0.0, cos(t * (0.9 + h2.z) + h2.w * 6.283)) * u.shape.z;
    vec3 boxSize = u.box.xyz;
    vec3 origin = eye - boxSize * 0.5;
    vec3 p = origin + mod(h.xyz * boxSize + v * t + flutter - origin, boxSize);
    toEye = eye - p;
    float dist = length(toEye);
    // Fade toward the box's sides (so the wrap never pops) and very close to the eye.
    float horizontal = length(toEye.xz) / (min(boxSize.x, boxSize.z) * 0.5);
    float fade = (1.0 - smoothstep(0.65, 1.0, horizontal)) * (1.0 - smoothstep(0.7, 1.0, abs(toEye.y) / (boxSize.y * 0.5)))
               * smoothstep(u.tint.a * 0.5, u.tint.a, dist);
    vec3 m;
    float d = occluderDepth(p, m);
    if (d >= 0.0 && m.z > d + u.map.y) { hide(); return; }
    if (fade <= 0.0) { hide(); return; }
    vec3 color = u.light.rgb * u.tint.rgb;
    float alpha = u.shape.w * fade;
    if (kind == 0 || kind == 2) {
        // A streak along its velocity, as long as it moves during the exposure (Garg and Nayar 2006).
        vec3 axis = v * u.velocity.w;
        vec3 at = p - axis * corner.y;
        vec3 side = normalize(cross(axis, toEye));
        // At least about a pixel wide at this distance, the opacity spread over the extra width.
        float width = u.shape.x * (0.8 + h2.x * 0.4);
        float minimum = dist * 0.0012;
        alpha *= min(width / minimum, 1.0);
        world = at + side * corner.x * max(width, minimum);
        vCorner = corner;
    } else {
        // A flake: a camera-facing disc, tumbling slightly.
        vec3 view = toEye / max(dist, 1e-4);
        vec3 side = normalize(cross(vec3(0.0, 1.0, 0.0), view));
        vec3 up = cross(view, side);
        float size = u.shape.y * (0.55 + h2.x * 0.9);
        float spin = t * (1.0 + h2.y * 2.0) + h2.z * 6.283;
        vec2 c = vec2(corner.x, corner.y * 2.0 - 1.0);
        vec2 r = vec2(c.x * cos(spin) - c.y * sin(spin), c.x * sin(spin) + c.y * cos(spin));
        r.y *= kind == 3 ? 0.55 + 0.45 * abs(sin(spin * 0.7)) : 1.0;
        world = p + (side * r.x + up * r.y) * size;
        float minimum = dist * 0.0012;
        alpha *= min(size / minimum, 1.0);
        world = p + (side * r.x + up * r.y) * max(size, minimum);
        vCorner = c;
        if (kind == 3 && h2.w < u.extra.y) {
            // A glowing ember among the ash.
            color = vec3(4.0, 1.2, 0.25) * (0.6 + 0.4 * sin(t * 6.0 + h.x * 40.0));
            alpha = max(alpha, 0.9 * fade);
            vKind = 6.0;
        }
    }
    vColor = vec4(color, alpha);
    gl_Position = u.viewProj * vec4(world, 1.0);
    gl_Position.y = -gl_Position.y;
}
