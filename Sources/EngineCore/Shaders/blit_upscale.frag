#version 450

// blit.frag's upscaling case on its own (the image no larger than the window rectangle): one
// hardware bilinear tap. The backends draw with it whenever they upscale, the usual case with a
// render scale below 100% and every phone's default. blit.frag's box filter for downscaling
// holds registers this one tap doesn't need: on an Adreno 710 its window pass took 1.15 ms at
// 2400x1080, this one 0.62. The output is the same as blit.frag's.

layout(set = 1, binding = 0) uniform sampler2D image;

layout(push_constant) uniform PushConstants {
    vec2 scale;
    ivec2 origin;
    ivec2 outputSize;
    ivec2 imageSize;
} pc;

layout(location = 0) in vec2 vUV;
layout(location = 0) out vec4 outColor;

void main() {
    outColor = vec4(texture(image, vUV).rgb, 1.0);
}
