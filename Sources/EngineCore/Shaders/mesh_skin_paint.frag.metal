// Generated from mesh_skin_paint.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc and spirv-cross).
// spirv-fnv1a64: c050e4de543b5fb7
// glsl-fnv1a64: 8bb6ea71ab4562e0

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

struct _365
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

struct _1560
{
    uint _m0[1];
};

struct _2267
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

struct _2950
{
    float4 _m0[1024];
};

struct _2984
{
    float4 _m0[1024];
};

struct _2992
{
    float4 _m0[1024];
};

struct _3086
{
    uint4 _m0[1024];
};

struct _3107
{
    uint4 _m0[1024];
};

struct _3201
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
    float4 _m4;
    float4 _m5;
    float4 _m6;
};

constant float3 _23356 = {};
constant float2 _23394 = {};
constant float4 _23409 = {};
constant float _25996 = {};

constant spvUnsafeArray<float3, 4> _1041 = spvUnsafeArray<float3, 4>({ float3(1.0, 0.449999988079071044921875, 0.449999988079071044921875), float3(0.449999988079071044921875, 1.0, 0.449999988079071044921875), float3(0.5, 0.60000002384185791015625, 1.0), float3(1.0, 1.0, 0.4000000059604644775390625) });
constant spvUnsafeArray<float3, 6> _1358 = spvUnsafeArray<float3, 6>({ float3(0.0, 0.0, 1.0), float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0) });
constant spvUnsafeArray<float3, 6> _1367 = spvUnsafeArray<float3, 6>({ float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0) });
constant spvUnsafeArray<int4, 6> _1979 = spvUnsafeArray<int4, 6>({ int4(0, 0, 512, 256), int4(0, 256, 256, 128), int4(256, 256, 128, 64), int4(384, 256, 64, 32), int4(448, 256, 32, 16), int4(480, 256, 16, 8) });
constant spvUnsafeArray<float, 4> _3309 = spvUnsafeArray<float, 4>({ 0.00200000009499490261077880859375, 0.004999999888241291046142578125, 0.00999999977648258209228515625, 0.0199999995529651641845703125 });

struct fragment_main_out
{
    float4 m_6316 [[color(0)]];
    float2 m_6324 [[color(1)]];
};

struct fragment_main_in
{
    float3 m_2959 [[user(locn0)]];
    float3 m_2338 [[user(locn1)]];
    float2 m_4902 [[user(locn2)]];
    float4 m_5498 [[user(locn3)]];
    float3 m_2372 [[user(locn4)]];
    float4 m_5826 [[user(locn5)]];
    float4 m_6325 [[user(locn6)]];
    float4 m_6326 [[user(locn7)]];
    float4 m_2343 [[user(locn8)]];
    float4 m_5518 [[user(locn9)]];
    float4 m_6094 [[user(locn10)]];
    float3 m_2478 [[user(locn11)]];
    float3 m_2480 [[user(locn12)]];
    float3 m_2482 [[user(locn13)]];
};

