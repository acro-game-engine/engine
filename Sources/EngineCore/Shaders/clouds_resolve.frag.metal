// Generated from clouds_resolve.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 8c9c55032919f0f6
// glsl-fnv1a64: 53279b15e9367ea6

#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct _20
{
    float4x4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
    float4 _m4;
    float4 _m5;
    float4 _m6;
    float4 _m7;
    float4 _m8;
    float4 _m9;
    float4 _m10;
    float4 _m11;
    float4 _m12;
    float4 _m13;
    float4 _m14;
    float4x4 _m15;
    float4 _m16;
    float4 _m17;
    float4 _m18;
    float4 _m19;
    float4 _m20;
    float4 _m21;
    float4 _m22;
    float4 _m23;
    float4 _m24;
    float4 _m25;
    float4x4 _m26;
    float4x4 _m27;
    float4 _m28;
};

struct _45
{
    float4 _m0;
};

struct fragment_main_out
{
    float4 m_59 [[color(0)]];
};

fragment fragment_main_out fragment_main(constant _20& _22 [[buffer(2)]], constant _45& _47 [[buffer(16)]], texture2d<float> _33 [[texture(1)]], texture2d<float> _213 [[texture(2)]], sampler _37 [[sampler(1)]], sampler _215 [[sampler(2)]], float4 gl_FragCoord [[position]])
{
    fragment_main_out out = {};
    do
    {
        int2 _17 = int2(gl_FragCoord.xy);
        int2 _28 = int2(_22._m24.zw);
        float4 _44 = _33.read(uint2(_17), 0);
        if (_47._m0.x < 0.5)
        {
            out.m_59 = _44;
            break;
        }
        float2 _71 = (float2(_17) + float2(0.5)) / _22._m24.zw;
        float4 _89 = _22._m0 * float4((_71.x * 2.0) - 1.0, 1.0 - (_71.y * 2.0), 1.0, 1.0);
        float4 _111 = _22._m27 * float4(fast::normalize(_89.xyz / float3(_89.w)), 0.0);
        float _113 = _111.w;
        if (_113 <= 0.0)
        {
            out.m_59 = _44;
            break;
        }
        float _126 = ((_111.x / _113) * 0.5) + 0.5;
        float _133 = 0.5 - ((_111.y / _113) * 0.5);
        bool _137 = _126 < 0.0;
        bool _144;
        if (!_137)
        {
            _144 = _133 < 0.0;
        }
        else
        {
            _144 = _137;
        }
        bool _151;
        if (!_144)
        {
            _151 = _126 > 1.0;
        }
        else
        {
            _151 = _144;
        }
        bool _158;
        if (!_151)
        {
            _158 = _133 > 1.0;
        }
        else
        {
            _158 = _151;
        }
        if (_158)
        {
            out.m_59 = _44;
            break;
        }
        int _249;
        float4 _250;
        float4 _251;
        _251 = _44;
        _250 = _44;
        _249 = -1;
        float4 _254;
        float4 _255;
        for (; _249 <= 1; _251 = _255, _250 = _254, _249++)
        {
            _255 = _251;
            _254 = _250;
            for (int _252 = -1; _252 <= 1; )
            {
                float4 _201 = _33.read(uint2(clamp(_17 + int2(_252, _249), int2(0), _28 - int2(1))), 0);
                _255 = fast::max(_255, _201);
                _254 = fast::min(_254, _201);
                _252++;
                continue;
            }
        }
        out.m_59 = mix(fast::clamp(_213.sample(_215, float2(_126, _133), level(0.0)), _250, _251), _44, float4(_47._m0.y));
        break;
    } while(false);
    return out;
}

