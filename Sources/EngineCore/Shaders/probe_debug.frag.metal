// Generated from probe_debug.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 6ddd85d9e2c823cc
// glsl-fnv1a64: 3a90dad3ace297af

#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct _341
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
    float4 _m35;
    float4 _m36;
};

struct _2334
{
    uint4 _m0[1];
};

struct fragment_main_out
{
    float4 m_4338 [[color(0)]];
    float2 m_4345 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_3908 [[user(locn0)]];
    float3 m_3287 [[user(locn1)]];
    float4 m_4278 [[user(locn3)]];
    float4 m_4346 [[user(locn6)]];
    float4 m_4347 [[user(locn7)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _341& _343 [[buffer(15)]], const device _2334& _2336 [[buffer(21)]])
{
    fragment_main_out out = {};
    float3 _4270 = fast::normalize(in.m_3287);
    float3 _6670;
    if (in.m_4278.x < 0.5)
    {
        int _4289 = int(in.m_4278.y + 0.5);
        int _5558 = int(((device uint*)&_2336._m0[_4289 + 6])[0u]);
        float3 _4298 = reflect(-fast::normalize(_343._m6.xyz - in.m_3908), _4270);
        float2 _5696 = (float2((precise::atan2(dot(as_type<float4>(_2336._m0[_4289]).xyz, _4298), -dot(as_type<float4>(_2336._m0[_4289 + 2]).xyz, _4298)) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(dot(as_type<float4>(_2336._m0[_4289 + 1]).xyz, _4298), -1.0, 1.0)) * 0.3183098733425140380859375) * float2(256.0, 128.0)) - float2(0.5);
        float2 _5698 = floor(_5696);
        float2 _5701 = _5696 - _5698;
        int _5704 = int(_5698.x);
        int _5707 = int(_5698.y);
        int _6642;
        if (_5704 < 0)
        {
            _6642 = _5704 + 256;
        }
        else
        {
            _6642 = _5704;
        }
        int _6643;
        if (_6642 >= 256)
        {
            _6643 = _6642 - 256;
        }
        else
        {
            _6643 = _6642;
        }
        int _5727 = _6643 + 1;
        int _6683 = (_5727 == 256) ? 0 : _5727;
        int _5795 = _5558 + (max(_5707, 0) * 256);
        int _5797 = _5795 + _6643;
        int _5799 = _5797 >> 1;
        uint2 _6649;
        if ((_5797 & 1) == 0)
        {
            _6649 = _2336._m0[_5799].xy;
        }
        else
        {
            _6649 = _2336._m0[_5799].zw;
        }
        int _5835 = _5795 + _6683;
        int _5837 = _5835 >> 1;
        uint2 _6651;
        if ((_5835 & 1) == 0)
        {
            _6651 = _2336._m0[_5837].xy;
        }
        else
        {
            _6651 = _2336._m0[_5837].zw;
        }
        int _5871 = _5558 + (min((_5707 + 1), 127) * 256);
        int _5873 = _5871 + _6643;
        int _5875 = _5873 >> 1;
        uint2 _6654;
        if ((_5873 & 1) == 0)
        {
            _6654 = _2336._m0[_5875].xy;
        }
        else
        {
            _6654 = _2336._m0[_5875].zw;
        }
        int _5911 = _5871 + _6683;
        int _5913 = _5911 >> 1;
        uint2 _6655;
        if ((_5911 & 1) == 0)
        {
            _6655 = _2336._m0[_5913].xy;
        }
        else
        {
            _6655 = _2336._m0[_5913].zw;
        }
        float3 _5773 = float3(_5701.x);
        _6670 = mix(mix(float3(float2(as_type<half2>(_6649.x)), float2(as_type<half2>(_6649.y)).x), float3(float2(as_type<half2>(_6651.x)), float2(as_type<half2>(_6651.y)).x), _5773), mix(float3(float2(as_type<half2>(_6654.x)), float2(as_type<half2>(_6654.y)).x), float3(float2(as_type<half2>(_6655.x)), float2(as_type<half2>(_6655.y)).x), _5773), float3(_5701.y));
    }
    else
    {
        int _4312 = int(in.m_4278.y + 0.5);
        int _6227 = _4312 + 3;
        float3 _6641;
        if (float2(as_type<half2>(((device uint*)&_2336._m0[_6227])[1u])).y > 0.5)
        {
            int _4322 = int(in.m_4278.z + 0.5);
            float _6242 = dot(as_type<float4>(_2336._m0[_4322]).xyz, _4270);
            float _6248 = dot(as_type<float4>(_2336._m0[_4322 + 1]).xyz, _4270);
            float _6254 = dot(as_type<float4>(_2336._m0[_4322 + 2]).xyz, _4270);
            float _6290 = 1.09254801273345947265625 * _6242;
            int _6354 = _4312 + 1;
            int _6358 = _4312 + 2;
            float2 _6370 = float2(as_type<half2>(_2336._m0[_4312].y));
            float2 _6379 = float2(as_type<half2>(_2336._m0[_6354].x));
            float2 _6388 = float2(as_type<half2>(_2336._m0[_6354].w));
            float2 _6397 = float2(as_type<half2>(_2336._m0[_6358].z));
            float3 _6475 = ((((((float3(float2(as_type<half2>(_2336._m0[_4312].x)), _6370.x) * 0.2820949852466583251953125) + (float3(_6370.y, float2(as_type<half2>(_2336._m0[_4312].z))) * (0.48860299587249755859375 * _6248))) + (float3(float2(as_type<half2>(_2336._m0[_4312].w)), _6379.x) * (0.48860299587249755859375 * _6254))) + (float3(_6379.y, float2(as_type<half2>(_2336._m0[_6354].y))) * (0.48860299587249755859375 * _6242))) + (float3(float2(as_type<half2>(_2336._m0[_6354].z)), _6388.x) * (_6290 * _6248))) + (float3(_6388.y, float2(as_type<half2>(_2336._m0[_6358].x))) * ((1.09254801273345947265625 * _6248) * _6254))) + (float3(float2(as_type<half2>(_2336._m0[_6358].y)), _6397.x) * (0.3153919875621795654296875 * (((3.0 * _6254) * _6254) - 1.0)));
            _6641 = fast::max((_6475 + (float3(_6397.y, float2(as_type<half2>(_2336._m0[_6358].w))) * (_6290 * _6254))) + (float3(float2(as_type<half2>(_2336._m0[_6227].x)), float2(as_type<half2>(_2336._m0[_6227].y)).x) * (0.546274006366729736328125 * ((_6242 * _6242) - (_6248 * _6248)))), float3(0.0));
        }
        else
        {
            _6641 = float3(0.60000002384185791015625, 0.0, 0.0);
        }
        _6670 = _6641;
    }
    out.m_4338 = float4(_6670, 1.0);
    float2 _6671;
    do
    {
        if (in.m_4347.w <= 0.0)
        {
            _6671 = float2(0.0);
            break;
        }
        _6671 = ((in.m_4347.xy / float2(in.m_4347.w)) - (in.m_4346.xy / float2(in.m_4346.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_4345 = _6671;
    return out;
}

