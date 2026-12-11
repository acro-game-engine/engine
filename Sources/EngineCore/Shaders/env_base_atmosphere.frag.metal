// Generated from env_base_atmosphere.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 008dc91917c7271b
// glsl-fnv1a64: 8d5e0b94f3f6071f

#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct _109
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
    float4 m_177 [[color(0)]];
};

fragment fragment_main_out fragment_main(constant _109& _111 [[buffer(2)]], texture2d<float> _94 [[texture(1)]], sampler _98 [[sampler(1)]], float4 gl_FragCoord [[position]])
{
    fragment_main_out out = {};
    float2 _63 = gl_FragCoord.xy * float2(0.001953125, 0.00390625);
    float _71 = (_63.x - 0.5) * 6.283185482025146484375;
    float _75 = _63.y * 3.1415927410125732421875;
    float _78 = sin(_75);
    float _83 = cos(_75);
    float _204 = asin(fast::clamp(_83, -1.0, 1.0));
    float3 _123 = (_94.sample(_98, float2((precise::atan2(_78 * sin(_71), -((-_78) * cos(_71))) * 0.15915493667125701904296875) + 0.5, 0.5 - ((0.5 * sign(_204)) * sqrt(abs(_204) * 0.636619746685028076171875))), level(0.0)).xyz * _111._m14.xyz) + _111._m13.xyz;
    float3 _224;
    if (_111._m19.w > 0.5)
    {
        _224 = mix(_123, ((_111._m21.xyz * (0.07999999821186065673828125 + (0.25 * fast::max(_111._m20.y, 0.0)))) + (_111._m22.xyz * 0.800000011920928955078125)) * _111._m19.xyz, float3((fast::clamp(_111._m16.z, 0.0, 1.0) * 0.85000002384185791015625) * smoothstep(-0.0199999995529651641845703125, 0.20000000298023223876953125, _83)));
    }
    else
    {
        _224 = _123;
    }
    out.m_177 = float4(fast::min(fast::max(_224, float3(0.0)), float3(60000.0)), 1.0);
    return out;
}