fragment fragment_main_out fragment_main(fragment_main_in in [[stage_in]], constant _2267& _2269 [[buffer(2)]], constant _2950& _2952 [[buffer(3)]], constant _2984& _2986 [[buffer(4)]], constant _2992& _2994 [[buffer(5)]], constant _3086& _3088 [[buffer(6)]], constant _3107& _3109 [[buffer(7)]], constant _365& _367 [[buffer(15)]], constant _3201& _3203 [[buffer(16)]], const device _1560& _1562 [[buffer(22)]], texture2d<float> _387 [[texture(0)]], texture2d<float> _5489 [[texture(1)]], texture2d<float> _5905 [[texture(2)]], texture2d<float> _2735 [[texture(3)]], texture2d<float> _5589 [[texture(4)]], texture2d<float> _6179 [[texture(5)]], texture2d<float> _1917 [[texture(6)]], texture2d<float> _2023 [[texture(7)]], sampler _387Smplr [[sampler(0)]], sampler _1919 [[sampler(1)]], sampler _2025 [[sampler(7)]], float4 gl_FragCoord [[position]], bool gl_FrontFacing [[front_facing]])
{
    fragment_main_out out = {};
    float2 _5479 = float2(dot(_2269._m2.xy, in.m_4902) + _2269._m2.z, dot(_2269._m3.xy, in.m_4902) + _2269._m3.z);
    bool _5483 = _2269._m7.x > 0.0;
    float4 _23325;
    float3 _23343;
    float3 _23363;
    float2 _23382;
    float4 _23401;
    float2 _23426;
    float4 _23446;
    float2 _23473;
    float4 _23495;
    if (_5483)
    {
        float3 _6478 = fast::normalize(transpose(float3x3(in.m_2478, in.m_2480, in.m_2482)) * fast::normalize(in.m_2338));
        float3 _6484 = fast::max(abs(_6478) - float3(0.5), float3(0.0));
        float3 _6487 = _6484 * _6484;
        float3 _6499 = _6487 / float3(fast::max((_6487.x + _6487.y) + _6487.z, 9.9999999392252902907785028219223e-09));
        float3 _6502 = in.m_2372 * _2269._m7.x;
        float3 _6504 = dfdx(in.m_2372);
        float3 _6506 = _6504 * _2269._m7.x;
        float3 _6508 = dfdy(in.m_2372);
        float3 _6510 = _6508 * _2269._m7.x;
        bool _6569 = (_2269._m7.y > 0.5) && (_2269._m7.y < 1.5);
        float2 _23313;
        if (_6569)
        {
            _23313 = _6502.yz;
        }
        else
        {
            _23313 = float2(_6502.z, -_6502.y);
        }
        float2 _6518 = _23313 + _2269._m7.zw;
        bool _6586 = _2269._m7.y > 1.5;
        float2 _23314;
        if (_6586)
        {
            _23314 = _6502.zx;
        }
        else
        {
            _23314 = _6502.xz;
        }
        float2 _6523 = _23314 + _2269._m7.zw;
        float2 _23315;
        if (_6569)
        {
            _23315 = _6502.yx;
        }
        else
        {
            _23315 = float2(_6502.x, -_6502.y);
        }
        float2 _6528 = _23315 + _2269._m7.zw;
        float2 _23316;
        if (_6569)
        {
            _23316 = _6506.yz;
        }
        else
        {
            _23316 = float2(_6506.z, -_6506.y);
        }
        float2 _23317;
        if (_6569)
        {
            _23317 = _6510.yz;
        }
        else
        {
            _23317 = float2(_6510.z, -_6510.y);
        }
        float4 _6539 = float4(_23316, _23317);
        float2 _23318;
        if (_6586)
        {
            _23318 = _6506.zx;
        }
        else
        {
            _23318 = _6506.xz;
        }
        float2 _23319;
        if (_6586)
        {
            _23319 = _6510.zx;
        }
        else
        {
            _23319 = _6510.xz;
        }
        float4 _6550 = float4(_23318, _23319);
        float2 _23320;
        if (_6569)
        {
            _23320 = _6506.yx;
        }
        else
        {
            _23320 = float2(_6506.x, -_6506.y);
        }
        float2 _23321;
        if (_6569)
        {
            _23321 = _6510.yx;
        }
        else
        {
            _23321 = float2(_6510.x, -_6510.y);
        }
        float4 _6561 = float4(_23320, _23321);
        float _6725 = _6499.x;
        float4 _23322;
        if (_6725 > 0.0)
        {
            _23322 = _5489.sample(_1919, _6518, gradient2d(_6539.xy, _6539.zw)) * _6725;
        }
        else
        {
            _23322 = float4(0.0);
        }
        float _6744 = _6499.y;
        float4 _23323;
        if (_6744 > 0.0)
        {
            _23323 = _23322 + (_5489.sample(_1919, _6523, gradient2d(_6550.xy, _6550.zw)) * _6744);
        }
        else
        {
            _23323 = _23322;
        }
        float _6763 = _6499.z;
        float4 _23324;
        if (_6763 > 0.0)
        {
            _23324 = _23323 + (_5489.sample(_1919, _6528, gradient2d(_6561.xy, _6561.zw)) * _6763);
        }
        else
        {
            _23324 = _23323;
        }
        _23495 = _6561;
        _23473 = _6528;
        _23446 = _6550;
        _23426 = _6523;
        _23401 = _6539;
        _23382 = _6518;
        _23363 = _6499;
        _23343 = _6478;
        _23325 = _23324;
    }
    else
    {
        _23495 = _23409;
        _23473 = _23394;
        _23446 = _23409;
        _23426 = _23394;
        _23401 = _23409;
        _23382 = _23394;
        _23363 = _23356;
        _23343 = _23356;
        _23325 = _5489.sample(_1919, _5479);
    }
    float3 _5522 = ((in.m_5498.xyz * _2269._m0.xyz) * _23325.xyz) * in.m_5518.xyz;
    float3 _23328;
    if (_2269._m1.x > 0.5)
    {
        float2 _5537 = floor(in.m_2959.xz * float2(0.5));
        _23328 = _5522 * ((mod(abs(_5537.x + _5537.y), 2.0) < 0.5) ? 1.0 : 0.75);
    }
    else
    {
        _23328 = _5522;
    }
    float3 _23700;
    float _24289;
    float2 _24363;
    if (_2269._m3.w > 0.5)
    {
        float3 _6840;
        float2 _6847;
        float _23326;
        do
        {
            float3 _6811 = float4(_2269._m2.w, _2269._m3.w, 0.0, 0.0).xyy;
            float3 _6814 = floor(_6811 * float3(1.52587890625e-05));
            float3 _6819 = _6811 - (_6814 * 65536.0);
            float3 _6822 = floor(_6819 * float3(0.00390625));
            float3 _6830 = _6819 - (_6822 * 256.0);
            _6840 = (float3(_6830.x, _6822.x, _6814.x) * float3(0.0039215688593685626983642578125)) * 2.0;
            _6847 = float2(_6830.y, _6822.y) * float2(0.0039215688593685626983642578125);
            float _6850 = _6814.y - 128.0;
            float _6856 = floor(_6850 * 0.03125) * 0.3333333432674407958984375;
            float3 _6862 = fast::normalize(in.m_2338);
            float _6866 = dot(_6862, in.m_2343.xyz);
            float _6878 = (_6866 / fast::max(length(in.m_2343.xyz - (_6862 * _6866)), 9.9999999747524270787835121154785e-07)) * 25.5;
            if (((-24.0) + _6878) < (-2.0))
            {
                _23326 = 0.0;
                break;
            }
            float3 _6886 = in.m_2372 * (4.0 * exp2(mod(_6850, 32.0) * 0.3333333432674407958984375));
            float3 _6930 = floor(_6886);
            float3 _6933 = _6886 - _6930;
            float3 _6941 = (_6933 * _6933) * (float3(3.0) - (_6933 * 2.0));
            uint3 _7008 = uint3(int3(_6930));
            uint _7021 = (((_7008.x * 1597334677u) ^ (_7008.y * 3812015801u)) ^ (_7008.z * 2798796415u)) * 1597334677u;
            uint3 _7036 = uint3(int3(_6930 + float3(1.0, 0.0, 0.0)));
            uint _7049 = (((_7036.x * 1597334677u) ^ (_7036.y * 3812015801u)) ^ (_7036.z * 2798796415u)) * 1597334677u;
            float _6950 = _6941.x;
            uint3 _7064 = uint3(int3(_6930 + float3(0.0, 1.0, 0.0)));
            uint _7077 = (((_7064.x * 1597334677u) ^ (_7064.y * 3812015801u)) ^ (_7064.z * 2798796415u)) * 1597334677u;
            uint3 _7092 = uint3(int3(_6930 + float3(1.0, 1.0, 0.0)));
            uint _7105 = (((_7092.x * 1597334677u) ^ (_7092.y * 3812015801u)) ^ (_7092.z * 2798796415u)) * 1597334677u;
            float _6966 = _6941.y;
            uint3 _7120 = uint3(int3(_6930 + float3(0.0, 0.0, 1.0)));
            uint _7133 = (((_7120.x * 1597334677u) ^ (_7120.y * 3812015801u)) ^ (_7120.z * 2798796415u)) * 1597334677u;
            uint3 _7148 = uint3(int3(_6930 + float3(1.0, 0.0, 1.0)));
            uint _7161 = (((_7148.x * 1597334677u) ^ (_7148.y * 3812015801u)) ^ (_7148.z * 2798796415u)) * 1597334677u;
            uint3 _7176 = uint3(int3(_6930 + float3(0.0, 1.0, 1.0)));
            uint _7189 = (((_7176.x * 1597334677u) ^ (_7176.y * 3812015801u)) ^ (_7176.z * 2798796415u)) * 1597334677u;
            uint3 _7204 = uint3(int3(_6930 + float3(1.0)));
            uint _7217 = (((_7204.x * 1597334677u) ^ (_7204.y * 3812015801u)) ^ (_7204.z * 2798796415u)) * 1597334677u;
            float3 _6892 = (_6886 * 2.7000000476837158203125) + float3(17.299999237060546875, 5.099999904632568359375, 9.69999980926513671875);
            float3 _7243 = floor(_6892);
            float3 _7246 = _6892 - _7243;
            float3 _7254 = (_7246 * _7246) * (float3(3.0) - (_7246 * 2.0));
            uint3 _7321 = uint3(int3(_7243));
            uint _7334 = (((_7321.x * 1597334677u) ^ (_7321.y * 3812015801u)) ^ (_7321.z * 2798796415u)) * 1597334677u;
            uint3 _7349 = uint3(int3(_7243 + float3(1.0, 0.0, 0.0)));
            uint _7362 = (((_7349.x * 1597334677u) ^ (_7349.y * 3812015801u)) ^ (_7349.z * 2798796415u)) * 1597334677u;
            float _7263 = _7254.x;
            uint3 _7377 = uint3(int3(_7243 + float3(0.0, 1.0, 0.0)));
            uint _7390 = (((_7377.x * 1597334677u) ^ (_7377.y * 3812015801u)) ^ (_7377.z * 2798796415u)) * 1597334677u;
            uint3 _7405 = uint3(int3(_7243 + float3(1.0, 1.0, 0.0)));
            uint _7418 = (((_7405.x * 1597334677u) ^ (_7405.y * 3812015801u)) ^ (_7405.z * 2798796415u)) * 1597334677u;
            float _7279 = _7254.y;
            uint3 _7433 = uint3(int3(_7243 + float3(0.0, 0.0, 1.0)));
            uint _7446 = (((_7433.x * 1597334677u) ^ (_7433.y * 3812015801u)) ^ (_7433.z * 2798796415u)) * 1597334677u;
            uint3 _7461 = uint3(int3(_7243 + float3(1.0, 0.0, 1.0)));
            uint _7474 = (((_7461.x * 1597334677u) ^ (_7461.y * 3812015801u)) ^ (_7461.z * 2798796415u)) * 1597334677u;
            uint3 _7489 = uint3(int3(_7243 + float3(0.0, 1.0, 1.0)));
            uint _7502 = (((_7489.x * 1597334677u) ^ (_7489.y * 3812015801u)) ^ (_7489.z * 2798796415u)) * 1597334677u;
            uint3 _7517 = uint3(int3(_7243 + float3(1.0)));
            uint _7530 = (((_7517.x * 1597334677u) ^ (_7517.y * 3812015801u)) ^ (_7517.z * 2798796415u)) * 1597334677u;
            float _6897 = mix(0.449999988079071044921875, 0.0500000007450580596923828125, _6856);
            float _6901 = ((mix(mix(mix(float((_7021 ^ (_7021 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7049 ^ (_7049 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6950), mix(float((_7077 ^ (_7077 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7105 ^ (_7105 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6950), _6966), mix(mix(float((_7133 ^ (_7133 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7161 ^ (_7161 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6950), mix(float((_7189 ^ (_7189 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7217 ^ (_7217 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _6950), _6966), _6941.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_7334 ^ (_7334 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7362 ^ (_7362 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7263), mix(float((_7390 ^ (_7390 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7418 ^ (_7418 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7263), _7279), mix(mix(float((_7446 ^ (_7446 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7474 ^ (_7474 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7263), mix(float((_7502 ^ (_7502 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_7530 ^ (_7530 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _7263), _7279), _7254.z) * 0.3499999940395355224609375)) - 0.5;
            _23326 = smoothstep(-_6897, _6897, (_6878 + (-24.450000762939453125)) + (_6901 * mix(0.800000011920928955078125, 2.2000000476837158203125, _6856)));
            break;
        } while(false);
        _24363 = _6847;
        _24289 = _23326;
        _23700 = mix(_23328, (in.m_5498.xyz * _6840) * mix(float3(1.0), _23325.xyz * 2.0, float3(0.5)), float3(_23326));
    }
    else
    {
        _24363 = float2(0.0);
        _24289 = 0.0;
        _23700 = _23328;
    }
    float3 _5579 = fast::normalize(in.m_2338);
    bool _5583 = _2269._m6.w < (-0.5);
    float3 _23332;
    float3 _23340;
    float4 _24172;
    if (_5583)
    {
        float4 _5594 = _5589.sample(_1919, in.m_4902);
        float3 _5604 = in.m_2343.xyz - (_5579 * dot(_5579, in.m_2343.xyz));
        float3 _23331;
        if (dot(_5604, _5604) > 9.9999999600419720025001879548654e-13)
        {
            float3 _5612 = fast::normalize(_5604);
            _23331 = fast::normalize(((_5612 * ((_5594.x * 2.0) - 1.0)) + ((cross(_5579, _5612) * ((in.m_2343.w < 0.0) ? (-1.0) : 1.0)) * ((_5594.y * 2.0) - 1.0))) + (_5579 * ((_5594.z * 2.0) - 1.0)));
        }
        else
        {
            _23331 = _5579;
        }
        float3 _23358;
        if (_5483)
        {
            _23358 = fast::normalize(transpose(float3x3(in.m_2478, in.m_2480, in.m_2482)) * _23331);
        }
        else
        {
            _23358 = _23343;
        }
        _24172 = _5594;
        _23340 = _23358;
        _23332 = _23331;
    }
    else
    {
        _24172 = float4(0.5, 0.5, 1.0, 1.0);
        _23340 = _23343;
        _23332 = _5579;
    }
    bool _5668 = _2269._m6.y > 0.5;
    float3 _23518;
    if (_5668 && _5483)
    {
        bool _7577 = (_2269._m7.y > 0.5) && (_2269._m7.y < 1.5);
        float3 _7580 = sign(_23340 + float3(9.9999999747524270787835121154785e-07));
        float3 _23464;
        if (_23363.x > 0.0)
        {
            bool3 _7586 = bool3(_7577);
            float3 _7587 = select(float3(0.0, 0.0, 1.0), float3(0.0, 1.0, 0.0), _7586);
            float3 _7590 = select(float3(0.0, 1.0, 0.0), float3(0.0, 0.0, -1.0), _7586);
            float3 _7595 = float3(_7580.x, 0.0, 0.0);
            float4 _7708 = _2735.sample(_1919, _23382, gradient2d(_23401.xy, _23401.zw));
            float3 _23414;
            if (_2269._m6.z > 0.5)
            {
                float2 _23413;
                if (_2269._m6.z > 1.5)
                {
                    _23413 = _7708.xw;
                }
                else
                {
                    _23413 = _7708.xy;
                }
                float2 _7770 = (_23413 * 2.0) - float2(1.0);
                _23414 = float3(_7770, sqrt(fast::clamp(1.0 - dot(_7770, _7770), 0.0, 1.0)));
            }
            else
            {
                _23414 = (_7708.xyz * 2.0) - float3(1.0);
            }
            float2 _7792 = _23414.xy * _2269._m4.z;
            float3 _22528 = _23414;
            _22528.x = _7792.x;
            _22528.y = _7792.y;
            float3 _7720 = float3(dot(_23340, _7587), dot(_23340, _7590), dot(_23340, _7595)) + float3(0.0, 0.0, 1.0);
            float3 _7722 = _22528 * float3(-1.0, -1.0, 1.0);
            float3 _7733 = ((_7720 * dot(_7720, _7722)) / float3(_7720.z)) - _7722;
            _23464 = (((_7587 * _7733.x) + (_7590 * _7733.y)) + (_7595 * _7733.z)) * _23363.x;
        }
        else
        {
            _23464 = float3(0.0);
        }
        float3 _23513;
        if (_23363.y > 0.0)
        {
            bool3 _7611 = bool3(_2269._m7.y > 1.5);
            float3 _7612 = select(float3(1.0, 0.0, 0.0), float3(0.0, 0.0, 1.0), _7611);
            float3 _7616 = select(float3(0.0, 0.0, -1.0), float3(-1.0, 0.0, 0.0), _7611);
            float3 _7621 = float3(0.0, _7580.y, 0.0);
            float4 _7813 = _2735.sample(_1919, _23426, gradient2d(_23446.xy, _23446.zw));
            float3 _23458;
            if (_2269._m6.z > 0.5)
            {
                float2 _23457;
                if (_2269._m6.z > 1.5)
                {
                    _23457 = _7813.xw;
                }
                else
                {
                    _23457 = _7813.xy;
                }
                float2 _7875 = (_23457 * 2.0) - float2(1.0);
                _23458 = float3(_7875, sqrt(fast::clamp(1.0 - dot(_7875, _7875), 0.0, 1.0)));
            }
            else
            {
                _23458 = (_7813.xyz * 2.0) - float3(1.0);
            }
            float2 _7897 = _23458.xy * _2269._m4.z;
            float3 _22539 = _23458;
            _22539.x = _7897.x;
            _22539.y = _7897.y;
            float3 _7825 = float3(dot(_23340, _7612), dot(_23340, _7616), dot(_23340, _7621)) + float3(0.0, 0.0, 1.0);
            float3 _7827 = _22539 * float3(-1.0, -1.0, 1.0);
            float3 _7838 = ((_7825 * dot(_7825, _7827)) / float3(_7825.z)) - _7827;
            _23513 = _23464 + ((((_7612 * _7838.x) + (_7616 * _7838.y)) + (_7621 * _7838.z)) * _23363.y);
        }
        else
        {
            _23513 = _23464;
        }
        float3 _23514;
        if (_23363.z > 0.0)
        {
            bool3 _7636 = bool3(_7577);
            float3 _7637 = select(float3(1.0, 0.0, 0.0), float3(0.0, 1.0, 0.0), _7636);
            float3 _7640 = select(float3(0.0, 1.0, 0.0), float3(-1.0, 0.0, 0.0), _7636);
            float3 _7645 = float3(0.0, 0.0, _7580.z);
            float4 _7918 = _2735.sample(_1919, _23473, gradient2d(_23495.xy, _23495.zw));
            float3 _23507;
            if (_2269._m6.z > 0.5)
            {
                float2 _23506;
                if (_2269._m6.z > 1.5)
                {
                    _23506 = _7918.xw;
                }
                else
                {
                    _23506 = _7918.xy;
                }
                float2 _7980 = (_23506 * 2.0) - float2(1.0);
                _23507 = float3(_7980, sqrt(fast::clamp(1.0 - dot(_7980, _7980), 0.0, 1.0)));
            }
            else
            {
                _23507 = (_7918.xyz * 2.0) - float3(1.0);
            }
            float2 _8002 = _23507.xy * _2269._m4.z;
            float3 _22550 = _23507;
            _22550.x = _8002.x;
            _22550.y = _8002.y;
            float3 _7930 = float3(dot(_23340, _7637), dot(_23340, _7640), dot(_23340, _7645)) + float3(0.0, 0.0, 1.0);
            float3 _7932 = _22550 * float3(-1.0, -1.0, 1.0);
            float3 _7943 = ((_7930 * dot(_7930, _7932)) / float3(_7930.z)) - _7932;
            _23514 = _23513 + ((((_7637 * _7943.x) + (_7640 * _7943.y)) + (_7645 * _7943.z)) * _23363.z);
        }
        else
        {
            _23514 = _23513;
        }
        float3 _7666 = cross(in.m_2478, in.m_2480);
        _23518 = fast::normalize((float3x3(cross(in.m_2480, in.m_2482), cross(in.m_2482, in.m_2478), _7666) * _23514) * ((dot(_7666, in.m_2482) < 0.0) ? (-1.0) : 1.0));
    }
    else
    {
        float3 _23519;
        if (_5668)
        {
            float3 _5689 = in.m_2343.xyz - (_23332 * dot(_23332, in.m_2343.xyz));
            float3 _23520;
            if (dot(_5689, _5689) > 9.9999999600419720025001879548654e-13)
            {
                float3 _5697 = fast::normalize(_5689);
                float4 _5712 = _2735.sample(_1919, _5479);
                float3 _23335;
                if (_2269._m6.z > 0.5)
                {
                    float2 _23334;
                    if (_2269._m6.z > 1.5)
                    {
                        _23334 = _5712.xw;
                    }
                    else
                    {
                        _23334 = _5712.xy;
                    }
                    float2 _5733 = (_23334 * 2.0) - float2(1.0);
                    _23335 = float3(_5733, sqrt(fast::clamp(1.0 - dot(_5733, _5733), 0.0, 1.0)));
                }
                else
                {
                    _23335 = (_5712.xyz * 2.0) - float3(1.0);
                }
                float2 _5755 = _23335.xy * _2269._m4.z;
                _23520 = fast::normalize(((_5697 * _5755.x) + ((cross(_23332, _5697) * ((in.m_2343.w < 0.0) ? (-1.0) : 1.0)) * _5755.y)) + (_23332 * _23335.z));
            }
            else
            {
                _23520 = _23332;
            }
            _23519 = _23520;
        }
        else
        {
            _23519 = _23332;
        }
        _23518 = _23519;
    }
    bool _5778 = _2269._m5.w > 0.5;
    float _23515;
    if (_5778)
    {
        _23515 = fast::clamp(_2269._m1.z, 0.0, 1.0);
    }
    else
    {
        _23515 = 0.0;
    }
    bool _5794;
    if (_5778)
    {
        _5794 = !gl_FrontFacing;
    }
    else
    {
        _5794 = _5778;
    }
    float3 _23630;
    if (_5794 && (_23515 <= 0.0))
    {
        _23630 = -_23518;
    }
    else
    {
        _23630 = _23518;
    }
    float3 _5806 = fast::normalize(_367._m4.xyz);
    float3 _5812 = _367._m6.xyz - in.m_2959;
    float3 _5813 = fast::normalize(_5812);
    float3 _5818 = fast::normalize(_5806 + _5813);
    float3 _5824 = _5579 * (gl_FrontFacing ? 1.0 : (-1.0));
    bool _5829 = in.m_5826.x > 0.5;
    float3 _24429;
    float _24472;
    if ((_367._m5.w > 0.5) && _5829)
    {
        float _8044;
        float _23598;
        float3 _23599;
        do
        {
            int _8036 = int(_367._m21.x);
            _8044 = dot(_367._m20.xyz, in.m_2959) + _367._m20.w;
            int _23521;
            _23521 = 0;
            for (;;)
            {
                bool _8050 = _23521 < (_8036 - 1);
                bool _8058;
                if (_8050)
                {
                    _8058 = _8044 > _367._m16[_23521];
                }
                else
                {
                    _8058 = _8050;
                }
                if (_8058)
                {
                    _23521++;
                    continue;
                }
                else
                {
                    break;
                }
            }
            if (_8044 > _367._m16[_23521])
            {
                _23599 = float3(1.0);
                _23598 = 1.0;
                break;
            }
            float _8179;
            bool _8180;
            float _8076 = dot(_5824, _5806);
            float _8082 = sqrt(fast::max(1.0 - (_8076 * _8076), 0.0));
            float _23523;
            do
            {
                _8179 = _367._m25.z;
                _8180 = _8179 <= 0.0;
                if (_8180)
                {
                    _23523 = _367._m22.z;
                    break;
                }
                _23523 = fast::max(_367._m25.w * (length(float3(_367._m14[_23521][0].x, _367._m14[_23521][1].x, _367._m14[_23521][2].x)) / length(float3(_367._m14[0][0].x, _367._m14[0][1].x, _367._m14[0][2].x))), fast::min(_367._m25.w, 1.0));
                break;
            } while(false);
            float _23541;
            do
            {
                float4 _8237 = _367._m14[_23521] * float4(in.m_2959 + (_5824 * (_367._m18[_23521] * (1.0 + (_23523 * _8082)))), 1.0);
                float _8240 = _8237.x;
                bool _8241 = _8240 < 0.0;
                bool _8248;
                if (!_8241)
                {
                    _8248 = _8240 > 1.0;
                }
                else
                {
                    _8248 = _8241;
                }
                bool _8255;
                if (!_8248)
                {
                    _8255 = _8237.y < 0.0;
                }
                else
                {
                    _8255 = _8248;
                }
                bool _8262;
                if (!_8255)
                {
                    _8262 = _8237.y > 1.0;
                }
                else
                {
                    _8262 = _8255;
                }
                if (_8262)
                {
                    _23541 = 1.0;
                    break;
                }
                float2 _8275 = float2(float(_23521 & 1), float(_23521 >> 1)) * _367._m23.xy;
                float _8282 = fast::min(_8237.z, 1.0) - _367._m19[_23521];
                float2 _8305 = _8275 + (_8237.xy * _367._m23.xy);
                float2 _8318 = _367._m22.xy * 0.5;
                float4 _8331 = float4(_8275 + _8318, (_8275 + _367._m23.xy) - _8318);
                float _23539;
                do
                {
                    int _8348 = int(_8179);
                    if (_8348 > 0)
                    {
                        float2 _8382 = _367._m22.xy * _23523;
                        float _8384 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _367._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                        float _8392 = 1.0 / float(_8348);
                        float _23537;
                        float _23538;
                        float2 _23540;
                        _23540 = float2(cos(_8384), sin(_8384));
                        _23538 = 0.0;
                        _23537 = 0.0;
                        for (int _23536 = 0; _23536 < _8348; )
                        {
                            float _8403 = (float(_23536) + 0.5) * _8392;
                            float _8410 = 1.0 - (0.5 * _8403);
                            float2 _8420 = fast::clamp(_8305 + ((_23540 * sqrt(_8403)) * _8382), _8331.xy, _8331.zw);
                            _23540 = float2((_23540.x * (-0.7373688220977783203125)) - (_23540.y * 0.675490319728851318359375), (_23540.x * 0.675490319728851318359375) + (_23540.y * (-0.7373688220977783203125)));
                            _23538 += _8410;
                            _23537 += (_8410 * spvDepthCast(_387).sample_compare(_387Smplr, float3(_8420, _8282).xy, _8282));
                            _23536++;
                            continue;
                        }
                        _23539 = _23537 / _23538;
                        break;
                    }
                    float _23535;
                    do
                    {
                        int _8496 = int(_367._m22.z);
                        if (_8496 <= 0)
                        {
                            _23535 = spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_8305, _8331.xy, _8331.zw), _8282).xy, _8282);
                            break;
                        }
                        float2 _8519 = (_8305 / _367._m22.xy) + float2(0.5);
                        float2 _8520 = floor(_8519);
                        float2 _8525 = _8519 - _8520;
                        float2 _8528 = _8520 - float2(0.5);
                        bool _8532 = _8496 == 1;
                        spvUnsafeArray<float2, 3> _8480;
                        spvUnsafeArray<float2, 3> _8481;
                        if (_8532)
                        {
                            float2 _8535 = _8525 * 2.0;
                            _8480[0] = float2(3.0) - _8535;
                            _8480[1] = float2(1.0) + _8535;
                            _8481[0] = ((float2(2.0) - _8525) / _8480[0]) - float2(1.0);
                            _8481[1] = (_8525 / _8480[1]) + float2(1.0);
                        }
                        else
                        {
                            float2 _8562 = _8525 * 3.0;
                            _8480[0] = float2(4.0) - _8562;
                            _8480[1] = float2(7.0);
                            _8480[2] = float2(1.0) + _8562;
                            _8481[0] = ((float2(3.0) - (_8525 * 2.0)) / _8480[0]) - float2(2.0);
                            _8481[1] = (float2(3.0) + _8525) / _8480[1];
                            _8481[2] = (_8525 / _8480[2]) + float2(2.0);
                        }
                        int _26007 = _8532 ? 2 : 3;
                        int _23525;
                        float _23528;
                        _23528 = 0.0;
                        _23525 = 0;
                        float _23534;
                        for (; _23525 < _26007; _23528 = _23534, _23525++)
                        {
                            _23534 = _23528;
                            for (int _23531 = 0; _23531 < _26007; )
                            {
                                float2 _8624 = fast::clamp(_367._m22.xy * (_8528 + float2(_8481[_23531].x, _8481[_23525].y)), _8331.xy, _8331.zw);
                                _23534 += ((_8480[_23531].x * _8480[_23525].y) * spvDepthCast(_387).sample_compare(_387Smplr, float3(_8624, _8282).xy, _8282));
                                _23531++;
                                continue;
                            }
                        }
                        _23535 = _23528 * (_8532 ? 0.0625 : 0.0069444444961845874786376953125);
                        break;
                    } while(false);
                    _23539 = _23535;
                    break;
                } while(false);
                _23541 = _23539;
                break;
            } while(false);
            float3 _23593;
            float _23596;
            if (_8044 > _367._m17[_23521])
            {
                float _8118 = (_8044 - _367._m17[_23521]) / (_367._m16[_23521] - _367._m17[_23521]);
                int _8120 = _23521 + 1;
                float3 _23594;
                float _23597;
                if (_8120 < _8036)
                {
                    float _23552;
                    do
                    {
                        if (_8180)
                        {
                            _23552 = _367._m22.z;
                            break;
                        }
                        _23552 = fast::max(_367._m25.w * (length(float3(_367._m14[_8120][0].x, _367._m14[_8120][1].x, _367._m14[_8120][2].x)) / length(float3(_367._m14[0][0].x, _367._m14[0][1].x, _367._m14[0][2].x))), fast::min(_367._m25.w, 1.0));
                        break;
                    } while(false);
                    float _23571;
                    do
                    {
                        float4 _8723 = _367._m14[_8120] * float4(in.m_2959 + (_5824 * (_367._m18[_8120] * (1.0 + (_23552 * _8082)))), 1.0);
                        float _8726 = _8723.x;
                        bool _8727 = _8726 < 0.0;
                        bool _8734;
                        if (!_8727)
                        {
                            _8734 = _8726 > 1.0;
                        }
                        else
                        {
                            _8734 = _8727;
                        }
                        bool _8741;
                        if (!_8734)
                        {
                            _8741 = _8723.y < 0.0;
                        }
                        else
                        {
                            _8741 = _8734;
                        }
                        bool _8748;
                        if (!_8741)
                        {
                            _8748 = _8723.y > 1.0;
                        }
                        else
                        {
                            _8748 = _8741;
                        }
                        if (_8748)
                        {
                            _23571 = 1.0;
                            break;
                        }
                        float2 _8761 = float2(float(_8120 & 1), float(_8120 >> 1)) * _367._m23.xy;
                        float _8768 = fast::min(_8723.z, 1.0) - _367._m19[_8120];
                        float2 _8791 = _8761 + (_8723.xy * _367._m23.xy);
                        float2 _8804 = _367._m22.xy * 0.5;
                        float4 _8817 = float4(_8761 + _8804, (_8761 + _367._m23.xy) - _8804);
                        float _23569;
                        do
                        {
                            int _8834 = int(_8179);
                            if (_8834 > 0)
                            {
                                float2 _8868 = _367._m22.xy * _23552;
                                float _8870 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _367._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _8878 = 1.0 / float(_8834);
                                float _23567;
                                float _23568;
                                float2 _23570;
                                _23570 = float2(cos(_8870), sin(_8870));
                                _23568 = 0.0;
                                _23567 = 0.0;
                                for (int _23566 = 0; _23566 < _8834; )
                                {
                                    float _8889 = (float(_23566) + 0.5) * _8878;
                                    float _8896 = 1.0 - (0.5 * _8889);
                                    float2 _8906 = fast::clamp(_8791 + ((_23570 * sqrt(_8889)) * _8868), _8817.xy, _8817.zw);
                                    _23570 = float2((_23570.x * (-0.7373688220977783203125)) - (_23570.y * 0.675490319728851318359375), (_23570.x * 0.675490319728851318359375) + (_23570.y * (-0.7373688220977783203125)));
                                    _23568 += _8896;
                                    _23567 += (_8896 * spvDepthCast(_387).sample_compare(_387Smplr, float3(_8906, _8768).xy, _8768));
                                    _23566++;
                                    continue;
                                }
                                _23569 = _23567 / _23568;
                                break;
                            }
                            float _23565;
                            do
                            {
                                int _8982 = int(_367._m22.z);
                                if (_8982 <= 0)
                                {
                                    _23565 = spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_8791, _8817.xy, _8817.zw), _8768).xy, _8768);
                                    break;
                                }
                                float2 _9005 = (_8791 / _367._m22.xy) + float2(0.5);
                                float2 _9006 = floor(_9005);
                                float2 _9011 = _9005 - _9006;
                                float2 _9014 = _9006 - float2(0.5);
                                bool _9018 = _8982 == 1;
                                spvUnsafeArray<float2, 3> _8966;
                                spvUnsafeArray<float2, 3> _8967;
                                if (_9018)
                                {
                                    float2 _9021 = _9011 * 2.0;
                                    _8966[0] = float2(3.0) - _9021;
                                    _8966[1] = float2(1.0) + _9021;
                                    _8967[0] = ((float2(2.0) - _9011) / _8966[0]) - float2(1.0);
                                    _8967[1] = (_9011 / _8966[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _9048 = _9011 * 3.0;
                                    _8966[0] = float2(4.0) - _9048;
                                    _8966[1] = float2(7.0);
                                    _8966[2] = float2(1.0) + _9048;
                                    _8967[0] = ((float2(3.0) - (_9011 * 2.0)) / _8966[0]) - float2(2.0);
                                    _8967[1] = (float2(3.0) + _9011) / _8966[1];
                                    _8967[2] = (_9011 / _8966[2]) + float2(2.0);
                                }
                                int _26009 = _9018 ? 2 : 3;
                                int _23555;
                                float _23558;
                                _23558 = 0.0;
                                _23555 = 0;
                                float _23564;
                                for (; _23555 < _26009; _23558 = _23564, _23555++)
                                {
                                    _23564 = _23558;
                                    for (int _23561 = 0; _23561 < _26009; )
                                    {
                                        float2 _9110 = fast::clamp(_367._m22.xy * (_9014 + float2(_8967[_23561].x, _8967[_23555].y)), _8817.xy, _8817.zw);
                                        _23564 += ((_8966[_23561].x * _8966[_23555].y) * spvDepthCast(_387).sample_compare(_387Smplr, float3(_9110, _8768).xy, _8768));
                                        _23561++;
                                        continue;
                                    }
                                }
                                _23565 = _23558 * (_9018 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _23569 = _23565;
                            break;
                        } while(false);
                        _23571 = _23569;
                        break;
                    } while(false);
                    _23597 = mix(_23541, _23571, _8118);
                    _23594 = mix(_1041[_23521], _1041[_8120], float3(_8118));
                }
                else
                {
                    _23597 = mix(_23541, 1.0, _8118);
                    _23594 = _1041[_23521];
                }
                _23596 = _23597;
                _23593 = _23594;
            }
            else
            {
                _23596 = _23541;
                _23593 = _1041[_23521];
            }
            _23599 = select(float3(1.0), _23593, bool3(_367._m22.w > 0.5));
            _23598 = _23596;
            break;
        } while(false);
        float _24473;
        if (_23598 > 0.0)
        {
            float _23679;
            do
            {
                float _9171 = smoothstep(0.0, 0.0500000007450580596923828125, dot(_23630, _5806));
                if ((_367._m21.y < 0.5) || (_9171 <= 0.0))
                {
                    _23679 = 1.0;
                    break;
                }
                int _9182 = int(_367._m24.w);
                int2 _9185 = int2(gl_FragCoord.xy);
                float2 _9192 = float2(_9185) / float2(float(1 << _9182));
                int2 _9196 = _9185 >> int2(_9182);
                int _9199 = int(_367._m21.y);
                float _9210 = (0.004999999888241291046142578125 * _8044) + 0.001000000047497451305389404296875;
                float _9212 = 0.100000001490116119384765625 * _8044;
                float _23657;
                float _23658;
                float _23659;
                _23659 = 0.0;
                _23658 = 255.0;
                _23657 = 0.0;
                float _23665;
                float _23670;
                float _23674;
                float _25745;
                int _23656 = -1;
                float _23666 = _9212;
                for (; _23656 <= 1; _23659 = _23670, _23658 = _25745, _23657 = _23674, _23656++, _23666 = _23665)
                {
                    _23674 = _23657;
                    _23670 = _23659;
                    _23665 = _23666;
                    _25745 = _23658;
                    float _25746;
                    float _25754;
                    float _25756;
                    float _25757;
                    for (int _23661 = -1; _23661 <= 1; _23674 = _25757, _23670 = _25756, _23665 = _25754, _23661++, _25745 = _25746)
                    {
                        int2 _9227 = _9196 + int2(_23661, _23656);
                        int _9229 = _9227.x;
                        bool _9230 = _9229 < 0;
                        bool _9237;
                        if (!_9230)
                        {
                            _9237 = _9227.y < 0;
                        }
                        else
                        {
                            _9237 = _9230;
                        }
                        bool _9245;
                        if (!_9237)
                        {
                            _9245 = _9229 >= _9199;
                        }
                        else
                        {
                            _9245 = _9237;
                        }
                        if (_9245)
                        {
                            _25757 = _23674;
                            _25756 = _23670;
                            _25754 = _23665;
                            _25746 = _25745;
                            continue;
                        }
                        float2 _9254 = fast::max(float2(1.5) - abs(_9192 - float2(_9227)), float2(0.0));
                        float _9259 = _9254.x * _9254.y;
                        int _9266 = (_9227.y * _9199) + _9229;
                        float _9274 = abs(as_type<float>(_1562._m0[_9266] & 4294967040u) - _8044);
                        bool _9277 = _9274 < _23665;
                        float _25749;
                        if (_9277)
                        {
                            _25749 = float(_1562._m0[_9266] & 255u);
                        }
                        else
                        {
                            _25749 = _25745;
                        }
                        float _26012 = _9277 ? _9274 : _23665;
                        if ((_9259 <= 0.0) || (_9274 > _9210))
                        {
                            _25757 = _23674;
                            _25756 = _23670;
                            _25754 = _26012;
                            _25746 = _25749;
                            continue;
                        }
                        _25757 = _23674 + _9259;
                        _25756 = _23670 + (_9259 * float(_1562._m0[_9266] & 255u));
                        _25754 = _26012;
                        _25746 = _25749;
                    }
                }
                float _23660;
                if (_23657 > 0.0)
                {
                    _23660 = _23659 / (255.0 * _23657);
                }
                else
                {
                    _23660 = _23658 * 0.0039215688593685626983642578125;
                }
                _23679 = mix(1.0, _23660, _9171);
                break;
            } while(false);
            _24473 = _23598 * _23679;
        }
        else
        {
            _24473 = _23598;
        }
        _24472 = _24473;
        _24429 = _23700 * _23599;
    }
    else
    {
        _24472 = 1.0;
        _24429 = _23700;
    }
    float3 _5868 = _367._m5.xyz * _367._m4.w;
    float _24119;
    if (_2269._m6.w > 0.5)
    {
        _24119 = 1.0;
    }
    else
    {
        float4 _24118;
        if (_5483)
        {
            float4 _24012;
            if (_23363.x > 0.0)
            {
                _24012 = _5589.sample(_1919, _23382, gradient2d(_23401.xy, _23401.zw)) * _23363.x;
            }
            else
            {
                _24012 = float4(0.0);
            }
            float4 _24116;
            if (_23363.y > 0.0)
            {
                _24116 = _24012 + (_5589.sample(_1919, _23426, gradient2d(_23446.xy, _23446.zw)) * _23363.y);
            }
            else
            {
                _24116 = _24012;
            }
            float4 _24117;
            if (_23363.z > 0.0)
            {
                _24117 = _24116 + (_5589.sample(_1919, _23473, gradient2d(_23495.xy, _23495.zw)) * _23363.z);
            }
            else
            {
                _24117 = _24116;
            }
            _24118 = _24117;
        }
        else
        {
            _24118 = _5589.sample(_1919, _5479);
        }
        _24119 = 1.0 + (_2269._m4.w * (_24118.x - 1.0));
    }
    float _24226;
    if (_5583)
    {
        float4 _24158;
        if (_5483)
        {
            float4 _24144;
            if (_23363.x > 0.0)
            {
                _24144 = _5905.sample(_1919, _23382, gradient2d(_23401.xy, _23401.zw)) * _23363.x;
            }
            else
            {
                _24144 = float4(0.0);
            }
            float4 _24156;
            if (_23363.y > 0.0)
            {
                _24156 = _24144 + (_5905.sample(_1919, _23426, gradient2d(_23446.xy, _23446.zw)) * _23363.y);
            }
            else
            {
                _24156 = _24144;
            }
            float4 _24157;
            if (_23363.z > 0.0)
            {
                _24157 = _24156 + (_5905.sample(_1919, _23473, gradient2d(_23495.xy, _23495.zw)) * _23363.z);
            }
            else
            {
                _24157 = _24156;
            }
            _24158 = _24157;
        }
        else
        {
            _24158 = _5905.sample(_1919, _5479);
        }
        _24226 = (1.0 + (_2269._m4.w * (_24158.x - 1.0))) * _24172.w;
    }
    else
    {
        _24226 = _24119;
    }
    float _5924 = abs(in.m_2343.w);
    float _24487;
    if (_5924 > 0.0)
    {
        _24487 = _24226 * fast::min(_5924, 1.0);
    }
    else
    {
        _24487 = _24226;
    }
    float3 _25196;
    float3 _25354;
    if (!_5778)
    {
        float _5941 = dot(_23630, _5806);
        float3 _25188;
        if (_367._m29.x > 0.5)
        {
            float _9506 = (_367._m29.z * _23630.x) - (_367._m29.w * _23630.z);
            float _9519 = (_367._m29.w * _23630.x) + (_367._m29.z * _23630.z);
            float _9537 = 1.09254801273345947265625 * _9506;
            spvUnsafeArray<float, 9> _22428 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _23630.y, 0.48860299587249755859375 * _9519, 0.48860299587249755859375 * _9506, _9537 * _23630.y, (1.09254801273345947265625 * _23630.y) * _9519, 0.3153919875621795654296875 * (((3.0 * _9519) * _9519) - 1.0), _9537 * _9519, 0.546274006366729736328125 * ((_9506 * _9506) - (_23630.y * _23630.y)) });
            spvUnsafeArray<float, 9> _9451 = _22428;
            float3 _25187;
            _25187 = float3(0.0);
            for (int _25186 = 0; _25186 < 9; )
            {
                _25187 += (_1917.read(uint2((int2(496, 256) + int2(_25186, 0))), 0).xyz * _9451[_25186]);
                _25186++;
                continue;
            }
            _25188 = fast::max(_25187, float3(0.0)) * _367._m29.y;
        }
        else
        {
            _25188 = mix(_367._m9.xyz, _367._m8.xyz, float3((_23630.y * 0.5) + 0.5)) * _367._m8.w;
        }
        float3 _5991 = (_24429 * ((_25188 * _24487) + ((_5868 * fast::max(_5941, 0.0)) * _24472))) + ((_5868 * ((powr(fast::max(dot(_23630, _5818), 0.0), _2269._m1.w) * _2269._m1.z) * step(0.0, _5941))) * _24472);
        float3 _25197;
        if (_367._m13.w > 0.5)
        {
            float2 _9622 = fast::clamp(floor(gl_FragCoord.xy * _367._m12.xy), float2(0.0), _367._m13.xy - float2(1.0));
            uint _9650 = uint((((fast::clamp(floor((log2(fast::max(dot(_367._m11.xyz, in.m_2959) + _367._m11.w, 9.9999999747524270787835121154785e-07)) * _367._m12.z) + _367._m12.w), 0.0, _367._m13.z - 1.0) * _367._m13.y) + _9622.y) * _367._m13.x) + _9622.x);
            uint _9652 = _9650 >> uint(2);
            uint _9654 = _9650 & 3u;
            uint _9658 = _3088._m0[_9652][_9654] & 65535u;
            uint _9660 = _3088._m0[_9652][_9654] >> uint(16);
            float3 _25198;
            _25198 = _5991;
            float3 _6071;
            spvUnsafeArray<float2, 3> _10224;
            spvUnsafeArray<float2, 3> _10225;
            spvUnsafeArray<float2, 3> _10587;
            spvUnsafeArray<float2, 3> _10588;
            for (uint _25195 = _9658; _25195 < (_9658 + _9660); _25198 = _6071, _25195++)
            {
                uint _9666 = _25195 / 3u;
                uint _9679 = (_3109._m0[_9666 >> uint(2)][_9666 & 3u] >> ((_25195 - (_9666 * 3u)) * 10u)) & 1023u;
                float3 _9696 = _2952._m0[_9679].xyz - in.m_2959;
                float _9699 = dot(_9696, _9696);
                float _9703 = _9699 * _2952._m0[_9679].w;
                float _9708 = fast::clamp(1.0 - (_9703 * _9703), 0.0, 1.0);
                float3 _9713 = _9696 * rsqrt(fast::max(_9699, 9.9999999392252902907785028219223e-09));
                float _9731 = fast::clamp((dot(-_9713, _2994._m0[_9679].xyz) * _2986._m0[_9679].w) + _2994._m0[_9679].w, 0.0, 1.0);
                float3 _9744 = _2986._m0[_9679].xyz * ((((_9708 * _9708) * _9731) * _9731) / fast::max(_9699, 9.9999997473787516355514526367188e-05));
                float3 _25700;
                if (_5829)
                {
                    float _25634;
                    do
                    {
                        uint _9782 = uint(_367._m21.z);
                        if (_9679 < _9782)
                        {
                            float _9804 = _367._m26[_9679].z * fast::max((_367._m15[_9679] * float4(in.m_2959, 1.0)).w, 0.0);
                            float4 _9828 = _367._m15[_9679] * float4((in.m_2959 + (_5824 * (_9804 * _367._m25.x))) + (_9713 * (_9804 * _367._m25.y)), 1.0);
                            float _9830 = _9828.w;
                            if (_9830 <= 0.0)
                            {
                                _25634 = 1.0;
                                break;
                            }
                            float3 _9839 = _9828.xyz / float3(_9830);
                            float _9841 = _9839.x;
                            bool _9842 = _9841 < 0.0;
                            bool _9849;
                            if (!_9842)
                            {
                                _9849 = _9841 > 1.0;
                            }
                            else
                            {
                                _9849 = _9842;
                            }
                            bool _9856;
                            if (!_9849)
                            {
                                _9856 = _9839.y < 0.0;
                            }
                            else
                            {
                                _9856 = _9849;
                            }
                            bool _9863;
                            if (!_9856)
                            {
                                _9863 = _9839.y > 1.0;
                            }
                            else
                            {
                                _9863 = _9856;
                            }
                            bool _9870;
                            if (!_9863)
                            {
                                _9870 = _9839.z > 1.0;
                            }
                            else
                            {
                                _9870 = _9863;
                            }
                            if (_9870)
                            {
                                _25634 = 1.0;
                                break;
                            }
                            float _9876 = _9839.z;
                            float2 _10049 = _367._m26[_9679].xy + (_9839.xy * _367._m23.zw);
                            float2 _10062 = _367._m22.xy * 0.5;
                            float4 _10075 = float4(_367._m26[_9679].xy + _10062, (_367._m26[_9679].xy + _367._m23.zw) - _10062);
                            float _25632;
                            do
                            {
                                int _10092 = int(_367._m25.z);
                                if (_10092 > 0)
                                {
                                    float2 _10126 = _367._m22.xy * _367._m25.w;
                                    float _10128 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _367._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _10136 = 1.0 / float(_10092);
                                    float _25630;
                                    float _25631;
                                    float2 _25633;
                                    _25633 = float2(cos(_10128), sin(_10128));
                                    _25631 = 0.0;
                                    _25630 = 0.0;
                                    for (int _25629 = 0; _25629 < _10092; )
                                    {
                                        float _10147 = (float(_25629) + 0.5) * _10136;
                                        float2 _10151 = _25633 * sqrt(_10147);
                                        float _10154 = 1.0 - (0.5 * _10147);
                                        _25633 = float2((_25633.x * (-0.7373688220977783203125)) - (_25633.y * 0.675490319728851318359375), (_25633.x * 0.675490319728851318359375) + (_25633.y * (-0.7373688220977783203125)));
                                        _25631 += _10154;
                                        _25630 += (_10154 * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_10049 + (_10151 * _10126), _10075.xy, _10075.zw), _9876).xy, _9876));
                                        _25629++;
                                        continue;
                                    }
                                    _25632 = _25630 / _25631;
                                    break;
                                }
                                float _25628;
                                do
                                {
                                    int _10240 = int(_367._m22.z);
                                    if (_10240 <= 0)
                                    {
                                        float2 _10250 = fast::clamp(_10049, _10075.xy, _10075.zw);
                                        _25628 = spvDepthCast(_387).sample_compare(_387Smplr, float3(_10250, _9876).xy, _9876);
                                        break;
                                    }
                                    float2 _10263 = (_10049 / _367._m22.xy) + float2(0.5);
                                    float2 _10264 = floor(_10263);
                                    float2 _10269 = _10263 - _10264;
                                    float2 _10272 = _10264 - float2(0.5);
                                    bool _10276 = _10240 == 1;
                                    if (_10276)
                                    {
                                        float2 _10279 = _10269 * 2.0;
                                        _10224[0] = float2(3.0) - _10279;
                                        _10224[1] = float2(1.0) + _10279;
                                        _10225[0] = ((float2(2.0) - _10269) / _10224[0]) - float2(1.0);
                                        _10225[1] = (_10269 / _10224[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _10306 = _10269 * 3.0;
                                        _10224[0] = float2(4.0) - _10306;
                                        _10224[1] = float2(7.0);
                                        _10224[2] = float2(1.0) + _10306;
                                        _10225[0] = ((float2(3.0) - (_10269 * 2.0)) / _10224[0]) - float2(2.0);
                                        _10225[1] = (float2(3.0) + _10269) / _10224[1];
                                        _10225[2] = (_10269 / _10224[2]) + float2(2.0);
                                    }
                                    int _26014 = _10276 ? 2 : 3;
                                    int _25618;
                                    float _25621;
                                    _25621 = 0.0;
                                    _25618 = 0;
                                    float _25627;
                                    for (; _25618 < _26014; _25621 = _25627, _25618++)
                                    {
                                        _25627 = _25621;
                                        for (int _25624 = 0; _25624 < _26014; )
                                        {
                                            _25627 += ((_10224[_25624].x * _10224[_25618].y) * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_367._m22.xy * (_10272 + float2(_10225[_25624].x, _10225[_25618].y)), _10075.xy, _10075.zw), _9876).xy, _9876));
                                            _25624++;
                                            continue;
                                        }
                                    }
                                    _25628 = _25621 * (_10276 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _25632 = _25628;
                                break;
                            } while(false);
                            _25634 = _25632;
                            break;
                        }
                        uint _9888 = _9679 - _9782;
                        if (_9888 >= uint(_367._m21.w))
                        {
                            _25634 = 1.0;
                            break;
                        }
                        float _9909 = _367._m27[_9888].w * length(in.m_2959 - _367._m27[_9888].xyz);
                        float3 _9927 = ((in.m_2959 + (_5824 * (_9909 * _367._m25.x))) + (_9713 * (_9909 * _367._m25.y))) - _367._m27[_9888].xyz;
                        float3 _9929 = abs(_9927);
                        float _9931 = _9929.x;
                        float _9933 = _9929.y;
                        bool _9934 = _9931 >= _9933;
                        bool _9942;
                        if (_9934)
                        {
                            _9942 = _9931 >= _9929.z;
                        }
                        else
                        {
                            _9942 = _9934;
                        }
                        float _25598;
                        int _25600;
                        if (_9942)
                        {
                            _25600 = (_9927.x > 0.0) ? 0 : 1;
                            _25598 = _9931;
                        }
                        else
                        {
                            float _9954 = _9929.z;
                            bool _9955 = _9933 >= _9954;
                            int _25601;
                            if (_9955)
                            {
                                _25601 = (_9927.y > 0.0) ? 2 : 3;
                            }
                            else
                            {
                                _25601 = (_9927.z > 0.0) ? 4 : 5;
                            }
                            _25600 = _25601;
                            _25598 = _9955 ? _9933 : _9954;
                        }
                        if (_25598 <= 0.0)
                        {
                            _25634 = 1.0;
                            break;
                        }
                        float2 _9992 = float2(dot(_9927, _1358[_25600]), dot(_9927, _1367[_25600])) / float2(_25598 * _367._m24.z);
                        float _9999 = _367._m28[_9888].z + (_367._m28[_9888].w / _25598);
                        if (_9999 > 1.0)
                        {
                            _25634 = 1.0;
                            break;
                        }
                        float2 _10017 = _367._m28[_9888].xy + (float2(float(spvSMod(_25600, 3)), float(_25600 / 3)) * _367._m24.xy);
                        float2 _10412 = _10017 + (float2(0.5 + (0.5 * _9992.x), 0.5 - (0.5 * _9992.y)) * _367._m24.xy);
                        float2 _10425 = _367._m22.xy * 0.5;
                        float4 _10438 = float4(_10017 + _10425, (_10017 + _367._m24.xy) - _10425);
                        float _25616;
                        do
                        {
                            int _10455 = int(_367._m25.z);
                            if (_10455 > 0)
                            {
                                float2 _10489 = _367._m22.xy * _367._m25.w;
                                float _10491 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _367._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                float _10499 = 1.0 / float(_10455);
                                float _25614;
                                float _25615;
                                float2 _25617;
                                _25617 = float2(cos(_10491), sin(_10491));
                                _25615 = 0.0;
                                _25614 = 0.0;
                                for (int _25613 = 0; _25613 < _10455; )
                                {
                                    float _10510 = (float(_25613) + 0.5) * _10499;
                                    float2 _10514 = _25617 * sqrt(_10510);
                                    float _10517 = 1.0 - (0.5 * _10510);
                                    _25617 = float2((_25617.x * (-0.7373688220977783203125)) - (_25617.y * 0.675490319728851318359375), (_25617.x * 0.675490319728851318359375) + (_25617.y * (-0.7373688220977783203125)));
                                    _25615 += _10517;
                                    _25614 += (_10517 * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_10412 + (_10514 * _10489), _10438.xy, _10438.zw), _9999).xy, _9999));
                                    _25613++;
                                    continue;
                                }
                                _25616 = _25614 / _25615;
                                break;
                            }
                            float _25612;
                            do
                            {
                                int _10603 = int(_367._m22.z);
                                if (_10603 <= 0)
                                {
                                    _25612 = spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_10412, _10438.xy, _10438.zw), _9999).xy, _9999);
                                    break;
                                }
                                float2 _10626 = (_10412 / _367._m22.xy) + float2(0.5);
                                float2 _10627 = floor(_10626);
                                float2 _10632 = _10626 - _10627;
                                float2 _10635 = _10627 - float2(0.5);
                                bool _10639 = _10603 == 1;
                                if (_10639)
                                {
                                    float2 _10642 = _10632 * 2.0;
                                    _10587[0] = float2(3.0) - _10642;
                                    _10587[1] = float2(1.0) + _10642;
                                    _10588[0] = ((float2(2.0) - _10632) / _10587[0]) - float2(1.0);
                                    _10588[1] = (_10632 / _10587[1]) + float2(1.0);
                                }
                                else
                                {
                                    float2 _10669 = _10632 * 3.0;
                                    _10587[0] = float2(4.0) - _10669;
                                    _10587[1] = float2(7.0);
                                    _10587[2] = float2(1.0) + _10669;
                                    _10588[0] = ((float2(3.0) - (_10632 * 2.0)) / _10587[0]) - float2(2.0);
                                    _10588[1] = (float2(3.0) + _10632) / _10587[1];
                                    _10588[2] = (_10632 / _10587[2]) + float2(2.0);
                                }
                                int _26017 = _10639 ? 2 : 3;
                                int _25602;
                                float _25605;
                                _25605 = 0.0;
                                _25602 = 0;
                                float _25611;
                                for (; _25602 < _26017; _25605 = _25611, _25602++)
                                {
                                    _25611 = _25605;
                                    for (int _25608 = 0; _25608 < _26017; )
                                    {
                                        _25611 += ((_10587[_25608].x * _10587[_25602].y) * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_367._m22.xy * (_10635 + float2(_10588[_25608].x, _10588[_25602].y)), _10438.xy, _10438.zw), _9999).xy, _9999));
                                        _25608++;
                                        continue;
                                    }
                                }
                                _25612 = _25605 * (_10639 ? 0.0625 : 0.0069444444961845874786376953125);
                                break;
                            } while(false);
                            _25616 = _25612;
                            break;
                        } while(false);
                        _25634 = _25616;
                        break;
                    } while(false);
                    _25700 = _9744 * _25634;
                }
                else
                {
                    _25700 = _9744;
                }
                float _6042 = dot(_23630, _9713);
                _6071 = _25198 + (((_24429 * fast::max(_6042, 0.0)) * _25700) + (_25700 * ((powr(fast::max(dot(_23630, fast::normalize(_9713 + _5813)), 0.0), _2269._m1.w) * _2269._m1.z) * step(0.0, _6042))));
            }
            _25197 = _25198;
        }
        else
        {
            _25197 = _5991;
        }
        _25354 = float3(0.0);
        _25196 = _25197;
    }
    else
    {
        float4 _24272;
        if (_5483)
        {
            float4 _24256;
            if (_23363.x > 0.0)
            {
                _24256 = _5905.sample(_1919, _23382, gradient2d(_23401.xy, _23401.zw)) * _23363.x;
            }
            else
            {
                _24256 = float4(0.0);
            }
            float4 _24270;
            if (_23363.y > 0.0)
            {
                _24270 = _24256 + (_5905.sample(_1919, _23426, gradient2d(_23446.xy, _23446.zw)) * _23363.y);
            }
            else
            {
                _24270 = _24256;
            }
            float4 _24271;
            if (_23363.z > 0.0)
            {
                _24271 = _24270 + (_5905.sample(_1919, _23473, gradient2d(_23495.xy, _23495.zw)) * _23363.z);
            }
            else
            {
                _24271 = _24270;
            }
            _24272 = _24271;
        }
        else
        {
            _24272 = _5905.sample(_1919, _5479);
        }
        float _6098 = fast::clamp((_2269._m4.x * _24272.z) * in.m_6094.y, 0.0, 1.0);
        float _6108 = fast::clamp((_2269._m4.y * _24272.y) * in.m_6094.x, 0.04500000178813934326171875, 1.0);
        float _24488;
        float _24489;
        if (_24289 > 0.0)
        {
            _24489 = mix(_6098, _24363.y, _24289);
            _24488 = mix(_6108, fast::max(_24363.x, 0.04500000178813934326171875), _24289);
        }
        else
        {
            _24489 = _6098;
            _24488 = _6108;
        }
        float3 _25199;
        float3 _25359;
        if (_3203._m1.z > 0.5)
        {
            float2 _10933 = (in.m_4902 - float2(0.5)) * 2.0;
            float _10935 = length(_10933);
            bool _10941 = _10935 > 1.0;
            float2 _25088;
            if (_10941)
            {
                _25088 = _10933 / float2(_10935);
            }
            else
            {
                _25088 = _10933;
            }
            float3 _11440;
            float3 _25089;
            do
            {
                float _11400 = asin(fast::min(length(_25088), 1.0));
                float _11403 = asin(fast::clamp(_3203._m4.w, 0.0500000007450580596923828125, 0.949999988079071044921875));
                float _11407 = fast::min(_11400 / _11403, 1.0);
                float _11411 = 1.0 - (_11407 * _11407);
                float _11423 = precise::atan2(_25088.y, _25088.x + 9.999999717180685365747194737196e-10);
                float _11425 = sin(_11400);
                float _11427 = cos(_11423);
                float _11432 = sin(_11423);
                float _11435 = cos(_11400);
                float3 _11436 = float3(_11425 * _11427, _11425 * _11432, _11435);
                float _11439 = 1.0 + ((0.07999999821186065673828125 * _11411) * _11411);
                _11440 = _11436 * _11439;
                if (_11400 >= _11403)
                {
                    _25089 = _11436;
                    break;
                }
                _25089 = fast::normalize(_11436 + ((float3(_11435 * _11427, _11435 * _11432, -_11425) * (((0.319999992847442626953125 * _11407) * _11411) / _11403)) / float3(_11439)));
                break;
            } while(false);
            float3 _25090;
            if (_10941)
            {
                _25090 = float3(_25089.xy, -_25089.z);
            }
            else
            {
                _25090 = _25089;
            }
            float3 _25093;
            float3 _25094;
            float3 _25095;
            if (dot(in.m_2343.xyz, in.m_2343.xyz) < 9.9999999600419720025001879548654e-13)
            {
                float3 _10977 = fast::normalize(cross(_5824, float3(1.0, 0.0, 0.0)) + float3(0.0, 9.9999997473787516355514526367188e-05, 0.0));
                _25095 = _5824;
                _25094 = _10977;
                _25093 = cross(_10977, _5824);
            }
            else
            {
                float3 _10983 = fast::normalize(in.m_2343.xyz);
                float3 _10989 = _5824 - (_10983 * _25090.x);
                float _10991 = length(_10989);
                float2 _10999 = _25090.yz / float2(fast::max(length(_25090.yz), 9.9999999747524270787835121154785e-07));
                float3 _25091;
                if (_10991 > 9.9999999747524270787835121154785e-07)
                {
                    _25091 = _10989 / float3(_10991);
                }
                else
                {
                    _25091 = _5824;
                }
                float3 _11013 = cross(_10983, _25091);
                float _11015 = _10999.x;
                float _11019 = _10999.y;
                _25095 = (_25091 * _11019) + (_11013 * _11015);
                _25094 = (_25091 * _11015) - (_11013 * _11019);
                _25093 = _10983;
            }
            float _11045 = 1.08000004291534423828125 - _3203._m6.z;
            bool _11047 = _10935 < 1.0;
            bool _11054;
            if (_11047)
            {
                _11054 = _11440.z > _11045;
            }
            else
            {
                _11054 = _11047;
            }
            float3 _25100;
            float _25104;
            float _25106;
            if (_11054)
            {
                float3 _11059 = refract(-float3(dot(_5813, _25093), dot(_5813, _25094), dot(_5813, _25095)), _25090, 0.7485029697418212890625);
                float _11062 = _11059.z;
                float2 _25099;
                if (_11062 < (-0.001000000047497451305389404296875))
                {
                    _25099 = _11440.xy + (_11059.xy * ((_11045 - _11440.z) / _11062));
                }
                else
                {
                    _25099 = _10933;
                }
                float _11084 = length(_25099);
                float _11085 = smoothstep(_3203._m4.w - 0.0350000001490116119384765625, _3203._m4.w + 0.014999999664723873138427734375, _11084);
                float _11497 = _11084 / _3203._m4.w;
                float _11503 = precise::atan2(_25099.y, _25099.x + 9.999999717180685365747194737196e-10);
                float2 _11508 = float2(cos(_11503), sin(_11503));
                float3 _11515 = float3(_11508 * 26.0, _11497 * 2.2000000476837158203125);
                float3 _11600 = floor(_11515);
                float3 _11603 = _11515 - _11600;
                float3 _11611 = (_11603 * _11603) * (float3(3.0) - (_11603 * 2.0));
                uint3 _11678 = uint3(int3(_11600));
                uint _11691 = (((_11678.x * 1597334677u) ^ (_11678.y * 3812015801u)) ^ (_11678.z * 2798796415u)) * 1597334677u;
                uint3 _11706 = uint3(int3(_11600 + float3(1.0, 0.0, 0.0)));
                uint _11719 = (((_11706.x * 1597334677u) ^ (_11706.y * 3812015801u)) ^ (_11706.z * 2798796415u)) * 1597334677u;
                float _11620 = _11611.x;
                uint3 _11734 = uint3(int3(_11600 + float3(0.0, 1.0, 0.0)));
                uint _11747 = (((_11734.x * 1597334677u) ^ (_11734.y * 3812015801u)) ^ (_11734.z * 2798796415u)) * 1597334677u;
                uint3 _11762 = uint3(int3(_11600 + float3(1.0, 1.0, 0.0)));
                uint _11775 = (((_11762.x * 1597334677u) ^ (_11762.y * 3812015801u)) ^ (_11762.z * 2798796415u)) * 1597334677u;
                float _11636 = _11611.y;
                uint3 _11790 = uint3(int3(_11600 + float3(0.0, 0.0, 1.0)));
                uint _11803 = (((_11790.x * 1597334677u) ^ (_11790.y * 3812015801u)) ^ (_11790.z * 2798796415u)) * 1597334677u;
                uint3 _11818 = uint3(int3(_11600 + float3(1.0, 0.0, 1.0)));
                uint _11831 = (((_11818.x * 1597334677u) ^ (_11818.y * 3812015801u)) ^ (_11818.z * 2798796415u)) * 1597334677u;
                uint3 _11846 = uint3(int3(_11600 + float3(0.0, 1.0, 1.0)));
                uint _11859 = (((_11846.x * 1597334677u) ^ (_11846.y * 3812015801u)) ^ (_11846.z * 2798796415u)) * 1597334677u;
                uint3 _11874 = uint3(int3(_11600 + float3(1.0)));
                uint _11887 = (((_11874.x * 1597334677u) ^ (_11874.y * 3812015801u)) ^ (_11874.z * 2798796415u)) * 1597334677u;
                float3 _11525 = float3(_11508 * 61.0, (_11497 * 4.0) + 7.0);
                float3 _11913 = floor(_11525);
                float3 _11916 = _11525 - _11913;
                float3 _11924 = (_11916 * _11916) * (float3(3.0) - (_11916 * 2.0));
                uint3 _11991 = uint3(int3(_11913));
                uint _12004 = (((_11991.x * 1597334677u) ^ (_11991.y * 3812015801u)) ^ (_11991.z * 2798796415u)) * 1597334677u;
                uint3 _12019 = uint3(int3(_11913 + float3(1.0, 0.0, 0.0)));
                uint _12032 = (((_12019.x * 1597334677u) ^ (_12019.y * 3812015801u)) ^ (_12019.z * 2798796415u)) * 1597334677u;
                float _11933 = _11924.x;
                uint3 _12047 = uint3(int3(_11913 + float3(0.0, 1.0, 0.0)));
                uint _12060 = (((_12047.x * 1597334677u) ^ (_12047.y * 3812015801u)) ^ (_12047.z * 2798796415u)) * 1597334677u;
                uint3 _12075 = uint3(int3(_11913 + float3(1.0, 1.0, 0.0)));
                uint _12088 = (((_12075.x * 1597334677u) ^ (_12075.y * 3812015801u)) ^ (_12075.z * 2798796415u)) * 1597334677u;
                float _11949 = _11924.y;
                uint3 _12103 = uint3(int3(_11913 + float3(0.0, 0.0, 1.0)));
                uint _12116 = (((_12103.x * 1597334677u) ^ (_12103.y * 3812015801u)) ^ (_12103.z * 2798796415u)) * 1597334677u;
                uint3 _12131 = uint3(int3(_11913 + float3(1.0, 0.0, 1.0)));
                uint _12144 = (((_12131.x * 1597334677u) ^ (_12131.y * 3812015801u)) ^ (_12131.z * 2798796415u)) * 1597334677u;
                uint3 _12159 = uint3(int3(_11913 + float3(0.0, 1.0, 1.0)));
                uint _12172 = (((_12159.x * 1597334677u) ^ (_12159.y * 3812015801u)) ^ (_12159.z * 2798796415u)) * 1597334677u;
                uint3 _12187 = uint3(int3(_11913 + float3(1.0)));
                uint _12200 = (((_12187.x * 1597334677u) ^ (_12187.y * 3812015801u)) ^ (_12187.z * 2798796415u)) * 1597334677u;
                float3 _11536 = float3(_11508 * 9.0, (_11497 * 7.0) + 3.0);
                float3 _12226 = floor(_11536);
                float3 _12229 = _11536 - _12226;
                float3 _12237 = (_12229 * _12229) * (float3(3.0) - (_12229 * 2.0));
                uint3 _12304 = uint3(int3(_12226));
                uint _12317 = (((_12304.x * 1597334677u) ^ (_12304.y * 3812015801u)) ^ (_12304.z * 2798796415u)) * 1597334677u;
                uint3 _12332 = uint3(int3(_12226 + float3(1.0, 0.0, 0.0)));
                uint _12345 = (((_12332.x * 1597334677u) ^ (_12332.y * 3812015801u)) ^ (_12332.z * 2798796415u)) * 1597334677u;
                float _12246 = _12237.x;
                uint3 _12360 = uint3(int3(_12226 + float3(0.0, 1.0, 0.0)));
                uint _12373 = (((_12360.x * 1597334677u) ^ (_12360.y * 3812015801u)) ^ (_12360.z * 2798796415u)) * 1597334677u;
                uint3 _12388 = uint3(int3(_12226 + float3(1.0, 1.0, 0.0)));
                uint _12401 = (((_12388.x * 1597334677u) ^ (_12388.y * 3812015801u)) ^ (_12388.z * 2798796415u)) * 1597334677u;
                float _12262 = _12237.y;
                uint3 _12416 = uint3(int3(_12226 + float3(0.0, 0.0, 1.0)));
                uint _12429 = (((_12416.x * 1597334677u) ^ (_12416.y * 3812015801u)) ^ (_12416.z * 2798796415u)) * 1597334677u;
                uint3 _12444 = uint3(int3(_12226 + float3(1.0, 0.0, 1.0)));
                uint _12457 = (((_12444.x * 1597334677u) ^ (_12444.y * 3812015801u)) ^ (_12444.z * 2798796415u)) * 1597334677u;
                uint3 _12472 = uint3(int3(_12226 + float3(0.0, 1.0, 1.0)));
                uint _12485 = (((_12472.x * 1597334677u) ^ (_12472.y * 3812015801u)) ^ (_12472.z * 2798796415u)) * 1597334677u;
                uint3 _12500 = uint3(int3(_12226 + float3(1.0)));
                uint _12513 = (((_12500.x * 1597334677u) ^ (_12500.y * 3812015801u)) ^ (_12500.z * 2798796415u)) * 1597334677u;
                float _11540 = 1.10000002384185791015625 * ((mix(mix(mix(float((_11691 ^ (_11691 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11719 ^ (_11719 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11620), mix(float((_11747 ^ (_11747 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11775 ^ (_11775 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11620), _11636), mix(mix(float((_11803 ^ (_11803 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11831 ^ (_11831 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11620), mix(float((_11859 ^ (_11859 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_11887 ^ (_11887 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11620), _11636), _11611.z) * 0.64999997615814208984375) + (mix(mix(mix(float((_12004 ^ (_12004 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12032 ^ (_12032 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11933), mix(float((_12060 ^ (_12060 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12088 ^ (_12088 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11933), _11949), mix(mix(float((_12116 ^ (_12116 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12144 ^ (_12144 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11933), mix(float((_12172 ^ (_12172 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12200 ^ (_12200 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _11933), _11949), _11924.z) * 0.3499999940395355224609375));
                float3 _11563 = mix((_3203._m4.xyz * (0.449999988079071044921875 + _11540)) * mix(0.550000011920928955078125, 1.0, smoothstep(0.25, 0.550000011920928955078125, mix(mix(mix(float((_12317 ^ (_12317 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12345 ^ (_12345 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12246), mix(float((_12373 ^ (_12373 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12401 ^ (_12401 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12246), _12262), mix(mix(float((_12429 ^ (_12429 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12457 ^ (_12457 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12246), mix(float((_12485 ^ (_12485 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12513 ^ (_12513 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12246), _12262), _12237.z))), (_3203._m4.xyz * 1.7000000476837158203125) + float3(0.0500000007450580596923828125, 0.0350000001490116119384765625, 0.0), float3(exp(-powr((_11497 - (_3203._m5.w + 0.17000000178813934326171875)) * 11.111110687255859375, 2.0)) * 0.550000011920928955078125));
                float2 _12543 = _10933 / float2(fast::max(_10935, 9.9999997473787516355514526367188e-05));
                float3 _12551 = float3(_12543 * 6.0, (_10935 * 2.2000000476837158203125) + 1.7000000476837158203125);
                float3 _12612 = floor(_12551);
                float3 _12615 = _12551 - _12612;
                float3 _12623 = (_12615 * _12615) * (float3(3.0) - (_12615 * 2.0));
                uint3 _12690 = uint3(int3(_12612));
                uint _12703 = (((_12690.x * 1597334677u) ^ (_12690.y * 3812015801u)) ^ (_12690.z * 2798796415u)) * 1597334677u;
                uint3 _12718 = uint3(int3(_12612 + float3(1.0, 0.0, 0.0)));
                uint _12731 = (((_12718.x * 1597334677u) ^ (_12718.y * 3812015801u)) ^ (_12718.z * 2798796415u)) * 1597334677u;
                float _12632 = _12623.x;
                uint3 _12746 = uint3(int3(_12612 + float3(0.0, 1.0, 0.0)));
                uint _12759 = (((_12746.x * 1597334677u) ^ (_12746.y * 3812015801u)) ^ (_12746.z * 2798796415u)) * 1597334677u;
                uint3 _12774 = uint3(int3(_12612 + float3(1.0, 1.0, 0.0)));
                uint _12787 = (((_12774.x * 1597334677u) ^ (_12774.y * 3812015801u)) ^ (_12774.z * 2798796415u)) * 1597334677u;
                float _12648 = _12623.y;
                uint3 _12802 = uint3(int3(_12612 + float3(0.0, 0.0, 1.0)));
                uint _12815 = (((_12802.x * 1597334677u) ^ (_12802.y * 3812015801u)) ^ (_12802.z * 2798796415u)) * 1597334677u;
                uint3 _12830 = uint3(int3(_12612 + float3(1.0, 0.0, 1.0)));
                uint _12843 = (((_12830.x * 1597334677u) ^ (_12830.y * 3812015801u)) ^ (_12830.z * 2798796415u)) * 1597334677u;
                uint3 _12858 = uint3(int3(_12612 + float3(0.0, 1.0, 1.0)));
                uint _12871 = (((_12858.x * 1597334677u) ^ (_12858.y * 3812015801u)) ^ (_12858.z * 2798796415u)) * 1597334677u;
                uint3 _12886 = uint3(int3(_12612 + float3(1.0)));
                uint _12899 = (((_12886.x * 1597334677u) ^ (_12886.y * 3812015801u)) ^ (_12886.z * 2798796415u)) * 1597334677u;
                float3 _12560 = float3(_12543 * 15.0, (_10935 * 5.0) + 9.30000019073486328125);
                float3 _12925 = floor(_12560);
                float3 _12928 = _12560 - _12925;
                float3 _12936 = (_12928 * _12928) * (float3(3.0) - (_12928 * 2.0));
                uint3 _13003 = uint3(int3(_12925));
                uint _13016 = (((_13003.x * 1597334677u) ^ (_13003.y * 3812015801u)) ^ (_13003.z * 2798796415u)) * 1597334677u;
                uint3 _13031 = uint3(int3(_12925 + float3(1.0, 0.0, 0.0)));
                uint _13044 = (((_13031.x * 1597334677u) ^ (_13031.y * 3812015801u)) ^ (_13031.z * 2798796415u)) * 1597334677u;
                float _12945 = _12936.x;
                uint3 _13059 = uint3(int3(_12925 + float3(0.0, 1.0, 0.0)));
                uint _13072 = (((_13059.x * 1597334677u) ^ (_13059.y * 3812015801u)) ^ (_13059.z * 2798796415u)) * 1597334677u;
                uint3 _13087 = uint3(int3(_12925 + float3(1.0, 1.0, 0.0)));
                uint _13100 = (((_13087.x * 1597334677u) ^ (_13087.y * 3812015801u)) ^ (_13087.z * 2798796415u)) * 1597334677u;
                float _12961 = _12936.y;
                uint3 _13115 = uint3(int3(_12925 + float3(0.0, 0.0, 1.0)));
                uint _13128 = (((_13115.x * 1597334677u) ^ (_13115.y * 3812015801u)) ^ (_13115.z * 2798796415u)) * 1597334677u;
                uint3 _13143 = uint3(int3(_12925 + float3(1.0, 0.0, 1.0)));
                uint _13156 = (((_13143.x * 1597334677u) ^ (_13143.y * 3812015801u)) ^ (_13143.z * 2798796415u)) * 1597334677u;
                uint3 _13171 = uint3(int3(_12925 + float3(0.0, 1.0, 1.0)));
                uint _13184 = (((_13171.x * 1597334677u) ^ (_13171.y * 3812015801u)) ^ (_13171.z * 2798796415u)) * 1597334677u;
                uint3 _13199 = uint3(int3(_12925 + float3(1.0)));
                uint _13212 = (((_13199.x * 1597334677u) ^ (_13199.y * 3812015801u)) ^ (_13199.z * 2798796415u)) * 1597334677u;
                float _12577 = (0.5 * powr(1.0 - abs((2.0 * mix(mix(mix(float((_13016 ^ (_13016 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13044 ^ (_13044 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12945), mix(float((_13072 ^ (_13072 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13100 ^ (_13100 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12945), _12961), mix(mix(float((_13128 ^ (_13128 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13156 ^ (_13156 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12945), mix(float((_13184 ^ (_13184 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13212 ^ (_13212 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12945), _12961), _12936.z)) - 1.0), 30.0)) * smoothstep(0.60000002384185791015625, 0.89999997615814208984375, _10935);
                float _12586 = (powr(1.0 - abs((2.0 * mix(mix(mix(float((_12703 ^ (_12703 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12731 ^ (_12731 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12632), mix(float((_12759 ^ (_12759 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12787 ^ (_12787 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12632), _12648), mix(mix(float((_12815 ^ (_12815 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12843 ^ (_12843 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12632), mix(float((_12871 ^ (_12871 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_12899 ^ (_12899 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _12632), _12648), _12623.z)) - 1.0), 24.0) + _12577) * smoothstep(_3203._m4.w + 0.07999999821186065673828125, 0.949999988079071044921875, _10935);
                _25106 = _11085;
                _25104 = 1.0 - _11085;
                _25100 = mix(mix(float3(0.0040000001899898052215576171875), _11563 * (1.0 - ((_3203._m6.x * 0.85000002384185791015625) * smoothstep(0.7200000286102294921875, 1.0, _11497))), float3(smoothstep(_3203._m5.w - 0.02500000037252902984619140625, _3203._m5.w + 0.02500000037252902984619140625, _11497))), mix(_3203._m5.xyz * mix(float3(1.0), float3(1.019999980926513671875, 0.86000001430511474609375, 0.819999992847442626953125), float3(smoothstep(0.449999988079071044921875, 1.0, _10935))), float3(0.5, 0.070000000298023223876953125, 0.0599999986588954925537109375), float3(fast::clamp((_12586 * _3203._m6.y) * 1.39999997615814208984375, 0.0, 0.800000011920928955078125))) * (1.0 - (0.60000002384185791015625 * _3203._m6.x)), float3(_11085));
            }
            else
            {
                float2 _13242 = _10933 / float2(fast::max(_10935, 9.9999997473787516355514526367188e-05));
                float3 _13250 = float3(_13242 * 6.0, (_10935 * 2.2000000476837158203125) + 1.7000000476837158203125);
                float3 _13311 = floor(_13250);
                float3 _13314 = _13250 - _13311;
                float3 _13322 = (_13314 * _13314) * (float3(3.0) - (_13314 * 2.0));
                uint3 _13389 = uint3(int3(_13311));
                uint _13402 = (((_13389.x * 1597334677u) ^ (_13389.y * 3812015801u)) ^ (_13389.z * 2798796415u)) * 1597334677u;
                uint3 _13417 = uint3(int3(_13311 + float3(1.0, 0.0, 0.0)));
                uint _13430 = (((_13417.x * 1597334677u) ^ (_13417.y * 3812015801u)) ^ (_13417.z * 2798796415u)) * 1597334677u;
                float _13331 = _13322.x;
                uint3 _13445 = uint3(int3(_13311 + float3(0.0, 1.0, 0.0)));
                uint _13458 = (((_13445.x * 1597334677u) ^ (_13445.y * 3812015801u)) ^ (_13445.z * 2798796415u)) * 1597334677u;
                uint3 _13473 = uint3(int3(_13311 + float3(1.0, 1.0, 0.0)));
                uint _13486 = (((_13473.x * 1597334677u) ^ (_13473.y * 3812015801u)) ^ (_13473.z * 2798796415u)) * 1597334677u;
                float _13347 = _13322.y;
                uint3 _13501 = uint3(int3(_13311 + float3(0.0, 0.0, 1.0)));
                uint _13514 = (((_13501.x * 1597334677u) ^ (_13501.y * 3812015801u)) ^ (_13501.z * 2798796415u)) * 1597334677u;
                uint3 _13529 = uint3(int3(_13311 + float3(1.0, 0.0, 1.0)));
                uint _13542 = (((_13529.x * 1597334677u) ^ (_13529.y * 3812015801u)) ^ (_13529.z * 2798796415u)) * 1597334677u;
                uint3 _13557 = uint3(int3(_13311 + float3(0.0, 1.0, 1.0)));
                uint _13570 = (((_13557.x * 1597334677u) ^ (_13557.y * 3812015801u)) ^ (_13557.z * 2798796415u)) * 1597334677u;
                uint3 _13585 = uint3(int3(_13311 + float3(1.0)));
                uint _13598 = (((_13585.x * 1597334677u) ^ (_13585.y * 3812015801u)) ^ (_13585.z * 2798796415u)) * 1597334677u;
                float3 _13259 = float3(_13242 * 15.0, (_10935 * 5.0) + 9.30000019073486328125);
                float3 _13624 = floor(_13259);
                float3 _13627 = _13259 - _13624;
                float3 _13635 = (_13627 * _13627) * (float3(3.0) - (_13627 * 2.0));
                uint3 _13702 = uint3(int3(_13624));
                uint _13715 = (((_13702.x * 1597334677u) ^ (_13702.y * 3812015801u)) ^ (_13702.z * 2798796415u)) * 1597334677u;
                uint3 _13730 = uint3(int3(_13624 + float3(1.0, 0.0, 0.0)));
                uint _13743 = (((_13730.x * 1597334677u) ^ (_13730.y * 3812015801u)) ^ (_13730.z * 2798796415u)) * 1597334677u;
                float _13644 = _13635.x;
                uint3 _13758 = uint3(int3(_13624 + float3(0.0, 1.0, 0.0)));
                uint _13771 = (((_13758.x * 1597334677u) ^ (_13758.y * 3812015801u)) ^ (_13758.z * 2798796415u)) * 1597334677u;
                uint3 _13786 = uint3(int3(_13624 + float3(1.0, 1.0, 0.0)));
                uint _13799 = (((_13786.x * 1597334677u) ^ (_13786.y * 3812015801u)) ^ (_13786.z * 2798796415u)) * 1597334677u;
                float _13660 = _13635.y;
                uint3 _13814 = uint3(int3(_13624 + float3(0.0, 0.0, 1.0)));
                uint _13827 = (((_13814.x * 1597334677u) ^ (_13814.y * 3812015801u)) ^ (_13814.z * 2798796415u)) * 1597334677u;
                uint3 _13842 = uint3(int3(_13624 + float3(1.0, 0.0, 1.0)));
                uint _13855 = (((_13842.x * 1597334677u) ^ (_13842.y * 3812015801u)) ^ (_13842.z * 2798796415u)) * 1597334677u;
                uint3 _13870 = uint3(int3(_13624 + float3(0.0, 1.0, 1.0)));
                uint _13883 = (((_13870.x * 1597334677u) ^ (_13870.y * 3812015801u)) ^ (_13870.z * 2798796415u)) * 1597334677u;
                uint3 _13898 = uint3(int3(_13624 + float3(1.0)));
                uint _13911 = (((_13898.x * 1597334677u) ^ (_13898.y * 3812015801u)) ^ (_13898.z * 2798796415u)) * 1597334677u;
                float _13276 = (0.5 * powr(1.0 - abs((2.0 * mix(mix(mix(float((_13715 ^ (_13715 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13743 ^ (_13743 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13644), mix(float((_13771 ^ (_13771 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13799 ^ (_13799 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13644), _13660), mix(mix(float((_13827 ^ (_13827 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13855 ^ (_13855 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13644), mix(float((_13883 ^ (_13883 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13911 ^ (_13911 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13644), _13660), _13635.z)) - 1.0), 30.0)) * smoothstep(0.60000002384185791015625, 0.89999997615814208984375, _10935);
                float _13285 = (powr(1.0 - abs((2.0 * mix(mix(mix(float((_13402 ^ (_13402 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13430 ^ (_13430 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13331), mix(float((_13458 ^ (_13458 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13486 ^ (_13486 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13331), _13347), mix(mix(float((_13514 ^ (_13514 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13542 ^ (_13542 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13331), mix(float((_13570 ^ (_13570 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, float((_13598 ^ (_13598 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05, _13331), _13347), _13322.z)) - 1.0), 24.0) + _13276) * smoothstep(_3203._m4.w + 0.07999999821186065673828125, 0.949999988079071044921875, _10935);
                _25106 = 1.0;
                _25104 = 0.0;
                _25100 = mix(_3203._m5.xyz * mix(float3(1.0), float3(1.019999980926513671875, 0.86000001430511474609375, 0.819999992847442626953125), float3(smoothstep(0.449999988079071044921875, 1.0, _10935))), float3(0.5, 0.070000000298023223876953125, 0.0599999986588954925537109375), float3(fast::clamp((_13285 * _3203._m6.y) * 1.39999997615814208984375, 0.0, 0.800000011920928955078125))) * (1.0 - ((_3203._m6.x * 0.3499999940395355224609375) * (1.0 - smoothstep(_3203._m4.w, _3203._m4.w + 0.070000000298023223876953125, _10935))));
            }
            float _11145 = _10933.y;
            float _11160 = _10941 ? 0.20000000298023223876953125 : (((1.0 - (0.64999997615814208984375 * smoothstep(0.449999988079071044921875, 0.949999988079071044921875, abs(_10933.x)))) * (1.0 - (0.449999988079071044921875 * smoothstep(0.1500000059604644775390625, 0.60000002384185791015625, _11145)))) * (1.0 - (0.300000011920928955078125 * smoothstep(0.25, 0.699999988079071044921875, -_11145))));
            float _11162 = mix(1.0, _11160, 0.60000002384185791015625);
            float _11165 = dot(_5824, _5806);
            float3 _11199 = mix(_5824, _25095, float3(_25104));
            float3 _11203 = reflect(-_5813, _5824);
            bool _13928 = _367._m29.x > 0.5;
            float3 _25124;
            float3 _25131;
            if (_13928)
            {
                float _13995 = _11199.x;
                float _14000 = _11199.z;
                float _14002 = (_367._m29.z * _13995) - (_367._m29.w * _14000);
                float _14004 = _11199.y;
                float _14015 = (_367._m29.w * _13995) + (_367._m29.z * _14000);
                float _14033 = 1.09254801273345947265625 * _14002;
                spvUnsafeArray<float, 9> _22409 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _14004, 0.48860299587249755859375 * _14015, 0.48860299587249755859375 * _14002, _14033 * _14004, (1.09254801273345947265625 * _14004) * _14015, 0.3153919875621795654296875 * (((3.0 * _14015) * _14015) - 1.0), _14033 * _14015, 0.546274006366729736328125 * ((_14002 * _14002) - (_14004 * _14004)) });
                spvUnsafeArray<float, 9> _13947 = _22409;
                float3 _25109;
                _25109 = float3(0.0);
                for (int _25108 = 0; _25108 < 9; )
                {
                    _25109 += (_1917.read(uint2((int2(496, 256) + int2(_25108, 0))), 0).xyz * _13947[_25108]);
                    _25108++;
                    continue;
                }
                float _14128 = _11203.x;
                float _14133 = _11203.z;
                float2 _14165 = float2((precise::atan2((_367._m29.z * _14128) - (_367._m29.w * _14133), -((_367._m29.w * _14128) + (_367._m29.z * _14133))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_11203.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                float2 _14186 = (_14165 * float2(512.0, 256.0)) - float2(0.5);
                float2 _14188 = floor(_14186);
                float2 _14191 = _14186 - _14188;
                int _14194 = int(_14188.x);
                int _14197 = int(_14188.y);
                int _25110;
                if (_14194 < 0)
                {
                    _25110 = _14194 + 512;
                }
                else
                {
                    _25110 = _14194;
                }
                int _25111;
                if (_25110 >= 512)
                {
                    _25111 = _25110 - 512;
                }
                else
                {
                    _25111 = _25110;
                }
                int _14217 = _25111 + 1;
                int _26018 = (_14217 == 512) ? 0 : _14217;
                int _14232 = min((_14197 + 1), 255);
                int _14234 = max(_14197, 0);
                float3 _14287 = float3(_14191.x);
                float2 _14319 = (_14165 * float2(256.0, 128.0)) - float2(0.5);
                float2 _14321 = floor(_14319);
                float2 _14324 = _14319 - _14321;
                int _14327 = int(_14321.x);
                int _14330 = int(_14321.y);
                int _25117;
                if (_14327 < 0)
                {
                    _25117 = _14327 + 256;
                }
                else
                {
                    _25117 = _14327;
                }
                int _25118;
                if (_25117 >= 256)
                {
                    _25118 = _25117 - 256;
                }
                else
                {
                    _25118 = _25117;
                }
                int _14350 = _25118 + 1;
                int _26019 = (_14350 == 256) ? 0 : _14350;
                int _14365 = min((_14330 + 1), 127);
                int _14367 = max(_14330, 0);
                float3 _14420 = float3(_14324.x);
                _25131 = mix(mix(mix(_1917.read(uint2(int2(_25111, _14234)), 0).xyz, _1917.read(uint2(int2(_26018, _14234)), 0).xyz, _14287), mix(_1917.read(uint2(int2(_25111, _14232)), 0).xyz, _1917.read(uint2(int2(_26018, _14232)), 0).xyz, _14287), float3(_14191.y)), mix(mix(_1917.read(uint2((int2(0, 256) + int2(_25118, _14367))), 0).xyz, _1917.read(uint2((int2(0, 256) + int2(_26019, _14367))), 0).xyz, _14420), mix(_1917.read(uint2((int2(0, 256) + int2(_25118, _14365))), 0).xyz, _1917.read(uint2((int2(0, 256) + int2(_26019, _14365))), 0).xyz, _14420), float3(_14324.y)), float3(0.3499999940395355224609375)) * _367._m29.y;
                _25124 = fast::max(_25109, float3(0.0)) * _367._m29.y;
            }
            else
            {
                float3 _14448 = mix(_367._m9.xyz, _367._m8.xyz, float3((_11199.y * 0.5) + 0.5)) * _367._m8.w;
                _25131 = mix(mix(_367._m9.xyz, _367._m8.xyz, float3((_11203.y * 0.5) + 0.5)) * _367._m8.w, _14448, float3(0.070000000298023223876953125));
                _25124 = _14448;
            }
            float3 _11215 = (((float3((fast::max((dot(_25095, _5806) * 0.64999997615814208984375) + (_11165 * 0.3499999940395355224609375), 0.0) * _25104) + (fast::max((_11165 + 0.300000011920928955078125) * 0.769230782985687255859375, 0.0) * _25106)) * _5868) * _24472) * _11162) + ((_25124 * _24487) * _11160);
            float _11219 = fast::max(dot(_5824, _5813), 9.9999997473787516355514526367188e-05);
            float _11225 = fast::clamp(_11165, 0.0, 1.0);
            float _11238 = fast::clamp(dot(_5824, _5818), 0.0, 1.0);
            float _14491 = ((_11238 * _11238) * (-0.999975979328155517578125)) + 1.0;
            float _14515 = sqrt(((_11219 * _11219) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05);
            float3 _11256 = ((((((float3(0.02500000037252902984619140625) + (float3(0.97500002384185791015625) * powr(1.0 - fast::clamp(dot(_5813, _5818), 0.0, 1.0), 5.0))) * (1.200499991682590916752815246582e-05 / (((3.1415927410125732421875 * _14491) * _14491) * fast::max((_11225 * _14515) + (_11219 * sqrt(((_11225 * _11225) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _11225) * _5868) * _24472) * _11162;
            float3 _25143;
            float3 _25157;
            if (_367._m13.w > 0.5)
            {
                float2 _14560 = fast::clamp(floor(gl_FragCoord.xy * _367._m12.xy), float2(0.0), _367._m13.xy - float2(1.0));
                uint _14588 = uint((((fast::clamp(floor((log2(fast::max(dot(_367._m11.xyz, in.m_2959) + _367._m11.w, 9.9999999747524270787835121154785e-07)) * _367._m12.z) + _367._m12.w), 0.0, _367._m13.z - 1.0) * _367._m13.y) + _14560.y) * _367._m13.x) + _14560.x);
                uint _14590 = _14588 >> uint(2);
                uint _14592 = _14588 & 3u;
                uint _14596 = _3088._m0[_14590][_14592] & 65535u;
                uint _14598 = _3088._m0[_14590][_14592] >> uint(16);
                float3 _25144;
                float3 _25158;
                _25158 = _11215;
                _25144 = _11256;
                for (uint _25140 = _14596; _25140 < (_14596 + _14598); )
                {
                    uint _14604 = _25140 / 3u;
                    uint _14617 = (_3109._m0[_14604 >> uint(2)][_14604 & 3u] >> ((_25140 - (_14604 * 3u)) * 10u)) & 1023u;
                    float3 _14634 = _2952._m0[_14617].xyz - in.m_2959;
                    float _14637 = dot(_14634, _14634);
                    float _14641 = _14637 * _2952._m0[_14617].w;
                    float _14646 = fast::clamp(1.0 - (_14641 * _14641), 0.0, 1.0);
                    float3 _14651 = _14634 * rsqrt(fast::max(_14637, 9.9999999392252902907785028219223e-09));
                    float _14669 = fast::clamp((dot(-_14651, _2994._m0[_14617].xyz) * _2986._m0[_14617].w) + _2994._m0[_14617].w, 0.0, 1.0);
                    float3 _11282 = (_2986._m0[_14617].xyz * ((((_14646 * _14646) * _14669) * _14669) / fast::max(_14637, 9.9999997473787516355514526367188e-05))) * _11162;
                    float _11286 = dot(_5824, _14651);
                    float3 _11317 = fast::normalize(_14651 + _5813);
                    float _11319 = fast::clamp(_11286, 0.0, 1.0);
                    float _11332 = fast::clamp(dot(_5824, _11317), 0.0, 1.0);
                    float _14708 = ((_11332 * _11332) * (-0.999975979328155517578125)) + 1.0;
                    _25158 += (float3((fast::max((dot(_25095, _14651) * 0.64999997615814208984375) + (_11286 * 0.3499999940395355224609375), 0.0) * _25104) + (fast::max((_11286 + 0.300000011920928955078125) * 0.769230782985687255859375, 0.0) * _25106)) * _11282);
                    _25144 += (((((float3(0.02500000037252902984619140625) + (float3(0.97500002384185791015625) * powr(1.0 - fast::clamp(dot(_5813, _11317), 0.0, 1.0), 5.0))) * (1.200499991682590916752815246582e-05 / (((3.1415927410125732421875 * _14708) * _14708) * fast::max((_11319 * _14515) + (_11219 * sqrt(((_11319 * _11319) * 0.999975979328155517578125) + 2.4009999833651818335056304931641e-05)), 9.9999997473787516355514526367188e-06)))) * 3.1415927410125732421875) * _11319) * _11282);
                    _25140++;
                    continue;
                }
                _25157 = _25158;
                _25143 = _25144;
            }
            else
            {
                _25157 = _11215;
                _25143 = _11256;
            }
            float2 _25141;
            if (_13928)
            {
                _25141 = _2023.sample(_2025, (((float2(_11219, 0.070000000298023223876953125) * 31.0) + float2(0.5)) * float2(0.03125))).xy;
            }
            else
            {
                _25141 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(0.86489999294281005859375, exp2((-9.27999973297119140625) * _11219)) * 0.930000007152557373046875) + 0.0405750013887882232666015625)) + float2(0.9999599456787109375, -0.0384599976241588592529296875);
            }
            float3 _11364 = (float3(0.02500000037252902984619140625) * _25141.x) + float3(_25141.y);
            float3 _11372 = _25143 + ((_11364 * _25131) * mix(1.0, _11160, 0.699999988079071044921875));
            _25359 = _11372;
            _25199 = (((_25100 * _24429) * _25157) * (float3(1.0) - _11364)) + _11372;
        }
        else
        {
            float3 _24490;
            do
            {
                if ((_3203._m3.x <= 0.0) || (_3203._m3.y <= 0.0))
                {
                    _24490 = _23630;
                    break;
                }
                float3 _15318 = dfdx(in.m_2372);
                float3 _15320 = dfdy(in.m_2372);
                float _15327 = fast::max(length(_15318), length(_15320)) * _3203._m3.y;
                float _15330 = 1.0 - smoothstep(0.25, 0.699999988079071044921875, _15327);
                if (_15330 <= 0.0)
                {
                    _24490 = _23630;
                    break;
                }
                float3 _15338 = in.m_2372 * _3203._m3.y;
                float3 _15449 = floor(_15338);
                float3 _15452 = _15338 - _15449;
                float3 _15460 = (_15452 * _15452) * (float3(3.0) - (_15452 * 2.0));
                uint3 _15659 = uint3(int3(_15449));
                uint _15672 = (((_15659.x * 1597334677u) ^ (_15659.y * 3812015801u)) ^ (_15659.z * 2798796415u)) * 1597334677u;
                float _15679 = float((_15672 ^ (_15672 >> uint(16))) & 65535u);
                float _15680 = _15679 * 1.525902189314365386962890625e-05;
                uint3 _15687 = uint3(int3(_15449 + float3(1.0, 0.0, 0.0)));
                uint _15700 = (((_15687.x * 1597334677u) ^ (_15687.y * 3812015801u)) ^ (_15687.z * 2798796415u)) * 1597334677u;
                float _15708 = float((_15700 ^ (_15700 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _15715 = uint3(int3(_15449 + float3(0.0, 1.0, 0.0)));
                uint _15728 = (((_15715.x * 1597334677u) ^ (_15715.y * 3812015801u)) ^ (_15715.z * 2798796415u)) * 1597334677u;
                float _15736 = float((_15728 ^ (_15728 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _15743 = uint3(int3(_15449 + float3(1.0, 1.0, 0.0)));
                uint _15756 = (((_15743.x * 1597334677u) ^ (_15743.y * 3812015801u)) ^ (_15743.z * 2798796415u)) * 1597334677u;
                float _15764 = float((_15756 ^ (_15756 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _15771 = uint3(int3(_15449 + float3(0.0, 0.0, 1.0)));
                uint _15784 = (((_15771.x * 1597334677u) ^ (_15771.y * 3812015801u)) ^ (_15771.z * 2798796415u)) * 1597334677u;
                float _15792 = float((_15784 ^ (_15784 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _15799 = uint3(int3(_15449 + float3(1.0, 0.0, 1.0)));
                uint _15812 = (((_15799.x * 1597334677u) ^ (_15799.y * 3812015801u)) ^ (_15799.z * 2798796415u)) * 1597334677u;
                float _15820 = float((_15812 ^ (_15812 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _15827 = uint3(int3(_15449 + float3(0.0, 1.0, 1.0)));
                uint _15840 = (((_15827.x * 1597334677u) ^ (_15827.y * 3812015801u)) ^ (_15827.z * 2798796415u)) * 1597334677u;
                float _15848 = float((_15840 ^ (_15840 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _15855 = uint3(int3(_15449 + float3(1.0)));
                uint _15868 = (((_15855.x * 1597334677u) ^ (_15855.y * 3812015801u)) ^ (_15855.z * 2798796415u)) * 1597334677u;
                float _15492 = _15708 - _15680;
                float _15495 = _15736 - _15680;
                float _15498 = _15792 - _15680;
                float _15501 = _15680 - _15708;
                float _15505 = (_15501 - _15736) + _15764;
                float _15512 = ((_15680 - _15736) - _15792) + _15848;
                float _15519 = (_15501 - _15792) + _15820;
                float _15535 = (((((((_15679 * (-1.525902189314365386962890625e-05)) + _15708) + _15736) - _15764) + _15792) - _15820) - _15848) + (float((_15868 ^ (_15868 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05);
                float _15539 = _15460.x;
                float _15544 = _15460.y;
                float _15549 = _15460.z;
                float _15555 = _15505 * _15539;
                float _15563 = _15512 * _15544;
                float _15571 = _15519 * _15549;
                float _15582 = (_15535 * _15539) * _15544;
                float _15586 = ((((((_15680 + (_15492 * _15539)) + (_15495 * _15544)) + (_15498 * _15549)) + (_15555 * _15544)) + (_15563 * _15549)) + (_15571 * _15539)) + (_15582 * _15549);
                float _15343 = 1.0 - _15586;
                float3 _15355 = (_15338 * float3(2.900000095367431640625, 2.2999999523162841796875, 2.599999904632568359375)) + float3(13.1000003814697265625, 7.69999980926513671875, 3.2999999523162841796875);
                float3 _15909 = floor(_15355);
                float3 _15912 = _15355 - _15909;
                float3 _15920 = (_15912 * _15912) * (float3(3.0) - (_15912 * 2.0));
                uint3 _16119 = uint3(int3(_15909));
                uint _16132 = (((_16119.x * 1597334677u) ^ (_16119.y * 3812015801u)) ^ (_16119.z * 2798796415u)) * 1597334677u;
                float _16139 = float((_16132 ^ (_16132 >> uint(16))) & 65535u);
                float _16140 = _16139 * 1.525902189314365386962890625e-05;
                uint3 _16147 = uint3(int3(_15909 + float3(1.0, 0.0, 0.0)));
                uint _16160 = (((_16147.x * 1597334677u) ^ (_16147.y * 3812015801u)) ^ (_16147.z * 2798796415u)) * 1597334677u;
                float _16168 = float((_16160 ^ (_16160 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _16175 = uint3(int3(_15909 + float3(0.0, 1.0, 0.0)));
                uint _16188 = (((_16175.x * 1597334677u) ^ (_16175.y * 3812015801u)) ^ (_16175.z * 2798796415u)) * 1597334677u;
                float _16196 = float((_16188 ^ (_16188 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _16203 = uint3(int3(_15909 + float3(1.0, 1.0, 0.0)));
                uint _16216 = (((_16203.x * 1597334677u) ^ (_16203.y * 3812015801u)) ^ (_16203.z * 2798796415u)) * 1597334677u;
                float _16224 = float((_16216 ^ (_16216 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _16231 = uint3(int3(_15909 + float3(0.0, 0.0, 1.0)));
                uint _16244 = (((_16231.x * 1597334677u) ^ (_16231.y * 3812015801u)) ^ (_16231.z * 2798796415u)) * 1597334677u;
                float _16252 = float((_16244 ^ (_16244 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _16259 = uint3(int3(_15909 + float3(1.0, 0.0, 1.0)));
                uint _16272 = (((_16259.x * 1597334677u) ^ (_16259.y * 3812015801u)) ^ (_16259.z * 2798796415u)) * 1597334677u;
                float _16280 = float((_16272 ^ (_16272 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _16287 = uint3(int3(_15909 + float3(0.0, 1.0, 1.0)));
                uint _16300 = (((_16287.x * 1597334677u) ^ (_16287.y * 3812015801u)) ^ (_16287.z * 2798796415u)) * 1597334677u;
                float _16308 = float((_16300 ^ (_16300 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05;
                uint3 _16315 = uint3(int3(_15909 + float3(1.0)));
                uint _16328 = (((_16315.x * 1597334677u) ^ (_16315.y * 3812015801u)) ^ (_16315.z * 2798796415u)) * 1597334677u;
                float _15961 = _16140 - _16168;
                float _15965 = (_15961 - _16196) + _16224;
                float _15972 = ((_16140 - _16196) - _16252) + _16308;
                float _15979 = (_15961 - _16252) + _16280;
                float _15995 = (((((((_16139 * (-1.525902189314365386962890625e-05)) + _16168) + _16196) - _16224) + _16252) - _16280) - _16308) + (float((_16328 ^ (_16328 >> uint(16))) & 65535u) * 1.525902189314365386962890625e-05);
                float _15999 = _15920.x;
                float _16004 = _15920.y;
                float _16009 = _15920.z;
                float3 _15372 = ((float4(_15586, ((_15452 * 6.0) * (float3(1.0) - _15452)) * float3(((_15492 + (_15505 * _15544)) + _15571) + ((_15535 * _15544) * _15549), ((_15495 + (_15512 * _15549)) + _15555) + ((_15535 * _15549) * _15539), ((_15498 + (_15519 * _15539)) + _15563) + _15582)).yzw * (((4.0 * _15343) * _15343) * _15343)) + ((float3(1.01499998569488525390625, 0.805000007152557373046875, 0.910000026226043701171875) * float4(_25996, ((_15912 * 6.0) * (float3(1.0) - _15912)) * float3((((_16168 - _16140) + (_15965 * _16004)) + (_15979 * _16009)) + ((_15995 * _16004) * _16009), (((_16196 - _16140) + (_15972 * _16009)) + (_15965 * _15999)) + ((_15995 * _16009) * _15999), (((_16252 - _16140) + (_15979 * _15999)) + (_15972 * _16004)) + ((_15995 * _15999) * _16004))).yzw) * (1.0 - smoothstep(0.20000000298023223876953125, 0.5, _15327 * 2.900000095367431640625)))) * ((0.25 * _3203._m3.x) * _15330);
                float3 _15380 = dfdx(in.m_2959);
                float3 _15382 = dfdy(in.m_2959);
                float3 _15385 = cross(_15382, _23630);
                float _15391 = dot(_15380, _15385);
                float _15393 = abs(_15391);
                if (_15393 < 9.9999996826552253889678874634872e-21)
                {
                    _24490 = _23630;
                    break;
                }
                _24490 = fast::normalize((_23630 * _15393) - (((_15385 * dot(_15372, _15318)) + (cross(_23630, _15380) * dot(_15372, _15320))) * sign(_15391)));
                break;
            } while(false);
            float _14918 = fast::max(dot(_24490, _5813), 9.9999997473787516355514526367188e-05);
            float3 _14926 = mix(float3(0.0280000008642673492431640625), _24429, float3(_24489));
            float3 _14932 = fast::clamp(float3(0.4799999892711639404296875, 0.4099999964237213134765625, 0.2800000011920928955078125) * _3203._m0.w, float3(0.0), float3(1.0));
            bool _14935 = _3203._m0.w > 0.0;
            bool _14941;
            if (_14935)
            {
                _14941 = _3203._m1.x > 0.0;
            }
            else
            {
                _14941 = _14935;
            }
            bool _14948 = _14941 && (isunordered(_3203._m1.w, 0.5) || _3203._m1.w <= 0.5);
            float _24491;
            if (_14941)
            {
                _24491 = _3203._m1.y;
            }
            else
            {
                _24491 = 0.0;
            }
            bool _14958 = _24491 > 0.0;
            float _24492;
            if (_14948 || _14958)
            {
                _24492 = fast::clamp(length(fwidth(_5824)) / fast::max(length(fwidth(in.m_2959)), 1.0000000116860974230803549289703e-07), 0.0, 400.0);
            }
            else
            {
                _24492 = 0.0;
            }
            float _14972 = fast::max(_24492, 2.0);
            spvUnsafeArray<float3, 2> _3456;
            spvUnsafeArray<float3, 2> _3463;
            spvUnsafeArray<float3, 2> _3469;
            spvUnsafeArray<float3, 2> _3476;
            if (_14948)
            {
                float3 _16349 = (_3203._m0.xyz * (_3203._m1.x * 0.5)) * _24492;
                for (int _24493 = 0; _24493 < 2; )
                {
                    float3 _16359 = _16349 * ((_24493 == 0) ? 0.519999980926513671875 : 1.7200000286102294921875);
                    float3 _16362 = _16359 * 1.35562622547149658203125;
                    _3456[_24493] = cos(_16362);
                    _3463[_24493] = sin(_16362);
                    float3 _16372 = _16359 * 2.8569700717926025390625;
                    _3469[_24493] = cos(_16372);
                    _3476[_24493] = sin(_16372);
                    _24493++;
                    continue;
                }
            }
            float3 _24499;
            if (_14948)
            {
                _24499 = fast::normalize(mix(_24490, _5824, float3(_14932.x)));
            }
            else
            {
                _24499 = _24490;
            }
            float3 _24501;
            if (_14948)
            {
                _24501 = fast::normalize(mix(_24490, _5824, float3(_14932.y * 0.60000002384185791015625)));
            }
            else
            {
                _24501 = _24490;
            }
            float3 _24503;
            if (_14948)
            {
                _24503 = fast::normalize(mix(_24490, _5824, float3(_14932.z * 0.4000000059604644775390625)));
            }
            else
            {
                _24503 = _24490;
            }
            float _15025 = dot(_24501, _5806);
            float3 _15029 = float3(dot(_24499, _5806), _15025, dot(_24503, _5806));
            float3 _24506;
            if (_14948)
            {
                float3 _16394 = fast::clamp(_15029, float3(-1.0), float3(1.0));
                float3 _16401 = sqrt(fast::max(float3(1.0) - (_16394 * _16394), float3(0.0)));
                float3 _24505;
                _24505 = float3(0.0);
                for (int _24504 = 0; _24504 < 2; )
                {
                    _24505 += ((((fast::max(_16394, float3(0.0)) * 0.533333301544189453125) + ((fast::max((_16394 * _3456[_24504]) - (_16401 * _3463[_24504]), float3(0.0)) + fast::max((_16394 * _3456[_24504]) + (_16401 * _3463[_24504]), float3(0.0))) * 0.22207589447498321533203125)) + ((fast::max((_16394 * _3469[_24504]) - (_16401 * _3476[_24504]), float3(0.0)) + fast::max((_16394 * _3469[_24504]) + (_16401 * _3476[_24504]), float3(0.0))) * 0.011257399804890155792236328125)) * ((_24504 == 0) ? 0.430000007152557373046875 : 0.569999992847442626953125));
                    _24504++;
                    continue;
                }
                _24506 = mix(fast::max(_15029, float3(0.0)), _24505, _14932);
            }
            else
            {
                _24506 = float3(fast::max(_15025, 0.0));
            }
            float3 _15046 = (_24506 * _5868) * _24472;
            float3 _24513;
            do
            {
                float _16515 = fast::clamp(dot(_24490, _5806), 0.0, 1.0);
                if (_16515 <= 0.0)
                {
                    _24513 = float3(0.0);
                    break;
                }
                float _16523 = fast::clamp(dot(_24490, _5818), 0.0, 1.0);
                float _16534 = fast::clamp(_24488 * _3203._m2.x, 0.04500000178813934326171875, 1.0);
                float _16537 = _16534 * _16534;
                float _16597 = _16537 * _16537;
                float _16600 = _16523 * _16523;
                float _16604 = (_16600 * (_16597 - 1.0)) + 1.0;
                float _16622 = _14918 * _14918;
                float _16624 = 1.0 - _16597;
                float _16633 = _16515 * _16515;
                float _16545 = (_16597 / ((3.1415927410125732421875 * _16604) * _16604)) * (0.5 / fast::max((_16515 * sqrt((_16622 * _16624) + _16597)) + (_14918 * sqrt((_16633 * _16624) + _16597)), 9.9999997473787516355514526367188e-06));
                float _24512;
                if (_3203._m2.w > 0.5)
                {
                    float _16554 = fast::clamp(_24488 * _3203._m2.y, 0.04500000178813934326171875, 1.0);
                    float _16557 = _16554 * _16554;
                    float _16652 = _16557 * _16557;
                    float _16659 = (_16600 * (_16652 - 1.0)) + 1.0;
                    float _16679 = 1.0 - _16652;
                    _24512 = mix(_16545, (_16652 / ((3.1415927410125732421875 * _16659) * _16659)) * (0.5 / fast::max((_16515 * sqrt((_16622 * _16679) + _16652)) + (_14918 * sqrt((_16633 * _16679) + _16652)), 9.9999997473787516355514526367188e-06)), _3203._m2.z);
                }
                else
                {
                    _24512 = _16545;
                }
                _24513 = (_14926 + ((float3(1.0) - _14926) * powr(1.0 - fast::clamp(dot(_5813, _5818), 0.0, 1.0), 5.0))) * ((_24512 * 3.1415927410125732421875) * _16515);
                break;
            } while(false);
            float3 _15059 = (_24513 * _5868) * _24472;
            bool _15070;
            if (_14958)
            {
                _15070 = dot(_5824, _5806) < 0.100000001490116119384765625;
            }
            else
            {
                _15070 = _14958;
            }
            bool _15076;
            if (_15070)
            {
                _15076 = _367._m4.w > 0.0;
            }
            else
            {
                _15076 = _15070;
            }
            float3 _24696;
            if (_15076)
            {
                float3 _24594;
                if (_5829)
                {
                    float3 _24593;
                    do
                    {
                        int _16728 = int(_367._m21.x);
                        if ((_367._m5.w < 0.5) || (_16728 == 0))
                        {
                            float _16836 = (1200.0 / _14972) / (0.60000002384185791015625 + (6.0 * _3203._m1.y));
                            float _16843 = (-_16836) * _16836;
                            _24593 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_16843 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_16843 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_16843 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_16843 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_16843 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_16843 * 0.13495276868343353271484375));
                            break;
                        }
                        float _16747 = dot(_367._m20.xyz, in.m_2959) + _367._m20.w;
                        int _24518;
                        _24518 = 0;
                        for (;;)
                        {
                            bool _16753 = _24518 < (_16728 - 1);
                            bool _16761;
                            if (_16753)
                            {
                                _16761 = _16747 > _367._m16[_24518];
                            }
                            else
                            {
                                _16761 = _16753;
                            }
                            if (_16761)
                            {
                                _24518++;
                                continue;
                            }
                            else
                            {
                                break;
                            }
                        }
                        if (_16747 > _367._m16[_24518])
                        {
                            float _16881 = (1200.0 / _14972) / (0.60000002384185791015625 + (6.0 * _3203._m1.y));
                            float _16888 = (-_16881) * _16881;
                            _24593 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_16888 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_16888 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_16888 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_16888 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_16888 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_16888 * 0.13495276868343353271484375));
                            break;
                        }
                        float4x4 _16933;
                        float3 _16785 = in.m_2959 - (_5824 * fast::max(_367._m18[_24518] * 2.0, 0.0040000001899898052215576171875));
                        float _24537;
                        do
                        {
                            _16933 = _367._m14[_24518];
                            float4 _16939 = _16933 * float4(_16785 + (_5806 * 0.0199999995529651641845703125), 1.0);
                            float _16942 = _16939.x;
                            bool _16943 = _16942 < 0.0;
                            bool _16950;
                            if (!_16943)
                            {
                                _16950 = _16942 > 1.0;
                            }
                            else
                            {
                                _16950 = _16943;
                            }
                            bool _16957;
                            if (!_16950)
                            {
                                _16957 = _16939.y < 0.0;
                            }
                            else
                            {
                                _16957 = _16950;
                            }
                            bool _16964;
                            if (!_16957)
                            {
                                _16964 = _16939.y > 1.0;
                            }
                            else
                            {
                                _16964 = _16957;
                            }
                            if (_16964)
                            {
                                _24537 = 1.0;
                                break;
                            }
                            float _17001;
                            float2 _16977 = float2(float(_24518 & 1), float(_24518 >> 1)) * _367._m23.xy;
                            float _16980 = fast::min(_16939.z, 1.0);
                            float _24520;
                            do
                            {
                                _17001 = _367._m25.z;
                                if (_17001 <= 0.0)
                                {
                                    _24520 = _367._m22.z;
                                    break;
                                }
                                _24520 = fast::max(_367._m25.w * (length(float3(_16933[0].x, _16933[1].x, _16933[2].x)) / length(float3(_367._m14[0][0].x, _367._m14[0][1].x, _367._m14[0][2].x))), fast::min(_367._m25.w, 1.0));
                                break;
                            } while(false);
                            float2 _17051 = _16977 + (_16939.xy * _367._m23.xy);
                            float2 _17064 = _367._m22.xy * 0.5;
                            float4 _17077 = float4(_16977 + _17064, (_16977 + _367._m23.xy) - _17064);
                            float _24535;
                            do
                            {
                                int _17094 = int(_17001);
                                if (_17094 > 0)
                                {
                                    float2 _17128 = _367._m22.xy * _24520;
                                    float _17130 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _367._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _17138 = 1.0 / float(_17094);
                                    float _24533;
                                    float _24534;
                                    float2 _24536;
                                    _24536 = float2(cos(_17130), sin(_17130));
                                    _24534 = 0.0;
                                    _24533 = 0.0;
                                    for (int _24532 = 0; _24532 < _17094; )
                                    {
                                        float _17149 = (float(_24532) + 0.5) * _17138;
                                        float2 _17153 = _24536 * sqrt(_17149);
                                        float _17156 = 1.0 - (0.5 * _17149);
                                        _24536 = float2((_24536.x * (-0.7373688220977783203125)) - (_24536.y * 0.675490319728851318359375), (_24536.x * 0.675490319728851318359375) + (_24536.y * (-0.7373688220977783203125)));
                                        _24534 += _17156;
                                        _24533 += (_17156 * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_17051 + (_17153 * _17128), _17077.xy, _17077.zw), _16980).xy, _16980));
                                        _24532++;
                                        continue;
                                    }
                                    _24535 = _24533 / _24534;
                                    break;
                                }
                                float _24531;
                                do
                                {
                                    int _17242 = int(_367._m22.z);
                                    if (_17242 <= 0)
                                    {
                                        _24531 = spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_17051, _17077.xy, _17077.zw), _16980).xy, _16980);
                                        break;
                                    }
                                    float2 _17265 = (_17051 / _367._m22.xy) + float2(0.5);
                                    float2 _17266 = floor(_17265);
                                    float2 _17271 = _17265 - _17266;
                                    float2 _17274 = _17266 - float2(0.5);
                                    bool _17278 = _17242 == 1;
                                    spvUnsafeArray<float2, 3> _17226;
                                    spvUnsafeArray<float2, 3> _17227;
                                    if (_17278)
                                    {
                                        float2 _17281 = _17271 * 2.0;
                                        _17226[0] = float2(3.0) - _17281;
                                        _17226[1] = float2(1.0) + _17281;
                                        _17227[0] = ((float2(2.0) - _17271) / _17226[0]) - float2(1.0);
                                        _17227[1] = (_17271 / _17226[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _17308 = _17271 * 3.0;
                                        _17226[0] = float2(4.0) - _17308;
                                        _17226[1] = float2(7.0);
                                        _17226[2] = float2(1.0) + _17308;
                                        _17227[0] = ((float2(3.0) - (_17271 * 2.0)) / _17226[0]) - float2(2.0);
                                        _17227[1] = (float2(3.0) + _17271) / _17226[1];
                                        _17227[2] = (_17271 / _17226[2]) + float2(2.0);
                                    }
                                    int _26021 = _17278 ? 2 : 3;
                                    int _24521;
                                    float _24524;
                                    _24524 = 0.0;
                                    _24521 = 0;
                                    float _24530;
                                    for (; _24521 < _26021; _24524 = _24530, _24521++)
                                    {
                                        _24530 = _24524;
                                        for (int _24527 = 0; _24527 < _26021; )
                                        {
                                            _24530 += ((_17226[_24527].x * _17226[_24521].y) * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_367._m22.xy * (_17274 + float2(_17227[_24527].x, _17227[_24521].y)), _17077.xy, _17077.zw), _16980).xy, _16980));
                                            _24527++;
                                            continue;
                                        }
                                    }
                                    _24531 = _24524 * (_17278 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _24535 = _24531;
                                break;
                            } while(false);
                            _24537 = _24535;
                            break;
                        } while(false);
                        if (_24537 <= 0.0)
                        {
                            _24593 = float3(0.0);
                            break;
                        }
                        float3 _24539;
                        float3 _24540;
                        _24540 = float3(1.0);
                        _24539 = float3(0.0);
                        float3 _16819;
                        float3 _17446;
                        spvUnsafeArray<float2, 3> _17755;
                        spvUnsafeArray<float2, 3> _17756;
                        for (int _24538 = 0; _24538 < 4; _24540 = _17446, _24539 = _16819, _24538++)
                        {
                            float _17410 = (_3309[_24538] * 1000.0) / (0.60000002384185791015625 + (6.0 * _3203._m1.y));
                            float _17417 = (-_17410) * _17410;
                            _17446 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_17417 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_17417 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_17417 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_17417 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_17417 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_17417 * 0.13495276868343353271484375));
                            float _24570;
                            do
                            {
                                float4 _17468 = _16933 * float4(_16785 + (_5806 * _3309[_24538]), 1.0);
                                float _17471 = _17468.x;
                                bool _17472 = _17471 < 0.0;
                                bool _17479;
                                if (!_17472)
                                {
                                    _17479 = _17471 > 1.0;
                                }
                                else
                                {
                                    _17479 = _17472;
                                }
                                bool _17486;
                                if (!_17479)
                                {
                                    _17486 = _17468.y < 0.0;
                                }
                                else
                                {
                                    _17486 = _17479;
                                }
                                bool _17493;
                                if (!_17486)
                                {
                                    _17493 = _17468.y > 1.0;
                                }
                                else
                                {
                                    _17493 = _17486;
                                }
                                if (_17493)
                                {
                                    _24570 = 1.0;
                                    break;
                                }
                                float _17530;
                                float2 _17506 = float2(float(_24518 & 1), float(_24518 >> 1)) * _367._m23.xy;
                                float _17509 = fast::min(_17468.z, 1.0);
                                float _24553;
                                do
                                {
                                    _17530 = _367._m25.z;
                                    if (_17530 <= 0.0)
                                    {
                                        _24553 = _367._m22.z;
                                        break;
                                    }
                                    _24553 = fast::max(_367._m25.w * (length(float3(_16933[0].x, _16933[1].x, _16933[2].x)) / length(float3(_367._m14[0][0].x, _367._m14[0][1].x, _367._m14[0][2].x))), fast::min(_367._m25.w, 1.0));
                                    break;
                                } while(false);
                                float2 _17580 = _17506 + (_17468.xy * _367._m23.xy);
                                float2 _17593 = _367._m22.xy * 0.5;
                                float4 _17606 = float4(_17506 + _17593, (_17506 + _367._m23.xy) - _17593);
                                float _24568;
                                do
                                {
                                    int _17623 = int(_17530);
                                    if (_17623 > 0)
                                    {
                                        float2 _17657 = _367._m22.xy * _24553;
                                        float _17659 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _367._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                        float _17667 = 1.0 / float(_17623);
                                        float _24566;
                                        float _24567;
                                        float2 _24569;
                                        _24569 = float2(cos(_17659), sin(_17659));
                                        _24567 = 0.0;
                                        _24566 = 0.0;
                                        for (int _24565 = 0; _24565 < _17623; )
                                        {
                                            float _17678 = (float(_24565) + 0.5) * _17667;
                                            float _17685 = 1.0 - (0.5 * _17678);
                                            float2 _17695 = fast::clamp(_17580 + ((_24569 * sqrt(_17678)) * _17657), _17606.xy, _17606.zw);
                                            _24569 = float2((_24569.x * (-0.7373688220977783203125)) - (_24569.y * 0.675490319728851318359375), (_24569.x * 0.675490319728851318359375) + (_24569.y * (-0.7373688220977783203125)));
                                            _24567 += _17685;
                                            _24566 += (_17685 * spvDepthCast(_387).sample_compare(_387Smplr, float3(_17695, _17509).xy, _17509));
                                            _24565++;
                                            continue;
                                        }
                                        _24568 = _24566 / _24567;
                                        break;
                                    }
                                    float _24564;
                                    do
                                    {
                                        int _17771 = int(_367._m22.z);
                                        if (_17771 <= 0)
                                        {
                                            _24564 = spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_17580, _17606.xy, _17606.zw), _17509).xy, _17509);
                                            break;
                                        }
                                        float2 _17794 = (_17580 / _367._m22.xy) + float2(0.5);
                                        float2 _17795 = floor(_17794);
                                        float2 _17800 = _17794 - _17795;
                                        float2 _17803 = _17795 - float2(0.5);
                                        bool _17807 = _17771 == 1;
                                        if (_17807)
                                        {
                                            float2 _17810 = _17800 * 2.0;
                                            _17755[0] = float2(3.0) - _17810;
                                            _17755[1] = float2(1.0) + _17810;
                                            _17756[0] = ((float2(2.0) - _17800) / _17755[0]) - float2(1.0);
                                            _17756[1] = (_17800 / _17755[1]) + float2(1.0);
                                        }
                                        else
                                        {
                                            float2 _17837 = _17800 * 3.0;
                                            _17755[0] = float2(4.0) - _17837;
                                            _17755[1] = float2(7.0);
                                            _17755[2] = float2(1.0) + _17837;
                                            _17756[0] = ((float2(3.0) - (_17800 * 2.0)) / _17755[0]) - float2(2.0);
                                            _17756[1] = (float2(3.0) + _17800) / _17755[1];
                                            _17756[2] = (_17800 / _17755[2]) + float2(2.0);
                                        }
                                        int _26023 = _17807 ? 2 : 3;
                                        int _24554;
                                        float _24557;
                                        _24557 = 0.0;
                                        _24554 = 0;
                                        float _24563;
                                        for (; _24554 < _26023; _24557 = _24563, _24554++)
                                        {
                                            _24563 = _24557;
                                            for (int _24560 = 0; _24560 < _26023; )
                                            {
                                                _24563 += ((_17755[_24560].x * _17755[_24554].y) * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_367._m22.xy * (_17803 + float2(_17756[_24560].x, _17756[_24554].y)), _17606.xy, _17606.zw), _17509).xy, _17509));
                                                _24560++;
                                                continue;
                                            }
                                        }
                                        _24564 = _24557 * (_17807 ? 0.0625 : 0.0069444444961845874786376953125);
                                        break;
                                    } while(false);
                                    _24568 = _24564;
                                    break;
                                } while(false);
                                _24570 = _24568;
                                break;
                            } while(false);
                            _16819 = _24539 + ((_24540 - _17446) * _24570);
                        }
                        _24593 = _24539;
                        break;
                    } while(false);
                    _24594 = _24593;
                }
                else
                {
                    float _17939 = (1200.0 / _14972) / (0.60000002384185791015625 + (6.0 * _3203._m1.y));
                    float _17946 = (-_17939) * _17939;
                    _24594 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_17946 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_17946 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_17946 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_17946 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_17946 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_17946 * 0.13495276868343353271484375));
                }
                float _15093 = dot(_5824, _5806);
                _24696 = _15046 + ((_24594 * _5868) * (((smoothstep(0.100000001490116119384765625, -0.300000011920928955078125, _15093) * fast::clamp(0.300000011920928955078125 - _15093, 0.0, 1.0)) * _24491) * 2.0));
            }
            else
            {
                _24696 = _15046;
            }
            float3 _24695;
            float3 _24707;
            if (_367._m13.w > 0.5)
            {
                float2 _18011 = fast::clamp(floor(gl_FragCoord.xy * _367._m12.xy), float2(0.0), _367._m13.xy - float2(1.0));
                uint _18039 = uint((((fast::clamp(floor((log2(fast::max(dot(_367._m11.xyz, in.m_2959) + _367._m11.w, 9.9999999747524270787835121154785e-07)) * _367._m12.z) + _367._m12.w), 0.0, _367._m13.z - 1.0) * _367._m13.y) + _18011.y) * _367._m13.x) + _18011.x);
                uint _18041 = _18039 >> uint(2);
                uint _18043 = _18039 & 3u;
                uint _18047 = _3088._m0[_18041][_18043] & 65535u;
                uint _18049 = _3088._m0[_18041][_18043] >> uint(16);
                float3 _24697;
                float3 _24738;
                _24738 = _15059;
                _24697 = _24696;
                float3 _15179;
                spvUnsafeArray<float2, 3> _18613;
                spvUnsafeArray<float2, 3> _18614;
                spvUnsafeArray<float2, 3> _18976;
                spvUnsafeArray<float2, 3> _18977;
                spvUnsafeArray<float2, 3> _20080;
                spvUnsafeArray<float2, 3> _20081;
                spvUnsafeArray<float2, 3> _20443;
                spvUnsafeArray<float2, 3> _20444;
                spvUnsafeArray<float2, 3> _21143;
                spvUnsafeArray<float2, 3> _21144;
                spvUnsafeArray<float2, 3> _21506;
                spvUnsafeArray<float2, 3> _21507;
                float3 _25818;
                for (uint _24626 = _18047; _24626 < (_18047 + _18049); _24738 = _15179, _24697 = _25818, _24626++)
                {
                    uint _18055 = _24626 / 3u;
                    uint _18068 = (_3109._m0[_18055 >> uint(2)][_18055 & 3u] >> ((_24626 - (_18055 * 3u)) * 10u)) & 1023u;
                    float3 _18085 = _2952._m0[_18068].xyz - in.m_2959;
                    float _18088 = dot(_18085, _18085);
                    float _18092 = _18088 * _2952._m0[_18068].w;
                    float _18097 = fast::clamp(1.0 - (_18092 * _18092), 0.0, 1.0);
                    float3 _18102 = _18085 * rsqrt(fast::max(_18088, 9.9999999392252902907785028219223e-09));
                    float _18120 = fast::clamp((dot(-_18102, _2994._m0[_18068].xyz) * _2986._m0[_18068].w) + _2994._m0[_18068].w, 0.0, 1.0);
                    float3 _18133 = _2986._m0[_18068].xyz * ((((_18097 * _18097) * _18120) * _18120) / fast::max(_18088, 9.9999997473787516355514526367188e-05));
                    float _24776;
                    if (_5829)
                    {
                        float _24775;
                        do
                        {
                            uint _18171 = uint(_367._m21.z);
                            if (_18068 < _18171)
                            {
                                float _18193 = _367._m26[_18068].z * fast::max((_367._m15[_18068] * float4(in.m_2959, 1.0)).w, 0.0);
                                float4 _18217 = _367._m15[_18068] * float4((in.m_2959 + (_5824 * (_18193 * _367._m25.x))) + (_18102 * (_18193 * _367._m25.y)), 1.0);
                                float _18219 = _18217.w;
                                if (_18219 <= 0.0)
                                {
                                    _24775 = 1.0;
                                    break;
                                }
                                float3 _18228 = _18217.xyz / float3(_18219);
                                float _18230 = _18228.x;
                                bool _18231 = _18230 < 0.0;
                                bool _18238;
                                if (!_18231)
                                {
                                    _18238 = _18230 > 1.0;
                                }
                                else
                                {
                                    _18238 = _18231;
                                }
                                bool _18245;
                                if (!_18238)
                                {
                                    _18245 = _18228.y < 0.0;
                                }
                                else
                                {
                                    _18245 = _18238;
                                }
                                bool _18252;
                                if (!_18245)
                                {
                                    _18252 = _18228.y > 1.0;
                                }
                                else
                                {
                                    _18252 = _18245;
                                }
                                bool _18259;
                                if (!_18252)
                                {
                                    _18259 = _18228.z > 1.0;
                                }
                                else
                                {
                                    _18259 = _18252;
                                }
                                if (_18259)
                                {
                                    _24775 = 1.0;
                                    break;
                                }
                                float _18265 = _18228.z;
                                float2 _18438 = _367._m26[_18068].xy + (_18228.xy * _367._m23.zw);
                                float2 _18451 = _367._m22.xy * 0.5;
                                float4 _18464 = float4(_367._m26[_18068].xy + _18451, (_367._m26[_18068].xy + _367._m23.zw) - _18451);
                                float _24773;
                                do
                                {
                                    int _18481 = int(_367._m25.z);
                                    if (_18481 > 0)
                                    {
                                        float2 _18515 = _367._m22.xy * _367._m25.w;
                                        float _18517 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _367._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                        float _18525 = 1.0 / float(_18481);
                                        float _24771;
                                        float _24772;
                                        float2 _24774;
                                        _24774 = float2(cos(_18517), sin(_18517));
                                        _24772 = 0.0;
                                        _24771 = 0.0;
                                        for (int _24770 = 0; _24770 < _18481; )
                                        {
                                            float _18536 = (float(_24770) + 0.5) * _18525;
                                            float2 _18540 = _24774 * sqrt(_18536);
                                            float _18543 = 1.0 - (0.5 * _18536);
                                            _24774 = float2((_24774.x * (-0.7373688220977783203125)) - (_24774.y * 0.675490319728851318359375), (_24774.x * 0.675490319728851318359375) + (_24774.y * (-0.7373688220977783203125)));
                                            _24772 += _18543;
                                            _24771 += (_18543 * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_18438 + (_18540 * _18515), _18464.xy, _18464.zw), _18265).xy, _18265));
                                            _24770++;
                                            continue;
                                        }
                                        _24773 = _24771 / _24772;
                                        break;
                                    }
                                    float _24769;
                                    do
                                    {
                                        int _18629 = int(_367._m22.z);
                                        if (_18629 <= 0)
                                        {
                                            float2 _18639 = fast::clamp(_18438, _18464.xy, _18464.zw);
                                            _24769 = spvDepthCast(_387).sample_compare(_387Smplr, float3(_18639, _18265).xy, _18265);
                                            break;
                                        }
                                        float2 _18652 = (_18438 / _367._m22.xy) + float2(0.5);
                                        float2 _18653 = floor(_18652);
                                        float2 _18658 = _18652 - _18653;
                                        float2 _18661 = _18653 - float2(0.5);
                                        bool _18665 = _18629 == 1;
                                        if (_18665)
                                        {
                                            float2 _18668 = _18658 * 2.0;
                                            _18613[0] = float2(3.0) - _18668;
                                            _18613[1] = float2(1.0) + _18668;
                                            _18614[0] = ((float2(2.0) - _18658) / _18613[0]) - float2(1.0);
                                            _18614[1] = (_18658 / _18613[1]) + float2(1.0);
                                        }
                                        else
                                        {
                                            float2 _18695 = _18658 * 3.0;
                                            _18613[0] = float2(4.0) - _18695;
                                            _18613[1] = float2(7.0);
                                            _18613[2] = float2(1.0) + _18695;
                                            _18614[0] = ((float2(3.0) - (_18658 * 2.0)) / _18613[0]) - float2(2.0);
                                            _18614[1] = (float2(3.0) + _18658) / _18613[1];
                                            _18614[2] = (_18658 / _18613[2]) + float2(2.0);
                                        }
                                        int _26025 = _18665 ? 2 : 3;
                                        int _24759;
                                        float _24762;
                                        _24762 = 0.0;
                                        _24759 = 0;
                                        float _24768;
                                        for (; _24759 < _26025; _24762 = _24768, _24759++)
                                        {
                                            _24768 = _24762;
                                            for (int _24765 = 0; _24765 < _26025; )
                                            {
                                                _24768 += ((_18613[_24765].x * _18613[_24759].y) * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_367._m22.xy * (_18661 + float2(_18614[_24765].x, _18614[_24759].y)), _18464.xy, _18464.zw), _18265).xy, _18265));
                                                _24765++;
                                                continue;
                                            }
                                        }
                                        _24769 = _24762 * (_18665 ? 0.0625 : 0.0069444444961845874786376953125);
                                        break;
                                    } while(false);
                                    _24773 = _24769;
                                    break;
                                } while(false);
                                _24775 = _24773;
                                break;
                            }
                            uint _18277 = _18068 - _18171;
                            if (_18277 >= uint(_367._m21.w))
                            {
                                _24775 = 1.0;
                                break;
                            }
                            float _18298 = _367._m27[_18277].w * length(in.m_2959 - _367._m27[_18277].xyz);
                            float3 _18316 = ((in.m_2959 + (_5824 * (_18298 * _367._m25.x))) + (_18102 * (_18298 * _367._m25.y))) - _367._m27[_18277].xyz;
                            float3 _18318 = abs(_18316);
                            float _18320 = _18318.x;
                            float _18322 = _18318.y;
                            bool _18323 = _18320 >= _18322;
                            bool _18331;
                            if (_18323)
                            {
                                _18331 = _18320 >= _18318.z;
                            }
                            else
                            {
                                _18331 = _18323;
                            }
                            float _24739;
                            int _24741;
                            if (_18331)
                            {
                                _24741 = (_18316.x > 0.0) ? 0 : 1;
                                _24739 = _18320;
                            }
                            else
                            {
                                float _18343 = _18318.z;
                                bool _18344 = _18322 >= _18343;
                                int _24742;
                                if (_18344)
                                {
                                    _24742 = (_18316.y > 0.0) ? 2 : 3;
                                }
                                else
                                {
                                    _24742 = (_18316.z > 0.0) ? 4 : 5;
                                }
                                _24741 = _24742;
                                _24739 = _18344 ? _18322 : _18343;
                            }
                            if (_24739 <= 0.0)
                            {
                                _24775 = 1.0;
                                break;
                            }
                            float2 _18381 = float2(dot(_18316, _1358[_24741]), dot(_18316, _1367[_24741])) / float2(_24739 * _367._m24.z);
                            float _18388 = _367._m28[_18277].z + (_367._m28[_18277].w / _24739);
                            if (_18388 > 1.0)
                            {
                                _24775 = 1.0;
                                break;
                            }
                            float2 _18406 = _367._m28[_18277].xy + (float2(float(spvSMod(_24741, 3)), float(_24741 / 3)) * _367._m24.xy);
                            float2 _18801 = _18406 + (float2(0.5 + (0.5 * _18381.x), 0.5 - (0.5 * _18381.y)) * _367._m24.xy);
                            float2 _18814 = _367._m22.xy * 0.5;
                            float4 _18827 = float4(_18406 + _18814, (_18406 + _367._m24.xy) - _18814);
                            float _24757;
                            do
                            {
                                int _18844 = int(_367._m25.z);
                                if (_18844 > 0)
                                {
                                    float2 _18878 = _367._m22.xy * _367._m25.w;
                                    float _18880 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _367._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                    float _18888 = 1.0 / float(_18844);
                                    float _24755;
                                    float _24756;
                                    float2 _24758;
                                    _24758 = float2(cos(_18880), sin(_18880));
                                    _24756 = 0.0;
                                    _24755 = 0.0;
                                    for (int _24754 = 0; _24754 < _18844; )
                                    {
                                        float _18899 = (float(_24754) + 0.5) * _18888;
                                        float2 _18903 = _24758 * sqrt(_18899);
                                        float _18906 = 1.0 - (0.5 * _18899);
                                        _24758 = float2((_24758.x * (-0.7373688220977783203125)) - (_24758.y * 0.675490319728851318359375), (_24758.x * 0.675490319728851318359375) + (_24758.y * (-0.7373688220977783203125)));
                                        _24756 += _18906;
                                        _24755 += (_18906 * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_18801 + (_18903 * _18878), _18827.xy, _18827.zw), _18388).xy, _18388));
                                        _24754++;
                                        continue;
                                    }
                                    _24757 = _24755 / _24756;
                                    break;
                                }
                                float _24753;
                                do
                                {
                                    int _18992 = int(_367._m22.z);
                                    if (_18992 <= 0)
                                    {
                                        _24753 = spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_18801, _18827.xy, _18827.zw), _18388).xy, _18388);
                                        break;
                                    }
                                    float2 _19015 = (_18801 / _367._m22.xy) + float2(0.5);
                                    float2 _19016 = floor(_19015);
                                    float2 _19021 = _19015 - _19016;
                                    float2 _19024 = _19016 - float2(0.5);
                                    bool _19028 = _18992 == 1;
                                    if (_19028)
                                    {
                                        float2 _19031 = _19021 * 2.0;
                                        _18976[0] = float2(3.0) - _19031;
                                        _18976[1] = float2(1.0) + _19031;
                                        _18977[0] = ((float2(2.0) - _19021) / _18976[0]) - float2(1.0);
                                        _18977[1] = (_19021 / _18976[1]) + float2(1.0);
                                    }
                                    else
                                    {
                                        float2 _19058 = _19021 * 3.0;
                                        _18976[0] = float2(4.0) - _19058;
                                        _18976[1] = float2(7.0);
                                        _18976[2] = float2(1.0) + _19058;
                                        _18977[0] = ((float2(3.0) - (_19021 * 2.0)) / _18976[0]) - float2(2.0);
                                        _18977[1] = (float2(3.0) + _19021) / _18976[1];
                                        _18977[2] = (_19021 / _18976[2]) + float2(2.0);
                                    }
                                    int _26028 = _19028 ? 2 : 3;
                                    int _24743;
                                    float _24746;
                                    _24746 = 0.0;
                                    _24743 = 0;
                                    float _24752;
                                    for (; _24743 < _26028; _24746 = _24752, _24743++)
                                    {
                                        _24752 = _24746;
                                        for (int _24749 = 0; _24749 < _26028; )
                                        {
                                            _24752 += ((_18976[_24749].x * _18976[_24743].y) * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_367._m22.xy * (_19024 + float2(_18977[_24749].x, _18977[_24743].y)), _18827.xy, _18827.zw), _18388).xy, _18388));
                                            _24749++;
                                            continue;
                                        }
                                    }
                                    _24753 = _24746 * (_19028 ? 0.0625 : 0.0069444444961845874786376953125);
                                    break;
                                } while(false);
                                _24757 = _24753;
                                break;
                            } while(false);
                            _24775 = _24757;
                            break;
                        } while(false);
                        _24776 = _24775;
                    }
                    else
                    {
                        _24776 = 1.0;
                    }
                    float _15143 = dot(_24501, _18102);
                    float3 _15147 = float3(dot(_24499, _18102), _15143, dot(_24503, _18102));
                    float3 _24779;
                    if (_14948)
                    {
                        float3 _19162 = fast::clamp(_15147, float3(-1.0), float3(1.0));
                        float3 _19169 = sqrt(fast::max(float3(1.0) - (_19162 * _19162), float3(0.0)));
                        float3 _24778;
                        _24778 = float3(0.0);
                        for (int _24777 = 0; _24777 < 2; )
                        {
                            _24778 += ((((fast::max(_19162, float3(0.0)) * 0.533333301544189453125) + ((fast::max((_19162 * _3456[_24777]) - (_19169 * _3463[_24777]), float3(0.0)) + fast::max((_19162 * _3456[_24777]) + (_19169 * _3463[_24777]), float3(0.0))) * 0.22207589447498321533203125)) + ((fast::max((_19162 * _3469[_24777]) - (_19169 * _3476[_24777]), float3(0.0)) + fast::max((_19162 * _3469[_24777]) + (_19169 * _3476[_24777]), float3(0.0))) * 0.011257399804890155792236328125)) * ((_24777 == 0) ? 0.430000007152557373046875 : 0.569999992847442626953125));
                            _24777++;
                            continue;
                        }
                        _24779 = mix(fast::max(_15147, float3(0.0)), _24778, _14932);
                    }
                    else
                    {
                        _24779 = float3(fast::max(_15143, 0.0));
                    }
                    float3 _15166 = _24697 + ((_24779 * _18133) * _24776);
                    float3 _24827;
                    do
                    {
                        float3 _19279 = fast::normalize(_18102 + _5813);
                        float _19283 = fast::clamp(dot(_24490, _18102), 0.0, 1.0);
                        if (_19283 <= 0.0)
                        {
                            _24827 = float3(0.0);
                            break;
                        }
                        float _19291 = fast::clamp(dot(_24490, _19279), 0.0, 1.0);
                        float _19302 = fast::clamp(_24488 * _3203._m2.x, 0.04500000178813934326171875, 1.0);
                        float _19305 = _19302 * _19302;
                        float _19365 = _19305 * _19305;
                        float _19368 = _19291 * _19291;
                        float _19372 = (_19368 * (_19365 - 1.0)) + 1.0;
                        float _19390 = _14918 * _14918;
                        float _19392 = 1.0 - _19365;
                        float _19401 = _19283 * _19283;
                        float _19313 = (_19365 / ((3.1415927410125732421875 * _19372) * _19372)) * (0.5 / fast::max((_19283 * sqrt((_19390 * _19392) + _19365)) + (_14918 * sqrt((_19401 * _19392) + _19365)), 9.9999997473787516355514526367188e-06));
                        float _24826;
                        if (_3203._m2.w > 0.5)
                        {
                            float _19322 = fast::clamp(_24488 * _3203._m2.y, 0.04500000178813934326171875, 1.0);
                            float _19325 = _19322 * _19322;
                            float _19420 = _19325 * _19325;
                            float _19427 = (_19368 * (_19420 - 1.0)) + 1.0;
                            float _19447 = 1.0 - _19420;
                            _24826 = mix(_19313, (_19420 / ((3.1415927410125732421875 * _19427) * _19427)) * (0.5 / fast::max((_19283 * sqrt((_19390 * _19447) + _19420)) + (_14918 * sqrt((_19401 * _19447) + _19420)), 9.9999997473787516355514526367188e-06)), _3203._m2.z);
                        }
                        else
                        {
                            _24826 = _19313;
                        }
                        _24827 = (_14926 + ((float3(1.0) - _14926) * powr(1.0 - fast::clamp(dot(_5813, _19279), 0.0, 1.0), 5.0))) * ((_24826 * 3.1415927410125732421875) * _19283);
                        break;
                    } while(false);
                    _15179 = _24738 + ((_24827 * _18133) * _24776);
                    bool _15188;
                    if (_14958)
                    {
                        _15188 = dot(_5824, _18102) < 0.100000001490116119384765625;
                    }
                    else
                    {
                        _15188 = _14958;
                    }
                    if (_15188)
                    {
                        float3 _24971;
                        if (_5829)
                        {
                            float3 _24970;
                            do
                            {
                                if (_18068 >= uint(_367._m21.z + _367._m21.w))
                                {
                                    float _19564 = (1200.0 / _14972) / (0.60000002384185791015625 + (6.0 * _3203._m1.y));
                                    float _19571 = (-_19564) * _19564;
                                    _24970 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_19571 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_19571 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_19571 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_19571 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_19571 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_19571 * 0.13495276868343353271484375));
                                    break;
                                }
                                uint _19638;
                                bool _19641;
                                float3 _19509 = in.m_2959 - (_5824 * 0.0040000001899898052215576171875);
                                float3 _19513 = _19509 + (_18102 * 0.0199999995529651641845703125);
                                float _24889;
                                do
                                {
                                    _19638 = uint(_367._m21.z);
                                    _19641 = _18068 < _19638;
                                    if (_19641)
                                    {
                                        float _19660 = _367._m26[_18068].z * fast::max((_367._m15[_18068] * float4(_19513, 1.0)).w, 0.0);
                                        float4 _19684 = _367._m15[_18068] * float4((_19513 + (_5824 * (_19660 * _367._m25.x))) + (_18102 * (_19660 * _367._m25.y)), 1.0);
                                        float _19686 = _19684.w;
                                        if (_19686 <= 0.0)
                                        {
                                            _24889 = 1.0;
                                            break;
                                        }
                                        float3 _19695 = _19684.xyz / float3(_19686);
                                        float _19697 = _19695.x;
                                        bool _19698 = _19697 < 0.0;
                                        bool _19705;
                                        if (!_19698)
                                        {
                                            _19705 = _19697 > 1.0;
                                        }
                                        else
                                        {
                                            _19705 = _19698;
                                        }
                                        bool _19712;
                                        if (!_19705)
                                        {
                                            _19712 = _19695.y < 0.0;
                                        }
                                        else
                                        {
                                            _19712 = _19705;
                                        }
                                        bool _19719;
                                        if (!_19712)
                                        {
                                            _19719 = _19695.y > 1.0;
                                        }
                                        else
                                        {
                                            _19719 = _19712;
                                        }
                                        bool _19726;
                                        if (!_19719)
                                        {
                                            _19726 = _19695.z > 1.0;
                                        }
                                        else
                                        {
                                            _19726 = _19719;
                                        }
                                        if (_19726)
                                        {
                                            _24889 = 1.0;
                                            break;
                                        }
                                        float _19732 = _19695.z;
                                        float2 _19905 = _367._m26[_18068].xy + (_19695.xy * _367._m23.zw);
                                        float2 _19918 = _367._m22.xy * 0.5;
                                        float4 _19931 = float4(_367._m26[_18068].xy + _19918, (_367._m26[_18068].xy + _367._m23.zw) - _19918);
                                        float _24887;
                                        do
                                        {
                                            int _19948 = int(_367._m25.z);
                                            if (_19948 > 0)
                                            {
                                                float2 _19982 = _367._m22.xy * _367._m25.w;
                                                float _19984 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _367._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                                float _19992 = 1.0 / float(_19948);
                                                float _24885;
                                                float _24886;
                                                float2 _24888;
                                                _24888 = float2(cos(_19984), sin(_19984));
                                                _24886 = 0.0;
                                                _24885 = 0.0;
                                                for (int _24884 = 0; _24884 < _19948; )
                                                {
                                                    float _20003 = (float(_24884) + 0.5) * _19992;
                                                    float2 _20007 = _24888 * sqrt(_20003);
                                                    float _20010 = 1.0 - (0.5 * _20003);
                                                    _24888 = float2((_24888.x * (-0.7373688220977783203125)) - (_24888.y * 0.675490319728851318359375), (_24888.x * 0.675490319728851318359375) + (_24888.y * (-0.7373688220977783203125)));
                                                    _24886 += _20010;
                                                    _24885 += (_20010 * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_19905 + (_20007 * _19982), _19931.xy, _19931.zw), _19732).xy, _19732));
                                                    _24884++;
                                                    continue;
                                                }
                                                _24887 = _24885 / _24886;
                                                break;
                                            }
                                            float _24883;
                                            do
                                            {
                                                int _20096 = int(_367._m22.z);
                                                if (_20096 <= 0)
                                                {
                                                    _24883 = spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_19905, _19931.xy, _19931.zw), _19732).xy, _19732);
                                                    break;
                                                }
                                                float2 _20119 = (_19905 / _367._m22.xy) + float2(0.5);
                                                float2 _20120 = floor(_20119);
                                                float2 _20125 = _20119 - _20120;
                                                float2 _20128 = _20120 - float2(0.5);
                                                bool _20132 = _20096 == 1;
                                                if (_20132)
                                                {
                                                    float2 _20135 = _20125 * 2.0;
                                                    _20080[0] = float2(3.0) - _20135;
                                                    _20080[1] = float2(1.0) + _20135;
                                                    _20081[0] = ((float2(2.0) - _20125) / _20080[0]) - float2(1.0);
                                                    _20081[1] = (_20125 / _20080[1]) + float2(1.0);
                                                }
                                                else
                                                {
                                                    float2 _20162 = _20125 * 3.0;
                                                    _20080[0] = float2(4.0) - _20162;
                                                    _20080[1] = float2(7.0);
                                                    _20080[2] = float2(1.0) + _20162;
                                                    _20081[0] = ((float2(3.0) - (_20125 * 2.0)) / _20080[0]) - float2(2.0);
                                                    _20081[1] = (float2(3.0) + _20125) / _20080[1];
                                                    _20081[2] = (_20125 / _20080[2]) + float2(2.0);
                                                }
                                                int _26030 = _20132 ? 2 : 3;
                                                int _24873;
                                                float _24876;
                                                _24876 = 0.0;
                                                _24873 = 0;
                                                float _24882;
                                                for (; _24873 < _26030; _24876 = _24882, _24873++)
                                                {
                                                    _24882 = _24876;
                                                    for (int _24879 = 0; _24879 < _26030; )
                                                    {
                                                        _24882 += ((_20080[_24879].x * _20080[_24873].y) * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_367._m22.xy * (_20128 + float2(_20081[_24879].x, _20081[_24873].y)), _19931.xy, _19931.zw), _19732).xy, _19732));
                                                        _24879++;
                                                        continue;
                                                    }
                                                }
                                                _24883 = _24876 * (_20132 ? 0.0625 : 0.0069444444961845874786376953125);
                                                break;
                                            } while(false);
                                            _24887 = _24883;
                                            break;
                                        } while(false);
                                        _24889 = _24887;
                                        break;
                                    }
                                    uint _19744 = _18068 - _19638;
                                    if (_19744 >= uint(_367._m21.w))
                                    {
                                        _24889 = 1.0;
                                        break;
                                    }
                                    float _19765 = _367._m27[_19744].w * length(_19513 - _367._m27[_19744].xyz);
                                    float3 _19783 = ((_19513 + (_5824 * (_19765 * _367._m25.x))) + (_18102 * (_19765 * _367._m25.y))) - _367._m27[_19744].xyz;
                                    float3 _19785 = abs(_19783);
                                    float _19787 = _19785.x;
                                    float _19789 = _19785.y;
                                    bool _19790 = _19787 >= _19789;
                                    bool _19798;
                                    if (_19790)
                                    {
                                        _19798 = _19787 >= _19785.z;
                                    }
                                    else
                                    {
                                        _19798 = _19790;
                                    }
                                    float _24853;
                                    int _24855;
                                    if (_19798)
                                    {
                                        _24855 = (_19783.x > 0.0) ? 0 : 1;
                                        _24853 = _19787;
                                    }
                                    else
                                    {
                                        float _19810 = _19785.z;
                                        bool _19811 = _19789 >= _19810;
                                        int _24856;
                                        if (_19811)
                                        {
                                            _24856 = (_19783.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _24856 = (_19783.z > 0.0) ? 4 : 5;
                                        }
                                        _24855 = _24856;
                                        _24853 = _19811 ? _19789 : _19810;
                                    }
                                    if (_24853 <= 0.0)
                                    {
                                        _24889 = 1.0;
                                        break;
                                    }
                                    float2 _19848 = float2(dot(_19783, _1358[_24855]), dot(_19783, _1367[_24855])) / float2(_24853 * _367._m24.z);
                                    float _19855 = _367._m28[_19744].z + (_367._m28[_19744].w / _24853);
                                    if (_19855 > 1.0)
                                    {
                                        _24889 = 1.0;
                                        break;
                                    }
                                    float2 _19873 = _367._m28[_19744].xy + (float2(float(spvSMod(_24855, 3)), float(_24855 / 3)) * _367._m24.xy);
                                    float2 _20268 = _19873 + (float2(0.5 + (0.5 * _19848.x), 0.5 - (0.5 * _19848.y)) * _367._m24.xy);
                                    float2 _20281 = _367._m22.xy * 0.5;
                                    float4 _20294 = float4(_19873 + _20281, (_19873 + _367._m24.xy) - _20281);
                                    float _24871;
                                    do
                                    {
                                        int _20311 = int(_367._m25.z);
                                        if (_20311 > 0)
                                        {
                                            float2 _20345 = _367._m22.xy * _367._m25.w;
                                            float _20347 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _367._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                            float _20355 = 1.0 / float(_20311);
                                            float _24869;
                                            float _24870;
                                            float2 _24872;
                                            _24872 = float2(cos(_20347), sin(_20347));
                                            _24870 = 0.0;
                                            _24869 = 0.0;
                                            for (int _24868 = 0; _24868 < _20311; )
                                            {
                                                float _20366 = (float(_24868) + 0.5) * _20355;
                                                float2 _20370 = _24872 * sqrt(_20366);
                                                float _20373 = 1.0 - (0.5 * _20366);
                                                _24872 = float2((_24872.x * (-0.7373688220977783203125)) - (_24872.y * 0.675490319728851318359375), (_24872.x * 0.675490319728851318359375) + (_24872.y * (-0.7373688220977783203125)));
                                                _24870 += _20373;
                                                _24869 += (_20373 * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_20268 + (_20370 * _20345), _20294.xy, _20294.zw), _19855).xy, _19855));
                                                _24868++;
                                                continue;
                                            }
                                            _24871 = _24869 / _24870;
                                            break;
                                        }
                                        float _24867;
                                        do
                                        {
                                            int _20459 = int(_367._m22.z);
                                            if (_20459 <= 0)
                                            {
                                                _24867 = spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_20268, _20294.xy, _20294.zw), _19855).xy, _19855);
                                                break;
                                            }
                                            float2 _20482 = (_20268 / _367._m22.xy) + float2(0.5);
                                            float2 _20483 = floor(_20482);
                                            float2 _20488 = _20482 - _20483;
                                            float2 _20491 = _20483 - float2(0.5);
                                            bool _20495 = _20459 == 1;
                                            if (_20495)
                                            {
                                                float2 _20498 = _20488 * 2.0;
                                                _20443[0] = float2(3.0) - _20498;
                                                _20443[1] = float2(1.0) + _20498;
                                                _20444[0] = ((float2(2.0) - _20488) / _20443[0]) - float2(1.0);
                                                _20444[1] = (_20488 / _20443[1]) + float2(1.0);
                                            }
                                            else
                                            {
                                                float2 _20525 = _20488 * 3.0;
                                                _20443[0] = float2(4.0) - _20525;
                                                _20443[1] = float2(7.0);
                                                _20443[2] = float2(1.0) + _20525;
                                                _20444[0] = ((float2(3.0) - (_20488 * 2.0)) / _20443[0]) - float2(2.0);
                                                _20444[1] = (float2(3.0) + _20488) / _20443[1];
                                                _20444[2] = (_20488 / _20443[2]) + float2(2.0);
                                            }
                                            int _26033 = _20495 ? 2 : 3;
                                            int _24857;
                                            float _24860;
                                            _24860 = 0.0;
                                            _24857 = 0;
                                            float _24866;
                                            for (; _24857 < _26033; _24860 = _24866, _24857++)
                                            {
                                                _24866 = _24860;
                                                for (int _24863 = 0; _24863 < _26033; )
                                                {
                                                    _24866 += ((_20443[_24863].x * _20443[_24857].y) * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_367._m22.xy * (_20491 + float2(_20444[_24863].x, _20444[_24857].y)), _20294.xy, _20294.zw), _19855).xy, _19855));
                                                    _24863++;
                                                    continue;
                                                }
                                            }
                                            _24867 = _24860 * (_20495 ? 0.0625 : 0.0069444444961845874786376953125);
                                            break;
                                        } while(false);
                                        _24871 = _24867;
                                        break;
                                    } while(false);
                                    _24889 = _24871;
                                    break;
                                } while(false);
                                if (_24889 <= 0.0)
                                {
                                    _24970 = float3(0.0);
                                    break;
                                }
                                float3 _24891;
                                float3 _24892;
                                _24892 = float3(1.0);
                                _24891 = float3(0.0);
                                float3 _19547;
                                float3 _20663;
                                for (int _24890 = 0; _24890 < 4; _24892 = _20663, _24891 = _19547, _24890++)
                                {
                                    float _20627 = (_3309[_24890] * 1000.0) / (0.60000002384185791015625 + (6.0 * _3203._m1.y));
                                    float _20634 = (-_20627) * _20627;
                                    _20663 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_20634 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_20634 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_20634 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_20634 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_20634 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_20634 * 0.13495276868343353271484375));
                                    float3 _19540 = _19509 + (_18102 * _3309[_24890]);
                                    float _24929;
                                    do
                                    {
                                        if (_19641)
                                        {
                                            float _20723 = _367._m26[_18068].z * fast::max((_367._m15[_18068] * float4(_19540, 1.0)).w, 0.0);
                                            float4 _20747 = _367._m15[_18068] * float4((_19540 + (_5824 * (_20723 * _367._m25.x))) + (_18102 * (_20723 * _367._m25.y)), 1.0);
                                            float _20749 = _20747.w;
                                            if (_20749 <= 0.0)
                                            {
                                                _24929 = 1.0;
                                                break;
                                            }
                                            float3 _20758 = _20747.xyz / float3(_20749);
                                            float _20760 = _20758.x;
                                            bool _20761 = _20760 < 0.0;
                                            bool _20768;
                                            if (!_20761)
                                            {
                                                _20768 = _20760 > 1.0;
                                            }
                                            else
                                            {
                                                _20768 = _20761;
                                            }
                                            bool _20775;
                                            if (!_20768)
                                            {
                                                _20775 = _20758.y < 0.0;
                                            }
                                            else
                                            {
                                                _20775 = _20768;
                                            }
                                            bool _20782;
                                            if (!_20775)
                                            {
                                                _20782 = _20758.y > 1.0;
                                            }
                                            else
                                            {
                                                _20782 = _20775;
                                            }
                                            bool _20789;
                                            if (!_20782)
                                            {
                                                _20789 = _20758.z > 1.0;
                                            }
                                            else
                                            {
                                                _20789 = _20782;
                                            }
                                            if (_20789)
                                            {
                                                _24929 = 1.0;
                                                break;
                                            }
                                            float _20795 = _20758.z;
                                            float2 _20968 = _367._m26[_18068].xy + (_20758.xy * _367._m23.zw);
                                            float2 _20981 = _367._m22.xy * 0.5;
                                            float4 _20994 = float4(_367._m26[_18068].xy + _20981, (_367._m26[_18068].xy + _367._m23.zw) - _20981);
                                            float _24927;
                                            do
                                            {
                                                int _21011 = int(_367._m25.z);
                                                if (_21011 > 0)
                                                {
                                                    float2 _21045 = _367._m22.xy * _367._m25.w;
                                                    float _21047 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _367._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                                    float _21055 = 1.0 / float(_21011);
                                                    float _24925;
                                                    float _24926;
                                                    float2 _24928;
                                                    _24928 = float2(cos(_21047), sin(_21047));
                                                    _24926 = 0.0;
                                                    _24925 = 0.0;
                                                    for (int _24924 = 0; _24924 < _21011; )
                                                    {
                                                        float _21066 = (float(_24924) + 0.5) * _21055;
                                                        float2 _21070 = _24928 * sqrt(_21066);
                                                        float _21073 = 1.0 - (0.5 * _21066);
                                                        _24928 = float2((_24928.x * (-0.7373688220977783203125)) - (_24928.y * 0.675490319728851318359375), (_24928.x * 0.675490319728851318359375) + (_24928.y * (-0.7373688220977783203125)));
                                                        _24926 += _21073;
                                                        _24925 += (_21073 * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_20968 + (_21070 * _21045), _20994.xy, _20994.zw), _20795).xy, _20795));
                                                        _24924++;
                                                        continue;
                                                    }
                                                    _24927 = _24925 / _24926;
                                                    break;
                                                }
                                                float _24923;
                                                do
                                                {
                                                    int _21159 = int(_367._m22.z);
                                                    if (_21159 <= 0)
                                                    {
                                                        _24923 = spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_20968, _20994.xy, _20994.zw), _20795).xy, _20795);
                                                        break;
                                                    }
                                                    float2 _21182 = (_20968 / _367._m22.xy) + float2(0.5);
                                                    float2 _21183 = floor(_21182);
                                                    float2 _21188 = _21182 - _21183;
                                                    float2 _21191 = _21183 - float2(0.5);
                                                    bool _21195 = _21159 == 1;
                                                    if (_21195)
                                                    {
                                                        float2 _21198 = _21188 * 2.0;
                                                        _21143[0] = float2(3.0) - _21198;
                                                        _21143[1] = float2(1.0) + _21198;
                                                        _21144[0] = ((float2(2.0) - _21188) / _21143[0]) - float2(1.0);
                                                        _21144[1] = (_21188 / _21143[1]) + float2(1.0);
                                                    }
                                                    else
                                                    {
                                                        float2 _21225 = _21188 * 3.0;
                                                        _21143[0] = float2(4.0) - _21225;
                                                        _21143[1] = float2(7.0);
                                                        _21143[2] = float2(1.0) + _21225;
                                                        _21144[0] = ((float2(3.0) - (_21188 * 2.0)) / _21143[0]) - float2(2.0);
                                                        _21144[1] = (float2(3.0) + _21188) / _21143[1];
                                                        _21144[2] = (_21188 / _21143[2]) + float2(2.0);
                                                    }
                                                    int _26035 = _21195 ? 2 : 3;
                                                    int _24913;
                                                    float _24916;
                                                    _24916 = 0.0;
                                                    _24913 = 0;
                                                    float _24922;
                                                    for (; _24913 < _26035; _24916 = _24922, _24913++)
                                                    {
                                                        _24922 = _24916;
                                                        for (int _24919 = 0; _24919 < _26035; )
                                                        {
                                                            _24922 += ((_21143[_24919].x * _21143[_24913].y) * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_367._m22.xy * (_21191 + float2(_21144[_24919].x, _21144[_24913].y)), _20994.xy, _20994.zw), _20795).xy, _20795));
                                                            _24919++;
                                                            continue;
                                                        }
                                                    }
                                                    _24923 = _24916 * (_21195 ? 0.0625 : 0.0069444444961845874786376953125);
                                                    break;
                                                } while(false);
                                                _24927 = _24923;
                                                break;
                                            } while(false);
                                            _24929 = _24927;
                                            break;
                                        }
                                        uint _20807 = _18068 - _19638;
                                        if (_20807 >= uint(_367._m21.w))
                                        {
                                            _24929 = 1.0;
                                            break;
                                        }
                                        float _20828 = _367._m27[_20807].w * length(_19540 - _367._m27[_20807].xyz);
                                        float3 _20846 = ((_19540 + (_5824 * (_20828 * _367._m25.x))) + (_18102 * (_20828 * _367._m25.y))) - _367._m27[_20807].xyz;
                                        float3 _20848 = abs(_20846);
                                        float _20850 = _20848.x;
                                        float _20852 = _20848.y;
                                        bool _20853 = _20850 >= _20852;
                                        bool _20861;
                                        if (_20853)
                                        {
                                            _20861 = _20850 >= _20848.z;
                                        }
                                        else
                                        {
                                            _20861 = _20853;
                                        }
                                        float _24893;
                                        int _24895;
                                        if (_20861)
                                        {
                                            _24895 = (_20846.x > 0.0) ? 0 : 1;
                                            _24893 = _20850;
                                        }
                                        else
                                        {
                                            float _20873 = _20848.z;
                                            bool _20874 = _20852 >= _20873;
                                            int _24896;
                                            if (_20874)
                                            {
                                                _24896 = (_20846.y > 0.0) ? 2 : 3;
                                            }
                                            else
                                            {
                                                _24896 = (_20846.z > 0.0) ? 4 : 5;
                                            }
                                            _24895 = _24896;
                                            _24893 = _20874 ? _20852 : _20873;
                                        }
                                        if (_24893 <= 0.0)
                                        {
                                            _24929 = 1.0;
                                            break;
                                        }
                                        float2 _20911 = float2(dot(_20846, _1358[_24895]), dot(_20846, _1367[_24895])) / float2(_24893 * _367._m24.z);
                                        float _20918 = _367._m28[_20807].z + (_367._m28[_20807].w / _24893);
                                        if (_20918 > 1.0)
                                        {
                                            _24929 = 1.0;
                                            break;
                                        }
                                        float2 _20936 = _367._m28[_20807].xy + (float2(float(spvSMod(_24895, 3)), float(_24895 / 3)) * _367._m24.xy);
                                        float2 _21331 = _20936 + (float2(0.5 + (0.5 * _20911.x), 0.5 - (0.5 * _20911.y)) * _367._m24.xy);
                                        float2 _21344 = _367._m22.xy * 0.5;
                                        float4 _21357 = float4(_20936 + _21344, (_20936 + _367._m24.xy) - _21344);
                                        float _24911;
                                        do
                                        {
                                            int _21374 = int(_367._m25.z);
                                            if (_21374 > 0)
                                            {
                                                float2 _21408 = _367._m22.xy * _367._m25.w;
                                                float _21410 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy + float2(5.588237762451171875 * _367._m10.w), float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) * 6.283185482025146484375;
                                                float _21418 = 1.0 / float(_21374);
                                                float _24909;
                                                float _24910;
                                                float2 _24912;
                                                _24912 = float2(cos(_21410), sin(_21410));
                                                _24910 = 0.0;
                                                _24909 = 0.0;
                                                for (int _24908 = 0; _24908 < _21374; )
                                                {
                                                    float _21429 = (float(_24908) + 0.5) * _21418;
                                                    float2 _21433 = _24912 * sqrt(_21429);
                                                    float _21436 = 1.0 - (0.5 * _21429);
                                                    _24912 = float2((_24912.x * (-0.7373688220977783203125)) - (_24912.y * 0.675490319728851318359375), (_24912.x * 0.675490319728851318359375) + (_24912.y * (-0.7373688220977783203125)));
                                                    _24910 += _21436;
                                                    _24909 += (_21436 * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_21331 + (_21433 * _21408), _21357.xy, _21357.zw), _20918).xy, _20918));
                                                    _24908++;
                                                    continue;
                                                }
                                                _24911 = _24909 / _24910;
                                                break;
                                            }
                                            float _24907;
                                            do
                                            {
                                                int _21522 = int(_367._m22.z);
                                                if (_21522 <= 0)
                                                {
                                                    _24907 = spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_21331, _21357.xy, _21357.zw), _20918).xy, _20918);
                                                    break;
                                                }
                                                float2 _21545 = (_21331 / _367._m22.xy) + float2(0.5);
                                                float2 _21546 = floor(_21545);
                                                float2 _21551 = _21545 - _21546;
                                                float2 _21554 = _21546 - float2(0.5);
                                                bool _21558 = _21522 == 1;
                                                if (_21558)
                                                {
                                                    float2 _21561 = _21551 * 2.0;
                                                    _21506[0] = float2(3.0) - _21561;
                                                    _21506[1] = float2(1.0) + _21561;
                                                    _21507[0] = ((float2(2.0) - _21551) / _21506[0]) - float2(1.0);
                                                    _21507[1] = (_21551 / _21506[1]) + float2(1.0);
                                                }
                                                else
                                                {
                                                    float2 _21588 = _21551 * 3.0;
                                                    _21506[0] = float2(4.0) - _21588;
                                                    _21506[1] = float2(7.0);
                                                    _21506[2] = float2(1.0) + _21588;
                                                    _21507[0] = ((float2(3.0) - (_21551 * 2.0)) / _21506[0]) - float2(2.0);
                                                    _21507[1] = (float2(3.0) + _21551) / _21506[1];
                                                    _21507[2] = (_21551 / _21506[2]) + float2(2.0);
                                                }
                                                int _26038 = _21558 ? 2 : 3;
                                                int _24897;
                                                float _24900;
                                                _24900 = 0.0;
                                                _24897 = 0;
                                                float _24906;
                                                for (; _24897 < _26038; _24900 = _24906, _24897++)
                                                {
                                                    _24906 = _24900;
                                                    for (int _24903 = 0; _24903 < _26038; )
                                                    {
                                                        _24906 += ((_21506[_24903].x * _21506[_24897].y) * spvDepthCast(_387).sample_compare(_387Smplr, float3(fast::clamp(_367._m22.xy * (_21554 + float2(_21507[_24903].x, _21507[_24897].y)), _21357.xy, _21357.zw), _20918).xy, _20918));
                                                        _24903++;
                                                        continue;
                                                    }
                                                }
                                                _24907 = _24900 * (_21558 ? 0.0625 : 0.0069444444961845874786376953125);
                                                break;
                                            } while(false);
                                            _24911 = _24907;
                                            break;
                                        } while(false);
                                        _24929 = _24911;
                                        break;
                                    } while(false);
                                    _19547 = _24891 + ((_24892 - _20663) * _24929);
                                }
                                _24970 = _24891;
                                break;
                            } while(false);
                            _24971 = _24970;
                        }
                        else
                        {
                            float _21690 = (1200.0 / _14972) / (0.60000002384185791015625 + (6.0 * _3203._m1.y));
                            float _21697 = (-_21690) * _21690;
                            _24971 = (((((float3(0.23299999535083770751953125, 0.4550000131130218505859375, 0.648999989032745361328125) * exp(_21697 * 156.25)) + (float3(0.100000001490116119384765625, 0.3359999954700469970703125, 0.3440000116825103759765625) * exp(_21697 * 20.6611576080322265625))) + (float3(0.1180000007152557373046875, 0.19799999892711639404296875, 0.0) * exp(_21697 * 5.3475933074951171875))) + (float3(0.112999998033046722412109375, 0.007000000216066837310791015625, 0.007000000216066837310791015625) * exp(_21697 * 1.763668537139892578125))) + (float3(0.3580000102519989013671875, 0.0040000001899898052215576171875, 0.0) * exp(_21697 * 0.50251257419586181640625))) + (float3(0.078000001609325408935546875, 0.0, 0.0) * exp(_21697 * 0.13495276868343353271484375));
                        }
                        float _15206 = dot(_5824, _18102);
                        _25818 = _15166 + ((_24971 * _18133) * (((smoothstep(0.100000001490116119384765625, -0.300000011920928955078125, _15206) * fast::clamp(0.300000011920928955078125 - _15206, 0.0, 1.0)) * _24491) * 2.0));
                    }
                    else
                    {
                        _25818 = _15166;
                    }
                }
                _24707 = _24738;
                _24695 = _24697;
            }
            else
            {
                _24707 = _15059;
                _24695 = _24696;
            }
            float _15233 = fast::clamp(_24488 * mix(_3203._m2.x, _3203._m2.y, _3203._m2.z), 0.04500000178813934326171875, 1.0);
            float3 _15237 = reflect(-_5813, _24490);
            bool _21743 = _367._m29.x > 0.5;
            float3 _24677;
            float3 _24684;
            if (_21743)
            {
                float _21817 = (_367._m29.z * _24490.x) - (_367._m29.w * _24490.z);
                float _21830 = (_367._m29.w * _24490.x) + (_367._m29.z * _24490.z);
                float _21848 = 1.09254801273345947265625 * _21817;
                spvUnsafeArray<float, 9> _22390 = spvUnsafeArray<float, 9>({ 0.2820949852466583251953125, 0.48860299587249755859375 * _24490.y, 0.48860299587249755859375 * _21830, 0.48860299587249755859375 * _21817, _21848 * _24490.y, (1.09254801273345947265625 * _24490.y) * _21830, 0.3153919875621795654296875 * (((3.0 * _21830) * _21830) - 1.0), _21848 * _21830, 0.546274006366729736328125 * ((_21817 * _21817) - (_24490.y * _24490.y)) });
                spvUnsafeArray<float, 9> _21762 = _22390;
                float3 _24662;
                _24662 = float3(0.0);
                for (int _24661 = 0; _24661 < 9; )
                {
                    _24662 += (_1917.read(uint2((int2(496, 256) + int2(_24661, 0))), 0).xyz * _21762[_24661]);
                    _24661++;
                    continue;
                }
                float _21943 = _15237.x;
                float _21948 = _15237.z;
                float2 _21980 = float2((precise::atan2((_367._m29.z * _21943) - (_367._m29.w * _21948), -((_367._m29.w * _21943) + (_367._m29.z * _21948))) * 0.15915493667125701904296875) + 0.5, acos(fast::clamp(_15237.y, -1.0, 1.0)) * 0.3183098733425140380859375);
                float _21912 = _15233 * 5.0;
                int _21915 = min(int(_21912), 4);
                float2 _22001 = (_21980 * float2(_1979[_21915].zw)) - float2(0.5);
                float2 _22003 = floor(_22001);
                float2 _22006 = _22001 - _22003;
                int _22009 = int(_22003.x);
                int _22012 = int(_22003.y);
                int _24663;
                if (_22009 < 0)
                {
                    _24663 = _22009 + _1979[_21915].z;
                }
                else
                {
                    _24663 = _22009;
                }
                int _24664;
                if (_24663 >= _1979[_21915].z)
                {
                    _24664 = _24663 - _1979[_21915].z;
                }
                else
                {
                    _24664 = _24663;
                }
                int _22032 = _24664 + 1;
                int _26039 = (_22032 == _1979[_21915].z) ? 0 : _22032;
                int _22047 = min((_22012 + 1), (_1979[_21915].w - 1));
                int _22049 = max(_22012, 0);
                float3 _22102 = float3(_22006.x);
                int _21922 = _21915 + 1;
                float2 _22134 = (_21980 * float2(_1979[_21922].zw)) - float2(0.5);
                float2 _22136 = floor(_22134);
                float2 _22139 = _22134 - _22136;
                int _22142 = int(_22136.x);
                int _22145 = int(_22136.y);
                int _24670;
                if (_22142 < 0)
                {
                    _24670 = _22142 + _1979[_21922].z;
                }
                else
                {
                    _24670 = _22142;
                }
                int _24671;
                if (_24670 >= _1979[_21922].z)
                {
                    _24671 = _24670 - _1979[_21922].z;
                }
                else
                {
                    _24671 = _24670;
                }
                int _22165 = _24671 + 1;
                int _26040 = (_22165 == _1979[_21922].z) ? 0 : _22165;
                int _22180 = min((_22145 + 1), (_1979[_21922].w - 1));
                int _22182 = max(_22145, 0);
                float3 _22235 = float3(_22139.x);
                float3 _21937 = mix(mix(mix(_1917.read(uint2((_1979[_21915].xy + int2(_24664, _22049))), 0).xyz, _1917.read(uint2((_1979[_21915].xy + int2(_26039, _22049))), 0).xyz, _22102), mix(_1917.read(uint2((_1979[_21915].xy + int2(_24664, _22047))), 0).xyz, _1917.read(uint2((_1979[_21915].xy + int2(_26039, _22047))), 0).xyz, _22102), float3(_22006.y)), mix(mix(_1917.read(uint2((_1979[_21922].xy + int2(_24671, _22182))), 0).xyz, _1917.read(uint2((_1979[_21922].xy + int2(_26040, _22182))), 0).xyz, _22235), mix(_1917.read(uint2((_1979[_21922].xy + int2(_24671, _22180))), 0).xyz, _1917.read(uint2((_1979[_21922].xy + int2(_26040, _22180))), 0).xyz, _22235), float3(_22139.y)), float3(_21912 - float(_21915))) * _367._m29.y;
                _24684 = _21937;
                _24677 = fast::max(_24662, float3(0.0)) * _367._m29.y;
            }
            else
            {
                float3 _22263 = mix(_367._m9.xyz, _367._m8.xyz, float3((_24490.y * 0.5) + 0.5)) * _367._m8.w;
                _24684 = mix(mix(_367._m9.xyz, _367._m8.xyz, float3((_15237.y * 0.5) + 0.5)) * _367._m8.w, _22263, float3(_15233));
                _24677 = _22263;
            }
            float2 _24685;
            if (_21743)
            {
                _24685 = _2023.sample(_2025, (((float2(_14918, _15233) * 31.0) + float2(0.5)) * float2(0.03125))).xy;
            }
            else
            {
                float4 _22324 = (float4(-1.0, -0.0274999998509883880615234375, -0.572000026702880859375, 0.02199999988079071044921875) * _15233) + float4(1.0, 0.0425000004470348358154296875, 1.03999996185302734375, -0.039999999105930328369140625);
                float _22326 = _22324.x;
                _24685 = (float2(-1.03999996185302734375, 1.03999996185302734375) * ((fast::min(_22326 * _22326, exp2((-9.27999973297119140625) * _14918)) * _22326) + _22324.y)) + _22324.zw;
            }
            float3 _15254 = (_14926 * _24685.x) + float3(_24685.y);
            float3 _15272 = _24707 + ((_15254 * _24684) * _24487);
            _25359 = _15272;
            _25199 = ((_24429 * (1.0 - _24489)) * ((_24695 * (float3(1.0) - _14926)) + (((float3(1.0) - _15254) * _24677) * _24487))) + _15272;
        }
        _25354 = _25359;
        _25196 = _25199;
    }
    float4 _6184 = _6179.sample(_1919, _5479);
    float _6205 = -length(_5812);
    float _25350;
    if (_367._m9.w != 0.0)
    {
        float _6229 = _367._m9.w * (in.m_2959 - _367._m6.xyz).y;
        float _25347;
        if (abs(_6229) < 9.9999997473787516355514526367188e-05)
        {
            _25347 = 1.0 - (0.5 * _6229);
        }
        else
        {
            _25347 = (1.0 - exp(fast::min(-_6229, 60.0))) / _6229;
        }
        _25350 = 1.0 - exp((_6205 * (_367._m7.w * exp(fast::min((-_367._m9.w) * (_367._m6.y - _367._m6.w), 30.0)))) * _25347);
    }
    else
    {
        _25350 = 1.0 - exp(_6205 * _367._m7.w);
    }
    float3 _6279 = mix(mix(_25196, _24429, float3(_2269._m1.y)) + (((_2269._m5.xyz * _6184.xyz) * (float3(1.0) + in.m_5826.yzw)) * in.m_6094.z), _367._m7.xyz, float3(_25350));
    float3 _25365;
    if (_367._m33.w > 0.5)
    {
        _25365 = _6279 / (float3(1.0) + _6279);
    }
    else
    {
        _25365 = _6279;
    }
    bool _6293 = _3203._m1.w > 0.5;
    bool _6299;
    if (_6293)
    {
        _6299 = _367._m33.w < 0.5;
    }
    else
    {
        _6299 = _6293;
    }
    float _25366;
    if (_6299)
    {
        _25366 = (-1.0) - fast::max(dot(_25354 * (1.0 - _25350), float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)), 0.0);
    }
    else
    {
        _25366 = ((in.m_5498.w * _2269._m0.w) * _23325.w) * in.m_5518.w;
    }
    out.m_6316 = float4(_25365, _25366);
    float2 _25597;
    do
    {
        if (in.m_6326.w <= 0.0)
        {
            _25597 = float2(0.0);
            break;
        }
        _25597 = ((in.m_6326.xy / float2(in.m_6326.w)) - (in.m_6325.xy / float2(in.m_6325.w))) * float2(0.5, -0.5);
        break;
    } while(false);
    out.m_6324 = _25597;
    return out;
}

