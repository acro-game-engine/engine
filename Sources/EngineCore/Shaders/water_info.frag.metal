// Generated from water_info.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: ed14eac5d04881bd
// glsl-fnv1a64: b7c0546fb2378e57

#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct fragment_main_out
{
    float4 m_9 [[color(0)]];
};

struct fragment_main_in
{
    float4 m_11 [[user(locn1)]];
    int m_28 [[user(locn2)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]])
{
    fragment_main_out out = {};
    out.m_9 = float4(fast::clamp((in.m_11.zw * float2(0.03125)) + float2(0.5), float2(0.0), float2(1.0)), 0.0, float(in.m_28 + 1) * 0.25);
    return out;
}

