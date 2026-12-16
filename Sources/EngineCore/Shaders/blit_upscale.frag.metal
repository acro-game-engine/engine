// Generated from blit_upscale.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: f782d339ce89f41b
// glsl-fnv1a64: f06257ad2f0711fd

#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct fragment_main_out
{
    float4 m_9 [[color(0)]];
};

struct fragment_main_in
{
    float2 m_17 [[user(locn0)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], texture2d<float> _13 [[texture(0)]], sampler _13Smplr [[sampler(0)]])
{
    fragment_main_out out = {};
    out.m_9 = float4(_13.sample(_13Smplr, in.m_17).xyz, 1.0);
    return out;
}

