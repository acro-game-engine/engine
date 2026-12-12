// Generated from screen_space_history.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: b93e7fcf4c6e8e57
// glsl-fnv1a64: b6b8ff94647ad793

#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct _45
{
    int4 _m0;
};

struct fragment_main_out
{
    float4 m_133 [[color(0)]];
};

fragment fragment_main_out fragment_main(constant _45& _47 [[buffer(16)]], texture2d<float> _89 [[texture(1)]], sampler _22 [[sampler(1)]], float4 gl_FragCoord [[position]])
{
    fragment_main_out out = {};
    int2 _54 = int2(gl_FragCoord.xy) << int2(_47._m0.x);
    int _65 = 1 << _47._m0.x;
    int _157;
    float3 _158;
    _158 = float3(0.0);
    _157 = 0;
    float3 _162;
    for (; _157 < _65; _158 = _162, _157++)
    {
        _162 = _158;
        for (int _160 = 0; _160 < _65; )
        {
            _162 += _89.read(uint2(clamp(_54 + int2(_160, _157), int2(0), _47._m0.yz)), 0).xyz;
            _160++;
            continue;
        }
    }
    float3 _112 = _158 / float3(float(_65 * _65));
    float _126 = (abs(_112.x) + abs(_112.y)) + abs(_112.z);
    out.m_133 = float4(fast::clamp(select(_112, float3(0.0), bool3((isunordered(_126, 1000000015047466219876688855040.0) || _126 >= 1000000015047466219876688855040.0))), float3(0.0), float3(60000.0)), 1.0);
    return out;
}

