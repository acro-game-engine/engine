// Generated from mesh_shadow_impostor.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: c80629043129dd98
// glsl-fnv1a64: 485c85095581090c

#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct _131
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
    float4 _m4;
    float4 _m5;
    float4 _m6;
};

struct fragment_main_in
{
    float2 m_79 [[user(locn0)]];
    float4 m_96 [[user(locn1)]];
    float4 m_61 [[user(locn2)]];
    float4 m_77 [[user(locn3)]];
};

fragment void fragment_main(fragment_main_in in [[stage_in]], constant _131& _133 [[buffer(2)]], texture2d<float> _69 [[texture(1)]], sampler _73 [[sampler(1)]])
{
    float _155 = floor(in.m_77.x + 0.5);
    float _161 = floor(_155 / in.m_61.w);
    float2 _170 = fast::clamp(in.m_79, float2(0.0040000001899898052215576171875), float2(0.995999991893768310546875));
    float2 _180 = float2(in.m_61.w);
    float _189 = floor(in.m_77.y + 0.5);
    float _195 = floor(_189 / in.m_61.w);
    float2 _204 = fast::clamp(in.m_96.xy, float2(0.0040000001899898052215576171875), float2(0.995999991893768310546875));
    float _223 = floor(in.m_77.z + 0.5);
    float _229 = floor(_223 / in.m_61.w);
    float2 _238 = fast::clamp(in.m_96.zw, float2(0.0040000001899898052215576171875), float2(0.995999991893768310546875));
    if ((_133._m0.w * (((_69.sample(_73, ((float2(_155 - (in.m_61.w * _161), _161) + float2(_170.x, 1.0 - _170.y)) / _180)).w * in.m_61.x) + (_69.sample(_73, ((float2(_189 - (in.m_61.w * _195), _195) + float2(_204.x, 1.0 - _204.y)) / _180)).w * in.m_61.y)) + (_69.sample(_73, ((float2(_223 - (in.m_61.w * _229), _229) + float2(_238.x, 1.0 - _238.y)) / _180)).w * in.m_61.z))) < _133._m6.x)
    {
        discard_fragment();
    }
}

