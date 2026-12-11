// Generated from mesh_impostor.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 1406b3c93a897ba4
// glsl-fnv1a64: 04fd9354d86b7400

#pragma clang diagnostic ignored "-Wmissing-prototypes"
#pragma clang diagnostic ignored "-Wmissing-braces"

#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

template<typename T, size_t Num>
struct spvUnsafeArray
{
    T elements[Num ? Num : 1];
    
    thread T& operator [] (size_t pos) thread
    {
        return elements[pos];
    }
    constexpr const thread T& operator [] (size_t pos) const thread
    {
        return elements[pos];
    }
    
    device T& operator [] (size_t pos) device
    {
        return elements[pos];
    }
    constexpr const device T& operator [] (size_t pos) const device
    {
        return elements[pos];
    }
    
    constexpr const constant T& operator [] (size_t pos) const constant
    {
        return elements[pos];
    }
    
    threadgroup T& operator [] (size_t pos) threadgroup
    {
        return elements[pos];
    }
    constexpr const threadgroup T& operator [] (size_t pos) const threadgroup
    {
        return elements[pos];
    }
};

// Implementation of the GLSL mod() function, which is slightly different than Metal fmod()
template<typename Tx, typename Ty>
inline Tx mod(Tx x, Ty y)
{
    return x - y * floor(x / y);
}

// Implementation of signed integer mod accurate to SPIR-V specification
template<typename Tx, typename Ty>
inline Tx spvSMod(Tx x, Ty y)
{
    Tx remainder = x - y * (x / y);
    return select(Tx(remainder + y), remainder, remainder == 0 || (x >= 0) == (y >= 0));
}

template <typename T>
static inline depth2d<T> spvDepthCast(texture2d<T> t)
{
    return reinterpret_cast<thread const depth2d<T> &>(t);
}

template <typename T>
static inline depth2d_array<T> spvDepthCast(texture2d_array<T> t)
{
    return reinterpret_cast<thread const depth2d_array<T> &>(t);
}

template <typename T>
static inline depthcube<T> spvDepthCast(texturecube<T> t)
{
    return reinterpret_cast<thread const depthcube<T> &>(t);
}

template <typename T>
static inline depthcube_array<T> spvDepthCast(texturecube_array<T> t)
{
    return reinterpret_cast<thread const depthcube_array<T> &>(t);
}

struct _422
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

struct _1541
{
    uint _m0[1];
};

struct _2248
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
    float4 _m4;
    float4 _m5;
    float4 _m6;
    float4 _m7;
};

struct _2743
{
    float4 _m0[1024];
};

struct _2778
{
    float4 _m0[1024];
};

struct _2786
{
    float4 _m0[1024];
};

struct _2880
{
    uint4 _m0[1024];
};

struct _2901
{
    uint4 _m0[1024];
};

