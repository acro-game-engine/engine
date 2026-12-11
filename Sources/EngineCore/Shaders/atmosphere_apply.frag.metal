// Generated from atmosphere_apply.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: ce7b1226cb4d2f9b
// glsl-fnv1a64: 9fd251a569a92566

#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct _88
{
    float4x4 _m0;
    float4 _m1;
    float4 _m2;
};

struct fragment_main_out
{
    float4 m_111 [[color(0)]];
};

fragment fragment_main_out fragment_main(constant _88& _90 [[buffer(16)]], texture2d<float> _66 [[texture(1)]], texture2d<float> _76 [[texture(2)]], texture2d<float> _42 [[texture(3)]], sampler _68 [[sampler(1)]], sampler _46 [[sampler(2)]], float4 gl_FragCoord [[position]])
{
    fragment_main_out out = {};
    do
    {
        int2 _63 = int2(gl_FragCoord.xy);
        float4 _74 = _66.read(uint2(_63), 0);
        float4 _82 = _76.read(uint2(_63), 0);
        float _83 = _82.x;
        bool _300;
        if (_90._m1.w > 0.5)
        {
            _300 = _83 <= 0.0;
        }
        else
        {
            _300 = _83 >= 1.0;
        }
        if (_300)
        {
            out.m_111 = _74;
            break;
        }
        float2 _124 = (float2(_63) + float2(0.5)) * _90._m2.zw;
        float4 _140 = _90._m0 * float4((_124.x * 2.0) - 1.0, 1.0 - (_124.y * 2.0), _83, 1.0);
        float _169 = sqrt(fast::clamp((length((_140.xyz / float3(_140.w)) - _90._m1.xyz) * _90._m2.x) / fast::max(_90._m2.y, 9.9999997473787516355514526367188e-05), 0.0, 1.0)) * 32.0;
        float _170 = _169 - 1.0;
        float4 _301;
        if (_170 < 0.0)
        {
            _301 = mix(float4(0.0, 0.0, 0.0, 1.0), _42.sample(_46, (fast::clamp(_124 * 32.0, float2(0.5), float2(31.5)) * float2(0.0009765625, 0.03125)), level(0.0)), float4(_169));
        }
        else
        {
            float _188 = floor(_170);
            float2 _253 = fast::clamp(_124 * 32.0, float2(0.5), float2(31.5));
            float _257 = _253.x;
            float _260 = _253.y;
            _301 = mix(_42.sample(_46, (float2((_188 * 32.0) + _257, _260) * float2(0.0009765625, 0.03125)), level(0.0)), _42.sample(_46, (float2((fast::min(_188 + 1.0, 31.0) * 32.0) + _257, _260) * float2(0.0009765625, 0.03125)), level(0.0)), float4(_170 - _188));
        }
        out.m_111 = float4((_74.xyz * _301.w) + _301.xyz, _74.w);
        break;
    } while(false);
    return out;
}

