#version 450

// Precipitation particles, splashes and lightning bolts (see weather_precip.vert). Premultiplied
// alpha: streaks and flakes cover what's behind them a little; bolts and embers add light.

layout(location = 0) in vec2 vCorner;
layout(location = 1) in vec4 vColor;
layout(location = 2) in float vKind;

layout(location = 0) out vec4 outColor;

void main() {
    int kind = int(vKind + 0.5);
    float a;
    if (kind == 5) {
        // Bolt: a white-hot core with a glow, purely additive.
        float x = vCorner.x;
        float glow = exp(-x * x * 9.0) + 0.35 * exp(-x * x * 1.5);
        outColor = vec4(vColor.rgb * glow, 0.0);
        return;
    }
    if (kind == 0 || kind == 2) {
        // Streak: round across, fading toward both ends.
        float x = vCorner.x;
        a = (1.0 - x * x) * smoothstep(0.0, 0.25, vCorner.y) * smoothstep(1.0, 0.6, vCorner.y);
    } else if (kind == 4) {
        // Splash: a thin ring (the quad is squashed, so it reads as a crown seen from the side).
        float r = length(vCorner);
        a = exp(-pow((r - 0.7) / 0.14, 2.0));
    } else {
        // Flake or ember: a soft disc.
        float r = length(vCorner);
        a = 1.0 - smoothstep(0.35, 1.0, r);
    }
    a *= vColor.a;
    if (a <= 0.002) discard;
    if (kind == 6) {
        outColor = vec4(vColor.rgb * a, 0.0);
        return;
    }
    outColor = vec4(vColor.rgb * a, a);
}