constant spvUnsafeArray<float3, 4> _1024 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1340 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1348 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int4, 6> _1960 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_4434 [[color(0)]];
    float2 m_4442 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_2752 [[user(locn0)]];
    float3 m_2319 [[user(locn1)]];
    float2 m_3134 [[user(locn2)]];
    float4 m_3294 [[user(locn3)]];
    float3 m_2353 [[user(locn4)]];
    float4 m_3682 [[user(locn5)]];
    float4 m_4443 [[user(locn6)]];
    float4 m_4444 [[user(locn7)]];
    float4 m_2324 [[user(locn8)]];
    float4 m_3137 [[user(locn9)]];
    float4 m_3116 [[user(locn10)]];
    float3 m_2691 [[user(locn11)]];
    float3 m_2694 [[user(locn12)]];
    float3 m_2697 [[user(locn13)]];
    float4 m_3147 [[user(locn14)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _2248& _2250 [[buffer(2)]], constant _2743& _2745 [[buffer(3)]], constant _2778& _2780 [[buffer(4)]], constant _2786& _2788 [[buffer(5)]], constant _2880& _2882 [[buffer(6)]], constant _2901& _2903 [[buffer(7)]], constant _422& _424 [[buffer(15)]], const device _1541& _1543 [[buffer(22)]], texture2d<float> _444 [[texture(0)]], texture2d<float> _3266 [[texture(1)]], texture2d<float> _3761 [[texture(2)]], texture2d<float> _2521 [[texture(3)]], texture2d<float> _3067 [[texture(4)]], texture2d<float> _4324 [[texture(5)]], texture2d<float> _1898 [[texture(6)]], texture2d<float> _2004 [[texture(7)]], sampler _444Smplr [[sampler(0)]], sampler _1900 [[sampler(1)]], sampler _2006 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float3 _3131 = fast::normalize(float3(dot(in.m_2319, in.m_2691), dot(in.m_2319, in.m_2694), dot(in.m_2319, in.m_2697)));
    float _4524 = floor(in.m_3147.x + 0.5);
    float _4530 = floor(_4524 / in.m_3116.w);
    float2 _4537 = float2(_4524 - (in.m_3116.w * _4530), _4530);
    float2 _4539 = fast::clamp(in.m_3134, float2(0.0040000001899898052215576171875), float2(0.995999991893768310546875));
    float2 _4549 = float2(in.m_3116.w);
    float4 _3156 = _2521.sample(_1900, ((_4537 + float2(_4539.x, 1.0 - _4539.y)) / _4549));
    float _4558 = floor(in.m_3147.y + 0.5);
    float _4564 = floor(_4558 / in.m_3116.w);
    float2 _4571 = float2(_4558 - (in.m_3116.w * _4564), _4564);
    float2 _4573 = fast::clamp(in.m_3137.xy, float2(0.0040000001899898052215576171875), float2(0.995999991893768310546875));
    float4 _3172 = _2521.sample(_1900, ((_4571 + float2(_4573.x, 1.0 - _4573.y)) / _4549));
    float _4592 = floor(in.m_3147.z + 0.5);
    float _4598 = floor(_4592 / in.m_3116.w);
    float2 _4605 = float2(_4592 - (in.m_3116.w * _4598), _4598);
    float2 _4607 = fast::clamp(in.m_3137.zw, float2(0.0040000001899898052215576171875), float2(0.995999991893768310546875));
    float4 _3188 = _2521.sample(_1900, ((_4605 + float2(_4607.x, 1.0 - _4607.y)) / _4549));
    float2 _4683 = float2(in.m_3116.w - 1.0);
    float2 _4687 = ((_4537 / _4683) * 2.0) - float2(1.0);
    float _4707 = _4687.x;
    float _4709 = _4687.y;
    float _4711 = (_4707 + _4709) * 0.5;
    float _4717 = (_4707 - _4709) * 0.5;
    float3 _4727 = fast::normalize(float3(_4711, (1.0 - abs(_4711)) - abs(_4717), _4717));
    float3 _11596;
    if (_4727.y > 0.999000012874603271484375)
    {
        _11596 = float3(1.0, 0.0, 0.0);
    }
    else
    {
        _11596 = fast::normalize(cross(float3(0.0, 1.0, 0.0), _4727));
    }
    float2 _4795 = ((_4571 / _4683) * 2.0) - float2(1.0);
    float _4815 = _4795.x;
    float _4817 = _4795.y;
    float _4819 = (_4815 + _4817) * 0.5;
    float _4825 = (_4815 - _4817) * 0.5;
    float3 _4835 = fast::normalize(float3(_4819, (1.0 - abs(_4819)) - abs(_4825), _4825));
    float3 _11598;
    if (_4835.y > 0.999000012874603271484375)
    {
        _11598 = float3(1.0, 0.0, 0.0);
    }
    else
    {
        _11598 = fast::normalize(cross(float3(0.0, 1.0, 0.0), _4835));
    }
    float2 _4903 = ((_4605 / _4683) * 2.0) - float2(1.0);
    float _4923 = _4903.x;
    float _4925 = _4903.y;
    float _4927 = (_4923 + _4925) * 0.5;
    float _4933 = (_4923 - _4925) * 0.5;
    float3 _4943 = fast::normalize(float3(_4927, (1.0 - abs(_4927)) - abs(_4933), _4933));
    float3 _11601;
    if (_4943.y > 0.999000012874603271484375)
    {
        _11601 = float3(1.0, 0.0, 0.0);
    }
    else
    {
        _11601 = fast::normalize(cross(float3(0.0, 1.0, 0.0), _4943));
    }
    float2 _4965 = fast::clamp(in.m_3134 + ((float2(dot(_3131, _11596), dot(_3131, cross(_4727, _11596))) * ((((_3156.w * 2.0) - 1.0) - dot(in.m_2353, _4727)) / fast::max(dot(_3131, _4727), 0.25))) * 0.5), float2(0.0040000001899898052215576171875), float2(0.995999991893768310546875));
    float2 _4976 = (_4537 + float2(_4965.x, 1.0 - _4965.y)) / _4549;
    float2 _4998 = fast::clamp(in.m_3137.xy + ((float2(dot(_3131, _11598), dot(_3131, cross(_4835, _11598))) * ((((_3172.w * 2.0) - 1.0) - dot(in.m_2353, _4835)) / fast::max(dot(_3131, _4835), 0.25))) * 0.5), float2(0.0040000001899898052215576171875), float2(0.995999991893768310546875));
    float2 _5009 = (_4571 + float2(_4998.x, 1.0 - _4998.y)) / _4549;
    float2 _5031 = fast::clamp(in.m_3137.zw + ((float2(dot(_3131, _11601), dot(_3131, cross(_4943, _11601))) * ((((_3188.w * 2.0) - 1.0) - dot(in.m_2353, _4943)) / fast::max(dot(_3131, _4943), 0.25))) * 0.5), float2(0.0040000001899898052215576171875), float2(0.995999991893768310546875));
    float2 _5042 = (_4605 + float2(_5031.x, 1.0 - _5031.y)) / _4549;
    float4 _3271 = _3266.sample(_1900, _4976);
    float4 _3279 = _3266.sample(_1900, _5009);
    float4 _3288 = _3266.sample(_1900, _5042);
    float4 _3292 = ((_3271 * in.m_3116.x) + (_3279 * in.m_3116.y)) + (_3288 * in.m_3116.z);
    float3 _3302 = _3292.xyz;
    float3 _3303 = (in.m_3294.xyz * _2250._m0.xyz) * _3302;
    if ((_2250._m0.w * _3292.w) < _2250._m6.x)
    {
        discard_fragment();
    }
    float3 _11607;
    if (_2250._m1.x > 0.5)
    {
        float2 _3336 = floor(in.m_2752.xz * float2(0.5));
        _11607 = _3303 * ((mod(abs(_3336.x + _3336.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _11607 = _3303;
    }
    float3 _11926;
    float _12524;
    float2 _12599;
    if (_2250._m3.w > 0.5)
    {
        float3 _5101;
        float2 _5108;
        float _11605;
        do
        {
            float3 _5072 = float4(_2250._m2.w, _2250._m3.w, 0.0, 0.0).xyy;
            float3 _5075 = floor(_5072 * float3(1.52587890625e-05));
            float3 _5080 = _5072 - (_5075 * 65536.0);
            float3 _5083 = floor(_5080 * float3(0.00390625));
            float3 _5091 = _5080 - (_5083 * 256.0);
            _5101 = (float3(_5091.x, _5083.x, _5075.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _5108 = float2(_5091.y, _5083.y) * float2(0.0039215688593685626983642578125);
            float _5111 = _5075.y - 128.0;
            float _5117 = floor(_5111 * 0.03125) * 0.3333333432674407958984375;
            float3 _5123 = fast::normalize(in.m_2319);
            float _5127 = dot(_5123, in.m_2324.xyz);
            float _5139 = (_5127 / fast::max(length(in.m_2324.xyz - (_5123 * _5127)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _5139) < (-2.0))
            {
                _11605 = 0.0;
                break;
            }
            float3 _5147 = in.m_2353 * (4.0 * exp2(mod(_5111, 32.0) * 0.3333333432674407958984375));
            float3 _5191 = floor(_5147);
            float3 _5194 = _5147 - _5191;
            float3 _5202 = (_5194 * _5194) * (float3(3.0) - (_5194 * 2.0));
            uint3 _5269 = uint3(int3(_5191));
            uint _5282 = (((_5269.x * 1597334677u) ^ (_5269.y * 3812015801u)) ^ (_5269.z * 2798796415u)) * 1597334677u;
            uint3 _5297 = uint3(int3(_5191 + float3(1.0, 0.0, 0.0)));
            uint _5310 = (((_5297.x * 1597334677u) ^ (_5297.y * 3812015801u)) ^ (_5297.z * 2798796415u)) * 1597334677u;
            float _5211 = _5202.x;
            uint3 _5325 = uint3(int3(_5191 + float3(0.0, 1.0, 0.0)));
            uint _5338 = (((_5325.x * 1597334677u) ^ (_5325.y * 3812015801u)) ^ (_5325.z * 2798796415u)) * 1597334677u;
            uint3 _5353 = uint3(int3(_5191 + float3(1.0, 1.0, 0.0)));
            uint _5366 = (((_5353.x * 1597334677u) ^ (_5353.y * 3812015801u)) ^ (_5353.z * 2798796415u)) * 1597334677u;
            float _5227 = _5202.y;
            uint3 _5381 = uint3(int3(_5191 + float3(0.0, 0.0, 1.0)));
            uint _5394 = (((_5381.x * 1597334677u) ^ (_5381.y * 3812015801u)) ^ (_5381.z * 2798796415u)) * 1597334677u;
            uint3 _5409 = uint3(int3(_5191 + float3(1.0, 0.0, 1.0)));
            uint _5422 = (((_5409.x * 1597334677u) ^ (_5409.y * 3812015801u)) ^ (_5409.z * 2798796415u)) * 1597334677u;
            uint3 _5437 = uint3(int3(_5191 + float3(0.0, 1.0, 1.0)));
            uint _5450 = (((_5437.x * 1597334677u) ^ (_5437.y * 3812015801u)) ^ (_5437.z * 2798796415u)) * 1597334677u;
            uint3 _5465 = uint3(int3(_5191 + float3(1.0)));
            uint _5478 = (((_5465.x * 1597334677u) ^ (_5465.y * 3812015801u)) ^ (_5465.z * 2798796415u)) * 1597334677u;
            float3 _5153 = (_5147 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _5504 = floor(_5153);
            float3 _5507 = _5153 - _5504;
            float3 _5515 = (_5507 * _5507) * (float3(3.0) - (_5507 * 2.0));
            uint3 _5582 = uint3(int3(_5504));
            uint _5595 = (((_5582.x * 1597334677u) ^ (_5582.y * 3812015801u)) ^ (_5582.z * 2798796415u)) * 1597334677u;
            uint3 _5610 = uint3(int3(_5504 + float3(1.0, 0.0, 0.0)));
            uint _5623 = (((_5610.x * 1597334677u) ^ (_5610.y * 3812015801u)) ^ (_5610.z * 2798796415u)) * 1597334677u;
            float _5524 = _5515.x;
            uint3 _5638 = uint3(int3(_5504 + float3(0.0, 1.0, 0.0)));
            uint _5651 = (((_5638.x * 1597334677u) ^ (_5638.y * 3812015801u)) ^ (_5638.z * 2798796415u)) * 1597334677u;
            uint3 _5666 = uint3(int3(_5504 + float3(1.0, 1.0, 0.0)));
            uint _5679 = (((_5666.x * 1597334677u) ^ (_5666.y * 3812015801u)) ^ (_5666.z * 2798796415u)) * 1597334677u;
            float _5540 = _5515.y;
            uint3 _5694 = uint3(int3(_5504 + float3(0.0, 0.0, 1.0)));
            uint _5707 = (((_5694.x * 1597334677u) ^ (_5694.y * 3812015801u)) ^ (_5694.z * 2798796415u)) * 1597334677u;
            uint3 _5722 = uint3(int3(_5504 + float3(1.0, 0.0, 1.0)));
            uint _5735 = (((_5722.x * 1597334677u) ^ (_5722.y * 3812015801u)) ^ (_5722.z * 2798796415u)) * 1597334677u;
            uint3 _5750 = uint3(int3(_5504 + float3(0.0, 1.0, 1.0)));
            uint _5763 = (((_5750.x * 1597334677u) ^ (_5750.y * 3812015801u)) ^ (_5750.z * 2798796415u)) * 1597334677u;
            uint3 _5778 = uint3(int3(_5504 + float3(1.0)));
            uint _5791 = (((_5778.x * 1597334677u) ^ (_5778.y * 3812015801u)) ^ (_5778.z * 2798796415u)) * 1597334677u;
            float _5158 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _5117);
            float _5162 = ((mix(mix(mix(float((_5282 ^ (_5282 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5310 ^ (_5310 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5211), mix(float((_5338 ^ (_5338 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5366 ^ (_5366 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5211), _5227), mix(mix(float((_5394 ^ (_5394 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5422 ^ (_5422 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5211), mix(float((_5450 ^ (_5450 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5478 ^ (_5478 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5211), _5227), _5202.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_5595 ^ (_5595 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5623 ^ (_5623 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5524), mix(float((_5651 ^ (_5651 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5679 ^ (_5679 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5524), _5540), mix(mix(float((_5707 ^ (_5707 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5735 ^ (_5735 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5524), mix(float((_5763 ^ (_5763 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5791 ^ (_5791 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5524), _5540), _5515.z) * 0.3499999940395355224609375)) - 0.5;
            _11605 = smoothstep(-_5158, _5158, (_5139 + (-24.450000762939453125)) + (_5162 * mix(0.800000011920928955078125, 2.2000000476837158203125, _5117)));
            break;
        } while(false);
        _12599 = _5108;
        _12524 = _11605;
        _11926 = mix(_11607, (in.m_3294.xyz * _5101) * mix(float3(1.0), _3302 * 2.0, float3(0.5)), float3(_11605));
    }
    else
    {
        _12599 = float2(0.0);
        _12524 = 0.0;
        _11926 = _11607;
    }
    float3 _3378 = fast::normalize(in.m_2319);
    bool _3382 = _2250._m6.w < (-0.5);
    float3 _11609;
    float4 _12406;
    if (_3382)
    {
        float4 _3392 = _3067.sample(_1900, in.m_3134);
        float3 _3402 = in.m_2324.xyz - (_3378 * dot(_3378, in.m_2324.xyz));
        float3 _11608;
        if (dot(_3402, _3402) > 9.9999999600419720025001879548654e-13)
        {
            float3 _3411 = fast::normalize(_3402);
            _11608 = fast::normalize(((_3411 * ((_3392.x * 2.0) - 1.0)) + ((cross(_3378, _3411) * ((in.m_2324.w < 0.0) ? (-1.0) : 1.0)) * ((_3392.y * 2.0) - 1.0))) + (_3378 * ((_3392.z * 2.0) - 1.0)));
        }
        else
        {
            _11608 = _3378;
        }
        _12406 = _3392;
        _11609 = _11608;
    }
    else
    {
        _12406 = float4(0.5, 0.5, 1.0, 1.0);
        _11609 = _3378;
    }
    float3 _11744;
    if (_2250._m6.y > 0.5)
    {
        float3 _3488 = in.m_2324.xyz - (_11609 * dot(_11609, in.m_2324.xyz));
        float3 _11745;
        if (dot(_3488, _3488) > 9.9999999600419720025001879548654e-13)
        {
            float3 _3496 = fast::normalize(_3488);
            float4 _3511 = _2521.sample(_1900, _4976);
            float3 _11612;
            if (_2250._m6.z > 0.5)
            {
                float2 _11611;
                if (_2250._m6.z > 1.5)
                {
                    _11611 = _3511.xw;
                }
                else
                {
                    _11611 = _3511.xy;
                }
                float2 _3532 = (_11611 * 2.0) - float2(1.0);
                _11612 = float3(_3532, sqrt(fast::clamp(1.0 - dot(_3532, _3532), 0.0, 1.0)));
            }
            else
            {
                _11612 = (_3511.xyz * 2.0) - float3(1.0);
            }
            float2 _3554 = _11612.xy * _2250._m4.z;
            _11745 = fast::normalize(((_3496 * _3554.x) + ((cross(_11609, _3496) * ((in.m_2324.w < 0.0) ? (-1.0) : 1.0)) * _3554.y)) + (_11609 * _11612.z));
        }
        else
        {
            _11745 = _11609;
        }
        _11744 = _11745;
    }
    else
    {
        _11744 = _11609;
    }
    float4 _3579 = _2521.sample(_1900, _4976);
    float4 _3588 = _2521.sample(_1900, _5009);
    float4 _3598 = _2521.sample(_1900, _5042);
    float3 _3607 = ((((_3579.xyz * in.m_3116.x) + (_3588.xyz * in.m_3116.y)) + (_3598.xyz * in.m_3116.z)) * 2.0) - float3(1.0);
    float3 _11742;
    if (dot(_3607, _3607) > 9.9999999747524270787835121154785e-07)
    {
        _11742 = fast::normalize(((in.m_2691 * _3607.x) + (in.m_2694 * _3607.y)) + (in.m_2697 * _3607.z));
    }
    else
    {
        _11742 = _11744;
    }
    bool _3632 = _2250._m5.w > 0.5;
    float _11739;
    if (_3632)
    {
        _11739 = fast::clamp(_2250._m1.z, 0.0, 1.0);
    }
    else
    {
        _11739 = 0.0;
    }
    bool _3650;
    if (_3632)
    {
        _3650 = !gl_FrontFacing;
    }
    else
    {
        _3650 = _3632;
    }
    float3 _11855;
    if (_3650 && (_11739 <= 0.0))
    {
        _11855 = -_11742;
    }
    else
    {
        _11855 = _11742;
    }
    float3 _3662 = fast::normalize(_424._m4.xyz);
    float3 _3668 = _424._m6.xyz - in.m_2752;
    float3 _3669 = fast::normalize(_3668);
    float3 _3674 = fast::normalize(_3662 + _3669);
    float3 _3680 = _3378 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _3685 = in.m_3682.x > 0.5;
    float3 _12666;
    float _12718;
    if ((_424._m5.w > 0.5) && _3685)
    {
        float _6305;
        float _11823;
        float3 _11824;
        do
        {
            int _6297 = int(_424._m21.x);
            _6305 = dot(_424._m20.xyz, in.m_2752) + _424._m20.w;
            int _11746;
            _11746 = 0;
            for (;;)
            {
                bool _6311 = _11746 < (_6297 - 1);
                bool _6319;
                if (_6311)
                {
                    _6319 = _6305 > _424._m16[_11746];
                }
                else
                {
                    _6319 = _6311;
                }
                if (_6319)
                {
                    _11746++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_6305 > _424._m16[_11746])
            {
                _11824 = float3(1.0);
                _11823 = 1.0;
                break;
            }
            float _6440;
            bool _6441;
            float _6337 = dot(_3680, _3662);
            float _6343 = sqrt(fast::max(1.0 - (_6337 * _6337), 0.0));
            float _11748;
            do
            {
                _6440 = _424._m25.z;
                _6441 = _6440 <= 0.0;
                if (_6441)
                {
                    _11748 = _424._m22.z;
                    break;
                }
                _11748 = fast::max(_424._m25.w * (length(float3(_424._m14[_11746][0].x, _424._m14[_11746][1].x, _424._m14[_11746][2].x)) / length(float3(_424._m14[0][0].x, _424._m14[0][1].x, _424._m14[0][2].x))), fast::min(_424._m25.w, 1.0));
                break;
            } while(false);
            float _11766;
            do
            {
                float4 _6498 = _424._m14[_11746] * float4(in.m_2752 + (_3680 * (_424._m18[_11746] * (1.0 + (_11748 * _6343)))), 1.0);
                float _6501 = _6498.x;
                bool _6502 = _6501 < 0.0;
                bool _6509;
                if (!_6502)
                {
                    _6509 = _6501 > 1.0;
                }
                else
                {
                    _6509 = _6502;
                }
                bool _6516;
                if (!_6509)
                {
                    _6516 = _6498.y < 0.0;
                }
                else
                {
                    _6516 = _6509;
                }
                bool _6523;
                if (!_6516)
                {
                    _6523 = _6498.y > 1.0;
                }
                else
                {
                    _6523 = _6516;
                }
                if (_6523)
                {
                    _11766 = 1.0;
                    break;
                }
                float2 _6536 = float2(float(_11746 & 1), float(_11746 >> 1)) * _424._m23.xy;
                float _6543 = fast::min(_6498.z, 1.0) - _424._m19[_11746];
                float2 _6566 = _6536 + (_6498.xy * _424._m23.xy);
                float2 _6579 = _424._m22.xy * 0.5;
                float4 _6592 = float4(_6536 + _6579, (_6536 + _424._m23.xy) - _6579);
                float _11764;
                do
                {
                    int _6609 = int(_6440);
                    if (_6609 > 0)
                    {
                        float2 _6643 = _424._m22.xy * _11748;
                        float _6645 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _424._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _6653 = 1.0 / float(_6609);
                        float _11762;
                        float _11763;
                        float2 _11765;
                        _11765 = float2(cos(_6645), sin(_6645));
                        _11763 = 0.0;
                        _11762 = 0.0;
                        for (int _11761 = 0; _11761 < _6609; )
                        {
                            float _6664 = (float(_11761) + 0.5) * _6653;
                            float _6671 = 1.0 - (0.5 * _6664);
                            float2 _6681 = fast::clamp(_6566 + ((_11765 * sqrt(_6664)) * _6643), _6592.xy, _6592.zw);
                            _11765 = float2((_11765.x * (-0.7373688220977783203125)) - (_11765.y * 0.675490319728851318359375), (_11765.x * 0.675490319728851318359375) + (_11765.y * (-0.7373688220977783203125)));
                            _11763 += _6671;
                            _11762 += (_6671 * spvDepthCast(_444).sample_compare(_444Smplr, float3(_6681, _6543).xy, _6543));
                            _11761++;
                            continue;
                        }
                        _11764 = _11762 / _11763;
                        break;
                    }
                    float _11760;
                    do
                    {
                        int _6757 = int(_424._m22.z);
                        if (_6757 <= 0)
                        {
                            _11760 = spvDepthCast(_444).sample_compare(_444Smplr, float3(fast::clamp(_6566, _6592.xy, _6592.zw), _6543).xy, _6543);
                            break;
                        }
                        float2 _6780 = (_6566 / _424._m22.xy) + float2(0.5);
                        float2 _6781 = floor(_6780);
                        float2 _6786 = _6780 - _6781;
                        float2 _6789 = _6781 - float2(0.5);
                        bool _6793 = _6757 == 1;
                        spvUnsafeArray<float2, 3> _6741;
                        spvUnsafeArray<float2, 3> _6742;
                        if (_6793)
                        {
                            float2 _6796 = _6786 * 2.0;
                            _6741[0] = float2(3.0) - _6796;
                            _6741[1] = float2(1.0) + _6796;
                            _6742[0] = ((float2(2.0) - _6786) / _6741[0]) - float2(1.0);
                            _6742[1] = (_6786 / _6741[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _6823 = _6786 * 3.0;
                            _6741[0] = float2(4.0) - _6823;
                            _6741[1] = float2(7.0);
                            _6741[2] = float2(1.0) + _6823;
                            _6742[0] = ((float2(3.0) - (_6786 * 2.0)) / _6741[0]) - float2(2.0);
                            _6742[1] = (float2(3.0) + _6786) / _6741[1];
                            _6742[2] = (_6786 / _6741[2]) + float2(2.0);
                        }
                        int _13415 = _6793 ? 2 : 3;
                        int _11750;
                        float _11753;
                        _11753 = 0.0;
                        _11750 = 0;
                        float _11759;
                        for (; _11750 < _13415; _11753 = _11759, _11750++)
                        {
                            _11759 = _11753;
                            for (int _11756 = 0; _11756 < _13415; )
                            {
                                float2 _6885 = fast::clamp(_424._m22.xy * (_6789 + float2(_6742[_11756].x, _6742[_11750].y)), _6592.xy, _6592.zw);
                                _11759 += ((_6741[_11756].x * _6741[_11750].y) * spvDepthCast(_444).sample_compare(_444Smplr, float3(_6885, _6543).xy, _6543));
                                _11756++;
                                continue;
                            }
                        }
                        _11760 = _11753 * (_6793 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _11764 = _11760;
                    break;
                } while(false);
                _11766 = _11764;
                break;
            } while(false);
            float3 _11818;
            float _11821;
            if (_6305 > _424._m17[_11746])
            {
                float _6379 = (_6305 - _424._m17[_11746]) / (_424._m16[_11746] - _424._m17[_11746]);
                int _6381 = _11746 + 1;
                float3 _11819;
                float _11822;
                if (_6381 < _6297)
                {
                    float _11777;
                    do
                    {
                        if (_6441)
                        {
                            _11777 = _424._m22.z;
                            break;
                        }
                        _11777 = fast::max(_424._m25.w * (length(float3(_424._m14[_6381][0].x, _424._m14[_6381][1].x, _424._m14[_6381][2].x)) / length(float3(_424._m14[0][0].x, _424._m14[0][1].x, _424._m14[0][2].x))), fast::min(_424._m25.w, 1.0));
                        break;
                    } while(false);
                    float _11796;
                    do
                    {
                        float4 _6984 = _424._m14[_6381] * float4(in.m_2752 + (_3680 * (_424._m18[_6381] * (1.0 + (_11777 * _6343)))), 1.0);
                        float _6987 = _6984.x;
                        bool _6988 = _6987 < 0.0;
                        bool _6995;
                        if (!_6988)
                        {
                            _6995 = _6987 > 1.0;
                        }
                        else
                        {
                            _6995 = _6988;
                        }
                        bool _7002;
                        if (!_6995)
                        {
                            _7002 = _6984.y < 0.0;
                        }
                        else
                        {
                            _7002 = _6995;
                        }
                        bool _7009;
                        if (!_7002)
                        {
                            _7009 = _6984.y > 1.0;
                        }
                        else
                        {
                            _7009 = _7002;
                        }
                        if (_7009)
                        {
                            _11796 = 1.0;
                            break;
                        }
                        float2 _7022 = float2(float(_6381 & 1), float(_6381 >> 1)) * _424._m23.xy;
                        float _7029 = fast::min(_6984.z, 1.0) - _424._m19[_6381];
                        float2 _7052 = _7022 + (_6984.xy * _424._m23.xy);
                        float2 _7065 = _424._m22.xy * 0.5;
                        float4 _7078 = float4(_7022 + _7065, (_7022 + _424._m23.xy) - _7065);
                        float _11794;
                        do
                        {
                            int _7095 = int(_6440);
                            if (_7095 > 0)
                            {
                                float2 _7129 = _424._m22.xy * _11777;
                                float _7131 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _424._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _7139 = 1.0 / float(_7095);
                                float _11792;
                                float _11793;
                                float2 _11795;
                                _11795 = float2(cos(_7131), sin(_7131));
                                _11793 = 0.0;
                                _11792 = 0.0;
                                for (int _11791 = 0; _11791 < _7095; )
                                {
                                    float _7150 = (float(_11791) + 0.5) * _7139;
                                    float _7157 = 1.0 - (0.5 * _7150);
                                    float2 _7167 = fast::clamp(_7052 + ((_11795 * sqrt(_7150)) * _7129), _7078.xy, _7078.zw);
                                    _11795 = float2((_11795.x * (-0.7373688220977783203125)) - (_11795.y * 0.675490319728851318359375), (_11795.x * 0.675490319728851318359375) + (_11795.y * (-0.7373688220977783203125)));
                                    _11793 += _7157;
                                    _11792 += (_7157 * spvDepthCast(_444).sample_compare(_444Smplr, float3(_7167, _7029).xy, _7029));
                                    _11791++;
                                    continue;
                                }
                                _11794 = _11792 / _11793;
                                break;
                            }
                            float _11790;
                            do
                            {
                                int _7243 = int(_424._m22.z);
                                if (_7243 <= 0)
                                {
                                    _11790 = spvDepthCast(_444).sample_compare(_444Smplr, float3(fast::clamp(_7052, _7078.xy, _7078.zw), _7029).xy, _7029);
                                    break;
                                }
                                float2 _7266 = (_7052 / _424._m22.xy) + float2(0.5);
                                float2 _7267 = floor(_7266);
                                float2 _7272 = _7266 - _7267;
                                float2 _7275 = _7267 - float2(0.5);
                                bool _7279 = _7243 == 1;
                                spvUnsafeArray<float2, 3> _7227;
                                spvUnsafeArray<float2, 3> _7228;
                                if (_7279)
                                {
                                    float2 _7282 = _7272 * 2.0;
                                    _7227[0] = float2(3.0) - _7282;
                                    _7227[1] = float2(1.0) + _7282;
                                    _7228[0] = ((float2(2.0) - _7272) / _7227[0]) - float2(1.0);
                                    _7228[1] = (_7272 / _7227[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _7309 = _7272 * 3.0;
                                    _7227[0] = float2(4.0) - _7309;
                                    _7227[1] = float2(7.0);
                                    _7227[2] = float2(1.0) + _7309;
                                    _7228[0] = ((float2(3.0) - (_7272 * 2.0)) / _7227[0]) - float2(2.0);
                                    _7228[1] = (float2(3.0) + _7272) / _7227[1];
                                    _7228[2] = (_7272 / _7227[2]) + float2(2.0);
                                }
                                int _13417 = _7279 ? 2 : 3;
                                int _11780;
                                float _11783;
                                _11783 = 0.0;
                                _11780 = 0;
                                float _11789;
                                for (; _11780 < _13417; _11783 = _11789, _11780++)
                                {
                                    _11789 = _11783;
                                    for (int _11786 = 0; _11786 < _13417; )
                                    {
                                        float2 _7371 = fast::clamp(_424._m22.xy * (_7275 + float2(_7228[_11786].x, _7228[_11780].y)), _7078.xy, _7078.zw);
                                        _11789 += ((_7227[_11786].x * _7227[_11780].y) * spvDepthCast(_444).sample_compare(_444Smplr, float3(_7371, _7029).xy, _7029));
                                        _11786++;
                                        continue;
                                    }
                                }
                                _11790 = _11783 * (_7279 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _11794 = _11790;
                            break;
                        } while(false);
                        _11796 = _11794;
                        break;
                    } while(false);
                    _11822 = mix(_11766, _11796, _6379);
                    _11819 = mix(_1024[_11746], _1024[_6381], float3(_6379));
                }
                else
                {
                    _11822 = mix(_11766, 1.0, _6379);
                    _11819 = _1024[_11746];
                }
                _11821 = _11822;
                _11818 = _11819;
            }
            else
            {
                _11821 = _11766;
                _11818 = _1024[_11746];
            }
            _11824 = select(float3(1.0), _11818, bool3(_424._m22.w > 0.5));
            _11823 = _11821;
            break;
        } while(false);
        float _12719;
        if (_11823 > 0.0)
        {
            float _11904;
            do
            {
                float _7432 = smoothstep(0.0, 0.0500000007450580596923828125, dot(_11855, _3662));
                if ((_424._m21.y < 0.5) || (_7432 <= 0.0))
                {
                    _11904 = 1.0;
                    break;
                }
                int _7443 = int(_424._m24.w);
                int2 _7446 = int2(gl_FragCoord.xy);
                float2 _7453 = float2(_7446) / float2(float(1 << _7443));
                int2 _7457 = _7446 >> int2(_7443);
                int _7460 = int(_424._m21.y);
                float _7471 = (0.004999999888241291046142578125 * _6305) + 0.001000000047497451305389404296875;
                float _7473 = 0.100000001490116119384765625 * _6305;
                float _11882;
                float _11883;
                float _11884;
                _11884 = 0.0;
                _11883 = 255.0;
                _11882 = 0.0;
                float _11890;
                float _11895;
                float _11899;
                float _13333;
                int _11881 = -1;
                float _11891 = _7473;
                for (; _11881 <= 1; _11884 = _11895, _11883 = _13333, _11882 = _11899, _11881++, _11891 = _11890)
                {
                    _11899 = _11882;
                    _11895 = _11884;
                    _11890 = _11891;
                    _13333 = _11883;
                    float _13334;
                    float _13342;
                    float _13344;
                    float _13345;
                    for (int _11886 = -1; _11886 <= 1; _11899 = _13345, _11895 = _13344, _11890 = _13342, _11886++, _13333 = _13334)
                    {
                        int2 _7488 = _7457 + int2(_11886, _11881);
                        int _7490 = _7488.x;
                        bool _7491 = _7490 < 0;
                        bool _7498;
                        if (!_7491)
                        {
                            _7498 = _7488.y < 0;
                        }
                        else
                        {
                            _7498 = _7491;
                        }
                        bool _7506;
                        if (!_7498)
                        {
                            _7506 = _7490 >= _7460;
                        }
                        else
                        {
                            _7506 = _7498;
                        }
                        if (_7506)
                        {
                            _13345 = _11899;
                            _13344 = _11895;
                            _13342 = _11890;
                            _13334 = _13333;
                            continue;
                        }
                        float2 _7515 = fast::max(float2(1.5) - abs(_7453 - float2(_7488)), float2(0.0));
                        float _7520 = _7515.x * _7515.y;
                        int _7527 = (_7488.y * _7460) + _7490;
                        float _7535 = abs(as_type<float>(_1543._m0[_7527] & 4294967040u) - _6305);
                        bool _7538 = _7535 < _11890;
                        float _13337;
                        if (_7538)
                        {
                            _13337 = float(_1543._m0[_7527] & 255u);
                        }
                        else
                        {
                            _13337 = _13333;
                        }
                        float _13421 = _7538 ? _7535 : _11890;
                        if ((_7520 <= 0.0) || (_7535 > _7471))
                        {
                            _13345 = _11899;
                            _13344 = _11895;
                            _13342 = _13421;
                            _13334 = _13337;
                            continue;
                        }
                        _13345 = _11899 + _7520;
                        _13344 = _11895 + (_7520 * float(_1543._m0[_7527] & 255u));
                        _13342 = _13421;
                        _13334 = _13337;
                    }
                }
                float _11885;
                if (_11882 > 0.0)
                {
                    _11885 = _11884 / (255.0 * _11882);
                }
                else
                {
                    _11885 = _11883 * 0.0039215688593685626983642578125;
                }
                _11904 = mix(1.0, _11885, _7432);
                break;
            } while(false);
            _12719 = _11823 * _11904;
        }
        else
        {
            _12719 = _11823;
        }
        _12718 = _12719;
        _12666 = _11926 * _11824;
    }
    else
    {
        _12718 = 1.0;
        _12666 = _11926;
    }
    float3 _3724 = _424._m5.xyz * _424._m4.w;
    bool _3728 = _2250._m6.w > 0.5;
    float _12352;
    if (_3728)
    {
        _12352 = 1.0;
    }
    else
    {
        _12352 = 1.0 + (_2250._m4.w * (_3067.sample(_1900, _4976).x - 1.0));
    }
    float _12460;
    if (_3382)
    {
        _12460 = (1.0 + (_2250._m4.w * (_3761.sample(_1900, _4976).x - 1.0))) * _12406.w;
    }
    else
    {
        _12460 = _12352;
    }
    float _3780 = abs(in.m_2324.w);
    float _12821;
    if (_3780 > 0.0)
    {
        _12821 = _12460 * fast::min(_3780, 1.0);
    }
    else
    {
        _12821 = _12460;
    }
    float3 _13009;
    if (!_3632)
    {
        float _3796 = dot(_11855, _3662);
        float3 _13001;
        if (_424._m29.x > 0.5)
        {
            float _7767 = (_424._m29.z * _11855.x) - (_424._m29.w * _11855.z);
            float _7780 = (_424._m29.w * _11855.x) + (_424._m29.z * _11855.z);
            float _7798 = 1.09254801273345947265625 * _7767;
            spvUnsafeArray<float, 9> _11203 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _11855.y, 0.48860299587249755859375 * _7780, 0.48860299587249755859375 * _7767, _7798 * _11855.y, (1.09254801273345947265625 * _11855.y) * _7780, 0.3153919875621795654296875 * (((3.0 * _7780) * _7780) - 1.0), _7798 * _7780, 0.546274006366729736328125 * ((_7767 * _7767) - (_11855.y * _11855.y)) });
            spvUnsafeArray<float, 9> _7712 = _11203;
            float3 _13000;
            _13000 = float3(0.0);
            for (int _12999 = 0; _12999 < 9; )
            {
                _13000 += (_1898.read(uint2((int2(496, 256) + int2(_12999, 0))), 0).xyz * _7712[_12999]);
                _12999++;
                continue;
            }
            _13001 = fast::max(_13000, float3(0.0)) * _424._m29.y;
        }
        else
        {
            _13001 = mix(_424._m9.xyz, _424._m8.xyz, float3((_11855.y * 0.5) + 0.5)) * _424._m8.w;
        }
        float3 _3846 = (_12666 * ((_13001 * _12821) + ((_3724 * fast::max(_3796, 0.0)) * _12718))) + ((_3724 * ((powr(fast::max(dot(_11855, _3674), 0.0), _2250._m1.w) * _2250._m1.z) * step(0.0, _3796))) * _12718);
        float3 _13010;
        if (_424._m13.w > 0.5)
        {
            float2 _7883 = fast::clamp(floor(gl_FragCoord.xy * _424._m12.xy), float2(0.0), _424._m13.xy - float2(1.0));
            uint _7911 = uint((((fast::clamp(floor((log2(fast::max(dot(_424._m11.xyz, in.m_2752) + _424._m11.w, 9.9999999747524270787835121154785e-07)) * _424._m12.z) + _424._m12.w), 0.0, _424._m13.z - 1.0) * _424._m13.y) + _7883.y) * _424._m13.x) + _7883.x);
            uint _7913 = _7911 >> uint(2);
            uint _7915 = _7911 & 3u;
            uint _7919 = _2882._m0[_7913][_7915] & 65535u;
            uint _7921 = _2882._m0[_7913][_7915] >> uint(16);
            float3 _13011;
            _13011 = _3846;
            float3 _3927;
            spvUnsafeArray<float2, 3> _8485;
            spvUnsafeArray<float2, 3> _8486;
            spvUnsafeArray<float2, 3> _8848;
            spvUnsafeArray<float2, 3> _8849;
            for (uint _13008 = _7919; _13008 < (_7919 + _7921); _13011 = _3927, _13008++)
            {
                uint _7927 = _13008 / 3u;
                uint _7940 = (_2903._m0[_7927 >> uint(2)][_7927 & 3u] >> ((_13008 - (_7927 * 3u)) * 10u)) & 1023u;
                float3 _7957 = _2745._m0[_7940].xyz - in.m_2752;
                float _7960 = dot(_7957, _7957);
                float _7964 = _7960 * _2745._m0[_7940].w;
                float _7969 = fast::clamp(1.0 - (_7964 * _7964), 0.0, 1.0);
                float3 _7974 = _7957 * rsqrt(fast::max(_7960, 9.9999999392252902907785028219223e-09));
                float _7992 = fast::clamp((dot(-_7974, _2788._m0[_7940].xyz) * _2780._m0[_7940].w) + _2788._m0[_7940].w, 0.0, 1.0);
                float3 _8005 = _2780._m0[_7940].xyz * ((((_7969 * _7969) * _7992) * _7992) / fast::max(_7960, 9.9999997473787516355514526367188e-05));
                float3 _13288;
                if (_3685)
                {
                    float _13222;
                    do
                    {
                        uint _8043 = uint(_424._m21.z);
                        if (_7940 < _8043)
                        {
                            float _8065 = _424._m26[_7940].z * fast::max((_424._m15[_7940] * float4(in.m_2752, 1.0)).w, 0.0);
                            float4 _8089 = _424._m15[_7940] * float4((in.m_2752 + (_3680 * (_8065 * _424._m25.x))) + (_7974 * (_8065 * _424._m25.y)), 1.0);
                            float _8091 = _8089.w;
                            if (_8091 <= 0.0)
                            {
                                _13222 = 1.0;
                                break;
                            }
                            float3 _8100 = _8089.xyz / float3(_8091);
                            float _8102 = _8100.x;
                            bool _8103 = _8102 < 0.0;
                            bool _8110;
                            if (!_8103)
                            {
                                _8110 = _8102 > 1.0;
                            }
                            else
                            {
                                _8110 = _8103;
                            }
                            bool _8117;
                            if (!_8110)
                            {
                                _8117 = _8100.y < 0.0;
                            }
                            else
                            {
                                _8117 = _8110;
                            }
                            bool _8124;
                            if (!_8117)
                            {
                                _8124 = _8100.y > 1.0;
                            }
                            else
                            {
                                _8124 = _8117;
                            }
                            bool _8131;
                            if (!_8124)
                            {
                                _8131 = _8100.z > 1.0;
                            }
                            else
                            {
                                _8131 = _8124;
                            }
                            if (_8131)
                            {
                                _13222 = 1.0;
                                break;
                            }
                            float _8137 = _8100.z;
                            float2 _8310 = _424._m26[_7940].xy + (_8100.xy * _424._m23.zw);
                            float2 _8323 = _424._m22.xy * 0.5;
                            float4 _8336 = float4(_424._m26[_7940].xy + _8323, (_424._m26[_7940].xy + _424._m23.zw) - _8323);
                            float _13220;
                            do
                            {
                                int _8353 = int(_424._m25.z);
                                if (_8353 > 0)
                                {
                                    float2 _8387 = _424._m22.xy * _424._m25.w;
                                    float _8389 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _424._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _8397 = 1.0 / float(_8353);
                                    float _13218;
                                    float _13219;
                                    float2 _13221;
                                    _13221 = float2(cos(_8389), sin(_8389));
                                    _13219 = 0.0;
                                    _13218 = 0.0;
                                    for (int _13217 = 0; _13217 < _8353; )
                                    {
                                        float _8408 = (float(_13217) + 0.5) * _8397;
                                        float2 _8412 = _13221 * sqrt(_8408);
                                        float _8415 = 1.0 - (0.5 * _8408);
                                        _13221 = float2((_13221.x * (-0.7373688220977783203125)) - (_13221.y * 0.675490319728851318359375), (_13221.x * 0.675490319728851318359375) + (_13221.y * (-0.7373688220977783203125)));
                                        _13219 += _8415;
                                        _13218 += (_8415 * spvDepthCast(_444).sample_compare(_444Smplr, float3(fast::clamp(_8310 + (_8412 * _8387), _8336.xy, _8336.zw), _8137).xy, _8137));
                                        _13217++;
                                        continue;
                                    }
                                    _13220 = _13218 / _13219;
                                    break;
                                }
                                float _13216;
                                do
                                {
                                    int _8501 = int(_424._m22.z);
                                    if (_8501 <= 0)
                                    {
                                        float2 _8511 = fast::clamp(_8310, _8336.xy, _8336.zw);
                                        _13216 = spvDepthCast(_444).sample_compare(_444Smplr, float3(_8511, _8137).xy, _8137);
                                        break;
                                    }
                                    float2 _8524 = (_8310 / _424._m22.xy) + float2(0.5);
                                    float2 _8525 = floor(_8524);
                                    float2 _8530 = _8524 - _8525;
                                    float2 _8533 = _8525 - float2(0.5);
                                    bool _8537 = _8501 == 1;
                                    if (_8537)
                                    {
                                        float2 _8540 = _8530 * 2.0;
                                        _8485[0] = float2(3.0) - _8540;
                                        _8485[1] = float2(1.0) + _8540;
                                        _8486[0] = ((float2(2.0) - _8530) / _8485[0]) - float2(1.0);
                                        _8486[1] = (_8530 / _8485[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _8567 = _8530 * 3.0;
                                        _8485[0] = float2(4.0) - _8567;
                                        _8485[1] = float2(7.0);
                                        _8485[2] = float2(1.0) + _8567;
                                        _8486[0] = ((float2(3.0) - (_8530 * 2.0)) / _8485[0]) - float2(2.0);
                                        _8486[1] = (float2(3.0) + _8530) / _8485[1];
                                        _8486[2] = (_8530 / _8485[2]) + float2(2.0);
                                    }
                                    int _13430 = _8537 ? 2 : 3;
                                    int _13206;
                                    float _13209;
                                    _13209 = 0.0;
                                    _13206 = 0;
                                    float _13215;
                                    for (; _13206 < _13430; _13209 = _13215, _13206++)
                                    {
                                        _13215 = _13209;
                                        for (int _13212 = 0; _13212 < _13430; )
                                        {
                                            _13215 += ((_8485[_13212].x * _8485[_13206].y) * spvDepthCast(_444).sample_compare(_444Smplr, float3(fast::clamp(_424._m22.xy * (_8533 + float2(_8486[_13212].x, _8486[_13206].y)), _8336.xy, _8336.zw), _8137).xy, _8137));
                                            _13212++;
                                            continue;
                                        }
                                    }
                                    _13216 = _13209 * (_8537 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _13220 = _13216;
                                break;
                            } while(false);
                            _13222 = _13220;
                            break;
                        }
                        uint _8149 = _7940 - _8043;
                        if (_8149 >= uint(_424._m21.w))
                        {
                            _13222 = 1.0;
                            break;
                        }
                        float _8170 = _424._m27[_8149].w * length(in.m_2752 - _424._m27[_8149].xyz);
                        float3 _8188 = ((in.m_2752 + (_3680 * (_8170 * _424._m25.x))) + (_7974 * (_8170 * _424._m25.y))) - _424._m27[_8149].xyz;
                        float3 _8190 = abs(_8188);
                        float _8192 = _8190.x;
                        float _8194 = _8190.y;
                        bool _8195 = _8192 >= _8194;
                        bool _8203;
                        if (_8195)
                        {
                            _8203 = _8192 >= _8190.z;
                        }
                        else
                        {
                            _8203 = _8195;
                        }
                        float _13186;
                        int _13188;
                        if (_8203)
                        {
                            _13188 = (_8188.x > 0.0) ? 0 : 1;
                            _13186 = _8192;
                        }
                        else
                        {
                            float _8215 = _8190.z;
                            bool _8216 = _8194 >= _8215;
                            int _13189;
                            if (_8216)
                            {
                                _13189 = (_8188.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _13189 = (_8188.z > 0.0) ? 4 : 5;
                            }
                            _13188 = _13189;
                            _13186 = _8216 ? _8194 : _8215;
                        }
                        if (_13186 <= 0.0)
                        {
                            _13222 = 1.0;
                            break;
                        }
                        float2 _8253 = float2(dot(_8188, _1340[_13188]), dot(_8188, _1348[_13188])) / float2(_13186 * _424._m24.z);
                        float _8260 = _424._m28[_8149].z + (_424._m28[_8149].w / _13186);
                        if (_8260 > 1.0)
                        {
                            _13222 = 1.0;
                            break;
                        }
                        float2 _8278 = _424._m28[_8149].xy + (float2(float(spvSMod(_13188, 3)), float(_13188 / 3)) * _424._m24.xy);
                        float2 _8673 = _8278 + (float2(0.5 + (0.5 * _8253.x), 0.5 - (0.5 * _8253.y)) * _424._m24.xy);
                        float2 _8686 = _424._m22.xy * 0.5;
                        float4 _8699 = float4(_8278 + _8686, (_8278 + _424._m24.xy) - _8686);
                        float _13204;
                        do
                        {
                            int _8716 = int(_424._m25.z);
                            if (_8716 > 0)
                            {
                                float2 _8750 = _424._m22.xy * _424._m25.w;
                                float _8752 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _424._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _8760 = 1.0 / float(_8716);
                                float _13202;
                                float _13203;
                                float2 _13205;
                                _13205 = float2(cos(_8752), sin(_8752));
                                _13203 = 0.0;
                                _13202 = 0.0;
                                for (int _13201 = 0; _13201 < _8716; )
                                {
                                    float _8771 = (float(_13201) + 0.5) * _8760;
                                    float2 _8775 = _13205 * sqrt(_8771);
                                    float _8778 = 1.0 - (0.5 * _8771);
                                    _13205 = float2((_13205.x * (-0.7373688220977783203125)) - (_13205.y * 0.675490319728851318359375), (_13205.x * 0.675490319728851318359375) + (_13205.y * (-0.7373688220977783203125)));
                                    _13203 += _8778;
                                    _13202 += (_8778 * spvDepthCast(_444).sample_compare(_444Smplr, float3(fast::clamp(_8673 + (_8775 * _8750), _8699.xy, _8699.zw), _8260).xy, _8260));
                                    _13201++;
                                    continue;
                                }
                                _13204 = _13202 / _13203;
                                break;
                            }
                            float _13200;
                            do
                            {
                                int _8864 = int(_424._m22.z);
                                if (_8864 <= 0)
                                {
                                    _13200 = spvDepthCast(_444).sample_compare(_444Smplr, float3(fast::clamp(_8673, _8699.xy, _8699.zw), _8260).xy, _8260);
                                    break;
                                }
                                float2 _8887 = (_8673 / _424._m22.xy) + float2(0.5);
                                float2 _8888 = floor(_8887);
                                float2 _8893 = _8887 - _8888;
                                float2 _8896 = _8888 - float2(0.5);
                                bool _8900 = _8864 == 1;
                                if (_8900)
                                {
                                    float2 _8903 = _8893 * 2.0;
                                    _8848[0] = float2(3.0) - _8903;
                                    _8848[1] = float2(1.0) + _8903;
                                    _8849[0] = ((float2(2.0) - _8893) / _8848[0]) - float2(1.0);
                                    _8849[1] = (_8893 / _8848[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _8930 = _8893 * 3.0;
                                    _8848[0] = float2(4.0) - _8930;
                                    _8848[1] = float2(7.0);
                                    _8848[2] = float2(1.0) + _8930;
                                    _8849[0] = ((float2(3.0) - (_8893 * 2.0)) / _8848[0]) - float2(2.0);
                                    _8849[1] = (float2(3.0) + _8893) / _8848[1];
                                    _8849[2] = (_8893 / _8848[2]) + float2(2.0);
                                }
                                int _13433 = _8900 ? 2 : 3;
                                int _13190;
                                float _13193;
                                _13193 = 0.0;
                                _13190 = 0;
                                float _13199;
                                for (; _13190 < _13433; _13193 = _13199, _13190++)
                                {
                                    _13199 = _13193;
                                    for (int _13196 = 0; _13196 < _13433; )
                                    {
                                        _13199 += ((_8848[_13196].x * _8848[_13190].y) * spvDepthCast(_444).sample_compare(_444Smplr, float3(fast::clamp(_424._m22.xy * (_8896 + float2(_8849[_13196].x, _8849[_13190].y)), _8699.xy, _8699.zw), _8260).xy, _8260));
                                        _13196++;
                                        continue;
                                    }
                                }
                                _13200 = _13193 * (_8900 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _13204 = _13200;
                            break;
                        } while(false);
                        _13222 = _13204;
                        break;
                    } while(false);
                    _13288 = _8005 * _13222;
                }
                else
                {
                    _13288 = _8005;
                }
                float _3898 = dot(_11855, _7974);
                _3927 = _13011 + (((_12666 * fast::max(_3898, 0.0)) * _13288) + (_13288 * ((powr(fast::max(dot(_11855, fast::normalize(_7974 + _3669)), 0.0), _2250._m1.w) * _2250._m1.z) * step(0.0, _3898))));
            }
            _13010 = _13011;
        }
        else
        {
            _13010 = _3846;
        }
        _13009 = _13010;
    }
    else
    {
        float4 _3942 = _3761.sample(_1900, _4976);
        float _3950 = fast::clamp(_2250._m4.x * _3942.z, 0.0, 1.0);
        float _3958 = fast::clamp(_2250._m4.y * _3942.y, 0.04500000178813934326171875, 1.0);
        float _12657;
        float _12675;
        if (_12524 > 0.0)
        {
            _12675 = mix(_3950, _12599.y, _12524);
            _12657 = mix(_3958, fast::max(_12599.x, 0.04500000178813934326171875), _12524);
        }
        else
        {
            _12675 = _3950;
            _12657 = _3958;
        }
        float _3977 = _12657 * _12657;
        float3 _3982 = _12666 * (1.0 - _12675);
        float3 _3988 = mix(float3(0.039999999105930328369140625), _12666, float3(_12675));
        bool _3992 = _11739 > 0.0;
        float3 _12702;
        if (_3992)
        {
            float3 _3997 = dfdx(in.m_2752);
            float3 _3999 = dfdy(in.m_2752);
            float3 _4000 = cross(_3997, _3999);
            float3 _12703;
            if (dot(_4000, _4000) > 9.9999996826552253889678874634872e-21)
            {
                _12703 = fast::normalize((fast::normalize(_4000) * ((dot(_4000, _3669) < 0.0) ? (-1.0) : 1.0)) + (_11855 - _3378));
            }
            else
            {
                _12703 = _11855;
            }
            _12702 = _12703;
        }
        else
        {
            _12702 = _11855;
        }
        float _4026 = fast::max(dot(_12702, _3669), 9.9999997473787516355514526367188e-05);
        float _4035 = dot(_12702, _3662);
        float _4036 = fast::clamp(_4035, 0.0, 1.0);
        float _4041 = fast::clamp(dot(_12702, _3674), 0.0, 1.0);
        float _4046 = fast::clamp(dot(_3669, _3674), 0.0, 1.0);
        float _12706;
        float _12707;
        if (_3992)
        {
            _12707 = fast::max(_4026, 0.5);
            _12706 = fast::max(_4046, 0.5);
        }
        else
        {
            _12707 = _4026;
            _12706 = _4046;
        }
        float3 _9093 = float3(1.0) - _3988;
        float3 _9096 = _3988 + (_9093 * powr(1.0 - _12706, 5.0));
        float _9103 = _3977 * _3977;
        float _9108 = _9103 - 1.0;
        float _9110 = ((_4041 * _4041) * _9108) + 1.0;
        float _9130 = 1.0 - _9103;
        float _9134 = sqrt(((_12707 * _12707) * _9130) + _9103);
        float3 _4092 = (((((float3(1.0) - _9096) * _3982) * fast::clamp(dot(_11855, _3662), 0.0, 1.0)) + (((_9096 * ((_9103 / ((3.1415927410125732421875 * _9110) * _9110)) * (0.5 / fast::max((_4036 * _9134) + (_12707 * sqrt(((_4036 * _4036) * _9130) + _9103)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _4036)) * _3724) * _12718;
        float3 _12835;
        if (_3992)
        {
            _12835 = _4092 + (((((_3982 * _3724) * _12718) * _11739) * fast::clamp(-_4035, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_3669, _3662), 0.0, 1.0), 3.0))));
        }
        else
        {
            _12835 = _4092;
        }
        float3 _12757;
        float2 _12781;
        float3 _12793;
        if (_424._m29.x > 0.5)
        {
            float4 _9167 = _2004.sample(_2006, (((float2(_12707, _12657) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _9226 = (_424._m29.z * _11855.x) - (_424._m29.w * _11855.z);
            float _9239 = (_424._m29.w * _11855.x) + (_424._m29.z * _11855.z);
            float _9257 = 1.09254801273345947265625 * _9226;
            spvUnsafeArray<float, 9> _11184 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _11855.y, 0.48860299587249755859375 * _9239, 0.48860299587249755859375 * _9226, _9257 * _11855.y, (1.09254801273345947265625 * _11855.y) * _9239, 0.3153919875621795654296875 * (((3.0 * _9239) * _9239) - 1.0), _9257 * _9239, 0.546274006366729736328125 * ((_9226 * _9226) - (_11855.y * _11855.y)) });
            spvUnsafeArray<float, 9> _9171 = _11184;
            float3 _12739;
            _12739 = float3(0.0);
            for (int _12738 = 0; _12738 < 9; )
            {
                _12739 += (_1898.read(uint2((int2(496, 256) + int2(_12738, 0))), 0).xyz * _9171[_12738]);
                _12738++;
                continue;
            }
            float3 _4144 = reflect(-_3669, _12702);
            float _9352 = _4144.x;
            float _9357 = _4144.z;
            float2 _9389 = float2((precise::atan2((_424._m29.z * _9352) - (_424._m29.w * _9357), -((_424._m29.w * _9352) + (_424._m29.z * _9357))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_4144.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _9321 = _12657 * 5.0;
            int _9324 = min(int(_9321), 4);
            float2 _9410 = (_9389 * float2(_1960[_9324].zw)) - float2(0.5);
            float2 _9412 = floor(_9410);
            float2 _9415 = _9410 - _9412;
            int _9418 = int(_9412.x);
            int _9421 = int(_9412.y);
            int _12742;
            if (_9418 < 0)
            {
                _12742 = _9418 + _1960[_9324].z;
            }
            else
            {
                _12742 = _9418;
            }
            int _12743;
            if (_12742 >= _1960[_9324].z)
            {
                _12743 = _12742 - _1960[_9324].z;
            }
            else
            {
                _12743 = _12742;
            }
            int _9441 = _12743 + 1;
            int _13422 = (_9441 == _1960[_9324].z) ? 0 : _9441;
            int _9456 = min((_9421 + 1), (_1960[_9324].w - 1));
            int _9458 = max(_9421, 0);
            float3 _9511 = float3(_9415.x);
            int _9331 = _9324 + 1;
            float2 _9543 = (_9389 * float2(_1960[_9331].zw)) - float2(0.5);
            float2 _9545 = floor(_9543);
            float2 _9548 = _9543 - _9545;
            int _9551 = int(_9545.x);
            int _9554 = int(_9545.y);
            int _12749;
            if (_9551 < 0)
            {
                _12749 = _9551 + _1960[_9331].z;
            }
            else
            {
                _12749 = _9551;
            }
            int _12750;
            if (_12749 >= _1960[_9331].z)
            {
                _12750 = _12749 - _1960[_9331].z;
            }
            else
            {
                _12750 = _12749;
            }
            int _9574 = _12750 + 1;
            int _13423 = (_9574 == _1960[_9331].z) ? 0 : _9574;
            int _9589 = min((_9554 + 1), (_1960[_9331].w - 1));
            int _9591 = max(_9554, 0);
            float3 _9644 = float3(_9548.x);
            float3 _9346 = mix(mix(mix(_1898.read(uint2((_1960[_9324].xy + int2(_12743, _9458))), 0).xyz, _1898.read(uint2((_1960[_9324].xy + int2(_13422, _9458))), 0).xyz, _9511), mix(_1898.read(uint2((_1960[_9324].xy + int2(_12743, _9456))), 0).xyz, _1898.read(uint2((_1960[_9324].xy + int2(_13422, _9456))), 0).xyz, _9511), float3(_9415.y)), mix(mix(_1898.read(uint2((_1960[_9331].xy + int2(_12750, _9591))), 0).xyz, _1898.read(uint2((_1960[_9331].xy + int2(_13423, _9591))), 0).xyz, _9644), mix(_1898.read(uint2((_1960[_9331].xy + int2(_12750, _9589))), 0).xyz, _1898.read(uint2((_1960[_9331].xy + int2(_13423, _9589))), 0).xyz, _9644), float3(_9548.y)), float3(_9321 - float(_9324))) * _424._m29.y;
            _12793 = fast::max(_12739, float3(0.0)) * _424._m29.y;
            _12781 = _9167.xy;
            _12757 = _9346;
        }
        else
        {
            float4 _9662 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _12657) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _9664 = _9662.x;
            float3 _9699 = mix(_424._m9.xyz, _424._m8.xyz, float3((_11855.y * 0.5) + 0.5)) * _424._m8.w;
            _12793 = _9699;
            _12781 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_9664 * _9664, exp2((-9.27999973297119140625) * _12707)) * _9664) + _9662.y)) + _9662.zw;
            _12757 = mix(mix(_424._m9.xyz, _424._m8.xyz, float3((reflect(-_3669, _12702).y * 0.5) + 0.5)) * _424._m8.w, _9699, float3(_12657));
        }
        bool _4176;
        if (_3728)
        {
            _4176 = _424._m33.z > 0.5;
        }
        else
        {
            _4176 = _3728;
        }
        float3 _12802;
        if (_4176)
        {
            float3 _12778;
            do
            {
                float _9778 = ((_424._m32.x * (1.0 - smoothstep(_424._m33.x * 0.5, _424._m33.x, abs(dot(_424._m31.xyz, in.m_2752) - _424._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_3680, _424._m31.xyz))) * (1.0 - smoothstep(_424._m32.y * 0.5, _424._m32.y, _12657));
                if (_9778 <= 0.0)
                {
                    _12778 = _12757;
                    break;
                }
                float4 _9803 = _424._m30 * float4(in.m_2752 + ((_11855 - (_424._m31.xyz * dot(_11855, _424._m31.xyz))) * _424._m32.w), 1.0);
                float2 _9816 = ((float2(_9803.x, -_9803.y) / float2(_9803.w)) * 0.5) + float2(0.5);
                float _9820 = _424._m32.z * _12657;
                float3 _12776;
                float _12777;
                _12777 = 0.0;
                _12776 = float3(0.0);
                for (int _12775 = 0; _12775 < 12; )
                {
                    float _9827 = float(_12775);
                    float _9835 = _9827 * 2.3999631404876708984375;
                    float2 _9847 = _9816 + (float2(cos(_9835) * _424._m33.y, sin(_9835)) * (sqrt((_9827 + 0.5) * 0.083333335816860198974609375) * _9820));
                    float2 _9852 = fast::min(_9847, float2(1.0) - _9847);
                    float _9858 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_9852.x, _9852.y));
                    float4 _9866 = _3067.sample(_1900, fast::clamp(_9847, float2(0.0), float2(1.0)), level(0.0));
                    float3 _9868 = _9866.xyz;
                    _12777 += (_9866.w * _9858);
                    _12776 += ((_9868 / (float3(1.0) - fast::min(_9868, float3(0.99500000476837158203125)))) * _9858);
                    _12775++;
                    continue;
                }
                _12778 = mix(_12757, (_12776 * float3(0.083333335816860198974609375)) + (_12757 * (1.0 - (_12777 * 0.083333335816860198974609375))), float3(_9778));
                break;
            } while(false);
            _12802 = _12778;
        }
        else
        {
            _12802 = _12757;
        }
        float3 _4196 = (_3988 * _12781.x) + float3(_12781.y);
        float3 _4212 = _12835 + (((((float3(1.0) - _4196) * _3982) * _12793) + (_4196 * _12802)) * _12821);
        float3 _13012;
        if (_424._m13.w > 0.5)
        {
            float2 _9932 = fast::clamp(floor(gl_FragCoord.xy * _424._m12.xy), float2(0.0), _424._m13.xy - float2(1.0));
            uint _9960 = uint((((fast::clamp(floor((log2(fast::max(dot(_424._m11.xyz, in.m_2752) + _424._m11.w, 9.9999999747524270787835121154785e-07)) * _424._m12.z) + _424._m12.w), 0.0, _424._m13.z - 1.0) * _424._m13.y) + _9932.y) * _424._m13.x) + _9932.x);
            uint _9962 = _9960 >> uint(2);
            uint _9964 = _9960 & 3u;
            uint _9968 = _2882._m0[_9962][_9964] & 65535u;
            uint _9970 = _2882._m0[_9962][_9964] >> uint(16);
            float3 _12957;
            _12957 = _4212;
            float3 _4312;
            spvUnsafeArray<float2, 3> _10534;
            spvUnsafeArray<float2, 3> _10535;
            spvUnsafeArray<float2, 3> _10897;
            spvUnsafeArray<float2, 3> _10898;
            for (uint _12838 = _9968; _12838 < (_9968 + _9970); _12957 = _4312, _12838++)
            {
                uint _9976 = _12838 / 3u;
                uint _9989 = (_2903._m0[_9976 >> uint(2)][_9976 & 3u] >> ((_12838 - (_9976 * 3u)) * 10u)) & 1023u;
                float3 _10006 = _2745._m0[_9989].xyz - in.m_2752;
                float _10009 = dot(_10006, _10006);
                float _10013 = _10009 * _2745._m0[_9989].w;
                float _10018 = fast::clamp(1.0 - (_10013 * _10013), 0.0, 1.0);
                float3 _10023 = _10006 * rsqrt(fast::max(_10009, 9.9999999392252902907785028219223e-09));
                float _10041 = fast::clamp((dot(-_10023, _2788._m0[_9989].xyz) * _2780._m0[_9989].w) + _2788._m0[_9989].w, 0.0, 1.0);
                float3 _10054 = _2780._m0[_9989].xyz * ((((_10018 * _10018) * _10041) * _10041) / fast::max(_10009, 9.9999997473787516355514526367188e-05));
                float3 _12955;
                if (_3685)
                {
                    float _12875;
                    do
                    {
                        uint _10092 = uint(_424._m21.z);
                        if (_9989 < _10092)
                        {
                            float _10114 = _424._m26[_9989].z * fast::max((_424._m15[_9989] * float4(in.m_2752, 1.0)).w, 0.0);
                            float4 _10138 = _424._m15[_9989] * float4((in.m_2752 + (_3680 * (_10114 * _424._m25.x))) + (_10023 * (_10114 * _424._m25.y)), 1.0);
                            float _10140 = _10138.w;
                            if (_10140 <= 0.0)
                            {
                                _12875 = 1.0;
                                break;
                            }
                            float3 _10149 = _10138.xyz / float3(_10140);
                            float _10151 = _10149.x;
                            bool _10152 = _10151 < 0.0;
                            bool _10159;
                            if (!_10152)
                            {
                                _10159 = _10151 > 1.0;
                            }
                            else
                            {
                                _10159 = _10152;
                            }
                            bool _10166;
                            if (!_10159)
                            {
                                _10166 = _10149.y < 0.0;
                            }
                            else
                            {
                                _10166 = _10159;
                            }
                            bool _10173;
                            if (!_10166)
                            {
                                _10173 = _10149.y > 1.0;
                            }
                            else
                            {
                                _10173 = _10166;
                            }
                            bool _10180;
                            if (!_10173)
                            {
                                _10180 = _10149.z > 1.0;
                            }
                            else
                            {
                                _10180 = _10173;
                            }
                            if (_10180)
                            {
                                _12875 = 1.0;
                                break;
                            }
                            float _10186 = _10149.z;
                            float2 _10359 = _424._m26[_9989].xy + (_10149.xy * _424._m23.zw);
                            float2 _10372 = _424._m22.xy * 0.5;
                            float4 _10385 = float4(_424._m26[_9989].xy + _10372, (_424._m26[_9989].xy + _424._m23.zw) - _10372);
                            float _12873;
                            do
                            {
                                int _10402 = int(_424._m25.z);
                                if (_10402 > 0)
                                {
                                    float2 _10436 = _424._m22.xy * _424._m25.w;
                                    float _10438 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _424._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _10446 = 1.0 / float(_10402);
                                    float _12871;
                                    float _12872;
                                    float2 _12874;
                                    _12874 = float2(cos(_10438), sin(_10438));
                                    _12872 = 0.0;
                                    _12871 = 0.0;
                                    for (int _12870 = 0; _12870 < _10402; )
                                    {
                                        float _10457 = (float(_12870) + 0.5) * _10446;
                                        float2 _10461 = _12874 * sqrt(_10457);
                                        float _10464 = 1.0 - (0.5 * _10457);
                                        _12874 = float2((_12874.x * (-0.7373688220977783203125)) - (_12874.y * 0.675490319728851318359375), (_12874.x * 0.675490319728851318359375) + (_12874.y * (-0.7373688220977783203125)));
                                        _12872 += _10464;
                                        _12871 += (_10464 * spvDepthCast(_444).sample_compare(_444Smplr, float3(fast::clamp(_10359 + (_10461 * _10436), _10385.xy, _10385.zw), _10186).xy, _10186));
                                        _12870++;
                                        continue;
                                    }
                                    _12873 = _12871 / _12872;
                                    break;
                                }
                                float _12869;
                                do
                                {
                                    int _10550 = int(_424._m22.z);
                                    if (_10550 <= 0)
                                    {
                                        float2 _10560 = fast::clamp(_10359, _10385.xy, _10385.zw);
                                        _12869 = spvDepthCast(_444).sample_compare(_444Smplr, float3(_10560, _10186).xy, _10186);
                                        break;
                                    }
                                    float2 _10573 = (_10359 / _424._m22.xy) + float2(0.5);
                                    float2 _10574 = floor(_10573);
                                    float2 _10579 = _10573 - _10574;
                                    float2 _10582 = _10574 - float2(0.5);
                                    bool _10586 = _10550 == 1;
                                    if (_10586)
                                    {
                                        float2 _10589 = _10579 * 2.0;
                                        _10534[0] = float2(3.0) - _10589;
                                        _10534[1] = float2(1.0) + _10589;
                                        _10535[0] = ((float2(2.0) - _10579) / _10534[0]) - float2(1.0);
                                        _10535[1] = (_10579 / _10534[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _10616 = _10579 * 3.0;
                                        _10534[0] = float2(4.0) - _10616;
                                        _10534[1] = float2(7.0);
                                        _10534[2] = float2(1.0) + _10616;
                                        _10535[0] = ((float2(3.0) - (_10579 * 2.0)) / _10534[0]) - float2(2.0);
                                        _10535[1] = (float2(3.0) + _10579) / _10534[1];
                                        _10535[2] = (_10579 / _10534[2]) + float2(2.0);
                                    }
                                    int _13425 = _10586 ? 2 : 3;
                                    int _12859;
                                    float _12862;
                                    _12862 = 0.0;
                                    _12859 = 0;
                                    float _12868;
                                    for (; _12859 < _13425; _12862 = _12868, _12859++)
                                    {
                                        _12868 = _12862;
                                        for (int _12865 = 0; _12865 < _13425; )
                                        {
                                            _12868 += ((_10534[_12865].x * _10534[_12859].y) * spvDepthCast(_444).sample_compare(_444Smplr, float3(fast::clamp(_424._m22.xy * (_10582 + float2(_10535[_12865].x, _10535[_12859].y)), _10385.xy, _10385.zw), _10186).xy, _10186));
                                            _12865++;
                                            continue;
                                        }
                                    }
                                    _12869 = _12862 * (_10586 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _12873 = _12869;
                                break;
                            } while(false);
                            _12875 = _12873;
                            break;
                        }
                        uint _10198 = _9989 - _10092;
                        if (_10198 >= uint(_424._m21.w))
                        {
                            _12875 = 1.0;
                            break;
                        }
                        float _10219 = _424._m27[_10198].w * length(in.m_2752 - _424._m27[_10198].xyz);
                        float3 _10237 = ((in.m_2752 + (_3680 * (_10219 * _424._m25.x))) + (_10023 * (_10219 * _424._m25.y))) - _424._m27[_10198].xyz;
                        float3 _10239 = abs(_10237);
                        float _10241 = _10239.x;
                        float _10243 = _10239.y;
                        bool _10244 = _10241 >= _10243;
                        bool _10252;
                        if (_10244)
                        {
                            _10252 = _10241 >= _10239.z;
                        }
                        else
                        {
                            _10252 = _10244;
                        }
                        float _12839;
                        int _12841;
                        if (_10252)
                        {
                            _12841 = (_10237.x > 0.0) ? 0 : 1;
                            _12839 = _10241;
                        }
                        else
                        {
                            float _10264 = _10239.z;
                            bool _10265 = _10243 >= _10264;
                            int _12842;
                            if (_10265)
                            {
                                _12842 = (_10237.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _12842 = (_10237.z > 0.0) ? 4 : 5;
                            }
                            _12841 = _12842;
                            _12839 = _10265 ? _10243 : _10264;
                        }
                        if (_12839 <= 0.0)
                        {
                            _12875 = 1.0;
                            break;
                        }
                        float2 _10302 = float2(dot(_10237, _1340[_12841]), dot(_10237, _1348[_12841])) / float2(_12839 * _424._m24.z);
                        float _10309 = _424._m28[_10198].z + (_424._m28[_10198].w / _12839);
                        if (_10309 > 1.0)
                        {
                            _12875 = 1.0;
                            break;
                        }
                        float2 _10327 = _424._m28[_10198].xy + (float2(float(spvSMod(_12841, 3)), float(_12841 / 3)) * _424._m24.xy);
                        float2 _10722 = _10327 + (float2(0.5 + (0.5 * _10302.x), 0.5 - (0.5 * _10302.y)) * _424._m24.xy);
                        float2 _10735 = _424._m22.xy * 0.5;
                        float4 _10748 = float4(_10327 + _10735, (_10327 + _424._m24.xy) - _10735);
                        float _12857;
                        do
                        {
                            int _10765 = int(_424._m25.z);
                            if (_10765 > 0)
                            {
                                float2 _10799 = _424._m22.xy * _424._m25.w;
                                float _10801 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _424._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _10809 = 1.0 / float(_10765);
                                float _12855;
                                float _12856;
                                float2 _12858;
                                _12858 = float2(cos(_10801), sin(_10801));
                                _12856 = 0.0;
                                _12855 = 0.0;
                                for (int _12854 = 0; _12854 < _10765; )
                                {
                                    float _10820 = (float(_12854) + 0.5) * _10809;
                                    float2 _10824 = _12858 * sqrt(_10820);
                                    float _10827 = 1.0 - (0.5 * _10820);
                                    _12858 = float2((_12858.x * (-0.7373688220977783203125)) - (_12858.y * 0.675490319728851318359375), (_12858.x * 0.675490319728851318359375) + (_12858.y * (-0.7373688220977783203125)));
                                    _12856 += _10827;
                                    _12855 += (_10827 * spvDepthCast(_444).sample_compare(_444Smplr, float3(fast::clamp(_10722 + (_10824 * _10799), _10748.xy, _10748.zw), _10309).xy, _10309));
                                    _12854++;
                                    continue;
                                }
                                _12857 = _12855 / _12856;
                                break;
                            }
                            float _12853;
                            do
                            {
                                int _10913 = int(_424._m22.z);
                                if (_10913 <= 0)
                                {
                                    _12853 = spvDepthCast(_444).sample_compare(_444Smplr, float3(fast::clamp(_10722, _10748.xy, _10748.zw), _10309).xy, _10309);
                                    break;
                                }
                                float2 _10936 = (_10722 / _424._m22.xy) + float2(0.5);
                                float2 _10937 = floor(_10936);
                                float2 _10942 = _10936 - _10937;
                                float2 _10945 = _10937 - float2(0.5);
                                bool _10949 = _10913 == 1;
                                if (_10949)
                                {
                                    float2 _10952 = _10942 * 2.0;
                                    _10897[0] = float2(3.0) - _10952;
                                    _10897[1] = float2(1.0) + _10952;
                                    _10898[0] = ((float2(2.0) - _10942) / _10897[0]) - float2(1.0);
                                    _10898[1] = (_10942 / _10897[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _10979 = _10942 * 3.0;
                                    _10897[0] = float2(4.0) - _10979;
                                    _10897[1] = float2(7.0);
                                    _10897[2] = float2(1.0) + _10979;
                                    _10898[0] = ((float2(3.0) - (_10942 * 2.0)) / _10897[0]) - float2(2.0);
                                    _10898[1] = (float2(3.0) + _10942) / _10897[1];
                                    _10898[2] = (_10942 / _10897[2]) + float2(2.0);
                                }
                                int _13428 = _10949 ? 2 : 3;
                                int _12843;
                                float _12846;
                                _12846 = 0.0;
                                _12843 = 0;
                                float _12852;
                                for (; _12843 < _13428; _12846 = _12852, _12843++)
                                {
                                    _12852 = _12846;
                                    for (int _12849 = 0; _12849 < _13428; )
                                    {
                                        _12852 += ((_10897[_12849].x * _10897[_12843].y) * spvDepthCast(_444).sample_compare(_444Smplr, float3(fast::clamp(_424._m22.xy * (_10945 + float2(_10898[_12849].x, _10898[_12843].y)), _10748.xy, _10748.zw), _10309).xy, _10309));
                                        _12849++;
                                        continue;
                                    }
                                }
                                _12853 = _12846 * (_10949 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _12857 = _12853;
                            break;
                        } while(false);
                        _12875 = _12857;
                        break;
                    } while(false);
                    _12955 = _10054 * _12875;
                }
                else
                {
                    _12955 = _10054;
                }
                float3 _4264 = fast::normalize(_10023 + _3669);
                float _4269 = fast::clamp(dot(_11855, _10023), 0.0, 1.0);
                float _4274 = fast::clamp(dot(_11855, _4264), 0.0, 1.0);
                float3 _11084 = _3988 + (_9093 * powr(1.0 - fast::clamp(dot(_3669, _4264), 0.0, 1.0), 5.0));
                float _11098 = ((_4274 * _4274) * _9108) + 1.0;
                _4312 = _12957 + (((((float3(1.0) - _11084) * _3982) + ((_11084 * ((_9103 / ((3.1415927410125732421875 * _11098) * _11098)) * (0.5 / fast::max((_4269 * _9134) + (_12707 * sqrt(((_4269 * _4269) * _9130) + _9103)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _4269) * _12955);
            }
            _13012 = _12957;
        }
        else
        {
            _13012 = _4212;
        }
        _13009 = _13012;
    }
    float4 _4329 = _4324.sample(_1900, _4976);
    float _4347 = -length(_3668);
    float _13058;
    if (_424._m9.w != 0.0)
    {
        float _4371 = _424._m9.w * (in.m_2752 - _424._m6.xyz).y;
        float _13055;
        if (abs(_4371) < 9.9999997473787516355514526367188e-05)
        {
            _13055 = 1.0 - (0.5 * _4371);
        }
        else
        {
            _13055 = (1.0 - exp(fast::min(-_4371, 60.0))) / _4371;
        }
        _13058 = 1.0 - exp((_4347 * (_424._m7.w * exp(fast::min((-_424._m9.w) * (_424._m6.y - _424._m6.w), 30.0)))) * _13055);
    }
    else
    {
        _13058 = 1.0 - exp(_4347 * _424._m7.w);
    }
    float3 _4422 = mix(mix(_13009, _12666, float3(_2250._m1.y)) + ((_2250._m5.xyz * _4329.xyz) * (float3(1.0) + in.m_3682.yzw)), _424._m7.xyz, float3(_13058));
    float3 _13059;
    if (_424._m33.w > 0.5)
    {
        _13059 = _4422 / (float3(1.0) + _4422);
    }
    else
    {
        _13059 = _4422;
    }
    out.m_4434 = float4(_13059, in.m_3294.w);
    float2 _13185;
    do
    {
        if (in.m_4444.w <= 0.0)
        {
            _13185 = float2(0.0);
            break;
        }
        _13185 = ((in.m_4444.xy / float2(in.m_4444.w)) - (in.m_4443.xy / float2(in.m_4443.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_4442 = _13185;
    return out;
}

