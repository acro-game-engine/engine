// Generated from mesh_paint_mask.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: b3878f276edb613b
// glsl-fnv1a64: 10e7c9d13b14d0cb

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

struct _258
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

struct _1383
{
    uint _m0[1];
};

struct _2090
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

struct _2774
{
    float4 _m0[1024];
};

struct _2808
{
    float4 _m0[1024];
};

struct _2816
{
    float4 _m0[1024];
};

struct _2910
{
    uint4 _m0[1024];
};

struct _2931
{
    uint4 _m0[1024];
};

constant float3 _11316 = {};
constant float2 _11354 = {};
constant float4 _11369 = {};

constant spvUnsafeArray<float3, 4> _864 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1181 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1190 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int4, 6> _1802 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });

struct fragment_main_out
{
    float4 m_4288 [[color(0)]];
    float2 m_4296 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_2783 [[user(locn0)]];
    float3 m_2161 [[user(locn1)]];
    float2 m_3150 [[user(locn2)]];
    float4 m_3183 [[user(locn3)]];
    float3 m_2195 [[user(locn4)]];
    float4 m_3526 [[user(locn5)]];
    float4 m_4297 [[user(locn6)]];
    float4 m_4298 [[user(locn7)]];
    float4 m_2166 [[user(locn8)]];
    float4 m_3216 [[user(locn9)]];
    float4 m_3794 [[user(locn10)]];
    float3 m_2301 [[user(locn11)]];
    float3 m_2303 [[user(locn12)]];
    float3 m_2305 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _2090& _2092 [[buffer(2)]], constant _2774& _2776 [[buffer(3)]], constant _2808& _2810 [[buffer(4)]], constant _2816& _2818 [[buffer(5)]], constant _2910& _2912 [[buffer(6)]], constant _2931& _2933 [[buffer(7)]], constant _258& _260 [[buffer(15)]], const device _1383& _1385 [[buffer(22)]], texture2d<float> _280 [[texture(0)]], texture2d<float> _3174 [[texture(1)]], texture2d<float> _3605 [[texture(2)]], texture2d<float> _2558 [[texture(3)]], texture2d<float> _3097 [[texture(4)]], texture2d<float> _4175 [[texture(5)]], texture2d<float> _1740 [[texture(6)]], texture2d<float> _1846 [[texture(7)]], sampler _280Smplr [[sampler(0)]], sampler _1742 [[sampler(1)]], sampler _1848 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _3164 = float2(dot(_2092._m2.xy, in.m_3150) + _2092._m2.z, dot(_2092._m3.xy, in.m_3150) + _2092._m3.z);
    bool _3168 = _2092._m7.x > 0.0;
    float4 _11285;
    float3 _11303;
    float3 _11323;
    float2 _11342;
    float4 _11361;
    float2 _11386;
    float4 _11406;
    float2 _11433;
    float4 _11455;
    if (_3168)
    {
        float3 _4425 = fast::normalize(transpose(float3x3(in.m_2301, in.m_2303, in.m_2305)) * fast::normalize(in.m_2161));
        float3 _4431 = fast::max(abs(_4425) - float3(0.5), float3(0.0));
        float3 _4434 = _4431 * _4431;
        float3 _4446 = _4434 / float3(fast::max((_4434.x + _4434.y) + _4434.z, 9.9999999392252902907785028219223e-09));
        float3 _4449 = in.m_2195 * _2092._m7.x;
        float3 _4451 = dfdx(in.m_2195);
        float3 _4453 = _4451 * _2092._m7.x;
        float3 _4455 = dfdy(in.m_2195);
        float3 _4457 = _4455 * _2092._m7.x;
        bool _4516 = (_2092._m7.y > 0.5) && (_2092._m7.y < 1.5);
        float2 _11273;
        if (_4516)
        {
            _11273 = _4449.yz;
        }
        else
        {
            _11273 = float2(_4449.z, -_4449.y);
        }
        float2 _4465 = _11273 + _2092._m7.zw;
        bool _4533 = _2092._m7.y > 1.5;
        float2 _11274;
        if (_4533)
        {
            _11274 = _4449.zx;
        }
        else
        {
            _11274 = _4449.xz;
        }
        float2 _4470 = _11274 + _2092._m7.zw;
        float2 _11275;
        if (_4516)
        {
            _11275 = _4449.yx;
        }
        else
        {
            _11275 = float2(_4449.x, -_4449.y);
        }
        float2 _4475 = _11275 + _2092._m7.zw;
        float2 _11276;
        if (_4516)
        {
            _11276 = _4453.yz;
        }
        else
        {
            _11276 = float2(_4453.z, -_4453.y);
        }
        float2 _11277;
        if (_4516)
        {
            _11277 = _4457.yz;
        }
        else
        {
            _11277 = float2(_4457.z, -_4457.y);
        }
        float4 _4486 = float4(_11276, _11277);
        float2 _11278;
        if (_4533)
        {
            _11278 = _4453.zx;
        }
        else
        {
            _11278 = _4453.xz;
        }
        float2 _11279;
        if (_4533)
        {
            _11279 = _4457.zx;
        }
        else
        {
            _11279 = _4457.xz;
        }
        float4 _4497 = float4(_11278, _11279);
        float2 _11280;
        if (_4516)
        {
            _11280 = _4453.yx;
        }
        else
        {
            _11280 = float2(_4453.x, -_4453.y);
        }
        float2 _11281;
        if (_4516)
        {
            _11281 = _4457.yx;
        }
        else
        {
            _11281 = float2(_4457.x, -_4457.y);
        }
        float4 _4508 = float4(_11280, _11281);
        float _4672 = _4446.x;
        float4 _11282;
        if (_4672 > 0.0)
        {
            _11282 = _3174.sample(_1742, _4465, gradient2d(_4486.xy, _4486.zw)) * _4672;
        }
        else
        {
            _11282 = float4(0.0);
        }
        float _4691 = _4446.y;
        float4 _11283;
        if (_4691 > 0.0)
        {
            _11283 = _11282 + (_3174.sample(_1742, _4470, gradient2d(_4497.xy, _4497.zw)) * _4691);
        }
        else
        {
            _11283 = _11282;
        }
        float _4710 = _4446.z;
        float4 _11284;
        if (_4710 > 0.0)
        {
            _11284 = _11283 + (_3174.sample(_1742, _4475, gradient2d(_4508.xy, _4508.zw)) * _4710);
        }
        else
        {
            _11284 = _11283;
        }
        _11455 = _4508;
        _11433 = _4475;
        _11406 = _4497;
        _11386 = _4470;
        _11361 = _4486;
        _11342 = _4465;
        _11323 = _4446;
        _11303 = _4425;
        _11285 = _11284;
    }
    else
    {
        _11455 = _11369;
        _11433 = _11354;
        _11406 = _11369;
        _11386 = _11354;
        _11361 = _11369;
        _11342 = _11354;
        _11323 = _11316;
        _11303 = _11316;
        _11285 = _3174.sample(_1742, _3164);
    }
    if ((_2092._m0.w * _11285.w) < _2092._m6.x)
    {
        discard_fragment();
    }
    float3 _3220 = ((in.m_3183.xyz * _2092._m0.xyz) * _11285.xyz) * in.m_3216.xyz;
    float3 _11288;
    if (_2092._m1.x > 0.5)
    {
        float2 _3235 = floor(in.m_2783.xz * float2(0.5));
        _11288 = _3220 * ((mod(abs(_3235.x + _3235.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _11288 = _3220;
    }
    float3 _11660;
    float _12249;
    float2 _12323;
    if (_2092._m3.w > 0.5)
    {
        float3 _4787;
        float2 _4794;
        float _11286;
        do
        {
            float3 _4758 = float4(_2092._m2.w, _2092._m3.w, 0.0, 0.0).xyy;
            float3 _4761 = floor(_4758 * float3(1.52587890625e-05));
            float3 _4766 = _4758 - (_4761 * 65536.0);
            float3 _4769 = floor(_4766 * float3(0.00390625));
            float3 _4777 = _4766 - (_4769 * 256.0);
            _4787 = (float3(_4777.x, _4769.x, _4761.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _4794 = float2(_4777.y, _4769.y) * float2(0.0039215688593685626983642578125);
            float _4797 = _4761.y - 128.0;
            float _4803 = floor(_4797 * 0.03125) * 0.3333333432674407958984375;
            float3 _4809 = fast::normalize(in.m_2161);
            float _4813 = dot(_4809, in.m_2166.xyz);
            float _4825 = (_4813 / fast::max(length(in.m_2166.xyz - (_4809 * _4813)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _4825) < (-2.0))
            {
                _11286 = 0.0;
                break;
            }
            float3 _4833 = in.m_2195 * (4.0 * exp2(mod(_4797, 32.0) * 0.3333333432674407958984375));
            float3 _4877 = floor(_4833);
            float3 _4880 = _4833 - _4877;
            float3 _4888 = (_4880 * _4880) * (float3(3.0) - (_4880 * 2.0));
            uint3 _4955 = uint3(int3(_4877));
            uint _4968 = (((_4955.x * 1597334677u) ^ (_4955.y * 3812015801u)) ^ (_4955.z * 2798796415u)) * 1597334677u;
            uint3 _4983 = uint3(int3(_4877 + float3(1.0, 0.0, 0.0)));
            uint _4996 = (((_4983.x * 1597334677u) ^ (_4983.y * 3812015801u)) ^ (_4983.z * 2798796415u)) * 1597334677u;
            float _4897 = _4888.x;
            uint3 _5011 = uint3(int3(_4877 + float3(0.0, 1.0, 0.0)));
            uint _5024 = (((_5011.x * 1597334677u) ^ (_5011.y * 3812015801u)) ^ (_5011.z * 2798796415u)) * 1597334677u;
            uint3 _5039 = uint3(int3(_4877 + float3(1.0, 1.0, 0.0)));
            uint _5052 = (((_5039.x * 1597334677u) ^ (_5039.y * 3812015801u)) ^ (_5039.z * 2798796415u)) * 1597334677u;
            float _4913 = _4888.y;
            uint3 _5067 = uint3(int3(_4877 + float3(0.0, 0.0, 1.0)));
            uint _5080 = (((_5067.x * 1597334677u) ^ (_5067.y * 3812015801u)) ^ (_5067.z * 2798796415u)) * 1597334677u;
            uint3 _5095 = uint3(int3(_4877 + float3(1.0, 0.0, 1.0)));
            uint _5108 = (((_5095.x * 1597334677u) ^ (_5095.y * 3812015801u)) ^ (_5095.z * 2798796415u)) * 1597334677u;
            uint3 _5123 = uint3(int3(_4877 + float3(0.0, 1.0, 1.0)));
            uint _5136 = (((_5123.x * 1597334677u) ^ (_5123.y * 3812015801u)) ^ (_5123.z * 2798796415u)) * 1597334677u;
            uint3 _5151 = uint3(int3(_4877 + float3(1.0)));
            uint _5164 = (((_5151.x * 1597334677u) ^ (_5151.y * 3812015801u)) ^ (_5151.z * 2798796415u)) * 1597334677u;
            float3 _4839 = (_4833 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _5190 = floor(_4839);
            float3 _5193 = _4839 - _5190;
            float3 _5201 = (_5193 * _5193) * (float3(3.0) - (_5193 * 2.0));
            uint3 _5268 = uint3(int3(_5190));
            uint _5281 = (((_5268.x * 1597334677u) ^ (_5268.y * 3812015801u)) ^ (_5268.z * 2798796415u)) * 1597334677u;
            uint3 _5296 = uint3(int3(_5190 + float3(1.0, 0.0, 0.0)));
            uint _5309 = (((_5296.x * 1597334677u) ^ (_5296.y * 3812015801u)) ^ (_5296.z * 2798796415u)) * 1597334677u;
            float _5210 = _5201.x;
            uint3 _5324 = uint3(int3(_5190 + float3(0.0, 1.0, 0.0)));
            uint _5337 = (((_5324.x * 1597334677u) ^ (_5324.y * 3812015801u)) ^ (_5324.z * 2798796415u)) * 1597334677u;
            uint3 _5352 = uint3(int3(_5190 + float3(1.0, 1.0, 0.0)));
            uint _5365 = (((_5352.x * 1597334677u) ^ (_5352.y * 3812015801u)) ^ (_5352.z * 2798796415u)) * 1597334677u;
            float _5226 = _5201.y;
            uint3 _5380 = uint3(int3(_5190 + float3(0.0, 0.0, 1.0)));
            uint _5393 = (((_5380.x * 1597334677u) ^ (_5380.y * 3812015801u)) ^ (_5380.z * 2798796415u)) * 1597334677u;
            uint3 _5408 = uint3(int3(_5190 + float3(1.0, 0.0, 1.0)));
            uint _5421 = (((_5408.x * 1597334677u) ^ (_5408.y * 3812015801u)) ^ (_5408.z * 2798796415u)) * 1597334677u;
            uint3 _5436 = uint3(int3(_5190 + float3(0.0, 1.0, 1.0)));
            uint _5449 = (((_5436.x * 1597334677u) ^ (_5436.y * 3812015801u)) ^ (_5436.z * 2798796415u)) * 1597334677u;
            uint3 _5464 = uint3(int3(_5190 + float3(1.0)));
            uint _5477 = (((_5464.x * 1597334677u) ^ (_5464.y * 3812015801u)) ^ (_5464.z * 2798796415u)) * 1597334677u;
            float _4844 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _4803);
            float _4848 = ((mix(mix(mix(float((_4968 ^ (_4968 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_4996 ^ (_4996 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4897), mix(float((_5024 ^ (_5024 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5052 ^ (_5052 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4897), _4913), mix(mix(float((_5080 ^ (_5080 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5108 ^ (_5108 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4897), mix(float((_5136 ^ (_5136 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5164 ^ (_5164 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _4897), _4913), _4888.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_5281 ^ (_5281 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5309 ^ (_5309 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5210), mix(float((_5337 ^ (_5337 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5365 ^ (_5365 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5210), _5226), mix(mix(float((_5393 ^ (_5393 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5421 ^ (_5421 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5210), mix(float((_5449 ^ (_5449 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_5477 ^ (_5477 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _5210), _5226), _5201.z) * 0.3499999940395355224609375)) - 0.5;
            _11286 = smoothstep(-_4844, _4844, (_4825 + (-24.450000762939453125)) + (_4848 * mix(0.800000011920928955078125, 2.2000000476837158203125, _4803)));
            break;
        } while(false);
        _12323 = _4794;
        _12249 = _11286;
        _11660 = mix(_11288, (in.m_3183.xyz * _4787) * mix(float3(1.0), _11285.xyz * 2.0, float3(0.5)), float3(_11286));
    }
    else
    {
        _12323 = float2(0.0);
        _12249 = 0.0;
        _11660 = _11288;
    }
    float3 _3277 = fast::normalize(in.m_2161);
    bool _3281 = _2092._m6.w < (-0.5);
    float3 _11292;
    float3 _11300;
    float4 _12132;
    if (_3281)
    {
        float4 _3291 = _3097.sample(_1742, in.m_3150);
        float3 _3301 = in.m_2166.xyz - (_3277 * dot(_3277, in.m_2166.xyz));
        float3 _11291;
        if (dot(_3301, _3301) > 9.9999999600419720025001879548654e-13)
        {
            float3 _3310 = fast::normalize(_3301);
            _11291 = fast::normalize(((_3310 * ((_3291.x * 2.0) - 1.0)) + ((cross(_3277, _3310) * ((in.m_2166.w < 0.0) ? (-1.0) : 1.0)) * ((_3291.y * 2.0) - 1.0))) + (_3277 * ((_3291.z * 2.0) - 1.0)));
        }
        else
        {
            _11291 = _3277;
        }
        float3 _11318;
        if (_3168)
        {
            _11318 = fast::normalize(transpose(float3x3(in.m_2301, in.m_2303, in.m_2305)) * _11291);
        }
        else
        {
            _11318 = _11303;
        }
        _12132 = _3291;
        _11300 = _11318;
        _11292 = _11291;
    }
    else
    {
        _12132 = float4(0.5, 0.5, 1.0, 1.0);
        _11300 = _11303;
        _11292 = _3277;
    }
    bool _3366 = _2092._m6.y > 0.5;
    float3 _11478;
    if (_3366 && _3168)
    {
        bool _5524 = (_2092._m7.y > 0.5) && (_2092._m7.y < 1.5);
        float3 _5527 = sign(_11300 + float3(9.9999999747524270787835121154785e-07));
        float3 _11424;
        if (_11323.x > 0.0)
        {
            bool3 _5533 = bool3(_5524);
            float3 _5534 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _5533);
            float3 _5537 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _5533);
            float3 _5542 = float3(_5527.x, 0.0, 0.0);
            float4 _5655 = _2558.sample(_1742, _11342, gradient2d(_11361.xy, _11361.zw));
            float3 _11374;
            if (_2092._m6.z > 0.5)
            {
                float2 _11373;
                if (_2092._m6.z > 1.5)
                {
                    _11373 = _5655.xw;
                }
                else
                {
                    _11373 = _5655.xy;
                }
                float2 _5717 = (_11373 * 2.0) - float2(1.0);
                _11374 = float3(_5717, sqrt(fast::clamp(1.0 - dot(_5717, _5717), 0.0, 1.0)));
            }
            else
            {
                _11374 = (_5655.xyz * 2.0) - float3(1.0);
            }
            float2 _5739 = _11374.xy * _2092._m4.z;
            float3 _10990 = _11374;
            _10990.x = _5739.x;
            _10990.y = _5739.y;
            float3 _5667 = float3(dot(_11300, _5534), dot(_11300, _5537), dot(_11300, _5542)) + float3(0.0, 0.0, 1.0);
            float3 _5669 = _10990 * float3(-1.0, -1.0, 1.0);
            float3 _5680 = ((_5667 * dot(_5667, _5669)) / float3(_5667.z)) - _5669;
            _11424 = (((_5534 * _5680.x) + (_5537 * _5680.y)) + (_5542 * _5680.z)) * _11323.x;
        }
        else
        {
            _11424 = float3(0.0);
        }
        float3 _11473;
        if (_11323.y > 0.0)
        {
            bool3 _5558 = bool3(_2092._m7.y > 1.5);
            float3 _5559 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _5558);
            float3 _5563 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _5558);
            float3 _5568 = float3(0.0, _5527.y, 0.0);
            float4 _5760 = _2558.sample(_1742, _11386, gradient2d(_11406.xy, _11406.zw));
            float3 _11418;
            if (_2092._m6.z > 0.5)
            {
                float2 _11417;
                if (_2092._m6.z > 1.5)
                {
                    _11417 = _5760.xw;
                }
                else
                {
                    _11417 = _5760.xy;
                }
                float2 _5822 = (_11417 * 2.0) - float2(1.0);
                _11418 = float3(_5822, sqrt(fast::clamp(1.0 - dot(_5822, _5822), 0.0, 1.0)));
            }
            else
            {
                _11418 = (_5760.xyz * 2.0) - float3(1.0);
            }
            float2 _5844 = _11418.xy * _2092._m4.z;
            float3 _11001 = _11418;
            _11001.x = _5844.x;
            _11001.y = _5844.y;
            float3 _5772 = float3(dot(_11300, _5559), dot(_11300, _5563), dot(_11300, _5568)) + float3(0.0, 0.0, 1.0);
            float3 _5774 = _11001 * float3(-1.0, -1.0, 1.0);
            float3 _5785 = ((_5772 * dot(_5772, _5774)) / float3(_5772.z)) - _5774;
            _11473 = _11424 + ((((_5559 * _5785.x) + (_5563 * _5785.y)) + (_5568 * _5785.z)) * _11323.y);
        }
        else
        {
            _11473 = _11424;
        }
        float3 _11474;
        if (_11323.z > 0.0)
        {
            bool3 _5583 = bool3(_5524);
            float3 _5584 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _5583);
            float3 _5587 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _5583);
            float3 _5592 = float3(0.0, 0.0, _5527.z);
            float4 _5865 = _2558.sample(_1742, _11433, gradient2d(_11455.xy, _11455.zw));
            float3 _11467;
            if (_2092._m6.z > 0.5)
            {
                float2 _11466;
                if (_2092._m6.z > 1.5)
                {
                    _11466 = _5865.xw;
                }
                else
                {
                    _11466 = _5865.xy;
                }
                float2 _5927 = (_11466 * 2.0) - float2(1.0);
                _11467 = float3(_5927, sqrt(fast::clamp(1.0 - dot(_5927, _5927), 0.0, 1.0)));
            }
            else
            {
                _11467 = (_5865.xyz * 2.0) - float3(1.0);
            }
            float2 _5949 = _11467.xy * _2092._m4.z;
            float3 _11012 = _11467;
            _11012.x = _5949.x;
            _11012.y = _5949.y;
            float3 _5877 = float3(dot(_11300, _5584), dot(_11300, _5587), dot(_11300, _5592)) + float3(0.0, 0.0, 1.0);
            float3 _5879 = _11012 * float3(-1.0, -1.0, 1.0);
            float3 _5890 = ((_5877 * dot(_5877, _5879)) / float3(_5877.z)) - _5879;
            _11474 = _11473 + ((((_5584 * _5890.x) + (_5587 * _5890.y)) + (_5592 * _5890.z)) * _11323.z);
        }
        else
        {
            _11474 = _11473;
        }
        float3 _5613 = cross(in.m_2301, in.m_2303);
        _11478 = fast::normalize((float3x3(cross(in.m_2303, in.m_2305), cross(in.m_2305, in.m_2301), _5613) * _11474) * ((dot(_5613, in.m_2305) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _11479;
        if (_3366)
        {
            float3 _3387 = in.m_2166.xyz - (_11292 * dot(_11292, in.m_2166.xyz));
            float3 _11480;
            if (dot(_3387, _3387) > 9.9999999600419720025001879548654e-13)
            {
                float3 _3395 = fast::normalize(_3387);
                float4 _3410 = _2558.sample(_1742, _3164);
                float3 _11295;
                if (_2092._m6.z > 0.5)
                {
                    float2 _11294;
                    if (_2092._m6.z > 1.5)
                    {
                        _11294 = _3410.xw;
                    }
                    else
                    {
                        _11294 = _3410.xy;
                    }
                    float2 _3431 = (_11294 * 2.0) - float2(1.0);
                    _11295 = float3(_3431, sqrt(fast::clamp(1.0 - dot(_3431, _3431), 0.0, 1.0)));
                }
                else
                {
                    _11295 = (_3410.xyz * 2.0) - float3(1.0);
                }
                float2 _3453 = _11295.xy * _2092._m4.z;
                _11480 = fast::normalize(((_3395 * _3453.x) + ((cross(_11292, _3395) * ((in.m_2166.w < 0.0) ? (-1.0) : 1.0)) * _3453.y)) + (_11292 * _11295.z));
            }
            else
            {
                _11480 = _11292;
            }
            _11479 = _11480;
        }
        else
        {
            _11479 = _11292;
        }
        _11478 = _11479;
    }
    bool _3476 = _2092._m5.w > 0.5;
    float _11475;
    if (_3476)
    {
        _11475 = fast::clamp(_2092._m1.z, 0.0, 1.0);
    }
    else
    {
        _11475 = 0.0;
    }
    bool _3494;
    if (_3476)
    {
        _3494 = !gl_FrontFacing;
    }
    else
    {
        _3494 = _3476;
    }
    float3 _11590;
    if (_3494 && (_11475 <= 0.0))
    {
        _11590 = -_11478;
    }
    else
    {
        _11590 = _11478;
    }
    float3 _3506 = fast::normalize(_260._m4.xyz);
    float3 _3512 = _260._m6.xyz - in.m_2783;
    float3 _3513 = fast::normalize(_3512);
    float3 _3518 = fast::normalize(_3506 + _3513);
    float3 _3524 = _3277 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _3529 = in.m_3526.x > 0.5;
    float3 _12390;
    float _12442;
    if ((_260._m5.w > 0.5) && _3529)
    {
        float _5991;
        float _11558;
        float3 _11559;
        do
        {
            int _5983 = int(_260._m21.x);
            _5991 = dot(_260._m20.xyz, in.m_2783) + _260._m20.w;
            int _11481;
            _11481 = 0;
            for (;;)
            {
                bool _5997 = _11481 < (_5983 - 1);
                bool _6005;
                if (_5997)
                {
                    _6005 = _5991 > _260._m16[_11481];
                }
                else
                {
                    _6005 = _5997;
                }
                if (_6005)
                {
                    _11481++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_5991 > _260._m16[_11481])
            {
                _11559 = float3(1.0);
                _11558 = 1.0;
                break;
            }
            float _6126;
            bool _6127;
            float _6023 = dot(_3524, _3506);
            float _6029 = sqrt(fast::max(1.0 - (_6023 * _6023), 0.0));
            float _11483;
            do
            {
                _6126 = _260._m25.z;
                _6127 = _6126 <= 0.0;
                if (_6127)
                {
                    _11483 = _260._m22.z;
                    break;
                }
                _11483 = fast::max(_260._m25.w * (length(float3(_260._m14[_11481][0].x, _260._m14[_11481][1].x, _260._m14[_11481][2].x)) / length(float3(_260._m14[0][0].x, _260._m14[0][1].x, _260._m14[0][2].x))), fast::min(_260._m25.w, 1.0));
                break;
            } while(false);
            float _11501;
            do
            {
                float4 _6184 = _260._m14[_11481] * float4(in.m_2783 + (_3524 * (_260._m18[_11481] * (1.0 + (_11483 * _6029)))), 1.0);
                float _6187 = _6184.x;
                bool _6188 = _6187 < 0.0;
                bool _6195;
                if (!_6188)
                {
                    _6195 = _6187 > 1.0;
                }
                else
                {
                    _6195 = _6188;
                }
                bool _6202;
                if (!_6195)
                {
                    _6202 = _6184.y < 0.0;
                }
                else
                {
                    _6202 = _6195;
                }
                bool _6209;
                if (!_6202)
                {
                    _6209 = _6184.y > 1.0;
                }
                else
                {
                    _6209 = _6202;
                }
                if (_6209)
                {
                    _11501 = 1.0;
                    break;
                }
                float2 _6222 = float2(float(_11481 & 1), float(_11481 >> 1)) * _260._m23.xy;
                float _6229 = fast::min(_6184.z, 1.0) - _260._m19[_11481];
                float2 _6252 = _6222 + (_6184.xy * _260._m23.xy);
                float2 _6265 = _260._m22.xy * 0.5;
                float4 _6278 = float4(_6222 + _6265, (_6222 + _260._m23.xy) - _6265);
                float _11499;
                do
                {
                    int _6295 = int(_6126);
                    if (_6295 > 0)
                    {
                        float2 _6329 = _260._m22.xy * _11483;
                        float _6331 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _260._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _6339 = 1.0 / float(_6295);
                        float _11497;
                        float _11498;
                        float2 _11500;
                        _11500 = float2(cos(_6331), sin(_6331));
                        _11498 = 0.0;
                        _11497 = 0.0;
                        for (int _11496 = 0; _11496 < _6295; )
                        {
                            float _6350 = (float(_11496) + 0.5) * _6339;
                            float _6357 = 1.0 - (0.5 * _6350);
                            float2 _6367 = fast::clamp(_6252 + ((_11500 * sqrt(_6350)) * _6329), _6278.xy, _6278.zw);
                            _11500 = float2((_11500.x * (-0.7373688220977783203125)) - (_11500.y * 0.675490319728851318359375), (_11500.x * 0.675490319728851318359375) + (_11500.y * (-0.7373688220977783203125)));
                            _11498 += _6357;
                            _11497 += (_6357 * spvDepthCast(_280).sample_compare(_280Smplr, float3(_6367, _6229).xy, _6229));
                            _11496++;
                            continue;
                        }
                        _11499 = _11497 / _11498;
                        break;
                    }
                    float _11495;
                    do
                    {
                        int _6443 = int(_260._m22.z);
                        if (_6443 <= 0)
                        {
                            _11495 = spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_6252, _6278.xy, _6278.zw), _6229).xy, _6229);
                            break;
                        }
                        float2 _6466 = (_6252 / _260._m22.xy) + float2(0.5);
                        float2 _6467 = floor(_6466);
                        float2 _6472 = _6466 - _6467;
                        float2 _6475 = _6467 - float2(0.5);
                        bool _6479 = _6443 == 1;
                        spvUnsafeArray<float2, 3> _6427;
                        spvUnsafeArray<float2, 3> _6428;
                        if (_6479)
                        {
                            float2 _6482 = _6472 * 2.0;
                            _6427[0] = float2(3.0) - _6482;
                            _6427[1] = float2(1.0) + _6482;
                            _6428[0] = ((float2(2.0) - _6472) / _6427[0]) - float2(1.0);
                            _6428[1] = (_6472 / _6427[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _6509 = _6472 * 3.0;
                            _6427[0] = float2(4.0) - _6509;
                            _6427[1] = float2(7.0);
                            _6427[2] = float2(1.0) + _6509;
                            _6428[0] = ((float2(3.0) - (_6472 * 2.0)) / _6427[0]) - float2(2.0);
                            _6428[1] = (float2(3.0) + _6472) / _6427[1];
                            _6428[2] = (_6472 / _6427[2]) + float2(2.0);
                        }
                        int _13138 = _6479 ? 2 : 3;
                        int _11485;
                        float _11488;
                        _11488 = 0.0;
                        _11485 = 0;
                        float _11494;
                        for (; _11485 < _13138; _11488 = _11494, _11485++)
                        {
                            _11494 = _11488;
                            for (int _11491 = 0; _11491 < _13138; )
                            {
                                float2 _6571 = fast::clamp(_260._m22.xy * (_6475 + float2(_6428[_11491].x, _6428[_11485].y)), _6278.xy, _6278.zw);
                                _11494 += ((_6427[_11491].x * _6427[_11485].y) * spvDepthCast(_280).sample_compare(_280Smplr, float3(_6571, _6229).xy, _6229));
                                _11491++;
                                continue;
                            }
                        }
                        _11495 = _11488 * (_6479 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _11499 = _11495;
                    break;
                } while(false);
                _11501 = _11499;
                break;
            } while(false);
            float3 _11553;
            float _11556;
            if (_5991 > _260._m17[_11481])
            {
                float _6065 = (_5991 - _260._m17[_11481]) / (_260._m16[_11481] - _260._m17[_11481]);
                int _6067 = _11481 + 1;
                float3 _11554;
                float _11557;
                if (_6067 < _5983)
                {
                    float _11512;
                    do
                    {
                        if (_6127)
                        {
                            _11512 = _260._m22.z;
                            break;
                        }
                        _11512 = fast::max(_260._m25.w * (length(float3(_260._m14[_6067][0].x, _260._m14[_6067][1].x, _260._m14[_6067][2].x)) / length(float3(_260._m14[0][0].x, _260._m14[0][1].x, _260._m14[0][2].x))), fast::min(_260._m25.w, 1.0));
                        break;
                    } while(false);
                    float _11531;
                    do
                    {
                        float4 _6670 = _260._m14[_6067] * float4(in.m_2783 + (_3524 * (_260._m18[_6067] * (1.0 + (_11512 * _6029)))), 1.0);
                        float _6673 = _6670.x;
                        bool _6674 = _6673 < 0.0;
                        bool _6681;
                        if (!_6674)
                        {
                            _6681 = _6673 > 1.0;
                        }
                        else
                        {
                            _6681 = _6674;
                        }
                        bool _6688;
                        if (!_6681)
                        {
                            _6688 = _6670.y < 0.0;
                        }
                        else
                        {
                            _6688 = _6681;
                        }
                        bool _6695;
                        if (!_6688)
                        {
                            _6695 = _6670.y > 1.0;
                        }
                        else
                        {
                            _6695 = _6688;
                        }
                        if (_6695)
                        {
                            _11531 = 1.0;
                            break;
                        }
                        float2 _6708 = float2(float(_6067 & 1), float(_6067 >> 1)) * _260._m23.xy;
                        float _6715 = fast::min(_6670.z, 1.0) - _260._m19[_6067];
                        float2 _6738 = _6708 + (_6670.xy * _260._m23.xy);
                        float2 _6751 = _260._m22.xy * 0.5;
                        float4 _6764 = float4(_6708 + _6751, (_6708 + _260._m23.xy) - _6751);
                        float _11529;
                        do
                        {
                            int _6781 = int(_6126);
                            if (_6781 > 0)
                            {
                                float2 _6815 = _260._m22.xy * _11512;
                                float _6817 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _260._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _6825 = 1.0 / float(_6781);
                                float _11527;
                                float _11528;
                                float2 _11530;
                                _11530 = float2(cos(_6817), sin(_6817));
                                _11528 = 0.0;
                                _11527 = 0.0;
                                for (int _11526 = 0; _11526 < _6781; )
                                {
                                    float _6836 = (float(_11526) + 0.5) * _6825;
                                    float _6843 = 1.0 - (0.5 * _6836);
                                    float2 _6853 = fast::clamp(_6738 + ((_11530 * sqrt(_6836)) * _6815), _6764.xy, _6764.zw);
                                    _11530 = float2((_11530.x * (-0.7373688220977783203125)) - (_11530.y * 0.675490319728851318359375), (_11530.x * 0.675490319728851318359375) + (_11530.y * (-0.7373688220977783203125)));
                                    _11528 += _6843;
                                    _11527 += (_6843 * spvDepthCast(_280).sample_compare(_280Smplr, float3(_6853, _6715).xy, _6715));
                                    _11526++;
                                    continue;
                                }
                                _11529 = _11527 / _11528;
                                break;
                            }
                            float _11525;
                            do
                            {
                                int _6929 = int(_260._m22.z);
                                if (_6929 <= 0)
                                {
                                    _11525 = spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_6738, _6764.xy, _6764.zw), _6715).xy, _6715);
                                    break;
                                }
                                float2 _6952 = (_6738 / _260._m22.xy) + float2(0.5);
                                float2 _6953 = floor(_6952);
                                float2 _6958 = _6952 - _6953;
                                float2 _6961 = _6953 - float2(0.5);
                                bool _6965 = _6929 == 1;
                                spvUnsafeArray<float2, 3> _6913;
                                spvUnsafeArray<float2, 3> _6914;
                                if (_6965)
                                {
                                    float2 _6968 = _6958 * 2.0;
                                    _6913[0] = float2(3.0) - _6968;
                                    _6913[1] = float2(1.0) + _6968;
                                    _6914[0] = ((float2(2.0) - _6958) / _6913[0]) - float2(1.0);
                                    _6914[1] = (_6958 / _6913[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _6995 = _6958 * 3.0;
                                    _6913[0] = float2(4.0) - _6995;
                                    _6913[1] = float2(7.0);
                                    _6913[2] = float2(1.0) + _6995;
                                    _6914[0] = ((float2(3.0) - (_6958 * 2.0)) / _6913[0]) - float2(2.0);
                                    _6914[1] = (float2(3.0) + _6958) / _6913[1];
                                    _6914[2] = (_6958 / _6913[2]) + float2(2.0);
                                }
                                int _13140 = _6965 ? 2 : 3;
                                int _11515;
                                float _11518;
                                _11518 = 0.0;
                                _11515 = 0;
                                float _11524;
                                for (; _11515 < _13140; _11518 = _11524, _11515++)
                                {
                                    _11524 = _11518;
                                    for (int _11521 = 0; _11521 < _13140; )
                                    {
                                        float2 _7057 = fast::clamp(_260._m22.xy * (_6961 + float2(_6914[_11521].x, _6914[_11515].y)), _6764.xy, _6764.zw);
                                        _11524 += ((_6913[_11521].x * _6913[_11515].y) * spvDepthCast(_280).sample_compare(_280Smplr, float3(_7057, _6715).xy, _6715));
                                        _11521++;
                                        continue;
                                    }
                                }
                                _11525 = _11518 * (_6965 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _11529 = _11525;
                            break;
                        } while(false);
                        _11531 = _11529;
                        break;
                    } while(false);
                    _11557 = mix(_11501, _11531, _6065);
                    _11554 = mix(_864[_11481], _864[_6067], float3(_6065));
                }
                else
                {
                    _11557 = mix(_11501, 1.0, _6065);
                    _11554 = _864[_11481];
                }
                _11556 = _11557;
                _11553 = _11554;
            }
            else
            {
                _11556 = _11501;
                _11553 = _864[_11481];
            }
            _11559 = select(float3(1.0), _11553, bool3(_260._m22.w > 0.5));
            _11558 = _11556;
            break;
        } while(false);
        float _12443;
        if (_11558 > 0.0)
        {
            float _11639;
            do
            {
                float _7118 = smoothstep(0.0, 0.0500000007450580596923828125, dot(_11590, _3506));
                if ((_260._m21.y < 0.5) || (_7118 <= 0.0))
                {
                    _11639 = 1.0;
                    break;
                }
                int _7129 = int(_260._m24.w);
                int2 _7132 = int2(gl_FragCoord.xy);
                float2 _7139 = float2(_7132) / float2(float(1 << _7129));
                int2 _7143 = _7132 >> int2(_7129);
                int _7146 = int(_260._m21.y);
                float _7157 = (0.004999999888241291046142578125 * _5991) + 0.001000000047497451305389404296875;
                float _7159 = 0.100000001490116119384765625 * _5991;
                float _11617;
                float _11618;
                float _11619;
                _11619 = 0.0;
                _11618 = 255.0;
                _11617 = 0.0;
                float _11625;
                float _11630;
                float _11634;
                float _13056;
                int _11616 = -1;
                float _11626 = _7159;
                for (; _11616 <= 1; _11619 = _11630, _11618 = _13056, _11617 = _11634, _11616++, _11626 = _11625)
                {
                    _11634 = _11617;
                    _11630 = _11619;
                    _11625 = _11626;
                    _13056 = _11618;
                    float _13057;
                    float _13065;
                    float _13067;
                    float _13068;
                    for (int _11621 = -1; _11621 <= 1; _11634 = _13068, _11630 = _13067, _11625 = _13065, _11621++, _13056 = _13057)
                    {
                        int2 _7174 = _7143 + int2(_11621, _11616);
                        int _7176 = _7174.x;
                        bool _7177 = _7176 < 0;
                        bool _7184;
                        if (!_7177)
                        {
                            _7184 = _7174.y < 0;
                        }
                        else
                        {
                            _7184 = _7177;
                        }
                        bool _7192;
                        if (!_7184)
                        {
                            _7192 = _7176 >= _7146;
                        }
                        else
                        {
                            _7192 = _7184;
                        }
                        if (_7192)
                        {
                            _13068 = _11634;
                            _13067 = _11630;
                            _13065 = _11625;
                            _13057 = _13056;
                            continue;
                        }
                        float2 _7201 = fast::max(float2(1.5) - abs(_7139 - float2(_7174)), float2(0.0));
                        float _7206 = _7201.x * _7201.y;
                        int _7213 = (_7174.y * _7146) + _7176;
                        float _7221 = abs(as_type<float>(_1385._m0[_7213] & 4294967040u) - _5991);
                        bool _7224 = _7221 < _11625;
                        float _13060;
                        if (_7224)
                        {
                            _13060 = float(_1385._m0[_7213] & 255u);
                        }
                        else
                        {
                            _13060 = _13056;
                        }
                        float _13143 = _7224 ? _7221 : _11625;
                        if ((_7206 <= 0.0) || (_7221 > _7157))
                        {
                            _13068 = _11634;
                            _13067 = _11630;
                            _13065 = _13143;
                            _13057 = _13060;
                            continue;
                        }
                        _13068 = _11634 + _7206;
                        _13067 = _11630 + (_7206 * float(_1385._m0[_7213] & 255u));
                        _13065 = _13143;
                        _13057 = _13060;
                    }
                }
                float _11620;
                if (_11617 > 0.0)
                {
                    _11620 = _11619 / (255.0 * _11617);
                }
                else
                {
                    _11620 = _11618 * 0.0039215688593685626983642578125;
                }
                _11639 = mix(1.0, _11620, _7118);
                break;
            } while(false);
            _12443 = _11558 * _11639;
        }
        else
        {
            _12443 = _11558;
        }
        _12442 = _12443;
        _12390 = _11660 * _11559;
    }
    else
    {
        _12442 = 1.0;
        _12390 = _11660;
    }
    float3 _3568 = _260._m5.xyz * _260._m4.w;
    bool _3572 = _2092._m6.w > 0.5;
    float _12079;
    if (_3572)
    {
        _12079 = 1.0;
    }
    else
    {
        float4 _12078;
        if (_3168)
        {
            float4 _11972;
            if (_11323.x > 0.0)
            {
                _11972 = _3097.sample(_1742, _11342, gradient2d(_11361.xy, _11361.zw)) * _11323.x;
            }
            else
            {
                _11972 = float4(0.0);
            }
            float4 _12076;
            if (_11323.y > 0.0)
            {
                _12076 = _11972 + (_3097.sample(_1742, _11386, gradient2d(_11406.xy, _11406.zw)) * _11323.y);
            }
            else
            {
                _12076 = _11972;
            }
            float4 _12077;
            if (_11323.z > 0.0)
            {
                _12077 = _12076 + (_3097.sample(_1742, _11433, gradient2d(_11455.xy, _11455.zw)) * _11323.z);
            }
            else
            {
                _12077 = _12076;
            }
            _12078 = _12077;
        }
        else
        {
            _12078 = _3097.sample(_1742, _3164);
        }
        _12079 = 1.0 + (_2092._m4.w * (_12078.x - 1.0));
    }
    float _12186;
    if (_3281)
    {
        float4 _12118;
        if (_3168)
        {
            float4 _12104;
            if (_11323.x > 0.0)
            {
                _12104 = _3605.sample(_1742, _11342, gradient2d(_11361.xy, _11361.zw)) * _11323.x;
            }
            else
            {
                _12104 = float4(0.0);
            }
            float4 _12116;
            if (_11323.y > 0.0)
            {
                _12116 = _12104 + (_3605.sample(_1742, _11386, gradient2d(_11406.xy, _11406.zw)) * _11323.y);
            }
            else
            {
                _12116 = _12104;
            }
            float4 _12117;
            if (_11323.z > 0.0)
            {
                _12117 = _12116 + (_3605.sample(_1742, _11433, gradient2d(_11455.xy, _11455.zw)) * _11323.z);
            }
            else
            {
                _12117 = _12116;
            }
            _12118 = _12117;
        }
        else
        {
            _12118 = _3605.sample(_1742, _3164);
        }
        _12186 = (1.0 + (_2092._m4.w * (_12118.x - 1.0))) * _12132.w;
    }
    else
    {
        _12186 = _12079;
    }
    float _3624 = abs(in.m_2166.w);
    float _12545;
    if (_3624 > 0.0)
    {
        _12545 = _12186 * fast::min(_3624, 1.0);
    }
    else
    {
        _12545 = _12186;
    }
    float3 _12733;
    if (!_3476)
    {
        float _3640 = dot(_11590, _3506);
        float3 _12725;
        if (_260._m29.x > 0.5)
        {
            float _7453 = (_260._m29.z * _11590.x) - (_260._m29.w * _11590.z);
            float _7466 = (_260._m29.w * _11590.x) + (_260._m29.z * _11590.z);
            float _7484 = 1.09254801273345947265625 * _7453;
            spvUnsafeArray<float, 9> _10889 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _11590.y, 0.48860299587249755859375 * _7466, 0.48860299587249755859375 * _7453, _7484 * _11590.y, (1.09254801273345947265625 * _11590.y) * _7466, 0.3153919875621795654296875 * (((3.0 * _7466) * _7466) - 1.0), _7484 * _7466, 0.546274006366729736328125 * ((_7453 * _7453) - (_11590.y * _11590.y)) });
            spvUnsafeArray<float, 9> _7398 = _10889;
            float3 _12724;
            _12724 = float3(0.0);
            for (int _12723 = 0; _12723 < 9; )
            {
                _12724 += (_1740.read(uint2((int2(496, 256) + int2(_12723, 0))), 0).xyz * _7398[_12723]);
                _12723++;
                continue;
            }
            _12725 = fast::max(_12724, float3(0.0)) * _260._m29.y;
        }
        else
        {
            _12725 = mix(_260._m9.xyz, _260._m8.xyz, float3((_11590.y * 0.5) + 0.5)) * _260._m8.w;
        }
        float3 _3690 = (_12390 * ((_12725 * _12545) + ((_3568 * fast::max(_3640, 0.0)) * _12442))) + ((_3568 * ((powr(fast::max(dot(_11590, _3518), 0.0), _2092._m1.w) * _2092._m1.z) * step(0.0, _3640))) * _12442);
        float3 _12734;
        if (_260._m13.w > 0.5)
        {
            float2 _7569 = fast::clamp(floor(gl_FragCoord.xy * _260._m12.xy), float2(0.0), _260._m13.xy - float2(1.0));
            uint _7597 = uint((((fast::clamp(floor((log2(fast::max(dot(_260._m11.xyz, in.m_2783) + _260._m11.w, 9.9999999747524270787835121154785e-07)) * _260._m12.z) + _260._m12.w), 0.0, _260._m13.z - 1.0) * _260._m13.y) + _7569.y) * _260._m13.x) + _7569.x);
            uint _7599 = _7597 >> uint(2);
            uint _7601 = _7597 & 3u;
            uint _7605 = _2912._m0[_7599][_7601] & 65535u;
            uint _7607 = _2912._m0[_7599][_7601] >> uint(16);
            float3 _12735;
            _12735 = _3690;
            float3 _3771;
            spvUnsafeArray<float2, 3> _8171;
            spvUnsafeArray<float2, 3> _8172;
            spvUnsafeArray<float2, 3> _8534;
            spvUnsafeArray<float2, 3> _8535;
            for (uint _12732 = _7605; _12732 < (_7605 + _7607); _12735 = _3771, _12732++)
            {
                uint _7613 = _12732 / 3u;
                uint _7626 = (_2933._m0[_7613 >> uint(2)][_7613 & 3u] >> ((_12732 - (_7613 * 3u)) * 10u)) & 1023u;
                float3 _7643 = _2776._m0[_7626].xyz - in.m_2783;
                float _7646 = dot(_7643, _7643);
                float _7650 = _7646 * _2776._m0[_7626].w;
                float _7655 = fast::clamp(1.0 - (_7650 * _7650), 0.0, 1.0);
                float3 _7660 = _7643 * rsqrt(fast::max(_7646, 9.9999999392252902907785028219223e-09));
                float _7678 = fast::clamp((dot(-_7660, _2818._m0[_7626].xyz) * _2810._m0[_7626].w) + _2818._m0[_7626].w, 0.0, 1.0);
                float3 _7691 = _2810._m0[_7626].xyz * ((((_7655 * _7655) * _7678) * _7678) / fast::max(_7646, 9.9999997473787516355514526367188e-05));
                float3 _13011;
                if (_3529)
                {
                    float _12945;
                    do
                    {
                        uint _7729 = uint(_260._m21.z);
                        if (_7626 < _7729)
                        {
                            float _7751 = _260._m26[_7626].z * fast::max((_260._m15[_7626] * float4(in.m_2783, 1.0)).w, 0.0);
                            float4 _7775 = _260._m15[_7626] * float4((in.m_2783 + (_3524 * (_7751 * _260._m25.x))) + (_7660 * (_7751 * _260._m25.y)), 1.0);
                            float _7777 = _7775.w;
                            if (_7777 <= 0.0)
                            {
                                _12945 = 1.0;
                                break;
                            }
                            float3 _7786 = _7775.xyz / float3(_7777);
                            float _7788 = _7786.x;
                            bool _7789 = _7788 < 0.0;
                            bool _7796;
                            if (!_7789)
                            {
                                _7796 = _7788 > 1.0;
                            }
                            else
                            {
                                _7796 = _7789;
                            }
                            bool _7803;
                            if (!_7796)
                            {
                                _7803 = _7786.y < 0.0;
                            }
                            else
                            {
                                _7803 = _7796;
                            }
                            bool _7810;
                            if (!_7803)
                            {
                                _7810 = _7786.y > 1.0;
                            }
                            else
                            {
                                _7810 = _7803;
                            }
                            bool _7817;
                            if (!_7810)
                            {
                                _7817 = _7786.z > 1.0;
                            }
                            else
                            {
                                _7817 = _7810;
                            }
                            if (_7817)
                            {
                                _12945 = 1.0;
                                break;
                            }
                            float _7823 = _7786.z;
                            float2 _7996 = _260._m26[_7626].xy + (_7786.xy * _260._m23.zw);
                            float2 _8009 = _260._m22.xy * 0.5;
                            float4 _8022 = float4(_260._m26[_7626].xy + _8009, (_260._m26[_7626].xy + _260._m23.zw) - _8009);
                            float _12943;
                            do
                            {
                                int _8039 = int(_260._m25.z);
                                if (_8039 > 0)
                                {
                                    float2 _8073 = _260._m22.xy * _260._m25.w;
                                    float _8075 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _260._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _8083 = 1.0 / float(_8039);
                                    float _12941;
                                    float _12942;
                                    float2 _12944;
                                    _12944 = float2(cos(_8075), sin(_8075));
                                    _12942 = 0.0;
                                    _12941 = 0.0;
                                    for (int _12940 = 0; _12940 < _8039; )
                                    {
                                        float _8094 = (float(_12940) + 0.5) * _8083;
                                        float2 _8098 = _12944 * sqrt(_8094);
                                        float _8101 = 1.0 - (0.5 * _8094);
                                        _12944 = float2((_12944.x * (-0.7373688220977783203125)) - (_12944.y * 0.675490319728851318359375), (_12944.x * 0.675490319728851318359375) + (_12944.y * (-0.7373688220977783203125)));
                                        _12942 += _8101;
                                        _12941 += (_8101 * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_7996 + (_8098 * _8073), _8022.xy, _8022.zw), _7823).xy, _7823));
                                        _12940++;
                                        continue;
                                    }
                                    _12943 = _12941 / _12942;
                                    break;
                                }
                                float _12939;
                                do
                                {
                                    int _8187 = int(_260._m22.z);
                                    if (_8187 <= 0)
                                    {
                                        float2 _8197 = fast::clamp(_7996, _8022.xy, _8022.zw);
                                        _12939 = spvDepthCast(_280).sample_compare(_280Smplr, float3(_8197, _7823).xy, _7823);
                                        break;
                                    }
                                    float2 _8210 = (_7996 / _260._m22.xy) + float2(0.5);
                                    float2 _8211 = floor(_8210);
                                    float2 _8216 = _8210 - _8211;
                                    float2 _8219 = _8211 - float2(0.5);
                                    bool _8223 = _8187 == 1;
                                    if (_8223)
                                    {
                                        float2 _8226 = _8216 * 2.0;
                                        _8171[0] = float2(3.0) - _8226;
                                        _8171[1] = float2(1.0) + _8226;
                                        _8172[0] = ((float2(2.0) - _8216) / _8171[0]) - float2(1.0);
                                        _8172[1] = (_8216 / _8171[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _8253 = _8216 * 3.0;
                                        _8171[0] = float2(4.0) - _8253;
                                        _8171[1] = float2(7.0);
                                        _8171[2] = float2(1.0) + _8253;
                                        _8172[0] = ((float2(3.0) - (_8216 * 2.0)) / _8171[0]) - float2(2.0);
                                        _8172[1] = (float2(3.0) + _8216) / _8171[1];
                                        _8172[2] = (_8216 / _8171[2]) + float2(2.0);
                                    }
                                    int _13145 = _8223 ? 2 : 3;
                                    int _12929;
                                    float _12932;
                                    _12932 = 0.0;
                                    _12929 = 0;
                                    float _12938;
                                    for (; _12929 < _13145; _12932 = _12938, _12929++)
                                    {
                                        _12938 = _12932;
                                        for (int _12935 = 0; _12935 < _13145; )
                                        {
                                            _12938 += ((_8171[_12935].x * _8171[_12929].y) * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_260._m22.xy * (_8219 + float2(_8172[_12935].x, _8172[_12929].y)), _8022.xy, _8022.zw), _7823).xy, _7823));
                                            _12935++;
                                            continue;
                                        }
                                    }
                                    _12939 = _12932 * (_8223 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _12943 = _12939;
                                break;
                            } while(false);
                            _12945 = _12943;
                            break;
                        }
                        uint _7835 = _7626 - _7729;
                        if (_7835 >= uint(_260._m21.w))
                        {
                            _12945 = 1.0;
                            break;
                        }
                        float _7856 = _260._m27[_7835].w * length(in.m_2783 - _260._m27[_7835].xyz);
                        float3 _7874 = ((in.m_2783 + (_3524 * (_7856 * _260._m25.x))) + (_7660 * (_7856 * _260._m25.y))) - _260._m27[_7835].xyz;
                        float3 _7876 = abs(_7874);
                        float _7878 = _7876.x;
                        float _7880 = _7876.y;
                        bool _7881 = _7878 >= _7880;
                        bool _7889;
                        if (_7881)
                        {
                            _7889 = _7878 >= _7876.z;
                        }
                        else
                        {
                            _7889 = _7881;
                        }
                        float _12909;
                        int _12911;
                        if (_7889)
                        {
                            _12911 = (_7874.x > 0.0) ? 0 : 1;
                            _12909 = _7878;
                        }
                        else
                        {
                            float _7901 = _7876.z;
                            bool _7902 = _7880 >= _7901;
                            int _12912;
                            if (_7902)
                            {
                                _12912 = (_7874.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _12912 = (_7874.z > 0.0) ? 4 : 5;
                            }
                            _12911 = _12912;
                            _12909 = _7902 ? _7880 : _7901;
                        }
                        if (_12909 <= 0.0)
                        {
                            _12945 = 1.0;
                            break;
                        }
                        float2 _7939 = float2(dot(_7874, _1181[_12911]), dot(_7874, _1190[_12911])) / float2(_12909 * _260._m24.z);
                        float _7946 = _260._m28[_7835].z + (_260._m28[_7835].w / _12909);
                        if (_7946 > 1.0)
                        {
                            _12945 = 1.0;
                            break;
                        }
                        float2 _7964 = _260._m28[_7835].xy + (float2(float(spvSMod(_12911, 3)), float(_12911 / 3)) * _260._m24.xy);
                        float2 _8359 = _7964 + (float2(0.5 + (0.5 * _7939.x), 0.5 - (0.5 * _7939.y)) * _260._m24.xy);
                        float2 _8372 = _260._m22.xy * 0.5;
                        float4 _8385 = float4(_7964 + _8372, (_7964 + _260._m24.xy) - _8372);
                        float _12927;
                        do
                        {
                            int _8402 = int(_260._m25.z);
                            if (_8402 > 0)
                            {
                                float2 _8436 = _260._m22.xy * _260._m25.w;
                                float _8438 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _260._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _8446 = 1.0 / float(_8402);
                                float _12925;
                                float _12926;
                                float2 _12928;
                                _12928 = float2(cos(_8438), sin(_8438));
                                _12926 = 0.0;
                                _12925 = 0.0;
                                for (int _12924 = 0; _12924 < _8402; )
                                {
                                    float _8457 = (float(_12924) + 0.5) * _8446;
                                    float2 _8461 = _12928 * sqrt(_8457);
                                    float _8464 = 1.0 - (0.5 * _8457);
                                    _12928 = float2((_12928.x * (-0.7373688220977783203125)) - (_12928.y * 0.675490319728851318359375), (_12928.x * 0.675490319728851318359375) + (_12928.y * (-0.7373688220977783203125)));
                                    _12926 += _8464;
                                    _12925 += (_8464 * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_8359 + (_8461 * _8436), _8385.xy, _8385.zw), _7946).xy, _7946));
                                    _12924++;
                                    continue;
                                }
                                _12927 = _12925 / _12926;
                                break;
                            }
                            float _12923;
                            do
                            {
                                int _8550 = int(_260._m22.z);
                                if (_8550 <= 0)
                                {
                                    _12923 = spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_8359, _8385.xy, _8385.zw), _7946).xy, _7946);
                                    break;
                                }
                                float2 _8573 = (_8359 / _260._m22.xy) + float2(0.5);
                                float2 _8574 = floor(_8573);
                                float2 _8579 = _8573 - _8574;
                                float2 _8582 = _8574 - float2(0.5);
                                bool _8586 = _8550 == 1;
                                if (_8586)
                                {
                                    float2 _8589 = _8579 * 2.0;
                                    _8534[0] = float2(3.0) - _8589;
                                    _8534[1] = float2(1.0) + _8589;
                                    _8535[0] = ((float2(2.0) - _8579) / _8534[0]) - float2(1.0);
                                    _8535[1] = (_8579 / _8534[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _8616 = _8579 * 3.0;
                                    _8534[0] = float2(4.0) - _8616;
                                    _8534[1] = float2(7.0);
                                    _8534[2] = float2(1.0) + _8616;
                                    _8535[0] = ((float2(3.0) - (_8579 * 2.0)) / _8534[0]) - float2(2.0);
                                    _8535[1] = (float2(3.0) + _8579) / _8534[1];
                                    _8535[2] = (_8579 / _8534[2]) + float2(2.0);
                                }
                                int _13148 = _8586 ? 2 : 3;
                                int _12913;
                                float _12916;
                                _12916 = 0.0;
                                _12913 = 0;
                                float _12922;
                                for (; _12913 < _13148; _12916 = _12922, _12913++)
                                {
                                    _12922 = _12916;
                                    for (int _12919 = 0; _12919 < _13148; )
                                    {
                                        _12922 += ((_8534[_12919].x * _8534[_12913].y) * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_260._m22.xy * (_8582 + float2(_8535[_12919].x, _8535[_12913].y)), _8385.xy, _8385.zw), _7946).xy, _7946));
                                        _12919++;
                                        continue;
                                    }
                                }
                                _12923 = _12916 * (_8586 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _12927 = _12923;
                            break;
                        } while(false);
                        _12945 = _12927;
                        break;
                    } while(false);
                    _13011 = _7691 * _12945;
                }
                else
                {
                    _13011 = _7691;
                }
                float _3742 = dot(_11590, _7660);
                _3771 = _12735 + (((_12390 * fast::max(_3742, 0.0)) * _13011) + (_13011 * ((powr(fast::max(dot(_11590, fast::normalize(_7660 + _3513)), 0.0), _2092._m1.w) * _2092._m1.z) * step(0.0, _3742))));
            }
            _12734 = _12735;
        }
        else
        {
            _12734 = _3690;
        }
        _12733 = _12734;
    }
    else
    {
        float4 _12232;
        if (_3168)
        {
            float4 _12216;
            if (_11323.x > 0.0)
            {
                _12216 = _3605.sample(_1742, _11342, gradient2d(_11361.xy, _11361.zw)) * _11323.x;
            }
            else
            {
                _12216 = float4(0.0);
            }
            float4 _12230;
            if (_11323.y > 0.0)
            {
                _12230 = _12216 + (_3605.sample(_1742, _11386, gradient2d(_11406.xy, _11406.zw)) * _11323.y);
            }
            else
            {
                _12230 = _12216;
            }
            float4 _12231;
            if (_11323.z > 0.0)
            {
                _12231 = _12230 + (_3605.sample(_1742, _11433, gradient2d(_11455.xy, _11455.zw)) * _11323.z);
            }
            else
            {
                _12231 = _12230;
            }
            _12232 = _12231;
        }
        else
        {
            _12232 = _3605.sample(_1742, _3164);
        }
        float _3798 = fast::clamp((_2092._m4.x * _12232.z) * in.m_3794.y, 0.0, 1.0);
        float _3809 = fast::clamp((_2092._m4.y * _12232.y) * in.m_3794.x, 0.04500000178813934326171875, 1.0);
        float _12381;
        float _12399;
        if (_12249 > 0.0)
        {
            _12399 = mix(_3798, _12323.y, _12249);
            _12381 = mix(_3809, fast::max(_12323.x, 0.04500000178813934326171875), _12249);
        }
        else
        {
            _12399 = _3798;
            _12381 = _3809;
        }
        float _3828 = _12381 * _12381;
        float3 _3833 = _12390 * (1.0 - _12399);
        float3 _3839 = mix(float3(0.039999999105930328369140625), _12390, float3(_12399));
        bool _3843 = _11475 > 0.0;
        float3 _12426;
        if (_3843)
        {
            float3 _3848 = dfdx(in.m_2783);
            float3 _3850 = dfdy(in.m_2783);
            float3 _3851 = cross(_3848, _3850);
            float3 _12427;
            if (dot(_3851, _3851) > 9.9999996826552253889678874634872e-21)
            {
                _12427 = fast::normalize((fast::normalize(_3851) * ((dot(_3851, _3513) < 0.0) ? (-1.0) : 1.0)) + (_11590 - _3277));
            }
            else
            {
                _12427 = _11590;
            }
            _12426 = _12427;
        }
        else
        {
            _12426 = _11590;
        }
        float _3877 = fast::max(dot(_12426, _3513), 9.9999997473787516355514526367188e-05);
        float _3886 = dot(_12426, _3506);
        float _3887 = fast::clamp(_3886, 0.0, 1.0);
        float _3892 = fast::clamp(dot(_12426, _3518), 0.0, 1.0);
        float _3897 = fast::clamp(dot(_3513, _3518), 0.0, 1.0);
        float _12430;
        float _12431;
        if (_3843)
        {
            _12431 = fast::max(_3877, 0.5);
            _12430 = fast::max(_3897, 0.5);
        }
        else
        {
            _12431 = _3877;
            _12430 = _3897;
        }
        float3 _8779 = float3(1.0) - _3839;
        float3 _8782 = _3839 + (_8779 * powr(1.0 - _12430, 5.0));
        float _8789 = _3828 * _3828;
        float _8794 = _8789 - 1.0;
        float _8796 = ((_3892 * _3892) * _8794) + 1.0;
        float _8816 = 1.0 - _8789;
        float _8820 = sqrt(((_12431 * _12431) * _8816) + _8789);
        float3 _3943 = (((((float3(1.0) - _8782) * _3833) * fast::clamp(dot(_11590, _3506), 0.0, 1.0)) + (((_8782 * ((_8789 / ((3.1415927410125732421875 * _8796) * _8796)) * (0.5 / fast::max((_3887 * _8820) + (_12431 * sqrt(((_3887 * _3887) * _8816) + _8789)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _3887)) * _3568) * _12442;
        float3 _12559;
        if (_3843)
        {
            _12559 = _3943 + (((((_3833 * _3568) * _12442) * _11475) * fast::clamp(-_3886, 0.0, 1.0)) * (0.3499999940395355224609375 + (0.64999997615814208984375 * powr(fast::clamp(dot(-_3513, _3506), 0.0, 1.0), 3.0))));
        }
        else
        {
            _12559 = _3943;
        }
        float3 _12481;
        float2 _12505;
        float3 _12517;
        if (_260._m29.x > 0.5)
        {
            float4 _8853 = _1846.sample(_1848, (((float2(_12431, _12381) * 31.0) + float2(0.5)) * float2(0.03125)));
            float _8912 = (_260._m29.z * _11590.x) - (_260._m29.w * _11590.z);
            float _8925 = (_260._m29.w * _11590.x) + (_260._m29.z * _11590.z);
            float _8943 = 1.09254801273345947265625 * _8912;
            spvUnsafeArray<float, 9> _10870 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _11590.y, 0.48860299587249755859375 * _8925, 0.48860299587249755859375 * _8912, _8943 * _11590.y, (1.09254801273345947265625 * _11590.y) * _8925, 0.3153919875621795654296875 * (((3.0 * _8925) * _8925) - 1.0), _8943 * _8925, 0.546274006366729736328125 * ((_8912 * _8912) - (_11590.y * _11590.y)) });
            spvUnsafeArray<float, 9> _8857 = _10870;
            float3 _12463;
            _12463 = float3(0.0);
            for (int _12462 = 0; _12462 < 9; )
            {
                _12463 += (_1740.read(uint2((int2(496, 256) + int2(_12462, 0))), 0).xyz * _8857[_12462]);
                _12462++;
                continue;
            }
            float3 _3995 = reflect(-_3513, _12426);
            float _9038 = _3995.x;
            float _9043 = _3995.z;
            float2 _9075 = float2((precise::atan2((_260._m29.z * _9038) - (_260._m29.w * _9043), -((_260._m29.w * _9038) + (_260._m29.z * _9043))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_3995.y, -1.0, 1.0)) * 0.3183098733425140380859375);
            float _9007 = _12381 * 5.0;
            int _9010 = min(int(_9007), 4);
            float2 _9096 = (_9075 * float2(_1802[_9010].zw)) - float2(0.5);
            float2 _9098 = floor(_9096);
            float2 _9101 = _9096 - _9098;
            int _9104 = int(_9098.x);
            int _9107 = int(_9098.y);
            int _12466;
            if (_9104 < 0)
            {
                _12466 = _9104 + _1802[_9010].z;
            }
            else
            {
                _12466 = _9104;
            }
            int _12467;
            if (_12466 >= _1802[_9010].z)
            {
                _12467 = _12466 - _1802[_9010].z;
            }
            else
            {
                _12467 = _12466;
            }
            int _9127 = _12467 + 1;
            int _13149 = (_9127 == _1802[_9010].z) ? 0 : _9127;
            int _9142 = min((_9107 + 1), (_1802[_9010].w - 1));
            int _9144 = max(_9107, 0);
            float3 _9197 = float3(_9101.x);
            int _9017 = _9010 + 1;
            float2 _9229 = (_9075 * float2(_1802[_9017].zw)) - float2(0.5);
            float2 _9231 = floor(_9229);
            float2 _9234 = _9229 - _9231;
            int _9237 = int(_9231.x);
            int _9240 = int(_9231.y);
            int _12473;
            if (_9237 < 0)
            {
                _12473 = _9237 + _1802[_9017].z;
            }
            else
            {
                _12473 = _9237;
            }
            int _12474;
            if (_12473 >= _1802[_9017].z)
            {
                _12474 = _12473 - _1802[_9017].z;
            }
            else
            {
                _12474 = _12473;
            }
            int _9260 = _12474 + 1;
            int _13150 = (_9260 == _1802[_9017].z) ? 0 : _9260;
            int _9275 = min((_9240 + 1), (_1802[_9017].w - 1));
            int _9277 = max(_9240, 0);
            float3 _9330 = float3(_9234.x);
            float3 _9032 = mix(mix(mix(_1740.read(uint2((_1802[_9010].xy + int2(_12467, _9144))), 0).xyz, _1740.read(uint2((_1802[_9010].xy + int2(_13149, _9144))), 0).xyz, _9197), mix(_1740.read(uint2((_1802[_9010].xy + int2(_12467, _9142))), 0).xyz, _1740.read(uint2((_1802[_9010].xy + int2(_13149, _9142))), 0).xyz, _9197), float3(_9101.y)), mix(mix(_1740.read(uint2((_1802[_9017].xy + int2(_12474, _9277))), 0).xyz, _1740.read(uint2((_1802[_9017].xy + int2(_13150, _9277))), 0).xyz, _9330), mix(_1740.read(uint2((_1802[_9017].xy + int2(_12474, _9275))), 0).xyz, _1740.read(uint2((_1802[_9017].xy + int2(_13150, _9275))), 0).xyz, _9330), float3(_9234.y)), float3(_9007 - float(_9010))) * _260._m29.y;
            _12517 = fast::max(_12463, float3(0.0)) * _260._m29.y;
            _12505 = _8853.xy;
            _12481 = _9032;
        }
        else
        {
            float4 _9348 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _12381) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
            float _9350 = _9348.x;
            float3 _9385 = mix(_260._m9.xyz, _260._m8.xyz, float3((_11590.y * 0.5) + 0.5)) * _260._m8.w;
            _12517 = _9385;
            _12505 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_9350 * _9350, exp2((-9.27999973297119140625) * _12431)) * _9350) + _9348.y)) + _9348.zw;
            _12481 = mix(mix(_260._m9.xyz, _260._m8.xyz, float3((reflect(-_3513, _12426).y * 0.5) + 0.5)) * _260._m8.w, _9385, float3(_12381));
        }
        bool _4027;
        if (_3572)
        {
            _4027 = _260._m33.z > 0.5;
        }
        else
        {
            _4027 = _3572;
        }
        float3 _12526;
        if (_4027)
        {
            float3 _12502;
            do
            {
                float _9464 = ((_260._m32.x * (1.0 - smoothstep(_260._m33.x * 0.5, _260._m33.x, abs(dot(_260._m31.xyz, in.m_2783) - _260._m31.w)))) * smoothstep(0.5, 0.89999997615814208984375, dot(_3524, _260._m31.xyz))) * (1.0 - smoothstep(_260._m32.y * 0.5, _260._m32.y, _12381));
                if (_9464 <= 0.0)
                {
                    _12502 = _12481;
                    break;
                }
                float4 _9489 = _260._m30 * float4(in.m_2783 + ((_11590 - (_260._m31.xyz * dot(_11590, _260._m31.xyz))) * _260._m32.w), 1.0);
                float2 _9502 = ((float2(_9489.x, -_9489.y) / float2(_9489.w)) * 0.5) + float2(0.5);
                float _9506 = _260._m32.z * _12381;
                float3 _12500;
                float _12501;
                _12501 = 0.0;
                _12500 = float3(0.0);
                for (int _12499 = 0; _12499 < 12; )
                {
                    float _9513 = float(_12499);
                    float _9521 = _9513 * 2.3999631404876708984375;
                    float2 _9533 = _9502 + (float2(cos(_9521) * _260._m33.y, sin(_9521)) * (sqrt((_9513 + 0.5) * 0.083333335816860198974609375) * _9506));
                    float2 _9538 = fast::min(_9533, float2(1.0) - _9533);
                    float _9544 = smoothstep(0.0, 0.039999999105930328369140625, fast::min(_9538.x, _9538.y));
                    float4 _9552 = _3097.sample(_1742, fast::clamp(_9533, float2(0.0), float2(1.0)), level(0.0));
                    float3 _9554 = _9552.xyz;
                    _12501 += (_9552.w * _9544);
                    _12500 += ((_9554 / (float3(1.0) - fast::min(_9554, float3(0.99500000476837158203125)))) * _9544);
                    _12499++;
                    continue;
                }
                _12502 = mix(_12481, (_12500 * float3(0.083333335816860198974609375)) + (_12481 * (1.0 - (_12501 * 0.083333335816860198974609375))), float3(_9464));
                break;
            } while(false);
            _12526 = _12502;
        }
        else
        {
            _12526 = _12481;
        }
        float3 _4047 = (_3839 * _12505.x) + float3(_12505.y);
        float3 _4063 = _12559 + (((((float3(1.0) - _4047) * _3833) * _12517) + (_4047 * _12526)) * _12545);
        float3 _12736;
        if (_260._m13.w > 0.5)
        {
            float2 _9618 = fast::clamp(floor(gl_FragCoord.xy * _260._m12.xy), float2(0.0), _260._m13.xy - float2(1.0));
            uint _9646 = uint((((fast::clamp(floor((log2(fast::max(dot(_260._m11.xyz, in.m_2783) + _260._m11.w, 9.9999999747524270787835121154785e-07)) * _260._m12.z) + _260._m12.w), 0.0, _260._m13.z - 1.0) * _260._m13.y) + _9618.y) * _260._m13.x) + _9618.x);
            uint _9648 = _9646 >> uint(2);
            uint _9650 = _9646 & 3u;
            uint _9654 = _2912._m0[_9648][_9650] & 65535u;
            uint _9656 = _2912._m0[_9648][_9650] >> uint(16);
            float3 _12681;
            _12681 = _4063;
            float3 _4163;
            spvUnsafeArray<float2, 3> _10220;
            spvUnsafeArray<float2, 3> _10221;
            spvUnsafeArray<float2, 3> _10583;
            spvUnsafeArray<float2, 3> _10584;
            for (uint _12562 = _9654; _12562 < (_9654 + _9656); _12681 = _4163, _12562++)
            {
                uint _9662 = _12562 / 3u;
                uint _9675 = (_2933._m0[_9662 >> uint(2)][_9662 & 3u] >> ((_12562 - (_9662 * 3u)) * 10u)) & 1023u;
                float3 _9692 = _2776._m0[_9675].xyz - in.m_2783;
                float _9695 = dot(_9692, _9692);
                float _9699 = _9695 * _2776._m0[_9675].w;
                float _9704 = fast::clamp(1.0 - (_9699 * _9699), 0.0, 1.0);
                float3 _9709 = _9692 * rsqrt(fast::max(_9695, 9.9999999392252902907785028219223e-09));
                float _9727 = fast::clamp((dot(-_9709, _2818._m0[_9675].xyz) * _2810._m0[_9675].w) + _2818._m0[_9675].w, 0.0, 1.0);
                float3 _9740 = _2810._m0[_9675].xyz * ((((_9704 * _9704) * _9727) * _9727) / fast::max(_9695, 9.9999997473787516355514526367188e-05));
                float3 _12679;
                if (_3529)
                {
                    float _12599;
                    do
                    {
                        uint _9778 = uint(_260._m21.z);
                        if (_9675 < _9778)
                        {
                            float _9800 = _260._m26[_9675].z * fast::max((_260._m15[_9675] * float4(in.m_2783, 1.0)).w, 0.0);
                            float4 _9824 = _260._m15[_9675] * float4((in.m_2783 + (_3524 * (_9800 * _260._m25.x))) + (_9709 * (_9800 * _260._m25.y)), 1.0);
                            float _9826 = _9824.w;
                            if (_9826 <= 0.0)
                            {
                                _12599 = 1.0;
                                break;
                            }
                            float3 _9835 = _9824.xyz / float3(_9826);
                            float _9837 = _9835.x;
                            bool _9838 = _9837 < 0.0;
                            bool _9845;
                            if (!_9838)
                            {
                                _9845 = _9837 > 1.0;
                            }
                            else
                            {
                                _9845 = _9838;
                            }
                            bool _9852;
                            if (!_9845)
                            {
                                _9852 = _9835.y < 0.0;
                            }
                            else
                            {
                                _9852 = _9845;
                            }
                            bool _9859;
                            if (!_9852)
                            {
                                _9859 = _9835.y > 1.0;
                            }
                            else
                            {
                                _9859 = _9852;
                            }
                            bool _9866;
                            if (!_9859)
                            {
                                _9866 = _9835.z > 1.0;
                            }
                            else
                            {
                                _9866 = _9859;
                            }
                            if (_9866)
                            {
                                _12599 = 1.0;
                                break;
                            }
                            float _9872 = _9835.z;
                            float2 _10045 = _260._m26[_9675].xy + (_9835.xy * _260._m23.zw);
                            float2 _10058 = _260._m22.xy * 0.5;
                            float4 _10071 = float4(_260._m26[_9675].xy + _10058, (_260._m26[_9675].xy + _260._m23.zw) - _10058);
                            float _12597;
                            do
                            {
                                int _10088 = int(_260._m25.z);
                                if (_10088 > 0)
                                {
                                    float2 _10122 = _260._m22.xy * _260._m25.w;
                                    float _10124 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _260._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _10132 = 1.0 / float(_10088);
                                    float _12595;
                                    float _12596;
                                    float2 _12598;
                                    _12598 = float2(cos(_10124), sin(_10124));
                                    _12596 = 0.0;
                                    _12595 = 0.0;
                                    for (int _12594 = 0; _12594 < _10088; )
                                    {
                                        float _10143 = (float(_12594) + 0.5) * _10132;
                                        float2 _10147 = _12598 * sqrt(_10143);
                                        float _10150 = 1.0 - (0.5 * _10143);
                                        _12598 = float2((_12598.x * (-0.7373688220977783203125)) - (_12598.y * 0.675490319728851318359375), (_12598.x * 0.675490319728851318359375) + (_12598.y * (-0.7373688220977783203125)));
                                        _12596 += _10150;
                                        _12595 += (_10150 * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_10045 + (_10147 * _10122), _10071.xy, _10071.zw), _9872).xy, _9872));
                                        _12594++;
                                        continue;
                                    }
                                    _12597 = _12595 / _12596;
                                    break;
                                }
                                float _12593;
                                do
                                {
                                    int _10236 = int(_260._m22.z);
                                    if (_10236 <= 0)
                                    {
                                        float2 _10246 = fast::clamp(_10045, _10071.xy, _10071.zw);
                                        _12593 = spvDepthCast(_280).sample_compare(_280Smplr, float3(_10246, _9872).xy, _9872);
                                        break;
                                    }
                                    float2 _10259 = (_10045 / _260._m22.xy) + float2(0.5);
                                    float2 _10260 = floor(_10259);
                                    float2 _10265 = _10259 - _10260;
                                    float2 _10268 = _10260 - float2(0.5);
                                    bool _10272 = _10236 == 1;
                                    if (_10272)
                                    {
                                        float2 _10275 = _10265 * 2.0;
                                        _10220[0] = float2(3.0) - _10275;
                                        _10220[1] = float2(1.0) + _10275;
                                        _10221[0] = ((float2(2.0) - _10265) / _10220[0]) - float2(1.0);
                                        _10221[1] = (_10265 / _10220[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _10302 = _10265 * 3.0;
                                        _10220[0] = float2(4.0) - _10302;
                                        _10220[1] = float2(7.0);
                                        _10220[2] = float2(1.0) + _10302;
                                        _10221[0] = ((float2(3.0) - (_10265 * 2.0)) / _10220[0]) - float2(2.0);
                                        _10221[1] = (float2(3.0) + _10265) / _10220[1];
                                        _10221[2] = (_10265 / _10220[2]) + float2(2.0);
                                    }
                                    int _13152 = _10272 ? 2 : 3;
                                    int _12583;
                                    float _12586;
                                    _12586 = 0.0;
                                    _12583 = 0;
                                    float _12592;
                                    for (; _12583 < _13152; _12586 = _12592, _12583++)
                                    {
                                        _12592 = _12586;
                                        for (int _12589 = 0; _12589 < _13152; )
                                        {
                                            _12592 += ((_10220[_12589].x * _10220[_12583].y) * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_260._m22.xy * (_10268 + float2(_10221[_12589].x, _10221[_12583].y)), _10071.xy, _10071.zw), _9872).xy, _9872));
                                            _12589++;
                                            continue;
                                        }
                                    }
                                    _12593 = _12586 * (_10272 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _12597 = _12593;
                                break;
                            } while(false);
                            _12599 = _12597;
                            break;
                        }
                        uint _9884 = _9675 - _9778;
                        if (_9884 >= uint(_260._m21.w))
                        {
                            _12599 = 1.0;
                            break;
                        }
                        float _9905 = _260._m27[_9884].w * length(in.m_2783 - _260._m27[_9884].xyz);
                        float3 _9923 = ((in.m_2783 + (_3524 * (_9905 * _260._m25.x))) + (_9709 * (_9905 * _260._m25.y))) - _260._m27[_9884].xyz;
                        float3 _9925 = abs(_9923);
                        float _9927 = _9925.x;
                        float _9929 = _9925.y;
                        bool _9930 = _9927 >= _9929;
                        bool _9938;
                        if (_9930)
                        {
                            _9938 = _9927 >= _9925.z;
                        }
                        else
                        {
                            _9938 = _9930;
                        }
                        float _12563;
                        int _12565;
                        if (_9938)
                        {
                            _12565 = (_9923.x > 0.0) ? 0 : 1;
                            _12563 = _9927;
                        }
                        else
                        {
                            float _9950 = _9925.z;
                            bool _9951 = _9929 >= _9950;
                            int _12566;
                            if (_9951)
                            {
                                _12566 = (_9923.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _12566 = (_9923.z > 0.0) ? 4 : 5;
                            }
                            _12565 = _12566;
                            _12563 = _9951 ? _9929 : _9950;
                        }
                        if (_12563 <= 0.0)
                        {
                            _12599 = 1.0;
                            break;
                        }
                        float2 _9988 = float2(dot(_9923, _1181[_12565]), dot(_9923, _1190[_12565])) / float2(_12563 * _260._m24.z);
                        float _9995 = _260._m28[_9884].z + (_260._m28[_9884].w / _12563);
                        if (_9995 > 1.0)
                        {
                            _12599 = 1.0;
                            break;
                        }
                        float2 _10013 = _260._m28[_9884].xy + (float2(float(spvSMod(_12565, 3)), float(_12565 / 3)) * _260._m24.xy);
                        float2 _10408 = _10013 + (float2(0.5 + (0.5 * _9988.x), 0.5 - (0.5 * _9988.y)) * _260._m24.xy);
                        float2 _10421 = _260._m22.xy * 0.5;
                        float4 _10434 = float4(_10013 + _10421, (_10013 + _260._m24.xy) - _10421);
                        float _12581;
                        do
                        {
                            int _10451 = int(_260._m25.z);
                            if (_10451 > 0)
                            {
                                float2 _10485 = _260._m22.xy * _260._m25.w;
                                float _10487 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _260._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _10495 = 1.0 / float(_10451);
                                float _12579;
                                float _12580;
                                float2 _12582;
                                _12582 = float2(cos(_10487), sin(_10487));
                                _12580 = 0.0;
                                _12579 = 0.0;
                                for (int _12578 = 0; _12578 < _10451; )
                                {
                                    float _10506 = (float(_12578) + 0.5) * _10495;
                                    float2 _10510 = _12582 * sqrt(_10506);
                                    float _10513 = 1.0 - (0.5 * _10506);
                                    _12582 = float2((_12582.x * (-0.7373688220977783203125)) - (_12582.y * 0.675490319728851318359375), (_12582.x * 0.675490319728851318359375) + (_12582.y * (-0.7373688220977783203125)));
                                    _12580 += _10513;
                                    _12579 += (_10513 * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_10408 + (_10510 * _10485), _10434.xy, _10434.zw), _9995).xy, _9995));
                                    _12578++;
                                    continue;
                                }
                                _12581 = _12579 / _12580;
                                break;
                            }
                            float _12577;
                            do
                            {
                                int _10599 = int(_260._m22.z);
                                if (_10599 <= 0)
                                {
                                    _12577 = spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_10408, _10434.xy, _10434.zw), _9995).xy, _9995);
                                    break;
                                }
                                float2 _10622 = (_10408 / _260._m22.xy) + float2(0.5);
                                float2 _10623 = floor(_10622);
                                float2 _10628 = _10622 - _10623;
                                float2 _10631 = _10623 - float2(0.5);
                                bool _10635 = _10599 == 1;
                                if (_10635)
                                {
                                    float2 _10638 = _10628 * 2.0;
                                    _10583[0] = float2(3.0) - _10638;
                                    _10583[1] = float2(1.0) + _10638;
                                    _10584[0] = ((float2(2.0) - _10628) / _10583[0]) - float2(1.0);
                                    _10584[1] = (_10628 / _10583[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _10665 = _10628 * 3.0;
                                    _10583[0] = float2(4.0) - _10665;
                                    _10583[1] = float2(7.0);
                                    _10583[2] = float2(1.0) + _10665;
                                    _10584[0] = ((float2(3.0) - (_10628 * 2.0)) / _10583[0]) - float2(2.0);
                                    _10584[1] = (float2(3.0) + _10628) / _10583[1];
                                    _10584[2] = (_10628 / _10583[2]) + float2(2.0);
                                }
                                int _13155 = _10635 ? 2 : 3;
                                int _12567;
                                float _12570;
                                _12570 = 0.0;
                                _12567 = 0;
                                float _12576;
                                for (; _12567 < _13155; _12570 = _12576, _12567++)
                                {
                                    _12576 = _12570;
                                    for (int _12573 = 0; _12573 < _13155; )
                                    {
                                        _12576 += ((_10583[_12573].x * _10583[_12567].y) * spvDepthCast(_280).sample_compare(_280Smplr, float3(fast::clamp(_260._m22.xy * (_10631 + float2(_10584[_12573].x, _10584[_12567].y)), _10434.xy, _10434.zw), _9995).xy, _9995));
                                        _12573++;
                                        continue;
                                    }
                                }
                                _12577 = _12570 * (_10635 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _12581 = _12577;
                            break;
                        } while(false);
                        _12599 = _12581;
                        break;
                    } while(false);
                    _12679 = _9740 * _12599;
                }
                else
                {
                    _12679 = _9740;
                }
                float3 _4115 = fast::normalize(_9709 + _3513);
                float _4120 = fast::clamp(dot(_11590, _9709), 0.0, 1.0);
                float _4125 = fast::clamp(dot(_11590, _4115), 0.0, 1.0);
                float3 _10770 = _3839 + (_8779 * powr(1.0 - fast::clamp(dot(_3513, _4115), 0.0, 1.0), 5.0));
                float _10784 = ((_4125 * _4125) * _8794) + 1.0;
                _4163 = _12681 + (((((float3(1.0) - _10770) * _3833) + ((_10770 * ((_8789 / ((3.1415927410125732421875 * _10784) * _10784)) * (0.5 / fast::max((_4120 * _8820) + (_12431 * sqrt(((_4120 * _4120) * _8816) + _8789)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875)) * _4120) * _12679);
            }
            _12736 = _12681;
        }
        else
        {
            _12736 = _4063;
        }
        _12733 = _12736;
    }
    float4 _4180 = _4175.sample(_1742, _3164);
    float _4201 = -length(_3512);
    float _12782;
    if (_260._m9.w != 0.0)
    {
        float _4225 = _260._m9.w * (in.m_2783 - _260._m6.xyz).y;
        float _12779;
        if (abs(_4225) < 9.9999997473787516355514526367188e-05)
        {
            _12779 = 1.0 - (0.5 * _4225);
        }
        else
        {
            _12779 = (1.0 - exp(fast::min(-_4225, 60.0))) / _4225;
        }
        _12782 = 1.0 - exp((_4201 * (_260._m7.w * exp(fast::min((-_260._m9.w) * (_260._m6.y - _260._m6.w), 30.0)))) * _12779);
    }
    else
    {
        _12782 = 1.0 - exp(_4201 * _260._m7.w);
    }
    float3 _4276 = mix(mix(_12733, _12390, float3(_2092._m1.y)) + (((_2092._m5.xyz * _4180.xyz) * (float3(1.0) + in.m_3526.yzw)) * in.m_3794.z), _260._m7.xyz, float3(_12782));
    float3 _12783;
    if (_260._m33.w > 0.5)
    {
        _12783 = _4276 / (float3(1.0) + _4276);
    }
    else
    {
        _12783 = _4276;
    }
    out.m_4288 = float4(_12783, in.m_3183.w * in.m_3216.w);
    float2 _12908;
    do
    {
        if (in.m_4298.w <= 0.0)
        {
            _12908 = float2(0.0);
            break;
        }
        _12908 = ((in.m_4298.xy / float2(in.m_4298.w)) - (in.m_4297.xy / float2(in.m_4297.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_4296 = _12908;
    return out;
}

