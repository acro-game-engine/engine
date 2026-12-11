// Generated from sky_transmittance.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: dec8e8668c949735
// glsl-fnv1a64: 71fadb60289bc7b2

#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct _36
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

struct fragment_main_out
{
    float4 m_324 [[color(0)]];
};

fragment fragment_main_out fragment_main(constant _36& _38 [[buffer(2)]], float4 gl_FragCoord [[position]])
{
    fragment_main_out out = {};
    float2 _252 = gl_FragCoord.xy * float2(0.00390625, 0.015625);
    float _354 = _38._m3.y * _38._m3.y;
    float _357 = _38._m3.x * _38._m3.x;
    float _360 = sqrt(fast::max(_354 - _357, 0.0));
    float _364 = _360 * _252.y;
    float _367 = _364 * _364;
    float _372 = sqrt(_367 + _357);
    float _375 = _38._m3.y - _372;
    float _386 = _375 + (_252.x * ((_364 + _360) - _375));
    float _544;
    if (_386 == 0.0)
    {
        _544 = 1.0;
    }
    else
    {
        _544 = (((_360 * _360) - _367) - (_386 * _386)) / ((2.0 * _372) * _386);
    }
    float _410 = fast::clamp(_544, -1.0, 1.0);
    float3 _264 = float3(0.0, _372, 0.0);
    float3 _273 = float3(sqrt(fast::max(1.0 - (_410 * _410), 0.0)), _410, 0.0);
    float _545;
    do
    {
        float _436 = dot(_264, _273);
        float _448 = (_436 * _436) - (dot(_264, _264) - _354);
        if (_448 < 0.0)
        {
            _545 = -1.0;
            break;
        }
        float _454 = sqrt(_448);
        float _458 = (-_436) - _454;
        float _462 = _454 - _436;
        if (_458 >= 0.0)
        {
            _545 = _458;
            break;
        }
        _545 = (_462 >= 0.0) ? _462 : (-1.0);
        break;
    } while(false);
    float _286 = fast::max(_545, 0.0) * 0.02500000037252902984619140625;
    float3 _547;
    _547 = float3(0.0);
    for (int _546 = 0; _546 < 40; )
    {
        float _485 = fast::max(length(_264 + (_273 * ((float(_546) + 0.5) * _286))) - _38._m3.x, 0.0);
        float _487 = -_485;
        float _497 = exp(_487 / _38._m5.w);
        _547 += (((((_38._m4.xyz * exp(_487 / _38._m4.w)) + (_38._m5.xyz * _497)) + float3(_38._m6.x * _497)) + (_38._m7.xyz * fast::max(0.0, 1.0 - (abs(_485 - 25.0) * 0.066666670143604278564453125)))) * _286);
        _546++;
        continue;
    }
    out.m_324 = float4(exp(-_547), 1.0);
    return out;
}

