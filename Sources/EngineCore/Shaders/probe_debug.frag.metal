// Generated from probe_debug.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 8d307e6ed8432bd3
// glsl-fnv1a64: 3a90dad3ace297af

#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct _305
{
    float4x4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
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
    float4x4 _m14[4];
    float4x4 _m15[8];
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
    float4 _m26[8];
    float4 _m27[4];
    float4 _m28[4];
    float4 _m29;
    float4x4 _m30;
    float4 _m31;
    float4 _m32;
    float4 _m33;
    float4 _m34;
};

struct _1748
{
    uint4 _m0[1];
};

struct fragment_main_out
{
    float4 m_3757 [[color(0)]];
    float2 m_3764 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_3326 [[user(locn0)]];
    float3 m_2704 [[user(locn1)]];
    float4 m_3697 [[user(locn3)]];
    float4 m_3765 [[user(locn6)]];
    float4 m_3766 [[user(locn7)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _305& _307 [[buffer(15)]], const device _1748& _1750 [[buffer(21)]])
{
    fragment_main_out out = {};
    float3 _3689 = fast::normalize(in.m_2704);
    float3 _6015;
    if (in.m_3697.x < 0.5)
    {
        int _3708 = int(in.m_3697.y + 0.5);
        int _4903 = int(((device uint*)&_1750._m0[_3708 + 6])[0u]);
        float3 _3717 = reflect(-fast::normalize(_307._m6.xyz - in.m_3326), _3689);
        float2 _5041 = (float2((precise::atan2(dot(as_type<float4>(_1750._m0[_3708]).xyz, _3717), -dot(as_type<float4>(_1750._m0[_3708 + 2]).xyz, _3717)) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(dot(as_type<float4>(_1750._m0[_3708 + 1]).xyz, _3717), -1.0, 1.0)) * 0.3183098733425140380859375) * float2(256.0, 128.0)) - float2(0.5);
        float2 _5043 = floor(_5041);
        float2 _5046 = _5041 - _5043;
        int _5049 = int(_5043.x);
        int _5052 = int(_5043.y);
        int _5987;
        if (_5049 < 0)
        {
            _5987 = _5049 + 256;
        }
        else
        {
            _5987 = _5049;
        }
        int _5988;
        if (_5987 >= 256)
        {
            _5988 = _5987 - 256;
        }
        else
        {
            _5988 = _5987;
        }
        int _5072 = _5988 + 1;
        int _6028 = (_5072 == 256) ? 0 : _5072;
        int _5140 = _4903 + (max(_5052, 0) * 256);
        int _5142 = _5140 + _5988;
        int _5144 = _5142 >> 1;
        uint2 _5994;
        if ((_5142 & 1) == 0)
        {
            _5994 = _1750._m0[_5144].xy;
        }
        else
        {
            _5994 = _1750._m0[_5144].zw;
        }
        int _5180 = _5140 + _6028;
        int _5182 = _5180 >> 1;
        uint2 _5996;
        if ((_5180 & 1) == 0)
        {
            _5996 = _1750._m0[_5182].xy;
        }
        else
        {
            _5996 = _1750._m0[_5182].zw;
        }
        int _5216 = _4903 + (min((_5052 + 1), 127) * 256);
        int _5218 = _5216 + _5988;
        int _5220 = _5218 >> 1;
        uint2 _5999;
        if ((_5218 & 1) == 0)
        {
            _5999 = _1750._m0[_5220].xy;
        }
        else
        {
            _5999 = _1750._m0[_5220].zw;
        }
        int _5256 = _5216 + _6028;
        int _5258 = _5256 >> 1;
        uint2 _6000;
        if ((_5256 & 1) == 0)
        {
            _6000 = _1750._m0[_5258].xy;
        }
        else
        {
            _6000 = _1750._m0[_5258].zw;
        }
        float3 _5118 = float3(_5046.x);
        _6015 = mix(mix(float3(float2(as_type<half2>(_5994.x)), float2(as_type<half2>(_5994.y)).x), float3(float2(as_type<half2>(_5996.x)), float2(as_type<half2>(_5996.y)).x), _5118), mix(float3(float2(as_type<half2>(_5999.x)), float2(as_type<half2>(_5999.y)).x), float3(float2(as_type<half2>(_6000.x)), float2(as_type<half2>(_6000.y)).x), _5118), float3(_5046.y));
    }
    else
    {
        int _3731 = int(in.m_3697.y + 0.5);
        int _5572 = _3731 + 3;
        float3 _5986;
        if (float2(as_type<half2>(((device uint*)&_1750._m0[_5572])[1u])).y > 0.5)
        {
            int _3741 = int(in.m_3697.z + 0.5);
            float _5587 = dot(as_type<float4>(_1750._m0[_3741]).xyz, _3689);
            float _5593 = dot(as_type<float4>(_1750._m0[_3741 + 1]).xyz, _3689);
            float _5599 = dot(as_type<float4>(_1750._m0[_3741 + 2]).xyz, _3689);
            float _5635 = 1.09254801273345947265625 * _5587;
            int _5699 = _3731 + 1;
            int _5703 = _3731 + 2;
            float2 _5715 = float2(as_type<half2>(_1750._m0[_3731].y));
            float2 _5724 = float2(as_type<half2>(_1750._m0[_5699].x));
            float2 _5733 = float2(as_type<half2>(_1750._m0[_5699].w));
            float2 _5742 = float2(as_type<half2>(_1750._m0[_5703].z));
            float3 _5820 = ((((((float3(float2(as_type<half2>(_1750._m0[_3731].x)), _5715.x) * 0.2820949852466583251953125) + (float3(_5715.y, float2(as_type<half2>(_1750._m0[_3731].z))) * (0.48860299587249755859375 * _5593))) + (float3(float2(as_type<half2>(_1750._m0[_3731].w)), _5724.x) * (0.48860299587249755859375 * _5599))) + (float3(_5724.y, float2(as_type<half2>(_1750._m0[_5699].y))) * (0.48860299587249755859375 * _5587))) + (float3(float2(as_type<half2>(_1750._m0[_5699].z)), _5733.x) * (_5635 * _5593))) + (float3(_5733.y, float2(as_type<half2>(_1750._m0[_5703].x))) * ((1.09254801273345947265625 * _5593) * _5599))) + (float3(float2(as_type<half2>(_1750._m0[_5703].y)), _5742.x) * (0.3153919875621795654296875 * (((3.0 * _5599) * _5599) - 1.0)));
            _5986 = fast::max((_5820 + (float3(_5742.y, float2(as_type<half2>(_1750._m0[_5703].w))) * (_5635 * _5599))) + (float3(float2(as_type<half2>(_1750._m0[_5572].x)), float2(as_type<half2>(_1750._m0[_5572].y)).x) * (0.546274006366729736328125 * ((_5587 * _5587) - (_5593 * _5593)))), float3(0.0));
        }
        else
        {
            _5986 = float3(0.60000002384185791015625, 0.0, 0.0);
        }
        _6015 = _5986;
    }
    out.m_3757 = float4(_6015, 1.0);
    float2 _6016;
    do
    {
        if (in.m_3766.w <= 0.0)
        {
            _6016 = float2(0.0);
            break;
        }
        _6016 = ((in.m_3766.xy / float2(in.m_3766.w)) - (in.m_3765.xy / float2(in.m_3765.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_3764 = _6016;
    return out;
}

