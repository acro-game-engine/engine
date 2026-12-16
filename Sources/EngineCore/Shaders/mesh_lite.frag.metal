// Generated from mesh_lite.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: 261ae2911a7373ca
// glsl-fnv1a64: 583b38992d573e56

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

struct _286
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

struct _2097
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

struct _2784
{
    float4 _m0[1024];
};

struct _2818
{
    float4 _m0[1024];
};

struct _2826
{
    float4 _m0[1024];
};

struct _2920
{
    uint4 _m0[1024];
};

struct _2941
{
    uint4 _m0[1024];
};

constant float3 _11513 = {};
constant float2 _11551 = {};
constant float4 _11566 = {};

constant spvUnsafeArray<float3, 4> _892 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1209 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1218 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int4, 6> _1809 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_4342 [[color(0)]];
    float2 m_4350 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_2793 [[user(locn0)]];
    float3 m_2169 [[user(locn1)]];
    float2 m_3160 [[user(locn2)]];
    float4 m_3193 [[user(locn3)]];
    float3 m_2203 [[user(locn4)]];
    float4 m_3514 [[user(locn5)]];
    float4 m_4351 [[user(locn6)]];
    float4 m_4352 [[user(locn7)]];
    float4 m_2174 [[user(locn8)]];
    float3 m_2311 [[user(locn11)]];
    float3 m_2313 [[user(locn12)]];
    float3 m_2315 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _2097& _2099 [[buffer(2)]], constant _2784& _2786 [[buffer(3)]], constant _2818& _2820 [[buffer(4)]], constant _2826& _2828 [[buffer(5)]], constant _2920& _2922 [[buffer(6)]], constant _2941& _2943 [[buffer(7)]], constant _286& _288 [[buffer(15)]], texture2d<float> _308 [[texture(0)]], texture2d<float> _3184 [[texture(1)]], texture2d<float> _3593 [[texture(2)]], texture2d<float> _2568 [[texture(3)]], texture2d<float> _3107 [[texture(4)]], texture2d<float> _4232 [[texture(5)]], texture2d<float> _1747 [[texture(6)]], texture2d<float> _1853 [[texture(7)]], sampler _308Smplr [[sampler(0)]], sampler _1749 [[sampler(1)]], sampler _1855 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _3174 = float2(dot(_2099._m2.xy, in.m_3160) + _2099._m2.z, dot(_2099._m3.xy, in.m_3160) + _2099._m3.z);
    bool _3178 = _2099._m7.x > 0.0;
    float4 _11482;
    float3 _11500;
    float3 _11520;
    float2 _11539;
    float4 _11558;
    float2 _11583;
    float4 _11603;
    float2 _11630;
    float4 _11652;
    if (_3178)
    {
        float3 _4483 = fast::normalize(transpose(float3x3(in.m_2311, in.m_2313, in.m_2315)) * fast::normalize(in.m_2169));
        float3 _4489 = fast::max(abs(_4483) - float3(0.5), float3(0.0));
        float3 _4492 = _4489 * _4489;
        float3 _4504 = _4492 / float3(fast::max((_4492.x + _4492.y) + _4492.z, 9.9999999392252902907785028219223e-09));
        float3 _4507 = in.m_2203 * _2099._m7.x;
        float3 _4509 = dfdx(in.m_2203);
        float3 _4511 = _4509 * _2099._m7.x;
        float3 _4513 = dfdy(in.m_2203);
        float3 _4515 = _4513 * _2099._m7.x;
        bool _4574 = (_2099._m7.y > 0.5) && (_2099._m7.y < 1.5);
        float2 _11470;
        if (_4574)
        {
            _11470 = _4507.yz;
        }
        else
        {
            _11470 = float2(_4507.z, -_4507.y);
        }
        float2 _4523 = _11470 + _2099._m7.zw;
        bool _4591 = _2099._m7.y > 1.5;
        float2 _11471;
        if (_4591)
        {
            _11471 = _4507.zx;
        }
        else
        {
            _11471 = _4507.xz;
        }
        float2 _4528 = _11471 + _2099._m7.zw;
        float2 _11472;
        if (_4574)
        {
            _11472 = _4507.yx;
        }
        else
        {
            _11472 = float2(_4507.x, -_4507.y);
        }
        float2 _4533 = _11472 + _2099._m7.zw;
        float2 _11473;
        if (_4574)
        {
            _11473 = _4511.yz;
        }
        else
        {
            _11473 = float2(_4511.z, -_4511.y);
        }
        float2 _11474;
        if (_4574)
        {
            _11474 = _4515.yz;
        }
        else
        {
            _11474 = float2(_4515.z, -_4515.y);
        }
        float4 _4544 = float4(_11473, _11474);
        float2 _11475;
        if (_4591)
        {
            _11475 = _4511.zx;
        }
        else
        {
            _11475 = _4511.xz;
        }
        float2 _11476;
        if (_4591)
        {
            _11476 = _4515.zx;
        }
        else
        {
            _11476 = _4515.xz;
        }
        float4 _4555 = float4(_11475, _11476);
        float2 _11477;
        if (_4574)
        {
            _11477 = _4511.yx;
        }
        else
        {
            _11477 = float2(_4511.x, -_4511.y);
        }
        float2 _11478;
        if (_4574)
        {
            _11478 = _4515.yx;
        }
        else
        {
            _11478 = float2(_4515.x, -_4515.y);
        }
        float4 _4566 = float4(_11477, _11478);
        float _4730 = _4504.x;
        float4 _11479;
        if (_4730 > 0.0)
        {
            _11479 = _3184.sample(_1749, _4523, gradient2d(_4544.xy, _4544.zw)) * _4730;
        }
        else
        {
            _11479 = float4(0.0);
        }
        float _4749 = _4504.y;
        float4 _11480;
        if (_4749 > 0.0)
        {
            _11480 = _11479 + (_3184.sample(_1749, _4528, gradient2d(_4555.xy, _4555.zw)) * _4749);
        }
        else
        {
            _11480 = _11479;
        }
        float _4768 = _4504.z;
        float4 _11481;
        if (_4768 > 0.0)
        {
            _11481 = _11480 + (_3184.sample(_1749, _4533, gradient2d(_4566.xy, _4566.zw)) * _4768);
        }
        else
        {
            _11481 = _11480;
        }
        _11652 = _4566;
        _11630 = _4533;
        _11603 = _4555;
        _11583 = _4528;
        _11558 = _4544;
        _11539 = _4523;
        _11520 = _4504;
        _11500 = _4483;
        _11482 = _11481;
    }
    else
    {
        _11652 = _11566;
        _11630 = _11551;
        _11603 = _11566;
        _11583 = _11551;
        _11558 = _11566;
        _11539 = _11551;
        _11520 = _11513;
        _11500 = _11513;
        _11482 = _3184.sample(_1749, _3174);
    }
    float3 _3202 = (in.m_3193.xyz * _2099._m0.xyz) * _11482.xyz;
    float3 _11485;
    if (_2099._m1.x > 0.5)
    {
        float2 _3223 = floor(in.m_2793.xz * float2(0.5));
        _11485 = _3202 * ((mod(abs(_3223.x + _3223.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _11485 = _3202;
    }
    float3 _11796;
    float _12313;
    float2 _12379;
    if (_2099._m3.w > 0.5)
    {
        float3 _4845;
        float2 _4852;
        float _11483;
        do
        {
            float3 _4816 = float4(_2099._m2.w, _2099._m3.w, 0.0, 0.0).xyy;
            float3 _4819 = floor(_4816 * float3(1.52587890625e-05));
            float3 _4824 = _4816 - (_4819 * 65536.0);
            float3 _4827 = floor(_4824 * float3(0.00390625));
            float3 _4835 = _4824 - (_4827 * 256.0);
            _4845 = (float3(_4835.x, _4827.x, _4819.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _4852 = float2(_4835.y, _4827.y) * float2(0.0039215688593685626983642578125);
            float _4855 = _4819.y - 128.0;
            float _4861 = floor(_4855 * 0.03125) * 0.3333333432674407958984375;
            float3 _4867 = fast::normalize(in.m_2169);
            float _4871 = dot(_4867, in.m_2174.xyz);
            float _4883 = (_4871 / fast::max(length(in.m_2174.xyz - (_4867 * _4871)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _4883) < (-2.0))
            {
                _11483 = 0.0;
                break;
            }
            float3 _4891 = in.m_2203 * (4.0 * exp2(mod(_4855, 32.0) * 0.3333333432674407958984375));
            float3 _4935 = floor(_4891);
            float3 _4938 = _4891 - _4935;
            float3 _4946 = (_4938 * _4938) * (float3(3.0) - (_4938 * 2.0));
            uint3 _5013 = uint3(int3(_4935));
            uint _5026 = (((_5013.x * 1597334677u) ^ (_5013.y * 3812015801u)) ^ (_5013.z * 2798796415u)) * 1597334677u;
            uint3 _5041 = uint3(int3(_4935 + float3(1.0, 0.0, 0.0)));
            uint _5054 = (((_5041.x * 1597334677u) ^ (_5041.y * 3812015801u)) ^ (_5041.z * 2798796415u)) * 1597334677u;
            float _4955 = _4946.x;
            uint3 _5069 = uint3(int3(_4935 + float3(0.0, 1.0, 0.0)));
            uint _5082 = (((_5069.x * 1597334677u) ^ (_5069.y * 3812015801u)) ^ (_5069.z * 2798796415u)) * 1597334677u;
            uint3 _5097 = uint3(int3(_4935 + float3(1.0, 1.0, 0.0)));
            uint _5110 = (((_5097.x * 1597334677u) ^ (_5097.y * 3812015801u)) ^ (_5097.z * 2798796415u)) * 1597334677u;
            float _4971 = _4946.y;
            uint3 _5125 = uint3(int3(_4935 + float3(0.0, 0.0, 1.0)));
            uint _5138 = (((_5125.x * 1597334677u) ^ (_5125.y * 3812015801u)) ^ (_5125.z * 2798796415u)) * 1597334677u;
            uint3 _5153 = uint3(int3(_4935 + float3(1.0, 0.0, 1.0)));
            uint _5166 = (((_5153.x * 1597334677u) ^ (_5153.y * 3812015801u)) ^ (_5153.z * 2798796415u)) * 1597334677u;
            uint3 _5181 = uint3(int3(_4935 + float3(0.0, 1.0, 1.0)));
            uint _5194 = (((_5181.x * 1597334677u) ^ (_5181.y * 3812015801u)) ^ (_5181.z * 2798796415u)) * 1597334677u;
            uint3 _5209 = uint3(int3(_4935 + float3(1.0)));
            uint _5222 = (((_5209.x * 1597334677u) ^ (_5209.y * 3812015801u)) ^ (_5209.z * 2798796415u)) * 1597334677u;
            float3 _4897 = (_4891 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _5248 = floor(_4897);
            float3 _5251 = _4897 - _5248;
            float3 _5259 = (_5251 * _5251) * (float3(3.0) - (_5251 * 2.0));
            uint3 _5326 = uint3(int3(_5248));
            uint _5339 = (((_5326.x * 1597334677u) ^ (_5326.y * 3812015801u)) ^ (_5326.z * 2798796415u)) * 1597334677u;
            uint3 _5354 = uint3(int3(_5248 + float3(1.0, 0.0, 0.0)));
            uint _5367 = (((_5354.x * 1597334677u) ^ (_5354.y * 3812015801u)) ^ (_5354.z * 2798796415u)) * 1597334677u;
            float _5268 = _5259.x;
            uint3 _5382 = uint3(int3(_5248 + float3(0.0, 1.0, 0.0)));
            uint _5395 = (((_5382.x * 1597334677u) ^ (_5382.y * 3812015801u)) ^ (_5382.z * 2798796415u)) * 1597334677u;
            uint3 _5410 = uint3(int3(_5248 + float3(1.0, 1.0, 0.0)));
            uint _5423 = (((_5410.x * 1597334677u) ^ (_5410.y * 3812015801u)) ^ (_5410.z * 2798796415u)) * 1597334677u;
            float _5284 = _5259.y;
            uint3 _5438 = uint3(int3(_5248 + float3(0.0, 0.0, 1.0)));
            uint _5451 = (((_5438.x * 1597334677u) ^ (_5438.y * 3812015801u)) ^ (_5438.z * 2798796415u)) * 1597334677u;
            uint3 _5466 = uint3(int3(_5248 + float3(1.0, 0.0, 1.0)));
            uint _5479 = (((_5466.x * 1597334677u) ^ (_5466.y * 3812015801u)) ^ (_5466.z * 2798796415u)) * 1597334677u;
            uint3 _5494 = uint3(int3(_5248 + float3(0.0, 1.0, 1.0)));
            uint _5507 = (((_5494.x * 1597334677u) ^ (_5494.y * 3812015801u)) ^ (_5494.z * 2798796415u)) * 1597334677u;
            uint3 _5522 = uint3(int3(_5248 + float3(1.0)));
            uint _5535 = (((_5522.x * 1597334677u) ^ (_5522.y * 3812015801u)) ^ (_5522.z * 2798796415u)) * 1597334677u;
            float _4902 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _4861);
            float _4906 = ((mix(mix(mix(float((_5026 ^ (_5026 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5054 ^ (_5054 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4955), mix(float((_5082 ^ (_5082 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5110 ^ (_5110 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4955), _4971), mix(mix(float((_5138 ^ (_5138 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5166 ^ (_5166 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4955), mix(float((_5194 ^ (_5194 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5222 ^ (_5222 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4955), _4971), _4946.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_5339 ^ (_5339 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5367 ^ (_5367 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5268), mix(float((_5395 ^ (_5395 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5423 ^ (_5423 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5268), _5284), mix(mix(float((_5451 ^ (_5451 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5479 ^ (_5479 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5268), mix(float((_5507 ^ (_5507 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5535 ^ (_5535 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5268), _5284), _5259.z) * 0.3499999940395355224609375)) - 0.5;
            _11483 = smoothstep(-_4902, _4902, (_4883 + (-24.450000762939453125)) + (_4906 * mix(0.800000011920928955078125, 2.2000000476837158203125, _4861)));
            break;
        } while(false);
        _12379 = _4852;
        _12313 = _11483;
        _11796 = mix(_11485, (in.m_3193.xyz * _4845) * mix(float3(1.0), _11482.xyz * 2.0, float3(0.5)), float3(_11483));
    }
    else
    {
        _12379 = float2(0.0);
        _12313 = 0.0;
        _11796 = _11485;
    }
    float3 _3265 = fast::normalize(in.m_2169);
    bool _3269 = _2099._m6.w < (-0.5);
    float3 _11489;
    float3 _11497;
    float4 _12204;
    if (_3269)
    {
        float4 _3279 = _3107.sample(_1749, in.m_3160);
        float3 _3289 = in.m_2174.xyz - (_3265 * dot(_3265, in.m_2174.xyz));
        float3 _11488;
        if (dot(_3289, _3289) > 9.9999999600419720025001879548654e-13)
        {
            float3 _3298 = fast::normalize(_3289);
            _11488 = fast::normalize(((_3298 * ((_3279.x * 2.0) - 1.0)) + ((cross(_3265, _3298) * ((in.m_2174.w < 0.0) ? (-1.0) : 1.0)) * ((_3279.y * 2.0) - 1.0))) + (_3265 * ((_3279.z * 2.0) - 1.0)));
        }
        else
        {
            _11488 = _3265;
        }
        float3 _11515;
        if (_3178)
        {
            _11515 = fast::normalize(transpose(float3x3(in.m_2311, in.m_2313, in.m_2315)) * _11488);
        }
        else
        {
            _11515 = _11500;
        }
        _12204 = _3279;
        _11497 = _11515;
        _11489 = _11488;
    }
    else
    {
        _12204 = float4(0.5, 0.5, 1.0, 1.0);
        _11497 = _11500;
        _11489 = _3265;
    }
    bool _3354 = _2099._m6.y > 0.5;
    float3 _11675;
    if (_3354 && _3178)
    {
        bool _5582 = (_2099._m7.y > 0.5) && (_2099._m7.y < 1.5);
        float3 _5585 = sign(_11497 + float3(9.9999999747524270787835121154785e-07));
        float3 _11621;
        if (_11520.x > 0.0)
        {
            bool3 _5591 = bool3(_5582);
            float3 _5592 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _5591);
            float3 _5595 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _5591);
            float3 _5600 = float3(_5585.x, 0.0, 0.0);
            float4 _5713 = _2568.sample(_1749, _11539, gradient2d(_11558.xy, _11558.zw));
            float3 _11571;
            if (_2099._m6.z > 0.5)
            {
                float2 _11570;
                if (_2099._m6.z > 1.5)
                {
                    _11570 = _5713.xw;
                }
                else
                {
                    _11570 = _5713.xy;
                }
                float2 _5775 = (_11570 * 2.0) - float2(1.0);
                _11571 = float3(_5775, sqrt(fast::clamp(1.0 - dot(_5775, _5775), 0.0, 1.0)));
            }
            else
            {
                _11571 = (_5713.xyz * 2.0) - float3(1.0);
            }
            float2 _5797 = _11571.xy * _2099._m4.z;
            float3 _11192 = _11571;
            _11192.x = _5797.x;
            _11192.y = _5797.y;
            float3 _5725 = float3(dot(_11497, _5592), dot(_11497, _5595), dot(_11497, _5600)) + float3(0.0, 0.0, 1.0);
            float3 _5727 = _11192 * float3(-1.0, -1.0, 1.0);
            float3 _5738 = ((_5725 * dot(_5725, _5727)) / float3(_5725.z)) - _5727;
            _11621 = (((_5592 * _5738.x) + (_5595 * _5738.y)) + (_5600 * _5738.z)) * _11520.x;
        }
        else
        {
            _11621 = float3(0.0);
        }
        float3 _11670;
        if (_11520.y > 0.0)
        {
            bool3 _5616 = bool3(_2099._m7.y > 1.5);
            float3 _5617 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _5616);
            float3 _5621 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _5616);
            float3 _5626 = float3(0.0, _5585.y, 0.0);
            float4 _5818 = _2568.sample(_1749, _11583, gradient2d(_11603.xy, _11603.zw));
            float3 _11615;
            if (_2099._m6.z > 0.5)
            {
                float2 _11614;
                if (_2099._m6.z > 1.5)
                {
                    _11614 = _5818.xw;
                }
                else
                {
                    _11614 = _5818.xy;
                }
                float2 _5880 = (_11614 * 2.0) - float2(1.0);
                _11615 = float3(_5880, sqrt(fast::clamp(1.0 - dot(_5880, _5880), 0.0, 1.0)));
            }
            else
            {
                _11615 = (_5818.xyz * 2.0) - float3(1.0);
            }
            float2 _5902 = _11615.xy * _2099._m4.z;
            float3 _11203 = _11615;
            _11203.x = _5902.x;
            _11203.y = _5902.y;
            float3 _5830 = float3(dot(_11497, _5617), dot(_11497, _5621), dot(_11497, _5626)) + float3(0.0, 0.0, 1.0);
            float3 _5832 = _11203 * float3(-1.0, -1.0, 1.0);
            float3 _5843 = ((_5830 * dot(_5830, _5832)) / float3(_5830.z)) - _5832;
            _11670 = _11621 + ((((_5617 * _5843.x) + (_5621 * _5843.y)) + (_5626 * _5843.z)) * _11520.y);
        }
        else
        {
            _11670 = _11621;
        }
        float3 _11671;
        if (_11520.z > 0.0)
        {
            bool3 _5641 = bool3(_5582);
            float3 _5642 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _5641);
            float3 _5645 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _5641);
            float3 _5650 = float3(0.0, 0.0, _5585.z);
            float4 _5923 = _2568.sample(_1749, _11630, gradient2d(_11652.xy, _11652.zw));
            float3 _11664;
            if (_2099._m6.z > 0.5)
            {
                float2 _11663;
                if (_2099._m6.z > 1.5)
                {
                    _11663 = _5923.xw;
                }
                else
                {
                    _11663 = _5923.xy;
                }
                float2 _5985 = (_11663 * 2.0) - float2(1.0);
                _11664 = float3(_5985, sqrt(fast::clamp(1.0 - dot(_5985, _5985), 0.0, 1.0)));
            }
            else
            {
                _11664 = (_5923.xyz * 2.0) - float3(1.0);
            }
            float2 _6007 = _11664.xy * _2099._m4.z;
            float3 _11214 = _11664;
            _11214.x = _6007.x;
            _11214.y = _6007.y;
            float3 _5935 = float3(dot(_11497, _5642), dot(_11497, _5645), dot(_11497, _5650)) + float3(0.0, 0.0, 1.0);
            float3 _5937 = _11214 * float3(-1.0, -1.0, 1.0);
            float3 _5948 = ((_5935 * dot(_5935, _5937)) / float3(_5935.z)) - _5937;
            _11671 = _11670 + ((((_5642 * _5948.x) + (_5645 * _5948.y)) + (_5650 * _5948.z)) * _11520.z);
        }
        else
        {
            _11671 = _11670;
        }
        float3 _5671 = cross(in.m_2311, in.m_2313);
        _11675 = fast::normalize((float3x3(cross(in.m_2313, in.m_2315), cross(in.m_2315, in.m_2311), _5671) * _11671) * ((dot(_5671, in.m_2315) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _11676;
        if (_3354)
        {
            float3 _3375 = in.m_2174.xyz - (_11489 * dot(_11489, in.m_2174.xyz));
            float3 _11677;
            if (dot(_3375, _3375) > 9.9999999600419720025001879548654e-13)
            {
                float3 _3383 = fast::normalize(_3375);
                float4 _3398 = _2568.sample(_1749, _3174);
                float3 _11492;
                if (_2099._m6.z > 0.5)
                {
                    float2 _11491;
                    if (_2099._m6.z > 1.5)
                    {
                        _11491 = _3398.xw;
                    }
                    else
                    {
                        _11491 = _3398.xy;
                    }
                    float2 _3419 = (_11491 * 2.0) - float2(1.0);
                    _11492 = float3(_3419, sqrt(fast::clamp(1.0 - dot(_3419, _3419), 0.0, 1.0)));
                }
                else
                {
                    _11492 = (_3398.xyz * 2.0) - float3(1.0);
                }
                float2 _3441 = _11492.xy * _2099._m4.z;
                _11677 = fast::normalize(((_3383 * _3441.x) + ((cross(_11489, _3383) * ((in.m_2174.w < 0.0) ? (-1.0) : 1.0)) * _3441.y)) + (_11489 * _11492.z));
            }
            else
            {
                _11677 = _11489;
            }
            _11676 = _11677;
        }
        else
        {
            _11676 = _11489;
        }
        _11675 = _11676;
    }
    bool _3464 = _2099._m5.w > 0.5;
    float _11672;
    if (_3464)
    {
        _11672 = fast::clamp(_2099._m1.z, 0.0, 1.0);
    }
    else
    {
        _11672 = 0.0;
    }
    bool _3482;
    if (_3464)
    {
        _3482 = !gl_FrontFacing;
    }
    else
    {
        _3482 = _3464;
    }
    float3 _12457;
    if (_3482 && (_11672 <= 0.0))
    {
        _12457 = -_11675;
    }
    else
    {
        _12457 = _11675;
    }
    float3 _3494 = fast::normalize(_288._m4.xyz);
    float3 _3500 = _288._m6.xyz - in.m_2793;
    float3 _3501 = fast::normalize(_3500);
    float3 _3506 = fast::normalize(_3494 + _3501);
    float3 _3512 = _3265 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _3517 = in.m_3514.x > 0.5;
    float3 _12438;
    float _12511;
    if ((_288._m5.w > 0.5) && _3517)
    {
        float _11755;
        float3 _11756;
        do
        {
            int _6041 = int(_288._m21.x);
            float _6049 = dot(_288._m20.xyz, in.m_2793) + _288._m20.w;
            int _11678;
            _11678 = 0;
            for (;;)
            {
                bool _6055 = _11678 < (_6041 - 1);
                bool _6063;
                if (_6055)
                {
                    _6063 = _6049 > _288._m16[_11678];
                }
                else
                {
                    _6063 = _6055;
                }
                if (_6063)
                {
                    _11678++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_6049 > _288._m16[_11678])
            {
                _11756 = float3(1.0);
                _11755 = 1.0;
                break;
            }
            float _6184;
            bool _6185;
            float _6081 = dot(_3512, _3494);
            float _6087 = sqrt(fast::max(1.0 - (_6081 * _6081), 0.0));
            float _11680;
            do
            {
                _6184 = _288._m25.z;
                _6185 = _6184 <= 0.0;
                if (_6185)
                {
                    _11680 = _288._m22.z;
                    break;
                }
                _11680 = fast::max(_288._m25.w * (length(float3(_288._m14[_11678][0].x, _288._m14[_11678][1].x, _288._m14[_11678][2].x)) / length(float3(_288._m14[0][0].x, _288._m14[0][1].x, _288._m14[0][2].x))), fast::min(_288._m25.w, 1.0));
                break;
            } while(false);
            float _11698;
            do
            {
                float4 _6242 = _288._m14[_11678] * float4(in.m_2793 + (_3512 * (_288._m18[_11678] * (1.0 + (_11680 * _6087)))), 1.0);
                float _6245 = _6242.x;
                bool _6246 = _6245 < 0.0;
                bool _6253;
                if (!_6246)
                {
                    _6253 = _6245 > 1.0;
                }
                else
                {
                    _6253 = _6246;
                }
                bool _6260;
                if (!_6253)
                {
                    _6260 = _6242.y < 0.0;
                }
                else
                {
                    _6260 = _6253;
                }
                bool _6267;
                if (!_6260)
                {
                    _6267 = _6242.y > 1.0;
                }
                else
                {
                    _6267 = _6260;
                }
                if (_6267)
                {
                    _11698 = 1.0;
                    break;
                }
                float2 _6280 = float2(float(_11678 & 1), float(_11678 >> 1)) * _288._m23.xy;
                float _6287 = fast::min(_6242.z, 1.0) - _288._m19[_11678];
                float2 _6310 = _6280 + (_6242.xy * _288._m23.xy);
                float2 _6323 = _288._m22.xy * 0.5;
                float4 _6336 = float4(_6280 + _6323, (_6280 + _288._m23.xy) - _6323);
                float _11696;
                do
                {
                    int _6353 = int(_6184);
                    if (_6353 > 0)
                    {
                        float2 _6387 = _288._m22.xy * _11680;
                        float _6389 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _288._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _6397 = 1.0 / float(_6353);
                        float _11694;
                        float _11695;
                        float2 _11697;
                        _11697 = float2(cos(_6389), sin(_6389));
                        _11695 = 0.0;
                        _11694 = 0.0;
                        for (int _11693 = 0; _11693 < _6353; )
                        {
                            float _6408 = (float(_11693) + 0.5) * _6397;
                            float _6415 = 1.0 - (0.5 * _6408);
                            float2 _6425 = fast::clamp(_6310 + ((_11697 * sqrt(_6408)) * _6387), _6336.xy, _6336.zw);
                            _11697 = float2((_11697.x * (-0.7373688220977783203125)) - (_11697.y * 0.675490319728851318359375), (_11697.x * 0.675490319728851318359375) + (_11697.y * (-0.7373688220977783203125)));
                            _11695 += _6415;
                            _11694 += (_6415 * spvDepthCast(_308).sample_compare(_308Smplr, float3(_6425, _6287).xy, _6287));
                            _11693++;
                            continue;
                        }
                        _11696 = _11694 / _11695;
                        break;
                    }
                    float _11692;
                    do
                    {
                        int _6501 = int(_288._m22.z);
                        if (_6501 <= 0)
                        {
                            _11692 = spvDepthCast(_308).sample_compare(_308Smplr, float3(fast::clamp(_6310, _6336.xy, _6336.zw), _6287).xy, _6287);
                            break;
                        }
                        float2 _6524 = (_6310 / _288._m22.xy) + float2(0.5);
                        float2 _6525 = floor(_6524);
                        float2 _6530 = _6524 - _6525;
                        float2 _6533 = _6525 - float2(0.5);
                        bool _6537 = _6501 == 1;
                        spvUnsafeArray<float2, 3> _6485;
                        spvUnsafeArray<float2, 3> _6486;
                        if (_6537)
                        {
                            float2 _6540 = _6530 * 2.0;
                            _6485[0] = float2(3.0) - _6540;
                            _6485[1] = float2(1.0) + _6540;
                            _6486[0] = ((float2(2.0) - _6530) / _6485[0]) - float2(1.0);
                            _6486[1] = (_6530 / _6485[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _6567 = _6530 * 3.0;
                            _6485[0] = float2(4.0) - _6567;
                            _6485[1] = float2(7.0);
                            _6485[2] = float2(1.0) + _6567;
                            _6486[0] = ((float2(3.0) - (_6530 * 2.0)) / _6485[0]) - float2(2.0);
                            _6486[1] = (float2(3.0) + _6530) / _6485[1];
                            _6486[2] = (_6530 / _6485[2]) + float2(2.0);
                        }
                        int _13108 = _6537 ? 2 : 3;
                        int _11682;
                        float _11685;
                        _11685 = 0.0;
                        _11682 = 0;
                        float _11691;
                        for (; _11682 < _13108; _11685 = _11691, _11682++)
                        {
                            _11691 = _11685;
                            for (int _11688 = 0; _11688 < _13108; )
                            {
                                float2 _6629 = fast::clamp(_288._m22.xy * (_6533 + float2(_6486[_11688].x, _6486[_11682].y)), _6336.xy, _6336.zw);
                                _11691 += ((_6485[_11688].x * _6485[_11682].y) * spvDepthCast(_308).sample_compare(_308Smplr, float3(_6629, _6287).xy, _6287));
                                _11688++;
                                continue;
                            }
                        }
                        _11692 = _11685 * (_6537 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _11696 = _11692;
                    break;
                } while(false);
                _11698 = _11696;
                break;
            } while(false);
            float3 _11750;
            float _11753;
            if (_6049 > _288._m17[_11678])
            {
                float _6123 = (_6049 - _288._m17[_11678]) / (_288._m16[_11678] - _288._m17[_11678]);
                int _6125 = _11678 + 1;
                float3 _11751;
                float _11754;
                if (_6125 < _6041)
                {
                    float _11709;
                    do
                    {
                        if (_6185)
                        {
                            _11709 = _288._m22.z;
                            break;
                        }
                        _11709 = fast::max(_288._m25.w * (length(float3(_288._m14[_6125][0].x, _288._m14[_6125][1].x, _288._m14[_6125][2].x)) / length(float3(_288._m14[0][0].x, _288._m14[0][1].x, _288._m14[0][2].x))), fast::min(_288._m25.w, 1.0));
                        break;
                    } while(false);
                    float _11728;
                    do
                    {
                        float4 _6728 = _288._m14[_6125] * float4(in.m_2793 + (_3512 * (_288._m18[_6125] * (1.0 + (_11709 * _6087)))), 1.0);
                        float _6731 = _6728.x;
                        bool _6732 = _6731 < 0.0;
                        bool _6739;
                        if (!_6732)
                        {
                            _6739 = _6731 > 1.0;
                        }
                        else
                        {
                            _6739 = _6732;
                        }
                        bool _6746;
                        if (!_6739)
                        {
                            _6746 = _6728.y < 0.0;
                        }
                        else
                        {
                            _6746 = _6739;
                        }
                        bool _6753;
                        if (!_6746)
                        {
                            _6753 = _6728.y > 1.0;
                        }
                        else
                        {
                            _6753 = _6746;
                        }
                        if (_6753)
                        {
                            _11728 = 1.0;
                            break;
                        }
                        float2 _6766 = float2(float(_6125 & 1), float(_6125 >> 1)) * _288._m23.xy;
                        float _6773 = fast::min(_6728.z, 1.0) - _288._m19[_6125];
                        float2 _6796 = _6766 + (_6728.xy * _288._m23.xy);
                        float2 _6809 = _288._m22.xy * 0.5;
                        float4 _6822 = float4(_6766 + _6809, (_6766 + _288._m23.xy) - _6809);
                        float _11726;
                        do
                        {
                            int _6839 = int(_6184);
                            if (_6839 > 0)
                            {
                                float2 _6873 = _288._m22.xy * _11709;
                                float _6875 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _288._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _6883 = 1.0 / float(_6839);
                                float _11724;
                                float _11725;
                                float2 _11727;
                                _11727 = float2(cos(_6875), sin(_6875));
                                _11725 = 0.0;
                                _11724 = 0.0;
                                for (int _11723 = 0; _11723 < _6839; )
                                {
                                    float _6894 = (float(_11723) + 0.5) * _6883;
                                    float _6901 = 1.0 - (0.5 * _6894);
                                    float2 _6911 = fast::clamp(_6796 + ((_11727 * sqrt(_6894)) * _6873), _6822.xy, _6822.zw);
                                    _11727 = float2((_11727.x * (-0.7373688220977783203125)) - (_11727.y * 0.675490319728851318359375), (_11727.x * 0.675490319728851318359375) + (_11727.y * (-0.7373688220977783203125)));
                                    _11725 += _6901;
                                    _11724 += (_6901 * spvDepthCast(_308).sample_compare(_308Smplr, float3(_6911, _6773).xy, _6773));
                                    _11723++;
                                    continue;
                                }
                                _11726 = _11724 / _11725;
                                break;
                            }
                            float _11722;
                            do
                            {
                                int _6987 = int(_288._m22.z);
                                if (_6987 <= 0)
                                {
                                    _11722 = spvDepthCast(_308).sample_compare(_308Smplr, float3(fast::clamp(_6796, _6822.xy, _6822.zw), _6773).xy, _6773);
                                    break;
                                }
                                float2 _7010 = (_6796 / _288._m22.xy) + float2(0.5);
                                float2 _7011 = floor(_7010);
                                float2 _7016 = _7010 - _7011;
                                float2 _7019 = _7011 - float2(0.5);
                                bool _7023 = _6987 == 1;
                                spvUnsafeArray<float2, 3> _6971;
                                spvUnsafeArray<float2, 3> _6972;
                                if (_7023)
                                {
                                    float2 _7026 = _7016 * 2.0;
                                    _6971[0] = float2(3.0) - _7026;
                                    _6971[1] = float2(1.0) + _7026;
                                    _6972[0] = ((float2(2.0) - _7016) / _6971[0]) - float2(1.0);
                                    _6972[1] = (_7016 / _6971[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _7053 = _7016 * 3.0;
                                    _6971[0] = float2(4.0) - _7053;
                                    _6971[1] = float2(7.0);
                                    _6971[2] = float2(1.0) + _7053;
                                    _6972[0] = ((float2(3.0) - (_7016 * 2.0)) / _6971[0]) - float2(2.0);
                                    _6972[1] = (float2(3.0) + _7016) / _6971[1];
                                    _6972[2] = (_7016 / _6971[2]) + float2(2.0);
                                }
                                int _13110 = _7023 ? 2 : 3;
                                int _11712;
                                float _11715;
                                _11715 = 0.0;
                                _11712 = 0;
                                float _11721;
                                for (; _11712 < _13110; _11715 = _11721, _11712++)
                                {
                                    _11721 = _11715;
                                    for (int _11718 = 0; _11718 < _13110; )
                                    {
                                        float2 _7115 = fast::clamp(_288._m22.xy * (_7019 + float2(_6972[_11718].x, _6972[_11712].y)), _6822.xy, _6822.zw);
                                        _11721 += ((_6971[_11718].x * _6971[_11712].y) * spvDepthCast(_308).sample_compare(_308Smplr, float3(_7115, _6773).xy, _6773));
                                        _11718++;
                                        continue;
                                    }
                                }
                                _11722 = _11715 * (_7023 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _11726 = _11722;
                            break;
                        } while(false);
                        _11728 = _11726;
                        break;
                    } while(false);
                    _11754 = mix(_11698, _11728, _6123);
                    _11751 = mix(_892[_11678], _892[_6125], float3(_6123));
                }
                else
                {
                    _11754 = mix(_11698, 1.0, _6123);
                    _11751 = _892[_11678];
                }
                _11753 = _11754;
                _11750 = _11751;
            }
            else
            {
                _11753 = _11698;
                _11750 = _892[_11678];
            }
            _11756 = select(float3(1.0), _11750, bool3(_288._m22.w > 0.5));
            _11755 = _11753;
            break;
        } while(false);
        _12511 = _11755;
        _12438 = _11796 * _11756;
    }
    else
    {
        _12511 = 1.0;
        _12438 = _11796;
    }
    float3 _3556 = _288._m5.xyz * _288._m4.w;
    bool _3560 = _2099._m6.w > 0.5;
    float _12151;
    if (_3560)
    {
        _12151 = 1.0;
    }
    else
    {
        float4 _12150;
        if (_3178)
        {
            float4 _12060;
            if (_11520.x > 0.0)
            {
                _12060 = _3107.sample(_1749, _11539, gradient2d(_11558.xy, _11558.zw)) * _11520.x;
            }
            else
            {
                _12060 = float4(0.0);
            }
            float4 _12148;
            if (_11520.y > 0.0)
            {
                _12148 = _12060 + (_3107.sample(_1749, _11583, gradient2d(_11603.xy, _11603.zw)) * _11520.y);
            }
            else
            {
                _12148 = _12060;
            }
            float4 _12149;
            if (_11520.z > 0.0)
            {
                _12149 = _12148 + (_3107.sample(_1749, _11630, gradient2d(_11652.xy, _11652.zw)) * _11520.z);
            }
            else
            {
                _12149 = _12148;
            }
            _12150 = _12149;
        }
        else
        {
            _12150 = _3107.sample(_1749, _3174);
        }
        _12151 = 1.0 + (_2099._m4.w * (_12150.x - 1.0));
    }
    float _12250;
    if (_3269)
    {
        float4 _12190;
        if (_3178)
        {
            float4 _12176;
            if (_11520.x > 0.0)
            {
                _12176 = _3593.sample(_1749, _11539, gradient2d(_11558.xy, _11558.zw)) * _11520.x;
            }
            else
            {
                _12176 = float4(0.0);
            }
            float4 _12188;
            if (_11520.y > 0.0)
            {
                _12188 = _12176 + (_3593.sample(_1749, _11583, gradient2d(_11603.xy, _11603.zw)) * _11520.y);
            }
            else
            {
                _12188 = _12176;
            }
            float4 _12189;
            if (_11520.z > 0.0)
            {
                _12189 = _12188 + (_3593.sample(_1749, _11630, gradient2d(_11652.xy, _11652.zw)) * _11520.z);
            }
            else
            {
                _12189 = _12188;
            }
            _12190 = _12189;
        }
        else
        {
            _12190 = _3593.sample(_1749, _3174);
        }
        _12250 = (1.0 + (_2099._m4.w * (_12190.x - 1.0))) * _12204.w;
    }
    else
    {
        _12250 = _12151;
    }
    float _3612 = abs(in.m_2174.w);
    float _12614;
    if (_3612 > 0.0)
    {
        _12614 = _12250 * fast::min(_3612, 1.0);
    }
    else
    {
        _12614 = _12250;
    }
    float3 _12849;
    if (!_3464)
    {
        float _3628 = dot(_12457, _3494);
        float3 _12835;
        if (_288._m29.x > 0.5)
        {
            float _7328 = (_288._m29.z * _12457.x) - (_288._m29.w * _12457.z);
            float _7341 = (_288._m29.w * _12457.x) + (_288._m29.z * _12457.z);
            float _7359 = 1.09254801273345947265625 * _7328;
            spvUnsafeArray<float, 9> _11035 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _12457.y, 0.48860299587249755859375 * _7341, 0.48860299587249755859375 * _7328, _7359 * _12457.y, (1.09254801273345947265625 * _12457.y) * _7341, 0.3153919875621795654296875 * (((3.0 * _7341) * _7341) - 1.0), _7359 * _7341, 0.546274006366729736328125 * ((_7328 * _7328) - (_12457.y * _12457.y)) });
            spvUnsafeArray<float, 9> _7273 = _11035;
            float3 _12834;
            _12834 = float3(0.0);
            for (int _12833 = 0; _12833 < 9; )
            {
                _12834 += (_1747.read(uint2((int2(496, 256) + int2(_12833, 0))), 0).xyz * _7273[_12833]);
                _12833++;
                continue;
            }
            _12835 = fast::max(_12834, float3(0.0)) * _288._m29.y;
        }
        else
        {
            _12835 = mix(_288._m9.xyz, _288._m8.xyz, float3((_12457.y * 0.5) + 0.5)) * _288._m8.w;
        }
        float3 _3678 = (_12438 * ((_12835 * _12614) + ((_3556 * fast::max(_3628, 0.0)) * _12511))) + ((_3556 * ((powr(fast::max(dot(_12457, _3506), 0.0), _2099._m1.w) * _2099._m1.z) * step(0.0, _3628))) * _12511);
        float3 _12850;
        if (_288._m13.w > 0.5)
        {
            float2 _7536 = fast::clamp(floor(gl_FragCoord.xy * _288._m12.xy), float2(0.0), _288._m13.xy - float2(1.0));
            uint _7564 = uint((((fast::clamp(floor((log2(fast::max(dot(_288._m11.xyz, in.m_2793) + _288._m11.w, 9.9999999747524270787835121154785e-07)) * _288._m12.z) + _288._m12.w), 0.0, _288._m13.z - 1.0) * _288._m13.y) + _7536.y) * _288._m13.x) + _7536.x);
            uint _7566 = _7564 >> uint(2);
            uint _7568 = _7564 & 3u;
            uint _7572 = _2922._m0[_7566][_7568] & 65535u;
            uint _7574 = _2922._m0[_7566][_7568] >> uint(16);
            float3 _12852;
            _12852 = _3678;
            float3 _3784;
            spvUnsafeArray<float2, 3> _8138;
            spvUnsafeArray<float2, 3> _8139;
            spvUnsafeArray<float2, 3> _8501;
            spvUnsafeArray<float2, 3> _8502;
            for (uint _12848 = _7572; _12848 < (_7572 + _7574); _12852 = _3784, _12848++)
            {
                uint _7580 = _12848 / 3u;
                uint _7593 = (_2943._m0[_7580 >> uint(2)][_7580 & 3u] >> ((_12848 - (_7580 * 3u)) * 10u)) & 1023u;
                float3 _7610 = _2786._m0[_7593].xyz - in.m_2793;
                float _7613 = dot(_7610, _7610);
                float _7617 = _7613 * _2786._m0[_7593].w;
                float _7622 = fast::clamp(1.0 - (_7617 * _7617), 0.0, 1.0);
                float3 _7627 = _7610 * rsqrt(fast::max(_7613, 9.9999999392252902907785028219223e-09));
                float _7645 = fast::clamp((dot(-_7627, _2828._m0[_7593].xyz) * _2820._m0[_7593].w) + _2828._m0[_7593].w, 0.0, 1.0);
                float3 _7658 = _2820._m0[_7593].xyz * ((((_7622 * _7622) * _7645) * _7645) / fast::max(_7613, 9.9999997473787516355514526367188e-05));
                float3 _13015;
                if (_3517)
                {
                    float _12946;
                    do
                    {
                        uint _7696 = uint(_288._m21.z);
                        if (_7593 < _7696)
                        {
                            float _7718 = _288._m26[_7593].z * fast::max((_288._m15[_7593] * float4(in.m_2793, 1.0)).w, 0.0);
                            float4 _7742 = _288._m15[_7593] * float4((in.m_2793 + (_3512 * (_7718 * _288._m25.x))) + (_7627 * (_7718 * _288._m25.y)), 1.0);
                            float _7744 = _7742.w;
                            if (_7744 <= 0.0)
                            {
                                _12946 = 1.0;
                                break;
                            }
                            float3 _7753 = _7742.xyz / float3(_7744);
                            float _7755 = _7753.x;
                            bool _7756 = _7755 < 0.0;
                            bool _7763;
                            if (!_7756)
                            {
                                _7763 = _7755 > 1.0;
                            }
                            else
                            {
                                _7763 = _7756;
                            }
                            bool _7770;
                            if (!_7763)
                            {
                                _7770 = _7753.y < 0.0;
                            }
                            else
                            {
                                _7770 = _7763;
                            }
                            bool _7777;
                            if (!_7770)
                            {
                                _7777 = _7753.y > 1.0;
                            }
                            else
                            {
                                _7777 = _7770;
                            }
                            bool _7784;
                            if (!_7777)
                            {
                                _7784 = _7753.z > 1.0;
                            }
                            else
                            {
                                _7784 = _7777;
                            }
                            if (_7784)
                            {
                                _12946 = 1.0;
                                break;
                            }
                            float _7790 = _7753.z;
                            float2 _7963 = _288._m26[_7593].xy + (_7753.xy * _288._m23.zw);
                            float2 _7976 = _288._m22.xy * 0.5;
                            float4 _7989 = float4(_288._m26[_7593].xy + _7976, (_288._m26[_7593].xy + _288._m23.zw) - _7976);
                            float _12944;
                            do
                            {
                                int _8006 = int(_288._m25.z);
                                if (_8006 > 0)
                                {
                                    float2 _8040 = _288._m22.xy * _288._m25.w;
                                    float _8042 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _288._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _8050 = 1.0 / float(_8006);
                                    float _12942;
                                    float _12943;
                                    float2 _12945;
                                    _12945 = float2(cos(_8042), sin(_8042));
                                    _12943 = 0.0;
                                    _12942 = 0.0;
                                    for (int _12941 = 0; _12941 < _8006; )
                                    {
                                        float _8061 = (float(_12941) + 0.5) * _8050;
                                        float2 _8065 = _12945 * sqrt(_8061);
                                        float _8068 = 1.0 - (0.5 * _8061);
                                        _12945 = float2((_12945.x * (-0.7373688220977783203125)) - (_12945.y * 0.675490319728851318359375), (_12945.x * 0.675490319728851318359375) + (_12945.y * (-0.7373688220977783203125)));
                                        _12943 += _8068;
                                        _12942 += (_8068 * spvDepthCast(_308).sample_compare(_308Smplr, float3(fast::clamp(_7963 + (_8065 * _8040), _7989.xy, _7989.zw), _7790).xy, _7790));
                                        _12941++;
                                        continue;
                                    }
                                    _12944 = _12942 / _12943;
                                    break;
                                }
                                float _12940;
                                do
                                {
                                    int _8154 = int(_288._m22.z);
                                    if (_8154 <= 0)
                                    {
                                        float2 _8164 = fast::clamp(_7963, _7989.xy, _7989.zw);
                                        _12940 = spvDepthCast(_308).sample_compare(_308Smplr, float3(_8164, _7790).xy, _7790);
                                        break;
                                    }
                                    float2 _8177 = (_7963 / _288._m22.xy) + float2(0.5);
                                    float2 _8178 = floor(_8177);
                                    float2 _8183 = _8177 - _8178;
                                    float2 _8186 = _8178 - float2(0.5);
                                    bool _8190 = _8154 == 1;
                                    if (_8190)
                                    {
                                        float2 _8193 = _8183 * 2.0;
                                        _8138[0] = float2(3.0) - _8193;
                                        _8138[1] = float2(1.0) + _8193;
                                        _8139[0] = ((float2(2.0) - _8183) / _8138[0]) - float2(1.0);
                                        _8139[1] = (_8183 / _8138[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _8220 = _8183 * 3.0;
                                        _8138[0] = float2(4.0) - _8220;
                                        _8138[1] = float2(7.0);
                                        _8138[2] = float2(1.0) + _8220;
                                        _8139[0] = ((float2(3.0) - (_8183 * 2.0)) / _8138[0]) - float2(2.0);
                                        _8139[1] = (float2(3.0) + _8183) / _8138[1];
                                        _8139[2] = (_8183 / _8138[2]) + float2(2.0);
                                    }
                                    int _13121 = _8190 ? 2 : 3;
                                    int _12930;
                                    float _12933;
                                    _12933 = 0.0;
                                    _12930 = 0;
                                    float _12939;
                                    for (; _12930 < _13121; _12933 = _12939, _12930++)
                                    {
                                        _12939 = _12933;
                                        for (int _12936 = 0; _12936 < _13121; )
                                        {
                                            _12939 += ((_8138[_12936].x * _8138[_12930].y) * spvDepthCast(_308).sample_compare(_308Smplr, float3(fast::clamp(_288._m22.xy * (_8186 + float2(_8139[_12936].x, _8139[_12930].y)), _7989.xy, _7989.zw), _7790).xy, _7790));
                                            _12936++;
                                            continue;
                                        }
                                    }
                                    _12940 = _12933 * (_8190 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _12944 = _12940;
                                break;
                            } while(false);
                            _12946 = _12944;
                            break;
                        }
                        uint _7802 = _7593 - _7696;
                        if (_7802 >= uint(_288._m21.w))
                        {
                            _12946 = 1.0;
                            break;
                        }
                        float _7823 = _288._m27[_7802].w * length(in.m_2793 - _288._m27[_7802].xyz);
                        float3 _7841 = ((in.m_2793 + (_3512 * (_7823 * _288._m25.x))) + (_7627 * (_7823 * _288._m25.y))) - _288._m27[_7802].xyz;
                        float3 _7843 = abs(_7841);
                        float _7845 = _7843.x;
                        float _7847 = _7843.y;
                        bool _7848 = _7845 >= _7847;
                        bool _7856;
                        if (_7848)
                        {
                            _7856 = _7845 >= _7843.z;
                        }
                        else
                        {
                            _7856 = _7848;
                        }
                        float _12910;
                        int _12912;
                        if (_7856)
                        {
                            _12912 = (_7841.x > 0.0) ? 0 : 1;
                            _12910 = _7845;
                        }
                        else
                        {
                            float _7868 = _7843.z;
                            bool _7869 = _7847 >= _7868;
                            int _12913;
                            if (_7869)
                            {
                                _12913 = (_7841.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _12913 = (_7841.z > 0.0) ? 4 : 5;
                            }
                            _12912 = _12913;
                            _12910 = _7869 ? _7847 : _7868;
                        }
                        if (_12910 <= 0.0)
                        {
                            _12946 = 1.0;
                            break;
                        }
                        float2 _7906 = float2(dot(_7841, _1209[_12912]), dot(_7841, _1218[_12912])) / float2(_12910 * _288._m24.z);
                        float _7913 = _288._m28[_7802].z + (_288._m28[_7802].w / _12910);
                        if (_7913 > 1.0)
                        {
                            _12946 = 1.0;
                            break;
                        }
                        float2 _7931 = _288._m28[_7802].xy + (float2(float(spvSMod(_12912, 3)), float(_12912 / 3)) * _288._m24.xy);
                        float2 _8326 = _7931 + (float2(0.5 + (0.5 * _7906.x), 0.5 - (0.5 * _7906.y)) * _288._m24.xy);
                        float2 _8339 = _288._m22.xy * 0.5;
                        float4 _8352 = float4(_7931 + _8339, (_7931 + _288._m24.xy) - _8339);
                        float _12928;
                        do
                        {
                            int _8369 = int(_288._m25.z);
                            if (_8369 > 0)
                            {
                                float2 _8403 = _288._m22.xy * _288._m25.w;
                                float _8405 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _288._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _8413 = 1.0 / float(_8369);
                                float _12926;
                                float _12927;
                                float2 _12929;
                                _12929 = float2(cos(_8405), sin(_8405));
                                _12927 = 0.0;
                                _12926 = 0.0;
                                for (int _12925 = 0; _12925 < _8369; )
                                {
                                    float _8424 = (float(_12925) + 0.5) * _8413;
                                    float2 _8428 = _12929 * sqrt(_8424);
                                    float _8431 = 1.0 - (0.5 * _8424);
                                    _12929 = float2((_12929.x * (-0.7373688220977783203125)) - (_12929.y * 0.675490319728851318359375), (_12929.x * 0.675490319728851318359375) + (_12929.y * (-0.7373688220977783203125)));
                                    _12927 += _8431;
                                    _12926 += (_8431 * spvDepthCast(_308).sample_compare(_308Smplr, float3(fast::clamp(_8326 + (_8428 * _8403), _8352.xy, _8352.zw), _7913).xy, _7913));
                                    _12925++;
                                    continue;
                                }
                                _12928 = _12926 / _12927;
                                break;
                            }
                            float _12924;
                            do
                            {
                                int _8517 = int(_288._m22.z);
                                if (_8517 <= 0)
                                {
                                    _12924 = spvDepthCast(_308).sample_compare(_308Smplr, float3(fast::clamp(_8326, _8352.xy, _8352.zw), _7913).xy, _7913);
                                    break;
                                }
                                float2 _8540 = (_8326 / _288._m22.xy) + float2(0.5);
                                float2 _8541 = floor(_8540);
                                float2 _8546 = _8540 - _8541;
                                float2 _8549 = _8541 - float2(0.5);
                                bool _8553 = _8517 == 1;
                                if (_8553)
                                {
                                    float2 _8556 = _8546 * 2.0;
                                    _8501[0] = float2(3.0) - _8556;
                                    _8501[1] = float2(1.0) + _8556;
                                    _8502[0] = ((float2(2.0) - _8546) / _8501[0]) - float2(1.0);
                                    _8502[1] = (_8546 / _8501[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _8583 = _8546 * 3.0;
                                    _8501[0] = float2(4.0) - _8583;
                                    _8501[1] = float2(7.0);
                                    _8501[2] = float2(1.0) + _8583;
                                    _8502[0] = ((float2(3.0) - (_8546 * 2.0)) / _8501[0]) - float2(2.0);
                                    _8502[1] = (float2(3.0) + _8546) / _8501[1];
                                    _8502[2] = (_8546 / _8501[2]) + float2(2.0);
                                }
                                int _13124 = _8553 ? 2 : 3;
                                int _12914;
                                float _12917;
                                _12917 = 0.0;
                                _12914 = 0;
                                float _12923;
                                for (; _12914 < _13124; _12917 = _12923, _12914++)
                                {
                                    _12923 = _12917;
                                    for (int _12920 = 0; _12920 < _13124; )
                                    {
                                        _12923 += ((_8501[_12920].x * _8501[_12914].y) * spvDepthCast(_308).sample_compare(_308Smplr, float3(fast::clamp(_288._m22.xy * (_8549 + float2(_8502[_12920].x, _8502[_12914].y)), _8352.xy, _8352.zw), _7913).xy, _7913));
                                        _12920++;
                                        continue;
                                    }
                                }
                                _12924 = _12917 * (_8553 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _12928 = _12924;
                            break;
                        } while(false);
                        _12946 = _12928;
                        break;
                    } while(false);
                    _13015 = _7658 * _12946;
                }
                else
                {
                    _13015 = _7658;
                }
                float _3755 = dot(_12457, _7627);
                _3784 = _12852 + (((_12438 * fast::max(_3755, 0.0)) * _13015) + (_13015 * ((powr(fast::max(dot(_12457, fast::normalize(_7627 + _3501)), 0.0), _2099._m1.w) * _2099._m1.z) * step(0.0, _3755))));
            }
            _12850 = _12852;
        }
        else
        {
            _12850 = _3678;
        }
        _12849 = _12850;
    }
    else
    {
        float4 _12296;
        if (_3178)
        {
            float4 _12280;
            if (_11520.x > 0.0)
            {
                _12280 = _3593.sample(_1749, _11539, gradient2d(_11558.xy, _11558.zw)) * _11520.x;
            }
            else
            {
                _12280 = float4(0.0);
            }
            float4 _12294;
            if (_11520.y > 0.0)
            {
                _12294 = _12280 + (_3593.sample(_1749, _11583, gradient2d(_11603.xy, _11603.zw)) * _11520.y);
            }
            else
            {
                _12294 = _12280;
            }
            float4 _12295;
            if (_11520.z > 0.0)
            {
                _12295 = _12294 + (_3593.sample(_1749, _11630, gradient2d(_11652.xy, _11652.zw)) * _11520.z);
            }
            else
            {
                _12295 = _12294;
            }
            _12296 = _12295;
        }
        else
        {
            _12296 = _3593.sample(_1749, _3174);
        }
        float _3807 = fast::clamp(_2099._m4.x * _12296.z, 0.0, 1.0);
        float _3815 = fast::clamp(_2099._m4.y * _12296.y, 0.04500000178813934326171875, 1.0);
        float _12429;
        float _12447;
        if (_12313 > 0.0)
        {
            _12447 = mix(_3807, _12379.y, _12313);
            _12429 = mix(_3815, fast::max(_12379.x, 0.04500000178813934326171875), _12313);
        }
        else
        {
            _12447 = _3807;
            _12429 = _3815;
        }
        float _3834 = _12429 * _12429;
        float3 _3839 = _12438 * (1.0 - _12447);
        float3 _3845 = mix(float3(0.039999999105930328369140625), _12438, float3(_12447));
        bool _3849 = _11672 > 0.0;
        float3 _12495;
        if (_3849)
        {
            float3 _3854 = dfdx(in.m_2793);
            float3 _3856 = dfdy(in.m_2793);
            float3 _3857 = cross(_3854, _3856);
            float3 _12496;
            if (dot(_3857, _3857) > 9.9999996826552253889678874634872e-21)
            {
                _12496 = fast::normalize((fast::normalize(_3857) * ((dot(_3857, _3501) < 0.0) ? (-1.0) : 1.0)) + (_12457 - _3265));
            }
            else
            {
                _12496 = _12457;
            }
            _12495 = _12496;
        }
        else
        {
            _12495 = _12457;
        }
        float _3883 = fast::max(dot(_12495, _3501), 9.9999997473787516355514526367188e-05);
        float _3892 = dot(_12495, _3494);
        float _3893 = fast::clamp(_3892, 0.0, 1.0);
        float _3898 = fast::clamp(dot(_12495, _3506), 0.0, 1.0);
        float _3903 = fast::clamp(dot(_3501, _3506), 0.0, 1.0);
        float _12499;
        float _12500;
        if (_3849)
        {
            _12500 = fast::max(_3883, 0.5);
            _12499 = fast::max(_3903, 0.5);
        }
        else
        {
            _12500 = _3883;
            _12499 = _3903;
        }
        float3 _8746 = float3(1.0) - _3845;
        float3 _8749 = _3845 + (_8746 * powr(1.0 - _12499, 5.0));
        float _8756 = _3834 * _3834;
        float _8761 = _8756 - 1.0;
        float _8763 = ((_3898 * _3898) * _8761) + 1.0;
        float _8783 = 1.0 - _8756;
        float _8787 = sqrt(((_12500 * _12500) * _8783) + _8756);
        float3 _3949 = (((((float3(1.0) - _8749) * _3839) * fast::clamp(dot(_12457, _3494), 0.0, 1.0)) + (((_8749 * ((_8756 / ((3.1415927410125732421875 * _8763) * _8763)) * (0.5 / fast::max((_3893 * _8787) + (_12500 * sqrt(((_3893 * _3893) * _8783) + _8756)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _3893)) * _3556) * _12511;
        float3 _12628;
        if (_3849)
        {
            _12628 = _3949 + (((((_3839 * _3556) * _12511) * _11672) * fast::clamp(-_3892, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_3501, _3494), 0.0, 1.0), 3.0))));
        }
        else
        {
            _12628 = _3949;
        }
        float3 _12550;
        float2 _12574;
        float3 _12586;
        if (_288._m29.x > 0.5)
        {
            float4 _8820 = _1853.sample(_1855, (((float2(_12500, _12429) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _8879 = (_288._m29.z * _12457.x) - (_288._m29.w * _12457.z);
            float _8892 = (_288._m29.w * _12457.x) + (_288._m29.z * _12457.z);
            float _8910 = 1.09254801273345947265625 * _8879;
            spvUnsafeArray<float, 9> _11016 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _12457.y, 0.48860299587249755859375 * _8892, 0.48860299587249755859375 * _8879, _8910 * _12457.y, (1.09254801273345947265625 * _12457.y) * _8892, 0.3153919875621795654296875 * (((3.0 * _8892) * _8892) - 1.0), _8910 * _8892, 0.546274006366729736328125 * ((_8879 * _8879) - (_12457.y * _12457.y)) });
            spvUnsafeArray<float, 9> _8824 = _11016;
            float3 _12532;
            _12532 = float3(0.0);
            for (int _12531 = 0; _12531 < 9; )
            {
                _12532 += (_1747.read(uint2((int2(496, 256) + int2(_12531, 0))), 0).xyz * _8824[_12531]);
                _12531++;
                continue;
            }
            float3 _4001 = reflect(-_3501, _12495);
            float _9005 = _4001.x;
            float _9010 = _4001.z;
            float2 _9042 = float2((precise::atan2((_288._m29.z * _9005) - (_288._m29.w * _9010), -((_288._m29.w * _9005) + (_288._m29.z * _9010))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_4001.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _8974 = _12429 * 5.0;
            int _8977 = min(int(_8974), 4);
            float2 _9063 = (_9042 * float2(_1809[_8977].zw)) - float2(0.5);
            float2 _9065 = floor(_9063);
            float2 _9068 = _9063 - _9065;
            int _9071 = int(_9065.x);
            int _9074 = int(_9065.y);
            int _12535;
            if (_9071 < 0)
            {
                _12535 = _9071 + _1809[_8977].z;
            }
            else
            {
                _12535 = _9071;
            }
            int _12536;
            if (_12535 >= _1809[_8977].z)
            {
                _12536 = _12535 - _1809[_8977].z;
            }
            else
            {
                _12536 = _12535;
            }
            int _9094 = _12536 + 1;
            int _13113 = (_9094 == _1809[_8977].z) ? 0 : _9094;
            int _9109 = min((_9074 + 1), (_1809[_8977].w - 1));
            int _9111 = max(_9074, 0);
            float3 _9164 = float3(_9068.x);
            int _8984 = _8977 + 1;
            float2 _9196 = (_9042 * float2(_1809[_8984].zw)) - float2(0.5);
            float2 _9198 = floor(_9196);
            float2 _9201 = _9196 - _9198;
            int _9204 = int(_9198.x);
            int _9207 = int(_9198.y);
            int _12542;
            if (_9204 < 0)
            {
                _12542 = _9204 + _1809[_8984].z;
            }
            else
            {
                _12542 = _9204;
            }
            int _12543;
            if (_12542 >= _1809[_8984].z)
            {
                _12543 = _12542 - _1809[_8984].z;
            }
            else
            {
                _12543 = _12542;
            }
            int _9227 = _12543 + 1;
            int _13114 = (_9227 == _1809[_8984].z) ? 0 : _9227;
            int _9242 = min((_9207 + 1), (_1809[_8984].w - 1));
            int _9244 = max(_9207, 0);
            float3 _9297 = float3(_9201.x);
            float3 _8999 = mix(mix(mix(_1747.read(uint2((_1809[_8977].xy + int2(_12536, _9111))), 0).xyz, _1747.read(uint2((_1809[_8977].xy + int2(_13113, _9111))), 0).xyz, _9164), mix(_1747.read(uint2((_1809[_8977].xy + int2(_12536, _9109))), 0).xyz, _1747.read(uint2((_1809[_8977].xy + int2(_13113, _9109))), 0).xyz, _9164), float3(_9068.y)), mix(mix(_1747.read(uint2((_1809[_8984].xy + int2(_12543, _9244))), 0).xyz, _1747.read(uint2((_1809[_8984].xy + int2(_13114, _9244))), 0).xyz, _9297), mix(_1747.read(uint2((_1809[_8984].xy + int2(_12543, _9242))), 0).xyz, _1747.read(uint2((_1809[_8984].xy + int2(_13114, _9242))), 0).xyz, _9297), float3(_9201.y)), float3(_8974 - float(_8977))) * _288._m29.y;
            _12586 = fast::max(_12532, float3(0.0)) * _288._m29.y;
            _12574 = _8820.xy;
            _12550 = _8999;
        }
        else
        {
            float4 _9315 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _12429) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _9317 = _9315.x;
            float3 _9352 = mix(_288._m9.xyz, _288._m8.xyz, float3((_12457.y * 0.5) + 0.5)) * _288._m8.w;
            _12586 = _9352;
            _12574 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_9317 * _9317, exp2((-9.27999973297119140625) * _12500)) * _9317) + _9315.y)) + _9315.zw;
            _12550 = mix(mix(_288._m9.xyz, _288._m8.xyz, float3((reflect(-_3501, _12495).y * 0.5) + 0.5)) * _288._m8.w, _9352, float3(_12429));
        }
        bool _4033;
        if (_3560)
        {
            _4033 = _288._m33.z > 0.5;
        }
        else
        {
            _4033 = _3560;
        }
        float3 _12595;
        if (_4033)
        {
            float3 _12571;
            do
            {
                float _9431 = ((_288._m32.x * (1.0 - smoothstep(_288._m33.x * 0.5, _288._m33.x, abs(dot(_288._m31.xyz, in.m_2793) - _288._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_3512, _288._m31.xyz))) * (1.0 - smoothstep(_288._m32.y * 0.5, _288._m32.y, _12429));
                if (_9431 <= 0.0)
                {
                    _12571 = _12550;
                    break;
                }
                float4 _9456 = _288._m30 * float4(in.m_2793 + ((_12457 - (_288._m31.xyz * dot(_12457, _288._m31.xyz))) * _288._m32.w), 1.0);
                float2 _9469 = ((float2(_9456.x, -_9456.y) / float2(_9456.w)) * 0.5) + float2(0.5);
                float _9473 = _288._m32.z * _12429;
                float3 _12569;
                float _12570;
                _12570 = 0.0;
                _12569 = float3(0.0);
                for (int _12568 = 0; _12568 < 12; )
                {
                    float _9480 = float(_12568);
                    float _9488 = _9480 * 2.3999631404876708984375;
                    float2 _9500 = _9469 + (float2(cos(_9488) * _288._m33.y, sin(_9488)) * (sqrt((_9480 + 0.5) * 0.083333335816860198974609375) * _9473));
                    float2 _9505 = fast::min(_9500, float2(1.0) - _9500);
                    float _9511 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_9505.x, _9505.y));
                    float4 _9519 = _3107.sample(_1749, fast::clamp(_9500, float2(0.0), float2(1.0)), level(0.0));
                    float3 _9521 = _9519.xyz;
                    _12570 += (_9519.w * _9511);
                    _12569 += ((_9521 / (float3(1.0) - fast::min(_9521, float3(0.99500000476837158203125)))) * _9511);
                    _12568++;
                    continue;
                }
                _12571 = mix(_12550, (_12569 * float3(0.083333335816860198974609375)) + (_12550 * (1.0 - (_12570 * 0.083333335816860198974609375))), float3(_9431));
                break;
            } while(false);
            _12595 = _12571;
        }
        else
        {
            _12595 = _12550;
        }
        float3 _4053 = (_3845 * _12574.x) + float3(_12574.y);
        float3 _4069 = _12628 + (((((float3(1.0) - _4053) * _3839) * _12586) + (_4053 * _12595)) * _12614);
        float3 _12853;
        if (_288._m13.w > 0.5)
        {
            float2 _9764 = fast::clamp(floor(gl_FragCoord.xy * _288._m12.xy), float2(0.0), _288._m13.xy - float2(1.0));
            uint _9792 = uint((((fast::clamp(floor((log2(fast::max(dot(_288._m11.xyz, in.m_2793) + _288._m11.w, 9.9999999747524270787835121154785e-07)) * _288._m12.z) + _288._m12.w), 0.0, _288._m13.z - 1.0) * _288._m13.y) + _9764.y) * _288._m13.x) + _9764.x);
            uint _9794 = _9792 >> uint(2);
            uint _9796 = _9792 & 3u;
            uint _9800 = _2922._m0[_9794][_9796] & 65535u;
            uint _9802 = _2922._m0[_9794][_9796] >> uint(16);
            float3 _12790;
            _12790 = _4069;
            float3 _4220;
            spvUnsafeArray<float2, 3> _10366;
            spvUnsafeArray<float2, 3> _10367;
            spvUnsafeArray<float2, 3> _10729;
            spvUnsafeArray<float2, 3> _10730;
            for (uint _12661 = _9800; _12661 < (_9800 + _9802); _12790 = _4220, _12661++)
            {
                uint _9808 = _12661 / 3u;
                uint _9821 = (_2943._m0[_9808 >> uint(2)][_9808 & 3u] >> ((_12661 - (_9808 * 3u)) * 10u)) & 1023u;
                float3 _9838 = _2786._m0[_9821].xyz - in.m_2793;
                float _9841 = dot(_9838, _9838);
                float _9845 = _9841 * _2786._m0[_9821].w;
                float _9850 = fast::clamp(1.0 - (_9845 * _9845), 0.0, 1.0);
                float3 _9855 = _9838 * rsqrt(fast::max(_9841, 9.9999999392252902907785028219223e-09));
                float _9873 = fast::clamp((dot(-_9855, _2828._m0[_9821].xyz) * _2820._m0[_9821].w) + _2828._m0[_9821].w, 0.0, 1.0);
                float3 _9886 = _2820._m0[_9821].xyz * ((((_9850 * _9850) * _9873) * _9873) / fast::max(_9841, 9.9999997473787516355514526367188e-05));
                float3 _12788;
                if (_3517)
                {
                    float _12698;
                    do
                    {
                        uint _9924 = uint(_288._m21.z);
                        if (_9821 < _9924)
                        {
                            float _9946 = _288._m26[_9821].z * fast::max((_288._m15[_9821] * float4(in.m_2793, 1.0)).w, 0.0);
                            float4 _9970 = _288._m15[_9821] * float4((in.m_2793 + (_3512 * (_9946 * _288._m25.x))) + (_9855 * (_9946 * _288._m25.y)), 1.0);
                            float _9972 = _9970.w;
                            if (_9972 <= 0.0)
                            {
                                _12698 = 1.0;
                                break;
                            }
                            float3 _9981 = _9970.xyz / float3(_9972);
                            float _9983 = _9981.x;
                            bool _9984 = _9983 < 0.0;
                            bool _9991;
                            if (!_9984)
                            {
                                _9991 = _9983 > 1.0;
                            }
                            else
                            {
                                _9991 = _9984;
                            }
                            bool _9998;
                            if (!_9991)
                            {
                                _9998 = _9981.y < 0.0;
                            }
                            else
                            {
                                _9998 = _9991;
                            }
                            bool _10005;
                            if (!_9998)
                            {
                                _10005 = _9981.y > 1.0;
                            }
                            else
                            {
                                _10005 = _9998;
                            }
                            bool _10012;
                            if (!_10005)
                            {
                                _10012 = _9981.z > 1.0;
                            }
                            else
                            {
                                _10012 = _10005;
                            }
                            if (_10012)
                            {
                                _12698 = 1.0;
                                break;
                            }
                            float _10018 = _9981.z;
                            float2 _10191 = _288._m26[_9821].xy + (_9981.xy * _288._m23.zw);
                            float2 _10204 = _288._m22.xy * 0.5;
                            float4 _10217 = float4(_288._m26[_9821].xy + _10204, (_288._m26[_9821].xy + _288._m23.zw) - _10204);
                            float _12696;
                            do
                            {
                                int _10234 = int(_288._m25.z);
                                if (_10234 > 0)
                                {
                                    float2 _10268 = _288._m22.xy * _288._m25.w;
                                    float _10270 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _288._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _10278 = 1.0 / float(_10234);
                                    float _12694;
                                    float _12695;
                                    float2 _12697;
                                    _12697 = float2(cos(_10270), sin(_10270));
                                    _12695 = 0.0;
                                    _12694 = 0.0;
                                    for (int _12693 = 0; _12693 < _10234; )
                                    {
                                        float _10289 = (float(_12693) + 0.5) * _10278;
                                        float2 _10293 = _12697 * sqrt(_10289);
                                        float _10296 = 1.0 - (0.5 * _10289);
                                        _12697 = float2((_12697.x * (-0.7373688220977783203125)) - (_12697.y * 0.675490319728851318359375), (_12697.x * 0.675490319728851318359375) + (_12697.y * (-0.7373688220977783203125)));
                                        _12695 += _10296;
                                        _12694 += (_10296 * spvDepthCast(_308).sample_compare(_308Smplr, float3(fast::clamp(_10191 + (_10293 * _10268), _10217.xy, _10217.zw), _10018).xy, _10018));
                                        _12693++;
                                        continue;
                                    }
                                    _12696 = _12694 / _12695;
                                    break;
                                }
                                float _12692;
                                do
                                {
                                    int _10382 = int(_288._m22.z);
                                    if (_10382 <= 0)
                                    {
                                        float2 _10392 = fast::clamp(_10191, _10217.xy, _10217.zw);
                                        _12692 = spvDepthCast(_308).sample_compare(_308Smplr, float3(_10392, _10018).xy, _10018);
                                        break;
                                    }
                                    float2 _10405 = (_10191 / _288._m22.xy) + float2(0.5);
                                    float2 _10406 = floor(_10405);
                                    float2 _10411 = _10405 - _10406;
                                    float2 _10414 = _10406 - float2(0.5);
                                    bool _10418 = _10382 == 1;
                                    if (_10418)
                                    {
                                        float2 _10421 = _10411 * 2.0;
                                        _10366[0] = float2(3.0) - _10421;
                                        _10366[1] = float2(1.0) + _10421;
                                        _10367[0] = ((float2(2.0) - _10411) / _10366[0]) - float2(1.0);
                                        _10367[1] = (_10411 / _10366[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _10448 = _10411 * 3.0;
                                        _10366[0] = float2(4.0) - _10448;
                                        _10366[1] = float2(7.0);
                                        _10366[2] = float2(1.0) + _10448;
                                        _10367[0] = ((float2(3.0) - (_10411 * 2.0)) / _10366[0]) - float2(2.0);
                                        _10367[1] = (float2(3.0) + _10411) / _10366[1];
                                        _10367[2] = (_10411 / _10366[2]) + float2(2.0);
                                    }
                                    int _13116 = _10418 ? 2 : 3;
                                    int _12682;
                                    float _12685;
                                    _12685 = 0.0;
                                    _12682 = 0;
                                    float _12691;
                                    for (; _12682 < _13116; _12685 = _12691, _12682++)
                                    {
                                        _12691 = _12685;
                                        for (int _12688 = 0; _12688 < _13116; )
                                        {
                                            _12691 += ((_10366[_12688].x * _10366[_12682].y) * spvDepthCast(_308).sample_compare(_308Smplr, float3(fast::clamp(_288._m22.xy * (_10414 + float2(_10367[_12688].x, _10367[_12682].y)), _10217.xy, _10217.zw), _10018).xy, _10018));
                                            _12688++;
                                            continue;
                                        }
                                    }
                                    _12692 = _12685 * (_10418 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _12696 = _12692;
                                break;
                            } while(false);
                            _12698 = _12696;
                            break;
                        }
                        uint _10030 = _9821 - _9924;
                        if (_10030 >= uint(_288._m21.w))
                        {
                            _12698 = 1.0;
                            break;
                        }
                        float _10051 = _288._m27[_10030].w * length(in.m_2793 - _288._m27[_10030].xyz);
                        float3 _10069 = ((in.m_2793 + (_3512 * (_10051 * _288._m25.x))) + (_9855 * (_10051 * _288._m25.y))) - _288._m27[_10030].xyz;
                        float3 _10071 = abs(_10069);
                        float _10073 = _10071.x;
                        float _10075 = _10071.y;
                        bool _10076 = _10073 >= _10075;
                        bool _10084;
                        if (_10076)
                        {
                            _10084 = _10073 >= _10071.z;
                        }
                        else
                        {
                            _10084 = _10076;
                        }
                        float _12662;
                        int _12664;
                        if (_10084)
                        {
                            _12664 = (_10069.x > 0.0) ? 0 : 1;
                            _12662 = _10073;
                        }
                        else
                        {
                            float _10096 = _10071.z;
                            bool _10097 = _10075 >= _10096;
                            int _12665;
                            if (_10097)
                            {
                                _12665 = (_10069.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _12665 = (_10069.z > 0.0) ? 4 : 5;
                            }
                            _12664 = _12665;
                            _12662 = _10097 ? _10075 : _10096;
                        }
                        if (_12662 <= 0.0)
                        {
                            _12698 = 1.0;
                            break;
                        }
                        float2 _10134 = float2(dot(_10069, _1209[_12664]), dot(_10069, _1218[_12664])) / float2(_12662 * _288._m24.z);
                        float _10141 = _288._m28[_10030].z + (_288._m28[_10030].w / _12662);
                        if (_10141 > 1.0)
                        {
                            _12698 = 1.0;
                            break;
                        }
                        float2 _10159 = _288._m28[_10030].xy + (float2(float(spvSMod(_12664, 3)), float(_12664 / 3)) * _288._m24.xy);
                        float2 _10554 = _10159 + (float2(0.5 + (0.5 * _10134.x), 0.5 - (0.5 * _10134.y)) * _288._m24.xy);
                        float2 _10567 = _288._m22.xy * 0.5;
                        float4 _10580 = float4(_10159 + _10567, (_10159 + _288._m24.xy) - _10567);
                        float _12680;
                        do
                        {
                            int _10597 = int(_288._m25.z);
                            if (_10597 > 0)
                            {
                                float2 _10631 = _288._m22.xy * _288._m25.w;
                                float _10633 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _288._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _10641 = 1.0 / float(_10597);
                                float _12678;
                                float _12679;
                                float2 _12681;
                                _12681 = float2(cos(_10633), sin(_10633));
                                _12679 = 0.0;
                                _12678 = 0.0;
                                for (int _12677 = 0; _12677 < _10597; )
                                {
                                    float _10652 = (float(_12677) + 0.5) * _10641;
                                    float2 _10656 = _12681 * sqrt(_10652);
                                    float _10659 = 1.0 - (0.5 * _10652);
                                    _12681 = float2((_12681.x * (-0.7373688220977783203125)) - (_12681.y * 0.675490319728851318359375), (_12681.x * 0.675490319728851318359375) + (_12681.y * (-0.7373688220977783203125)));
                                    _12679 += _10659;
                                    _12678 += (_10659 * spvDepthCast(_308).sample_compare(_308Smplr, float3(fast::clamp(_10554 + (_10656 * _10631), _10580.xy, _10580.zw), _10141).xy, _10141));
                                    _12677++;
                                    continue;
                                }
                                _12680 = _12678 / _12679;
                                break;
                            }
                            float _12676;
                            do
                            {
                                int _10745 = int(_288._m22.z);
                                if (_10745 <= 0)
                                {
                                    _12676 = spvDepthCast(_308).sample_compare(_308Smplr, float3(fast::clamp(_10554, _10580.xy, _10580.zw), _10141).xy, _10141);
                                    break;
                                }
                                float2 _10768 = (_10554 / _288._m22.xy) + float2(0.5);
                                float2 _10769 = floor(_10768);
                                float2 _10774 = _10768 - _10769;
                                float2 _10777 = _10769 - float2(0.5);
                                bool _10781 = _10745 == 1;
                                if (_10781)
                                {
                                    float2 _10784 = _10774 * 2.0;
                                    _10729[0] = float2(3.0) - _10784;
                                    _10729[1] = float2(1.0) + _10784;
                                    _10730[0] = ((float2(2.0) - _10774) / _10729[0]) - float2(1.0);
                                    _10730[1] = (_10774 / _10729[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _10811 = _10774 * 3.0;
                                    _10729[0] = float2(4.0) - _10811;
                                    _10729[1] = float2(7.0);
                                    _10729[2] = float2(1.0) + _10811;
                                    _10730[0] = ((float2(3.0) - (_10774 * 2.0)) / _10729[0]) - float2(2.0);
                                    _10730[1] = (float2(3.0) + _10774) / _10729[1];
                                    _10730[2] = (_10774 / _10729[2]) + float2(2.0);
                                }
                                int _13119 = _10781 ? 2 : 3;
                                int _12666;
                                float _12669;
                                _12669 = 0.0;
                                _12666 = 0;
                                float _12675;
                                for (; _12666 < _13119; _12669 = _12675, _12666++)
                                {
                                    _12675 = _12669;
                                    for (int _12672 = 0; _12672 < _13119; )
                                    {
                                        _12675 += ((_10729[_12672].x * _10729[_12666].y) * spvDepthCast(_308).sample_compare(_308Smplr, float3(fast::clamp(_288._m22.xy * (_10777 + float2(_10730[_12672].x, _10730[_12666].y)), _10580.xy, _10580.zw), _10141).xy, _10141));
                                        _12672++;
                                        continue;
                                    }
                                }
                                _12676 = _12669 * (_10781 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _12680 = _12676;
                            break;
                        } while(false);
                        _12698 = _12680;
                        break;
                    } while(false);
                    _12788 = _9886 * _12698;
                }
                else
                {
                    _12788 = _9886;
                }
                float3 _4172 = fast::normalize(_9855 + _3501);
                float _4177 = fast::clamp(dot(_12457, _9855), 0.0, 1.0);
                float _4182 = fast::clamp(dot(_12457, _4172), 0.0, 1.0);
                float3 _10916 = _3845 + (_8746 * powr(1.0 - fast::clamp(dot(_3501, _4172), 0.0, 1.0), 5.0));
                float _10930 = ((_4182 * _4182) * _8761) + 1.0;
                _4220 = _12790 + (((((float3(1.0) - _10916) * _3839) + ((_10916 * ((_8756 / ((3.1415927410125732421875 * _10930) * _10930)) * (0.5 / fast::max((_4177 * _8787) + (_12500 * sqrt(((_4177 * _4177) * _8783) + _8756)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _4177) * _12788);
            }
            _12853 = _12790;
        }
        else
        {
            _12853 = _4069;
        }
        _12849 = _12853;
    }
    float4 _4237 = _4232.sample(_1749, _3174);
    float _4255 = -length(_3500);
    float _12907;
    if (_288._m9.w != 0.0)
    {
        float _4279 = _288._m9.w * (in.m_2793 - _288._m6.xyz).y;
        float _12904;
        if (abs(_4279) < 9.9999997473787516355514526367188e-05)
        {
            _12904 = 1.0 - (0.5 * _4279);
        }
        else
        {
            _12904 = (1.0 - exp(fast::min(-_4279, 60.0))) / _4279;
        }
        _12907 = 1.0 - exp((_4255 * (_288._m7.w * exp(fast::min((-_288._m9.w) * (_288._m6.y - _288._m6.w), 30.0)))) * _12904);
    }
    else
    {
        _12907 = 1.0 - exp(_4255 * _288._m7.w);
    }
    float3 _4330 = mix(mix(_12849, _12438, float3(_2099._m1.y)) + ((_2099._m5.xyz * _4237.xyz) * (float3(1.0) + in.m_3514.yzw)), _288._m7.xyz, float3(_12907));
    float3 _12908;
    if (_288._m33.w > 0.5)
    {
        _12908 = _4330 / (float3(1.0) + _4330);
    }
    else
    {
        _12908 = _4330;
    }
    out.m_4342 = float4(_12908, (in.m_3193.w * _2099._m0.w) * _11482.w);
    float2 _12909;
    do
    {
        if (in.m_4352.w <= 0.0)
        {
            _12909 = float2(0.0);
            break;
        }
        _12909 = ((in.m_4352.xy / float2(in.m_4352.w)) - (in.m_4351.xy / float2(in.m_4351.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_4350 = _12909;
    return out;
}

